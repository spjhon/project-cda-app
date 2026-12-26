"use client";

import { useState } from "react";
import ExcelJS from "exceljs";
import {
  FileSpreadsheet,
  Upload,
  CheckCircle2,
  AlertCircle,
  X,
} from "lucide-react";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

// ============================================================
// CONFIGURACIÓN
// ============================================================

const TENANT_ID = "dddddddd-0000-0000-0000-000000000004";

const DIRECTOR_TECNICO = {
  tipo_documento: "cedula_ciudadania",
  numero_documento: "75051747",
  nombre: "Alexander Villada Ramirez",
  firma_path:
    "service_users/3fc35506-7e3b-41e1-a416-763a4c9ff361/signature.jpeg",
};

// ============================================================
// TIPOS
// ============================================================

type OrderData = {
  order_id: string; // ID de entry_orders
  tenant_id: string;
  placa: string;
  consecutivo_fur: string;
  consecutivo_rtm: string | null;
  resultado_revision: "aprobado" | "rechazado";
  director_tecnico_tipo_documento_snapshot: string;
  director_tecnico_numero_documento_snapshot: string;
  director_tecnico_nombre_snapshot: string;
  director_tecnico_firma_path_snapshot: string;
  es_reinspeccion: boolean;
};

type ExcelRowResult = {
  rowNumber: number;
  placa: string;
  status: "valid" | "omitted" | "error";
  message: string;
  data: OrderData | null;
};

// ============================================================
// UTILIDADES
// ============================================================

// Normaliza textos para comparar encabezados y valores.
const normalizeText = (value: string) =>
  value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .trim()
    .toUpperCase();

// Convierte el contenido de una celda a texto.
const getCellValue = (value: ExcelJS.CellValue): string => {
  if (value === null || value === undefined) return "";

  if (typeof value === "string" || typeof value === "number") {
    return String(value).trim();
  }

  if (typeof value === "object") {
    if ("text" in value && typeof value.text === "string") {
      return value.text.trim();
    }

    if ("richText" in value && Array.isArray(value.richText)) {
      return value.richText
        .map((item) => item.text)
        .join("")
        .trim();
    }

    if ("result" in value && value.result !== undefined) {
      return getCellValue(value.result as ExcelJS.CellValue);
    }
  }

  return "";
};

// ============================================================
// COMPONENTE
// ============================================================

