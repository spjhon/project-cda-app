"use client";

import {
  officeOrderSchema,
  priceSnapshotSchema,
} from "@/lib/zod-schemas/oficinaInfo-schema";

import { createSupabaseBrowserClient } from "../supabase/client";
import { Database, Json } from "../../../supabase/types/database.types";
import {
  OfficeFormState,
  PriceSnapshotPayload,
} from "@/components/dashboard/oficina/OfficeOrderForm";
import { EntryOrderPaymentDetail } from "@/types/functions_types";


interface UpdateOfficeOrderArgs {
  orderId: string;
  formData: OfficeFormState;
  payments: EntryOrderPaymentDetail[];
  vehicleServiceRateId: string;
  ratePriceSnapshot: number;
  service_type: Database["public"]["Enums"]["service_type_enum"];
  companyId: string | null;
  priceSnapshot: PriceSnapshotPayload | null;
  tenant_name: string;
}

export async function insertOficinaData({
  orderId,
  formData,
  payments,
  vehicleServiceRateId,
  ratePriceSnapshot,
  service_type,
  companyId,
  priceSnapshot,
  tenant_name
}: UpdateOfficeOrderArgs) {




 



  if (!orderId || orderId === "") {
    return {
      data: null,
      error: "Error: No hay una orden de entrada valida",
    };
  }

  if (formData.oficina_consecutivo_factura.trim() === "" && tenant_name !== "autobig") {
    return {
      data: null,
      error: "Error: No hay consecutivo de factura",
    };
  }

  if (formData.oficina_pin.trim() === "" && service_type === "RTM") {
    return {
      data: null,
      error: "Error: No se ha registrado un pin",
    };
  }

  if (!vehicleServiceRateId) {
    return {
      data: null,
      error: "Error: No se ha seleccionado una tarifa",
    };
  }

  if (ratePriceSnapshot < 0) {
    return {
      data: null,
      error: "Error: El valor de la tarifa no es válido",
    };
  }

  const invalidPayment = payments.some(
  (payment) =>
    !payment.payment_method ||
    payment.monto_bruto === null ||
    payment.monto_bruto === undefined ||
    Number.isNaN(Number(payment.monto_bruto)) ||
    Number(payment.monto_bruto) < 0,
)

  if (invalidPayment) {
    return {
      data: null,
      error: "Error: Todos los pagos deben tener un método seleccionado.",
    };
  }

  const cardWithoutVoucher = payments.some(
    (payment) =>
      (payment.payment_method === "tarjeta_debito" ||
        payment.payment_method === "tarjeta_credito") &&
      !payment.num_comprobante?.trim(),
  );

  if (cardWithoutVoucher  && tenant_name !== "autobig") {
    return {
      data: null,
      error:
        "Error: Los pagos con tarjeta débito o crédito requieren un número de voucher o comprobante.",
    };
  }

  // Validación estricta con Zod
  const validatedFields = officeOrderSchema.safeParse({
    ...formData,
    service_type,
  });

  if (!validatedFields.success) {
    return {
      data: null,
      error: validatedFields.error.issues,
    };
  }

  // ------------------------------------------------------------
  // Validar priceSnapshot (solo si viene, no es reinspección)
  // ------------------------------------------------------------
  if (priceSnapshot !== null) {
    const validatedSnapshot = priceSnapshotSchema.safeParse(priceSnapshot);

    if (!validatedSnapshot.success) {
      return {
        data: null,
        error: validatedSnapshot.error.issues,
      };
    }
  }

  // Inicialización del cliente de Supabase
  const supabaseBrowser = createSupabaseBrowserClient();

  // Invocación del RPC
  const { data: officeUpdatedData, error } = await supabaseBrowser.rpc(
    "update_office_order_data",
    {
      p_order_id: orderId,
      p_pin: formData.oficina_pin,
      p_consecutivo_factura: validatedFields.data.oficina_consecutivo_factura,
      p_se_compro_soat: validatedFields.data.se_compro_soat,
      p_vehicle_service_rate_id: vehicleServiceRateId,
      p_rate_price_snapshot: ratePriceSnapshot,
      // ✅ Parámetro independiente del RPC
      p_company_id: companyId!,
      p_payments: payments.map((payment) => ({
        paymentMethod: payment.payment_method,
        amount: payment.monto_bruto,
        receiptNumber: payment.num_comprobante ?? null,
      })),
      p_price_snapshot: priceSnapshot as unknown as Json,
      p_oficina_comentario: validatedFields.data.oficina_comentario
    },
  );

  // Gestión de errores provenientes de PostgreSQL
  if (error) {
    return {
      data: null,
      error: error.message,
    };
  }

  console.log("Datos de liquidación de oficina actualizados correctamente");
  console.log(`Orden ID: ${orderId}`);

  return {
    data: `Exito: ${officeUpdatedData}`,
    error: null,
  };
}
