"use client";

import { useContext, useState } from "react";
import {
  Calendar,
  Calculator,
  Banknote,
  CreditCard,
  Wallet,
  Upload,
  Trash2,
  Loader2,
  RefreshCw,
  Ban,
} from "lucide-react";

import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Button } from "@/components/ui/button";
import { Separator } from "@/components/ui/separator";
import { PermissionsContext } from "@/contexts/PermissionsLoaderContext";
import { cashClosureSchema } from "@/lib/zod-schemas/validaciones-formularios/cashClosureSchema";
import { GenericErrorDialog } from "@/components/feedbackDialogs/GenericErrorDialog";
import { useDailySystemTotal } from "@/lib/client-actions/useDailySystemTotal";
import { useCreateCashClosure } from "@/lib/client-actions/useCreateCashClosure";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";
import { GenericSuccessDialog } from "@/components/feedbackDialogs/GenericSuccessDialog";
import { UseQueryResult } from "@tanstack/react-query";
import { Database } from "../../../../supabase/types/database.types";
import { GenericConfirmDialog } from "@/components/feedbackDialogs/GenericConfirmDialog";
import { useCancelCashClosure } from "@/lib/client-actions/useCancelCashClosure ";

const convertToCompressedJpeg = (file: File): Promise<File> => {
  return new Promise((resolve, reject) => {
    const img = new Image();
    const objectUrl = URL.createObjectURL(file);

    img.onload = () => {
      URL.revokeObjectURL(objectUrl);

      const canvas = document.createElement("canvas");
      canvas.width = img.width;
      canvas.height = img.height;

      const ctx = canvas.getContext("2d");
      if (!ctx) {
        reject(new Error("No se pudo crear el contexto del canvas"));
        return;
      }

      ctx.fillStyle = "#FFFFFF";
      ctx.fillRect(0, 0, canvas.width, canvas.height);
      ctx.drawImage(img, 0, 0);

      canvas.toBlob(
        (blob) => {
          if (!blob) {
            reject(new Error("No se pudo comprimir la imagen"));
            return;
          }
          const newFile = new File(
            [blob],
            file.name.replace(/\.\w+$/, ".jpg"),
            {
              type: "image/jpeg",
              lastModified: Date.now(),
            },
          );
          resolve(newFile);
        },
        "image/jpeg",
        0.8,
      );
    };

    img.onerror = () => {
      URL.revokeObjectURL(objectUrl);
      reject(new Error("No se pudo cargar la imagen"));
    };

    img.src = objectUrl;
  });
};

type CashClosureRow = Database["public"]["Tables"]["cash_closures"]["Row"];
type ServiceType = Database["public"]["Enums"]["service_type_enum"];

interface CierreCajaComponentProps {
  cashClosureQuery: UseQueryResult<CashClosureRow | null, Error>;
  initialJasperUrl: string | null;
  initialAccountingUrl: string | null;
  fecha: string;
  onFechaChange: (fecha: string) => void;
  serviceType: ServiceType;
  onServiceTypeChange: (service: ServiceType) => void;
}

