// components/HistorialPlacaDialog.tsx
"use client";

import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogDescription,
} from "@/components/ui/dialog";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";
import { Badge } from "@/components/ui/badge";
import {
  TipoServicioFiltro,
  useHistorialPlaca,
} from "@/lib/client-actions/useHistorialPlaca";
import { Loader2, AlertCircle, CheckCircle2, XCircle } from "lucide-react";
import { useState } from "react";

type Props = {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  placa: string;
  tipoServicio: string; // el label que ya tienes, solo informativo
  tenantId: string | null | undefined;
};

// Mapa de dictamen → badge (mismo lenguaje visual que la tabla principal)
const DICTAMEN_MAP: Record<
  string,
  {
    label: string;
    className: string;
    icon: React.ComponentType<{ className?: string }>;
  }
> = {
  aprobado: {
    label: "Aprobado",
    className:
      "bg-emerald-100 text-emerald-800 border-emerald-400 dark:bg-emerald-900/30 dark:text-emerald-400 dark:border-emerald-800 font-bold",
    icon: CheckCircle2,
  },
  rechazado: {
    label: "Rechazado",
    className:
      "bg-rose-100 text-rose-800 border-rose-400 dark:bg-rose-900/30 dark:text-rose-400 dark:border-rose-800 font-bold",
    icon: XCircle,
  },
};

const INSPECCION_MAP: Record<string, { label: string; className: string }> = {
  reinspeccion: {
    label: "Reinspección",
    className:
      "bg-indigo-100 text-indigo-800 border-indigo-300 dark:bg-indigo-900/30 dark:text-indigo-400 dark:border-indigo-800",
  },
  primera_vez: {
    label: "Primera vez",
    className:
      "bg-purple-100 text-purple-800 border-purple-300 dark:bg-purple-900/30 dark:text-purple-400 dark:border-purple-800",
  },
};

