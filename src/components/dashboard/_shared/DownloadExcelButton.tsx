"use client";

import { useContext } from "react";

import { endOfDay, format, startOfDay } from "date-fns";
import { FileSpreadsheet, Loader2 } from "lucide-react";
import { useMutation } from "@tanstack/react-query";
import { Workbook } from "exceljs";

import { Button } from "@/components/ui/button";
import { EntryOrdersContext } from "@/contexts/EntryOrdersContext";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";
import { PermissionsContext } from "@/contexts/PermissionsLoaderContext";

// ============================================================
// Helpers
// ============================================================

const HEADER_BG = "FF1290B0"; // #1290B0
const SISTECREDITO_SOAT_BG = "FF92D050"; // #92D050
const RED_FONT = "FFFF0000";

/**
 * Formatea un número como peso colombiano sin decimales.
 * Ej: 1234567 -> "$1.234.567"
 */
function formatCOP(value: number | null | undefined): string {
  const n = value === null || value === undefined ? 0 : Number(value);
  if (!Number.isFinite(n)) return "$0";
  return `$${Math.round(n).toLocaleString("es-CO")}`;
}

/**
 * Determina el texto de "TIPO REVICION".
 * Prioridad: es_reinspeccion > service_type
 *  - reinspección            -> REINSPECCION (rojo)
 *  - RTM                     -> CERTIFICACION
 *  - preventiva / preventiva_viajero -> PREVENTIVA (rojo)
 *  - resto (peritaje, otro, prueba_gases) -> se muestra tal cual en mayúscula
 */
function getTipoRevision(
  serviceType: string | null | undefined,
  esReinspeccion: boolean | null | undefined,
): { text: string; red: boolean } {
  if (esReinspeccion) {
    return { text: "REINSPECCION", red: true };
  }

  const st = (serviceType ?? "").toString().trim().toLowerCase();

  if (st === "rtm") {
    return { text: "CERTIFICACION", red: false };
  }

  if (st === "preventiva" || st === "preventiva_viajero") {
    return { text: "PREVENTIVA", red: true };
  }

  return { text: st ? st.toUpperCase() : "", red: false };
}

/**
 * Determina el texto de "SISTECREDITO - SOAT".
 *  - sistecredito + soat -> "SISTECREDITO - SOAT" (fondo verde)
 *  - sistecredito        -> "SISTECREDITO"        (fondo verde)
 *  - soat                -> "SOAT"                (fondo verde)
 *  - nada                -> ""                    (sin fondo)
 */
function getSistecreditoSoat(
  metodosPago: string[] | null | undefined,
  seComproSoat: boolean | null | undefined,
): { text: string; green: boolean } {
  const metodos = (metodosPago ?? []).map((m) => m.toString().toLowerCase());
  const tieneSistecredito = metodos.includes("sistecredito");
  const tieneSoat = !!seComproSoat;

  if (tieneSistecredito && tieneSoat) {
    return { text: "SISTECREDITO - SOAT", green: true };
  }
  if (tieneSistecredito) {
    return { text: "SISTECREDITO", green: true };
  }
  if (tieneSoat) {
    return { text: "SOAT", green: true };
  }
  return { text: "", green: false };
}

// ============================================================
// Componente
// ============================================================

