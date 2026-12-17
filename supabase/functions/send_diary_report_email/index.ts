
import "@supabase/functions-js/edge-runtime.d.ts";

import { withSupabase } from "@supabase/server";

console.log("send_diary_report_email function started");

// ============================================================
// TIPOS
// ============================================================

type ReportEconomics = {
  base: number;
  iva_base: number;
  sicov: number;
  entidad: number;
  runt: number;
  ansv: number;
  total: number;
};

type ReportTypology = {
  orders: number;
  vehicle_type: string;
  vehicle_service_type: string;
};

type ReportService = {
  service_type: string;
  total_orders: number;
  typologies: ReportTypology[];
  economics: ReportEconomics;
};

type ReportTenant = {
  tenant_id: string;
  name: string;
  domain: string;
  emails: string[];
  services: ReportService[];
};

type DailyReport = {
  success: boolean;
  total: number;
  report_date: string;
  tenants: ReportTenant[];
};

type TenantEmailResult = {
  tenant: string;
  success: boolean;
  recipientsCount: number;
  error?: string;
};

// ============================================================
// FORMATOS
// ============================================================

const currencyFormatter = new Intl.NumberFormat("es-CO", {
  style: "currency",
  currency: "COP",
  maximumFractionDigits: 0,
});

const numberFormatter = new Intl.NumberFormat("es-CO");

const formatCurrency = (value: number): string => {
  return currencyFormatter.format(value || 0);
};

const formatNumber = (value: number): string => {
  return numberFormatter.format(value || 0);
};

const formatDate = (date: string): string => {
  const [year, month, day] = date.split("-").map(Number);

  const formatted = new Date(
    Date.UTC(year, month - 1, day, 12),
  );

  return new Intl.DateTimeFormat("es-CO", {
    day: "2-digit",
    month: "long",
    year: "numeric",
    timeZone: "UTC",
  }).format(formatted);
};

// ============================================================
// SEGURIDAD HTML
// ============================================================

const escapeHtml = (value: string): string => {
  return value
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&#039;");
};

// ============================================================
// ETIQUETAS
// ============================================================

const serviceLabels: Record<string, string> = {
  RTM: "Revisión Técnico-Mecánica",
  preventiva: "Revisión Preventiva",
  peritaje: "Peritaje",
  otro: "Otro",
  preventiva_viajero: "Revisión Preventiva Viajero",
  prueba_gases: "Prueba de Gases",
};

const vehicleLabels: Record<string, string> = {
  liviano: "Liviano",
  pesado: "Pesado",
  motocicleta_4t: "Motocicleta 4T",
  motocicleta_2t: "Motocicleta 2T",
  motocarro_4t: "Motocarro 4T",
  motocarro_2t: "Motocarro 2T",
  motocicleta_electrica: "Motocicleta Eléctrica",
  motocarro_diesel: "Motocarro Diésel",
};

const serviceTypeLabels: Record<string, string> = {
  particular: "Particular",
  enseñanza: "Enseñanza",
  oficial: "Oficial",
  publico: "Público",
  diplomático: "Diplomático",
  especial: "Especial",
};

const getFormattedLabel = (value: string): string => {
  return value
    .replace(/_/g, " ")
    .replace(/\b\w/g, (char) => char.toUpperCase());
};

const getServiceLabel = (value: string): string => {
  return serviceLabels[value] ?? getFormattedLabel(value);
};

const getVehicleLabel = (value: string): string => {
  return vehicleLabels[value] ?? getFormattedLabel(value);
};

const getServiceTypeLabel = (value: string): string => {
  return serviceTypeLabels[value] ?? getFormattedLabel(value);
};

// ============================================================
// GENERAR HTML
// ============================================================

