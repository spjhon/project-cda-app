create table public.entry_orders (
  id uuid not null default gen_random_uuid (),
  tenant_id uuid not null,
  consecutivo integer not null,
  fecha timestamp with time zone not null default now(),
  vehiculo_id uuid null,
  propietario_id uuid null,
  cliente_id uuid null,
  funcionario_id uuid not null,
  plantilla_id uuid null,
  kilometraje character varying null,
  es_reinspeccion boolean null default false,
  observaciones text null,
  estado_orden public.order_status_enum not null default 'abierta'::order_status_enum,
  soat_vencimiento_snapshot date null,
  gas_numero_snapshot character varying null,
  gas_vencimiento_snapshot date null,
  created_at timestamp with time zone not null default now(),
  updated_at timestamp with time zone not null default now(),
  deleted_at timestamp with time zone null,
  service_type public.service_type_enum not null default 'RTM'::service_type_enum,
  vehiculo_placa_snapshot character varying not null,
  vehiculo_marca_snapshot character varying not null,
  vehiculo_linea_snapshot character varying not null,
  vehiculo_color_snapshot character varying null,
  vehiculo_tipo_snapshot public.vehicle_type_enum not null,
  vehiculo_cilindrada_snapshot integer null,
  vehiculo_blindaje_snapshot boolean not null,
  vehiculo_capacidad_pasajeros_snapshot integer null,
  vehiculo_es_ensenanza_snapshot boolean not null,
  vehiculo_tipo_servicio_snapshot public.vehicle_service_type_enum not null,
  vehiculo_es_extranjero_snapshot boolean not null,
  propietario_tipo_documento_snapshot text null,
  propietario_numero_documento_snapshot character varying null,
  propietario_nombre_snapshot text null,
  propietario_telefono_snapshot character varying null,
  propietario_email_snapshot text null,
  propietario_direccion_snapshot text null,
  cliente_tipo_documento_snapshot text null,
  cliente_numero_documento_snapshot character varying null,
  cliente_nombre_snapshot text null,
  cliente_telefono_snapshot character varying null,
  cliente_email_snapshot text null,
  cliente_direccion_snapshot text null,
  funcionario_tipo_documento_snapshot text not null,
  funcionario_numero_documento_snapshot character varying not null,
  funcionario_nombre_snapshot text not null,
  oficina_pin character varying null,
  oficina_consecutivo_factura character varying null,
  se_compro_soat boolean not null default false,
  resultado_revision text null,
  consecutivo_fur character varying null,
  consecutivo_rtm character varying null,
  id_reprobado uuid null,
  id_orden_reinspeccion uuid null,
  fecha_limite_reinspeccion timestamp with time zone null,
  director_tecnico_tipo_documento_snapshot text null,
  director_tecnico_numero_documento_snapshot character varying null,
  director_tecnico_nombre_snapshot text null,
  vehicle_service_rate_id uuid null,
  rate_price_snapshot numeric(12, 2) null,
  funcionario_firma_path_snapshot text null,
  director_tecnico_firma_path_snapshot text null,
  company_id uuid null,
  company_name_snapshot text null,
  company_nit_snapshot text null,
  vehiculo_modelo_snapshot integer not null default 0,
  vehiculo_clase_snapshot character varying null,
  vehiculo_combustible_snapshot character varying null,
  oficina_comentario text null,
  constraint entry_orders_pkey primary key (id),
  constraint entry_orders_consecutivo_tenant_key unique (tenant_id, consecutivo),
  constraint entry_orders_tenant_fur_key unique (tenant_id, consecutivo_fur),
  constraint entry_orders_plantilla_id_fkey foreign KEY (plantilla_id) references order_template (id),
  constraint entry_orders_propietario_id_fkey foreign KEY (propietario_id) references personas (id),
  constraint entry_orders_tenant_company_fkey foreign KEY (tenant_id, company_id) references tenants_company (tenant_id, id) on delete RESTRICT,
  constraint entry_orders_tenant_id_fkey foreign KEY (tenant_id) references tenants (id) on delete CASCADE,
  constraint entry_orders_vehicle_service_rate_id_fkey foreign KEY (vehicle_service_rate_id) references vehicle_service_rate (id),
  constraint entry_orders_cliente_id_fkey foreign KEY (cliente_id) references personas (id),
  constraint entry_orders_vehiculo_id_fkey foreign KEY (vehiculo_id) references vehicles (id),
  constraint entry_orders_funcionario_id_fkey foreign KEY (funcionario_id) references service_users (id),
  constraint entry_orders_id_reprobado_fkey foreign KEY (id_reprobado) references entry_orders (id) on delete set null
) TABLESPACE pg_default;

