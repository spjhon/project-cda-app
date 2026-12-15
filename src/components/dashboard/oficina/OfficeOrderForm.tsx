"use client";

import React, { useContext, useState } from "react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Switch } from "@/components/ui/switch";
import { Ban, Loader2, Save } from "lucide-react";
import OrderViewPDF from "../_shared/pdfs/OrderViewPDF";
import OrderDownloadPDF from "../_shared/pdfs/OrderDownloadPDF";
import { $ZodIssue } from "zod/v4/core";
import { insertOficinaData } from "@/lib/client-actions/insert_oficina_data";
import { ZodErrorDialog } from "../recepcionista/ZodErrorDialog";
import { useQueryClient } from "@tanstack/react-query";
import CancelOrder from "../_shared/CancelOrder";
import { useOrderRate } from "@/lib/client-actions/fetch_entry_order_rate";
import OrderPayments from "./OrderPayments";
import {
  EntryOrderListItem,
  EntryOrderPaymentDetail,
} from "@/types/functions_types";
import { CompanyRateSelectorSingle } from "./CompanyRateSelectorSingle";
import { useCompanies } from "@/lib/client-actions/fetch_tenant_companies";
import {
  Select,
  SelectContent,
  SelectGroup,
  SelectItem,
  SelectLabel,
  SelectTrigger,
  SelectValue,
} from "@/components/ui/select";
import { PermissionsContext } from "@/contexts/PermissionsLoaderContext";

export interface OfficeFormState {
  oficina_pin: string;
  oficina_consecutivo_factura: string;
  se_compro_soat: boolean;
  oficina_comentario: string;
}

interface OfficeOrderFormProps {
  orden: EntryOrderListItem;
  tenantId: string | undefined;
   onClose: () => void;
}










// ============================================================
// TIPOS DEL SNAPSHOT DE PRECIO
// ============================================================
// Lo envía el frontend al server action cuando se confirma el pago.
// El server action lo pasa tal cual a la RPC update_office_order_data.
// La RPC lo inserta en:
//   - entry_order_price_snapshot (cabecera, 1 fila)
//   - entry_order_fee_snapshot (detalle, N filas)
// ============================================================

// ------------------------------------------------------------
// FEE (una fila de entry_order_fee_snapshot)
// ------------------------------------------------------------
export interface PriceSnapshotFeePayload {
  // Identificación congelada del fee
  feeName: string
  feeDescription: string | null

  // Edad del vehículo al momento de la orden (misma para todos los fees)
  vehicleAgeYears: number | null

  // Rango de edad del fee (congelado, por si cambia en el futuro)
  vehicleAgeFrom: number | null
  vehicleAgeTo: number | null

  // Montos congelados
  feeAmount: number
  ivaPercentage: number | null
  ivaAmount: number
  feeTotal: number
}

// ------------------------------------------------------------
// CABECERA (una fila de entry_order_price_snapshot)
// ------------------------------------------------------------
export interface PriceSnapshotPayload {
  // Rate congelado
  rateName: string
  basePrice: number
  baseIvaPercentage: number | null
  baseIvaAmount: number

  // Agregados calculados por el frontend
  feesSubtotal: number
  feesIvaTotal: number
  subtotal: number
  ivaTotal: number
  total: number

  // Fees aplicados
  fees: PriceSnapshotFeePayload[]
}
















