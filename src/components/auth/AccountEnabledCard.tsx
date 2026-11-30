
import Link from 'next/link';
import { Check } from 'lucide-react';
import { buttonVariants } from '@/components/ui/button';

import {
  Card,
  CardFooter,
  CardHeader,
  CardTitle,
  CardDescription,
} from '@/components/ui/card';
import { cn } from 'cn';

export default function AccountEnabledCard() {
  return (
    <div className="flex min-h-screen items-center justify-center bg-background p-4 text-foreground">
      <Card className="w-full max-w-md border-border/60 shadow-xl dark:shadow-2xl">
        <CardHeader className="text-center pb-2">
          <div className="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-full bg-emerald-500/10 text-emerald-600 dark:bg-emerald-500/20 dark:text-emerald-400">
            <Check className="h-7 w-7 stroke-[2.5]" />
          </div>

          <CardTitle className="text-xl font-semibold tracking-tight">
            Cuenta Habilitada Exitosamente
          </CardTitle>

          <CardDescription className="text-sm text-muted-foreground pt-1.5">
            Tu cuenta ha sido verificada y activada. Ya puedes iniciar sesión para acceder a la plataforma.
          </CardDescription>
        </CardHeader>

        <CardFooter className="pt-4">
          <Link
            href="/auth"
            className={cn(
              buttonVariants({ size: 'lg' }),
              'w-full font-medium'
            )}
          >
            Ir al inicio de sesión
          </Link>
        </CardFooter>
      </Card>
    </div>
  );
}