export default function HistorialPlacaDialog({
  open,
  onOpenChange,
  placa,
  tenantId,
}: Props) {
  const [filtroServicio, setFiltroServicio] =
    useState<TipoServicioFiltro>("todas");

  const { data, isLoading, isError, error } = useHistorialPlaca({
    placa,
    tenantId,
    tipoServicio: filtroServicio,
    enabled: open,
  });

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent
          className="max-h-[90vh] overflow-y-auto "
          style={{ maxWidth: "80rem" }}
        >
        <DialogHeader className="pr-8">
          <DialogTitle className="text-lg sm:text-xl">
            Historial de la placa {placa}
          </DialogTitle>
          <DialogDescription className="text-xs sm:text-sm">
            Órdenes registradas para este vehículo, de la más reciente a la más
            antigua.
          </DialogDescription>
        </DialogHeader>

        {/* Contenedor: scroll horizontal SOLO aquí cuando la tabla no quepa */}
        <div className="border border-border rounded-xl overflow-hidden bg-background">
          <div className="overflow-x-auto">
            <Table className="min-w-250">
              <TableHeader className="bg-muted/50 border-b border-border">
                <TableRow className="hover:bg-transparent">
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    Placa
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    Fecha
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    Tipo vehículo
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    Servicio
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    Inspección
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    Dictamen
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11 text-right">
                    Pagado
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    NIT empresa
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    Empresa
                  </TableHead>
                  <TableHead className="whitespace-nowrap font-semibold text-foreground h-11">
                    Comentario oficina
                  </TableHead>
                </TableRow>
              </TableHeader>

              <TableBody>
                {isLoading ? (
                  <TableRow>
                    <TableCell colSpan={10} className="h-40 text-center">
                      <Loader2 className="mx-auto h-6 w-6 animate-spin text-primary" />
                    </TableCell>
                  </TableRow>
                ) : isError ? (
                  <TableRow>
                    <TableCell
                      colSpan={10}
                      className="h-40 text-center text-destructive"
                    >
                      <AlertCircle className="mx-auto mb-2 h-5 w-5" />
                      {(error as Error)?.message ?? "Error cargando historial"}
                    </TableCell>
                  </TableRow>
                ) : data && data.length > 0 ? (
                  data.map((row, idx) => {
                    const dictamenConfig =
                      row.dictamen && DICTAMEN_MAP[row.dictamen]
                        ? DICTAMEN_MAP[row.dictamen]
                        : null;
                    const DictamenIcon = dictamenConfig?.icon;
                    const inspeccionConfig =
                      INSPECCION_MAP[row.tipoInspeccion] ??
                      INSPECCION_MAP.primera_vez;

                    return (
                      <TableRow
                        key={`${row.fecha}-${idx}`}
                        className="border-b border-border transition-colors hover:bg-muted/50 even:bg-muted/20"
                      >
                        <TableCell className="whitespace-nowrap py-3">
                          <span className="font-bold text-base tracking-wide text-foreground">
                            {row.placa}
                          </span>
                        </TableCell>

                        <TableCell className="whitespace-nowrap py-3 text-sm text-foreground">
                          {new Date(row.fecha).toLocaleString("es-CO", {
                            dateStyle: "short",
                            timeStyle: "short",
                          })}
                        </TableCell>

                        <TableCell className="whitespace-nowrap py-3 text-sm text-foreground font-medium">
                          {row.tipoVehiculo}
                        </TableCell>

                        <TableCell className="whitespace-nowrap py-3">
                          <span className="inline-flex items-center rounded-md border border-border bg-muted px-2.5 py-1 text-xs font-semibold tracking-tight text-foreground">
                            {row.tipoServicio}
                          </span>
                        </TableCell>

                        <TableCell className="whitespace-nowrap py-3">
                          <Badge
                            variant="outline"
                            className={`shadow-sm ${inspeccionConfig.className}`}
                          >
                            {inspeccionConfig.label}
                          </Badge>
                        </TableCell>

                        <TableCell className="whitespace-nowrap py-3">
                          {dictamenConfig && DictamenIcon ? (
                            <Badge
                              variant="outline"
                              className={`gap-1 px-2.5 py-0.5 text-xs shadow-sm ${dictamenConfig.className}`}
                            >
                              <DictamenIcon className="h-3.5 w-3.5 shrink-0" />
                              {dictamenConfig.label}
                            </Badge>
                          ) : (
                            <span className="text-xs italic text-muted-foreground">
                              {row.dictamen ?? "Pendiente"}
                            </span>
                          )}
                        </TableCell>

                        <TableCell className="whitespace-nowrap py-3 text-right tabular-nums">
                          {row.valorPagado !== null && row.valorPagado > 0 ? (
                            <span className="text-base font-bold text-emerald-600 dark:text-emerald-400">
                              {row.valorPagado.toLocaleString("es-CO", {
                                style: "currency",
                                currency: "COP",
                                maximumFractionDigits: 0,
                              })}
                            </span>
                          ) : (
                            <span className="text-sm font-medium text-muted-foreground">
                              {row.valorPagado === 0
                                ? row.valorPagado.toLocaleString("es-CO", {
                                    style: "currency",
                                    currency: "COP",
                                    maximumFractionDigits: 0,
                                  })
                                : "—"}
                            </span>
                          )}
                        </TableCell>

                        <TableCell className="whitespace-nowrap py-3 text-sm text-muted-foreground">
                          {row.empresaNit ?? "—"}
                        </TableCell>

                        <TableCell className="whitespace-nowrap py-3 text-sm text-foreground">
                          {row.empresaNombre ?? "—"}
                        </TableCell>

                        <TableCell
                          className="max-w-55 truncate py-3 text-sm text-muted-foreground"
                          title={row.comentarioOficina ?? ""}
                        >
                          {row.comentarioOficina ?? "—"}
                        </TableCell>
                      </TableRow>
                    );
                  })
                ) : (
                  <TableRow>
                    <TableCell
                      colSpan={10}
                      className="h-40 text-center text-muted-foreground"
                    >
                      No hay órdenes registradas para esta placa.
                    </TableCell>
                  </TableRow>
                )}
              </TableBody>
            </Table>
          </div>
        </div>
      </DialogContent>
    </Dialog>
  );
}