export default function OfficeOrderForm({
  orden,
  tenantId,
  onClose,
}: OfficeOrderFormProps) {
  const contextRecived = useContext(PermissionsContext);

  const tenantModules = contextRecived?.PermissionsContextValue.tenantModules;
  const tenant_name = contextRecived?.PermissionsContextValue.tenantObject?.domain;

  const hasFullInfoModule = tenantModules?.some(
    (module) =>
      module.code === "full_info_module" &&
      module.is_active &&
      module.is_enabled,
  );

  const queryClient = useQueryClient();

  // 1. Traemos las compañías de forma limpia con TanStack Query
  const { data: companies } = useCompanies();

  // 2. Encontramos de forma síncrona y directa el ID inicial de la empresa basado en el NIT de la orden
  const initialCompanyId =
    companies?.find((company) => company.nit === orden.company_nit_snapshot)
      ?.id ?? null;

  // Estado para cuando el usuario seleccione otra empresa de forma manual
  const [userSelectedCompanyId, setUserSelectedCompanyId] = useState<
    string | null | undefined
  >(undefined);

  const selectedCompanyId =
    userSelectedCompanyId === undefined
      ? initialCompanyId
      : userSelectedCompanyId;

  const [showErrorDialog, setShowErrorDialog] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [serverError, setServerError] = useState<$ZodIssue[] | null | string>(
    null,
  );

  // Inicialización limpia del estado con los datos que ya vienen en la orden
  const [formData, setFormData] = useState<OfficeFormState>({
    oficina_pin: orden.oficina_pin || "",
    oficina_consecutivo_factura: orden.oficina_consecutivo_factura || "",
    se_compro_soat: orden.se_compro_soat || false,
    oficina_comentario: orden.oficina_comentario || "", 
  });

  const [payments, setPayments] = useState<EntryOrderPaymentDetail[]>(
    orden.payments ?? [],
  );

  const [selectedRateId, setSelectedRateId] = useState<string | null>(null);

  const {
    data: orderRates,
    isLoading: isLoadingOrderRate,
    isFetching: isFetchingOrderRate,
    error: orderRateError,
    isError: isOrderRateError,
  } = useOrderRate({
    companyId: selectedCompanyId,
    orderId: orden.id,
  });

  //console.log("Rate completo, con toda la info desglosada: ", orderRates);

  const selectedRateIdFromOrder = orden.vehicle_service_rate_id;

  const selectedRate =
    orderRates?.find(
      (rate) => rate.rate_id === (selectedRateId ?? selectedRateIdFromOrder),
    ) ?? orderRates?.[0];

  const rateItems = [
    { label: "Seleccione una tarifa", value: null },
    ...(orderRates?.map((rate) => ({
      label: `$${rate.totalPrice.toLocaleString("es-CO")}`,
      value: rate.rate_id,
    })) ?? []),
  ];

 const handleChange = (
  e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>
) => {
  const { name, value, type } = e.target;

  setFormData((prev) => ({
    ...prev,
    [name]: type === "number" ? (value === "" ? 0 : Number(value)) : value,
  }));
};

  const handleSwitchChange = (checked: boolean) => {
    setFormData((prev) => ({ ...prev, se_compro_soat: checked }));
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    e.stopPropagation();

    setIsSubmitting(true);
    setServerError(null);

    if (formData.oficina_consecutivo_factura.trim() === "" && tenant_name !== "autobig") {
      alert("No se ha colocado un consecutivo de factura");
      setIsSubmitting(false);
      return;
    }

    if (formData.oficina_pin.trim() === "" && orden.service_type === "RTM") {
      alert("No se ha ingresado un pin");
      setIsSubmitting(false);
      return;
    }



    if (
      payments.length === 0 ||
      payments.some(
        (payment) =>
          !payment.payment_method ||
          payment.monto_bruto === null ||
          payment.monto_bruto === undefined ||
          payment.monto_bruto < 0,
      )
    ) {
      alert(
        "Debe registrar al menos un método de pago y todos los pagos deben tener un valor.",
      );
      setIsSubmitting(false);
      return;
    }


    if (!selectedRate) {
      alert("Debe seleccionar una tarifa para la orden.");
      setIsSubmitting(false);
      return;
    }

    try {
      const isReinspeccion = orden.es_reinspeccion === true;
      const finalPayments = isReinspeccion ? [] : payments;



const priceSnapshot: PriceSnapshotPayload | null = isReinspeccion
  ? null
  : {
      rateName: selectedRate.name,
      basePrice: selectedRate.base_price,
      baseIvaPercentage: selectedRate.iva_percentage,
      baseIvaAmount: selectedRate.baseIvaAmount,
      feesSubtotal: selectedRate.feesSubtotal,
      feesIvaTotal: selectedRate.feesIvaTotal,
      subtotal: selectedRate.subtotal,
      ivaTotal: selectedRate.ivaTotal,
      total: selectedRate.totalPrice,
      fees: selectedRate.fees.map((fee) => ({
        feeName: fee.name,
        feeDescription: fee.description,
        vehicleAgeYears: selectedRate.vehicle_age_years,
        vehicleAgeFrom: fee.vehicle_age_from,
        vehicleAgeTo: fee.vehicle_age_to,
        feeAmount: fee.fee_amount,
        ivaPercentage: fee.iva_percentage,
        ivaAmount: fee.iva_amount,
        feeTotal: fee.fee_total,
      })),
    }






      const { data, error } = await insertOficinaData({
        orderId: orden.id,
        formData: formData,
        payments: finalPayments,
        vehicleServiceRateId: selectedRate.rate_id,
        ratePriceSnapshot: isReinspeccion ? 0 : selectedRate.totalPrice,
        service_type: orden.service_type,
        companyId: selectedCompanyId,
        // 👇 NUEVO: desglose completo para el snapshot
        priceSnapshot,
        tenant_name: tenant_name ?? "",
      });

      if (error || !data) {
        setServerError(error);
        setShowErrorDialog(true);
        return;
      }

      queryClient.invalidateQueries({
        queryKey: ["entry_orders", "list"],
      });

      alert(data);

       onClose?.();
    } catch (error: unknown) {
      alert("Ocurrio un error inesperado en la validacion: " + error);
    } finally {
      setIsSubmitting(false);
    }
  };

  const totalPayments = payments.reduce(
    (total, payment) => total + (Number(payment.monto_bruto) || 0),
    0,
  );

  const totalToPay = selectedRate?.totalPrice ?? 0;
  const paymentMatches = totalPayments === totalToPay;

  return (
    <form onSubmit={handleSubmit} className="space-y-5">
      {/* SECCIÓN 2: INFORMACIÓN MODIFICABLE (FORMULARIO) */}
      <div className="bg-muted/50 p-4 rounded-xl border border-border space-y-4">
        <span className="text-xs font-bold text-muted-foreground uppercase tracking-wider block border-b border-border pb-1.5">
          Datos de Facturación y Operación
        </span>

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
          {/* Input PIN */}
          <div className="space-y-1.5">
            <Label
              htmlFor="oficina_pin"
              className="text-foreground text-xs font-semibold"
            >
              PIN RUNT / Operación
            </Label>

            <Input
              id="oficina_pin"
              name="oficina_pin"
              placeholder="Ingrese el PIN asignado"
              value={formData.oficina_pin}
              onChange={handleChange}
              className="bg-background h-10 text-xs"
              disabled={
                orden.estado_orden === "finalizada" ||
                orden.estado_orden === "anulada" ||
                orden.es_reinspeccion ||
                orden.service_type !== "RTM"
              }
            />
          </div>

          {/* Input Consecutivo Factura */}
          <div className="space-y-1.5">
            <Label
              htmlFor="oficina_consecutivo_factura"
              className="text-foreground text-xs font-semibold"
            >
              Consecutivo Factura
            </Label>

            <Input
              id="oficina_consecutivo_factura"
              name="oficina_consecutivo_factura"
              placeholder="Ej: FE-1042"
              value={formData.oficina_consecutivo_factura}
              onChange={handleChange}
              className="bg-background h-10 text-xs"
              disabled={
                orden.estado_orden === "finalizada" ||
                orden.estado_orden === "anulada" ||
                orden.es_reinspeccion ||
                tenant_name === "autobig"
              }
            />
          </div>

          {/* Valor a pagar */}
          <div className="space-y-1.5">
            <Label className="text-foreground text-xs font-semibold">
              VALOR A PAGAR
            </Label>

            {isLoadingOrderRate || isFetchingOrderRate ? (
              <div className="flex items-center gap-2 h-10 text-xs text-muted-foreground">
                <Loader2 className="h-4 w-4 animate-spin" />
                Consultando tarifas...
              </div>
            ) : orderRateError || !orderRates?.length ? (
              <p className="text-xs font-medium text-red-600 dark:text-red-400">
                No hay tarifas configuradas para este vehículo.
              </p>
            ) : (
              <Select
                items={rateItems}
                value={selectedRate?.rate_id ?? null}
                onValueChange={setSelectedRateId}
              >
                <SelectTrigger className="w-full bg-background h-10 text-xs">
                  <SelectValue />
                </SelectTrigger>

                <SelectContent>
                  <SelectGroup>
                    <SelectLabel>Tarifas disponibles</SelectLabel>

                    {rateItems.map((item) => (
                      <SelectItem
                        key={item.value ?? "empty"}
                        value={item.value}
                      >
                        {item.label}
                      </SelectItem>
                    ))}
                  </SelectGroup>
                </SelectContent>
              </Select>
            )}
          </div>

          {/* Total ingresado */}
          <div className="space-y-1.5">
            <Label className="text-foreground text-xs font-semibold">
              TOTAL INGRESADO
            </Label>

            <div
              className={`rounded-md h-10 flex items-center px-3 border ${
                paymentMatches
                  ? "bg-emerald-50 dark:bg-emerald-950/30 border-emerald-200 dark:border-emerald-800"
                  : "bg-amber-50 dark:bg-amber-950/30 border-amber-200 dark:border-amber-800"
              }`}
            >
              <span
                className={`text-sm font-bold ${
                  paymentMatches
                    ? "text-emerald-700 dark:text-emerald-300"
                    : "text-amber-700 dark:text-amber-300"
                }`}
              >
                ${totalPayments.toLocaleString("es-CO")}
              </span>
            </div>
          </div>

          <div className="sm:col-span-2">
            <CompanyRateSelectorSingle
              value={selectedCompanyId}
              onValueChange={setUserSelectedCompanyId}
              disabled={
                orden.estado_orden === "finalizada" ||
                orden.estado_orden === "anulada" ||
                orden.es_reinspeccion
              }
            />
          </div>

          {/* Métodos de pago */}
          <div className="sm:col-span-2">
            <OrderPayments
              payments={payments}
              setPayments={setPayments}
              disabled={
                orden.estado_orden === "finalizada" ||
                orden.estado_orden === "anulada" ||
                orden.es_reinspeccion
              }
              tenantName = {tenant_name ?? ""}
            />
          </div>
        </div>

        {/* Switch con fondo condicional dinámico */}
        <div
          className={`flex items-center justify-between p-3 rounded-lg border transition-colors duration-200 mt-1 ${
            formData.se_compro_soat
              ? "bg-emerald-50 border-emerald-300 text-emerald-900 dark:bg-amber-950/60 dark:border-amber-700/80 dark:text-amber-100"
              : "bg-background border-border"
          }`}
        >
          <div className="space-y-0.5 pr-2">
            <Label
              htmlFor="se_compro_soat"
              className={`text-xs font-bold transition-colors ${
                formData.se_compro_soat
                  ? "text-emerald-950 dark:text-amber-100"
                  : "text-foreground"
              }`}
            >
              ¿Se gestionó SOAT en el CDA?
            </Label>

            <p
              className={`text-[11px] leading-tight transition-colors ${
                formData.se_compro_soat
                  ? "text-emerald-700 dark:text-amber-300/80"
                  : "text-muted-foreground"
              }`}
            >
              Active si el cliente adquirió la póliza aquí.
            </p>
          </div>

          <Switch
            id="se_compro_soat"
            checked={formData.se_compro_soat}
            onCheckedChange={handleSwitchChange}
            disabled={
              orden.estado_orden === "finalizada" ||
              orden.estado_orden === "anulada" ||
              orden.es_reinspeccion
            }
          />
        </div>
      </div>

      {/* Comentarios de oficina */}
<div className="space-y-1.5">
  <Label
    htmlFor="oficina_comentario"
    className="text-foreground text-xs font-semibold"
  >
    Comentarios de oficina
  </Label>

  <textarea
    id="oficina_comentario"
    name="oficina_comentario"
    placeholder="Escriba aquí las observaciones o comentarios de la oficina..."
    value={formData.oficina_comentario}
    onChange={handleChange}
    disabled={
  orden.estado_orden === "finalizada" ||
  orden.estado_orden === "anulada" ||
  orden.es_reinspeccion
}
    rows={3}
    className="w-full rounded-md border border-input bg-background px-3 py-2 text-xs shadow-xs placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:cursor-not-allowed disabled:opacity-50 resize-y"
  />
</div>

      {/* DOCUMENTOS */}
      {hasFullInfoModule && (
        <div className="flex flex-col gap-1.5 text-center">
          <span className="text-[11px] font-bold text-muted-foreground uppercase tracking-wider">
            Visor de Documentos Públicos
          </span>

          <div className="flex items-center justify-center gap-3 p-2.5 bg-muted rounded-xl border border-border">
            <OrderViewPDF orderId={orden.id} tenantId={tenantId} />
            <OrderDownloadPDF orderId={orden.id} tenantId={tenantId} />
          </div>
        </div>
      )}

      {/* BOTONES */}
      <div
        className={`flex flex-col items-center justify-center p-4 rounded-xl border w-full transition-colors duration-200 ${
          orden.estado_orden === "finalizada" ||
          orden.estado_orden === "anulada"
            ? "bg-destructive/5 border-destructive/20"
            : "bg-muted/30 border-border"
        }`}
      >
        {orden.estado_orden === "finalizada" ||
        orden.estado_orden === "anulada" ? (
          <div className="flex items-center gap-2 text-xs font-semibold text-destructive bg-destructive/10 px-4 py-2 rounded-lg border border-destructive/20 shadow-xs animate-fade-in select-none text-center">
            <Ban className="h-4 w-4 shrink-0" />
            <span>
              {orden.estado_orden === "anulada"
                ? "Esta orden ya fue anulada"
                : "No se pueden modificar ni anular los datos porque la orden ya se encuentra FINALIZADA"}
            </span>
          </div>
        ) : (
          <div className="flex flex-col sm:flex-row items-center justify-between gap-3 w-full">
            <div className="w-full sm:w-auto order-2 sm:order-1">
              <CancelOrder orden={orden} tenantId={tenantId} />
            </div>

            <div className="w-full sm:w-auto order-1 sm:order-2">
              <Button
                type="submit"
                disabled={
                  isSubmitting ||
                  (orden.estado_orden === "en_prueba" &&
                    orden.es_reinspeccion) ||
                  (orden.service_type !== "preventiva" && isOrderRateError) ||
                  (orden.service_type !== "preventiva" &&
                    (isLoadingOrderRate || isFetchingOrderRate))
                }
                className="w-full sm:w-auto bg-emerald-600 hover:bg-emerald-700 disabled:bg-emerald-600/70 disabled:cursor-not-allowed text-white font-bold h-10 text-xs transition-all rounded-lg shadow-sm gap-2 px-5"
              >
                {isSubmitting ? (
                  <>
                    <Loader2 className="h-4 w-4 animate-spin" />
                    <span>Procesando pago...</span>
                  </>
                ) : isLoadingOrderRate || isFetchingOrderRate ? (
                  <>
                    <Loader2 className="h-4 w-4 animate-spin" />
                    <span>Consultando precio...</span>
                  </>
                ) : (
                  <>
                    <Save className="h-4 w-4" />
                    <span>Confirmar Información de Pago</span>
                  </>
                )}
              </Button>
            </div>
          </div>
        )}
      </div>

      <ZodErrorDialog
        isOpen={showErrorDialog}
        setIsOpen={setShowErrorDialog}
        errors={serverError}
      />
    </form>
  );
}
