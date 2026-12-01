"use client";

import { useMutation, useQueryClient } from "@tanstack/react-query";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

interface CancelCashClosureParams {
  closureId: string;
  tenantId: string;
}

export function useCancelCashClosure() {
  const supabase = createSupabaseBrowserClient();
  const queryClient = useQueryClient();

  return useMutation({
    mutationFn: async ({ closureId, tenantId }: CancelCashClosureParams) => {
      const { error } = await supabase
        .from("cash_closures")
        .update({ status: "cancelled" })
        .eq("id", closureId)
        .eq("tenant_id", tenantId);

      if (error) {
        throw new Error(
          error.message || "No se pudo anular el cierre de caja.",
        );
      }

      return { success: true };
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["cash-closure"] });
      queryClient.invalidateQueries({ queryKey: ["cash-closures"] });
      queryClient.invalidateQueries({ queryKey: ["cash-closure-images"] });
      queryClient.invalidateQueries({ queryKey: ["daily-system-total"] });
    },
  });
}