const crearEmailHtml = (
  tenant: ReportTenant,
  reportDate: string,
): string => {

  // ==========================================================
  // DESGLOSE ECONÓMICO
  // ==========================================================

  const crearDesgloseEconomico = (
    economics: ReportEconomics,
  ): string => {
    const rows: Array<[string, number]> = [
      ["Valor base", economics.base],
      ["IVA sobre base", economics.iva_base],
      ["SICOV", economics.sicov],
      ["Entidad recaudadora", economics.entidad],
      ["Comisión RUNT", economics.runt],
      ["ANSV", economics.ansv],
    ];

    return `
      <table
        width="100%"
        cellpadding="0"
        cellspacing="0"
        border="0"
        style="
          border-collapse: collapse;
          margin-top: 12px;
        "
      >

        ${rows.map(([label, value]) => `
          <tr>
            <td style="
              padding: 11px 12px;
              border-bottom: 1px solid #E5E7EB;
              color: #64748B;
              font-size: 13px;
            ">
              ${label}
            </td>

            <td align="right" style="
              padding: 11px 12px;
              border-bottom: 1px solid #E5E7EB;
              color: #1E293B;
              font-size: 13px;
              font-weight: 600;
            ">
              ${formatCurrency(value)}
            </td>
          </tr>
        `).join("")}

        <tr>
          <td style="
            padding: 16px 12px;
            color: #111827;
            font-size: 14px;
            font-weight: 700;
          ">
            TOTAL RECAUDADO
          </td>

          <td align="right" style="
            padding: 16px 12px;
            color: #111827;
            font-size: 16px;
            font-weight: 800;
          ">
            ${formatCurrency(economics.total)}
          </td>
        </tr>

      </table>
    `;
  };

  // ==========================================================
  // TABLA DE TIPOLOGÍAS
  // ==========================================================

  const crearTablaTipologias = (
    typologies: ReportTypology[],
  ): string => {

    if (typologies.length === 0) {
      return `
        <div style="
          padding: 18px;
          color: #64748B;
          background: #F8FAFC;
          border-radius: 8px;
          font-size: 13px;
          text-align: center;
        ">
          No hay tipologías registradas para este servicio.
        </div>
      `;
    }

    const totalOrders = typologies.reduce(
      (sum, item) => sum + item.orders,
      0,
    );

    return `
      <table
        width="100%"
        cellpadding="0"
        cellspacing="0"
        border="0"
        style="
          border-collapse: collapse;
          margin-top: 12px;
        "
      >

        <tr style="background: #F1F5F9;">

          <th align="left" style="
            padding: 12px;
            color: #475569;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
          ">
            Tipo de vehículo
          </th>

          <th align="left" style="
            padding: 12px;
            color: #475569;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
          ">
            Servicio
          </th>

          <th align="right" style="
            padding: 12px;
            color: #475569;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
          ">
            Órdenes
          </th>

        </tr>

        ${typologies.map((typology) => `
          <tr>

            <td style="
              padding: 13px 12px;
              border-bottom: 1px solid #E5E7EB;
              color: #334155;
              font-size: 13px;
            ">
              ${escapeHtml(getVehicleLabel(typology.vehicle_type))}
            </td>

            <td style="
              padding: 13px 12px;
              border-bottom: 1px solid #E5E7EB;
              color: #64748B;
              font-size: 13px;
            ">
              ${escapeHtml(getServiceTypeLabel(typology.vehicle_service_type))}
            </td>

            <td align="right" style="
              padding: 13px 12px;
              border-bottom: 1px solid #E5E7EB;
              color: #111827;
              font-size: 14px;
              font-weight: 700;
            ">
              ${formatNumber(typology.orders)}
            </td>

          </tr>
        `).join("")}

        <tr style="background: #F8FAFC;">

          <td colspan="2" style="
            padding: 13px 12px;
            color: #475569;
            font-size: 12px;
            font-weight: 700;
          ">
            TOTAL DE ÓRDENES
          </td>

          <td align="right" style="
            padding: 13px 12px;
            color: #111827;
            font-size: 14px;
            font-weight: 800;
          ">
            ${formatNumber(totalOrders)}
          </td>

        </tr>

      </table>
    `;
  };

  // ==========================================================
  // SECCIÓN DE SERVICIO
  // ==========================================================

  const crearSeccionServicio = (
    service: ReportService,
    index: number,
  ): string => {

    return `
      <table
        width="100%"
        cellpadding="0"
        cellspacing="0"
        border="0"
        style="
          margin-top: 28px;
          border: 1px solid #E5E7EB;
          border-radius: 12px;
          overflow: hidden;
        "
      >

        <!-- ENCABEZADO DEL SERVICIO -->

        <tr>
          <td style="
            padding: 20px 22px;
            background: #F8FAFC;
            border-bottom: 1px solid #E5E7EB;
          ">

            <table width="100%" cellpadding="0" cellspacing="0">
              <tr>

                <td>
                  <div style="
                    color: #94A3B8;
                    font-size: 10px;
                    font-weight: 700;
                    letter-spacing: 1.2px;
                    text-transform: uppercase;
                  ">
                    SERVICIO ${index + 1}
                  </div>

                  <div style="
                    margin-top: 6px;
                    color: #111827;
                    font-size: 18px;
                    font-weight: 700;
                  ">
                    ${escapeHtml(getServiceLabel(service.service_type))}
                  </div>
                </td>

                <td align="right" valign="middle">
                  <div style="
                    display: inline-block;
                    padding: 7px 12px;
                    background: #E2E8F0;
                    border-radius: 20px;
                    color: #334155;
                    font-size: 12px;
                    font-weight: 700;
                  ">
                    ${formatNumber(service.total_orders)} órdenes
                  </div>
                </td>

              </tr>
            </table>

          </td>
        </tr>

        <!-- CONTENIDO DEL SERVICIO -->

        <tr>
          <td style="padding: 20px 22px;">

            <div style="
              color: #111827;
              font-size: 13px;
              font-weight: 700;
              letter-spacing: 0.5px;
              text-transform: uppercase;
            ">
              Distribución por tipología
            </div>

            ${crearTablaTipologias(service.typologies)}

            <div style="
              margin-top: 28px;
              color: #111827;
              font-size: 13px;
              font-weight: 700;
              letter-spacing: 0.5px;
              text-transform: uppercase;
            ">
              Resumen económico
            </div>

            ${crearDesgloseEconomico(service.economics)}

          </td>
        </tr>

      </table>
    `;
  };

  // ==========================================================
  // SERVICIOS DINÁMICOS
  // ==========================================================

  const servicesHtml = tenant.services.length > 0
    ? tenant.services.map((service, index) =>
        crearSeccionServicio(service, index)
      ).join("")
    : `
      <table
        width="100%"
        cellpadding="0"
        cellspacing="0"
        border="0"
        style="
          margin-top: 28px;
          background: #F8FAFC;
          border: 1px solid #E5E7EB;
          border-radius: 12px;
        "
      >
        <tr>
          <td align="center" style="padding: 38px 24px;">

            <div style="
              color: #475569;
              font-size: 15px;
              font-weight: 700;
            ">
              Sin actividad registrada
            </div>

            <div style="
              margin-top: 8px;
              color: #94A3B8;
              font-size: 13px;
              line-height: 1.6;
            ">
              No se registraron órdenes finalizadas para este CDA
              durante la fecha del presente informe.
            </div>

          </td>
        </tr>
      </table>
    `;

  // ==========================================================
  // DOCUMENTO HTML
  // ==========================================================

  return `
<!DOCTYPE html>
<html lang="es">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <meta name="color-scheme" content="light">
  <meta name="supported-color-schemes" content="light">

  <title>Informe diario - ${escapeHtml(tenant.name)}</title>
</head>

<body style="
  margin: 0;
  padding: 0;
  background-color: #F1F5F9;
  font-family: Arial, Helvetica, sans-serif;
  color: #1E293B;
">

  <table
    width="100%"
    cellpadding="0"
    cellspacing="0"
    border="0"
    style="background-color: #F1F5F9;"
  >

    <tr>
      <td align="center" style="padding: 35px 12px;">

        <table
          width="100%"
          cellpadding="0"
          cellspacing="0"
          border="0"
          style="
            max-width: 720px;
            background: #FFFFFF;
            border-radius: 14px;
            overflow: hidden;
          "
        >

          <!-- ENCABEZADO -->

          <tr>
            <td style="
              padding: 34px 38px;
              background: #111827;
            ">

              <div style="
                color: #94A3B8;
                font-size: 11px;
                font-weight: 700;
                letter-spacing: 2px;
                text-transform: uppercase;
              ">
                CDAPP
              </div>

              <div style="
                margin-top: 15px;
                color: #FFFFFF;
                font-size: 25px;
                font-weight: 700;
                letter-spacing: -0.7px;
                line-height: 1.3;
              ">
                Informe de gestión diaria
              </div>

              <div style="
                margin-top: 8px;
                color: #CBD5E1;
                font-size: 13px;
              ">
                Resumen operativo y financiero
              </div>

              <div style="
                margin-top: 25px;
                padding-top: 18px;
                border-top: 1px solid #374151;
              ">

                <div style="
                  color: #FFFFFF;
                  font-size: 16px;
                  font-weight: 700;
                ">
                  ${escapeHtml(tenant.name)}
                </div>

                <div style="
                  margin-top: 6px;
                  color: #94A3B8;
                  font-size: 12px;
                ">
                  ${escapeHtml(formatDate(reportDate))}
                </div>

              </div>

            </td>
          </tr>

          <!-- DETALLE DE SERVICIOS -->

          <tr>
            <td style="padding: 25px 30px 35px;">

              <div style="
                padding-bottom: 14px;
                border-bottom: 1px solid #E5E7EB;
              ">

                <div style="
                  color: #111827;
                  font-size: 17px;
                  font-weight: 700;
                ">
                  Detalle de operación
                </div>

                <div style="
                  margin-top: 5px;
                  color: #94A3B8;
                  font-size: 12px;
                ">
                  Desglose por línea de servicio y tipología vehicular
                </div>

              </div>

              ${servicesHtml}

            </td>
          </tr>

          <!-- PIE DE CORREO -->

          <tr>
            <td style="
              padding: 25px 38px;
              background: #F8FAFC;
              border-top: 1px solid #E5E7EB;
            ">

              <div style="
                color: #334155;
                font-size: 12px;
                font-weight: 700;
              ">
                Informe generado automáticamente por CDAPP
              </div>

              <div style="
                margin-top: 7px;
                color: #94A3B8;
                font-size: 11px;
                line-height: 1.6;
              ">
                Este correo contiene información operativa y financiera
                correspondiente al CDA indicado en el encabezado.
                Su contenido es de carácter informativo.
              </div>

              <div style="
                margin-top: 16px;
                color: #64748B;
                font-size: 11px;
                font-weight: 600;
              ">
                © ${new Date().getFullYear()} CDAPP · Gestión inteligente
                para centros de diagnóstico automotor.
              </div>

            </td>
          </tr>

        </table>

      </td>
    </tr>

  </table>

</body>
</html>
  `;
};

