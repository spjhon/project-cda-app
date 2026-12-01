// src/lib/zod-schemas/cashClosure.ts
import { z } from "zod";
export const cashClosureSchema = z
  .object({
    tenant_id: z
      .string({ error: "El tenant_id debe ser un string." })
      .min(1, { error: "El tenant_id es obligatorio." }),

    service_type: z.enum(["RTM"], {
      error: "El servicio debe ser RTM.",
    }),

    closure_date: z
      .string()
      .regex(/^\d{4}-\d{2}-\d{2}$/, { error: "La fecha debe tener formato YYYY-MM-DD." })
      .refine(
        (val) => {
          const selected = new Date(val + "T00:00:00");
          const today = new Date();
          today.setHours(0, 0, 0, 0);
          return selected <= today;
        },
        { error: "La fecha no puede ser futura." }
      ),

    cash_amount: z
      .number({ error: "El monto en efectivo debe ser un número." })
      .min(0, { error: "El monto en efectivo no puede ser negativo." })
      .multipleOf(0.01, { error: "El monto en efectivo debe tener máximo dos decimales." }),

    card_amount: z
      .number({ error: "El monto en tarjetas debe ser un número." })
      .min(0, { error: "El monto en tarjetas no puede ser negativo." })
      .multipleOf(0.01, { error: "El monto en tarjetas debe tener máximo dos decimales." }),

    credit_amount: z
      .number({ error: "El monto en crédito debe ser un número." })
      .min(0, { error: "El monto en crédito no puede ser negativo." })
      .multipleOf(0.01, { error: "El monto en crédito debe tener máximo dos decimales." }),

    total_registered: z
      .number({ error: "El total registrado debe ser un número." })
      .min(0, { error: "El total registrado no puede ser negativo." }),

    total_system: z
      .number({ error: "El total del sistema debe ser un número." })
      .min(0, { error: "El total del sistema no puede ser negativo." }),

    difference: z.number({ error: "La diferencia debe ser un número." }),

    closed_by_name: z
      .string()
      .trim()
      .min(3, { error: "El nombre del usuario debe tener al menos 3 caracteres." }),

    closed_by_document_type: z
      .string()
      .trim()
      .min(1, { error: "El tipo de documento es obligatorio." }),

    closed_by_document_number: z
      .string()
      .trim()
      .min(3, { error: "El número de documento debe tener al menos 3 caracteres." }),

    notes: z
      .string()
      .trim()
      .max(1000, { error: "Las observaciones no pueden superar los 1000 caracteres." })
      .nullable(),

    jasper_screenshot_path: z
      .string()
      .min(1, { error: "El comprobante de la entidad recaudadora es obligatorio." }),

    accounting_screenshot_path: z
      .string()
      .min(1, { error: "El comprobante del software contable es obligatorio." }),
  })
  .refine(
    (data) => data.total_registered === data.total_system,
    {
      error: "El total reportado debe coincidir exactamente con el total del sistema. No se permite diferencia en el cierre.",
      path: ["difference"],
    }
  );

export type CashClosureInput = z.infer<typeof cashClosureSchema>;