export default function CierreCajaComponent({
  cashClosureQuery,
  initialJasperUrl,
  initialAccountingUrl,
  fecha,
  onFechaChange,
  serviceType,
}: CierreCajaComponentProps) {
  const permissionsContext = useContext(PermissionsContext);
  const createClosure = useCreateCashClosure();
  const cancelClosure = useCancelCashClosure();

  const nameStaff = permissionsContext?.PermissionsContextValue.user.name;
  const typeDocumentStaff =
    permissionsContext?.PermissionsContextValue.user.document_type;
  const numberDocumentStaff =
    permissionsContext?.PermissionsContextValue.user.document_number;
  const tenant_id =
    permissionsContext?.PermissionsContextValue.tenantObject?.id;

  const existingClosure = cashClosureQuery.data;

  // Estados locales: undefined indica que el usuario aún no ha editado ese campo
  // y debe reflejar lo que venga desde el padre sin desmontar el componente
  const [editedEfectivo, setEditedEfectivo] = useState<string | undefined>(
    undefined,
  );
  const [editedTarjetas, setEditedTarjetas] = useState<string | undefined>(
    undefined,
  );
  const [editedCredito, setEditedCredito] = useState<string | undefined>(
    undefined,
  );
  const [editedNotas, setEditedNotas] = useState<string | undefined>(undefined);
  const [editedJasperImage, setEditedJasperImage] = useState<
    File | string | null | undefined
  >(undefined);
  const [editedAccountingImage, setEditedAccountingImage] = useState<
    File | string | null | undefined
  >(undefined);

  const [isCancelDialogOpen, setIsCancelDialogOpen] = useState(false);
  const [isConfirmDialogOpen, setIsConfirmDialogOpen] = useState(false);

  // Valores efectivos sincronizados
  const efectivo =
    editedEfectivo ??
    (existingClosure ? String(existingClosure.cash_amount) : "");
  const tarjetas =
    editedTarjetas ??
    (existingClosure ? String(existingClosure.card_amount) : "");
  const credito =
    editedCredito ??
    (existingClosure ? String(existingClosure.credit_amount) : "");
  const notas = editedNotas ?? existingClosure?.notes ?? "";
  const jasperImage =
    editedJasperImage !== undefined ? editedJasperImage : initialJasperUrl;
  const accountingImage =
    editedAccountingImage !== undefined
      ? editedAccountingImage
      : initialAccountingUrl;

  const [isErrorDialogOpen, setIsErrorDialogOpen] = useState(false);
  const [errorsList, setErrorsList] = useState<string[] | string | null>(null);
  const [isSuccessDialogOpen, setIsSuccessDialogOpen] = useState(false);
  const [successMessages, setSuccessMessages] = useState<string[] | null>(null);

  const {
    data: totalSistema = 0,
    isLoading: isLoadingSystemTotal,
    isFetching: isFetchingSystemTotal,
    isError: isErrorSystemTotal,
    error: systemTotalError,
    refetch: refetchSystemTotal,
  } = useDailySystemTotal({
    tenantId: tenant_id,
    fecha,
  });

  const totalUsuario =
    Number(efectivo || 0) + Number(tarjetas || 0) + Number(credito || 0);

  const totalCuadra = totalUsuario === totalSistema;

  const handlePasteImage = async (
    e: React.ClipboardEvent<HTMLDivElement>,
    setImage: (img: File | string | null | undefined) => void,
  ) => {
    const items = e.clipboardData?.items;
    if (!items) return;

    for (let i = 0; i < items.length; i++) {
      if (items[i].type.includes("image")) {
        const rawFile = items[i].getAsFile();
        if (rawFile) {
          e.preventDefault();
          try {
            const compressed = await convertToCompressedJpeg(rawFile);
            setImage(compressed);
          } catch (err) {
            console.error("Error comprimiendo imagen:", err);
          }
          break;
        }
      }
    }
  };




  const handleOpenConfirmModal = () => {
    setErrorsList(null);

    const contextErrors: string[] = [];
    if (!tenant_id) contextErrors.push("Falta el tenant_id del usuario.");
    if (!nameStaff)
      contextErrors.push("Falta el nombre del usuario que realiza el cierre.");
    if (!typeDocumentStaff)
      contextErrors.push("Falta el tipo de documento del usuario.");
    if (!numberDocumentStaff)
      contextErrors.push("Falta el número de documento del usuario.");
    if (!jasperImage)
      contextErrors.push(
        "Debes adjuntar el comprobante de la entidad recaudadora.",
      );
    if (!accountingImage)
      contextErrors.push(
        "Debes adjuntar el comprobante del software contable (Siigo).",
      );
    if (!fecha) contextErrors.push("Falta la fecha del cierre.");

    if (contextErrors.length > 0) {
      setErrorsList(contextErrors);
      setIsErrorDialogOpen(true);
      return;
    }

    const totalRegistered =
      Number(efectivo || 0) + Number(tarjetas || 0) + Number(credito || 0);

    const validation = cashClosureSchema.safeParse({
      tenant_id: tenant_id!,
      service_type: serviceType,
      closure_date: fecha,
      cash_amount: Number(efectivo || 0),
      card_amount: Number(tarjetas || 0),
      credit_amount: Number(credito || 0),
      total_registered: totalRegistered,
      total_system: totalSistema,
      difference: totalRegistered - totalSistema,
      closed_by_name: nameStaff!,
      closed_by_document_type: typeDocumentStaff!,
      closed_by_document_number: numberDocumentStaff!,
      notes: notas.trim() || null,
      jasper_screenshot_path: "pending",
      accounting_screenshot_path: "pending",
    });

    if (!validation.success) {
      setErrorsList(validation.error.issues.map((issue) => issue.message));
      setIsErrorDialogOpen(true);
      return;
    }

    setIsConfirmDialogOpen(true);
  };








  const handleConfirmClosure = async () => {
    setErrorsList(null);

    const contextErrors: string[] = [];
    if (!tenant_id) contextErrors.push("Falta el tenant_id del usuario.");
    if (!nameStaff)
      contextErrors.push("Falta el nombre del usuario que realiza el cierre.");
    if (!typeDocumentStaff)
      contextErrors.push("Falta el tipo de documento del usuario.");
    if (!numberDocumentStaff)
      contextErrors.push("Falta el número de documento del usuario.");
    if (!jasperImage)
      contextErrors.push(
        "Debes adjuntar el comprobante de la entidad recaudadora.",
      );
    if (!accountingImage)
      contextErrors.push(
        "Debes adjuntar el comprobante del software contable (Siigo).",
      );
    if (!fecha) contextErrors.push("Falta la fecha del cierre.");

    if (contextErrors.length > 0) {
      setErrorsList(contextErrors);
      setIsErrorDialogOpen(true);
      return;
    }

    const totalRegistered =
      Number(efectivo || 0) + Number(tarjetas || 0) + Number(credito || 0);

    const payloadForValidation = {
      tenant_id: tenant_id!,
      service_type: serviceType,
      closure_date: fecha,
      cash_amount: Number(efectivo || 0),
      card_amount: Number(tarjetas || 0),
      credit_amount: Number(credito || 0),
      total_registered: totalRegistered,
      total_system: totalSistema,
      difference: totalRegistered - totalSistema,
      closed_by_name: nameStaff!,
      closed_by_document_type: typeDocumentStaff!,
      closed_by_document_number: numberDocumentStaff!,
      notes: notas.trim() || null,
      jasper_screenshot_path: "pending",
      accounting_screenshot_path: "pending",
    };

    const validation = cashClosureSchema.safeParse(payloadForValidation);

    if (!validation.success) {
      const zodErrors = validation.error.issues.map((issue) => issue.message);
      setErrorsList(zodErrors);
      setIsErrorDialogOpen(true);
      return;
    }

    const supabase = createSupabaseBrowserClient();
    const bucket = "cash-closure-evidence";

    let jasperPath = existingClosure?.jasper_screenshot_path ?? "";
    let accountingPath = existingClosure?.accounting_screenshot_path ?? "";
    let jasperUploaded = false;
    let accountingUploaded = false;
    const uniqueId = `${Date.now()}-${Math.random().toString(36).substring(2, 10)}`;

    try {
      if (jasperImage instanceof File) {
        jasperPath = `${tenant_id}/${fecha}-EvidenciaRecaudo-${uniqueId}.jpg`;
        const { error: jasperUploadError } = await supabase.storage
          .from(bucket)
          .upload(jasperPath, jasperImage, {
            contentType: "image/jpeg",
            upsert: false,
          });

        if (jasperUploadError) {
          throw new Error(
            "No se pudo subir la evidencia de recaudo: " +
              jasperUploadError.message,
          );
        }
        jasperUploaded = true;
      }

      if (accountingImage instanceof File) {
        accountingPath = `${tenant_id}/${fecha}-EvidenciaFacturacion-${uniqueId}.jpg`;
        const { error: accountingUploadError } = await supabase.storage
          .from(bucket)
          .upload(accountingPath, accountingImage, {
            contentType: "image/jpeg",
            upsert: false,
          });

        if (accountingUploadError) {
          throw new Error(
            "No se pudo subir la evidencia de facturación: " +
              accountingUploadError.message,
          );
        }
        accountingUploaded = true;
      }

      const finalPayload = {
        ...validation.data,
        jasper_screenshot_path: jasperPath,
        accounting_screenshot_path: accountingPath,
      };

      await createClosure.mutateAsync(finalPayload);
      setIsConfirmDialogOpen(false);

      setSuccessMessages([
        `Cierre de caja registrado correctamente para el día ${fecha}.`,
        `Total registrado: $${totalRegistered.toLocaleString("es-CO")}`,
        `Total del sistema: $${totalSistema.toLocaleString("es-CO")}`,
      ]);
      setIsSuccessDialogOpen(true);

      // Resetea ediciones locales para reflejar los datos recién guardados desde la query
      setEditedEfectivo(undefined);
      setEditedTarjetas(undefined);
      setEditedCredito(undefined);
      setEditedNotas(undefined);
      setEditedJasperImage(undefined);
      setEditedAccountingImage(undefined);

      jasperUploaded = false;
      accountingUploaded = false;
    } catch (err: unknown) {
      const pathsToRemove: string[] = [];
      if (jasperUploaded) pathsToRemove.push(jasperPath);
      if (accountingUploaded) pathsToRemove.push(accountingPath);

      if (pathsToRemove.length > 0) {
        const { error: removeError } = await supabase.storage
          .from(bucket)
          .remove(pathsToRemove);

        if (removeError) {
          console.error(
            "Error crítico: no se pudieron borrar las imágenes huérfanas:",
            removeError.message,
            "Paths:",
            pathsToRemove,
          );
        }
      }

      const message =
        err instanceof Error
          ? err.message
          : "Ocurrió un error inesperado al registrar el cierre de caja.";

      setErrorsList([message]);
      setIsConfirmDialogOpen(false);
      setIsErrorDialogOpen(true);
    }
  };

  return (
    <div className="p-6 md:p-8 space-y-8 max-w-6xl mx-auto">
      {/* ENCABEZADO */}
      <header className="space-y-1.5">
        <h1 className="text-2xl font-bold tracking-tight text-foreground">
          Cierre de Caja Diario
        </h1>
        <p className="text-sm text-muted-foreground max-w-2xl">
          Cierre de caja diario solo para el servicio de RTM. Registra los
          montos recaudados y adjunta los comprobantes correspondientes.
        </p>
      </header>

      {/* TARJETA PRINCIPAL */}
      <Card className="border-border/60 shadow-xs">
        <CardHeader className="pb-4">
          <div className="flex items-center gap-2">
            <Calculator className="size-5 text-primary" />
            <CardTitle className="text-base font-semibold">
              Cierre diario servicio RTM
            </CardTitle>
          </div>
          <CardDescription>
            Completa la fecha, los montos y adjunta los comprobantes del día.
          </CardDescription>
        </CardHeader>

        <CardContent className="space-y-6">
          {/* FECHA */}
          <div className="space-y-2">
            <Label
              htmlFor="fecha"
              className="text-xs font-bold uppercase tracking-wider text-muted-foreground"
            >
              Fecha del cierre
            </Label>
            <div className="flex items-center gap-2 max-w-xs">
              <Calendar className="size-4 text-muted-foreground" />
              <Input
                id="fecha"
                type="date"
                value={fecha}
                max={new Date().toLocaleDateString("en-CA", {
                  timeZone: "America/Bogota",
                })}
                onChange={(e) => {
                  onFechaChange(e.target.value);
                  setEditedEfectivo(undefined);
                  setEditedTarjetas(undefined);
                  setEditedCredito(undefined);
                  setEditedNotas(undefined);
                  setEditedJasperImage(undefined);
                  setEditedAccountingImage(undefined);
                }}
                className="h-10"
              />
            </div>
          </div>

          <Separator className="bg-border/60" />

          {/* MONTOS */}
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
            {/* RECAUDADO POR EL SISTEMA */}
            <div className="flex flex-col gap-1.5 p-3 rounded-lg border border-border/40 bg-muted/15 min-h-18">
              <div className="flex items-center justify-between">
                <span className="text-[10px] uppercase font-bold text-muted-foreground/80 tracking-wider">
                  Recaudado por el sistema
                </span>

                <Button
                  type="button"
                  variant="ghost"
                  size="icon"
                  onClick={() => refetchSystemTotal()}
                  disabled={isLoadingSystemTotal}
                  className="h-5 w-5 text-muted-foreground hover:text-foreground"
                  title="Actualizar total"
                >
                  <RefreshCw
                    className={`size-3 ${isFetchingSystemTotal ? "animate-spin" : ""}`}
                  />
                </Button>
              </div>

              {isLoadingSystemTotal ? (
                <div className="flex items-center gap-2 text-muted-foreground">
                  <Loader2 className="size-4 animate-spin" />
                  <span className="text-xs">Cargando...</span>
                </div>
              ) : isErrorSystemTotal ? (
                <div className="flex flex-col gap-1">
                  <p className="text-xs font-semibold text-destructive">
                    Error al consultar
                  </p>
                  <p className="text-[10px] text-destructive/80 leading-tight">
                    {systemTotalError instanceof Error
                      ? systemTotalError.message
                      : "No se pudo obtener el total."}
                  </p>
                </div>
              ) : (
                <p className="text-xl font-bold tracking-tight text-foreground">
                  ${totalSistema.toLocaleString("es-CO")}
                </p>
              )}
            </div>

            {/* SUMA DE INPUTS DEL USUARIO */}
            <div
              className={`flex flex-col gap-1.5 p-3 rounded-lg border ${
                totalCuadra
                  ? "border-green-600/30 bg-green-600/10 text-green-700 dark:text-green-400"
                  : "border-amber-600/30 bg-amber-600/10 text-amber-700 dark:text-amber-400"
              }`}
            >
              <span className="text-[10px] uppercase font-bold opacity-80 tracking-wider">
                Total registrado por ti
              </span>
              <p className="text-xl font-bold tracking-tight">
                ${totalUsuario.toLocaleString("es-CO")}
              </p>
            </div>

            {/* EFECTIVO */}
            <div className="flex flex-col gap-1.5 p-3 rounded-lg border border-border/40 bg-muted/15">
              <div className="flex items-center gap-1.5">
                <Banknote className="size-3.5 text-muted-foreground" />
                <span className="text-[10px] uppercase font-bold text-muted-foreground/80 tracking-wider">
                  Efectivo
                </span>
              </div>
              <Input
                type="number"
                min="0"
                step="0.01"
                placeholder="0.00"
                value={efectivo}
                onChange={(e) => setEditedEfectivo(e.target.value)}
                className="h-9 font-mono"
              />
            </div>

            {/* TARJETAS */}
            <div className="flex flex-col gap-1.5 p-3 rounded-lg border border-border/40 bg-muted/15">
              <div className="flex items-center gap-1.5">
                <CreditCard className="size-3.5 text-muted-foreground" />
                <span className="text-[10px] uppercase font-bold text-muted-foreground/80 tracking-wider">
                  Tarjetas
                </span>
              </div>
              <Input
                type="number"
                min="0"
                step="0.01"
                placeholder="0.00"
                value={tarjetas}
                onChange={(e) => setEditedTarjetas(e.target.value)}
                className="h-9 font-mono"
              />
            </div>
          </div>

          {/* CRÉDITO */}
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
            <div className="flex flex-col gap-1.5 p-3 rounded-lg border border-border/40 bg-muted/15">
              <div className="flex items-center gap-1.5">
                <Wallet className="size-3.5 text-muted-foreground" />
                <span className="text-[10px] uppercase font-bold text-muted-foreground/80 tracking-wider">
                  Crédito
                </span>
              </div>
              <Input
                type="number"
                min="0"
                step="0.01"
                placeholder="0.00"
                value={credito}
                onChange={(e) => setEditedCredito(e.target.value)}
                className="h-9 font-mono"
              />
            </div>
          </div>

          <Separator className="bg-border/60" />

          {/* ADJUNTOS Y CONFIRMACIÓN */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            {/* SCREENSHOT ENTIDAD RECAUDADORA */}
            <div
              tabIndex={0}
              onPaste={(e) => handlePasteImage(e, setEditedJasperImage)}
              className="flex flex-col gap-2 p-4 rounded-lg border-2 border-dashed border-border bg-muted/5 focus:outline-none focus:ring-2 focus:ring-primary/20"
            >
              <div className="flex items-center gap-2">
                <Upload className="size-4 text-muted-foreground" />
                <span className="text-xs font-bold uppercase tracking-wider text-muted-foreground">
                  Comprobante entidad recaudadora
                </span>
              </div>

              {!jasperImage ? (
                <>
                  <Input
                    type="file"
                    accept="image/*"
                    className="h-9 text-xs"
                    onChange={async (e) => {
                      const file = e.target.files?.item(0);
                      if (!file) return;
                      try {
                        const compressed = await convertToCompressedJpeg(file);
                        setEditedJasperImage(compressed);
                      } catch (err) {
                        console.error(err);
                      }
                    }}
                  />
                  <p className="text-[10px] text-muted-foreground/60">
                    Puedes seleccionar un archivo o hacer clic aquí y presionar
                    Ctrl+V para pegar una captura.
                  </p>
                </>
              ) : (
                <>
                  <div className="relative w-full overflow-hidden rounded-md border bg-background">
                    <img
                      src={
                        jasperImage instanceof File
                          ? URL.createObjectURL(jasperImage)
                          : jasperImage
                      }
                      alt="Miniatura comprobante entidad recaudadora"
                      className="w-full h-40 object-contain"
                    />
                  </div>
                  {jasperImage instanceof File && (
                    <p className="text-xs text-green-600 truncate">
                      {jasperImage.name}
                    </p>
                  )}
                  <Button
                    type="button"
                    variant="destructive"
                    size="sm"
                    onClick={() => setEditedJasperImage(null)}
                    className="w-full h-8 text-xs font-bold uppercase tracking-wider"
                  >
                    <Trash2 className="size-3.5 mr-1.5" />
                    Remover imagen
                  </Button>
                </>
              )}
            </div>

            {/* SCREENSHOT SOFTWARE CONTABLE (SIIGO) */}
            <div
              tabIndex={0}
              onPaste={(e) => handlePasteImage(e, setEditedAccountingImage)}
              className="flex flex-col gap-2 p-4 rounded-lg border-2 border-dashed border-border bg-muted/5 focus:outline-none focus:ring-2 focus:ring-primary/20"
            >
              <div className="flex items-center gap-2">
                <Upload className="size-4 text-muted-foreground" />
                <span className="text-xs font-bold uppercase tracking-wider text-muted-foreground">
                  Comprobante software contable (Siigo)
                </span>
              </div>

              {!accountingImage ? (
                <>
                  <Input
                    type="file"
                    accept="image/*"
                    className="h-9 text-xs"
                    onChange={async (e) => {
                      const file = e.target.files?.item(0);
                      if (!file) return;
                      try {
                        const compressed = await convertToCompressedJpeg(file);
                        setEditedAccountingImage(compressed);
                      } catch (err) {
                        console.error(err);
                      }
                    }}
                  />
                  <p className="text-[10px] text-muted-foreground/60">
                    Puedes seleccionar un archivo o hacer clic aquí y presionar
                    Ctrl+V para pegar una captura.
                  </p>
                </>
              ) : (
                <>
                  <div className="relative w-full overflow-hidden rounded-md border bg-background">
                    <img
                      src={
                        accountingImage instanceof File
                          ? URL.createObjectURL(accountingImage)
                          : accountingImage
                      }
                      alt="Miniatura comprobante software contable"
                      className="w-full h-40 object-contain"
                    />
                  </div>
                  {accountingImage instanceof File && (
                    <p className="text-xs text-green-600 truncate">
                      {accountingImage.name}
                    </p>
                  )}
                  <Button
                    type="button"
                    variant="destructive"
                    size="sm"
                    onClick={() => setEditedAccountingImage(null)}
                    className="w-full h-8 text-xs font-bold uppercase tracking-wider"
                  >
                    <Trash2 className="size-3.5 mr-1.5" />
                    Remover imagen
                  </Button>
                </>
              )}
            </div>
          </div>

          {/* OBSERVACIONES ADICIONALES */}
          <div className="space-y-2">
            <Label
              htmlFor="notas"
              className="text-xs font-bold uppercase tracking-wider text-muted-foreground"
            >
              Observaciones adicionales
            </Label>
            <textarea
              id="notas"
              name="notas"
              rows={3}
              placeholder="Escribe aquí cualquier observación sobre el cierre del día (opcional)..."
              value={notas}
              onChange={(e) => setEditedNotas(e.target.value)}
              className="flex min-h-20 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50 resize-y"
            />
            <p className="text-[10px] text-muted-foreground/70">
              Este campo es opcional. Úsalo para explicar diferencias, novedades
              del día o cualquier detalle relevante.
            </p>
          </div>

          {/* BOTONES DE ACCIÓN */}
          <div className="flex items-center justify-end gap-3 pt-2">
            <Button
              type="button"
              variant="destructive"
              onClick={() => {
                cancelClosure.reset(); // Limpia errores previos si los hubo
                setIsCancelDialogOpen(true);
              }}
              disabled={
                !existingClosure ||
                existingClosure.status === "cancelled" ||
                createClosure.isPending ||
                cancelClosure.isPending
              }
              className="font-bold text-xs uppercase tracking-wider px-5 py-5 rounded-xl flex items-center gap-2 cursor-pointer"
            >
              <Ban className="size-4" />
              Anular cierre
            </Button>

            <Button
              type="button"
              onClick={handleOpenConfirmModal}
              disabled={
                createClosure.isPending ||
                cancelClosure.isPending ||
                Boolean(
                  existingClosure && existingClosure.status !== "cancelled",
                )
              }
              className="bg-primary hover:bg-primary/90 text-primary-foreground font-bold text-xs uppercase tracking-wider px-6 py-5 rounded-xl shadow-md shadow-primary/10 transition-all duration-200 hover:-translate-y-px active:translate-y-px flex items-center gap-2 cursor-pointer"
            >
              {createClosure.isPending ? "Guardando..." : "Confirmar cierre"}
            </Button>
          </div>
        </CardContent>
      </Card>
      <GenericErrorDialog
        isOpen={isErrorDialogOpen}
        setIsOpen={setIsErrorDialogOpen}
        headerText="No se pudo registrar el cierre"
        descriptionText="Revisa los siguientes errores antes de continuar."
        errors={errorsList}
      />
      <GenericSuccessDialog
        isOpen={isSuccessDialogOpen}
        setIsOpen={setIsSuccessDialogOpen}
        headerText="Cierre de caja registrado"
        descriptionText="El cierre se guardó correctamente con sus evidencias."
        messages={successMessages}
      />
      <GenericConfirmDialog
        open={isCancelDialogOpen}
        onOpenChange={setIsCancelDialogOpen}
        title="¿Anular cierre de caja?"
        description="El cierre pasará a estado anulado y podrás registrar uno nuevo para esta fecha. Las evidencias anteriores se conservarán en el historial."
        itemName={`Cierre ${serviceType} — ${fecha}`}
        itemDetails={
          existingClosure
            ? `Total registrado: $${Number(existingClosure.total_registered).toLocaleString("es-CO")} | Cerrado por: ${existingClosure.closed_by_name}`
            : undefined
        }
        confirmText="Sí, anular cierre"
        cancelText="Volver"
        isPending={cancelClosure.isPending}
        error={cancelClosure.error?.message ?? null}
        onConfirm={async () => {
          if (!existingClosure || !tenant_id) return;

          await cancelClosure.mutateAsync({
            closureId: existingClosure.id,
            tenantId: tenant_id,
          });

          // Limpiar ediciones locales y cerrar el modal
          setEditedEfectivo(undefined);
          setEditedTarjetas(undefined);
          setEditedCredito(undefined);
          setEditedNotas(undefined);
          setEditedJasperImage(undefined);
          setEditedAccountingImage(undefined);
          setIsCancelDialogOpen(false);
        }}
      />
           <GenericConfirmDialog
        open={isConfirmDialogOpen}
        onOpenChange={setIsConfirmDialogOpen}
        title="¿Confirmar cierre de caja?"
        description="Atención: Al confirmar este cierre de caja, todas las órdenes de entrada del día que aún no estén finalizadas se anularán automáticamente. ¿Estás seguro de continuar?"
        itemName={`Cierre ${serviceType} — ${fecha}`}
        itemDetails={`Total registrado: $${totalUsuario.toLocaleString("es-CO")} | Total sistema: $${totalSistema.toLocaleString("es-CO")}`}
        confirmText="Sí, confirmar cierre"
        cancelText="Revisar datos"
        confirmVariant="default"
        isPending={createClosure.isPending}
        error={null}
        onConfirm={handleConfirmClosure}
      />
    </div>
  );
}
