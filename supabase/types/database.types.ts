export type Json = string | number | boolean | null | { [key: string]: Json | undefined } | Json[];

export type Database = {
  graphql_public: {
    Tables: {
      [_ in never]: never;
    };
    Views: {
      [_ in never]: never;
    };
    Functions: {
      graphql: {
        Args: { extensions?: Json; operationName?: string; query?: string; variables?: Json };
        Returns: Json;
      };
    };
    Enums: {
      [_ in never]: never;
    };
    CompositeTypes: {
      [_ in never]: never;
    };
  };
  public: {
    Tables: {
      cash_closures: {
        Row: {
          accounting_screenshot_path: string | null;
          card_amount: number;
          cash_amount: number;
          closed_by_document_number: string;
          closed_by_document_type: string;
          closed_by_name: string;
          closure_date: string;
          created_at: string;
          credit_amount: number;
          difference: number;
          id: string;
          jasper_screenshot_path: string | null;
          notes: string | null;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          status: string;
          tenant_id: string;
          total_registered: number;
          total_system: number;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          accounting_screenshot_path?: string | null;
          card_amount?: number;
          cash_amount?: number;
          closed_by_document_number: string;
          closed_by_document_type: string;
          closed_by_name: string;
          closure_date: string;
          created_at?: string;
          credit_amount?: number;
          difference?: number;
          id?: string;
          jasper_screenshot_path?: string | null;
          notes?: string | null;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          status?: string;
          tenant_id: string;
          total_registered?: number;
          total_system?: number;
          updated_at?: string;
        };
        Update: {
          accounting_screenshot_path?: string | null;
          card_amount?: number;
          cash_amount?: number;
          closed_by_document_number?: string;
          closed_by_document_type?: string;
          closed_by_name?: string;
          closure_date?: string;
          created_at?: string;
          credit_amount?: number;
          difference?: number;
          id?: string;
          jasper_screenshot_path?: string | null;
          notes?: string | null;
          service_type?: Database["public"]["Enums"]["service_type_enum"];
          status?: string;
          tenant_id?: string;
          total_registered?: number;
          total_system?: number;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "cash_closures_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      entry_order_fee_snapshot: {
        Row: {
          created_at: string;
          entry_order_price_snapshot_id: string;
          fee_amount: number;
          fee_description: string | null;
          fee_name: string;
          fee_total: number;
          id: string;
          iva_amount: number;
          iva_percentage: number;
          tenant_id: string;
          vehicle_age_from: number | null;
          vehicle_age_to: number | null;
          vehicle_age_years: number | null;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          entry_order_price_snapshot_id: string;
          fee_amount: number;
          fee_description?: string | null;
          fee_name: string;
          fee_total: number;
          id?: string;
          iva_amount?: number;
          iva_percentage?: number;
          tenant_id: string;
          vehicle_age_from?: number | null;
          vehicle_age_to?: number | null;
          vehicle_age_years?: number | null;
        };
        Update: {
          created_at?: string;
          entry_order_price_snapshot_id?: string;
          fee_amount?: number;
          fee_description?: string | null;
          fee_name?: string;
          fee_total?: number;
          id?: string;
          iva_amount?: number;
          iva_percentage?: number;
          tenant_id?: string;
          vehicle_age_from?: number | null;
          vehicle_age_to?: number | null;
          vehicle_age_years?: number | null;
        };
        Relationships: [
          {
            foreignKeyName: "entry_order_fee_snapshot_price_fkey";
            columns: ["entry_order_price_snapshot_id"];
            isOneToOne: false;
            referencedRelation: "entry_order_price_snapshot";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_order_fee_snapshot_tenant_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      entry_order_payments: {
        Row: {
          created_at: string;
          entry_order_id: string;
          id: string;
          monto_bruto: number;
          num_comprobante: string | null;
          payment_method: Database["public"]["Enums"]["office_payment_type_enum"];
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          entry_order_id: string;
          id?: string;
          monto_bruto: number;
          num_comprobante?: string | null;
          payment_method: Database["public"]["Enums"]["office_payment_type_enum"];
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          entry_order_id?: string;
          id?: string;
          monto_bruto?: number;
          num_comprobante?: string | null;
          payment_method?: Database["public"]["Enums"]["office_payment_type_enum"];
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "entry_order_payments_entry_order_id_fkey";
            columns: ["entry_order_id"];
            isOneToOne: false;
            referencedRelation: "entry_orders";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_order_payments_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      entry_order_price_snapshot: {
        Row: {
          base_price: number;
          base_price_iva_amount: number;
          base_price_iva_percentage: number;
          created_at: string;
          entry_order_id: string;
          fees_iva_total: number;
          fees_subtotal: number;
          id: string;
          iva_total: number;
          subtotal: number;
          tenant_id: string;
          total: number;
          vehicle_service_rate_name: string;
        };
        ComputedFields: never;
        Insert: {
          base_price: number;
          base_price_iva_amount?: number;
          base_price_iva_percentage?: number;
          created_at?: string;
          entry_order_id: string;
          fees_iva_total?: number;
          fees_subtotal?: number;
          id?: string;
          iva_total?: number;
          subtotal?: number;
          tenant_id: string;
          total: number;
          vehicle_service_rate_name: string;
        };
        Update: {
          base_price?: number;
          base_price_iva_amount?: number;
          base_price_iva_percentage?: number;
          created_at?: string;
          entry_order_id?: string;
          fees_iva_total?: number;
          fees_subtotal?: number;
          id?: string;
          iva_total?: number;
          subtotal?: number;
          tenant_id?: string;
          total?: number;
          vehicle_service_rate_name?: string;
        };
        Relationships: [
          {
            foreignKeyName: "entry_order_price_snapshot_order_fkey";
            columns: ["entry_order_id"];
            isOneToOne: true;
            referencedRelation: "entry_orders";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_order_price_snapshot_tenant_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      entry_order_tire_pressures: {
        Row: {
          created_at: string;
          deleted_at: string | null;
          eje: number;
          entry_order_id: string;
          id: string;
          posicion: string;
          presion_ajustada: number | null;
          presion_encontrada: number | null;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          deleted_at?: string | null;
          eje: number;
          entry_order_id: string;
          id?: string;
          posicion: string;
          presion_ajustada?: number | null;
          presion_encontrada?: number | null;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          deleted_at?: string | null;
          eje?: number;
          entry_order_id?: string;
          id?: string;
          posicion?: string;
          presion_ajustada?: number | null;
          presion_encontrada?: number | null;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "tire_pressures_order_id_fkey";
            columns: ["entry_order_id"];
            isOneToOne: false;
            referencedRelation: "entry_orders";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "tire_pressures_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      entry_orders: {
        Row: {
          cliente_direccion_snapshot: string | null;
          cliente_email_snapshot: string | null;
          cliente_id: string | null;
          cliente_nombre_snapshot: string | null;
          cliente_numero_documento_snapshot: string | null;
          cliente_telefono_snapshot: string | null;
          cliente_tipo_documento_snapshot: string | null;
          company_id: string | null;
          company_name_snapshot: string | null;
          company_nit_snapshot: string | null;
          consecutivo: number | null;
          consecutivo_fur: string | null;
          consecutivo_rtm: string | null;
          created_at: string;
          deleted_at: string | null;
          director_tecnico_firma_path_snapshot: string | null;
          director_tecnico_nombre_snapshot: string | null;
          director_tecnico_numero_documento_snapshot: string | null;
          director_tecnico_tipo_documento_snapshot: string | null;
          es_reinspeccion: boolean | null;
          estado_orden: Database["public"]["Enums"]["order_status_enum"];
          fecha: string;
          fecha_limite_reinspeccion: string | null;
          funcionario_firma_path_snapshot: string | null;
          funcionario_id: string;
          funcionario_nombre_snapshot: string;
          funcionario_numero_documento_snapshot: string;
          funcionario_tipo_documento_snapshot: string;
          gas_numero_snapshot: string | null;
          gas_vencimiento_snapshot: string | null;
          id: string;
          id_orden_reinspeccion: string | null;
          id_reprobado: string | null;
          kilometraje: string | null;
          observaciones: string | null;
          oficina_comentario: string | null;
          oficina_consecutivo_factura: string | null;
          oficina_pin: string | null;
          plantilla_id: string | null;
          propietario_direccion_snapshot: string | null;
          propietario_email_snapshot: string | null;
          propietario_id: string | null;
          propietario_nombre_snapshot: string | null;
          propietario_numero_documento_snapshot: string | null;
          propietario_telefono_snapshot: string | null;
          propietario_tipo_documento_snapshot: string | null;
          rate_price_snapshot: number | null;
          resultado_revision: string | null;
          se_compro_soat: boolean;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          soat_vencimiento_snapshot: string | null;
          tenant_id: string;
          updated_at: string;
          vehicle_service_rate_id: string | null;
          vehiculo_blindaje_snapshot: boolean;
          vehiculo_capacidad_pasajeros_snapshot: number | null;
          vehiculo_cilindrada_snapshot: number | null;
          vehiculo_clase_snapshot: string | null;
          vehiculo_color_snapshot: string | null;
          vehiculo_combustible_snapshot: string | null;
          vehiculo_es_ensenanza_snapshot: boolean;
          vehiculo_es_extranjero_snapshot: boolean;
          vehiculo_id: string | null;
          vehiculo_linea_snapshot: string;
          vehiculo_marca_snapshot: string;
          vehiculo_modelo_snapshot: number;
          vehiculo_placa_snapshot: string;
          vehiculo_tipo_servicio_snapshot: Database["public"]["Enums"]["vehicle_service_type_enum"];
          vehiculo_tipo_snapshot: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        ComputedFields: never;
        Insert: {
          cliente_direccion_snapshot?: string | null;
          cliente_email_snapshot?: string | null;
          cliente_id?: string | null;
          cliente_nombre_snapshot?: string | null;
          cliente_numero_documento_snapshot?: string | null;
          cliente_telefono_snapshot?: string | null;
          cliente_tipo_documento_snapshot?: string | null;
          company_id?: string | null;
          company_name_snapshot?: string | null;
          company_nit_snapshot?: string | null;
          consecutivo?: number | null;
          consecutivo_fur?: string | null;
          consecutivo_rtm?: string | null;
          created_at?: string;
          deleted_at?: string | null;
          director_tecnico_firma_path_snapshot?: string | null;
          director_tecnico_nombre_snapshot?: string | null;
          director_tecnico_numero_documento_snapshot?: string | null;
          director_tecnico_tipo_documento_snapshot?: string | null;
          es_reinspeccion?: boolean | null;
          estado_orden?: Database["public"]["Enums"]["order_status_enum"];
          fecha?: string;
          fecha_limite_reinspeccion?: string | null;
          funcionario_firma_path_snapshot?: string | null;
          funcionario_id: string;
          funcionario_nombre_snapshot: string;
          funcionario_numero_documento_snapshot: string;
          funcionario_tipo_documento_snapshot: string;
          gas_numero_snapshot?: string | null;
          gas_vencimiento_snapshot?: string | null;
          id?: string;
          id_orden_reinspeccion?: string | null;
          id_reprobado?: string | null;
          kilometraje?: string | null;
          observaciones?: string | null;
          oficina_comentario?: string | null;
          oficina_consecutivo_factura?: string | null;
          oficina_pin?: string | null;
          plantilla_id?: string | null;
          propietario_direccion_snapshot?: string | null;
          propietario_email_snapshot?: string | null;
          propietario_id?: string | null;
          propietario_nombre_snapshot?: string | null;
          propietario_numero_documento_snapshot?: string | null;
          propietario_telefono_snapshot?: string | null;
          propietario_tipo_documento_snapshot?: string | null;
          rate_price_snapshot?: number | null;
          resultado_revision?: string | null;
          se_compro_soat?: boolean;
          service_type?: Database["public"]["Enums"]["service_type_enum"];
          soat_vencimiento_snapshot?: string | null;
          tenant_id: string;
          updated_at?: string;
          vehicle_service_rate_id?: string | null;
          vehiculo_blindaje_snapshot: boolean;
          vehiculo_capacidad_pasajeros_snapshot?: number | null;
          vehiculo_cilindrada_snapshot?: number | null;
          vehiculo_clase_snapshot?: string | null;
          vehiculo_color_snapshot?: string | null;
          vehiculo_combustible_snapshot?: string | null;
          vehiculo_es_ensenanza_snapshot: boolean;
          vehiculo_es_extranjero_snapshot: boolean;
          vehiculo_id?: string | null;
          vehiculo_linea_snapshot: string;
          vehiculo_marca_snapshot: string;
          vehiculo_modelo_snapshot?: number;
          vehiculo_placa_snapshot: string;
          vehiculo_tipo_servicio_snapshot: Database["public"]["Enums"]["vehicle_service_type_enum"];
          vehiculo_tipo_snapshot: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        Update: {
          cliente_direccion_snapshot?: string | null;
          cliente_email_snapshot?: string | null;
          cliente_id?: string | null;
          cliente_nombre_snapshot?: string | null;
          cliente_numero_documento_snapshot?: string | null;
          cliente_telefono_snapshot?: string | null;
          cliente_tipo_documento_snapshot?: string | null;
          company_id?: string | null;
          company_name_snapshot?: string | null;
          company_nit_snapshot?: string | null;
          consecutivo?: number | null;
          consecutivo_fur?: string | null;
          consecutivo_rtm?: string | null;
          created_at?: string;
          deleted_at?: string | null;
          director_tecnico_firma_path_snapshot?: string | null;
          director_tecnico_nombre_snapshot?: string | null;
          director_tecnico_numero_documento_snapshot?: string | null;
          director_tecnico_tipo_documento_snapshot?: string | null;
          es_reinspeccion?: boolean | null;
          estado_orden?: Database["public"]["Enums"]["order_status_enum"];
          fecha?: string;
          fecha_limite_reinspeccion?: string | null;
          funcionario_firma_path_snapshot?: string | null;
          funcionario_id?: string;
          funcionario_nombre_snapshot?: string;
          funcionario_numero_documento_snapshot?: string;
          funcionario_tipo_documento_snapshot?: string;
          gas_numero_snapshot?: string | null;
          gas_vencimiento_snapshot?: string | null;
          id?: string;
          id_orden_reinspeccion?: string | null;
          id_reprobado?: string | null;
          kilometraje?: string | null;
          observaciones?: string | null;
          oficina_comentario?: string | null;
          oficina_consecutivo_factura?: string | null;
          oficina_pin?: string | null;
          plantilla_id?: string | null;
          propietario_direccion_snapshot?: string | null;
          propietario_email_snapshot?: string | null;
          propietario_id?: string | null;
          propietario_nombre_snapshot?: string | null;
          propietario_numero_documento_snapshot?: string | null;
          propietario_telefono_snapshot?: string | null;
          propietario_tipo_documento_snapshot?: string | null;
          rate_price_snapshot?: number | null;
          resultado_revision?: string | null;
          se_compro_soat?: boolean;
          service_type?: Database["public"]["Enums"]["service_type_enum"];
          soat_vencimiento_snapshot?: string | null;
          tenant_id?: string;
          updated_at?: string;
          vehicle_service_rate_id?: string | null;
          vehiculo_blindaje_snapshot?: boolean;
          vehiculo_capacidad_pasajeros_snapshot?: number | null;
          vehiculo_cilindrada_snapshot?: number | null;
          vehiculo_clase_snapshot?: string | null;
          vehiculo_color_snapshot?: string | null;
          vehiculo_combustible_snapshot?: string | null;
          vehiculo_es_ensenanza_snapshot?: boolean;
          vehiculo_es_extranjero_snapshot?: boolean;
          vehiculo_id?: string | null;
          vehiculo_linea_snapshot?: string;
          vehiculo_marca_snapshot?: string;
          vehiculo_modelo_snapshot?: number;
          vehiculo_placa_snapshot?: string;
          vehiculo_tipo_servicio_snapshot?: Database["public"]["Enums"]["vehicle_service_type_enum"];
          vehiculo_tipo_snapshot?: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        Relationships: [
          {
            foreignKeyName: "entry_orders_cliente_id_fkey";
            columns: ["cliente_id"];
            isOneToOne: false;
            referencedRelation: "personas";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_orders_funcionario_id_fkey";
            columns: ["funcionario_id"];
            isOneToOne: false;
            referencedRelation: "service_users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_orders_id_reprobado_fkey";
            columns: ["id_reprobado"];
            isOneToOne: false;
            referencedRelation: "entry_orders";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_orders_plantilla_id_fkey";
            columns: ["plantilla_id"];
            isOneToOne: false;
            referencedRelation: "order_template";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_orders_propietario_id_fkey";
            columns: ["propietario_id"];
            isOneToOne: false;
            referencedRelation: "personas";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_orders_tenant_company_fkey";
            columns: ["tenant_id", "company_id"];
            isOneToOne: false;
            referencedRelation: "tenants_company";
            referencedColumns: ["tenant_id", "id"];
          },
          {
            foreignKeyName: "entry_orders_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_orders_vehicle_service_rate_id_fkey";
            columns: ["vehicle_service_rate_id"];
            isOneToOne: false;
            referencedRelation: "vehicle_service_rate";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "entry_orders_vehiculo_id_fkey";
            columns: ["vehiculo_id"];
            isOneToOne: false;
            referencedRelation: "vehicles";
            referencedColumns: ["id"];
          },
        ];
      };
      fee_types: {
        Row: {
          created_at: string;
          description: string | null;
          fee_amount: number;
          id: string;
          iva_percentage: number | null;
          name: string;
          tenant_id: string;
          updated_at: string;
          vehicle_age_from: number | null;
          vehicle_age_to: number | null;
          vehicle_service_rate_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          description?: string | null;
          fee_amount: number;
          id?: string;
          iva_percentage?: number | null;
          name: string;
          tenant_id: string;
          updated_at?: string;
          vehicle_age_from?: number | null;
          vehicle_age_to?: number | null;
          vehicle_service_rate_id: string;
        };
        Update: {
          created_at?: string;
          description?: string | null;
          fee_amount?: number;
          id?: string;
          iva_percentage?: number | null;
          name?: string;
          tenant_id?: string;
          updated_at?: string;
          vehicle_age_from?: number | null;
          vehicle_age_to?: number | null;
          vehicle_service_rate_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "fee_types_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "fee_types_vehicle_service_rate_id_fkey";
            columns: ["vehicle_service_rate_id"];
            isOneToOne: false;
            referencedRelation: "vehicle_service_rate";
            referencedColumns: ["id"];
          },
        ];
      };
      modules: {
        Row: {
          code: string;
          created_at: string;
          description: string | null;
          id: string;
          is_active: boolean;
          name: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          code: string;
          created_at?: string;
          description?: string | null;
          id?: string;
          is_active?: boolean;
          name: string;
          updated_at?: string;
        };
        Update: {
          code?: string;
          created_at?: string;
          description?: string | null;
          id?: string;
          is_active?: boolean;
          name?: string;
          updated_at?: string;
        };
        Relationships: [];
      };
      order_condition_results: {
        Row: {
          created_at: string;
          entry_order_id: string;
          id: string;
          template_condition_id: string;
          tenant_id: string;
          updated_at: string;
          value: Database["public"]["Enums"]["condition_response_enum"];
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          entry_order_id: string;
          id?: string;
          template_condition_id: string;
          tenant_id: string;
          updated_at?: string;
          value: Database["public"]["Enums"]["condition_response_enum"];
        };
        Update: {
          created_at?: string;
          entry_order_id?: string;
          id?: string;
          template_condition_id?: string;
          tenant_id?: string;
          updated_at?: string;
          value?: Database["public"]["Enums"]["condition_response_enum"];
        };
        Relationships: [
          {
            foreignKeyName: "ocr_order_fkey";
            columns: ["entry_order_id"];
            isOneToOne: false;
            referencedRelation: "entry_orders";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "ocr_tenant_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      order_signatures: {
        Row: {
          created_at: string;
          entry_order_id: string;
          id: string;
          signature_path: string | null;
          template_signature_id: string;
          tenant_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          entry_order_id: string;
          id?: string;
          signature_path?: string | null;
          template_signature_id: string;
          tenant_id: string;
        };
        Update: {
          created_at?: string;
          entry_order_id?: string;
          id?: string;
          signature_path?: string | null;
          template_signature_id?: string;
          tenant_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "os_order_fkey";
            columns: ["entry_order_id"];
            isOneToOne: false;
            referencedRelation: "entry_orders";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "os_template_sig_fkey";
            columns: ["template_signature_id"];
            isOneToOne: false;
            referencedRelation: "order_template_signatures";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "os_tenant_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      order_template: {
        Row: {
          base_contract_text: string | null;
          created_at: string;
          created_by: string | null;
          deleted_at: string | null;
          document_code: string;
          document_date: string;
          id: string;
          is_active: boolean;
          logo_url: string | null;
          template_name: string;
          tenant_id: string;
          updated_at: string;
          version: number;
        };
        ComputedFields: never;
        Insert: {
          base_contract_text?: string | null;
          created_at?: string;
          created_by?: string | null;
          deleted_at?: string | null;
          document_code: string;
          document_date?: string;
          id?: string;
          is_active?: boolean;
          logo_url?: string | null;
          template_name: string;
          tenant_id: string;
          updated_at?: string;
          version?: number;
        };
        Update: {
          base_contract_text?: string | null;
          created_at?: string;
          created_by?: string | null;
          deleted_at?: string | null;
          document_code?: string;
          document_date?: string;
          id?: string;
          is_active?: boolean;
          logo_url?: string | null;
          template_name?: string;
          tenant_id?: string;
          updated_at?: string;
          version?: number;
        };
        Relationships: [
          {
            foreignKeyName: "order_template_created_by_fkey";
            columns: ["created_by"];
            isOneToOne: false;
            referencedRelation: "service_users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "order_template_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      order_template_conditions: {
        Row: {
          created_at: string;
          default_value: Database["public"]["Enums"]["condition_response_enum"];
          deleted_at: string | null;
          id: string;
          is_special: boolean;
          label: string;
          order_template_id: string;
          special_condition_label: string | null;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          default_value?: Database["public"]["Enums"]["condition_response_enum"];
          deleted_at?: string | null;
          id?: string;
          is_special?: boolean;
          label: string;
          order_template_id: string;
          special_condition_label?: string | null;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          default_value?: Database["public"]["Enums"]["condition_response_enum"];
          deleted_at?: string | null;
          id?: string;
          is_special?: boolean;
          label?: string;
          order_template_id?: string;
          special_condition_label?: string | null;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "order_template_conditions_template_id_fkey";
            columns: ["order_template_id"];
            isOneToOne: false;
            referencedRelation: "order_template";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "order_template_conditions_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      order_template_signature_conditions: {
        Row: {
          created_at: string;
          declaration_text: string;
          deleted_at: string | null;
          id: string;
          order_template_signature_id: string;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          declaration_text: string;
          deleted_at?: string | null;
          id?: string;
          order_template_signature_id: string;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          declaration_text?: string;
          deleted_at?: string | null;
          id?: string;
          order_template_signature_id?: string;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "signature_conditions_signature_id_fkey";
            columns: ["order_template_signature_id"];
            isOneToOne: false;
            referencedRelation: "order_template_signatures";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "signature_conditions_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      order_template_signatures: {
        Row: {
          created_at: string;
          deleted_at: string | null;
          id: string;
          order_template_id: string;
          representative_type: string;
          signature_label: string;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          deleted_at?: string | null;
          id?: string;
          order_template_id: string;
          representative_type: string;
          signature_label: string;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          deleted_at?: string | null;
          id?: string;
          order_template_id?: string;
          representative_type?: string;
          signature_label?: string;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "order_template_signatures_template_id_fkey";
            columns: ["order_template_id"];
            isOneToOne: false;
            referencedRelation: "order_template";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "order_template_signatures_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      personas: {
        Row: {
          actividad_economica: string | null;
          correo: string | null;
          created_at: string;
          deleted_at: string | null;
          direccion: string | null;
          es_persona_publicamente_expuesta: boolean | null;
          id: string;
          nombre_completo: string;
          numero_documento: string;
          origen_fondos: string | null;
          telefono: string | null;
          tenant_id: string;
          tipo_documento: Database["public"]["Enums"]["document_type_enum"];
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          actividad_economica?: string | null;
          correo?: string | null;
          created_at?: string;
          deleted_at?: string | null;
          direccion?: string | null;
          es_persona_publicamente_expuesta?: boolean | null;
          id?: string;
          nombre_completo: string;
          numero_documento: string;
          origen_fondos?: string | null;
          telefono?: string | null;
          tenant_id: string;
          tipo_documento: Database["public"]["Enums"]["document_type_enum"];
          updated_at?: string;
        };
        Update: {
          actividad_economica?: string | null;
          correo?: string | null;
          created_at?: string;
          deleted_at?: string | null;
          direccion?: string | null;
          es_persona_publicamente_expuesta?: boolean | null;
          id?: string;
          nombre_completo?: string;
          numero_documento?: string;
          origen_fondos?: string | null;
          telefono?: string | null;
          tenant_id?: string;
          tipo_documento?: Database["public"]["Enums"]["document_type_enum"];
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "personas_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      sarlaft_module: {
        Row: {
          actividad_economica_snapshot: string;
          created_at: string;
          deleted_at: string | null;
          entry_order_id: string;
          es_persona_publicamente_expuesta_snapshot: boolean;
          id: string;
          nombre_completo_snapshot: string;
          numero_documento_snapshot: string;
          origen_fondos_snapshot: string;
          person_type: string;
          placa_snapshot: string;
          tenant_id: string;
          tipo_documento_snapshot: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          actividad_economica_snapshot: string;
          created_at?: string;
          deleted_at?: string | null;
          entry_order_id: string;
          es_persona_publicamente_expuesta_snapshot: boolean;
          id?: string;
          nombre_completo_snapshot: string;
          numero_documento_snapshot: string;
          origen_fondos_snapshot: string;
          person_type: string;
          placa_snapshot: string;
          tenant_id: string;
          tipo_documento_snapshot: string;
          updated_at?: string;
        };
        Update: {
          actividad_economica_snapshot?: string;
          created_at?: string;
          deleted_at?: string | null;
          entry_order_id?: string;
          es_persona_publicamente_expuesta_snapshot?: boolean;
          id?: string;
          nombre_completo_snapshot?: string;
          numero_documento_snapshot?: string;
          origen_fondos_snapshot?: string;
          person_type?: string;
          placa_snapshot?: string;
          tenant_id?: string;
          tipo_documento_snapshot?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "sarlaft_entry_order_id_fkey";
            columns: ["entry_order_id"];
            isOneToOne: false;
            referencedRelation: "entry_orders";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "sarlaft_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      service_requirements: {
        Row: {
          created_at: string;
          description: string;
          id: string;
          placa: string | null;
          requirement_type: string;
          sender_email: string;
          sender_name: string;
          sender_phone: string | null;
          status: string;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          description: string;
          id?: string;
          placa?: string | null;
          requirement_type?: string;
          sender_email: string;
          sender_name: string;
          sender_phone?: string | null;
          status?: string;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          description?: string;
          id?: string;
          placa?: string | null;
          requirement_type?: string;
          sender_email?: string;
          sender_name?: string;
          sender_phone?: string | null;
          status?: string;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "service_requirements_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      service_users: {
        Row: {
          auth_user_id: string;
          created_at: string;
          document_number: string;
          document_type: string;
          full_name: string | null;
          id: string;
          is_active: boolean;
          signature_path: string | null;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          auth_user_id: string;
          created_at?: string;
          document_number: string;
          document_type?: string;
          full_name?: string | null;
          id?: string;
          is_active?: boolean;
          signature_path?: string | null;
          updated_at?: string;
        };
        Update: {
          auth_user_id?: string;
          created_at?: string;
          document_number?: string;
          document_type?: string;
          full_name?: string | null;
          id?: string;
          is_active?: boolean;
          signature_path?: string | null;
          updated_at?: string;
        };
        Relationships: [];
      };
      tenant_credits: {
        Row: {
          created_at: string;
          cupo_certificados: number;
          cupo_fupas: number;
          id: string;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          cupo_certificados?: number;
          cupo_fupas?: number;
          id?: string;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          cupo_certificados?: number;
          cupo_fupas?: number;
          id?: string;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "tenant_credits_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: true;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      tenant_modules: {
        Row: {
          created_at: string;
          id: string;
          is_enabled: boolean;
          module_id: string;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          id?: string;
          is_enabled?: boolean;
          module_id: string;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          id?: string;
          is_enabled?: boolean;
          module_id?: string;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "tenant_modules_module_id_fkey";
            columns: ["module_id"];
            isOneToOne: false;
            referencedRelation: "modules";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "tenant_modules_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      tenant_permissions: {
        Row: {
          created_at: string;
          id: string;
          role: Database["public"]["Enums"]["user_role_enum"];
          service_user_id: string;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          id?: string;
          role?: Database["public"]["Enums"]["user_role_enum"];
          service_user_id: string;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          id?: string;
          role?: Database["public"]["Enums"]["user_role_enum"];
          service_user_id?: string;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "tenant_permissions_service_user_id_fkey";
            columns: ["service_user_id"];
            isOneToOne: false;
            referencedRelation: "service_users";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "tenant_permissions_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      tenants: {
        Row: {
          created_at: string;
          domain: string;
          id: string;
          logo_url: string | null;
          name: string;
          slug: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          domain: string;
          id?: string;
          logo_url?: string | null;
          name: string;
          slug: string;
          updated_at?: string;
        };
        Update: {
          created_at?: string;
          domain?: string;
          id?: string;
          logo_url?: string | null;
          name?: string;
          slug?: string;
          updated_at?: string;
        };
        Relationships: [];
      };
      tenants_company: {
        Row: {
          address: string | null;
          created_at: string;
          deleted_at: string | null;
          email: string | null;
          id: string;
          name: string;
          nit: string;
          phone: string | null;
          tenant_id: string;
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          address?: string | null;
          created_at?: string;
          deleted_at?: string | null;
          email?: string | null;
          id?: string;
          name: string;
          nit: string;
          phone?: string | null;
          tenant_id: string;
          updated_at?: string;
        };
        Update: {
          address?: string | null;
          created_at?: string;
          deleted_at?: string | null;
          email?: string | null;
          id?: string;
          name?: string;
          nit?: string;
          phone?: string | null;
          tenant_id?: string;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "tenants_company_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      vehicle_service_rate: {
        Row: {
          base_price: number;
          created_at: string;
          id: string;
          is_active: boolean;
          iva_percentage: number | null;
          name: string;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          tenant_id: string;
          updated_at: string;
          vehicle_type: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        ComputedFields: never;
        Insert: {
          base_price: number;
          created_at?: string;
          id?: string;
          is_active?: boolean;
          iva_percentage?: number | null;
          name: string;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          tenant_id: string;
          updated_at?: string;
          vehicle_type: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        Update: {
          base_price?: number;
          created_at?: string;
          id?: string;
          is_active?: boolean;
          iva_percentage?: number | null;
          name?: string;
          service_type?: Database["public"]["Enums"]["service_type_enum"];
          tenant_id?: string;
          updated_at?: string;
          vehicle_type?: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        Relationships: [
          {
            foreignKeyName: "vehicle_service_rate_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      vehicle_service_rate_classes: {
        Row: {
          created_at: string;
          id: string;
          tenant_id: string;
          updated_at: string;
          vehicle_class: Database["public"]["Enums"]["vehicle_class_enum"];
          vehicle_service_rate_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          id?: string;
          tenant_id: string;
          updated_at?: string;
          vehicle_class: Database["public"]["Enums"]["vehicle_class_enum"];
          vehicle_service_rate_id: string;
        };
        Update: {
          created_at?: string;
          id?: string;
          tenant_id?: string;
          updated_at?: string;
          vehicle_class?: Database["public"]["Enums"]["vehicle_class_enum"];
          vehicle_service_rate_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "vehicle_service_rate_classes_rate_id_fkey";
            columns: ["vehicle_service_rate_id"];
            isOneToOne: false;
            referencedRelation: "vehicle_service_rate";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "vehicle_service_rate_classes_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      vehicle_service_rate_companies: {
        Row: {
          company_id: string;
          created_at: string;
          id: string;
          tenant_id: string;
          updated_at: string;
          vehicle_service_rate_id: string;
        };
        ComputedFields: never;
        Insert: {
          company_id: string;
          created_at?: string;
          id?: string;
          tenant_id: string;
          updated_at?: string;
          vehicle_service_rate_id: string;
        };
        Update: {
          company_id?: string;
          created_at?: string;
          id?: string;
          tenant_id?: string;
          updated_at?: string;
          vehicle_service_rate_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "vehicle_service_rate_companies_company_id_fkey";
            columns: ["company_id"];
            isOneToOne: false;
            referencedRelation: "tenants_company";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "vehicle_service_rate_companies_rate_id_fkey";
            columns: ["vehicle_service_rate_id"];
            isOneToOne: false;
            referencedRelation: "vehicle_service_rate";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "vehicle_service_rate_companies_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      vehicle_service_rate_fuels: {
        Row: {
          created_at: string;
          fuel_type: Database["public"]["Enums"]["fuel_type_enum"];
          id: string;
          tenant_id: string;
          updated_at: string;
          vehicle_service_rate_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          fuel_type: Database["public"]["Enums"]["fuel_type_enum"];
          id?: string;
          tenant_id: string;
          updated_at?: string;
          vehicle_service_rate_id: string;
        };
        Update: {
          created_at?: string;
          fuel_type?: Database["public"]["Enums"]["fuel_type_enum"];
          id?: string;
          tenant_id?: string;
          updated_at?: string;
          vehicle_service_rate_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "vehicle_service_rate_fuels_rate_id_fkey";
            columns: ["vehicle_service_rate_id"];
            isOneToOne: false;
            referencedRelation: "vehicle_service_rate";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "vehicle_service_rate_fuels_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      vehicle_service_rate_service_types: {
        Row: {
          created_at: string;
          id: string;
          service_type: Database["public"]["Enums"]["vehicle_service_type_enum"];
          tenant_id: string;
          updated_at: string;
          vehicle_service_rate_id: string;
        };
        ComputedFields: never;
        Insert: {
          created_at?: string;
          id?: string;
          service_type: Database["public"]["Enums"]["vehicle_service_type_enum"];
          tenant_id: string;
          updated_at?: string;
          vehicle_service_rate_id: string;
        };
        Update: {
          created_at?: string;
          id?: string;
          service_type?: Database["public"]["Enums"]["vehicle_service_type_enum"];
          tenant_id?: string;
          updated_at?: string;
          vehicle_service_rate_id?: string;
        };
        Relationships: [
          {
            foreignKeyName: "vehicle_service_rate_service_types_rate_id_fkey";
            columns: ["vehicle_service_rate_id"];
            isOneToOne: false;
            referencedRelation: "vehicle_service_rate";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "vehicle_service_rate_service_types_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      vehicles: {
        Row: {
          blindaje: boolean;
          capacidad_pasajeros: number;
          cilindrada: number;
          clase: string;
          color: string;
          combustible: string;
          created_at: string;
          deleted_at: string | null;
          es_ensenanza: boolean;
          es_extranjero: boolean;
          id: string;
          linea: string;
          marca: string;
          modelo: number;
          placa: string;
          propietario_actual_id: string | null;
          tenant_id: string;
          tipo_servicio_vehiculo: Database["public"]["Enums"]["vehicle_service_type_enum"];
          tipo_vehiculo: Database["public"]["Enums"]["vehicle_type_enum"];
          updated_at: string;
        };
        ComputedFields: never;
        Insert: {
          blindaje?: boolean;
          capacidad_pasajeros: number;
          cilindrada: number;
          clase: string;
          color: string;
          combustible: string;
          created_at?: string;
          deleted_at?: string | null;
          es_ensenanza?: boolean;
          es_extranjero?: boolean;
          id?: string;
          linea: string;
          marca: string;
          modelo: number;
          placa: string;
          propietario_actual_id?: string | null;
          tenant_id: string;
          tipo_servicio_vehiculo?: Database["public"]["Enums"]["vehicle_service_type_enum"];
          tipo_vehiculo: Database["public"]["Enums"]["vehicle_type_enum"];
          updated_at?: string;
        };
        Update: {
          blindaje?: boolean;
          capacidad_pasajeros?: number;
          cilindrada?: number;
          clase?: string;
          color?: string;
          combustible?: string;
          created_at?: string;
          deleted_at?: string | null;
          es_ensenanza?: boolean;
          es_extranjero?: boolean;
          id?: string;
          linea?: string;
          marca?: string;
          modelo?: number;
          placa?: string;
          propietario_actual_id?: string | null;
          tenant_id?: string;
          tipo_servicio_vehiculo?: Database["public"]["Enums"]["vehicle_service_type_enum"];
          tipo_vehiculo?: Database["public"]["Enums"]["vehicle_type_enum"];
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: "vehicles_propietario_fkey";
            columns: ["propietario_actual_id"];
            isOneToOne: false;
            referencedRelation: "personas";
            referencedColumns: ["id"];
          },
          {
            foreignKeyName: "vehicles_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
    };
    Views: {
      mv_reportes_contables: {
        Row: {
          cantidad_ordenes: number | null;
          fecha: string | null;
          payment_method: Database["public"]["Enums"]["office_payment_type_enum"];
          service_type: Database["public"]["Enums"]["service_type_enum"];
          tenant_id: string;
          total_recaudado: number | null;
          vehiculo_tipo_snapshot: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        ComputedFields: never;
        Relationships: [
          {
            foreignKeyName: "entry_orders_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      mv_reportes_desglose_precio: {
        Row: {
          base_iva_amount: number | null;
          base_iva_percentage: number | null;
          base_price: number | null;
          fecha: string | null;
          fee_ansv_amount: number | null;
          fee_ansv_iva: number | null;
          fee_ansv_iva_percentage: number | null;
          fee_entidad_amount: number | null;
          fee_entidad_iva: number | null;
          fee_entidad_iva_percentage: number | null;
          fee_runt_amount: number | null;
          fee_runt_iva: number | null;
          fee_runt_iva_percentage: number | null;
          fee_sicov_amount: number | null;
          fee_sicov_iva: number | null;
          fee_sicov_iva_percentage: number | null;
          fees_iva_total: number | null;
          fees_subtotal: number | null;
          iva_total: number | null;
          num_ordenes: number | null;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          subtotal: number | null;
          tenant_id: string;
          total: number | null;
          vehiculo_tipo_servicio_snapshot: Database["public"]["Enums"]["vehicle_service_type_enum"];
          vehiculo_tipo_snapshot: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        ComputedFields: never;
        Relationships: [
          {
            foreignKeyName: "entry_orders_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      mv_reportes_diarios: {
        Row: {
          cantidad: number | null;
          fecha: string | null;
          resultado_revision: string | null;
          se_compro_soat: boolean;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          tenant_id: string;
          vehiculo_tipo_snapshot: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        ComputedFields: never;
        Relationships: [
          {
            foreignKeyName: "entry_orders_tenant_id_fkey";
            columns: ["tenant_id"];
            isOneToOne: false;
            referencedRelation: "tenants";
            referencedColumns: ["id"];
          },
        ];
      };
      v_reportes_desglose_precio: {
        Row: {
          base_iva_amount: number | null;
          base_iva_percentage: number | null;
          base_price: number | null;
          fecha: string | null;
          fee_ansv_amount: number | null;
          fee_ansv_iva: number | null;
          fee_ansv_iva_percentage: number | null;
          fee_entidad_amount: number | null;
          fee_entidad_iva: number | null;
          fee_entidad_iva_percentage: number | null;
          fee_runt_amount: number | null;
          fee_runt_iva: number | null;
          fee_runt_iva_percentage: number | null;
          fee_sicov_amount: number | null;
          fee_sicov_iva: number | null;
          fee_sicov_iva_percentage: number | null;
          fees_iva_total: number | null;
          fees_subtotal: number | null;
          iva_total: number | null;
          num_ordenes: number | null;
          service_type: Database["public"]["Enums"]["service_type_enum"] | null;
          subtotal: number | null;
          tenant_id: string | null;
          total: number | null;
          vehiculo_tipo_servicio_snapshot:
            | Database["public"]["Enums"]["vehicle_service_type_enum"]
            | null;
          vehiculo_tipo_snapshot: Database["public"]["Enums"]["vehicle_type_enum"] | null;
        };
        ComputedFields: never;
        Relationships: [];
      };
    };
    Functions: {
      check_preventiva_reinspection_eligibility: {
        Args: { p_placa: string; p_tenant_id: string };
        Returns: {
          id_reprobado: string;
          merece_reinspeccion: boolean;
          motivo: string;
        }[];
      };
      check_rtm_primera_vez_eligibility: {
        Args: { p_placa: string; p_tenant_id: string };
        Returns: {
          motivo: string;
          puede_primera_vez: boolean;
        }[];
      };
      check_rtm_reinspection_eligibility: {
        Args: { p_placa: string; p_tenant_id: string };
        Returns: {
          id_reprobado: string;
          merece_reinspeccion: boolean;
          motivo: string;
        }[];
      };
      create_full_order: { Args: { p_data: Json }; Returns: string };
      create_full_order_template: { Args: { p_data: Json }; Returns: string };
      create_sarlaft_evidence: {
        Args: {
          p_customer_actividad_economica: string;
          p_customer_es_persona_publicamente_expuesta: boolean;
          p_customer_origen_fondos: string;
          p_entry_order_id: string;
          p_owner_actividad_economica: string;
          p_owner_es_persona_publicamente_expuesta: boolean;
          p_owner_origen_fondos: string;
        };
        Returns: Json;
      };
      create_simple_order: { Args: { p_order_data: Json }; Returns: Json };
      create_tenant_company: {
        Args: {
          p_address?: string;
          p_email?: string;
          p_name: string;
          p_nit: string;
          p_phone?: string;
          p_tenant_id: string;
        };
        Returns: {
          address: string | null;
          created_at: string;
          deleted_at: string | null;
          email: string | null;
          id: string;
          name: string;
          nit: string;
          phone: string | null;
          tenant_id: string;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "tenants_company";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
      create_vehicle_service_rate: {
        Args: {
          p_base_price_rtm: number;
          p_classes?: Json;
          p_company_ids?: Json;
          p_fees?: Json;
          p_fuels?: Json;
          p_iva_percentage: number;
          p_name: string;
          p_service_type: Database["public"]["Enums"]["service_type_enum"];
          p_service_types?: Json;
          p_tenant_id: string;
          p_vehicle_type: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        Returns: string;
      };
      fetch_admin_analitics: {
        Args: {
          p_ano_solicitado: number;
          p_mes_solicitado: number;
          p_servicio_tipo?: Database["public"]["Enums"]["service_type_enum"];
          p_tenant_id: string;
        };
        Returns: {
          chart_anio: Json;
          chart_mes: Json;
          chart_rechazado_anio: Json;
          chart_rechazado_mes: Json;
          total_rechazado_anio: number;
          total_rechazado_ayer: number;
          total_rechazado_mes: number;
          total_servicio_anio: number;
          total_servicio_ayer: number;
          total_servicio_mes: number;
        }[];
      };
      fetch_admin_analitics_diary: {
        Args: {
          p_servicio_tipo?: Database["public"]["Enums"]["service_type_enum"];
          p_tenant_id: string;
        };
        Returns: {
          total_rechazado_hoy: number;
          total_servicio_hoy: number;
        }[];
      };
      fetch_admin_contabilidad_analitics: {
        Args: {
          p_ano_solicitado: number;
          p_mes_solicitado: number;
          p_servicio_tipo?: Database["public"]["Enums"]["service_type_enum"];
          p_tenant_id: string;
        };
        Returns: {
          chart_anio: Json;
          chart_mes: Json;
          chart_semana: Json;
          total_recaudado_anio: number;
          total_recaudado_ayer: number;
          total_recaudado_mes: number;
          total_recaudado_semana: number;
        }[];
      };
      fetch_admin_contabilidad_diary: {
        Args: {
          p_servicio_tipo?: Database["public"]["Enums"]["service_type_enum"];
          p_tenant_id: string;
        };
        Returns: {
          total_recaudado_hoy: number;
        }[];
      };
      fetch_admin_payments_by_method: {
        Args: { p_fecha_desde?: string; p_fecha_hasta?: string; p_tenant_id: string };
        Returns: Json;
      };
      fetch_admin_payments_by_method_diary: { Args: { p_tenant_id: string }; Returns: Json };
      fetch_admin_vehicles_by_type: {
        Args: { p_fecha_desde?: string; p_fecha_hasta?: string; p_tenant_id: string };
        Returns: Json;
      };
      fetch_admin_vehicles_by_type_diary: { Args: { p_tenant_id: string }; Returns: Json };
      fetch_data_with_placa: { Args: { p_placa: string; p_tenant_id: string }; Returns: Json };
      fetch_entry_order_by_id: {
        Args: { p_order_id: string; p_tenant_id?: string };
        Returns: {
          cliente_direccion: string;
          cliente_documento: string;
          cliente_email: string;
          cliente_id: string;
          cliente_nombre: string;
          cliente_telefono: string;
          cliente_tipo_documento: string;
          condiciones_plantilla: Json;
          consecutivo: number;
          created_at: string;
          director_tecnico_documento: string;
          director_tecnico_firma: string;
          director_tecnico_nombre: string;
          director_tecnico_tipo_documento: string;
          es_reinspeccion: boolean;
          estado_orden: Database["public"]["Enums"]["order_status_enum"];
          fecha: string;
          firmas_orden: Json;
          funcionario_documento: string;
          funcionario_firma: string;
          funcionario_id: string;
          funcionario_nombre: string;
          gas_numero_snapshot: string;
          gas_vencimiento_snapshot: string;
          id: string;
          kilometraje: string;
          observaciones: string;
          plantilla_codigo_documento: string;
          plantilla_fecha_documento: string;
          plantilla_id: string;
          plantilla_logo_url: string;
          plantilla_nombre: string;
          plantilla_texto_contractual: string;
          plantilla_version: number;
          presiones_llantas: Json;
          propietario_direccion: string;
          propietario_documento: string;
          propietario_email: string;
          propietario_id: string;
          propietario_nombre: string;
          propietario_telefono: string;
          propietario_tipo_documento: string;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          soat_vencimiento_snapshot: string;
          tenant_id: string;
          updated_at: string;
          vehiculo_blindaje: boolean;
          vehiculo_capacidad_pasajeros: number;
          vehiculo_cilindrada: number;
          vehiculo_clase: string;
          vehiculo_color: string;
          vehiculo_combustible: string;
          vehiculo_es_ensenanza: boolean;
          vehiculo_es_extranjero: boolean;
          vehiculo_id: string;
          vehiculo_linea: string;
          vehiculo_marca: string;
          vehiculo_modelo: number;
          vehiculo_placa: string;
          vehiculo_tipo_servicio_vehiculo: Database["public"]["Enums"]["vehicle_service_type_enum"];
          vehiculo_tipo_vehiculo: Database["public"]["Enums"]["vehicle_type_enum"];
        }[];
      };
      fetch_entry_orders_list: {
        Args: {
          p_cliente_documento?: string;
          p_estado?: Database["public"]["Enums"]["order_status_enum"];
          p_fecha_desde?: string;
          p_fecha_hasta?: string;
          p_limit?: number;
          p_offset?: number;
          p_order_by_column?: string;
          p_order_by_direction?: string;
          p_placa?: string;
          p_propietario_documento?: string;
          p_search_column?: string;
          p_search_term?: string;
          p_show_deleted?: boolean;
          p_tenant_id: string;
        };
        Returns: {
          cliente_direccion: string;
          cliente_documento: string;
          cliente_email: string;
          cliente_nombre: string;
          cliente_telefono: string;
          cliente_tipo_documento: string;
          company_nit_snapshot: string;
          consecutivo_fur: string;
          consecutivo_rtm: string;
          es_reinspeccion: boolean;
          estado_orden: Database["public"]["Enums"]["order_status_enum"];
          fecha: string;
          funcionario_nombre_snapshot: string;
          id: string;
          kilometraje: string;
          linea: string;
          marca: string;
          modelo: number;
          oficina_comentario: string;
          oficina_consecutivo_factura: string;
          oficina_pin: string;
          payments: Json;
          placa: string;
          presiones_llantas: Json;
          propietario_direccion: string;
          propietario_documento: string;
          propietario_email: string;
          propietario_nombre: string;
          propietario_telefono: string;
          propietario_tipo_documento: string;
          rate_price_snapshot: number;
          resultado_revision: string;
          se_compro_soat: boolean;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          soat_vencimiento_snapshot: string;
          total_count: number;
          vehicle_service_rate_id: string;
          vehiculo_blindaje_snapshot: boolean;
          vehiculo_combustible_snapshot: string;
          vehiculo_es_ensenanza_snapshot: boolean;
          vehiculo_es_extranjero_snapshot: boolean;
          vehiculo_tipo_servicio_snapshot: Database["public"]["Enums"]["vehicle_service_type_enum"];
          vehiculo_tipo_snapshot: Database["public"]["Enums"]["vehicle_type_enum"];
        }[];
      };
      fetch_order_rate: {
        Args: { p_company_id?: string; p_order_id: string };
        Returns: {
          base_price: number;
          fees: Json;
          iva_percentage: number;
          name: string;
          rate_id: string;
          vehicle_age_years: number;
        }[];
      };
      fetch_orders_templates: {
        Args: { p_tenant_id: string };
        Returns: {
          base_contract_text: string;
          conditions: Json;
          created_at: string;
          created_by: string;
          document_code: string;
          document_date: string;
          id: string;
          is_active: boolean;
          logo_url: string;
          signatures: Json;
          template_name: string;
          tenant_id: string;
          updated_at: string;
          version: number;
        }[];
      };
      fetch_pqrsf_notification_data: {
        Args: { p_requirement_id: string };
        Returns: {
          cda_domain: string;
          cda_name: string;
          created_at: string;
          description: string;
          placa: string;
          recipient_email: string;
          recipient_name: string;
          requirement_type: string;
          sender_email: string;
          sender_name: string;
          sender_phone: string;
        }[];
      };
      fetch_reportes_desglose_precio: {
        Args: {
          p_ano: number;
          p_mes: number;
          p_service_type?: Database["public"]["Enums"]["service_type_enum"];
          p_tenant_id: string;
        };
        Returns: {
          chart_anio: Json;
          chart_mes: Json;
        }[];
      };
      fetch_sarlaft_evidence_by_entry_order_id: {
        Args: { p_entry_order_id: string };
        Returns: {
          actividad_economica_snapshot: string;
          cliente_firma_path: string;
          created_at: string;
          entry_order_id: string;
          es_persona_publicamente_expuesta_snapshot: boolean;
          funcionario_firma_path: string;
          id: string;
          nombre_completo_snapshot: string;
          numero_documento_snapshot: string;
          origen_fondos_snapshot: string;
          person_type: string;
          placa_snapshot: string;
          tenant_id: string;
          tipo_documento_snapshot: string;
        }[];
      };
      fetch_service_requirements_list: {
        Args: {
          p_fecha_desde?: string;
          p_fecha_hasta?: string;
          p_limit?: number;
          p_offset?: number;
          p_order_by_column?: string;
          p_order_by_direction?: string;
          p_search_column?: string;
          p_search_term?: string;
          p_tenant_id: string;
        };
        Returns: {
          created_at: string;
          description: string;
          id: string;
          placa: string;
          requirement_type: string;
          sender_email: string;
          sender_name: string;
          sender_phone: string;
          status: string;
          tenant_id: string;
          total_count: number;
          updated_at: string;
        }[];
      };
      fetch_vehicle_service_rates: {
        Args: { p_tenant_id: string };
        Returns: {
          base_price: number;
          classes: Json;
          companies: Json;
          created_at: string;
          fees: Json;
          fuels: Json;
          id: string;
          is_active: boolean;
          iva_percentage: number;
          name: string;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          service_types: Json;
          tenant_id: string;
          vehicle_type: Database["public"]["Enums"]["vehicle_type_enum"];
        }[];
      };
      get_analitica_personalizada: {
        Args: {
          p_fecha_fin?: string;
          p_fecha_inicio?: string;
          p_result?: string;
          p_service_type?: Database["public"]["Enums"]["service_type_enum"];
          p_soat_purchased?: string;
          p_tenant_id: string;
          p_vehicle_type?: Database["public"]["Enums"]["vehicle_type_enum"];
        };
        Returns: number;
      };
      get_autobig_entry_orders_for_export: {
        Args: { p_end_date: string; p_start_date: string; p_tenant_id: string };
        Returns: {
          certificado_runt: string;
          consecutivo_fur: string;
          empresa: string;
          es_reinspeccion: boolean;
          fecha: string;
          metodos_pago: string[];
          pin: string;
          placa: string;
          resultado_inspeccion: string;
          servicio: Database["public"]["Enums"]["vehicle_service_type_enum"];
          tipo_inspeccion: Database["public"]["Enums"]["service_type_enum"];
          valor_recaudado: number;
          vehiculo_tipo: Database["public"]["Enums"]["vehicle_type_enum"];
        }[];
      };
      get_entry_orders_for_export: {
        Args: { p_end_date: string; p_start_date: string; p_tenant_id: string };
        Returns: {
          cilindraje: number;
          cliente_direccion: string;
          cliente_documento: string;
          cliente_email: string;
          cliente_nombre: string;
          cliente_telefono: string;
          cliente_tipo_documento: string;
          consecutivo: number;
          consecutivo_fur: string;
          consecutivo_rtm: string;
          es_reinspeccion: boolean;
          estado_orden: Database["public"]["Enums"]["order_status_enum"];
          fecha: string;
          id: string;
          kilometraje: string;
          linea: string;
          marca: string;
          metodos_pago: string[];
          modelo: number;
          oficina_comentario: string;
          oficina_consecutivo_factura: string;
          oficina_pin: string;
          placa: string;
          propietario_direccion: string;
          propietario_documento: string;
          propietario_email: string;
          propietario_nombre: string;
          propietario_telefono: string;
          propietario_tipo_documento: string;
          rate_price_snapshot: number;
          resultado_revision: string;
          se_compro_soat: boolean;
          service_type: Database["public"]["Enums"]["service_type_enum"];
          soat_vencimiento_snapshot: string;
          vehiculo_tipo_servicio_snapshot: Database["public"]["Enums"]["vehicle_service_type_enum"];
          vehiculo_tipo_snapshot: Database["public"]["Enums"]["vehicle_type_enum"];
        }[];
      };
      get_my_tenants: { Args: Record<PropertyKey, never>; Returns: string[] };
      get_tenant_credits: {
        Args: { p_tenant_id: string };
        Returns: {
          cupo_certificados: number;
          cupo_fupas: number;
          updated_at: string;
        }[];
      };
      get_tenant_data: {
        Args: { p_tenant_slug: string };
        Returns: {
          domain: string;
          id: string;
          logo_url: string;
          name: string;
        }[];
      };
      get_tenant_name: { Args: { p_tenant_slug: string }; Returns: string };
      get_tenant_roles: { Args: { p_tenant_id: string }; Returns: string[] };
      migrar_ordenes_autobig: { Args: { p_data: Json }; Returns: Json };
      show_limit: { Args: Record<PropertyKey, never>; Returns: number };
      show_trgm: { Args: { "": string }; Returns: string[] };
      update_director_tecnico_order: {
        Args: {
          p_consecutivo_fur: string;
          p_consecutivo_rtm: string;
          p_director_tecnico_firma_path_snapshot: string;
          p_director_tecnico_nombre_snapshot: string;
          p_director_tecnico_numero_documento_snapshot: string;
          p_director_tecnico_tipo_documento_snapshot: string;
          p_es_reinspeccion?: boolean;
          p_order_id: string;
          p_resultado_revision: string;
        };
        Returns: Json;
      };
      update_office_order_data: {
        Args: {
          p_company_id: string;
          p_consecutivo_factura: string;
          p_oficina_comentario: string;
          p_order_id: string;
          p_payments: Json;
          p_pin: string;
          p_price_snapshot?: Json;
          p_rate_price_snapshot: number;
          p_se_compro_soat: boolean;
          p_vehicle_service_rate_id: string;
        };
        Returns: string;
      };
      update_tenant_credits: {
        Args: { p_certificados_delta?: number; p_fupas_delta?: number; p_tenant_id: string };
        Returns: {
          created_at: string;
          cupo_certificados: number;
          cupo_fupas: number;
          id: string;
          tenant_id: string;
          updated_at: string;
        };
        SetofOptions: {
          from: "*";
          to: "tenant_credits";
          isOneToOne: true;
          isSetofReturn: false;
        };
      };
    };
    Enums: {
      condition_response_enum: "cumple" | "no_cumple" | "no_aplica";
      document_type_enum:
        | "cedula_ciudadania"
        | "nit"
        | "nn"
        | "pasaporte"
        | "cedula_extranjeria"
        | "tarjeta_identidad"
        | "registro_civil"
        | "carnet_diplomatico"
        | "ti2";
      fuel_type_enum:
        | "gasolina"
        | "gas_natural_vehicular"
        | "diesel"
        | "gas_gasolina"
        | "hibrido"
        | "electrico"
        | "etanol"
        | "biodiesel"
        | "hidrogeno";
      office_payment_type_enum:
        | "efectivo"
        | "tarjeta_debito"
        | "tarjeta_credito"
        | "sistecredito"
        | "addi"
        | "transferencia"
        | "qr";
      order_status_enum: "abierta" | "en_prueba" | "finalizada" | "anulada";
      service_type_enum:
        | "RTM"
        | "preventiva"
        | "peritaje"
        | "otro"
        | "preventiva_viajero"
        | "prueba_gases";
      user_role_enum: "gerente" | "recepcionista" | "aux_administrativo" | "director_tecnico";
      vehicle_class_enum:
        | "automovil"
        | "bus"
        | "buseta"
        | "camion"
        | "camioneta"
        | "campero"
        | "microbus"
        | "tractocamion"
        | "motocicleta"
        | "motocarro"
        | "mototriciclo"
        | "cuatrimoto"
        | "remolque"
        | "semiremolque"
        | "volqueta"
        | "sin_clase"
        | "maquinaria_construccion_o_minera"
        | "ciclomotor"
        | "tricimoto"
        | "cuadriciclo";
      vehicle_service_type_enum:
        | "particular"
        | "enseñanza"
        | "oficial"
        | "publico"
        | "diplomático"
        | "especial";
      vehicle_type_enum:
        | "liviano"
        | "pesado"
        | "motocicleta_4t"
        | "motocicleta_2t"
        | "motocarro_4t"
        | "motocarro_2t"
        | "motocicleta_electrica"
        | "motocarro_diesel";
    };
    CompositeTypes: {
      [_ in never]: never;
    };
  };
};

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">;

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">];

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R;
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] & DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R;
      }
      ? R
      : never
    : never;

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I;
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I;
      }
      ? I
      : never
    : never;

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U;
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U;
      }
      ? U
      : never
    : never;

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never;

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals;
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends { schema: keyof DatabaseWithoutInternals }
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never;

export const Constants = {
  graphql_public: {
    Enums: {},
  },
  public: {
    Enums: {
      condition_response_enum: ["cumple", "no_cumple", "no_aplica"],
      document_type_enum: [
        "cedula_ciudadania",
        "nit",
        "nn",
        "pasaporte",
        "cedula_extranjeria",
        "tarjeta_identidad",
        "registro_civil",
        "carnet_diplomatico",
        "ti2",
      ],
      fuel_type_enum: [
        "gasolina",
        "gas_natural_vehicular",
        "diesel",
        "gas_gasolina",
        "hibrido",
        "electrico",
        "etanol",
        "biodiesel",
        "hidrogeno",
      ],
      office_payment_type_enum: [
        "efectivo",
        "tarjeta_debito",
        "tarjeta_credito",
        "sistecredito",
        "addi",
        "transferencia",
        "qr",
      ],
      order_status_enum: ["abierta", "en_prueba", "finalizada", "anulada"],
      service_type_enum: [
        "RTM",
        "preventiva",
        "peritaje",
        "otro",
        "preventiva_viajero",
        "prueba_gases",
      ],
      user_role_enum: ["gerente", "recepcionista", "aux_administrativo", "director_tecnico"],
      vehicle_class_enum: [
        "automovil",
        "bus",
        "buseta",
        "camion",
        "camioneta",
        "campero",
        "microbus",
        "tractocamion",
        "motocicleta",
        "motocarro",
        "mototriciclo",
        "cuatrimoto",
        "remolque",
        "semiremolque",
        "volqueta",
        "sin_clase",
        "maquinaria_construccion_o_minera",
        "ciclomotor",
        "tricimoto",
        "cuadriciclo",
      ],
      vehicle_service_type_enum: [
        "particular",
        "enseñanza",
        "oficial",
        "publico",
        "diplomático",
        "especial",
      ],
      vehicle_type_enum: [
        "liviano",
        "pesado",
        "motocicleta_4t",
        "motocicleta_2t",
        "motocarro_4t",
        "motocarro_2t",
        "motocicleta_electrica",
        "motocarro_diesel",
      ],
    },
  },
} as const;
