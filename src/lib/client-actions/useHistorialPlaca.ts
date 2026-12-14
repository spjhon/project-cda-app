"use client"

// types/historial-placa.ts
export type TipoServicioFiltro =
  | "todas"
  | "RTM"
  | "preventiva"
  | "preventiva_viajero"
  | "peritaje"
  | "prueba_gases";

// Coincide con service_type_enum
export type ServiceType =
  | "RTM"
  | "preventiva"
  | "preventiva_viajero"
  | "peritaje"
  | "prueba_gases";

export type HistorialPlacaItem = {
  placa: string;
  fecha: string; // ISO string
  tipoVehiculo: string; // vehiculo_tipo_snapshot
  tipoServicio: ServiceType; // service_type
  tipoInspeccion: "primera_vez" | "reinspeccion";
  dictamen: string | null; // resultado_revision
  valorPagado: number | null; // rate_price_snapshot
  empresaNit: string | null; // company_nit_snapshot
  empresaNombre: string | null; // company_name_snapshot
  comentarioOficina: string | null; // oficina_comentario
};


import { useQuery } from "@tanstack/react-query";
import { createSupabaseBrowserClient } from "../supabase/client";


type UseHistorialPlacaParams = {
  placa: string | null | undefined;
  tenantId: string | null | undefined;
  tipoServicio?: TipoServicioFiltro; // por defecto "todas"
  enabled?: boolean; // para no disparar hasta abrir el diálogo
};

export function useHistorialPlaca({
  placa,
  tenantId,
  tipoServicio = "todas",
  enabled = true,
}: UseHistorialPlacaParams) {
  const placaNormalizada = placa?.trim().toUpperCase() ?? "";

  const supabaseBrowser = createSupabaseBrowserClient();

  return useQuery({
    queryKey: [
      "historial-placa",
      tenantId,
      placaNormalizada,
      tipoServicio,
    ],
    enabled:
      enabled && Boolean(placaNormalizada) && Boolean(tenantId),
    staleTime: 1000 * 60 * 2, // 2 min
    queryFn: async (): Promise<HistorialPlacaItem[]> => {
      console.log("Se ejecuto la query useHistorialPlaca");
      let query = supabaseBrowser
        .from("entry_orders")
        .select(
          `
          vehiculo_placa_snapshot,
          fecha,
          vehiculo_tipo_snapshot,
          service_type,
          es_reinspeccion,
          resultado_revision,
          rate_price_snapshot,
          company_nit_snapshot,
          company_name_snapshot,
          oficina_comentario
        `,
        )
        .eq("tenant_id", tenantId!)
        .eq("vehiculo_placa_snapshot", placaNormalizada)
        .neq("estado_orden", "anulada")
        .is("deleted_at", null)
        .order("fecha", { ascending: false });

      if (tipoServicio !== "todas") {
        query = query.eq("service_type", tipoServicio as ServiceType);
      }

      const { data, error } = await query;

      if (error) throw error;

      return (data ?? []).map((row) => ({
        placa: row.vehiculo_placa_snapshot,
        fecha: row.fecha,
        tipoVehiculo: row.vehiculo_tipo_snapshot,
        tipoServicio: row.service_type as ServiceType,
        tipoInspeccion: row.es_reinspeccion
          ? "reinspeccion"
          : "primera_vez",
        dictamen: row.resultado_revision ?? null,
        valorPagado:
          row.rate_price_snapshot !== null
            ? Number(row.rate_price_snapshot)
            : null,
        empresaNit: row.company_nit_snapshot ?? null,
        empresaNombre: row.company_name_snapshot ?? null,
        comentarioOficina: row.oficina_comentario ?? null,
      }));
    },
  });
}