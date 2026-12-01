"use client";

import { usePathname } from "next/navigation";
import Link from "next/link";
import {
  CircleDollarSign,
  ClipboardList,
  FileBarChart,
  FilePenLine,
  FileStack,
  LayoutDashboard,
  LucideIcon,
  PlusCircle,
  UserCog,
} from "lucide-react";

import { Avatar, AvatarFallback, AvatarImage } from "@/components/ui/avatar";

import {
  Sidebar,
  SidebarContent,
  SidebarFooter,
  SidebarGroup,
  SidebarGroupContent,
  SidebarGroupLabel,
  SidebarHeader,
  SidebarMenu,
  SidebarMenuButton,
  SidebarMenuItem,
} from "@/components/ui/sidebar";
import { LogoutButton } from "@/components/dashboard/recepcionista/LogoutButton";
import { useContext, useMemo } from "react";
import { PermissionsContext } from "@/contexts/PermissionsLoaderContext";
import { Separator } from "./separator";
import { ModeToggle } from "../landingPage/NavBar/mode-toggle";
import { Button } from "./button";

interface NavItem {
  title: string;
  description: string;
  href: string;
  icon: LucideIcon;
}

interface AppSidebarProps {
  rol: string; // 👈 Aquí declaramos que NAV_DATA es el array
}

interface NavItem {
  title: string;
  description: string;
  href: string;
  icon: LucideIcon;
}

const NavRecepcionista: NavItem[] = [
  {
    title: "Nueva Orden de Entrada",
    description: "Crear una nueva orden de entrada",
    href: "/dashboard/recepcionista",
    icon: PlusCircle, // ✨ Limpio, directo, invita a la acción
  },
  {
    title: "Órdenes de Entrada",
    description: "Listado de órdenes de entrada",
    href: "/dashboard/recepcionista/ordenes-de-entrada",
    icon: FileStack, // ✨ Da la sensación de un archivo digital con múltiples órdenes
  },

  {
    title: "Mi Perfil", // 🔥 NUEVO MÓDULO
    description: "Gestionar tu cuenta, firma y credenciales",
    href: "/dashboard/recepcionista/perfil",
    icon: UserCog, // Queda impecable con el contenedor dinámico del sidebar
  },
];

const NavOficina: NavItem[] = [
  {
    title: "Órdenes de Entrada",
    description: "Listado de órdenes de entrada",
    href: "/dashboard/oficina",
    icon: FileStack, // ✨ Da la sensación de un archivo digital con múltiples órdenes
  },

  {
    title: "Configuración Precios", // 🔥 NUEVO MÓDULO
    description: "Precios y Tarifas",
    href: "/dashboard/oficina/precios",
    icon: UserCog, // Queda impecable con el contenedor dinámico del sidebar
  },

  {
    title: "Cierre de caja", // 🔥 NUEVO MÓDULO
    description: "Cierre de caja diario",
    href: "/dashboard/oficina/cierre-caja",
    icon: UserCog, // Queda impecable con el contenedor dinámico del sidebar
  },

  {
    title: "Mi Perfil", // 🔥 NUEVO MÓDULO
    description: "Gestionar tu cuenta, firma y credenciales",
    href: "/dashboard/oficina/perfil",
    icon: UserCog, // Queda impecable con el contenedor dinámico del sidebar
  },
];

const NavAdmin: NavItem[] = [
  {
    title: "Órdenes de Entrada",
    description: "Listado de órdenes de entrada",
    href: "/dashboard/admin",
    icon: FileStack, // ✨ Da la sensación de un archivo digital con múltiples órdenes
  },

  {
    title: "Analítica", // 🔥 NUEVO MÓDULO
    description: "Estadísticas sobre las ordenes de entrada",
    href: "/dashboard/admin/analitica",
    icon: UserCog, // Queda impecable con el contenedor dinámico del sidebar
  },

  {
    title: "Analítica Contable", // 🔥 NUEVO MÓDULO
    description: "Estadísticas contables del CDA",
    href: "/dashboard/admin/analitica-contable",
    icon: CircleDollarSign, // Queda impecable con el contenedor dinámico del sidebar
  },

  {
    title: "Informes", // 🔥 NUEVO MÓDULO
    description: "Resumen Diario y Mensual de los servicios del CDA",
    href: "/dashboard/admin/informes",
    icon: FileBarChart, // Queda impecable con el contenedor dinámico del sidebar
  },

  {
    title: "PQAF", // 🔥 NUEVO MÓDULO
    description: "Peticiones, Quejas, Apelaciones, Felicitaciones",
    href: "/dashboard/admin/pqaf",
    icon: UserCog, // Queda impecable con el contenedor dinámico del sidebar
  },

  {
    title: "Mi Perfil", // 🔥 NUEVO MÓDULO
    description: "Gestionar tu cuenta, firma y credenciales",
    href: "/dashboard/admin/perfil",
    icon: UserCog, // Queda impecable con el contenedor dinámico del sidebar
  },
];