create index IF not exists entry_orders_fecha_idx on public.entry_orders using btree (fecha) TABLESPACE pg_default;

create index IF not exists entry_orders_tenant_idx on public.entry_orders using btree (tenant_id) TABLESPACE pg_default;

create index IF not exists entry_orders_cliente_id_idx on public.entry_orders using btree (cliente_id) TABLESPACE pg_default;

create index IF not exists entry_orders_propietario_id_idx on public.entry_orders using btree (propietario_id) TABLESPACE pg_default;

create index IF not exists entry_orders_vehiculo_id_idx on public.entry_orders using btree (vehiculo_id) TABLESPACE pg_default;

create index IF not exists entry_orders_funcionario_id_idx on public.entry_orders using btree (funcionario_id) TABLESPACE pg_default;

create index IF not exists entry_orders_plantilla_id_idx on public.entry_orders using btree (plantilla_id) TABLESPACE pg_default;

create index IF not exists entry_orders_service_type_idx on public.entry_orders using btree (service_type) TABLESPACE pg_default;

create index IF not exists entry_orders_id_reprobado_idx on public.entry_orders using btree (id_reprobado) TABLESPACE pg_default
where
  (id_reprobado is not null);

create index IF not exists entry_orders_id_orden_reinspeccion_idx on public.entry_orders using btree (id_orden_reinspeccion) TABLESPACE pg_default
where
  (id_orden_reinspeccion is not null);

create index IF not exists entry_orders_fecha_limite_reinspeccion_idx on public.entry_orders using btree (fecha_limite_reinspeccion) TABLESPACE pg_default
where
  (fecha_limite_reinspeccion is not null);

create unique INDEX IF not exists entry_orders_tenant_factura_no_reinspeccion_idx on public.entry_orders using btree (tenant_id, oficina_consecutivo_factura) TABLESPACE pg_default
where
  (
    (es_reinspeccion = false)
    or (es_reinspeccion is null)
  );

create unique INDEX IF not exists entry_orders_tenant_oficina_pin_no_reinspeccion_idx on public.entry_orders using btree (tenant_id, oficina_pin) TABLESPACE pg_default
where
  (
    (es_reinspeccion = false)
    or (es_reinspeccion is null)
  );

create index IF not exists entry_orders_tenant_fecha_idx on public.entry_orders using btree (tenant_id, fecha desc) TABLESPACE pg_default;

create index IF not exists idx_entry_orders_tenant_created_at on public.entry_orders using btree (tenant_id, created_at desc) TABLESPACE pg_default
where
  (deleted_at is null);

create unique INDEX IF not exists entry_orders_tenant_rtm_no_reinspeccion_idx on public.entry_orders using btree (tenant_id, consecutivo_rtm) TABLESPACE pg_default
where
  (
    (
      (es_reinspeccion = false)
      or (es_reinspeccion is null)
    )
    and (consecutivo_rtm is not null)
  );

create unique INDEX IF not exists entry_orders_tenant_rtm_reinspeccion_idx on public.entry_orders using btree (tenant_id, consecutivo_rtm) TABLESPACE pg_default
where
  (
    (es_reinspeccion = true)
    and (consecutivo_rtm is not null)
  );

create index IF not exists entry_orders_tenant_company_fecha_idx on public.entry_orders using btree (tenant_id, company_id, fecha desc) TABLESPACE pg_default
where
  (company_id is not null);

create index IF not exists entry_orders_vehicle_service_rate_id_idx on public.entry_orders using btree (vehicle_service_rate_id) TABLESPACE pg_default;

create trigger set_entry_orders_updated_at BEFORE
update on entry_orders for EACH row
execute FUNCTION set_updated_at ();