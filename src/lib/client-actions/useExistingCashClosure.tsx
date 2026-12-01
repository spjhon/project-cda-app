// src/lib/queries/useExistingCashClosure.ts
import { keepPreviousData, useQuery } from "@tanstack/react-query";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";
import { Database } from "../../../supabase/types/database.types";

interface UseExistingCashClosureParams {
  tenantId: string | undefined;
  fecha: string;
  serviceType: Database["public"]["Enums"]["service_type_enum"] | undefined;
}

export function useExistingCashClosure({ tenantId, fecha, serviceType }: UseExistingCashClosureParams) {
  const supabase = createSupabaseBrowserClient();

  return useQuery({
    queryKey: ["cash-closure", tenantId, fecha, serviceType],
    enabled: !!tenantId && !!fecha && !!serviceType,
    placeholderData: keepPreviousData,
    queryFn: async () => {
      if (!tenantId || !fecha || !serviceType) return null;

      // .maybeSingle() devuelve null si no hay filas, o el objeto si hay exactamente una [citation:2][citation:6]
      const { data, error } = await supabase
        .from("cash_closures")
        .select("*")
        .eq("tenant_id", tenantId)
        .eq("closure_date", fecha)
        .eq("service_type", serviceType)
        .neq("status", "cancelled")
        .maybeSingle();

      if (error) throw error;
      return data; // null si no existe, o el registro completo
    },
  });
}