// ============================================================
// HANDLER
// ============================================================

const handler = {
  fetch: withSupabase(
    { auth: ["publishable", "secret"] },
    async (_req, ctx) => {
      try {

        // ======================================================
        // 1. EJECUTAR RPC
        // ======================================================

        console.log("Consultando información del reporte diario...");

        const { data, error } = await ctx.supabaseAdmin.rpc(
          "fetch_daily_report_email_data",
        );

        if (error) {
          console.error("Error ejecutando RPC:", error);

          return Response.json(
            {
              success: false,
              error: "No fue posible obtener la información del reporte.",
              details: error.message,
            },
            { status: 500 },
          );
        }

        if (!data) {
          console.error("La RPC no devolvió información.");

          return Response.json(
            {
              success: false,
              error: "La RPC no devolvió información.",
            },
            { status: 500 },
          );
        }

        const report = data as DailyReport;

        console.log("Fecha del reporte:", report.report_date);
        console.log("Total de tenants:", report.total);

        // ======================================================
        // 2. VALIDAR RESEND
        // ======================================================

        const RESEND_API_KEY = Deno.env.get("RESEND_API_KEY");

        if (!RESEND_API_KEY) {
          console.error("No está configurada RESEND_API_KEY.");

          return Response.json(
            {
              success: false,
              error: "No está configurado el servicio de correo.",
            },
            { status: 500 },
          );
        }

        // ======================================================
        // 3. PROCESAR TENANTS
        // ======================================================

        const results: TenantEmailResult[] = [];

        let totalSent = 0;
        let totalSkipped = 0;
        let totalFailed = 0;

        for (const tenant of report.tenants) {

          console.log("--------------------------------");
          console.log("Procesando CDA:", tenant.name);

          
          const destinatarios = [
            ...new Set(
              tenant.emails
                .filter((email) => email.trim() !== "")
                .map((email) => email.trim().toLowerCase()),
            ),
          ];
          

          

          // ==================================================
          // OMITIR SIN DESTINATARIOS
          // ==================================================

          if (destinatarios.length === 0) {

            console.log(
              `Se omite ${tenant.name}: no tiene destinatarios.`,
            );

            totalSkipped++;

            results.push({
              tenant: tenant.name,
              success: false,
              recipientsCount: 0,
              error: "El CDA no tiene destinatarios registrados.",
            });

            continue;
          }

          // ==================================================
          // GENERAR HTML
          // ==================================================

          const html = crearEmailHtml(
            tenant,
            report.report_date,
          );

          // ==================================================
          // ENVIAR CORREO
          // ==================================================

          try {

            console.log(
              `Enviando informe a ${destinatarios.length} destinatarios.`,
            );

            const response = await fetch(
              "https://api.resend.com/emails",
              {
                method: "POST",

                headers: {
                  "Content-Type": "application/json",
                  Authorization: `Bearer ${RESEND_API_KEY}`,
                },

                body: JSON.stringify({
                  from: `${tenant.name} <notificaciones@cda-app.com>`,

                  to: destinatarios,

                  subject: `Informe diario de gestión - ${tenant.name} - ${report.report_date}`,

                  html,
                }),
              },
            );

            const resendData: unknown = await response.json();

            console.log(
              `Respuesta Resend (${tenant.name}):`,
              JSON.stringify(resendData),
            );

            if (!response.ok) {

              console.error(
                `Error enviando correo a ${tenant.name}:`,
                resendData,
              );

              totalFailed++;

              results.push({
                tenant: tenant.name,
                success: false,
                recipientsCount: destinatarios.length,
                error: "Resend no pudo enviar el correo.",
              });

              continue;
            }

            totalSent++;

            results.push({
              tenant: tenant.name,
              success: true,
              recipientsCount: destinatarios.length,
            });

            console.log(
              `Correo enviado correctamente: ${tenant.name}`,
            );

          } catch (emailError) {

            console.error(
              `Error procesando correo de ${tenant.name}:`,
              emailError,
            );

            totalFailed++;

            results.push({
              tenant: tenant.name,
              success: false,
              recipientsCount: destinatarios.length,
              error: emailError instanceof Error
                ? emailError.message
                : "Error desconocido al enviar el correo.",
            });
          }
        }

        // ======================================================
        // 4. RESUMEN FINAL
        // ======================================================

        console.log("================================");
        console.log("PROCESO DE ENVÍO FINALIZADO");
        console.log("================================");

        console.log("Correos enviados:", totalSent);
        console.log("Tenants omitidos:", totalSkipped);
        console.log("Envíos fallidos:", totalFailed);

        console.log(
          "Resultados:",
          JSON.stringify(results, null, 2),
        );

        return Response.json({
          success: totalFailed === 0,
          emailSent: totalSent > 0,
          reportDate: report.report_date,
          totalTenants: report.total,
          totalSent,
          totalSkipped,
          totalFailed,
          results,
        });

      } catch (error) {

        console.error("Error en send_diary_report_email:", error);

        return Response.json(
          {
            success: false,
            error: "Ocurrió un error inesperado al procesar el reporte.",
          },
          { status: 500 },
        );
      }
    },
  ),
};

export default handler;
