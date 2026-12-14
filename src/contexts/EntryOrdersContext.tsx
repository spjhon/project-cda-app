"use client";


import {
  keepPreviousData,
  UseMutateFunction,
  useMutation,
  useQuery,
  useQueryClient,
  UseQueryResult,
} from "@tanstack/react-query";
import { createContext, ReactNode, useContext, useEffect, useState } from "react";
import { DateRange } from "react-day-picker";
import { startOfMonth, format, startOfDay, subDays } from "date-fns";
import { PermissionsContext } from "./PermissionsLoaderContext";
import { usePathname } from "next/navigation";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";
import { Database } from "../../supabase/types/database.types";
import { EntryOrderListItem } from "@/types/functions_types";


interface ReceptionistLoaderContext {
  children: ReactNode;
}





export type OfficePaymentType = Database["public"]["Enums"]["office_payment_type_enum"];

// ======================================================
// Parámetros de búsqueda
// ======================================================

export interface FetchEntryOrdersParams {
  tenantId: string;
  limit?: number;
  offset?: number;
  placa?: string;
  estado?: "abierta" | "anulada" | "en_prueba" | "finalizada" | undefined;
  fechaDesde?: string;
  fechaHasta?: string;
  clienteDocumento?: string;
  propietarioDocumento?: string;
}






export interface PendingPreviousDayOrder {
  id: string;
  consecutivo: number | null;
  fecha: string;
  estado_orden: "abierta" | "en_prueba" | "finalizada" | "anulada";
  vehiculo_placa_snapshot: string;
}

export interface TenantCredits {
  cupo_fupas: number;
  cupo_certificados: number;
  updated_at: string | null; // Permitimos string ISO o null si no se ha actualizado nunca
}

export interface EntryOrdersLoaderContextType {
  entryOrdersTableData: {
    query: {
      // Query completa de TanStack Query
      entryOrdersQuery: UseQueryResult<EntryOrderListItem[], Error>;

      // Ordenamiento
      orderByColumn: string;
      setOrderByColumn: (column: string) => void;

      orderByDirection: "ASC" | "DESC";
      setOrderByDirection: (direction: "ASC" | "DESC") => void;

      // Ver anulados
      showDeleted: boolean;
      setShowDeleted: (show: boolean) => void;

      // Filtro por fechas
      dateRange: DateRange | undefined;
      setDateRange: (range: DateRange | undefined) => void;

      // Búsqueda
      searchColumn: string;
      setSearchColumn: (col: string) => void;

      searchTerm: string;
      setSearchTerm: (term: string) => void;

      // Paginación
      page: number;
      setPage: (page: number) => void;

      rowsPerPage: number;
      setRowsPerPage: (rows: number) => void;
    };

    ordenesDelDiaAnteriorQuery: {
      pendingPreviousDayOrders: PendingPreviousDayOrder[] | undefined;
      isLoadingPendingPreviousDayOrders: boolean;
      isPendingPreviousDayOrdersError: boolean;
      pendingPreviousDayOrdersError: Error | null;
    };

    tenantCreditsQuery: UseQueryResult<TenantCredits, Error>;

    mutation: {
      cancelOrder: UseMutateFunction<
        string,
        Error,
        { id: string; tenantId: string },
        unknown
      >;
      isCancelingOrder: boolean;
      errorCancelingOrder: Error | null;
      resetCancelError: () => void;
    };
  };
}







export const EntryOrdersContext =
  createContext<EntryOrdersLoaderContextType | null>(null);

