"use client"

// src/lib/mutations/useCreateCashClosure.ts
import { useMutation, useQueryClient } from "@tanstack/react-query";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";
import { CashClosureInput } from "../zod-schemas/validaciones-formularios/cashClosureSchema";

interface CreateCashClosureResponse {
  success: true;
  id: string;
}

export function useCreateCashClosure() {
  const supabase = createSupabaseBrowserClient();
  const queryClient = useQueryClient();

  return useMutation({
    mutationFn: async (input: CashClosureInput): Promise<CreateCashClosureResponse> => {
      const { data, error } = await supabase
        .from("cash_closures")
        .insert({
          tenant_id: input.tenant_id,
          closure_date: input.closure_date,
          service_type: input.service_type,
          cash_amount: input.cash_amount,
          card_amount: input.card_amount,
          credit_amount: input.credit_amount,
          total_registered: input.total_registered,
          total_system: input.total_system,
          difference: input.difference,
          closed_by_name: input.closed_by_name,
          closed_by_document_type: input.closed_by_document_type,
          closed_by_document_number: input.closed_by_document_number,
          notes: input.notes,
          jasper_screenshot_path: input.jasper_screenshot_path,
          accounting_screenshot_path: input.accounting_screenshot_path,
          status: "confirmed",
        })
        .select("id")
        .single();

      if (error) {
        // Traducir errores comunes de Postgres a mensajes legibles
        if (error.code === "23505") {
          throw new Error(
            "Ya existe un cierre de caja para esta fecha y servicio. Si necesitas corregirlo, anula el existente y crea uno nuevo."
          );
        }
        throw new Error(error.message || "No se pudo guardar el cierre de caja.");
      }

      return { success: true, id: data.id };
    },
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["cash-closure"] });
      queryClient.invalidateQueries({ queryKey: ["cash-closures"] });
      queryClient.invalidateQueries({ queryKey: ["cash-closure-images"] });
      queryClient.invalidateQueries({ queryKey: ["daily-system-total"] });
    },
  });
}