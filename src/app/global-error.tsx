"use client";

import { useEffect } from "react";
import Link from "next/link";
import { AlertCircle, RotateCcw, Home } from "lucide-react";

export default function GlobalError({
  error,
  reset,
}: {
  error: Error & { digest?: string };
  reset: () => void;
}) {
  useEffect(() => {
    // Aquí puedes enviar el error a un servicio de logging (Sentry, etc.)
    console.error("Global error:", error);
  }, [error]);

  return (
    <html lang="es">
      <body className="min-h-screen bg-background font-sans antialiased">
        <div className="flex items-center justify-center min-h-screen p-4">
          <div className="w-full max-w-md border border-black p-8 sm:p-12 rounded-xs bg-white dark:bg-card">
            <div className="flex flex-col space-y-4 text-center">
              <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-full bg-destructive/15 text-destructive">
                <AlertCircle className="h-6 w-6" />
              </div>

              <div className="space-y-2">
                <h1 className="text-2xl font-semibold tracking-tight">
                  Algo salió mal
                </h1>
                <p className="text-sm text-muted-foreground">
                  Ha ocurrido un error inesperado en la aplicación. Puedes
                  intentar recargar la página o volver al inicio.
                </p>
              </div>

              {error.digest && (
                <div className="rounded-md border bg-muted p-3 font-mono text-xs text-muted-foreground break-all">
                  ID del error: {error.digest}
                </div>
              )}

              <div className="flex flex-col sm:flex-row gap-2 pt-2">
                <button
                  onClick={reset}
                  className="inline-flex h-10 flex-1 items-center justify-center gap-2 rounded-md bg-primary px-4 py-2 text-sm font-medium text-primary-foreground shadow transition-colors hover:bg-primary/90 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring cursor-pointer"
                >
                  <RotateCcw className="h-4 w-4" />
                  Reintentar
                </button>

                <Link
                  href="/"
                  className="inline-flex h-10 flex-1 items-center justify-center gap-2 rounded-md border border-input bg-background px-4 py-2 text-sm font-medium shadow-sm transition-colors hover:bg-accent hover:text-accent-foreground focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring"
                >
                  <Home className="h-4 w-4" />
                  Volver al inicio
                </Link>
              </div>
            </div>
          </div>
        </div>
      </body>
    </html>
  );
}