export default function EntryOrdersLoaderContext({
  children,
}: ReceptionistLoaderContext) {
  //state para para que el query siepre mantenta el contexto de lo que debe mantener actualizado y en constante pooling
  //se modifica desde otro lado y se mantiene el state aqui.
  // 1. Creamos los dos estados limpios con sus valores por defecto
  const [orderByColumn, setOrderByColumn] = useState<string>("fecha");
  const [orderByDirection, setOrderByDirection] = useState<"ASC" | "DESC">(
    "DESC",
  );
  const [showDeleted, setShowDeleted] = useState<boolean>(false);



  // 🌟 Inicializado por defecto: Desde el primero de este mes hasta el último día de este mes


const hoyColombia = new Intl.DateTimeFormat("en-CA", {
  timeZone: "America/Bogota",
}).format(new Date());

const hoy = new Date(`${hoyColombia}T12:00:00`);

  const [dateRange, setDateRange] = useState<DateRange | undefined>({
    from: hoy,
    to: hoy,
  });









  // 🌟 NUEVOS ESTADOS: Inicializados con fallbacks seguros para el CDA
  const [searchColumn, setSearchColumn] = useState<string>("placa"); // Por defecto busca por Placa
  const [searchTerm, setSearchTerm] = useState<string>("");

  //paginacion       // Texto vacío al inicio
  const [page, setPage] = useState<number>(1);
  const [rowsPerPage, setRowsPerPage] = useState<number>(50); // Por defecto 10 filas

  const queryClient = useQueryClient();

  const permissionscontextRecived = useContext(PermissionsContext);

  const tenantId = permissionscontextRecived?.PermissionsContextValue.tenantObject?.id;

  

  const pathname = usePathname();

  const supabaseBrowser = createSupabaseBrowserClient();










// ============================================
// REALTIME: ESCUCHAR CAMBIOS EN ENTRY_ORDERS Y OTRAS TABLAS
// ============================================
useEffect(() => {
  if (!tenantId) return;

  const channel = supabaseBrowser
    .channel(`realtime-tenant-${tenantId}`)

    // --------------------------------------------------------
    // 1. Escuchar cambios en las órdenes de entrada
    // --------------------------------------------------------
    .on(
      "postgres_changes",
      {
        event: "*",
        schema: "public",
        table: "entry_orders",
        filter: `tenant_id=eq.${tenantId}`,
      },
      (payload) => {
        console.log("🔔 Cambio en entry_orders");

        // ======================================================
        // 1.1 Invalidaciones base (siempre, en cualquier cambio)
        // ======================================================
        queryClient.invalidateQueries({ queryKey: ["entry_orders", "list"] });
        queryClient.invalidateQueries({ queryKey: ["tenant-credits"] });
        // queryClient.invalidateQueries({ queryKey: ["pending-previous-day-orders"] });

        // ======================================================
        // 1.2 Cálculos compartidos a partir del payload
        // ======================================================
        const newOrder = payload.new as {
          estado_orden?: string;
          deleted_at?: string | null;
          es_reinspeccion?: boolean | null;
          service_type?: string;
          fecha?: string;
          created_at?: string;
        } | null;
        const oldOrder = payload.old as {
          estado_orden?: string;
          deleted_at?: string | null;
          es_reinspeccion?: boolean | null;
          service_type?: string;
          fecha?: string;
          created_at?: string;
        } | null;

        // Fila resultante (new en INSERT/UPDATE, old en DELETE)
        const fila = (newOrder ?? oldOrder) ?? null;

        const fueFinalizada =
          newOrder?.estado_orden === "finalizada" ||
          oldOrder?.estado_orden === "finalizada";

        const esReinspeccion = fila?.es_reinspeccion === true;

        const hoyBogota = new Date().toLocaleDateString("en-CA", {
          timeZone: "America/Bogota",
        });

        const esDeHoyPorFecha = fila?.fecha
          ? fila.fecha.slice(0, 10) === hoyBogota
          : false;

        const esDeHoyPorCreatedAt = fila?.created_at
          ? fila.created_at.slice(0, 10) === hoyBogota
          : false;

        // ======================================================
        // 1.3 Analytics diario
        //     Solo órdenes finalizadas, no reinspección, no borradas
        // ======================================================
        const fueBorrada =
          newOrder?.deleted_at != null || oldOrder?.deleted_at != null;

        if (fueFinalizada && !esReinspeccion && !fueBorrada) {
          queryClient.invalidateQueries({
            queryKey: ["admin_analytics_diary"],
          });
        }

        // ======================================================
        // 1.4 Desglose de precios y total del día
        //     Solo órdenes finalizadas
        // ======================================================
        if (fueFinalizada) {
          queryClient.invalidateQueries({
            queryKey: ["admin_reportes_desglose_precio", tenantId],
          });
          queryClient.invalidateQueries({
            queryKey: ["daily-system-total", tenantId],
          });
        }

        // ======================================================
        // 1.5 Vehículos por tipo (diario)
        //     Órdenes RTM de hoy (por fecha), no reinspección
        // ======================================================
        const esRTM = fila?.service_type === "RTM";

        if (esRTM && !esReinspeccion && esDeHoyPorFecha) {
          queryClient.invalidateQueries({
            queryKey: ["admin_vehicles_by_type_diary"],
          });
        }

       // ======================================================
        // 1.6 Pagos por método (diario)
        //     Órdenes de hoy (por created_at), no reinspección
        //     (esta función cuenta en_prueba y finalizada)
        // ======================================================
        if (esDeHoyPorCreatedAt && !esReinspeccion) {
          queryClient.invalidateQueries({
            queryKey: ["admin_payments_by_method_diary"],
          });
        }

        // ======================================================
        // 1.7 Contabilidad diaria
        //     Solo órdenes finalizadas, no reinspección
        //     (tras el cambio, la función solo cuenta finalizada)
        // ======================================================
        if (fueFinalizada && !esReinspeccion) {
          queryClient.invalidateQueries({
            queryKey: ["admin_analytics_contabilidad_diary"],
          });
        }
      },
    )

    // --------------------------------------------------------
    // 2. Escuchar cambios manuales en los créditos del CDA
    // --------------------------------------------------------
    .on(
      "postgres_changes",
      {
        event: "*",
        schema: "public",
        table: "tenant_credits",
        filter: `tenant_id=eq.${tenantId}`,
      },
      () => {
        console.log("🔔 Créditos actualizados manualmente");

        queryClient.invalidateQueries({ queryKey: ["tenant-credits"] });
      },
    )

    // --------------------------------------------------------
    // 3. Escuchar cambios en las plantillas (order_template)
    // --------------------------------------------------------
    .on(
      "postgres_changes",
      {
        event: "*",
        schema: "public",
        table: "order_template",
        filter: `tenant_id=eq.${tenantId}`,
      },
      () => {
        console.log("🔔 Cambio en order_template");

        queryClient.invalidateQueries({
          queryKey: ["templates", "list", tenantId],
        });
      },
    )

    // --------------------------------------------------------
    // 4. Escuchar cambios en PQAF (service_requirements)
    // --------------------------------------------------------
    .on(
      "postgres_changes",
      {
        event: "*",
        schema: "public",
        table: "service_requirements",
        filter: `tenant_id=eq.${tenantId}`,
      },
      () => {
        console.log("🔔 Cambio en PQAF");

        // Invalida por prefijo: cubre todas las combinaciones de
        // orden, fechas, búsqueda, página y filas
        queryClient.invalidateQueries({
          queryKey: ["pqaf", "list"],
        });
      },
    )

    // --------------------------------------------------------
    // 5. Escuchar cambios en pagos (entry_order_payments)
    // --------------------------------------------------------
    .on(
      "postgres_changes",
      {
        event: "*",
        schema: "public",
        table: "entry_order_payments",
        filter: `tenant_id=eq.${tenantId}`,
      },
      () => {
        console.log("🔔 Cambio en entry_order_payments");

        // Pagos por método del día
        queryClient.invalidateQueries({
          queryKey: ["admin_payments_by_method_diary"],
        });

        // Contabilidad diaria: depende de los mismos pagos
        queryClient.invalidateQueries({
          queryKey: ["admin_analytics_contabilidad_diary"],
        });
      },
    )

    // --------------------------------------------------------
    // Suscripción final
    // --------------------------------------------------------
    .subscribe((status) => {
      if (status === "SUBSCRIBED") {
        console.log(`🟢 Realtime conectado para el tenant ${tenantId}`);
      }
    });

  // Limpieza del canal al desmontar el componente o cambiar de tenant
  return () => {
    console.log(`🔴 Desconectando Realtime del tenant ${tenantId}`);
    supabaseBrowser.removeChannel(channel);
  };
}, [tenantId, queryClient, supabaseBrowser]);









// ============================================
  // TANSTACK QUERY: ÓRDENES DE ENTRADA (TABLA)
  // ============================================
  const entryOrdersQuery = useQuery({
    queryKey: [
      "entry_orders",
      "list",
      page,
      rowsPerPage,
      orderByColumn,
      orderByDirection,
      showDeleted,
      dateRange?.from ? format(dateRange.from, "yyyy-MM-dd") : "null",
      dateRange?.to ? format(dateRange.to, "yyyy-MM-dd") : "null",
      searchColumn,
      searchTerm,
    ],

    queryFn: async () => {
      console.log(
        `Pidiendo órdenes ordenadas por: ${orderByColumn} ${orderByDirection}`,
      );

      const fechaDesde = dateRange?.from
        ? format(dateRange.from, "yyyy-MM-dd")
        : format(startOfMonth(new Date()), "yyyy-MM-dd");

      const fechaHasta = dateRange?.to
        ? format(dateRange.to, "yyyy-MM-dd")
        : format(new Date(), "yyyy-MM-dd");

      const { data, error } = await supabaseBrowser.rpc(
        "fetch_entry_orders_list",
        {
          p_tenant_id: tenantId ?? "",
          p_limit: rowsPerPage,
          p_offset: (page - 1) * rowsPerPage, // 👈 Arreglado el error de sintaxis del offset
          p_order_by_column: orderByColumn,
          p_order_by_direction: orderByDirection,
          p_show_deleted: showDeleted,
          p_fecha_desde: fechaDesde,
          p_fecha_hasta: fechaHasta,
          p_search_column: searchColumn,
          p_search_term: searchTerm,
        },
      );

      if (error) {
        throw new Error(error.message);
      }

      return (data as unknown as EntryOrderListItem[]) || [];
    },

    staleTime: Infinity,
    refetchOnWindowFocus: false,
    
    enabled:
  !!tenantId &&
  (pathname === "/dashboard/admin" ||
    pathname === "/dashboard/recepcionista/ordenes-de-entrada" ||
    pathname === "/dashboard/director-tecnico" ||
    pathname === "/dashboard/oficina"),
    placeholderData: keepPreviousData, // 👈 ¡Clave para tablas! Transición fluida al paginar o filtrar.
  });
































// ============================================
  // TANSTACK QUERY: ÓRDENES PENDIENTES DÍAS ANTERIORES
  // ============================================
  const {
    data: pendingPreviousDayOrders = [],
    isLoading: isLoadingPendingPreviousDayOrders,
    isError: isPendingPreviousDayOrdersError,
    error: pendingPreviousDayOrdersError,
  } = useQuery<PendingPreviousDayOrder[]>({
    queryKey: ["pending-previous-day-orders", tenantId],

    enabled:
  !!tenantId &&
  (pathname === "/dashboard/admin" ||
    pathname === "/dashboard/recepcionista/ordenes-de-entrada" ||
    pathname === "/dashboard/director-tecnico" ||
    pathname === "/dashboard/oficina"),

    // 💡 CAMBIO CLAVE: Quitamos Infinity para que los datos operativos 
    // se mantengan frescos y reflejen la realidad si una orden es cerrada.
    staleTime: Infinity,
    refetchOnWindowFocus: false,

    queryFn: async () => {
      console.log("Se ejecuto la query verificacion de placas del dia anterior")
      const fechaDesde = startOfDay(subDays(new Date(), 7)).toISOString();
      const fechaHasta = startOfDay(new Date()).toISOString();

      if (!tenantId) {
        throw new Error("Tenant ID no definido.");
      }

           const { data, error } = await supabaseBrowser
        .from("entry_orders")
        .select(
          `
          id,
          consecutivo,
          fecha,
          estado_orden,
          vehiculo_placa_snapshot
        `,
        )
        .eq("tenant_id", tenantId)
        .gte("fecha", fechaDesde)
        .lt("fecha", fechaHasta)
        .in("estado_orden", ["abierta", "en_prueba"])
        .is("deleted_at", null)
        .order("fecha", { ascending: true }); // 👈 Ordenamos por fecha

      if (error) {
        throw new Error(error.message);
      }

      return data ?? [];
    },
  });









  // Mutación para la ANULACIÓN de la orden
  const {
    mutate: cancelOrder,
    isPending: isCancelingOrder,
    error: errorCancelingOrder,
    reset: resetCancelError,
  } = useMutation({
    mutationFn: async ({ id, tenantId }: { id: string; tenantId: string }) => {
      // 🌟 1. Validar el estado actual de la orden en la base de datos antes de anular
      const { data: currentOrder, error: fetchError } = await supabaseBrowser
        .from("entry_orders")
        .select("estado_orden")
        .eq("id", id)
        .eq("tenant_id", tenantId)
        .single();

      if (fetchError) {
        throw new Error(
          `Error al verificar el estado de la orden: ${fetchError.message}`,
        );
      }

      if (!currentOrder) {
        throw new Error("La orden de entrada no fue encontrada.");
      }

      // 🌟 2. Bloqueo si ya está finalizada o anulada
      if (
        currentOrder.estado_orden === "finalizada" ||
        currentOrder.estado_orden === "en_prueba"
      ) {
        throw new Error(
          `No se puede anular la orden porque ya se encuentra en estado "${currentOrder.estado_orden.toUpperCase()}".`,
        );
      }

      // 🌟 3. Ejecutar el Soft Delete solo si pasa la validación
      const { data, error } = await supabaseBrowser
        .from("entry_orders")
        .update({
          deleted_at: new Date().toISOString(),
          estado_orden: "anulada",
        })
        .eq("id", id)
        .eq("tenant_id", tenantId)
        .neq("estado_orden", "finalizada") // Filtro defensivo extra a nivel de query
        .neq("estado_orden", "anulada")
        .select("id");

      if (error) {
        throw new Error(
          `Error al anular la orden de entrada: ${error.message}`,
        );
      }

      if (!data || data.length === 0) {
        throw new Error(
          "No se pudo anular la orden. Es posible que haya cambiado de estado recientemente o no tengas permisos.",
        );
      }

      return id;
    },

    onSuccess: () => {
      // Invalidamos la caché para refrescar la lista/tabla de órdenes
      queryClient.invalidateQueries({ queryKey: ["entry_orders", "list"] });
    },

    onError: (err: Error) => {
      console.error("Fallo en la anulación de orden:", err.message);
    },
  });







  //QUERY PARA MANTENER ACTUALIZADAS LAS FUPAS
  //QUERY PARA OBTENER LOS CRÉDITOS DEL TENANT
 const tenantCreditsQuery = useQuery({
  queryKey: ["tenant-credits", tenantId],
  enabled:
  !!tenantId &&
  (pathname === "/dashboard/admin" ||
    pathname === "/dashboard/recepcionista/ordenes-de-entrada" ||
    pathname === "/dashboard/director-tecnico" ||
    pathname === "/dashboard/oficina"),
refetchOnWindowFocus: false,
  staleTime: Infinity,
  

  queryFn: async () => {
    console.log("Se ejecuto la query tenantCreditsQuery");
    if (!tenantId) {
      throw new Error("Tenant ID no definido.");
    }

    const { data, error } = await supabaseBrowser
      .rpc("get_tenant_credits", {
        p_tenant_id: tenantId,
      })
      .single();

    if (error) {
      throw new Error(error.message);
    }

    return data as unknown as TenantCredits;
  },
});







  const EntryOrdersContextValue = {
    entryOrdersTableData: {
      query: {
        entryOrdersQuery,

        // 🌟 Compartimos los nuevos estados y sus funciones mutadoras
        orderByColumn,
        setOrderByColumn,
        orderByDirection,
        setOrderByDirection,

        //habilidad de poder ver los anulados
        showDeleted,
        setShowDeleted,

        // 🌟 EXPONEMOS EL STATE AL CONTEXTO CONSUMIDOR
        dateRange,
        setDateRange,

        // 🌟 Inyectamos las nuevas propiedades en el Provider
        searchColumn,
        setSearchColumn,
        searchTerm,
        setSearchTerm,

        //Paginacion
        page,
        setPage,
        rowsPerPage,
        setRowsPerPage,
      },
      ordenesDelDiaAnteriorQuery: {
        pendingPreviousDayOrders,
        isLoadingPendingPreviousDayOrders,
        isPendingPreviousDayOrdersError,
        pendingPreviousDayOrdersError,
      },
      // Dentro de entryOrdersTableData
      tenantCreditsQuery,
      mutation: {
        cancelOrder: cancelOrder,
        isCancelingOrder: isCancelingOrder,
        errorCancelingOrder: errorCancelingOrder,
        resetCancelError: resetCancelError,
      },
    },
  };

  return (
    <EntryOrdersContext.Provider value={EntryOrdersContextValue}>
      {children}
    </EntryOrdersContext.Provider>
  );
}

