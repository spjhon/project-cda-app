"use server";

import { createSupabaseAdminClient } from "@/lib/supabase/admin";

export async function resendConfirmationEmail(email: string, tenant: string) {
  const supabaseAdmin = createSupabaseAdminClient();
  const emailLowered = email.toLowerCase();

  // Reenviar el correo de confirmación usando el SMTP configurado en Supabase (Resend).
  // No crea usuario nuevo, no toca la contraseña y no inicia sesión automáticamente.
  const { error } = await supabaseAdmin.auth.resend({
    type: "signup",
    email: emailLowered,
    options: {
        // Aquí construyes la URL del tenant dinámicamente
        emailRedirectTo: `https://${tenant}.${process.env.NEXT_PUBLIC_ROOT_DOMAIN}/auth/confirm`,
      },
  });

  if (error) {
    return { error: "No se pudo reenviar el correo: " + error.message };
  }

  return { success: true, message: "Correo de confirmación reenviado." };
}