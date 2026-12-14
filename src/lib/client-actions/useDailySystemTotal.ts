"use client"

// src/lib/queries/useDailySystemTotal.ts
import { useQuery } from "@tanstack/react-query";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

interface UseDailySystemTotalParams {
  tenantId: string | undefined;
  fecha: string;
}

export function useDailySystemTotal({ tenantId, fecha }: UseDailySystemTotalParams) {
  const supabase = createSupabaseBrowserClient();

  return useQuery({
    queryKey: ["daily-system-total", tenantId, fecha],
    enabled: !!tenantId && !!fecha,
    // El dato no se considera "viejo" nunca: no hay refetch automático
    staleTime: Infinity,
    // Desactiva el refetch al enfocar la ventana
    refetchOnWindowFocus: false,
    // Desactiva el refetch al reconectar
    refetchOnReconnect: false,
    // Desactiva el refetch al montar si ya hay datos en caché
    refetchOnMount: false,
    // Mantiene el dato anterior mientras se consulta una nueva fecha,
    // evitando que data sea undefined y que isLoading vuelva a true
    placeholderData: (previousData) => previousData,
    queryFn: async () => {
      if (!tenantId || !fecha) {
        throw new Error("tenantId y fecha son requeridos");
      }

       console.log("Se ejecuto la query useDailySystemTotal");

      const startOfDay = `${fecha}T00:00:00`;
      const endOfDay = `${fecha}T23:59:59.999`;

      const { data, error } = await supabase
        .from("entry_order_payments")
        .select(`
          monto_bruto,
          entry_orders!inner (
            tenant_id,
            service_type,
            estado_orden,
            fecha,
            deleted_at
          )
        `)
        .eq("entry_orders.tenant_id", tenantId)
        .eq("entry_orders.service_type", "RTM")
        .eq("entry_orders.estado_orden", "finalizada")
        .is("entry_orders.deleted_at", null)
        .gte("entry_orders.fecha", startOfDay)
        .lte("entry_orders.fecha", endOfDay);

      if (error) throw error;

      const amounts = (data ?? []).map((row) => Number(row.monto_bruto ?? 0));
      return amounts.reduce((acc, amount) => acc + amount, 0);
    },
  });
}