export function ExportExcelButton() {
  // ============================================================
  // Contexto
  // ============================================================

  const context = useContext(EntryOrdersContext);

  const permissionscontextRecived = useContext(PermissionsContext);
  const tenantId =
    permissionscontextRecived?.PermissionsContextValue.tenantObject?.id;

  const dateRange = context?.entryOrdersTableData?.query?.dateRange;

  const totalADescargar =
    context?.entryOrdersTableData?.query?.entryOrdersQuery.data?.[0]
      ?.total_count;

  // ============================================================
  // Mutation de exportación
  // ============================================================

  const exportMutation = useMutation({
    mutationFn: async () => {
      // ----------------------------------------------------------
      // Validar rango de fechas
      // ----------------------------------------------------------

      if (!dateRange?.from || !dateRange?.to) {
        throw new Error("El rango de fechas no está definido");
      }

      const startDate = startOfDay(new Date(dateRange.from));
      const endDate = endOfDay(new Date(dateRange.to));

      // ----------------------------------------------------------
      // Obtener órdenes desde Supabase
      // ----------------------------------------------------------

      const supabaseBrowser = createSupabaseBrowserClient();

      const { data: orders, error } = await supabaseBrowser.rpc(
        "get_entry_orders_for_export",
        {
          p_tenant_id: tenantId ?? "",
          p_start_date: startDate.toISOString(),
          p_end_date: endDate.toISOString(),
        },
      );

      if (error) {
        throw new Error(
          error.message || "Error al obtener las órdenes de entrada",
        );
      }

      if (!orders || orders.length === 0) {
        throw new Error(
          "No hay registros para exportar en el rango seleccionado",
        );
      }

      // ==========================================================
      // Crear libro de Excel
      // ==========================================================

      const workbook = new Workbook();
      const worksheet = workbook.addWorksheet("Órdenes de Entrada");

      // ----------------------------------------------------------
      // Definir columnas
      // ----------------------------------------------------------

      worksheet.columns = [
        { header: "FECHA", key: "fecha", width: 14 },
        { header: "FUR", key: "fur", width: 16 },
        { header: "PLACA", key: "placa", width: 12 },
        { header: "TIPO REVICION", key: "tipo_revision", width: 20 },
        { header: "PIN", key: "pin", width: 12 },
        { header: "ESTADO", key: "estado", width: 14 },
        {
          header: "SISTECREDITO - SOAT",
          key: "sistecredito_soat",
          width: 22,
        },
        { header: "FORMA DE PAGO", key: "forma_pago", width: 30 },
        { header: "VALOR", key: "valor", width: 16 },
        {
          header: "NOMBRE PROPIETARIO",
          key: "nombre_propietario",
          width: 28,
        },
        {
          header: "TELEFONO PROPIETARIO",
          key: "telefono_propietario",
          width: 20,
        },
        { header: "FUPAS", key: "fupas", width: 14 },
        { header: "CERTIFICADOS", key: "certificados", width: 16 },
        {
          header: "OBSERVACIONES ADICIONALES",
          key: "observaciones_adicionales",
          width: 32,
        },
      ];

      // ----------------------------------------------------------
      // Formato de encabezado: fondo #1290B0 + negrilla
      // ----------------------------------------------------------

      const headerRow = worksheet.getRow(1);
      headerRow.font = { bold: true };
      headerRow.eachCell((cell) => {
        cell.fill = {
          type: "pattern",
          pattern: "solid",
          fgColor: { argb: HEADER_BG },
        };
      });

      // ==========================================================
      // Poblar datos
      // ==========================================================

      // Guardamos referencias a las celdas que necesitan color por fila.
      // Como ExcelJS numera filas desde 1 y la fila 1 es el encabezado,
      // el primer dato va en la fila 2.
      const rowStyles: Array<{
        rowNumber: number;
        placaRed: boolean;
        tipoRevisionRed: boolean;
        estadoRechazado: boolean;
        sistecreditoSoatGreen: boolean;
      }> = [];

      orders.forEach((row, index) => {
        const excelRowNumber = index + 2;

        // --- TIPO REVICION ---
        const tipoRevision = getTipoRevision(
          row.service_type,
          row.es_reinspeccion,
        );

        // --- ESTADO ---
        const estadoRaw = (row.resultado_revision ?? "")
          .toString()
          .trim()
          .toLowerCase();
        const estadoText = estadoRaw ? estadoRaw.toUpperCase() : "";
        const estadoRechazado = estadoRaw === "rechazado";

        // --- SISTECREDITO - SOAT ---
        const sistecreditoSoat = getSistecreditoSoat(
          row.metodos_pago,
          row.se_compro_soat,
        );

        // --- FORMA DE PAGO ---
        const esReinspeccion = !!row.es_reinspeccion;
        const metodos = (row.metodos_pago ?? []) as string[];
        const formaPago = esReinspeccion
          ? "0"
          : metodos.join(", ");

        // --- VALOR ---
        const valor = esReinspeccion
          ? formatCOP(0)
          : formatCOP(row.rate_price_snapshot);

        // --- FECHA ---
        const fechaFormateada = row.fecha
          ? format(new Date(row.fecha), "dd/MM/yyyy")
          : "";

        worksheet.addRow({
          fecha: fechaFormateada,
          fur: row.consecutivo_fur ?? "",
          placa: (row.placa ?? "").toString().toUpperCase(),
          tipo_revision: tipoRevision.text,
          pin: row.oficina_pin ?? "",
          estado: estadoText,
          sistecredito_soat: sistecreditoSoat.text,
          forma_pago: formaPago,
          valor,
          nombre_propietario: row.propietario_nombre ?? "",
          telefono_propietario: row.propietario_telefono ?? "",
          fupas: "",
          certificados: "",
          observaciones_adicionales: row.oficina_comentario ?? "",
        });

        rowStyles.push({
          rowNumber: excelRowNumber,
          placaRed: true, // la placa siempre en rojo
          tipoRevisionRed: tipoRevision.red,
          estadoRechazado,
          sistecreditoSoatGreen: sistecreditoSoat.green,
        });
      });

      // ==========================================================
      // Aplicar estilos por fila
      // ==========================================================

      rowStyles.forEach((s) => {
        const r = worksheet.getRow(s.rowNumber);

        // PLACA: rojo + negrilla (columna 3)
        const placaCell = r.getCell(3);
        placaCell.font = {
          ...(placaCell.font ?? {}),
          bold: true,
          color: { argb: RED_FONT },
        };

        // TIPO REVICION: rojo (columna 4) si aplica
        if (s.tipoRevisionRed) {
          const cell = r.getCell(4);
          cell.font = { ...(cell.font ?? {}), color: { argb: RED_FONT } };
        }

        // ESTADO: rojo si rechazado (columna 6)
        if (s.estadoRechazado) {
          const cell = r.getCell(6);
          cell.font = { ...(cell.font ?? {}), color: { argb: RED_FONT } };
        }

        // SISTECREDITO - SOAT: fondo verde si aplica (columna 7)
        if (s.sistecreditoSoatGreen) {
          const cell = r.getCell(7);
          cell.fill = {
            type: "pattern",
            pattern: "solid",
            fgColor: { argb: SISTECREDITO_SOAT_BG },
          };
        }
      });

      // ==========================================================
      // Generar archivo
      // ==========================================================

      const buffer = await workbook.xlsx.writeBuffer();

      const blob = new Blob([buffer], {
        type: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
      });

      // ----------------------------------------------------------
      // Nombre del archivo
      // ----------------------------------------------------------

      const fromFormatted = format(startDate, "yyyy-MM-dd");
      const toFormatted = format(endDate, "yyyy-MM-dd");

      const fileName = `Ordenes_Entrada_${fromFormatted}_a_${toFormatted}.xlsx`;

      // ----------------------------------------------------------
      // Descargar
      // ----------------------------------------------------------

      const downloadUrl = window.URL.createObjectURL(blob);

      const link = document.createElement("a");

      link.href = downloadUrl;
      link.download = fileName;

      document.body.appendChild(link);

      link.click();

      link.remove();

      window.URL.revokeObjectURL(downloadUrl);
    },

    // ============================================================
    // Error
    // ============================================================

    onError: (error) => {
      console.error("Error al exportar a Excel:", error);
    },
  });

  // ============================================================
  // Estado del botón
  // ============================================================

  const isButtonDisabled =
    !dateRange?.from || !dateRange?.to || exportMutation.isPending;

  const totalCountLabel =
    totalADescargar !== undefined && totalADescargar !== null
      ? ` (${totalADescargar})`
      : "";

  // ============================================================
  // Render
  // ============================================================

  return (
    <Button
      variant="outline"
      size="sm"
      className="h-9 gap-2 border-border text-xs font-medium shadow-sm hover:bg-muted"
      onClick={() => exportMutation.mutate()}
      disabled={isButtonDisabled}
    >
      {exportMutation.isPending ? (
        <Loader2 className="h-4 w-4 animate-spin text-muted-foreground" />
      ) : (
        <FileSpreadsheet className="h-4 w-4 text-emerald-600" />
      )}

      {exportMutation.isPending
        ? "Generando Excel..."
        : `Exportar Excel${totalCountLabel}`}
    </Button>
  );
}