const NavDirectorTecnico: NavItem[] = [
  {
    title: "Órdenes de Entrada",
    description: "Listado de órdenes de entrada",
    href: "/dashboard/director-tecnico",
    icon: FileStack, // ✨ Da la sensación de un archivo digital con múltiples órdenes
  },
  {
    title: "Nueva Plantilla Orden de Entrada", // Ojo: podrías renombrarlo a "Editor de Órdenes" para diferenciarlo de la primera
    description: "Creación y edición de órdenes de entrada",
    href: "/dashboard/director-tecnico/crear-orden-de-entrada",
    icon: FilePenLine, // ✨ El lápiz sobre el documento grita "creación / edición"
  },
  {
    title: "Plantillas Creadas",
    description: "Listado de plantillas creadas",
    href: "/dashboard/director-tecnico/plantillas-creadas",
    icon: ClipboardList, // ✨ Representa fielmente los formatos de inspección ISO
  },

  {
    title: "Mi Perfil", // 🔥 NUEVO MÓDULO
    description: "Gestionar tu cuenta, firma y credenciales",
    href: "/dashboard/director-tecnico/perfil",
    icon: UserCog, // Queda impecable con el contenedor dinámico del sidebar
  },
];

export function AppSidebar({ rol }: AppSidebarProps) {
  let NAV_DATA = NavOficina; // Valor por defecto

  switch (rol) {
    case "recepcionista":
      NAV_DATA = NavRecepcionista;
      break;
    case "oficina":
      NAV_DATA = NavOficina;
      break;
    case "director-tecnico":
      NAV_DATA = NavDirectorTecnico;
      break;
    case "admin":
      NAV_DATA = NavAdmin;
      break;
  }

  const contextRecived = useContext(PermissionsContext);

  const tenantData = contextRecived?.PermissionsContextValue.tenantObject;
  const user = contextRecived?.PermissionsContextValue.user;

  const tenantModules = contextRecived?.PermissionsContextValue.tenantModules;

  const hasFullInfoModule = tenantModules?.some(
    (module) =>
      module.code === "full_info_module" &&
      module.is_active &&
      module.is_enabled,
  );

  const filteredNavData = useMemo(() => {
    if (rol !== "director-tecnico" || hasFullInfoModule) {
      return NAV_DATA;
    }

    return NAV_DATA.filter(
      (item) =>
        item.href !== "/dashboard/director-tecnico/crear-orden-de-entrada" &&
        item.href !== "/dashboard/director-tecnico/plantillas-creadas",
    );
  }, [rol, hasFullInfoModule]);

  const pathname = usePathname();

  // Función para verificar si la ruta está activa
  const isActive = (path: string) => pathname === path;

  return (
    <Sidebar variant="inset" className="p-0">
      <SidebarHeader className="flex flex-col gap-2.5 px-4 py-3 border-b border-sidebar-border/50border ">
        {/* Funciones helper internas para las iniciales */}
        {(() => {
          const getTenantInitials = (name?: string) => {
            if (!name) return "CDA";
            return name
              .split(" ")
              .map((n) => n[0])
              .join("")
              .substring(0, 2)
              .toUpperCase();
          };

          const getUserInitials = (name?: string) => {
            if (!name) return "U";
            return name
              .split(" ")
              .map((n) => n[0])
              .join("")
              .substring(0, 2)
              .toUpperCase();
          };

          return (
            <>
              {/* BLOQUE 1: DATOS DEL TENANT (CDA / ORGANIZACIÓN) */}
              <div className="flex items-center gap-3 group/tenant">
                <Avatar className="h-9 w-9 rounded-lg border border-border/60 shadow-xs bg-background transition-transform duration-200 group-hover/tenant:scale-102">
                  <AvatarImage
                    src={tenantData?.logo_url || undefined}
                    alt={tenantData?.name || "Organización"}
                    className="object-contain p-1"
                  />
                  <AvatarFallback className="rounded-lg bg-primary/10 text-primary text-xs font-bold">
                    {getTenantInitials(tenantData?.name)}
                  </AvatarFallback>
                </Avatar>

                <div className="grid flex-1 text-left leading-tight">
                  <span className="truncate font-semibold text-sm text-foreground tracking-tight">
                    {tenantData?.name || "Cargando CDA..."}
                  </span>
                  <span className="truncate text-[10px] text-muted-foreground/90 font-normal tracking-wideACL">
                    {tenantData?.domain || "cda-sistema.com"}
                  </span>
                </div>
              </div>

              {/* Separador minimalista estilo Shadcn */}
              <Separator className="bg-sidebar-border/60 my-0.5" />

              {/* BLOQUE 2: DATOS DEL USUARIO LOGUEADO */}
              <div className="flex items-center gap-3 px-0.5 opacity-85 hover:opacity-100 transition-opacity duration-200">
                <Avatar className="h-7 w-7 rounded-full border border-sidebar-border bg-sidebar-accent">
                  <AvatarFallback className="rounded-full bg-muted text-[10px] font-medium text-muted-foreground">
                    {getUserInitials(user?.name)}
                  </AvatarFallback>
                </Avatar>

                <div className="grid flex-1 text-left leading-none space-y-0.5">
                  <span className="truncate text-xs font-medium text-sidebar-foreground">
                    {user?.name || "Usuario Activo"}
                  </span>
                  {user?.email && (
                    <span className="truncate text-[10px] text-muted-foreground font-normal">
                      {user.email}
                    </span>
                  )}
                </div>
              </div>
            </>
          );
        })()}
      </SidebarHeader>

      <SidebarContent className="">
        <SidebarGroup>
          <SidebarGroupLabel className="px-2 py-3">
            <div className="flex items-center justify-between w-full px-3 py-2 rounded-lg font-semibold tracking-wide text-xs uppercase transition-all duration-200 border shadow-sm bg-linear-to-r from-blue-500/10 via-indigo-500/10 to-purple-500/10 border-blue-500/20 text-blue-700 dark:from-blue-500/20 dark:via-indigo-500/20 dark:to-purple-500/20 dark:border-blue-400/30 dark:text-blue-300">
              <span>Rol Actual:</span>
              <span className="font-bold underline decoration-blue-500/50 underline-offset-4">
                {rol.replace("-", " ")}
              </span>
            </div>
          </SidebarGroupLabel>

          <SidebarGroupContent className="flex flex-col gap-2 px-2">
            <SidebarMenu>
              {filteredNavData.map((item) => {
                const active = isActive(item.href);
                const Icon = item.icon;

                return (
                  <SidebarMenuItem key={item.href}>
                    <Link href={item.href}>
                      <SidebarMenuButton
                        isActive={active}
                        className={`h-15 w-full justify-start rounded-md my-3 border border-sidebar-border bg-sidebar-accent/50 text-sidebar-foreground transition-all duration-75 cursor-pointer font-bold shadow-2xl active:bg-sidebar-accent
                        
                          ${
                            active
                              ? "translate-x-0.5 translate-y-0.5 shadow-none bg-sidebar-accent text-sidebar-accent-foreground border-sidebar-border"
                              : "text-sidebar-foreground/80 hover:text-sidebar-foreground hover:bg-sidebar-accent"
                          }
                        `}
                      >
                        {/* Icono plano adaptativo */}
                        <Icon className="w-20 shrink-0 text-sidebar-foreground" />

                        {/* Bloque de Textos con tokens de Shadcn */}
                        <div className="flex flex-col text-left space-y-1 font-bold">
                          <span className="text-sm tracking-tight leading-none text-sidebar-foreground">
                            {item.title}
                          </span>
                          {item.description && (
                            <span className="text-xs font-normal text-sidebar-foreground/60 tracking-wide leading-none">
                              {item.description}
                            </span>
                          )}
                        </div>
                      </SidebarMenuButton>
                    </Link>
                  </SidebarMenuItem>
                );
              })}
            </SidebarMenu>
          </SidebarGroupContent>
        </SidebarGroup>
      </SidebarContent>

      <SidebarFooter className="p-4 border-t border-sidebar-border/60 flex flex-col gap-3">
        {/* Cambiar perfil */}
        <Button variant="outline" className="w-full p-0">
          <Link
            href="/dashboard"
            prefetch
            className="flex h-full w-full items-center justify-center gap-2 px-4 py-2"
          >
            <LayoutDashboard className="h-4 w-4" />
            <span>Cambiar Perfil</span>
          </Link>
        </Button>

        {/* Acciones inferiores */}
        <div className="flex items-center justify-center gap-2 w-full">
          <LogoutButton />
          <ModeToggle />
        </div>

        <span className="text-xs text-center text-muted-foreground font-medium uppercase tracking-wider">
          SaaS CDA - v1.0
        </span>
      </SidebarFooter>
    </Sidebar>
  );
}
