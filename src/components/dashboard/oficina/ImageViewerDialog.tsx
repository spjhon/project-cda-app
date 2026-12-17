
"use client";

import { useState } from "react";
import {
  Download,
  ZoomIn,
  ZoomOut,
  RotateCcw,
} from "lucide-react";

import {
  Dialog,
  DialogContent,
  DialogTitle,
} from "@/components/ui/dialog";

import { Button } from "@/components/ui/button";

interface ImageViewerDialogProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  src: string | null;
  alt?: string;
  fileName?: string;
}

const MIN_ZOOM = 0.5;
const MAX_ZOOM = 4;
const ZOOM_STEP = 0.25;

export default function ImageViewerDialog(props: ImageViewerDialogProps) {
  return (
    <ImageViewerContent
      key={`${props.open}-${props.src}`}
      {...props}
    />
  );
}

function ImageViewerContent({
  open,
  onOpenChange,
  src,
  alt = "Imagen ampliada",
  fileName = "imagen.jpg",
}: ImageViewerDialogProps) {
  const [zoom, setZoom] = useState(1);
  const [isDownloading, setIsDownloading] = useState(false);

  // Acerca la imagen.
  const zoomIn = () => {
    setZoom((prev) => Math.min(MAX_ZOOM, prev + ZOOM_STEP));
  };

  // Aleja la imagen.
  const zoomOut = () => {
    setZoom((prev) => Math.max(MIN_ZOOM, prev - ZOOM_STEP));
  };

  // Restablece el tamaño original.
  const resetZoom = () => setZoom(1);

  // Descarga la imagen utilizando su URL.
  const handleDownload = async () => {
    if (!src || isDownloading) return;

    setIsDownloading(true);

    try {
      const response = await fetch(src);

      if (!response.ok) {
        throw new Error("No se pudo descargar la imagen.");
      }

      const blob = await response.blob();
      const objectUrl = URL.createObjectURL(blob);

      try {
        const link = document.createElement("a");
        link.href = objectUrl;
        link.download = fileName;

        document.body.appendChild(link);
        link.click();
        link.remove();
      } finally {
        // Libera la URL temporal después de iniciar la descarga.
        setTimeout(() => URL.revokeObjectURL(objectUrl), 1000);
      }
    } catch (error) {
      console.error("Error descargando imagen:", error);

      // Alternativa si el servidor no permite descargar mediante fetch.
      const link = document.createElement("a");
      link.href = src;
      link.download = fileName;
      link.target = "_blank";
      link.rel = "noopener noreferrer";

      document.body.appendChild(link);
      link.click();
      link.remove();
    } finally {
      setIsDownloading(false);
    }
  };

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
     <DialogContent className="sm:max-w-6xl p-6">
        <DialogTitle className="sr-only">
          Visor de imágenes
        </DialogTitle>

        {/* Barra de herramientas */}
        <div className="flex items-center justify-between gap-2 shrink-0 pr-10">
          <div className="flex items-center gap-1">
            <Button
              type="button"
              variant="outline"
              size="icon"
              onClick={zoomOut}
              disabled={zoom <= MIN_ZOOM}
              title="Alejar"
              aria-label="Alejar imagen"
            >
              <ZoomOut className="size-4" />
            </Button>

            <span className="text-xs font-medium text-muted-foreground min-w-12 text-center tabular-nums">
              {Math.round(zoom * 100)}%
            </span>

            <Button
              type="button"
              variant="outline"
              size="icon"
              onClick={zoomIn}
              disabled={zoom >= MAX_ZOOM}
              title="Acercar"
              aria-label="Acercar imagen"
            >
              <ZoomIn className="size-4" />
            </Button>

            <Button
              type="button"
              variant="outline"
              size="icon"
              onClick={resetZoom}
              disabled={zoom === 1}
              title="Restablecer zoom"
              aria-label="Restablecer zoom"
            >
              <RotateCcw className="size-4" />
            </Button>
          </div>

          <Button
            type="button"
            variant="default"
            size="sm"
            onClick={handleDownload}
            disabled={!src || isDownloading}
            className="gap-2"
          >
            <Download className="size-4" />
            <span className="hidden sm:inline">
              {isDownloading ? "Descargando..." : "Descargar"}
            </span>
          </Button>
        </div>

        {/* Área de visualización */}
        <div className="flex-1 min-h-0 overflow-auto rounded-md bg-muted/40 border border-border flex items-center justify-center">
          {src ? (
            <img
              src={src}
              alt={alt}
              draggable={false}
              className="block max-w-full max-h-full w-auto h-auto object-contain select-none transition-transform duration-150"
              style={{
                transform: `scale(${zoom})`,
                transformOrigin: "center center",
              }}
            />
          ) : (
            <p className="text-sm text-muted-foreground">
              No hay ninguna imagen para mostrar.
            </p>
          )}
        </div>

        {/* Indicador de zoom */}
        <p className="text-[11px] text-muted-foreground text-center shrink-0">
          Utiliza los controles para ampliar o reducir la imagen.
        </p>
      </DialogContent>
    </Dialog>
  );
}
