
"use client";

import { createSupabaseBrowserClient } from "@/lib/supabase/client";
import { useState } from "react";

interface Tenant {
  tenant_id: string;
  name: string;
  domain: string;
}

interface ReportResponse {
  success: boolean;
  total?: number;
  tenants?: Tenant[];
  error?: string;
}

export function DailyTenantReportButton() {
  const [loading, setLoading] = useState(false);
  const [result, setResult] = useState<ReportResponse | null>(null);
  const [error, setError] = useState<string | null>(null);

  const supabaseBrowser = createSupabaseBrowserClient()

  const handleExecute = async () => {
    try {
      setLoading(true);
      setError(null);
      setResult(null);

      const { data, error: invokeError } =
        await supabaseBrowser.functions.invoke<ReportResponse>(
          "send_diary_report_email"
        );

      if (invokeError) {
        throw invokeError;
      }

      if (!data?.success) {
        throw new Error(
          data?.error ?? "Error ejecutando el reporte."
        );
      }

      setResult(data);

      console.log("Resultado Edge Function:", data);
    } catch (err) {
      const message =
        err instanceof Error
          ? err.message
          : "Error desconocido.";

      setError(message);
      console.error("Error ejecutando Edge Function:", err);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="space-y-4">
      <button
        type="button"
        onClick={handleExecute}
        disabled={loading}
        className="rounded-md bg-primary px-4 py-2 text-primary-foreground disabled:opacity-50"
      >
        {loading
          ? "Consultando tenants..."
          : "Ejecutar reporte diario"}
      </button>

      {error && (
        <div className="rounded-md border border-destructive p-3 text-sm text-destructive">
          {error}
        </div>
      )}

      {result && (
        <div className="space-y-3 rounded-md border p-4">
          <div className="flex items-center justify-between">
            <h3 className="font-semibold">
              Resultado del reporte
            </h3>

            <span className="text-sm text-muted-foreground">
              {result.total} tenants
            </span>
          </div>

          <pre className="max-h-96 overflow-auto rounded-md bg-muted p-3 text-xs">
            {JSON.stringify(result, null, 2)}
          </pre>
        </div>
      )}
    </div>
  );
}
