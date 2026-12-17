import {
  Car,
  Globe,
  GraduationCap,
  Hash,
  Shield,
} from "lucide-react";

import { Dispatch, SetStateAction } from "react";
import { SimpleOrderFormData } from "./NewSimpleEntryOrderComponent";
import { Label } from "@/components/ui/label";
import { Input } from "@/components/ui/input";
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@/components/ui/select";
import { Checkbox } from "@/components/ui/checkbox";
import { Database } from "../../../../../supabase/types/database.types";

type FuelTypeEnum = Database["public"]["Enums"]["fuel_type_enum"];

interface CombustibleOption {
  value: FuelTypeEnum;
  label: string;
}

export const FUEL_OPTIONS: CombustibleOption[] = [
  { value: "gasolina", label: "Gasolina" },
  { value: "gas_natural_vehicular", label: "Gas Natural Vehicular" },
  { value: "diesel", label: "Diesel" },
  { value: "gas_gasolina", label: "Gas-Gasolina" },
  { value: "hibrido", label: "Híbrido" },
  { value: "electrico", label: "Eléctrico" },
  { value: "etanol", label: "Etanol" },
  { value: "biodiesel", label: "Biodiesel" },
  { value: "hidrogeno", label: "Hidrógeno" },
];

type VehicleServiceTypeEnum =
  Database["public"]["Enums"]["vehicle_service_type_enum"];

interface TipoServicioOption {
  value: VehicleServiceTypeEnum;
  label: string;
}

export const TIPO_SERVICIO_OPTIONS: TipoServicioOption[] = [
  { value: "particular", label: "Particular" },
  { value: "enseñanza", label: "Enseñanza" },
  { value: "oficial", label: "Oficial" },
  { value: "publico", label: "Público" },
  { value: "diplomático", label: "Diplomático" },
  { value: "especial", label: "Especial" },
];

type VehicleClassEnum =
  Database["public"]["Enums"]["vehicle_class_enum"];

interface ClaseOption {
  value: VehicleClassEnum;
  label: string;
}

export const CLASE_OPTIONS: ClaseOption[] = [
  { value: "automovil", label: "Automóvil" },
  { value: "bus", label: "Bus" },
  { value: "buseta", label: "Buseta" },
  { value: "camion", label: "Camión" },
  { value: "camioneta", label: "Camioneta" },
  { value: "campero", label: "Campero" },
  { value: "microbus", label: "Microbús" },
  { value: "tractocamion", label: "Tractocamión" },
  { value: "motocicleta", label: "Motocicleta" },
  { value: "motocarro", label: "Motocarro" },
  { value: "mototriciclo", label: "Mototriciclo" },
  { value: "cuatrimoto", label: "Cuatrimoto" },
  { value: "remolque", label: "Remolque" },
  { value: "semiremolque", label: "Semirremolque" },
  { value: "volqueta", label: "Volqueta" },
  { value: "sin_clase", label: "Sin Clase" },
  {
    value: "maquinaria_construccion_o_minera",
    label: "Maquinaria de Construcción o Minera",
  },
  { value: "ciclomotor", label: "Ciclomotor" },
  { value: "tricimoto", label: "Tricimoto" },
  { value: "cuadriciclo", label: "Cuadriciclo" },
];

type VehicleTypeEnum = Database["public"]["Enums"]["vehicle_type_enum"];

interface VehicleTypeOption {
  label: string;
  value: VehicleTypeEnum;
}

const VEHICLE_TYPE_ITEMS: VehicleTypeOption[] = [
  { label: "Liviano", value: "liviano" },
  { label: "Pesado", value: "pesado" },
  { label: "Moto 4T", value: "motocicleta_4t" },
  { label: "Moto 2T", value: "motocicleta_2t" },
  { label: "Moto Eléctrica", value: "motocicleta_electrica" },
  { label: "Moto-Carro 4T", value: "motocarro_4t" },
  { label: "Moto-Carro 2T", value: "motocarro_2t" },
  { label: "Moto-Carro Diesel", value: "motocarro_diesel" },
];

export interface SimpleVehicleDataSectionProps {
  formData: SimpleOrderFormData;
  setFormData: Dispatch<SetStateAction<SimpleOrderFormData>>;
}