export default function BulkDirectorTechnicalUpload() {
  const [fileName, setFileName] = useState("");
  const [rows, setRows] = useState<ExcelRowResult[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [executing, setExecuting] = useState(false);
  const [executionResults, setExecutionResults] = useState<
    { placa: string; success: boolean; message: string }[]
  >([]);

  // ==========================================================
  // 1. LIMPIAR ARCHIVO
  // ==========================================================

  const handleRemoveFile = () => {
    setFileName("");
    setRows([]);
    setError("");
  };

  // ==========================================================
  // 2. LEER Y PROCESAR EXCEL
  // ==========================================================

  const handleFileUpload = async (
    event: React.ChangeEvent<HTMLInputElement>,
  ) => {
    const file = event.target.files?.[0];

    if (!file) return;

    setLoading(true);
    setError("");
    setRows([]);
    setFileName("");

    try {
      // ------------------------------------------------------
      // VALIDAR EXTENSIÓN
      // ------------------------------------------------------

      if (!file.name.toLowerCase().endsWith(".xlsx")) {
        throw new Error("Solo se permiten archivos Excel .xlsx");
      }

      // ------------------------------------------------------
      // LEER ARCHIVO CON EXCELJS
      // ------------------------------------------------------

      const workbook = new ExcelJS.Workbook();

      await workbook.xlsx.load(await file.arrayBuffer());

      const worksheet = workbook.worksheets[0];

      if (!worksheet) {
        throw new Error("El archivo no contiene hojas de cálculo.");
      }

      // ------------------------------------------------------
      // EXTRAER ENCABEZADOS
      // ------------------------------------------------------

      const headerRow = worksheet.getRow(1);
      const headers = new Map<string, number>();

      headerRow.eachCell((cell, columnNumber) => {
        const header = normalizeText(getCellValue(cell.value));

        if (header) {
          headers.set(header, columnNumber);
        }
      });

      // ------------------------------------------------------
      // VALIDAR ENCABEZADOS OBLIGATORIOS
      // ------------------------------------------------------

      const requiredHeaders = [
        "FUR",
        "PLACA",
        "TIPO DE INSPECCION",
        "SOLICITUD RUNT",
        "RESULTADO INSPECCION",
      ];

      const missingHeaders = requiredHeaders.filter(
        (header) => !headers.has(header),
      );

      if (missingHeaders.length > 0) {
        throw new Error(`Faltan estas columnas: ${missingHeaders.join(", ")}`);
      }

      // ======================================================
      // 3. PROCESAR FILAS DEL EXCEL
      // ======================================================

      const processedRows: ExcelRowResult[] = [];

      // ============================================================
      // CONSULTAR ÓRDENES DEL DÍA EN SUPABASE
      // ============================================================

      // Obtener la fecha actual en Colombia.
      const fechaHoy = new Intl.DateTimeFormat("en-CA", {
        timeZone: "America/Bogota",
        year: "numeric",
        month: "2-digit",
        day: "2-digit",
      }).format(new Date());

      // Calcular el día siguiente.
      const fechaMananaDate = new Date(`${fechaHoy}T00:00:00-05:00`);
      fechaMananaDate.setUTCDate(fechaMananaDate.getUTCDate() + 1);

      const fechaManana = new Intl.DateTimeFormat("en-CA", {
        timeZone: "America/Bogota",
        year: "numeric",
        month: "2-digit",
        day: "2-digit",
      }).format(fechaMananaDate);

      // Límites del día en hora colombiana.
      const fechaDesde = `${fechaHoy}T00:00:00-05:00`;
      const fechaHasta = `${fechaManana}T00:00:00-05:00`;

      const supabaseBrowser = createSupabaseBrowserClient();

      // Consultar las órdenes del tenant durante el día.
      const { data: ordenes, error: ordenesError } = await supabaseBrowser
        .from("entry_orders")
        .select("id, vehiculo_placa_snapshot")
        .eq("tenant_id", TENANT_ID)
        .gte("fecha", fechaDesde)
        .lt("fecha", fechaHasta);

      if (ordenesError) {
        throw new Error(
          `Error consultando las órdenes: ${ordenesError.message}`,
        );
      }

      // Crear un mapa para encontrar rápidamente cada orden por placa.
      const ordenesPorPlaca = new Map<string, string>();

      for (const orden of ordenes ?? []) {
        const placa = normalizeText(orden.vehiculo_placa_snapshot);

        // Evitar asignar silenciosamente una orden si hay placas repetidas.
        if (ordenesPorPlaca.has(placa)) {
          ordenesPorPlaca.set(placa, "");
        } else {
          ordenesPorPlaca.set(placa, orden.id);
        }
      }

      worksheet.eachRow((row, rowNumber) => {
        if (rowNumber === 1) return;

        // ----------------------------------------------------
        // EXTRAER VALORES
        // ----------------------------------------------------

        const getValue = (header: string) =>
          getCellValue(row.getCell(headers.get(header)!).value);

        const placa = normalizeText(getValue("PLACA")).replace(/\s+/g, "");
        const tipoInspeccion = normalizeText(getValue("TIPO DE INSPECCION"));
        const resultado = normalizeText(getValue("RESULTADO INSPECCION"));
        const orderId = ordenesPorPlaca.get(placa);

        // ============================================================
        // DATOS DEL FORMULARIO
        // ============================================================

        const furOriginal = getValue("FUR");
        const solicitudRunt = getValue("SOLICITUD RUNT");

        // Las preventivas llevan el prefijo PR en el FUR.
        const fur =
          tipoInspeccion === "PREVENTIVA"
            ? `PR${furOriginal.replace(/^PR/i, "")}`
            : furOriginal;

        // Las preventivas no tienen número RTM.
        const consecutivoRtm =
          tipoInspeccion === "PREVENTIVA" ? null : solicitudRunt || null;

        // ----------------------------------------------------
        // IGNORAR FILAS COMPLETAMENTE VACÍAS
        // ----------------------------------------------------

        if (!placa && !fur && !tipoInspeccion && !solicitudRunt && !resultado) {
          return;
        }

        // ----------------------------------------------------
        // OMITIR REINSPECCIONES
        // ----------------------------------------------------

        if (tipoInspeccion.includes("REINSPECCION")) {
          processedRows.push({
            rowNumber,
            placa,
            status: "omitted",
            message: "Reinspección omitida para gestión manual.",
            data: null,
          });

          return;
        }

        if (!orderId) {
          processedRows.push({
            rowNumber,
            placa,
            status: "error",
            message: ordenesPorPlaca.has(placa)
              ? "Hay varias órdenes con esta placa hoy."
              : "No se encontró una orden para esta placa hoy.",
            data: null,
          });

          return;
        }

        if (
          !["CERTIFICACION", "PREVENTIVA", "REINSPECCION"].includes(
            tipoInspeccion,
          )
        ) {
          processedRows.push({
            rowNumber,
            placa,
            status: "error",
            message: `Tipo de inspección no válido: ${tipoInspeccion}`,
            data: null,
          });

          return;
        }

        // ====================================================
        // 4. VALIDACIONES
        // ====================================================

        if (!placa) {
          processedRows.push({
            rowNumber,
            placa,
            status: "error",
            message: "La placa está vacía.",
            data: null,
          });

          return;
        }

        if (!fur) {
          processedRows.push({
            rowNumber,
            placa,
            status: "error",
            message: "El consecutivo FUR está vacío.",
            data: null,
          });

          return;
        }

        if (resultado !== "APROBADO" && resultado !== "RECHAZADO") {
          processedRows.push({
            rowNumber,
            placa,
            status: "error",
            message: "Resultado inválido. Debe ser APROBADO o RECHAZADO.",
            data: null,
          });

          return;
        }

        // ====================================================
        // 5. CONSTRUIR OBJETO JSON
        // ====================================================

        const data: OrderData = {
          order_id: orderId,
          tenant_id: TENANT_ID,
          placa,
          consecutivo_fur: fur,
          consecutivo_rtm: consecutivoRtm,
          resultado_revision: resultado.toLowerCase() as
            | "aprobado"
            | "rechazado",

          director_tecnico_tipo_documento_snapshot:
            DIRECTOR_TECNICO.tipo_documento,

          director_tecnico_numero_documento_snapshot:
            DIRECTOR_TECNICO.numero_documento,

          director_tecnico_nombre_snapshot: DIRECTOR_TECNICO.nombre,

          director_tecnico_firma_path_snapshot: DIRECTOR_TECNICO.firma_path,

          es_reinspeccion: false,
        };

        processedRows.push({
          rowNumber,
          placa,
          status: "valid",
          message: "Registro válido.",
          data,
        });
      });

      // ======================================================
      // 6. DETECTAR PLACAS REPETIDAS
      // ======================================================

      const plateCounts = new Map<string, number>();

      processedRows.forEach((row) => {
        if (row.status === "valid") {
          plateCounts.set(row.placa, (plateCounts.get(row.placa) ?? 0) + 1);
        }
      });

      processedRows.forEach((row) => {
        if (row.status === "valid" && (plateCounts.get(row.placa) ?? 0) > 1) {
          row.status = "error";
          row.message = "La placa está repetida en el Excel.";
          row.data = null;
        }
      });

      // ======================================================
      // 7. GUARDAR RESULTADO
      // ======================================================

      setRows(processedRows);
      setFileName(file.name);
      // ==========================================================
      // RESUMEN EN CONSOLA
      // ==========================================================

      console.group("📊 Resultado de carga del Excel");

      console.log("Total de filas procesadas:", processedRows.length);

      console.group("❌ Filas con errores");
      console.table(
        processedRows
          .filter((row) => row.status === "error")
          .map(({ rowNumber, placa, message }) => ({
            fila: rowNumber,
            placa,
            motivo: message,
          })),
      );
      console.groupEnd();

      console.group("⏭️ Filas omitidas");
      console.table(
        processedRows
          .filter((row) => row.status === "omitted")
          .map(({ rowNumber, placa, message }) => ({
            fila: rowNumber,
            placa,
            motivo: message,
          })),
      );
      console.groupEnd();

      console.groupEnd();
    } catch (err) {
      console.error("Error leyendo Excel:", err);

      setError(
        err instanceof Error
          ? err.message
          : "No fue posible procesar el archivo.",
      );
    } finally {
      setLoading(false);

      // Permite volver a seleccionar el mismo archivo.
      event.target.value = "";
    }
  };

  // ==========================================================
  // 8. EJECUTAR CIERRES TÉCNICOS EN SUPABASE
  // ==========================================================

  const handleExecuteClosures = async () => {
    const validRows = rows.filter((row) => row.status === "valid" && row.data);

    if (validRows.length === 0) return;

    setExecuting(true);
    setExecutionResults([]);

    const supabaseBrowser = createSupabaseBrowserClient();

    const results: {
      placa: string;
      success: boolean;
      message: string;
    }[] = [];

    try {
      // Ejecutar una orden a la vez.
      for (const row of validRows) {
        const data = row.data!;

        const { error } = await supabaseBrowser.rpc(
          "update_director_tecnico_order",
          {
            p_order_id: data.order_id,
            p_resultado_revision: data.resultado_revision,
            p_consecutivo_fur: data.consecutivo_fur,
            p_consecutivo_rtm: data.consecutivo_rtm ?? "",
            p_director_tecnico_tipo_documento_snapshot:
              data.director_tecnico_tipo_documento_snapshot,
            p_director_tecnico_numero_documento_snapshot:
              data.director_tecnico_numero_documento_snapshot,
            p_director_tecnico_nombre_snapshot:
              data.director_tecnico_nombre_snapshot,
            p_director_tecnico_firma_path_snapshot:
              data.director_tecnico_firma_path_snapshot,
            p_es_reinspeccion: data.es_reinspeccion,
          },
        );

        if (error) {
          results.push({
            placa: data.placa,
            success: false,
            message: error.message,
          });

          console.error(`Error cerrando orden ${data.placa}:`, error);
        } else {
          results.push({
            placa: data.placa,
            success: true,
            message: "Orden finalizada correctamente.",
          });
        }

        // Actualizar resultados después de cada orden.
        setExecutionResults([...results]);
      }
    } finally {
      setExecuting(false);
    }
  };

  // ==========================================================
  // 8. PREPARAR JSON
  // ==========================================================

  const validRows = rows.filter((row) => row.status === "valid" && row.data);

  const jsonPreview = validRows.map((row) => row.data);

  // ==========================================================
  // 9. INTERFAZ
  // ==========================================================

  return (
    <section className="w-full space-y-5">
      {/* ================================================== */}
      {/* CONTENEDOR PRINCIPAL */}
      {/* ================================================== */}

      <div className="rounded-xl border bg-card p-5 shadow-sm space-y-5">
        <header className="space-y-1">
          <h2 className="text-lg font-semibold">
            Carga masiva de cierres técnicos
          </h2>

          <p className="text-sm text-muted-foreground">
            Selecciona un archivo Excel para extraer y validar la información de
            las órdenes.
          </p>
        </header>

        {/* ================================================== */}
        {/* CARGADOR DE ARCHIVO */}
        {/* ================================================== */}

        <div className="space-y-2">
          <label className="text-sm font-medium">Archivo Excel</label>

          {!fileName ? (
            <label className="flex min-h-28 cursor-pointer flex-col items-center justify-center gap-2 rounded-lg border border-dashed bg-muted/30 p-5 transition-colors hover:bg-muted/60">
              {loading ? (
                <div className="h-5 w-5 animate-spin rounded-full border-2 border-primary border-t-transparent" />
              ) : (
                <Upload className="h-6 w-6 text-muted-foreground" />
              )}

              <span className="text-sm font-medium">
                {loading ? "Leyendo archivo..." : "Seleccionar archivo Excel"}
              </span>

              <span className="text-xs text-muted-foreground">
                Formato permitido: .xlsx
              </span>

              <input
                type="file"
                accept=".xlsx"
                className="hidden"
                disabled={loading}
                onChange={handleFileUpload}
              />
            </label>
          ) : (
            <div className="flex items-center justify-between gap-3 rounded-lg border bg-muted/30 p-4">
              <div className="flex min-w-0 items-center gap-3">
                <FileSpreadsheet className="h-8 w-8 shrink-0 text-green-600" />

                <div className="min-w-0">
                  <p className="truncate text-sm font-medium">{fileName}</p>

                  <p className="flex items-center gap-1 text-xs text-green-600">
                    <CheckCircle2 className="h-3 w-3" />
                    Archivo cargado y procesado
                  </p>
                </div>
              </div>

              <button
                type="button"
                onClick={handleRemoveFile}
                className="rounded-md p-2 text-muted-foreground transition-colors hover:bg-muted hover:text-destructive"
                title="Eliminar archivo"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
          )}

          {error && (
            <div className="flex items-start gap-2 rounded-lg border border-destructive/30 bg-destructive/5 p-3 text-sm text-destructive">
              <AlertCircle className="mt-0.5 h-4 w-4 shrink-0" />
              {error}
            </div>
          )}
        </div>

        {/* ================================================== */}
        {/* RESUMEN DE VALIDACIONES */}
        {/* ================================================== */}

        {rows.length > 0 && (
          <div className="grid grid-cols-3 gap-3">
            <div className="rounded-lg border p-3">
              <p className="text-xs text-muted-foreground">Válidos</p>
              <p className="text-xl font-semibold text-green-600">
                {validRows.length}
              </p>
            </div>

            <div className="rounded-lg border p-3">
              <p className="text-xs text-muted-foreground">Omitidos</p>
              <p className="text-xl font-semibold">
                {rows.filter((row) => row.status === "omitted").length}
              </p>
            </div>

            <div className="rounded-lg border p-3">
              <p className="text-xs text-muted-foreground">Errores</p>
              <p className="text-xl font-semibold text-destructive">
                {rows.filter((row) => row.status === "error").length}
              </p>
            </div>
          </div>
        )}

        {/* ================================================== */}
        {/* ESPACIO PARA JSON */}
        {/* ================================================== */}

        {validRows.length > 0 && (
          <div className="space-y-3">
            <div className="flex items-center justify-between">
              <div>
                <h3 className="text-sm font-semibold">JSON preparado</h3>

                <p className="text-xs text-muted-foreground">
                  Datos extraídos y validados del Excel.
                </p>
              </div>

              <span className="rounded-full bg-green-500/10 px-2.5 py-1 text-xs font-medium text-green-600">
                {validRows.length} registros
              </span>
            </div>

            <pre className="max-h-96 overflow-auto rounded-lg border bg-muted/40 p-4 text-xs leading-relaxed">
              {JSON.stringify(jsonPreview, null, 2)}
            </pre>

            {/* ================================================== */}
            {/* EJECUTAR CIERRES */}
            {/* ================================================== */}

            <button
              type="button"
              onClick={handleExecuteClosures}
              disabled={executing || validRows.length === 0}
              className="w-full rounded-lg bg-primary px-4 py-3 text-sm font-medium text-primary-foreground transition-opacity disabled:cursor-not-allowed disabled:opacity-50"
            >
              {executing
                ? "Ejecutando cierres técnicos..."
                : `Finalizar ${validRows.length} órdenes`}
            </button>

            {/* RESULTADOS DE EJECUCIÓN */}

            {executionResults.length > 0 && (
              <div className="space-y-2 rounded-lg border p-4">
                <h3 className="text-sm font-semibold">
                  Resultados de ejecución
                </h3>

                <p className="text-sm text-muted-foreground">
                  Exitosas: {executionResults.filter((r) => r.success).length}
                  {" · "}
                  Fallidas: {executionResults.filter((r) => !r.success).length}
                </p>

                <div className="max-h-60 space-y-2 overflow-auto">
                  {executionResults.map((result, index) => (
                    <div
                      key={`${result.placa}-${index}`}
                      className="flex items-start gap-2 text-sm"
                    >
                      {result.success ? (
                        <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0 text-green-600" />
                      ) : (
                        <AlertCircle className="mt-0.5 h-4 w-4 shrink-0 text-destructive" />
                      )}

                      <div>
                        <p className="font-medium">{result.placa}</p>
                        <p className="text-xs text-muted-foreground">
                          {result.message}
                        </p>
                      </div>
                    </div>
                  ))}
                </div>
              </div>
            )}
          </div>
        )}
      </div>
    </section>
  );
}
