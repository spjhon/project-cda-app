"use client";

import { useState, useContext } from "react";
import { Loader2 } from "lucide-react";
import { useQuery } from "@tanstack/react-query";
import CierreCajaComponent from "@/components/dashboard/oficina/CierreCajaComponent";
import { PermissionsContext } from "@/contexts/PermissionsLoaderContext";
import { Database } from "../../../../../../../supabase/types/database.types";
import { useExistingCashClosure } from "@/lib/client-actions/useExistingCashClosure";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

type ServiceType = Database["public"]["Enums"]["service_type_enum"];

export default function CierreCajaPage() {
  const contextRecived = useContext(PermissionsContext);
  const tenantId = contextRecived?.PermissionsContextValue.tenantObject?.id;

  const [fecha, setFecha] = useState<string>(
    new Date().toLocaleDateString("en-CA", { timeZone: "America/Bogota" })
  );
  const [serviceType, setServiceType] = useState<ServiceType>("RTM");

  const cashClosureQuery = useExistingCashClosure({
    tenantId,
    fecha,
    serviceType,
  });

  const existingClosure = cashClosureQuery.data;

  const imagesQuery = useQuery({
    queryKey: [
      "cash-closure-images",
      existingClosure?.id,
      existingClosure?.jasper_screenshot_path,
      existingClosure?.accounting_screenshot_path,
    ],
    enabled: Boolean(
      existingClosure?.jasper_screenshot_path ||
        existingClosure?.accounting_screenshot_path
    ),
    staleTime: Infinity,
    queryFn: async () => {
      console.log("Se ejecuto la query useExistingCashClosure")
      const supabase = createSupabaseBrowserClient();
      const bucket = supabase.storage.from("cash-closure-evidence");

      const [jasperRes, accountingRes] = await Promise.all([
        existingClosure?.jasper_screenshot_path
          ? bucket.createSignedUrl(existingClosure.jasper_screenshot_path, 3600)
          : Promise.resolve({ data: null, error: null }),
        existingClosure?.accounting_screenshot_path
          ? bucket.createSignedUrl(existingClosure.accounting_screenshot_path, 3600)
          : Promise.resolve({ data: null, error: null }),
      ]);

      return {
        jasperUrl: jasperRes.data?.signedUrl ?? null,
        accountingUrl: accountingRes.data?.signedUrl ?? null,
      };
    },
  });

  // Spinner SOLO en la carga inicial de la página
  if (!tenantId || cashClosureQuery.isLoading) {
    return (
      <div className="flex flex-col items-center justify-center min-h-[60vh] gap-3 text-muted-foreground">
        <Loader2 className="size-8 animate-spin text-primary" />
        <p className="text-sm font-medium">Cargando cierre de caja...</p>
      </div>
    );
  }

  return (
    <CierreCajaComponent
      cashClosureQuery={cashClosureQuery}
      initialJasperUrl={imagesQuery.data?.jasperUrl ?? null}
      initialAccountingUrl={imagesQuery.data?.accountingUrl ?? null}
      fecha={fecha}
      onFechaChange={setFecha}
      serviceType={serviceType}
      onServiceTypeChange={setServiceType}
    />
  );
}