export default function SimpleVehicleDataSection({
  formData,
  setFormData,
}: SimpleVehicleDataSectionProps) {


  return (
    <fieldset
      className={`mt-2 transition-all duration-500 ${formData.vehicle.placa ? "opacity-100" : "opacity-40 pointer-events-none translate-y-4"}`}
    >
      <div className="border-t pt-6">
        <legend className="text-xs font-bold uppercase text-muted-foreground tracking-widest my-5">
          4. Datos del vehiculo
        </legend>

        <div className="bg-muted/80 border rounded-xl p-6 space-y-10">
          {/* GRUPO 3.1: Identificación Básica */}
          <div className="space-y-4">
            <div className="flex items-center gap-2">
              <Car className="h-4 w-4 text-muted-foreground" />
              <span className="text-[11px] font-bold text-muted-foreground uppercase tracking-wider">
                Identificación del Vehículo
              </span>
            </div>
            <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
              <div className="space-y-2">
                <Label className="text-xs font-semibold">Marca</Label>

                <Input
                  required
                  placeholder="Ej: Chevrolet"
                  value={formData.vehicle.marca}
                  onChange={(e) =>
                    setFormData((prev) => ({
                      ...prev,
                      vehicle: {
                        ...prev.vehicle,
                        marca: e.target.value.toUpperCase(),
                      },
                    }))
                  }
                />
              </div>
              <div className="space-y-2">
                <Label className="text-xs font-semibold">Línea</Label>

                <Input
                  required
                  placeholder="Ej: Spark GT"
                  value={formData.vehicle.linea}
                  onChange={(e) =>
                    setFormData((prev) => ({
                      ...prev,
                      vehicle: {
                        ...prev.vehicle,
                        linea: e.target.value.toUpperCase(),
                      },
                    }))
                  }
                />
              </div>
              <div className="space-y-2">
                <Label className="text-xs font-semibold">Modelo (Año)</Label>

                <Input
                  required
                  type="number"
                  min={1900}
                  placeholder="Ej: 2026"
                  value={formData.vehicle.modelo}
                  onChange={(e) =>
                    setFormData((prev) => ({
                      ...prev,
                      vehicle: {
                        ...prev.vehicle,
                        modelo: e.target.value,
                      },
                    }))
                  }
                />
              </div>
             
            </div>
          </div>

          {/* GRUPO 3.2: Especificaciones Técnicas */}
          <div className="space-y-4">
            <div className="flex items-center gap-2">
              <Hash className="h-4 w-4 text-muted-foreground" />
              <span className="text-[11px] font-bold text-muted-foreground uppercase tracking-wider">
                Especificaciones Técnicas
              </span>
            </div>
            <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
            
             

              <div className="space-y-2">
                <Label className="text-xs font-semibold">Combustible</Label>

                <Select
                  required
                  items={FUEL_OPTIONS}
                  value={formData.vehicle.combustible}
                  onValueChange={(value) =>
                    setFormData((prev) => ({
                      ...prev,
                      vehicle: {
                        ...prev.vehicle,
                        combustible: value ? value : "gasolina",
                      },
                    }))
                  }
                >
                  <SelectTrigger className="h-10 w-full bg-background text-left">
                    <SelectValue placeholder="Selecciona combustible" />
                  </SelectTrigger>

                  <SelectContent alignItemWithTrigger={false}>
                    {/* Mapeo dinámico */}
                    {FUEL_OPTIONS.map((opcion) => (
                      <SelectItem key={opcion.value} value={opcion.value}>
                        {opcion.label}
                      </SelectItem>
                    ))}
                  </SelectContent>
                </Select>
              </div>

              <div className="space-y-2">
                <Label className="text-xs font-semibold">
                  Clase de Vehículo
                </Label>

                <Select
                  required
                  items={CLASE_OPTIONS}
                  value={formData.vehicle.clase}
                  onValueChange={(value) =>
                    setFormData((prev) => ({
                      ...prev,
                      vehicle: {
                        ...prev.vehicle,
                        clase: value ? value : "automovil",
                      },
                    }))
                  }
                >
                  <SelectTrigger className="h-10 w-full bg-background text-left">
                    <SelectValue placeholder="Selecciona una clase" />
                  </SelectTrigger>

                  <SelectContent alignItemWithTrigger={false}>
                    {CLASE_OPTIONS.map((opcion) => (
                      <SelectItem key={opcion.value} value={opcion.value}>
                        {opcion.label}
                      </SelectItem>
                    ))}
                  </SelectContent>
                </Select>
              </div>

              <div className="space-y-2">
                <Label className="text-xs font-semibold">
                  Tipo de Vehículo
                </Label>

                <Select
                  required
                  value={formData.vehicle.tipo_vehiculo}
                  onValueChange={(value) =>
                    setFormData((prev) => ({
                      ...prev,
                      vehicle: {
                        ...prev.vehicle,
                        tipo_vehiculo: value ? value : "",
                      },
                    }))
                  }
                  items={VEHICLE_TYPE_ITEMS}
                >
                  <SelectTrigger className="h-10 bg-background w-full">
                    <SelectValue placeholder="Selecciona un tipo" />
                  </SelectTrigger>

                  <SelectContent alignItemWithTrigger={false}>
                    {VEHICLE_TYPE_ITEMS.map((item) => (
                      <SelectItem key={item.value} value={item.value}>
                        {item.label}
                      </SelectItem>
                    ))}
                  </SelectContent>
                </Select>
              </div>

              <div className="space-y-2">
                <Label className="text-xs font-semibold">
                  Tipo de Servicio
                </Label>

                <Select
                  required
                  items={TIPO_SERVICIO_OPTIONS}
                  value={formData.vehicle.tipo_servicio_vehiculo}
                  onValueChange={(value) =>
                    setFormData((prev) => ({
                      ...prev,
                      vehicle: {
                        ...prev.vehicle,
                        tipo_servicio_vehiculo: value ? value : "particular",
                      },
                    }))
                  }
                >
                  <SelectTrigger className="h-10 w-full bg-background">
                    <SelectValue placeholder="Selecciona tipo de servicio" />
                  </SelectTrigger>

                  <SelectContent alignItemWithTrigger={false}>
                    {TIPO_SERVICIO_OPTIONS.map((opcion) => (
                      <SelectItem key={opcion.value} value={opcion.value}>
                        {opcion.label}
                      </SelectItem>
                    ))}
                  </SelectContent>
                </Select>
              </div>
            </div>
          </div>

          {/* GRUPO 3.3: Snapshots Legales (SOAT y GAS) */}
         

          {/* Checkboxes de Estado Especial */}
          <div className="space-y-4">
            <div className="flex items-center gap-2">
              <div className="h-px flex-1 bg-slate-200"></div>
              <span className="text-[10px] font-bold text-muted-foreground uppercase tracking-widest px-2">
                Estado Especial
              </span>
              <div className="h-px flex-1 bg-slate-200"></div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-3 gap-3">
              {[
                {
                  id: "blindaje",
                  label: "VEHÍCULO BLINDADO",
                  desc: "Protección balística",
                  icon: <Shield className="h-5 w-5 text-amber-600" />,
                  checked: formData.vehicle.blindaje,
                  field: "blindaje" as const,
                },
                {
                  id: "ensenanza",
                  label: "VEHÍCULO DE ENSEÑANZA",
                  desc: "Escuelas de conducción",
                  icon: <GraduationCap className="h-5 w-5 text-emerald-600" />,
                  checked: formData.vehicle.es_ensenanza,
                  field: "es_ensenanza" as const,
                },
                {
                  id: "extranjero",
                  label: "VEHÍCULO EXTRANJERO",
                  desc: "Placa o registro de otro país",
                  icon: <Globe className="h-5 w-5 text-purple-600" />,
                  checked: formData.vehicle.es_extranjero,
                  field: "es_extranjero" as const,
                },
              ].map((item) => (
                <Label
                  key={item.id}
                  className={`group relative flex flex-col gap-3 rounded-xl border p-4 cursor-pointer transition-all bg-card hover:border-blue-300 ${
                    item.checked
                      ? "border-blue-600 bg-blue-50/50 ring-1 ring-blue-600"
                      : "border-border"
                  }`}
                >
                  <div className="flex justify-between items-center">
                    <div
                      className={`p-2 border rounded-lg transition-colors ${
                        item.checked
                          ? "bg-card border-blue-100"
                          : "bg-muted border-slate-100"
                      }`}
                    >
                      {item.icon}
                    </div>

                    <Checkbox
                      checked={item.checked}
                      onCheckedChange={(checked) =>
                        setFormData((prev) => ({
                          ...prev,
                          vehicle: {
                            ...prev.vehicle,
                            [item.field]: !!checked,
                          },
                        }))
                      }
                      className="h-5 w-5 rounded-full border-slate-300 data-[state=checked]:border-blue-600 data-[state=checked]:bg-primary ml-4"
                    />
                  </div>

                  <div className="space-y-0.5">
                    <p className="text-[11px] font-black text-foreground uppercase leading-tight">
                      {item.label}
                    </p>
                    <p className="text-[10px] text-muted-foreground font-medium">
                      {item.desc}
                    </p>
                  </div>
                </Label>
              ))}
            </div>
          </div>
        </div>
      </div>
    </fieldset>
  );
}
