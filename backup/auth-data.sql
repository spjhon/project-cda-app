SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- \restrict N5dvnFkar8npwKyf531BcJwkCdsBeBanHgfiSpLP1lWAHX8VAzNhsW1BEC62RV5

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."audit_log_entries" ("instance_id", "id", "payload", "created_at", "ip_address") FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."custom_oauth_providers" ("id", "provider_type", "identifier", "name", "client_id", "client_secret", "acceptable_client_ids", "scopes", "pkce_enabled", "attribute_mapping", "authorization_params", "enabled", "email_optional", "issuer", "discovery_url", "skip_nonce_check", "cached_discovery", "discovery_cached_at", "authorization_url", "token_url", "userinfo_url", "jwks_uri", "created_at", "updated_at", "custom_claims_allowlist", "client_auth_method", "client_assertion_audience") FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."flow_state" ("id", "user_id", "auth_code", "code_challenge_method", "code_challenge", "provider_type", "provider_access_token", "provider_refresh_token", "created_at", "updated_at", "authentication_method", "auth_code_issued_at", "invite_token", "referrer", "oauth_client_state_id", "linking_target_id", "email_optional") FROM stdin;
f2e2c50b-fefd-4fbf-ba97-0a26b29f46f9	3fc4ab7b-eeff-4eb1-a43e-4191210ae74a	3bd35d5c-dade-4665-afce-1dee984431d3	s256	uM3C-C4hKTpA_LLA_gFKYMCtTHDVJ-0gC8nNJB0iZ3c	magiclink			2026-11-29 20:23:59.476559-05	2026-11-29 20:23:59.476559-05	magiclink	\N	\N	\N	\N	\N	f
767e405a-2374-4236-bc7e-cabc2ac227d5	2aa08b0b-a159-4dd7-9ebf-9f367eb45a6d	f43b422d-bd69-4e96-ac81-9fe8fc250b09	s256	3joPlhj2LE7Ked0eGexwJnVHzJZyj6k6ZjTQ4E3g0zM	magiclink			2026-11-29 20:30:41.982676-05	2026-11-29 20:30:41.982676-05	magiclink	\N	\N	\N	\N	\N	f
2e70ada5-e3bd-47ff-88e4-2529c6ac82d5	96a6c9e6-6e0f-47c1-84bd-0560a5616063	18b2d565-91c0-4856-8af5-b3788a65fe95	s256	0W5zzaEMqyHq_bNWWXR68BIo0YR-okOhd1RypaK-vRc	magiclink			2026-12-03 11:40:09.282947-05	2026-12-03 11:40:09.282947-05	magiclink	\N	\N	\N	\N	\N	f
b82c2459-9ddf-429c-a533-334c90372ac2	560b44cc-6140-4064-bde7-4b42d59f8f70	4919cece-11d8-456e-84c7-eab8237c46bd	s256	yMWzgl4pW_LL_nsYHiHlL-TtPjhEjc0z0-j8QB75n8M	magiclink			2026-12-10 10:38:04.544957-05	2026-12-10 10:38:04.544957-05	magiclink	\N	\N	\N	\N	\N	f
5b7bd093-c280-4fa4-bf37-6ec8fb64c6d2	20e5b569-51e1-4cb9-8a5d-27f006db12b7	0a68e4e3-5fa6-4291-ba09-282f45327548	s256	xltldcjJopBNmZF5PCMAN07n6IOaXN5jiFoIKqQBecA	magiclink			2026-12-13 18:51:53.222042-05	2026-12-13 18:51:53.222042-05	magiclink	\N	\N	\N	\N	\N	f
33e8f939-85c2-4138-a983-a0dbb653094c	3e302adc-084e-42d7-8d6e-896c534f0253	4d3850ee-b9e1-4715-be0b-b209685630b3	s256	gr3IIU00_0ynEUWMJFx4l3QQAeJ6pc0GWGM3LsJbMzw	magiclink			2026-12-16 07:03:55.035061-05	2026-12-16 07:03:55.035061-05	magiclink	\N	\N	\N	\N	\N	f
e48284dc-744c-4119-a322-3ae077f3b6d1	20e5b569-51e1-4cb9-8a5d-27f006db12b7	035497d4-7f4c-4529-9f1a-d7f92b7e56bc	s256	2UETgTmQmgfEBD-BuePR8v57sv4vCRvmuVwhZTk32ms	magiclink			2026-12-18 17:39:15.221074-05	2026-12-18 17:39:15.221074-05	magiclink	\N	\N	\N	\N	\N	f
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."users" ("instance_id", "id", "aud", "role", "email", "encrypted_password", "email_confirmed_at", "invited_at", "confirmation_token", "confirmation_sent_at", "recovery_token", "recovery_sent_at", "email_change_token_new", "email_change", "email_change_sent_at", "last_sign_in_at", "raw_app_meta_data", "raw_user_meta_data", "is_super_admin", "created_at", "updated_at", "phone", "phone_confirmed_at", "phone_change", "phone_change_token", "phone_change_sent_at", "email_change_token_current", "email_change_confirm_status", "banned_until", "reauthentication_token", "reauthentication_sent_at", "is_sso_user", "deleted_at", "is_anonymous") FROM stdin;
00000000-0000-0000-0000-000000000000	96a6c9e6-6e0f-47c1-84bd-0560a5616063	authenticated	authenticated	juancamiloaristizabal@outlook.com	$2a$10$F.H7h.bgUt7wSS9otn7q0eOHXOIQQtYqRlCNPkrtoahTFWRGdaGIm	2026-07-11 18:45:54.764168-05	\N		\N		2026-12-03 11:40:09.313283-05			\N	2026-12-24 15:24:14.566715-05	{"tenants": ["fullmotos", "demo", "autobig", "viterbocaldas"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Juan Camilo", "email_verified": true}	\N	2026-07-11 18:45:54.726639-05	2026-12-24 16:22:45.56421-05	314522336	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	c91fc9a8-bab3-46ef-9481-5aca216a69f3	authenticated	authenticated	lorenasanchez301n@gmail.com	$2a$10$MyzAP7dMDQdZ8zIm7Ws4..gp5vudpHqRTzA9jgtwxANPqNzreTYMK	2026-10-16 11:59:29.917421-05	\N		\N		2026-10-16 11:59:30.966914-05			\N	2026-10-16 11:59:58.124198-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Lorena Naranjo Sanchez", "email_verified": true}	\N	2026-10-16 11:59:29.884242-05	2026-10-30 07:21:52.001339-05	3005139161	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	4114a93e-496e-487b-9bf3-c342ebfd9572	authenticated	authenticated	tortlink8@hotmail.com	$2a$10$DtKurDahUy96g7Ry1X02n.82lBsadJE.0ZpstG8bcCDSnYUyDA7eG	2026-07-12 18:08:16.839772-05	\N		\N	8338d4d7bf2208ccb728a3286544aa808339d516e08c0bf0065af437	2026-07-12 18:08:18.161233-05			\N	2026-11-16 20:06:55.75766-05	{"tenants": ["fullmotos"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Alejandra Segundo Usuario", "email_verified": true}	\N	2026-07-12 18:08:16.825282-05	2026-11-16 20:06:55.804202-05	321456789	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	20e5b569-51e1-4cb9-8a5d-27f006db12b7	authenticated	authenticated	atikko2009@gmail.com	$2a$10$L8qk/yhzPtQ59SRck3tA2.zd0R06vJh12616kX.a2LU0Lds9N1.RO	2026-08-03 11:24:04.580858-05	\N		\N		2026-12-18 17:39:15.256586-05			\N	2026-12-21 12:34:45.01629-05	{"tenants": ["fullmotos"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Mauricio Acevedo Ceballos", "email_verified": true}	\N	2026-08-03 11:24:04.556457-05	2026-12-24 11:33:23.490976-05	3043943588	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	9d294ee8-cc2c-46b7-b501-693f0d98b87b	authenticated	authenticated	spjhon@gmail.com	$2a$10$cEmCIPX2mEwcAvJ6rlbC2.kXoXsvTMNWrpcPsvWJwC7nEaz..bnmm	2026-07-11 17:13:09.046467-05	\N		\N		2026-09-27 21:35:39.557618-05			\N	2026-12-23 10:53:15.44269-05	{"tenants": ["admin"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Juan Camilo Patiño", "email_verified": true}	\N	2026-07-11 17:13:09.013386-05	2026-12-23 10:53:15.469163-05	3215224584	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	authenticated	authenticated	tortlink8@gmail.com	$2a$10$Hz9HNqyUELVTb0PiQncKcuFe2z3acLpobB2DTCZtNUPdRD1UJXQC2	2026-07-11 17:15:11.849833-05	\N		\N	58ac78125b1cd5691ed5c6c66390e6a96c1602ff24f761689e5c985e	2026-07-11 17:15:12.665475-05			\N	2026-11-16 20:09:32.192186-05	{"tenants": ["tecnofresno", "autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Maria Alejandra", "email_verified": true}	\N	2026-07-11 17:15:11.829482-05	2026-11-16 21:08:04.887421-05	3147045347	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	ed699b78-767c-412c-8de8-37f1aea9a105	authenticated	authenticated	cgiraldopineda@gmail.com	$2a$10$HKgHJcmwX8FOyEFf6bqlfute.fVkp4WKOF/wabnkBwC6//1vOyMRy	2026-08-03 10:06:39.818768-05	\N		\N	ed95f325204984fd57c1bc1e142adafec5c339bafe263563650a72df	2026-08-03 10:06:40.634705-05			\N	2026-12-18 14:27:51.119068-05	{"tenants": ["fullmotos"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Carlos Alberto Giraldo", "email_verified": true}	\N	2026-08-03 10:06:39.798199-05	2026-12-24 12:50:31.475519-05	3223991896	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	1d85d2c9-2447-4a16-b2ef-d3f55733ab69	authenticated	authenticated	djavier908@gmail.com	$2a$10$fGO7oUMFc5FR5kuDgBT7zu6BlkRO7gmc9kqFHU9znbhvhN9GUDV8G	2026-10-16 10:55:43.257572-05	\N		\N	34730500033ddb757b06d4d3b57cf02ad84971b0139ebd62eae2a3ac	2026-10-16 10:55:44.168122-05			\N	2026-10-29 15:28:33.286278-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Javier Alfonso Davila Galvez", "email_verified": true}	\N	2026-10-16 10:55:43.227934-05	2026-11-08 11:14:52.562581-05	3146344057	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	8942ed59-8274-4e09-82d5-11f0ec0616c8	authenticated	authenticated	usuariodemo@cdapp.com	$2a$10$X8D2bhLi2jJ08YLRtX.M..yCDZXyiNkKpAr5BH0i0P.a4pewWjd5W	2026-07-14 13:47:16.651408-05	\N		\N	320b026a1bb9b3487431b990caca445202818d281ae9879f7c0ca4b0	2026-10-01 16:50:17.384514-05			\N	2026-12-17 00:35:39.216783-05	{"tenants": ["demo"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Usuario Demo", "email_verified": true}	\N	2026-07-14 13:47:16.606724-05	2026-12-17 00:35:39.255902-05	321000000	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	1c5a7be3-8c1e-4cfa-beb0-0ca233e9ee15	authenticated	authenticated	maurodibu@hotmail.com	$2a$10$5Yva3MSa7LnRECaf4FEw.uMHPmlyVGSssdOAcAbwn/23sNqCL3sIi	2026-08-03 10:02:08.480388-05	\N		\N	24d60e10c11d55bb9bba34634693e3bed28fed1cbc56f1ceb574c326	2026-08-03 10:51:51.197606-05			\N	2026-12-23 14:25:16.563076-05	{"tenants": ["fullmotos"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Mauricio Diaz Buitrago", "email_verified": true}	\N	2026-08-03 10:02:08.465314-05	2026-12-23 15:23:54.295934-05	3117760778	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	3e302adc-084e-42d7-8d6e-896c534f0253	authenticated	authenticated	3114180386a@gmail.com	$2a$10$.8suu8e3FZgUrFeMcJ//2e7zXR5SeT7r/O8IK/k/qIpH0IF0jkK4u	2026-10-16 11:41:53.339326-05	\N		\N		2026-12-16 07:03:55.072814-05			\N	2026-12-16 07:04:24.080931-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Carlos Mario Martinez Forero", "email_verified": true}	\N	2026-10-16 11:41:53.320689-05	2026-12-24 09:05:32.953253-05	3217571103	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	b85a47cb-134b-483e-a728-e5bef63d319c	authenticated	authenticated	monicaemc@gmail.com	$2a$10$SfY9/II0Tc0wsGVmOuT1jOM2H6kPU.f/8xHyF35w1IoSpJs7aAFUe	2026-08-03 10:04:08.672372-05	\N		\N	6700b54c3bae6dd52655537c9ac4239f429369b93264dcb235909073	2026-08-03 10:04:09.482587-05			\N	2026-12-24 12:12:34.379328-05	{"tenants": ["fullmotos"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Monica Marin", "email_verified": true}	\N	2026-08-03 10:04:08.641563-05	2026-12-24 12:12:34.412883-05	3002933776	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	authenticated	authenticated	gjhon_james@hotmail.com	$2a$10$8t2xR09AMQPshO8kd/3X9esN7.tMD3So/wc0FCsKcDXGMU6w0uHtG	2026-10-02 12:13:18.943816-05	\N		\N	4f485d8d9ad0420c38b10b065603c38119d9ae2a8210977eb8392b64	2026-10-02 12:13:20.359446-05			\N	2026-10-13 13:54:52.268622-05	{"tenants": ["fullmotos", "autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Jhon James Gutierrez Patiño", "email_verified": true}	\N	2026-10-02 12:13:18.909676-05	2026-12-03 13:02:33.037396-05	3012033012	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	a7e3c811-3807-43a8-b6b7-89c465a84d38	authenticated	authenticated	angelgiraldo383@gmail.com	$2a$10$K1zrs8gJciLoAbrMNurllOK4bUuvnz5aLZQIo36v7MNw3F5M2HELG	2026-12-23 11:06:03.962659-05	\N		2026-12-23 11:04:22.79444-05		\N			\N	2026-12-23 15:40:05.222114-05	{"tenants": ["viterbocaldas"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Miguel Angel Giraldo Meza", "email_verified": true}	\N	2026-12-23 11:04:21.270836-05	2026-12-23 16:38:26.372841-05	3202410343	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	2aa08b0b-a159-4dd7-9ebf-9f367eb45a6d	authenticated	authenticated	gestiongeoempresa@gmail.com	$2a$10$rDW732qzVPRxKgXTkwfUAOaWZRHIaVYaaK9hSzn0KqoRygEb9bmJC	2026-11-29 20:30:16.866277-05	\N		2026-11-29 20:29:56.715348-05		2026-11-29 20:30:41.992039-05			\N	2026-11-29 20:30:53.182495-05	{"tenants": ["demo"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Usuario Demo Borrar", "email_verified": true}	\N	2026-11-29 20:29:55.199789-05	2026-11-29 20:30:53.188146-05	3215224583	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	101bcf19-dd2b-4fb9-b283-ed005039ede6	authenticated	authenticated	felipenaranjo251@gmail.com	$2a$10$N1XMLwtQAmIcLYSFh1q03ucQ.5t7Ma3aeO/uuSM9ukBNOOw9CZ9Pe	2026-11-07 11:41:26.624882-05	\N		\N		2026-11-07 11:41:28.071111-05			\N	2026-11-07 11:43:34.100171-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Elian Felipe Naranjo", "email_verified": true}	\N	2026-11-07 11:41:26.583427-05	2026-11-09 11:34:35.847989-05	3235318187	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	560b44cc-6140-4064-bde7-4b42d59f8f70	authenticated	authenticated	calidadcdaautobig@gmail.com	$2a$10$aTDuhT5TY.qLVFdbI5zNYudnEqjfuQsBGXscpoKShdoCom6ZTMIEm	2026-10-17 09:59:34.647257-05	\N		\N		2026-12-10 10:38:04.573683-05			\N	2026-12-10 10:38:35.471206-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Alexander Villada Ramirez", "email_verified": true}	\N	2026-10-17 09:59:34.621542-05	2026-12-24 12:48:08.338094-05	3195304102	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	1b29cf24-bf5b-428d-b919-1193111f73c5	authenticated	authenticated	jhonf.bejarano@hotmail.com	$2a$10$qc0rHLsQnQM6CsZIwF0rUe08C67KGcpk793RGMnEZ5aUPm5BoF052	2026-12-09 11:10:53.034691-05	\N		2026-12-09 11:09:31.695233-05		\N			\N	2026-12-09 11:22:14.152444-05	{"tenants": ["fullmotos"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Jhon Freddy Bejarano", "email_verified": true}	\N	2026-12-09 11:09:30.498985-05	2026-12-09 11:22:14.159024-05	3113722639	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	authenticated	authenticated	diego.buitragoz@hotmail.com	$2a$10$UrY9Aip0F.sSHdfbeuDam.sFcgiR9YYEcFaxaEYo8DT6YjG369rlW	2026-12-16 10:40:39.181973-05	\N		2026-12-16 10:39:53.435949-05		\N			\N	2026-12-16 10:42:43.879078-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Diego Buitrago", "email_verified": true}	\N	2026-12-16 10:39:51.890176-05	2026-12-17 10:03:42.904287-05	3127884274	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	414d0b65-9176-4473-8f00-a22157860b4a	authenticated	authenticated	xime.buitrago.z@gmail.com	$2a$10$zc7v6HrIP6VFqIzOEBhXtOm88WmaoFss91vYG7PQd2IJ2W3jAeNIC	2026-12-16 10:48:54.09428-05	\N		2026-12-16 10:48:20.436443-05		\N			\N	2026-12-16 10:48:54.11145-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Ximena Buitrago", "email_verified": true}	\N	2026-12-16 10:48:18.94595-05	2026-12-16 10:48:54.133338-05	3122707590	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	475b92c2-0bff-4f63-9a30-70298ce17293	authenticated	authenticated	cdaautobig@hotmail.com	$2a$10$CpfV2AqSI97K2CUs3W8I/OJP.TtB9uLoBEYCbL1Nil4lGvU.7xeB2	2026-11-17 12:56:23.031106-05	\N		\N		2026-11-17 12:56:24.370436-05			\N	2026-12-15 13:04:48.226721-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Andrea Londoño Zapata", "email_verified": true}	\N	2026-11-17 12:56:22.997308-05	2026-12-18 08:21:42.860962-05	3116114599	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	authenticated	authenticated	juanse06mg@gmail.com	$2a$10$wWy9gYYZQM7RQ6/aaN9TaOChCUHLN80Qg2ECXK8U7bKGiWdYl3VOC	2026-10-29 12:48:36.50968-05	\N		\N		2026-10-29 12:48:38.190438-05			\N	2026-11-10 13:29:09.568286-05	{"tenants": ["autobig"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Juan Sebastian Muñoz Garcia", "email_verified": true}	\N	2026-10-29 12:48:36.469189-05	2026-12-24 12:57:23.45648-05	3134224889	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	0e7a8014-4f4f-4a67-b97d-2f18d47e541d	authenticated	authenticated	caja.cdaviterbo@gmail.com	$2a$10$VflYLujWqKE.W./V2doA1ulKqw5yUArOEQcoPfFo1MC3z9Ah9WlWe	2026-12-23 11:01:45.396193-05	\N		2026-12-23 11:00:19.606723-05		\N			\N	2026-12-23 15:03:43.72128-05	{"tenants": ["viterbocaldas"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Angela Maria Velez Toro", "email_verified": true}	\N	2026-12-23 11:00:17.861033-05	2026-12-23 17:00:47.672127-05	3112269869	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	fa6c4467-04a1-4072-961c-f8b6cddf3397	authenticated	authenticated	cdaviterbo@gmail.com	$2a$10$Ul1aVbhZr15i0axzwDJRN.Yz28FBU1G6PZd..cSj6LbkP1oZcDqYS	2026-12-23 10:56:09.785305-05	\N		2026-12-23 10:55:34.827512-05		\N			\N	2026-12-23 14:53:16.308123-05	{"tenants": ["viterbocaldas"], "provider": "email", "is_active": true, "providers": ["email", "phone"]}	{"name": "Jean Carlo Marin Aristizabal", "email_verified": true}	\N	2026-12-23 10:55:33.089103-05	2026-12-23 15:51:59.162713-05	3156376592	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."identities" ("provider_id", "user_id", "identity_data", "provider", "last_sign_in_at", "created_at", "updated_at", "id") FROM stdin;
9d294ee8-cc2c-46b7-b501-693f0d98b87b	9d294ee8-cc2c-46b7-b501-693f0d98b87b	{"sub": "9d294ee8-cc2c-46b7-b501-693f0d98b87b", "email": "spjhon@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-07-11 17:13:09.038848-05	2026-07-11 17:13:09.038901-05	2026-07-11 17:13:09.038901-05	a3742a06-52d2-4e23-add2-2f20df15ef63
9d294ee8-cc2c-46b7-b501-693f0d98b87b	9d294ee8-cc2c-46b7-b501-693f0d98b87b	{"sub": "9d294ee8-cc2c-46b7-b501-693f0d98b87b", "phone": "3215224584", "email_verified": false, "phone_verified": false}	phone	2026-07-11 17:13:09.040314-05	2026-07-11 17:13:09.040386-05	2026-07-11 17:13:09.040386-05	140a4fd8-78f3-4632-a69a-fc8599a42530
71a2717a-09ac-4ab6-b24c-b2e5b19a0038	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	{"sub": "71a2717a-09ac-4ab6-b24c-b2e5b19a0038", "email": "tortlink8@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-07-11 17:15:11.846436-05	2026-07-11 17:15:11.846498-05	2026-07-11 17:15:11.846498-05	3870aede-812b-4de5-8586-534b8c058445
71a2717a-09ac-4ab6-b24c-b2e5b19a0038	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	{"sub": "71a2717a-09ac-4ab6-b24c-b2e5b19a0038", "phone": "3147045347", "email_verified": false, "phone_verified": false}	phone	2026-07-11 17:15:11.847723-05	2026-07-11 17:15:11.847772-05	2026-07-11 17:15:11.847772-05	04c147e6-0ee0-4238-9172-cfdd4a51ecb2
96a6c9e6-6e0f-47c1-84bd-0560a5616063	96a6c9e6-6e0f-47c1-84bd-0560a5616063	{"sub": "96a6c9e6-6e0f-47c1-84bd-0560a5616063", "email": "juancamiloaristizabal@outlook.com", "email_verified": false, "phone_verified": false}	email	2026-07-11 18:45:54.751706-05	2026-07-11 18:45:54.751764-05	2026-07-11 18:45:54.751764-05	e348c651-edc4-4f3e-b459-9dc78210561a
96a6c9e6-6e0f-47c1-84bd-0560a5616063	96a6c9e6-6e0f-47c1-84bd-0560a5616063	{"sub": "96a6c9e6-6e0f-47c1-84bd-0560a5616063", "phone": "314522336", "email_verified": false, "phone_verified": false}	phone	2026-07-11 18:45:54.755691-05	2026-07-11 18:45:54.755746-05	2026-07-11 18:45:54.755746-05	6a1bace5-39b3-4df6-87f9-40c7e7240d86
4114a93e-496e-487b-9bf3-c342ebfd9572	4114a93e-496e-487b-9bf3-c342ebfd9572	{"sub": "4114a93e-496e-487b-9bf3-c342ebfd9572", "email": "tortlink8@hotmail.com", "email_verified": false, "phone_verified": false}	email	2026-07-12 18:08:16.834945-05	2026-07-12 18:08:16.834998-05	2026-07-12 18:08:16.834998-05	8187b357-ea8f-4f8a-b774-d85f2d89d627
4114a93e-496e-487b-9bf3-c342ebfd9572	4114a93e-496e-487b-9bf3-c342ebfd9572	{"sub": "4114a93e-496e-487b-9bf3-c342ebfd9572", "phone": "321456789", "email_verified": false, "phone_verified": false}	phone	2026-07-12 18:08:16.837403-05	2026-07-12 18:08:16.837447-05	2026-07-12 18:08:16.837447-05	50a7e906-14f9-48d2-9154-82604528aba0
8942ed59-8274-4e09-82d5-11f0ec0616c8	8942ed59-8274-4e09-82d5-11f0ec0616c8	{"sub": "8942ed59-8274-4e09-82d5-11f0ec0616c8", "email": "usuariodemo@cdapp.com", "email_verified": false, "phone_verified": false}	email	2026-07-14 13:47:16.641413-05	2026-07-14 13:47:16.641466-05	2026-07-14 13:47:16.641466-05	e6a0005f-267c-4aae-a257-b04670c4739b
8942ed59-8274-4e09-82d5-11f0ec0616c8	8942ed59-8274-4e09-82d5-11f0ec0616c8	{"sub": "8942ed59-8274-4e09-82d5-11f0ec0616c8", "phone": "321000000", "email_verified": false, "phone_verified": false}	phone	2026-07-14 13:47:16.644496-05	2026-07-14 13:47:16.644544-05	2026-07-14 13:47:16.644544-05	99df22df-13ce-4c3d-8654-793c0101ba4a
1c5a7be3-8c1e-4cfa-beb0-0ca233e9ee15	1c5a7be3-8c1e-4cfa-beb0-0ca233e9ee15	{"sub": "1c5a7be3-8c1e-4cfa-beb0-0ca233e9ee15", "email": "maurodibu@hotmail.com", "email_verified": false, "phone_verified": false}	email	2026-08-03 10:02:08.475864-05	2026-08-03 10:02:08.476461-05	2026-08-03 10:02:08.476461-05	cc981527-7525-419a-8c6f-5010dd348e7d
1c5a7be3-8c1e-4cfa-beb0-0ca233e9ee15	1c5a7be3-8c1e-4cfa-beb0-0ca233e9ee15	{"sub": "1c5a7be3-8c1e-4cfa-beb0-0ca233e9ee15", "phone": "3117760778", "email_verified": false, "phone_verified": false}	phone	2026-08-03 10:02:08.477722-05	2026-08-03 10:02:08.477768-05	2026-08-03 10:02:08.477768-05	7e861ed2-fd7b-40cc-8c1a-6d13ea74d26a
b85a47cb-134b-483e-a728-e5bef63d319c	b85a47cb-134b-483e-a728-e5bef63d319c	{"sub": "b85a47cb-134b-483e-a728-e5bef63d319c", "email": "monicaemc@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-08-03 10:04:08.663493-05	2026-08-03 10:04:08.663551-05	2026-08-03 10:04:08.663551-05	56d9bc9e-55b1-4f87-8393-7188dd2af50a
b85a47cb-134b-483e-a728-e5bef63d319c	b85a47cb-134b-483e-a728-e5bef63d319c	{"sub": "b85a47cb-134b-483e-a728-e5bef63d319c", "phone": "3002933776", "email_verified": false, "phone_verified": false}	phone	2026-08-03 10:04:08.667383-05	2026-08-03 10:04:08.667451-05	2026-08-03 10:04:08.667451-05	fdc61eee-3412-42e5-a575-a5ccaa564f0b
ed699b78-767c-412c-8de8-37f1aea9a105	ed699b78-767c-412c-8de8-37f1aea9a105	{"sub": "ed699b78-767c-412c-8de8-37f1aea9a105", "email": "cgiraldopineda@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-08-03 10:06:39.812023-05	2026-08-03 10:06:39.812089-05	2026-08-03 10:06:39.812089-05	f98b0e42-3d89-4969-8df0-5b2f35cb4587
ed699b78-767c-412c-8de8-37f1aea9a105	ed699b78-767c-412c-8de8-37f1aea9a105	{"sub": "ed699b78-767c-412c-8de8-37f1aea9a105", "phone": "3223991896", "email_verified": false, "phone_verified": false}	phone	2026-08-03 10:06:39.813502-05	2026-08-03 10:06:39.813581-05	2026-08-03 10:06:39.813581-05	1af86062-78b1-41e7-ba63-2c158234d95b
20e5b569-51e1-4cb9-8a5d-27f006db12b7	20e5b569-51e1-4cb9-8a5d-27f006db12b7	{"sub": "20e5b569-51e1-4cb9-8a5d-27f006db12b7", "email": "atikko2009@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-08-03 11:24:04.572675-05	2026-08-03 11:24:04.572752-05	2026-08-03 11:24:04.572752-05	6c5eb2bf-aa1c-48ad-abfc-dc048110195b
20e5b569-51e1-4cb9-8a5d-27f006db12b7	20e5b569-51e1-4cb9-8a5d-27f006db12b7	{"sub": "20e5b569-51e1-4cb9-8a5d-27f006db12b7", "phone": "3043943588", "email_verified": false, "phone_verified": false}	phone	2026-08-03 11:24:04.576753-05	2026-08-03 11:24:04.576804-05	2026-08-03 11:24:04.576804-05	db6837c1-64ff-42fe-b6bf-eb72232e4ba4
8bbca1aa-28de-4bb4-a84f-b963f29eadfd	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	{"sub": "8bbca1aa-28de-4bb4-a84f-b963f29eadfd", "email": "gjhon_james@hotmail.com", "email_verified": false, "phone_verified": false}	email	2026-10-02 12:13:18.933471-05	2026-10-02 12:13:18.933531-05	2026-10-02 12:13:18.933531-05	42b54a6d-0895-4740-9801-c490e7b61cf0
8bbca1aa-28de-4bb4-a84f-b963f29eadfd	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	{"sub": "8bbca1aa-28de-4bb4-a84f-b963f29eadfd", "phone": "3012033012", "email_verified": false, "phone_verified": false}	phone	2026-10-02 12:13:18.938131-05	2026-10-02 12:13:18.938178-05	2026-10-02 12:13:18.938178-05	e90cf0d4-bbe5-45d6-87b5-c3792439317e
1d85d2c9-2447-4a16-b2ef-d3f55733ab69	1d85d2c9-2447-4a16-b2ef-d3f55733ab69	{"sub": "1d85d2c9-2447-4a16-b2ef-d3f55733ab69", "email": "djavier908@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-10-16 10:55:43.248466-05	2026-10-16 10:55:43.248534-05	2026-10-16 10:55:43.248534-05	b05092c3-7e06-4846-9137-711f1e7b6e02
1d85d2c9-2447-4a16-b2ef-d3f55733ab69	1d85d2c9-2447-4a16-b2ef-d3f55733ab69	{"sub": "1d85d2c9-2447-4a16-b2ef-d3f55733ab69", "phone": "3146344057", "email_verified": false, "phone_verified": false}	phone	2026-10-16 10:55:43.252444-05	2026-10-16 10:55:43.252496-05	2026-10-16 10:55:43.252496-05	6e93fad1-d5dc-4c7a-bb02-b533c2fa4b04
3e302adc-084e-42d7-8d6e-896c534f0253	3e302adc-084e-42d7-8d6e-896c534f0253	{"sub": "3e302adc-084e-42d7-8d6e-896c534f0253", "email": "3114180386a@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-10-16 11:41:53.3329-05	2026-10-16 11:41:53.332958-05	2026-10-16 11:41:53.332958-05	12f8ee4e-d345-425e-9ab5-8609ef0ec17d
3e302adc-084e-42d7-8d6e-896c534f0253	3e302adc-084e-42d7-8d6e-896c534f0253	{"sub": "3e302adc-084e-42d7-8d6e-896c534f0253", "phone": "3217571103", "email_verified": false, "phone_verified": false}	phone	2026-10-16 11:41:53.335922-05	2026-10-16 11:41:53.335972-05	2026-10-16 11:41:53.335972-05	d4589409-358c-4a59-a78e-83a06ba32591
c91fc9a8-bab3-46ef-9481-5aca216a69f3	c91fc9a8-bab3-46ef-9481-5aca216a69f3	{"sub": "c91fc9a8-bab3-46ef-9481-5aca216a69f3", "email": "lorenasanchez301n@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-10-16 11:59:29.906556-05	2026-10-16 11:59:29.90664-05	2026-10-16 11:59:29.90664-05	05f9cd6b-d544-4fd1-b79e-11cfd3259b78
c91fc9a8-bab3-46ef-9481-5aca216a69f3	c91fc9a8-bab3-46ef-9481-5aca216a69f3	{"sub": "c91fc9a8-bab3-46ef-9481-5aca216a69f3", "phone": "3005139161", "email_verified": false, "phone_verified": false}	phone	2026-10-16 11:59:29.912937-05	2026-10-16 11:59:29.912984-05	2026-10-16 11:59:29.912984-05	63fbf01c-5603-4a20-82bc-5042d895e90d
560b44cc-6140-4064-bde7-4b42d59f8f70	560b44cc-6140-4064-bde7-4b42d59f8f70	{"sub": "560b44cc-6140-4064-bde7-4b42d59f8f70", "email": "calidadcdaautobig@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-10-17 09:59:34.637257-05	2026-10-17 09:59:34.637344-05	2026-10-17 09:59:34.637344-05	627ac223-57d9-4eb9-bf0d-8aa9129a17fe
560b44cc-6140-4064-bde7-4b42d59f8f70	560b44cc-6140-4064-bde7-4b42d59f8f70	{"sub": "560b44cc-6140-4064-bde7-4b42d59f8f70", "phone": "3195304102", "email_verified": false, "phone_verified": false}	phone	2026-10-17 09:59:34.643023-05	2026-10-17 09:59:34.643104-05	2026-10-17 09:59:34.643104-05	064658b0-1942-4e5e-914b-f46842f9430e
1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	{"sub": "1f1283f2-02c4-4191-a9ac-9ec14bf2b07a", "email": "juanse06mg@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-10-29 12:48:36.493458-05	2026-10-29 12:48:36.493511-05	2026-10-29 12:48:36.493511-05	84291dce-15b4-40e0-91f5-46b7e355116b
1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	{"sub": "1f1283f2-02c4-4191-a9ac-9ec14bf2b07a", "phone": "3134224889", "email_verified": false, "phone_verified": false}	phone	2026-10-29 12:48:36.499432-05	2026-10-29 12:48:36.499522-05	2026-10-29 12:48:36.499522-05	372a06d3-a9e2-4822-b0fd-ccfeca2a3cda
101bcf19-dd2b-4fb9-b283-ed005039ede6	101bcf19-dd2b-4fb9-b283-ed005039ede6	{"sub": "101bcf19-dd2b-4fb9-b283-ed005039ede6", "email": "felipenaranjo251@gmail.com", "email_verified": false, "phone_verified": false}	email	2026-11-07 11:41:26.611253-05	2026-11-07 11:41:26.61133-05	2026-11-07 11:41:26.61133-05	ee2e1d92-3c43-4a50-b06c-09fc4b766ce7
101bcf19-dd2b-4fb9-b283-ed005039ede6	101bcf19-dd2b-4fb9-b283-ed005039ede6	{"sub": "101bcf19-dd2b-4fb9-b283-ed005039ede6", "phone": "3235318187", "email_verified": false, "phone_verified": false}	phone	2026-11-07 11:41:26.619402-05	2026-11-07 11:41:26.61951-05	2026-11-07 11:41:26.61951-05	550e7eb8-e3d8-4402-a6ff-d03d5590d86a
475b92c2-0bff-4f63-9a30-70298ce17293	475b92c2-0bff-4f63-9a30-70298ce17293	{"sub": "475b92c2-0bff-4f63-9a30-70298ce17293", "email": "cdaautobig@hotmail.com", "email_verified": false, "phone_verified": false}	email	2026-11-17 12:56:23.016196-05	2026-11-17 12:56:23.016257-05	2026-11-17 12:56:23.016257-05	19825f57-4b20-4e9e-9ba7-a8a6cfd9f705
475b92c2-0bff-4f63-9a30-70298ce17293	475b92c2-0bff-4f63-9a30-70298ce17293	{"sub": "475b92c2-0bff-4f63-9a30-70298ce17293", "phone": "3116114599", "email_verified": false, "phone_verified": false}	phone	2026-11-17 12:56:23.024035-05	2026-11-17 12:56:23.024083-05	2026-11-17 12:56:23.024083-05	5ff6a6c3-6c6a-4d61-ae04-1780f6800a7d
1b29cf24-bf5b-428d-b919-1193111f73c5	1b29cf24-bf5b-428d-b919-1193111f73c5	{"sub": "1b29cf24-bf5b-428d-b919-1193111f73c5", "phone": "3113722639", "email_verified": false, "phone_verified": false}	phone	2026-12-09 11:09:30.527498-05	2026-12-09 11:09:30.527544-05	2026-12-09 11:09:30.527544-05	78c55de3-3189-4ef4-8f5d-b52a115c953a
1b29cf24-bf5b-428d-b919-1193111f73c5	1b29cf24-bf5b-428d-b919-1193111f73c5	{"sub": "1b29cf24-bf5b-428d-b919-1193111f73c5", "email": "jhonf.bejarano@hotmail.com", "email_verified": true, "phone_verified": false}	email	2026-12-09 11:09:30.518846-05	2026-12-09 11:09:30.518907-05	2026-12-09 11:09:30.518907-05	6f39f2ba-a711-44b7-ba71-df21d05e8047
5ac2d7dc-62c5-4839-bebb-5fca5947ec26	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	{"sub": "5ac2d7dc-62c5-4839-bebb-5fca5947ec26", "phone": "3127884274", "email_verified": false, "phone_verified": false}	phone	2026-12-16 10:39:51.926796-05	2026-12-16 10:39:51.926873-05	2026-12-16 10:39:51.926873-05	7c0844db-6c28-488e-96a2-b94c93472e45
5ac2d7dc-62c5-4839-bebb-5fca5947ec26	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	{"sub": "5ac2d7dc-62c5-4839-bebb-5fca5947ec26", "email": "diego.buitragoz@hotmail.com", "email_verified": true, "phone_verified": false}	email	2026-12-16 10:39:51.915989-05	2026-12-16 10:39:51.916067-05	2026-12-16 10:39:51.916067-05	e84ed685-68d2-40e7-b538-458428158072
414d0b65-9176-4473-8f00-a22157860b4a	414d0b65-9176-4473-8f00-a22157860b4a	{"sub": "414d0b65-9176-4473-8f00-a22157860b4a", "phone": "3122707590", "email_verified": false, "phone_verified": false}	phone	2026-12-16 10:48:18.974786-05	2026-12-16 10:48:18.974835-05	2026-12-16 10:48:18.974835-05	183e6696-9918-42e6-809d-6d3ad264f88b
414d0b65-9176-4473-8f00-a22157860b4a	414d0b65-9176-4473-8f00-a22157860b4a	{"sub": "414d0b65-9176-4473-8f00-a22157860b4a", "email": "xime.buitrago.z@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-12-16 10:48:18.967517-05	2026-12-16 10:48:18.967582-05	2026-12-16 10:48:18.967582-05	24c0c85c-a799-4f3e-b5e4-9e92fbd80b74
fa6c4467-04a1-4072-961c-f8b6cddf3397	fa6c4467-04a1-4072-961c-f8b6cddf3397	{"sub": "fa6c4467-04a1-4072-961c-f8b6cddf3397", "phone": "3156376592", "email_verified": false, "phone_verified": false}	phone	2026-12-23 10:55:33.138798-05	2026-12-23 10:55:33.138864-05	2026-12-23 10:55:33.138864-05	7a45d48d-50ea-45f4-833c-ee020d9c6ef0
fa6c4467-04a1-4072-961c-f8b6cddf3397	fa6c4467-04a1-4072-961c-f8b6cddf3397	{"sub": "fa6c4467-04a1-4072-961c-f8b6cddf3397", "email": "cdaviterbo@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-12-23 10:55:33.121317-05	2026-12-23 10:55:33.121389-05	2026-12-23 10:55:33.121389-05	9d2fc29e-457d-46b5-8768-60821d3de4a1
0e7a8014-4f4f-4a67-b97d-2f18d47e541d	0e7a8014-4f4f-4a67-b97d-2f18d47e541d	{"sub": "0e7a8014-4f4f-4a67-b97d-2f18d47e541d", "phone": "3112269869", "email_verified": false, "phone_verified": false}	phone	2026-12-23 11:00:17.888916-05	2026-12-23 11:00:17.888969-05	2026-12-23 11:00:17.888969-05	e08a123a-61e4-48c6-beb3-5f1848fc7aaa
0e7a8014-4f4f-4a67-b97d-2f18d47e541d	0e7a8014-4f4f-4a67-b97d-2f18d47e541d	{"sub": "0e7a8014-4f4f-4a67-b97d-2f18d47e541d", "email": "caja.cdaviterbo@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-12-23 11:00:17.878647-05	2026-12-23 11:00:17.878711-05	2026-12-23 11:00:17.878711-05	2778bed3-1be4-4dec-88e9-6b463bee4d10
a7e3c811-3807-43a8-b6b7-89c465a84d38	a7e3c811-3807-43a8-b6b7-89c465a84d38	{"sub": "a7e3c811-3807-43a8-b6b7-89c465a84d38", "phone": "3202410343", "email_verified": false, "phone_verified": false}	phone	2026-12-23 11:04:21.294252-05	2026-12-23 11:04:21.294304-05	2026-12-23 11:04:21.294304-05	6e4aa42b-0400-44dd-9670-d89c63733198
a7e3c811-3807-43a8-b6b7-89c465a84d38	a7e3c811-3807-43a8-b6b7-89c465a84d38	{"sub": "a7e3c811-3807-43a8-b6b7-89c465a84d38", "email": "angelgiraldo383@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-12-23 11:04:21.282221-05	2026-12-23 11:04:21.282985-05	2026-12-23 11:04:21.282985-05	8ae2e458-18eb-402e-acd5-83403912e33b
2aa08b0b-a159-4dd7-9ebf-9f367eb45a6d	2aa08b0b-a159-4dd7-9ebf-9f367eb45a6d	{"sub": "2aa08b0b-a159-4dd7-9ebf-9f367eb45a6d", "phone": "3215224583", "email_verified": false, "phone_verified": false}	phone	2026-11-29 20:29:55.22112-05	2026-11-29 20:29:55.221227-05	2026-11-29 20:29:55.221227-05	4f97d06d-2862-40ff-9ee9-6cf83797fbde
2aa08b0b-a159-4dd7-9ebf-9f367eb45a6d	2aa08b0b-a159-4dd7-9ebf-9f367eb45a6d	{"sub": "2aa08b0b-a159-4dd7-9ebf-9f367eb45a6d", "email": "gestiongeoempresa@gmail.com", "email_verified": true, "phone_verified": false}	email	2026-11-29 20:29:55.216532-05	2026-11-29 20:29:55.216584-05	2026-11-29 20:29:55.216584-05	c54c38ee-a355-4ed1-8057-0269308446c2
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."instances" ("id", "uuid", "raw_base_config", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_clients" ("id", "client_secret_hash", "registration_type", "redirect_uris", "grant_types", "client_name", "client_uri", "logo_uri", "created_at", "updated_at", "deleted_at", "client_type", "token_endpoint_auth_method") FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sessions" ("id", "user_id", "created_at", "updated_at", "factor_id", "aal", "not_after", "refreshed_at", "user_agent", "ip", "tag", "oauth_client_id", "refresh_token_hmac_key", "refresh_token_counter", "scopes") FROM stdin;
f922813d-1e5a-4d87-a593-1aafc4fa0e3d	414d0b65-9176-4473-8f00-a22157860b4a	2026-12-16 10:48:54.112486-05	2026-12-16 10:48:54.112486-05	\N	aal1	\N	\N	node	54.161.19.37	\N	\N	\N	\N	\N
8716747e-ae47-49d9-960a-35d381ba6096	b85a47cb-134b-483e-a728-e5bef63d319c	2026-12-24 12:12:34.379456-05	2026-12-24 12:12:34.379456-05	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	190.29.109.216	\N	\N	\N	\N	\N
7ebf4e49-1c2a-455d-86a7-ea357ffc7847	560b44cc-6140-4064-bde7-4b42d59f8f70	2026-12-10 10:38:35.471311-05	2026-12-24 12:48:08.354382-05	\N	aal1	\N	2026-12-24 17:48:08.354274	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	186.145.45.108	\N	\N	\N	\N	\N
bdd1e5b1-ef50-4126-a352-82ed20979601	8942ed59-8274-4e09-82d5-11f0ec0616c8	2026-12-17 00:35:39.217534-05	2026-12-17 00:35:39.217534-05	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	173.194.92.183	\N	\N	\N	\N	\N
e8717e6e-53fc-40f4-83bf-fb541734cee0	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	2026-10-02 15:45:15.681632-05	2026-10-15 09:49:09.212514-05	\N	aal1	\N	2026-10-15 14:49:09.212428	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/109.0.0.0 Safari/537.36	186.82.102.89	\N	\N	\N	\N	\N
9ab25d0b-0675-404c-a1ae-a40cc8c235b3	ed699b78-767c-412c-8de8-37f1aea9a105	2026-12-17 16:35:43.14114-05	2026-12-24 12:50:31.490436-05	\N	aal1	\N	2026-12-24 17:50:31.490307	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	190.29.109.216	\N	\N	\N	\N	\N
37a11253-8202-42db-b7d9-863d39eba1e5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	2026-11-10 13:29:09.568401-05	2026-12-24 12:57:23.475242-05	\N	aal1	\N	2026-12-24 17:57:23.474526	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	186.145.45.108	\N	\N	\N	\N	\N
43b45c24-236f-4dc3-ad57-59badc4bd048	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	2026-09-06 23:15:14.292307-05	2026-09-06 23:15:14.292307-05	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36	191.156.14.156	\N	\N	\N	\N	\N
ba978ab3-d7c3-4730-867f-ad8d1b738013	475b92c2-0bff-4f63-9a30-70298ce17293	2026-12-15 13:04:48.227875-05	2026-12-18 08:21:42.884925-05	\N	aal1	\N	2026-12-18 13:21:42.884778	node	44.201.33.85	\N	\N	\N	\N	\N
ee3b2f51-c122-4e5a-b5be-3cdb30158d27	96a6c9e6-6e0f-47c1-84bd-0560a5616063	2026-12-24 15:24:14.566834-05	2026-12-24 16:22:45.581586-05	\N	aal1	\N	2026-12-24 21:22:45.581475	Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:162.0) Gecko/20100101 Firefox/162.0	181.136.231.132	\N	\N	\N	\N	\N
28bc3c2c-9036-4a3d-9ada-814d18baf534	560b44cc-6140-4064-bde7-4b42d59f8f70	2026-11-08 11:31:14.107134-05	2026-12-05 12:45:57.904699-05	\N	aal1	\N	2026-12-05 17:45:57.904586	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	186.145.45.108	\N	\N	\N	\N	\N
d2c2d663-88c6-4fcf-9c60-e6ac931b894e	20e5b569-51e1-4cb9-8a5d-27f006db12b7	2026-12-21 12:34:45.01643-05	2026-12-24 11:33:23.512419-05	\N	aal1	\N	2026-12-24 16:33:23.512293	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	190.29.109.216	\N	\N	\N	\N	\N
82bc1dba-b381-4d14-a3a6-b015a882c357	3e302adc-084e-42d7-8d6e-896c534f0253	2026-12-16 07:04:24.081051-05	2026-12-24 09:05:32.975219-05	\N	aal1	\N	2026-12-24 14:05:32.975104	Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	186.145.45.108	\N	\N	\N	\N	\N
4eaf9458-1baf-40d7-b192-de4484a9777d	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	2026-12-16 10:40:39.216649-05	2026-12-16 10:40:39.216649-05	\N	aal1	\N	\N	node	32.202.6.107	\N	\N	\N	\N	\N
678dec87-067e-4f22-9a54-881cb3f09f9e	c91fc9a8-bab3-46ef-9481-5aca216a69f3	2026-10-16 11:59:58.124298-05	2026-10-30 07:21:52.018752-05	\N	aal1	\N	2026-10-30 12:21:52.018641	node	13.217.91.178	\N	\N	\N	\N	\N
c271be0d-b042-47e9-932c-f3bb581eb890	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	2026-12-16 10:42:31.13204-05	2026-12-16 10:42:31.13204-05	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36	190.240.24.39	\N	\N	\N	\N	\N
81b604c4-493a-41be-9552-cca2b3200ce7	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	2026-10-13 13:54:52.26873-05	2026-10-13 13:54:52.26873-05	\N	aal1	\N	\N	Mozilla/5.0 (Linux; Android 16; SM-F946B Build/BP4A.251205.006; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/154.0.8037.106 Mobile Safari/537.36 [FB_IAB/FB4A;FBAV/582.0.0.61.92;]	186.82.102.89	\N	\N	\N	\N	\N
eb3c0fa1-d386-4295-99f4-b6f78c1f1eac	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	2026-12-16 10:42:43.881227-05	2026-12-17 10:03:42.915345-05	\N	aal1	\N	2026-12-17 15:03:42.915231	node	35.153.162.116	\N	\N	\N	\N	\N
5d17fb7e-66fd-41e9-90c0-f7dd8d3df75e	ed699b78-767c-412c-8de8-37f1aea9a105	2026-12-18 14:27:51.119168-05	2026-12-18 14:27:51.119168-05	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36	190.29.109.216	\N	\N	\N	\N	\N
cf8bdcca-9f5a-4505-9372-8a006600c12e	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	2026-10-02 12:22:29.679691-05	2026-12-03 13:02:34.287528-05	\N	aal1	\N	2026-12-03 18:02:34.287383	node	13.221.183.1	\N	\N	\N	\N	\N
d0ba5531-7c5e-49b4-b362-8f401c946599	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	2026-11-16 20:09:32.193002-05	2026-11-16 21:08:04.900741-05	\N	aal1	\N	2026-11-17 02:08:04.900623	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	186.82.102.62	\N	\N	\N	\N	\N
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_amr_claims" ("session_id", "created_at", "updated_at", "authentication_method", "id") FROM stdin;
8716747e-ae47-49d9-960a-35d381ba6096	2026-12-24 12:12:34.415585-05	2026-12-24 12:12:34.415585-05	password	c27f0550-ef67-4dab-a06e-2231ac68b64c
cf8bdcca-9f5a-4505-9372-8a006600c12e	2026-10-02 12:22:29.704407-05	2026-10-02 12:22:29.704407-05	password	737606b3-4896-4413-80a9-7640e069f41f
37a11253-8202-42db-b7d9-863d39eba1e5	2026-11-10 13:29:09.603863-05	2026-11-10 13:29:09.603863-05	password	a1a0c70f-400b-47a0-bad5-3d4142d839bc
ee3b2f51-c122-4e5a-b5be-3cdb30158d27	2026-12-24 15:24:14.671565-05	2026-12-24 15:24:14.671565-05	password	3ac215f7-654e-4849-844f-796c1ccbc66d
e8717e6e-53fc-40f4-83bf-fb541734cee0	2026-10-02 15:45:15.739756-05	2026-10-02 15:45:15.739756-05	password	bad55f76-afd5-4eea-b2c5-450e09a07a7d
9ab25d0b-0675-404c-a1ae-a40cc8c235b3	2026-12-17 16:35:43.165559-05	2026-12-17 16:35:43.165559-05	password	31acd284-9238-4495-90b6-8d81843deae1
d0ba5531-7c5e-49b4-b362-8f401c946599	2026-11-16 20:09:32.214226-05	2026-11-16 20:09:32.214226-05	password	0168da20-d6c6-4d95-9c6a-183742c1df68
81b604c4-493a-41be-9552-cca2b3200ce7	2026-10-13 13:54:52.343797-05	2026-10-13 13:54:52.343797-05	password	3073b299-6b91-4c42-9daf-2d139c52e69d
28bc3c2c-9036-4a3d-9ada-814d18baf534	2026-11-08 11:31:14.135836-05	2026-11-08 11:31:14.135836-05	password	b6d5665f-ce3e-4935-b980-60c6d40a4919
ba978ab3-d7c3-4730-867f-ad8d1b738013	2026-12-15 13:04:48.328404-05	2026-12-15 13:04:48.328404-05	password	c45749b2-e080-4df2-af7f-96bdfa6b7794
5d17fb7e-66fd-41e9-90c0-f7dd8d3df75e	2026-12-18 14:27:51.212932-05	2026-12-18 14:27:51.212932-05	password	3a7a8547-a16d-4c90-92e0-9d1d332c9077
82bc1dba-b381-4d14-a3a6-b015a882c357	2026-12-16 07:04:24.113647-05	2026-12-16 07:04:24.113647-05	otp	782d0877-9d30-44a3-aa85-d2cb02e4e427
7ebf4e49-1c2a-455d-86a7-ea357ffc7847	2026-12-10 10:38:35.517805-05	2026-12-10 10:38:35.517805-05	otp	ca86bb3d-9425-4547-9565-4e7497578e2c
4eaf9458-1baf-40d7-b192-de4484a9777d	2026-12-16 10:40:39.267056-05	2026-12-16 10:40:39.267056-05	otp	d32f95ad-69d9-47e0-a41b-f68ab22b2a6b
c271be0d-b042-47e9-932c-f3bb581eb890	2026-12-16 10:42:31.17588-05	2026-12-16 10:42:31.17588-05	password	fc50ed6a-b418-4749-84ed-8d21082f859e
eb3c0fa1-d386-4295-99f4-b6f78c1f1eac	2026-12-16 10:42:43.923237-05	2026-12-16 10:42:43.923237-05	password	00c52c67-ee56-41dc-b777-d687f1eaefe0
43b45c24-236f-4dc3-ad57-59badc4bd048	2026-09-06 23:15:14.334626-05	2026-09-06 23:15:14.334626-05	password	2cc739a5-b2b6-4693-a9dc-948ef86380f3
f922813d-1e5a-4d87-a593-1aafc4fa0e3d	2026-12-16 10:48:54.137829-05	2026-12-16 10:48:54.137829-05	otp	8db6805f-36b1-4bc4-b13f-b8451b0fdc65
678dec87-067e-4f22-9a54-881cb3f09f9e	2026-10-16 11:59:58.136428-05	2026-10-16 11:59:58.136428-05	otp	8d519d41-b649-49e3-a492-73bf7782f9c4
bdd1e5b1-ef50-4126-a352-82ed20979601	2026-12-17 00:35:39.256966-05	2026-12-17 00:35:39.256966-05	password	8a68e434-0684-48de-835a-072f4bb96ca4
d2c2d663-88c6-4fcf-9c60-e6ac931b894e	2026-12-21 12:34:45.091822-05	2026-12-21 12:34:45.091822-05	password	5f09bfac-bb76-428b-af34-1888475013b4
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_factors" ("id", "user_id", "friendly_name", "factor_type", "status", "created_at", "updated_at", "secret", "phone", "last_challenged_at", "web_authn_credential", "web_authn_aaguid", "last_webauthn_challenge_data") FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_challenges" ("id", "factor_id", "created_at", "verified_at", "ip_address", "otp_code", "web_authn_session_data") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_code_sets" ("id", "user_id", "mfa_factor_id", "failed_verification_count", "verification_locked_until", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_codes" ("id", "mfa_recovery_code_set_id", "code_hash", "consumed_at", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_authorizations" ("id", "authorization_id", "client_id", "user_id", "redirect_uri", "scope", "state", "resource", "code_challenge", "code_challenge_method", "response_type", "status", "authorization_code", "created_at", "expires_at", "approved_at", "nonce") FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_client_states" ("id", "provider_type", "code_verifier", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_consents" ("id", "user_id", "client_id", "scopes", "granted_at", "revoked_at") FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."one_time_tokens" ("id", "user_id", "token_type", "token_hash", "relates_to", "created_at", "updated_at", "expires_at", "link_token_hash") FROM stdin;
17b228c3-36c3-4843-8c4b-afe596bde13c	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	recovery_token	58ac78125b1cd5691ed5c6c66390e6a96c1602ff24f761689e5c985e	tortlink8@gmail.com	2026-07-11 22:15:12.669761	2026-07-11 22:15:12.669761	\N	\N
089bfab4-1a72-42f3-82b3-1c460c315076	4114a93e-496e-487b-9bf3-c342ebfd9572	recovery_token	8338d4d7bf2208ccb728a3286544aa808339d516e08c0bf0065af437	tortlink8@hotmail.com	2026-07-12 23:08:18.163917	2026-07-12 23:08:18.163917	\N	\N
6eaf9524-3732-4fed-99f7-9dc7a8ecfe0d	b85a47cb-134b-483e-a728-e5bef63d319c	recovery_token	6700b54c3bae6dd52655537c9ac4239f429369b93264dcb235909073	monicaemc@gmail.com	2026-08-03 15:04:09.48528	2026-08-03 15:04:09.48528	\N	\N
478ead63-8d64-497a-8090-87803fc7ffb4	ed699b78-767c-412c-8de8-37f1aea9a105	recovery_token	ed95f325204984fd57c1bc1e142adafec5c339bafe263563650a72df	cgiraldopineda@gmail.com	2026-08-03 15:06:40.637722	2026-08-03 15:06:40.637722	\N	\N
a757a1b2-ee9c-4b43-94c2-532d386bcbed	1c5a7be3-8c1e-4cfa-beb0-0ca233e9ee15	recovery_token	24d60e10c11d55bb9bba34634693e3bed28fed1cbc56f1ceb574c326	maurodibu@hotmail.com	2026-08-03 15:51:51.228561	2026-08-03 15:51:51.228561	\N	\N
800678e5-5a56-4ad9-bfa7-f83df28cdd5b	8942ed59-8274-4e09-82d5-11f0ec0616c8	recovery_token	320b026a1bb9b3487431b990caca445202818d281ae9879f7c0ca4b0	usuariodemo@cdapp.com	2026-10-01 21:50:17.405746	2026-10-01 21:50:17.405746	\N	\N
82b7d8d6-60c3-423e-aa62-296acb1f9289	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	recovery_token	4f485d8d9ad0420c38b10b065603c38119d9ae2a8210977eb8392b64	gjhon_james@hotmail.com	2026-10-02 17:13:20.364849	2026-10-02 17:13:20.364849	\N	\N
8917e076-63d3-49ac-8090-fa105c3338a0	1d85d2c9-2447-4a16-b2ef-d3f55733ab69	recovery_token	34730500033ddb757b06d4d3b57cf02ad84971b0139ebd62eae2a3ac	djavier908@gmail.com	2026-10-16 15:55:44.171294	2026-10-16 15:55:44.171294	\N	\N
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."refresh_tokens" ("instance_id", "id", "token", "user_id", "revoked", "created_at", "updated_at", "parent", "session_id") FROM stdin;
00000000-0000-0000-0000-000000000000	4698	wm2ozdsg5akn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 17:50:12.406622-05	2026-12-05 06:54:37.63325-05	dskf5ybf56eg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4495	2lhjujbiaug5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 08:02:07.257221-05	2026-12-01 09:01:03.52348-05	q2fqrhni3fpn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5326	3dsdbojyyt45	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 10:08:23.90643-05	2026-12-18 11:06:55.941978-05	bd4cb7u2de3h	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	1538	sp3zk3khz5nl	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	f	2026-09-06 23:15:14.313714-05	2026-09-06 23:15:14.313714-05	\N	43b45c24-236f-4dc3-ad57-59badc4bd048
00000000-0000-0000-0000-000000000000	3483	lrk77dehyequ	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-09 11:00:38.64625-05	2026-11-09 13:05:15.93625-05	7rvlgswq5l5c	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3629	uvrfbjhqplxa	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-11 09:56:04.630669-05	2026-11-11 10:54:36.314122-05	tjygwmaq2q36	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3575	v5lnsi3uowo6	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 12:21:26.863211-05	2026-11-10 13:28:25.683078-05	wwa72u5w65h3	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5564	kweu3l62zbvp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 18:11:48.95169-05	2026-12-22 06:59:16.709392-05	xa6chkzf65l6	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4869	insh3rut23mk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 08:51:22.636465-05	2026-12-11 09:50:08.395112-05	2bf5a2ssmhsl	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5342	z4enyjjswzz5	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 12:37:01.760885-05	2026-12-18 13:37:54.598631-05	6fxzx7mkf6nk	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5053	oqbpq6gas4vn	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 07:59:20.774916-05	2026-12-15 08:57:51.076936-05	irty6zw3c56f	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3691	3uamtp6j5kdm	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-12 10:55:59.144575-05	2026-11-12 11:54:54.936449-05	mojbe32lcpko	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4008	7w56mkpgddjo	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 07:02:33.582653-05	2026-11-19 08:01:05.073081-05	34e4mcyg4c3j	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3508	5w4znjqq5guf	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-09 14:04:51.713972-05	2026-11-09 15:06:52.678457-05	ecdvgz6rkaoa	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5739	wmszxeakq5kc	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 18:35:55.530675-05	2026-12-23 19:34:25.404938-05	iflc7oz76yep	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5373	fl5zepghjpuj	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 15:50:29.367826-05	2026-12-18 16:48:38.343445-05	dkxwvxabbv4e	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5587	d3tbtddtbveq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 09:55:06.754891-05	2026-12-22 10:53:36.533677-05	uopovklxjnk3	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3545	dqlbh6w7h6bp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 07:01:13.727769-05	2026-11-10 09:57:42.540781-05	4vzhcuekkbcf	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3872	t73bklb2m3xj	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-16 12:47:54.392694-05	2026-11-17 07:02:46.095405-05	2sjlp7bem4ld	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3603	mc6slsmrnlmz	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-10 16:24:22.376193-05	2026-11-10 17:22:58.73756-05	jfpz75b4jtpa	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5385	5qslpzpyxfyt	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 17:03:48.392363-05	2026-12-18 18:02:44.333292-05	ewpaimunjuoz	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5285	qqol6pfnzlgp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 15:16:57.236696-05	2026-12-18 07:02:35.7718-05	w23g7rze7sld	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5091	svfsuuwaxihx	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 13:08:30.895494-05	2026-12-15 14:07:25.091212-05	mhueub2jbkyo	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4709	mxypzrzfiinq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-05 09:50:23.754573-05	2026-12-05 10:48:53.6857-05	2waajparqyeo	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5299	t234lbmhcrxl	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-17 17:33:46.000761-05	2026-12-18 07:06:00.627178-05	prra6swlodln	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	3450	cjuwdjdftcwj	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-08 11:31:14.129164-05	2026-11-08 12:34:08.39654-05	\N	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3769	nhkeybeydxnr	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 14:49:42.53658-05	2026-11-13 15:48:17.645227-05	sbh7h3sqtddw	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4299	6fbrw23lga57	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 06:56:24.030635-05	2026-11-26 07:55:03.970335-05	cw3qdrxs7nbm	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3958	iqosrgrjdx35	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-18 08:03:52.827153-05	2026-11-18 09:02:40.482868-05	who5ax7sm2qi	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5004	njg2esn4ryby	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-14 12:23:58.567345-05	2026-12-14 13:22:39.206409-05	7s2xghrrru2g	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5103	vc7b4achrlwn	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 14:48:57.361382-05	2026-12-15 15:47:49.589028-05	pjsxcxqm3na4	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5171	zo7dyx3oqrst	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-16 11:54:47.477614-05	2026-12-17 06:51:13.527642-05	sl7wkdbiaemi	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3774	5qqtvqz5ug5h	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 15:48:17.663243-05	2026-11-13 16:46:47.357332-05	nhkeybeydxnr	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5113	i3t3wqetgtmk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 16:04:55.936301-05	2026-12-15 17:03:41.42977-05	abjvcwgbly42	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5123	jdi32hwswlaw	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 17:45:31.21291-05	2026-12-16 07:43:32.921515-05	txgpqhykvdsp	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	2943	bzcbmvwvastn	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	t	2026-10-22 12:41:22.669087-05	2026-10-22 21:25:37.760628-05	t2rt5d27srgh	cf8bdcca-9f5a-4505-9372-8a006600c12e
00000000-0000-0000-0000-000000000000	3684	tvvgfeklbys2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-12 08:58:48.954254-05	2026-11-12 09:57:27.214028-05	ms42cnzvr5zk	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4234	s2ysikeqoxvp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 15:45:36.438994-05	2026-11-24 16:44:32.502432-05	ht7syt4rcv4c	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3902	zj3rflyczfw7	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 09:59:10.93122-05	2026-11-17 10:57:51.834906-05	2f6aa6rcmml4	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5039	bkd2wqujenh7	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-14 17:40:48.364916-05	2026-12-15 07:00:40.147261-05	tydldn6jl6i5	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5223	yjgkorvgcyzk	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 07:13:36.114271-05	2026-12-17 08:23:08.183286-05	koxumau4fle5	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3907	at2loyfxapyo	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 10:57:51.844192-05	2026-11-17 11:56:47.924142-05	zj3rflyczfw7	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	2753	plq3eka5lr7c	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	f	2026-10-15 09:49:08.230658-05	2026-10-15 09:49:08.230658-05	nydzjappmbnr	e8717e6e-53fc-40f4-83bf-fb541734cee0
00000000-0000-0000-0000-000000000000	5313	n6crmvq2whtb	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 08:10:55.010522-05	2026-12-18 09:09:28.064262-05	f5qf7i3ohdr5	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5135	yw7ic42isp5f	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 08:03:41.455193-05	2026-12-16 09:03:42.377049-05	bxqplwtggbsk	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	3852	qoata4bpkejn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-15 07:56:15.851762-05	2026-11-15 08:55:02.29196-05	ux7a6ipsa76h	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5437	7x3mko6vvrdl	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 12:06:19.524848-05	2026-12-19 13:04:59.815138-05	sp22cwwh5424	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3857	fghf7seeeooj	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-15 12:50:45.557645-05	2026-11-15 13:49:40.996132-05	5c376mgrot4v	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3912	ojzplqfhbg4l	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 11:56:47.93824-05	2026-11-17 12:55:42.999988-05	at2loyfxapyo	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5148	mahmkleyqmzh	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-16 09:57:44.741113-05	2026-12-16 10:56:15.034732-05	qbjr7hpit4di	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3919	th2nqzmolvsg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 12:55:43.001515-05	2026-11-17 13:54:39.787508-05	ojzplqfhbg4l	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5556	xa6chkzf65l6	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 17:13:18.926273-05	2026-12-21 18:11:48.932907-05	eitc3ybrf2n3	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3637	tcm7e2atszdz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-11 10:54:36.327799-05	2026-11-11 12:11:44.174432-05	uvrfbjhqplxa	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5455	4buxusjbjgwx	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 15:02:06.634126-05	2026-12-20 08:36:49.834654-05	ilztizrmwufb	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5553	twaqffkuhwij	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 16:41:10.148033-05	2026-12-22 07:06:02.246072-05	cpzu3zpxh6uz	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	2791	q742z6w7dune	c91fc9a8-bab3-46ef-9481-5aca216a69f3	t	2026-10-16 11:59:58.132209-05	2026-10-30 07:21:51.973054-05	\N	678dec87-067e-4f22-9a54-881cb3f09f9e
00000000-0000-0000-0000-000000000000	3199	vpqdyd6lgdtp	c91fc9a8-bab3-46ef-9481-5aca216a69f3	f	2026-10-30 07:21:51.989348-05	2026-10-30 07:21:51.989348-05	q742z6w7dune	678dec87-067e-4f22-9a54-881cb3f09f9e
00000000-0000-0000-0000-000000000000	4961	vkmisq72qcb5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-13 07:56:56.270916-05	2026-12-13 08:55:47.562036-05	qfvdqpsmutjh	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5465	q6pyuiudjgve	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-20 09:58:33.830326-05	2026-12-20 10:57:01.429328-05	2qqcwbcqpmmu	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5360	p6i5jd6ueaza	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 14:02:44.369865-05	2026-12-18 15:01:21.611456-05	zgulummscl5u	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3697	q7enn4heaapa	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-12 11:54:54.937005-05	2026-11-12 12:53:50.904202-05	3uamtp6j5kdm	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5474	umwe5jycit6y	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-20 12:54:30.27594-05	2026-12-20 13:53:26.213505-05	l6jzyc5jtde6	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5578	q47mknmeomsy	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 08:07:36.385344-05	2026-12-22 09:06:17.09566-05	z2ztx4lu2xbs	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4717	2u2d7ouew3pt	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-05 11:47:27.927918-05	2026-12-05 12:45:57.855821-05	bceg22aa3ia6	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3588	d5aqn23nk3op	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-10 14:27:43.774397-05	2026-11-10 15:26:04.084903-05	c5feo3dndkrs	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5314	qlofgr2xfh2q	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 08:17:58.79567-05	2026-12-18 09:18:47.369326-05	5syugmdv5azo	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5374	6tvzkzfkr52d	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 15:57:31.516698-05	2026-12-18 16:55:58.087306-05	atyarwebm3nu	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	3469	7rvlgswq5l5c	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-09 06:57:37.548699-05	2026-11-09 11:00:38.631097-05	lkeqbzokteme	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4722	a6b4rmusm4xy	560b44cc-6140-4064-bde7-4b42d59f8f70	f	2026-12-05 12:45:57.876297-05	2026-12-05 12:45:57.876297-05	2u2d7ouew3pt	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3898	2f6aa6rcmml4	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 09:00:14.878194-05	2026-11-17 09:59:10.91358-05	gcwbnyw3eujd	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4905	6dywvhm4s6un	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 15:41:17.771101-05	2026-12-11 16:40:03.642867-05	umemvdjh3foz	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5489	2id6seom3awy	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 07:54:26.466703-05	2026-12-21 08:53:21.940865-05	vjmygyj5qe5c	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3604	wcuvj64venrw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 16:30:01.271833-05	2026-11-10 17:28:56.961207-05	5ucj2eh6fkll	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5080	ge54fzu3cn7y	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 11:53:19.596078-05	2026-12-15 12:51:50.024675-05	jgcgwdo2fic5	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3609	4ko2skvnr2n6	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-10 17:22:58.749198-05	2026-11-18 07:58:46.89975-05	mc6slsmrnlmz	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	2703	etucqsg4labv	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	f	2026-10-13 13:54:52.305901-05	2026-10-13 13:54:52.305901-05	\N	81b604c4-493a-41be-9552-cca2b3200ce7
00000000-0000-0000-0000-000000000000	5005	2wtobiunutwf	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 12:49:34.287507-05	2026-12-14 13:47:41.284502-05	2agy33iwxqp5	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5438	6xxxwfgf5gza	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-19 12:09:31.584247-05	2026-12-19 13:12:02.867405-05	25zhz6j2onuo	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4241	rhjzmkwcor67	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 17:43:20.238472-05	2026-11-25 06:57:07.837464-05	ius5vyp4iph3	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5516	ew7bxzido5tc	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 11:21:38.339152-05	2026-12-21 12:31:45.848555-05	hbqsrbm4yozt	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	3925	pxppvmpcjb4h	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 13:54:39.796543-05	2026-11-17 14:53:35.731468-05	th2nqzmolvsg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3853	w2ehvdbbgnun	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-15 08:55:02.329007-05	2026-11-15 09:53:57.226175-05	qoata4bpkejn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3956	5wlyjgxboihc	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-18 07:58:46.914637-05	2026-11-18 08:57:17.536237-05	4ko2skvnr2n6	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5161	64zvvhkudtbm	414d0b65-9176-4473-8f00-a22157860b4a	f	2026-12-16 10:48:54.126288-05	2026-12-16 10:48:54.126288-05	\N	f922813d-1e5a-4d87-a593-1aafc4fa0e3d
00000000-0000-0000-0000-000000000000	3858	7ebfxb7b4wis	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-15 13:49:41.009406-05	2026-11-16 07:54:12.434391-05	fghf7seeeooj	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3931	zqv3qzmecbw4	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 14:53:35.742084-05	2026-11-17 15:52:07.802155-05	pxppvmpcjb4h	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3863	ze2dfw4yqtol	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-16 07:54:12.461162-05	2026-11-16 08:52:48.293021-05	7ebfxb7b4wis	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5523	d5me2z7w2ocx	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 12:31:45.878427-05	2026-12-21 13:30:30.845215-05	ew7bxzido5tc	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5529	xemcemkrjoox	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 13:08:07.069152-05	2026-12-21 14:06:51.660694-05	gg73qjqvf4ds	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3780	aabgtwtoqpht	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 16:46:47.365902-05	2026-11-14 07:00:52.74394-05	5qqtvqz5ug5h	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3963	ko3h4yixd7vd	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-18 08:57:17.558439-05	2026-11-18 09:55:52.903785-05	5wlyjgxboihc	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5533	xfxbm7qc4qdn	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 13:50:05.818812-05	2026-12-21 14:48:12.689527-05	o6psl3qw4vip	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4264	tftqr6nweekn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 11:51:33.301953-05	2026-11-25 12:50:11.281828-05	4cydebwxkyoy	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4271	okqmxw54dwyb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 12:50:11.306942-05	2026-11-25 13:49:07.31731-05	tftqr6nweekn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5537	7dqaefdcgqkk	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 14:37:33.17848-05	2026-12-21 15:38:30.511001-05	bkjgr5z6z35q	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	3970	dwugim4nldes	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-18 10:01:10.82377-05	2026-11-18 11:11:24.992048-05	s4f4srd3uxl3	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5545	ncu4qfm3gkbp	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-21 15:31:05.788259-05	2026-12-21 16:29:52.773508-05	f7fl34o74lff	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5549	iqncrocog6fz	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 16:03:59.484677-05	2026-12-21 17:02:37.58767-05	ejicahoi6moj	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3977	4sq5gelivwr5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-18 10:54:30.838494-05	2026-11-18 11:53:01.201384-05	7txx2fe6d5p7	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3981	43lbm2agsy4u	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-18 11:11:24.99838-05	2026-11-18 12:10:00.738991-05	dwugim4nldes	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3990	uf4t3ughtvwj	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-18 12:51:57.048687-05	2026-11-18 13:50:52.945073-05	lflmd6scf7zh	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5415	sqtlcmqijrar	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-19 08:54:16.155413-05	2026-12-20 08:01:13.979398-05	3ck5bbxcpduv	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5328	ygolirssrixd	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 10:38:22.821452-05	2026-12-18 11:38:45.070723-05	zwdmdze6xdnx	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4378	56xil4hqyi4b	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 14:54:53.621913-05	2026-11-27 15:53:49.486134-05	2lbxglmkx2qt	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4962	jmlvl56evpo2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-13 08:55:47.595906-05	2026-12-13 09:54:25.469279-05	vkmisq72qcb5	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3583	icpff4zfhuap	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 13:28:25.69523-05	2026-11-10 14:32:47.15065-05	v5lnsi3uowo6	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5466	z2rnnqmmpon3	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-20 10:33:11.021896-05	2026-12-20 11:31:55.349287-05	dsflcukfmrgv	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4011	mxwqhrokkodz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 08:01:05.089254-05	2026-11-19 08:59:48.670682-05	7w56mkpgddjo	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3590	b5ggnhdtdtdi	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 14:32:47.159645-05	2026-11-10 15:31:31.174787-05	icpff4zfhuap	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5174	me6q4yxc2bs5	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 12:07:22.763958-05	2026-12-16 13:14:33.573925-05	lajzdm72mmyb	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4973	wvf3a4pi6rld	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 07:56:29.441661-05	2026-12-14 08:55:25.075844-05	4y2elixnjpo3	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3515	pixavotdhihe	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-09 15:06:52.695637-05	2026-11-09 16:52:56.785582-05	5w4znjqq5guf	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4894	phaxxtxxelps	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 13:44:10.064512-05	2026-12-11 14:42:47.773173-05	d5pminub4rrq	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4604	22euq5ithc75	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 10:54:33.11162-05	2026-12-03 11:53:06.825969-05	roqzflcxrjvu	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5163	bl7n3hfn3p5q	475b92c2-0bff-4f63-9a30-70298ce17293	t	2026-12-16 10:54:17.313476-05	2026-12-18 08:21:42.842292-05	4psvogr7bc5b	ba978ab3-d7c3-4730-867f-ad8d1b738013
00000000-0000-0000-0000-000000000000	3813	k2jvxjkxxmtp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-14 08:58:36.471623-05	2026-11-14 09:57:32.477792-05	mmjldu3evx2s	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4700	v4p5zb2priif	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-05 06:54:37.646835-05	2026-12-05 07:53:23.774144-05	wm2ozdsg5akn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3894	gcwbnyw3eujd	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 08:01:24.83755-05	2026-11-17 09:00:14.866627-05	e5nnqeuhopz2	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4019	t6vpz6q7dswp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 09:58:19.126451-05	2026-11-19 10:56:51.871964-05	4f5ih47rgraz	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3610	6ezo2ap2szzv	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 17:28:56.97405-05	2026-11-11 06:59:37.682386-05	wcuvj64venrw	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4984	wa6yo5szxung	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 09:54:03.521246-05	2026-12-14 10:52:33.50894-05	kblerlzdgswc	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5579	bdrxqhnji3ly	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 08:11:17.679505-05	2026-12-22 09:17:04.103502-05	pz5myspxczdj	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	3937	7uxjjamoti7l	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 15:52:07.810525-05	2026-11-18 07:05:07.786009-05	zqv3qzmecbw4	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5066	oxcz6fageott	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 09:55:55.853748-05	2026-12-15 10:54:48.977466-05	jmxyaht25mhj	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3625	tjygwmaq2q36	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-11 08:57:09.057982-05	2026-11-11 09:56:04.620432-05	vg54pc4tht6d	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3995	ngyj5ykr2nqd	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-18 13:50:52.952692-05	2026-12-14 11:25:04.118555-05	uf4t3ughtvwj	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5315	e3vsynzv5s4d	475b92c2-0bff-4f63-9a30-70298ce17293	f	2026-12-18 08:21:42.854587-05	2026-12-18 08:21:42.854587-05	bl7n3hfn3p5q	ba978ab3-d7c3-4730-867f-ad8d1b738013
00000000-0000-0000-0000-000000000000	4929	ou3lq5z32duj	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-12 08:54:27.430727-05	2026-12-12 09:53:12.218945-05	nxorihjfybyw	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5344	wtvwoe3c65su	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 12:54:49.035899-05	2026-12-18 13:53:44.74895-05	sl6ugzpsnpev	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5345	drtzrqu5ysvz	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 12:55:16.389311-05	2026-12-18 13:54:10.09031-05	mqraj73vrvhu	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5361	3773cl5f5mbu	ed699b78-767c-412c-8de8-37f1aea9a105	f	2026-12-18 14:27:51.172297-05	2026-12-18 14:27:51.172297-05	\N	5d17fb7e-66fd-41e9-90c0-f7dd8d3df75e
00000000-0000-0000-0000-000000000000	5450	vjelgnbdab5s	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-19 13:49:49.187794-05	2026-12-21 06:52:03.469551-05	z562y2yzbaus	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	3952	who5ax7sm2qi	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-18 07:05:07.81606-05	2026-11-18 08:03:52.816615-05	7uxjjamoti7l	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3854	ariav3wzgqtf	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-15 09:53:57.244058-05	2026-11-15 10:52:53.183169-05	w2ehvdbbgnun	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3681	ms42cnzvr5zk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-12 08:00:04.571838-05	2026-11-12 08:58:48.932776-05	qtv44z2q4qff	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5191	jl57ofoqxlfg	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 14:15:07.612358-05	2026-12-16 15:25:36.229709-05	3nomt4dda7do	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5475	vxpzrl3bec5p	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-20 13:29:34.15819-05	2026-12-21 07:14:06.018112-05	qppquokctaci	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5200	xap4ozvfiecl	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 16:03:54.745563-05	2026-12-16 17:02:48.015064-05	rzlzyaeipzq3	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5588	4yatzrcvnaf4	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 09:57:07.02009-05	2026-12-22 10:55:25.749991-05	hzgezqekqgg5	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	3864	rnyan7ib3meg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-16 08:52:48.305375-05	2026-11-16 09:51:31.260671-05	ze2dfw4yqtol	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4312	aj7x36ctjjkg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 09:52:55.003249-05	2026-11-26 10:51:51.111758-05	s77t3yltzgum	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5595	bmetdthwngxm	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 10:55:25.758126-05	2026-12-22 11:53:27.663642-05	4yatzrcvnaf4	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	3964	s4f4srd3uxl3	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-18 09:02:40.493835-05	2026-11-18 10:01:10.81127-05	iqosrgrjdx35	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4248	rk3kyti7pjfk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 07:55:49.561438-05	2026-11-25 08:54:45.332367-05	xtibe64acz5w	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5601	lioy7ws6l77g	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 11:52:06.531931-05	2026-12-22 12:50:37.978659-05	jqjzf7wyntbp	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4260	4cydebwxkyoy	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 10:52:37.298764-05	2026-11-25 11:51:33.274751-05	jwcaanvi4wko	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3969	7txx2fe6d5p7	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-18 09:55:52.910312-05	2026-11-18 10:54:30.806113-05	ko3h4yixd7vd	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5150	v5whcoknvyll	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 10:03:44.349913-05	2026-12-16 11:04:14.374083-05	u23qescf5hn5	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	3985	lflmd6scf7zh	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-18 11:53:01.225271-05	2026-11-18 12:51:57.029914-05	4sq5gelivwr5	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3987	ysdjrhsobnlo	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-18 12:10:00.751229-05	2026-11-18 13:08:30.616815-05	43lbm2agsy4u	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3992	2k74hnhyl7qz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-18 13:08:30.639466-05	2026-11-18 17:52:05.517534-05	ysdjrhsobnlo	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3807	mmjldu3evx2s	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-14 07:59:40.45663-05	2026-11-14 08:58:36.461923-05	6psig4mb7mbg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3757	wjalu2c2jdcn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 12:52:38.476986-05	2026-11-13 13:51:08.51559-05	seprjd2eszqz	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5056	53mhqwbbox3y	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 08:11:57.462086-05	2026-12-15 09:10:50.308814-05	mzukpp3gdvgo	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4963	i6akkgsu7izz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-13 09:54:25.501182-05	2026-12-13 10:53:21.463481-05	jmlvl56evpo2	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3500	ecdvgz6rkaoa	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-09 13:05:15.946776-05	2026-11-09 14:04:51.699218-05	lrk77dehyequ	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4872	irnlrxfj536n	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 09:50:08.412737-05	2026-12-11 10:48:38.944875-05	insh3rut23mk	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5175	2dy4zo6rw52z	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 12:09:04.729017-05	2026-12-16 13:07:58.351374-05	a2pxuhwmu7ss	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3584	c5feo3dndkrs	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-10 13:29:09.597062-05	2026-11-10 14:27:43.755561-05	\N	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4884	jj5nfl37vh67	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 11:47:08.706404-05	2026-12-11 12:45:39.586379-05	a3gkmvg7g465	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3883	npoeopa4gqxd	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	t	2026-11-16 20:09:32.209684-05	2026-11-16 21:08:04.859377-05	\N	d0ba5531-7c5e-49b4-b362-8f401c946599
00000000-0000-0000-0000-000000000000	4193	uj7sob72nzjq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 06:56:03.823091-05	2026-11-24 07:54:41.393295-05	y32tpcsesby2	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5330	xno7i5fivkuw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 10:57:23.00459-05	2026-12-18 11:56:18.779586-05	zy5q726fpi65	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3596	jfpz75b4jtpa	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-11-10 15:26:04.09552-05	2026-11-10 16:24:22.360934-05	d5aqn23nk3op	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4287	7yykh4v63qkk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 15:47:00.270557-05	2026-11-25 16:45:56.2268-05	3cnzud6nypkn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5730	ncfyg6frujgj	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 16:45:37.845137-05	2026-12-23 17:44:08.611198-05	rwrad3acdmg2	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5288	wfljiktszpjo	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 15:45:54.424863-05	2026-12-17 16:44:41.768131-05	a2nck7nolzpq	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3527	gm6454yuwlrc	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-09 16:52:56.797394-05	2026-11-09 17:55:25.433021-05	pixavotdhihe	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5467	b555uanv2wm5	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-20 10:45:10.382355-05	2026-12-20 11:43:47.123941-05	snvtd3fk2ohs	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5580	y2eo3eye2ju2	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-22 08:43:25.419916-05	2026-12-22 09:41:26.300951-05	l3ir5jf6p7dd	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	3652	6hlrccmptbl7	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-11 13:10:38.782623-05	2026-11-12 07:01:23.702842-05	ksbjg6tz7b4f	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4201	awagyotabvgi	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 08:53:34.476405-05	2026-11-24 09:52:30.459642-05	p7todrxirobn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4838	akjsacgd3lc5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-10 11:37:08.43676-05	2026-12-10 12:36:04.242563-05	x4f3jkqivp7q	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	2630	t2rt5d27srgh	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	t	2026-10-09 11:59:17.904215-05	2026-10-22 12:41:22.662933-05	fzl2j5sfz3m3	cf8bdcca-9f5a-4505-9372-8a006600c12e
00000000-0000-0000-0000-000000000000	5376	fvbi33lpfnk5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 16:00:11.412657-05	2026-12-18 16:59:04.319273-05	g24cv4mnelun	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4996	7s2xghrrru2g	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-14 11:25:04.136692-05	2026-12-14 12:23:58.54164-05	ngyj5ykr2nqd	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3621	vg54pc4tht6d	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-11 07:58:13.799056-05	2026-11-11 08:57:09.049379-05	gr5ltpxjkykc	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3687	mojbe32lcpko	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-12 09:57:27.227726-05	2026-11-12 10:55:59.124907-05	tvvgfeklbys2	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3744	xujvo4hs33o4	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 09:56:44.477381-05	2026-11-13 10:55:14.740882-05	2soyqk7hrrlz	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	2961	7nzigd7qz5ym	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	t	2026-10-22 21:25:37.784163-05	2026-12-03 13:02:33.020313-05	bzcbmvwvastn	cf8bdcca-9f5a-4505-9372-8a006600c12e
00000000-0000-0000-0000-000000000000	3748	4mezrag7a3tx	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 10:55:14.756065-05	2026-11-13 11:53:44.497641-05	xujvo4hs33o4	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3888	e5nnqeuhopz2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-17 07:02:46.107006-05	2026-11-17 08:01:24.808004-05	t73bklb2m3xj	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	2441	nydzjappmbnr	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	t	2026-10-02 15:45:15.720424-05	2026-10-15 09:49:08.223764-05	\N	e8717e6e-53fc-40f4-83bf-fb541734cee0
00000000-0000-0000-0000-000000000000	3752	seprjd2eszqz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 11:53:44.512549-05	2026-11-13 12:52:38.457433-05	4mezrag7a3tx	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3832	2sug3dtjjv2f	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-14 11:54:59.545189-05	2026-11-14 12:53:55.539759-05	5rrhraxd6mma	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4498	b24srnwxcse4	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 09:01:03.534641-05	2026-12-01 09:59:59.421279-05	2lhjujbiaug5	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3837	f7w2lrbtkogx	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-14 12:53:55.547515-05	2026-11-14 13:52:51.475827-05	2sug3dtjjv2f	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5401	m7gyxf6tx6dv	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-19 06:56:59.172101-05	2026-12-19 07:55:44.899111-05	6gopfjtv5im4	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3802	6psig4mb7mbg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-14 07:00:52.753231-05	2026-11-14 07:59:40.446385-05	aabgtwtoqpht	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5217	2tk2zsmt4wnu	8942ed59-8274-4e09-82d5-11f0ec0616c8	f	2026-12-17 00:35:39.244766-05	2026-12-17 00:35:39.244766-05	\N	bdd1e5b1-ef50-4126-a352-82ed20979601
00000000-0000-0000-0000-000000000000	4028	zlrbot2uzxur	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 11:55:42.994844-05	2026-11-19 12:54:39.052685-05	lbrpj2vzq744	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3842	ux7a6ipsa76h	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-14 13:52:51.484292-05	2026-11-15 07:56:15.823627-05	f7w2lrbtkogx	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4209	7wfx2pdxgae2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 10:51:26.26562-05	2026-11-24 11:50:17.362985-05	6nipqm7m5fyq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3855	tbbjhmxceaod	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-15 10:52:53.196803-05	2026-11-15 11:51:49.273905-05	ariav3wzgqtf	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5127	356mfv3mveq2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-16 07:01:29.978472-05	2026-12-16 08:00:16.891903-05	op2zy27comcs	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5030	lctxs7z6ewa7	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 16:04:27.494748-05	2026-12-14 17:02:31.029346-05	34xxtgi5m6i6	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3865	yq6yskgpx7rg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-16 09:51:31.282228-05	2026-11-16 10:50:27.452177-05	rnyan7ib3meg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5224	5mkh7yfbyohw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 07:49:57.024675-05	2026-12-17 08:48:44.917954-05	ejwdkvzeilt4	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3870	2sjlp7bem4ld	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-16 11:48:58.330897-05	2026-11-16 12:47:54.375932-05	ihxqndi5n6gx	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5138	qt3kp5zuwko5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 08:42:03.813365-05	2026-12-16 09:40:39.038255-05	fpkrnjcrqd7e	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5416	dyj3e5l7a3j7	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-19 08:58:40.62575-05	2026-12-19 09:56:44.856733-05	tuvz3whqlenn	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5164	sl7wkdbiaemi	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-16 10:56:15.040754-05	2026-12-16 11:54:47.459168-05	mahmkleyqmzh	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3565	wwa72u5w65h3	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 11:18:37.840144-05	2026-11-10 12:21:26.856409-05	a6m7q4ixu6bd	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5451	ilztizrmwufb	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 14:03:36.455244-05	2026-12-19 15:02:06.608024-05	pgo4pvucibyb	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3533	4vzhcuekkbcf	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-09 17:55:25.437902-05	2026-11-10 07:01:13.718521-05	gm6454yuwlrc	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4953	qfvdqpsmutjh	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-12 13:48:06.52787-05	2026-12-13 07:56:56.23678-05	4htma4mhnso5	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3454	lkeqbzokteme	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-08 12:34:08.407265-05	2026-11-09 06:57:37.54337-05	cjuwdjdftcwj	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5331	lh7w3ci2m4pq	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 10:58:49.438029-05	2026-12-18 11:56:49.251588-05	2rtzkkk4briq	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	3884	q5ctpcza5ho6	71a2717a-09ac-4ab6-b24c-b2e5b19a0038	f	2026-11-16 21:08:04.873986-05	2026-11-16 21:08:04.873986-05	npoeopa4gqxd	d0ba5531-7c5e-49b4-b362-8f401c946599
00000000-0000-0000-0000-000000000000	5731	dlrlpggz4zf4	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 16:55:32.208115-05	2026-12-23 17:53:36.192043-05	xpscyd25ijpj	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	2430	adtyeqp3uj2n	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	t	2026-10-02 12:22:29.697145-05	2026-10-09 08:15:14.490559-05	\N	cf8bdcca-9f5a-4505-9372-8a006600c12e
00000000-0000-0000-0000-000000000000	3763	sbh7h3sqtddw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 13:51:08.525781-05	2026-11-13 14:49:42.523802-05	wjalu2c2jdcn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3647	ksbjg6tz7b4f	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-11 12:11:44.182992-05	2026-11-11 13:10:38.764255-05	tcm7e2atszdz	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4964	obuaioevaewb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-13 10:53:21.489924-05	2026-12-13 11:51:53.62974-05	i6akkgsu7izz	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5581	uopovklxjnk3	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 08:56:36.702077-05	2026-12-22 09:55:06.728248-05	u52nwczba2jl	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5317	tw7sjp4kt2vr	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 09:00:22.894774-05	2026-12-18 09:58:52.949566-05	q7nvfkqlvw3j	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	2614	fzl2j5sfz3m3	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	t	2026-10-09 08:15:14.513473-05	2026-10-09 11:59:17.898449-05	adtyeqp3uj2n	cf8bdcca-9f5a-4505-9372-8a006600c12e
00000000-0000-0000-0000-000000000000	5182	6tlvzpi7xudl	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 13:07:58.366208-05	2026-12-16 14:06:52.152069-05	2dy4zo6rw52z	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5363	atyarwebm3nu	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 14:41:56.888286-05	2026-12-18 15:57:31.496646-05	gai3ix2jhrcq	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	3560	a6m7q4ixu6bd	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 09:57:42.549457-05	2026-11-10 11:18:37.82891-05	dqlbh6w7h6bp	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5590	o4jsek63twvp	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 10:05:07.871286-05	2026-12-22 11:03:47.69696-05	mqn2minctdmx	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5069	l5pgruqehoog	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 10:12:41.41643-05	2026-12-15 11:11:12.871469-05	e7lbmck3fuxd	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5377	ewpaimunjuoz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 16:05:17.673541-05	2026-12-18 17:03:48.37132-05	mg5rurtc2ejk	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3597	5ucj2eh6fkll	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-10 15:31:31.183496-05	2026-11-10 16:30:01.262157-05	b5ggnhdtdtdi	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3822	lp5tdhtbtgzk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-14 09:57:32.48767-05	2026-11-14 10:56:03.48198-05	k2jvxjkxxmtp	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4997	2agy33iwxqp5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 11:51:04.403417-05	2026-12-14 12:49:34.268876-05	t3vmjtpm3ahp	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4942	nqc5tjy335mo	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-12 11:50:39.431019-05	2026-12-12 12:49:10.410173-05	5va65bfr4os7	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3617	gr5ltpxjkykc	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-11 06:59:37.698177-05	2026-11-11 07:58:13.779266-05	6ezo2ap2szzv	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3828	5rrhraxd6mma	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-14 10:56:03.491794-05	2026-11-14 11:54:59.517712-05	lp5tdhtbtgzk	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5202	wfemmams5zrs	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 16:35:11.085967-05	2026-12-17 06:59:17.057725-05	la3oy4typ2el	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5019	mzsdrawu3kyq	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-14 14:21:30.431083-05	2026-12-14 15:20:24.32834-05	6h3uqufibu35	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3701	erfqvs36i2u7	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-12 12:53:50.904637-05	2026-11-13 07:00:38.325636-05	q7enn4heaapa	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5084	mhueub2jbkyo	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 12:09:57.761662-05	2026-12-15 13:08:30.891502-05	vaaoecllxbyf	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3733	xmc5ujru4yk7	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 07:00:38.336371-05	2026-11-13 07:59:30.43647-05	erfqvs36i2u7	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3678	qtv44z2q4qff	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-12 07:01:23.730869-05	2026-11-12 08:00:04.54949-05	6hlrccmptbl7	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5389	gxzojr6y5vua	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 17:57:34.020352-05	2026-12-19 07:13:27.36601-05	xc4btlycxhs2	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3737	kdos3s77peja	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 07:59:30.443193-05	2026-11-13 08:58:00.380313-05	xmc5ujru4yk7	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4016	4f5ih47rgraz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 08:59:48.671089-05	2026-11-19 09:58:19.126034-05	mxwqhrokkodz	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5096	pjsxcxqm3na4	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 13:50:10.426368-05	2026-12-15 14:48:57.334824-05	kpwj6c5dc65x	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	3741	2soyqk7hrrlz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-13 08:58:00.391419-05	2026-11-13 09:56:44.459155-05	kdos3s77peja	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5404	vszmlirsh6qp	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-19 07:02:40.35465-05	2026-12-19 08:00:40.297103-05	6nvgpsfuei3l	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5107	abjvcwgbly42	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 15:06:19.479261-05	2026-12-15 16:04:55.913223-05	nnrtujeay4e3	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	3856	5c376mgrot4v	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-15 11:51:49.285994-05	2026-11-15 12:50:45.535039-05	tbbjhmxceaod	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5402	3yyca2wvafpi	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-19 07:01:38.019713-05	2026-12-19 08:05:27.008072-05	j5b4fo3uqloe	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5229	jukdp53ivlvr	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 08:48:44.933412-05	2026-12-17 09:47:15.252581-05	5mkh7yfbyohw	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4308	s77t3yltzgum	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 08:53:59.999758-05	2026-11-26 09:52:54.983262-05	w2pdwvxocsyy	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	3866	ihxqndi5n6gx	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-16 10:50:27.4747-05	2026-11-16 11:48:58.320523-05	yq6yskgpx7rg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5129	bxqplwtggbsk	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 07:04:24.099938-05	2026-12-16 08:03:41.419069-05	\N	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5417	epj5mtkjai56	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-19 09:10:37.8551-05	2026-12-19 10:08:50.341757-05	4gj5mmdidsqw	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5418	oanmzsjqhutr	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 09:10:49.046784-05	2026-12-19 10:08:59.180284-05	sgzehdnotan3	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5430	pefyuf5wgiui	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-19 10:55:07.37851-05	2026-12-19 11:53:30.313137-05	oowhv2vxguwa	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5234	p36h6vc6rtka	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 09:47:15.269057-05	2026-12-17 10:46:10.66545-05	jukdp53ivlvr	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5240	znmmlmdujbbj	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 10:19:34.898528-05	2026-12-17 11:19:31.724145-05	vzylw342fauo	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4007	34e4mcyg4c3j	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-18 17:52:05.530436-05	2026-11-19 07:02:33.552624-05	2k74hnhyl7qz	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5333	qwtjzgy62iys	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 11:06:55.956664-05	2026-12-18 12:05:44.597608-05	3dsdbojyyt45	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4862	poin2s252jpx	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 06:54:09.63278-05	2026-12-11 07:52:52.824526-05	kr4itnqgjwzc	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5458	jbeorqxz3wc2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-20 08:01:14.006946-05	2026-12-20 09:00:03.660055-05	sqtlcmqijrar	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5569	j7mlynrlcnvm	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 06:59:16.74398-05	2026-12-22 07:58:05.958185-05	kweu3l62zbvp	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4965	bjkmv6hozoai	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-13 11:51:53.667415-05	2026-12-13 12:50:49.516193-05	obuaioevaewb	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4296	cw3qdrxs7nbm	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 17:44:52.193505-05	2026-11-26 06:56:24.000692-05	r5fvftejnzua	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5304	icym2i7ge5za	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 07:02:35.805654-05	2026-12-18 08:01:27.091264-05	qqol6pfnzlgp	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5468	ziitzeksjmrb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-20 10:57:01.446376-05	2026-12-20 11:55:34.183667-05	q6pyuiudjgve	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5582	hzgezqekqgg5	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 08:58:47.694707-05	2026-12-22 09:57:07.011528-05	mx4khsaanwh7	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4910	2ezhcs6xsxwe	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 16:40:03.664236-05	2026-12-11 17:38:33.809449-05	6dywvhm4s6un	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5318	rx2w5kqdpooe	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 09:02:25.846757-05	2026-12-18 10:00:41.417873-05	4fklbpc6nwzs	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4223	r3ljwfuxivtv	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 12:49:13.350814-05	2026-11-24 13:47:44.503791-05	6eqr7uakqzxs	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4023	lbrpj2vzq744	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 10:56:51.875811-05	2026-11-19 11:55:42.986107-05	t6vpz6q7dswp	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5476	avnsnlwms3sb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-20 13:53:26.248298-05	2026-12-21 06:55:39.972462-05	umwe5jycit6y	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5390	6gopfjtv5im4	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 18:02:44.360647-05	2026-12-19 06:56:59.137059-05	5qslpzpyxfyt	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5183	3nomt4dda7do	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 13:14:33.591729-05	2026-12-16 14:15:07.600181-05	me6q4yxc2bs5	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4032	utxnukgdeeva	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 12:54:39.06467-05	2026-11-19 13:53:35.250782-05	zlrbot2uzxur	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4231	ht7syt4rcv4c	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 14:46:40.508984-05	2026-11-24 15:45:36.416348-05	wbn6durbqjgd	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5490	crvbeiu4eerp	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 08:00:58.8162-05	2026-12-21 08:59:01.909406-05	vc33dbr555qf	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5405	m42wlvw5bkwm	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 07:13:27.390173-05	2026-12-19 08:11:59.26237-05	gxzojr6y5vua	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4036	5vycqpnfjsxz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 13:53:35.271075-05	2026-11-19 14:52:27.094958-05	utxnukgdeeva	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5118	txgpqhykvdsp	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 16:46:45.766206-05	2026-12-15 17:45:31.190825-05	wvqs7bl3tmp5	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4256	jwcaanvi4wko	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 09:53:41.694478-05	2026-11-25 10:52:37.276487-05	5qwjthsnrfkw	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5431	sp22cwwh5424	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 11:07:33.730714-05	2026-12-19 12:06:19.506866-05	el5b4plnmiw7	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4040	no24b26exunb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 14:52:27.101953-05	2026-11-19 15:51:00.287623-05	5vycqpnfjsxz	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5140	qbjr7hpit4di	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-16 08:59:11.979437-05	2026-12-16 09:57:44.73708-05	xmlrau6bu3ml	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5219	ejwdkvzeilt4	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 06:51:13.560809-05	2026-12-17 07:49:57.002494-05	zo7dyx3oqrst	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5504	rk5llt3qglvt	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 10:12:01.214651-05	2026-12-21 11:10:46.265995-05	n2mrbzsnl65w	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5166	lajzdm72mmyb	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 11:04:14.399051-05	2026-12-16 12:07:22.763036-05	v5whcoknvyll	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4044	k7ofabfbmf3x	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 15:51:00.297472-05	2026-11-19 16:49:55.928181-05	no24b26exunb	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5236	xgwr3wnl7iz5	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	f	2026-12-17 10:03:42.892057-05	2026-12-17 10:03:42.892057-05	koioclyxtjtw	eb3c0fa1-d386-4295-99f4-b6f78c1f1eac
00000000-0000-0000-0000-000000000000	4276	3hcyzrwh4kse	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 13:49:07.333124-05	2026-11-25 14:48:04.245461-05	okqmxw54dwyb	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5524	rwy372hkssor	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-21 12:34:45.052695-05	2026-12-21 13:33:35.508393-05	\N	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5530	bkjgr5z6z35q	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 13:30:30.859261-05	2026-12-21 14:37:33.167764-05	d5me2z7w2ocx	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4344	5sg3ueqwiq6i	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 16:44:46.984743-05	2026-11-27 07:04:22.351326-05	wdciiftd6zok	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5241	hjrpq7x6bpih	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 10:20:13.964008-05	2026-12-17 11:19:02.727557-05	pldfepzy5fe7	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4350	qdscaatomj45	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 07:04:22.368759-05	2026-11-27 08:03:04.668707-05	5sg3ueqwiq6i	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5534	wwwlmf45j2sa	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 14:06:51.693685-05	2026-12-21 15:05:23.669152-05	xemcemkrjoox	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4353	sjao7vu5ho43	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 08:03:04.684989-05	2026-11-27 09:01:45.605349-05	qdscaatomj45	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4048	xeveeioinspt	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-19 16:49:55.939783-05	2026-11-20 06:52:37.71369-05	k7ofabfbmf3x	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5249	h3tuno745252	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 11:19:02.746751-05	2026-12-17 12:17:53.044699-05	hjrpq7x6bpih	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5245	jmytluy34xw5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 10:46:10.667071-05	2026-12-17 12:20:34.624775-05	p36h6vc6rtka	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5250	ulyowb3u2amq	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 11:19:31.726856-05	2026-12-17 12:34:43.401919-05	znmmlmdujbbj	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4056	fsnlwz3ktnc5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-20 06:52:37.742479-05	2026-11-20 07:51:33.597019-05	xeveeioinspt	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4060	l2oftzoatxmv	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-20 07:51:33.623582-05	2026-11-20 08:50:26.433675-05	fsnlwz3ktnc5	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4064	gxzedqswemjb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-20 08:50:26.451922-05	2026-11-20 09:49:03.620396-05	l2oftzoatxmv	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4068	4oi37j7a5yst	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-20 09:49:03.641246-05	2026-11-20 10:47:59.769888-05	gxzedqswemjb	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4072	nupfxy2pmtax	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-20 10:47:59.792442-05	2026-11-20 11:46:55.39553-05	4oi37j7a5yst	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4076	up2hfjtguehw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-20 11:46:55.418468-05	2026-11-20 12:45:28.127224-05	nupfxy2pmtax	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5320	bd4cb7u2de3h	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 09:09:28.085158-05	2026-12-18 10:08:23.892521-05	n6crmvq2whtb	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4082	sj6r5pi7v3wq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-20 12:45:28.128822-05	2026-11-21 07:00:39.123899-05	up2hfjtguehw	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4283	3cnzud6nypkn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 14:48:04.271083-05	2026-11-25 15:47:00.237468-05	3hcyzrwh4kse	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5291	prra6swlodln	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-17 16:35:43.159789-05	2026-12-17 17:33:45.989835-05	\N	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4108	aahjrer677ay	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-21 07:00:39.148316-05	2026-11-21 08:00:15.044156-05	sj6r5pi7v3wq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5459	dyy4knit4vea	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-20 08:28:08.710193-05	2026-12-20 09:44:02.816574-05	tyw6dnccac3s	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5570	cnbcogx76lic	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 07:01:09.549614-05	2026-12-22 08:00:04.418202-05	udt2cnzjm4co	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4382	jjyo7l5nl37g	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 15:53:49.499469-05	2026-11-27 16:52:45.721174-05	56xil4hqyi4b	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4304	w2pdwvxocsyy	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 07:55:03.989274-05	2026-11-26 08:53:59.976003-05	6fbrw23lga57	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4112	p6nw37yhmji2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-21 08:00:15.068754-05	2026-11-21 08:58:58.681586-05	aahjrer677ay	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5351	zgulummscl5u	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 13:04:26.237144-05	2026-12-18 14:02:44.35942-05	ge7aresgbxdx	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5469	akrrm63ah3bi	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-20 11:31:55.3795-05	2026-12-20 12:30:47.249782-05	z2rnnqmmpon3	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5292	xqtlnktqts22	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 16:35:45.043508-05	2026-12-18 07:10:21.49833-05	dyjjkdx5snij	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4966	v2pwmovpbuuk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-13 12:50:49.550707-05	2026-12-14 06:57:35.549885-05	bjkmv6hozoai	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4116	axc3awjp6bbn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-21 08:58:58.709306-05	2026-11-21 09:57:28.564754-05	p6nw37yhmji2	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4713	bceg22aa3ia6	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-05 10:48:53.694703-05	2026-12-05 11:47:27.914711-05	mxypzrzfiinq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4238	ius5vyp4iph3	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 16:44:32.526329-05	2026-11-24 17:43:20.215539-05	s2ysikeqoxvp	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5306	4sqppunyfuib	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 07:06:00.631751-05	2026-12-18 08:04:01.907707-05	t234lbmhcrxl	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5366	dkxwvxabbv4e	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 14:52:29.111864-05	2026-12-18 15:50:29.349243-05	7jxtzawxnvx7	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5365	mg5rurtc2ejk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 14:52:14.739308-05	2026-12-18 16:05:17.654818-05	kt7qsmnjmspr	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4899	umemvdjh3foz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 14:42:47.793715-05	2026-12-11 15:41:17.753575-05	phaxxtxxelps	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4519	24dkdfzi4eah	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 13:55:31.505797-05	2026-12-01 14:54:03.131509-05	6w2xu5kp2734	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5491	uy2oh7mx32ii	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 08:02:45.385959-05	2026-12-21 09:09:19.859842-05	2mpbgaecnbii	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4524	rixiqsbvrg7n	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 14:54:03.152851-05	2026-12-01 15:52:59.436875-05	24dkdfzi4eah	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4922	3jmdjny4ik6n	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-12 06:56:46.678202-05	2026-12-12 07:55:31.407551-05	do3z3kcilahb	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4395	sllymklgini6	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 06:54:09.732229-05	2026-11-28 07:52:48.940435-05	zycd2bejcdad	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4933	munjw3qcn44e	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-12 09:53:12.237424-05	2026-12-12 10:51:43.416608-05	ou3lq5z32duj	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5406	3ck5bbxcpduv	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-19 07:55:44.921718-05	2026-12-19 08:54:16.136988-05	m7gyxf6tx6dv	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4120	jzebd5v55sol	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-21 09:57:28.577813-05	2026-11-21 10:55:58.638632-05	axc3awjp6bbn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5498	mdcf73sfsfda	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 09:09:19.879681-05	2026-12-21 10:23:30.171233-05	uy2oh7mx32ii	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4527	wyc3ahre5qej	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 15:52:59.450113-05	2026-12-01 16:51:47.541536-05	rixiqsbvrg7n	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4399	xak2ufe3wbdm	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 07:52:48.968884-05	2026-11-28 08:51:44.694866-05	sllymklgini6	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4331	nbcmxicj5qto	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 13:47:59.265082-05	2026-11-26 14:46:55.468011-05	a23wtwtw2nzg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5227	n2htgomeozr3	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 08:16:55.901127-05	2026-12-17 09:15:56.621187-05	qwrnsyz4ngad	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5432	25zhz6j2onuo	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-19 11:10:17.477146-05	2026-12-19 12:09:31.576738-05	lydqajeow3sz	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5142	u23qescf5hn5	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 09:03:42.377635-05	2026-12-16 10:03:44.332831-05	yw7ic42isp5f	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5443	z562y2yzbaus	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-19 12:51:40.335144-05	2026-12-19 13:49:49.173365-05	ducmxrq3oqiz	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5232	vzylw342fauo	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 09:15:56.636317-05	2026-12-17 10:19:34.885389-05	n2htgomeozr3	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5505	hbqsrbm4yozt	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 10:23:30.19416-05	2026-12-21 11:21:38.319144-05	mdcf73sfsfda	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4126	uufyygp2ign7	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-21 10:55:58.661206-05	2026-11-21 11:54:28.713001-05	jzebd5v55sol	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5511	utctzqlb5bb3	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 10:50:21.947094-05	2026-12-21 11:48:51.853055-05	ghq5beohkw7u	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4356	pnervxp6odem	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 09:01:45.622442-05	2026-11-27 10:00:41.78462-05	sjao7vu5ho43	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4358	7gk5ri2ufcnz	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 10:00:41.81071-05	2026-11-27 10:59:37.490829-05	pnervxp6odem	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5255	eb6pekdodcnw	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 12:17:53.055332-05	2026-12-17 13:16:46.257418-05	h3tuno745252	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4132	xi6ehyvyk4ls	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-21 11:54:28.734765-05	2026-11-21 12:52:58.638743-05	uufyygp2ign7	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5257	h54tpulr2d3f	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 12:34:43.421502-05	2026-12-17 13:54:24.716814-05	ulyowb3u2amq	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4367	uleh6qf7hvb4	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 11:58:33.77724-05	2026-11-27 12:57:24.276269-05	tjibnxg3nny6	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4138	5hwdztyo4o6a	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-21 12:52:58.664123-05	2026-11-21 13:51:28.546267-05	xi6ehyvyk4ls	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4143	frgwy2ghxxz2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-21 13:51:28.564814-05	2026-11-23 06:58:45.688412-05	5hwdztyo4o6a	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4149	m3ix34afgaqx	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 06:58:45.718327-05	2026-11-23 07:57:23.060719-05	frgwy2ghxxz2	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5321	zwdmdze6xdnx	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 09:18:47.392626-05	2026-12-18 10:38:22.800524-05	qlofgr2xfh2q	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4185	y32tpcsesby2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 16:46:18.393272-05	2026-11-24 06:56:03.79173-05	aror5fxbnw2t	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4152	4cl4yk2ubwlp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 07:57:23.086426-05	2026-11-23 08:55:54.928196-05	m3ix34afgaqx	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4374	2lbxglmkx2qt	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 13:56:00.627726-05	2026-11-27 14:54:53.611883-05	s5yoqoxrkq7n	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4197	p7todrxirobn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 07:54:41.425051-05	2026-11-24 08:53:34.45721-05	uj7sob72nzjq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4291	r5fvftejnzua	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 16:45:56.244616-05	2026-11-25 17:44:52.174986-05	7yykh4v63qkk	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5047	irty6zw3c56f	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 07:00:40.189996-05	2026-12-15 07:59:20.751842-05	bkd2wqujenh7	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4205	6nipqm7m5fyq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 09:52:30.480786-05	2026-11-24 10:51:26.255629-05	awagyotabvgi	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5335	6fxzx7mkf6nk	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 11:38:45.09281-05	2026-12-18 12:37:01.752993-05	ygolirssrixd	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4155	wijcmsxuazbm	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 08:55:54.952572-05	2026-11-23 09:54:30.028895-05	4cl4yk2ubwlp	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4219	6eqr7uakqzxs	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 11:50:17.382425-05	2026-11-24 12:49:13.314634-05	7wfx2pdxgae2	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4227	wbn6durbqjgd	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-24 13:47:44.526048-05	2026-11-24 14:46:40.483259-05	r3ljwfuxivtv	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4978	kblerlzdgswc	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 08:55:25.096822-05	2026-12-14 09:54:03.499896-05	wvf3a4pi6rld	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4159	akmlavc7y5by	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 09:54:30.051327-05	2026-11-23 10:53:02.970122-05	wijcmsxuazbm	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5571	pz5myspxczdj	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 07:06:02.268024-05	2026-12-22 08:11:17.65961-05	twaqffkuhwij	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4386	qhzy4ui7cggn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 16:52:45.730709-05	2026-11-27 17:51:38.488801-05	jjyo7l5nl37g	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5060	jmxyaht25mhj	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 08:57:51.09545-05	2026-12-15 09:55:55.839623-05	oqbpq6gas4vn	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4162	uyxx5svg65jn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 10:53:02.997688-05	2026-11-23 11:51:58.887423-05	akmlavc7y5by	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4245	xtibe64acz5w	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 06:57:07.872343-05	2026-11-25 07:55:49.536388-05	rhjzmkwcor67	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4830	x4f3jkqivp7q	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-10 10:38:35.485654-05	2026-12-10 11:37:08.416267-05	\N	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4251	5qwjthsnrfkw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-25 08:54:45.356274-05	2026-11-25 09:53:41.674859-05	rk3kyti7pjfk	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5293	unkfgnaidugj	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 16:44:41.790497-05	2026-12-18 07:12:05.809385-05	wfljiktszpjo	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4316	sdwqketeycrf	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 10:51:51.135758-05	2026-11-26 11:50:29.173569-05	aj7x36ctjjkg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4166	rlmmt7oyqzpp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 11:51:58.908028-05	2026-11-23 12:50:49.679887-05	uyxx5svg65jn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5307	5syugmdv5azo	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 07:10:21.504441-05	2026-12-18 08:17:58.780426-05	xqtlnktqts22	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4506	pa7fn2pfmb33	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 10:58:55.446827-05	2026-12-01 11:57:48.43246-05	qlvk423xbjfq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4320	hbj4hqscu3ok	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 11:50:29.190071-05	2026-11-26 12:49:24.910494-05	sdwqketeycrf	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5073	jgcgwdo2fic5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 10:54:49.001063-05	2026-12-15 11:53:19.574942-05	oxcz6fageott	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5011	6h3uqufibu35	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-14 13:22:39.227201-05	2026-12-14 14:21:30.401176-05	njg2esn4ryby	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4390	zycd2bejcdad	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 17:51:38.501677-05	2026-11-28 06:54:09.699155-05	qhzy4ui7cggn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4169	dsb3yklkqrwc	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 12:50:49.688909-05	2026-11-23 13:49:44.569493-05	rlmmt7oyqzpp	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5196	rzlzyaeipzq3	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 15:05:22.406777-05	2026-12-16 16:03:54.729535-05	t4jh3kvibf7j	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5087	kpwj6c5dc65x	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 12:51:50.043023-05	2026-12-15 13:50:10.41234-05	ge54fzu3cn7y	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5749	javq5mdohs5x	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-24 06:55:00.412688-05	2026-12-24 07:53:42.617253-05	lz7ybksbpp47	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4326	a23wtwtw2nzg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 12:49:24.930161-05	2026-11-26 13:47:59.239267-05	hbj4hqscu3ok	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5099	nnrtujeay4e3	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 14:07:25.101667-05	2026-12-15 15:06:19.469528-05	svfsuuwaxihx	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5591	awvnvf7apsoh	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 10:18:45.031691-05	2026-12-22 11:27:56.670849-05	u5xyrhf5np2o	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4173	mdjx77mpziwq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 13:49:44.581395-05	2026-11-23 14:48:40.382664-05	dsb3yklkqrwc	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5034	tydldn6jl6i5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-14 16:42:12.922322-05	2026-12-14 17:40:48.360433-05	ra7wn5wobpg6	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4335	7hqlevwkggou	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 14:46:55.489883-05	2026-11-26 15:45:51.110066-05	nbcmxicj5qto	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5120	op2zy27comcs	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 17:03:41.450107-05	2026-12-16 07:01:29.95068-05	i3t3wqetgtmk	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4177	3s6ghjyp3j5o	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 14:48:40.403516-05	2026-11-23 15:47:22.430552-05	mdjx77mpziwq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5132	fpkrnjcrqd7e	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 07:43:32.941297-05	2026-12-16 08:42:03.775341-05	jdi32hwswlaw	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4338	wdciiftd6zok	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-26 15:45:51.137695-05	2026-11-26 16:44:46.95889-05	7hqlevwkggou	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5407	tuvz3whqlenn	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-19 08:00:40.30613-05	2026-12-19 08:58:40.606956-05	vszmlirsh6qp	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5156	a2pxuhwmu7ss	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 10:39:28.490988-05	2026-12-16 12:09:04.718944-05	25ro46nmk4vv	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4181	aror5fxbnw2t	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-23 15:47:22.457436-05	2026-11-23 16:46:18.372833-05	3s6ghjyp3j5o	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4364	tjibnxg3nny6	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 10:59:37.504122-05	2026-11-27 11:58:33.77036-05	7gk5ri2ufcnz	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4370	s5yoqoxrkq7n	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-27 12:57:24.28959-05	2026-11-27 13:56:00.603085-05	uleh6qf7hvb4	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4703	cvnivewrybeq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-05 07:53:23.793063-05	2026-12-05 08:51:53.690612-05	v4p5zb2priif	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4502	qlvk423xbjfq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 09:59:59.431805-05	2026-12-01 10:58:55.437232-05	b24srnwxcse4	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4706	2waajparqyeo	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-05 08:51:53.70352-05	2026-12-05 09:50:23.744291-05	cvnivewrybeq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4617	a7xbfwrpr3bk	8bbca1aa-28de-4bb4-a84f-b963f29eadfd	f	2026-12-03 13:02:33.031354-05	2026-12-03 13:02:33.031354-05	7nzigd7qz5ym	cf8bdcca-9f5a-4505-9372-8a006600c12e
00000000-0000-0000-0000-000000000000	4511	btdghln3ceye	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 11:57:48.44312-05	2026-12-01 12:56:43.652034-05	pa7fn2pfmb33	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4402	wc4dfn5htqsi	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 08:51:44.71575-05	2026-11-28 09:50:40.689014-05	xak2ufe3wbdm	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5461	2qqcwbcqpmmu	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-20 09:00:03.677609-05	2026-12-20 09:58:33.812213-05	jbeorqxz3wc2	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5573	z2ztx4lu2xbs	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 07:08:42.377931-05	2026-12-22 08:07:36.368131-05	luianz2igixi	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4866	2bf5a2ssmhsl	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 07:52:52.850059-05	2026-12-11 08:51:22.607218-05	poin2s252jpx	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5470	j5lvlktpebrn	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-20 11:43:47.14281-05	2026-12-20 12:42:59.424646-05	b555uanv2wm5	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5353	gai3ix2jhrcq	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 13:37:54.619109-05	2026-12-18 14:41:56.872382-05	z4enyjjswzz5	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5308	f5qf7i3ohdr5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 07:12:05.822666-05	2026-12-18 08:10:54.99274-05	unkfgnaidugj	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5584	mqn2minctdmx	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 09:06:17.114523-05	2026-12-22 10:05:07.855318-05	q47mknmeomsy	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4968	4y2elixnjpo3	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 06:57:35.581758-05	2026-12-14 07:56:29.41572-05	v2pwmovpbuuk	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5369	g24cv4mnelun	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 15:01:21.622341-05	2026-12-18 16:00:11.39375-05	p6i5jd6ueaza	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4406	3bv3doz7mnwn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 09:50:40.719681-05	2026-11-28 10:49:36.524911-05	wc4dfn5htqsi	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4889	d5pminub4rrq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 12:45:39.606532-05	2026-12-11 13:44:10.034054-05	jj5nfl37vh67	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5485	vc33dbr555qf	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 06:52:03.507412-05	2026-12-21 08:00:58.806222-05	vjelgnbdab5s	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4531	jjgydjkkoela	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 16:51:47.550172-05	2026-12-02 06:56:27.872414-05	wyc3ahre5qej	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4535	jq36qddky37g	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 06:56:27.906914-05	2026-12-02 07:55:08.212916-05	jjgydjkkoela	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4990	t3vmjtpm3ahp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 10:52:33.528535-05	2026-12-14 11:51:04.382898-05	wa6yo5szxung	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4537	2sad3jkrp7pg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 07:55:08.227799-05	2026-12-02 08:53:54.159763-05	jq36qddky37g	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5381	6nvgpsfuei3l	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 16:48:38.349885-05	2026-12-19 07:02:40.349146-05	fl5zepghjpuj	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4414	sfhnxkybs4u4	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 10:49:36.548023-05	2026-11-28 11:48:08.632137-05	3bv3doz7mnwn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5597	pvu7azifbbat	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 11:03:47.711707-05	2026-12-22 12:02:18.364433-05	o4jsek63twvp	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5409	4gj5mmdidsqw	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-19 08:05:27.012967-05	2026-12-19 09:10:37.837999-05	3yyca2wvafpi	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5602	lcvklcknichz	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 11:53:27.675126-05	2026-12-22 12:51:27.363261-05	bmetdthwngxm	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5499	n2mrbzsnl65w	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 09:11:11.97736-05	2026-12-21 10:12:01.19534-05	n4jv7c6fsa5v	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4545	iktkwmjbgufx	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 09:52:47.133369-05	2026-12-02 10:51:32.062877-05	d5rbdtgatgr5	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5023	34xxtgi5m6i6	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 15:05:34.689784-05	2026-12-14 16:04:27.47826-05	gigzynsxxyqn	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4419	r4u2ywk4zpkk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 11:48:08.655708-05	2026-11-28 12:47:04.643388-05	sfhnxkybs4u4	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5444	pgo4pvucibyb	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 13:04:59.84125-05	2026-12-19 14:03:36.432904-05	7x3mko6vvrdl	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4551	u5qb34ykw4wy	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 10:51:32.074331-05	2026-12-02 11:50:28.449912-05	iktkwmjbgufx	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4424	74tuzr74hxkn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 12:47:04.665833-05	2026-11-28 13:46:00.60319-05	r4u2ywk4zpkk	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4561	goutl5xg5rid	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 12:49:01.19588-05	2026-12-02 13:47:54.299246-05	ds6bqnnl4jns	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4429	hhnhnroxvaqt	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 13:46:00.635707-05	2026-11-28 14:44:56.63223-05	74tuzr74hxkn	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4434	lztxvakv54ji	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-28 14:44:56.651959-05	2026-11-29 07:51:02.767393-05	hhnhnroxvaqt	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4437	jbe3jjdqwfhe	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-29 07:51:02.799641-05	2026-11-29 08:49:43.606181-05	lztxvakv54ji	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4438	ihgfl4wu6rll	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-29 08:49:43.636451-05	2026-11-29 09:48:39.732077-05	jbe3jjdqwfhe	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4439	mi4trj6frlhk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-29 09:48:39.761743-05	2026-11-29 10:47:10.637202-05	ihgfl4wu6rll	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4440	rz62a4ttnqul	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-29 10:47:10.666273-05	2026-11-29 11:46:06.466418-05	mi4trj6frlhk	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4441	wv5fxvanxpnw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-29 11:46:06.485302-05	2026-11-29 12:45:02.661937-05	rz62a4ttnqul	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4442	xvzqi35q272s	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-29 12:45:02.687544-05	2026-11-30 06:58:21.249499-05	wv5fxvanxpnw	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4460	skyre457uqrg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-30 06:58:21.285627-05	2026-11-30 07:57:03.521565-05	xvzqi35q272s	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4463	arclqdwo6mdw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-30 07:57:03.548383-05	2026-11-30 08:55:33.536175-05	skyre457uqrg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4465	hwbj74srgpey	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-30 08:55:33.557824-05	2026-11-30 09:54:03.519644-05	arclqdwo6mdw	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4468	dk4dhrso4zrf	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-30 09:54:03.541507-05	2026-11-30 10:52:33.624318-05	hwbj74srgpey	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4471	xoe3kxxfbdkx	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-30 10:52:33.650503-05	2026-11-30 11:51:03.449273-05	dk4dhrso4zrf	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4474	rb2cievsdth2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-11-30 11:51:03.468301-05	2026-12-01 07:03:25.282138-05	xoe3kxxfbdkx	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5323	zy5q726fpi65	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 09:58:52.97341-05	2026-12-18 10:57:22.988152-05	tw7sjp4kt2vr	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4490	q2fqrhni3fpn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 07:03:25.312755-05	2026-12-01 08:02:07.256693-05	rb2cievsdth2	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4844	kr4itnqgjwzc	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-10 12:36:04.266392-05	2026-12-11 06:54:09.603958-05	akjsacgd3lc5	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4947	4htma4mhnso5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-12 12:49:10.43789-05	2026-12-12 13:48:06.502005-05	nqc5tjy335mo	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4597	roqzflcxrjvu	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 09:55:37.780975-05	2026-12-03 10:54:33.090441-05	wavafciqkzwa	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5445	tyw6dnccac3s	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-19 13:12:02.889694-05	2026-12-20 08:28:08.689719-05	6xxxwfgf5gza	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5460	trkoozdu5rn7	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-20 08:36:49.856625-05	2026-12-20 09:34:53.631941-05	4buxusjbjgwx	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4879	a3gkmvg7g465	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 10:48:38.968819-05	2026-12-11 11:47:08.675736-05	irnlrxfj536n	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5728	oipuy4iyivef	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 16:38:21.529762-05	2026-12-23 17:37:00.468294-05	u7yiommeuiok	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	4610	ykzlw7xphqqm	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 11:53:06.861339-05	2026-12-03 12:51:36.774055-05	22euq5ithc75	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5462	dsflcukfmrgv	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-20 09:34:53.655134-05	2026-12-20 10:33:10.994127-05	trkoozdu5rn7	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5574	l3ir5jf6p7dd	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-22 07:44:51.86287-05	2026-12-22 08:43:25.322999-05	j555dciiplck	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	4614	lxf6f7kofqpk	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 12:51:36.799923-05	2026-12-03 14:18:55.999405-05	ykzlw7xphqqm	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5337	sl6ugzpsnpev	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 11:56:18.801447-05	2026-12-18 12:54:49.013687-05	xno7i5fivkuw	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5062	e7lbmck3fuxd	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 09:10:50.326587-05	2026-12-15 10:12:41.410385-05	53mhqwbbox3y	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4515	6w2xu5kp2734	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-01 12:56:43.659961-05	2026-12-01 13:55:31.489725-05	btdghln3ceye	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5338	mqraj73vrvhu	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 11:56:49.254003-05	2026-12-18 12:55:16.388118-05	lh7w3ci2m4pq	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4624	7dtx3uz3lfg6	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 14:18:56.016387-05	2026-12-03 15:17:51.814578-05	lxf6f7kofqpk	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5197	la3oy4typ2el	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-16 15:25:36.258763-05	2026-12-16 16:35:11.054715-05	jl57ofoqxlfg	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5471	l6jzyc5jtde6	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-20 11:55:34.201883-05	2026-12-20 12:54:30.241386-05	ziitzeksjmrb	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4629	onejirspb3eb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 15:17:51.833811-05	2026-12-03 16:16:21.907549-05	7dtx3uz3lfg6	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4925	nxorihjfybyw	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-12 07:55:31.424671-05	2026-12-12 08:54:27.411786-05	3jmdjny4ik6n	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4635	nkg5vexngb53	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 16:16:21.932293-05	2026-12-03 17:14:51.881361-05	onejirspb3eb	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4640	dybprukjqgxu	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 17:14:51.892775-05	2026-12-04 07:03:00.383686-05	nkg5vexngb53	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5486	vjmygyj5qe5c	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 06:55:39.98186-05	2026-12-21 07:54:26.435321-05	avnsnlwms3sb	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4644	o22gj7ohwoa2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 07:03:00.410088-05	2026-12-04 08:01:45.224021-05	dybprukjqgxu	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5013	gigzynsxxyqn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 13:47:41.307527-05	2026-12-14 15:05:34.679709-05	2wtobiunutwf	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5076	vaaoecllxbyf	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 11:11:12.877659-05	2026-12-15 12:09:57.758492-05	l5pgruqehoog	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5221	qwrnsyz4ngad	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 06:59:17.07683-05	2026-12-17 08:16:55.881035-05	wfemmams5zrs	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5493	n4jv7c6fsa5v	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 08:12:33.476736-05	2026-12-21 09:11:11.961973-05	vgjkatnb7aro	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5382	j5b4fo3uqloe	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-18 16:55:58.107031-05	2026-12-19 07:01:38.005954-05	6tvzkzfkr52d	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5410	sgzehdnotan3	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 08:11:59.279654-05	2026-12-19 09:10:49.039856-05	m42wlvw5bkwm	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4542	d5rbdtgatgr5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 08:53:54.190547-05	2026-12-02 09:52:47.119969-05	2sad3jkrp7pg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5036	b7kdqcfeigyi	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-14 17:02:31.050649-05	2026-12-15 07:13:07.782069-05	lctxs7z6ewa7	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5111	wvqs7bl3tmp5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-15 15:47:49.619663-05	2026-12-15 16:46:45.746887-05	vc7b4achrlwn	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5500	ghq5beohkw7u	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 09:51:51.826252-05	2026-12-21 10:50:21.918695-05	p2xmlhv4kwux	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5089	m4vm3ry7vkil	475b92c2-0bff-4f63-9a30-70298ce17293	t	2026-12-15 13:04:48.278865-05	2026-12-16 09:55:37.91564-05	\N	ba978ab3-d7c3-4730-867f-ad8d1b738013
00000000-0000-0000-0000-000000000000	5512	c4i3crwhnrfy	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 10:55:32.734746-05	2026-12-21 11:53:41.849094-05	2pdfubw7tatu	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5144	25ro46nmk4vv	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 09:40:39.059783-05	2026-12-16 10:39:28.483094-05	qt3kp5zuwko5	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5157	rxp6g4xmsub7	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	f	2026-12-16 10:40:39.237661-05	2026-12-16 10:40:39.237661-05	\N	4eaf9458-1baf-40d7-b192-de4484a9777d
00000000-0000-0000-0000-000000000000	5519	mq62losslden	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 11:48:51.868007-05	2026-12-21 12:47:34.119826-05	utctzqlb5bb3	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4556	ds6bqnnl4jns	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 11:50:28.480802-05	2026-12-02 12:49:01.177774-05	u5qb34ykw4wy	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4566	4q7sq6cjar4p	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 13:47:54.322579-05	2026-12-02 14:46:50.29774-05	goutl5xg5rid	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4568	dx62lpqjbmiq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 14:46:50.315284-05	2026-12-02 15:45:38.226642-05	4q7sq6cjar4p	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4575	upvtxcplxr2d	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 15:45:38.251035-05	2026-12-02 16:44:22.32491-05	dx62lpqjbmiq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4579	xwtgemmgsjyt	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 16:44:22.353734-05	2026-12-02 17:43:18.247211-05	upvtxcplxr2d	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4583	rpf44udftxpm	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-02 17:43:18.273067-05	2026-12-03 06:59:35.346309-05	xwtgemmgsjyt	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4585	pqgdqvljcptm	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 06:59:35.381641-05	2026-12-03 07:58:20.762517-05	rpf44udftxpm	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4589	cq2izpwt6vwd	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 07:58:20.775797-05	2026-12-03 08:56:50.850126-05	pqgdqvljcptm	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4593	wavafciqkzwa	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-03 08:56:50.873525-05	2026-12-03 09:55:37.77616-05	cq2izpwt6vwd	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4695	dskf5ybf56eg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 16:51:16.141309-05	2026-12-04 17:50:12.395682-05	s5mnc5t75fzp	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5051	mzukpp3gdvgo	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-15 07:13:07.791339-05	2026-12-15 08:11:57.436696-05	b7kdqcfeigyi	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5324	2rtzkkk4briq	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 10:00:41.432224-05	2026-12-18 10:58:49.425018-05	rx2w5kqdpooe	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5560	udt2cnzjm4co	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 17:43:37.767536-05	2026-12-22 07:01:09.540621-05	x3rh2yw3mmbm	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5463	snvtd3fk2ohs	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-20 09:44:02.827831-05	2026-12-20 10:45:10.359063-05	dyy4knit4vea	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5340	ge7aresgbxdx	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 12:05:44.623867-05	2026-12-18 13:04:26.214108-05	qwtjzgy62iys	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5189	t4jh3kvibf7j	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 14:06:52.170835-05	2026-12-16 15:05:22.390839-05	6tlvzpi7xudl	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4649	tnfpyq5qensg	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 08:01:45.253936-05	2026-12-04 09:00:23.830306-05	o22gj7ohwoa2	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5310	q7nvfkqlvw3j	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 08:01:27.114899-05	2026-12-18 09:00:22.87974-05	icym2i7ge5za	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5472	qppquokctaci	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-20 12:30:47.262667-05	2026-12-20 13:29:34.128051-05	akrrm63ah3bi	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5575	u52nwczba2jl	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 07:58:05.987393-05	2026-12-22 08:56:36.678763-05	j7mlynrlcnvm	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4915	do3z3kcilahb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-11 17:38:33.828977-05	2026-12-12 06:56:46.654433-05	2ezhcs6xsxwe	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5735	iflc7oz76yep	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 17:37:00.498669-05	2026-12-23 18:35:55.512795-05	oipuy4iyivef	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5585	u5xyrhf5np2o	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 09:17:04.129661-05	2026-12-22 10:18:44.999136-05	bdrxqhnji3ly	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5356	kt7qsmnjmspr	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-18 13:53:44.757359-05	2026-12-18 14:52:14.717938-05	wtvwoe3c65su	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4653	vymybobhkdho	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 09:00:23.85536-05	2026-12-04 09:59:19.24627-05	tnfpyq5qensg	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5357	7jxtzawxnvx7	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 13:54:10.091959-05	2026-12-18 14:52:29.109128-05	drtzrqu5ysvz	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5487	2mpbgaecnbii	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 07:01:07.889023-05	2026-12-21 08:02:45.376349-05	ogxrs5a55vzq	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	4937	5va65bfr4os7	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-12 10:51:43.441201-05	2026-12-12 11:50:39.406279-05	munjw3qcn44e	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5494	p2xmlhv4kwux	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 08:53:21.965548-05	2026-12-21 09:51:51.800989-05	2id6seom3awy	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5593	vkvnejzndrwj	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-22 10:40:06.51724-05	2026-12-22 11:38:42.800218-05	sjvbqjhhmhwo	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5026	ra7wn5wobpg6	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-14 15:20:24.359029-05	2026-12-14 16:42:12.912951-05	mzsdrawu3kyq	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5207	koxumau4fle5	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-16 17:02:48.036003-05	2026-12-17 07:13:36.083358-05	xap4ozvfiecl	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	4657	cbgjxzdt5wes	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 09:59:19.269044-05	2026-12-04 10:58:15.173061-05	vymybobhkdho	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5423	oowhv2vxguwa	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-19 09:56:44.881868-05	2026-12-19 10:55:07.362043-05	dyj3e5l7a3j7	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5501	2pdfubw7tatu	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 09:57:19.352978-05	2026-12-21 10:55:32.705305-05	yszatz7fwvgf	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5599	2mm2dounidki	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 11:27:56.699653-05	2026-12-22 12:26:46.579837-05	awvnvf7apsoh	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5134	xmlrau6bu3ml	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-16 08:00:16.898358-05	2026-12-16 08:59:11.97412-05	356mfv3mveq2	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5228	3nqaxekqxskq	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 08:23:08.194631-05	2026-12-17 09:21:59.794237-05	yjgkorvgcyzk	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5158	e5qyo6oqmcsx	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	f	2026-12-16 10:42:31.161342-05	2026-12-16 10:42:31.161342-05	\N	c271be0d-b042-47e9-932c-f3bb581eb890
00000000-0000-0000-0000-000000000000	5146	4psvogr7bc5b	475b92c2-0bff-4f63-9a30-70298ce17293	t	2026-12-16 09:55:37.922305-05	2026-12-16 10:54:17.310508-05	m4vm3ry7vkil	ba978ab3-d7c3-4730-867f-ad8d1b738013
00000000-0000-0000-0000-000000000000	5514	xwkipycqrojy	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 11:10:46.283481-05	2026-12-21 12:09:24.792539-05	rk5llt3qglvt	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5159	koioclyxtjtw	5ac2d7dc-62c5-4839-bebb-5fca5947ec26	t	2026-12-16 10:42:43.90855-05	2026-12-17 10:03:42.876926-05	\N	eb3c0fa1-d386-4295-99f4-b6f78c1f1eac
00000000-0000-0000-0000-000000000000	5607	w7a7rloqyhay	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 12:50:38.008346-05	2026-12-22 13:49:25.656337-05	lioy7ws6l77g	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4664	zrwzbqolnhwd	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 10:58:15.20101-05	2026-12-04 11:57:11.021494-05	cbgjxzdt5wes	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5520	pc44w3vzrs6u	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 11:53:41.877919-05	2026-12-21 12:51:48.122529-05	c4i3crwhnrfy	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5233	pldfepzy5fe7	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 09:21:59.817771-05	2026-12-17 10:20:13.953235-05	3nqaxekqxskq	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5608	zritska3zjbn	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 12:51:27.370418-05	2026-12-22 13:49:39.823173-05	lcvklcknichz	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5605	asnghfqvnpvx	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 12:26:46.602039-05	2026-12-22 14:08:37.779437-05	2mm2dounidki	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5531	cmiovqictnam	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-21 13:33:35.542929-05	2026-12-21 14:32:25.084541-05	rwy372hkssor	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5539	ogjo44z3pt6r	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 14:48:12.711181-05	2026-12-21 15:46:38.434949-05	xfxbm7qc4qdn	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4673	liw65pvygn2n	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 11:57:11.027679-05	2026-12-04 12:55:49.903258-05	zrwzbqolnhwd	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5546	cpzu3zpxh6uz	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-21 15:38:30.533513-05	2026-12-21 16:41:10.120626-05	7dqaefdcgqkk	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5526	eitc3ybrf2n3	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-21 12:47:34.127934-05	2026-12-21 17:13:18.901839-05	mq62losslden	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5256	fhpgrxjzn6nt	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 12:20:34.633711-05	2026-12-17 13:19:05.042726-05	jmytluy34xw5	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	4679	43f3jgbilast	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 12:55:49.914047-05	2026-12-04 13:54:46.094418-05	liw65pvygn2n	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5554	x3rh2yw3mmbm	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 16:45:02.922293-05	2026-12-21 17:43:37.737405-05	fixfi32ozqkm	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	4684	r2fjh2rrmrev	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 13:54:46.107104-05	2026-12-04 14:53:38.082807-05	43f3jgbilast	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4688	eziofqqponhq	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 14:53:38.096865-05	2026-12-04 15:52:34.190545-05	r2fjh2rrmrev	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	4691	s5mnc5t75fzp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-04 15:52:34.201938-05	2026-12-04 16:51:16.129215-05	eziofqqponhq	28bc3c2c-9036-4a3d-9ada-814d18baf534
00000000-0000-0000-0000-000000000000	5275	w23g7rze7sld	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 14:18:01.669719-05	2026-12-17 15:16:57.227571-05	6jxokq2pnhmn	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5277	a2nck7nolzpq	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 14:27:49.533731-05	2026-12-17 15:45:54.412016-05	uc5i7k5zcg2n	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5280	dyjjkdx5snij	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 15:10:00.285543-05	2026-12-17 16:35:45.037647-05	72j4agivword	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5563	luianz2igixi	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 18:01:10.711695-05	2026-12-22 07:08:42.364787-05	p4j7mpdznai3	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5559	j555dciiplck	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-21 17:27:54.431377-05	2026-12-22 07:44:51.844968-05	qpqo3gjmzlzt	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5311	4fklbpc6nwzs	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-18 08:04:01.918909-05	2026-12-18 09:02:25.831769-05	4sqppunyfuib	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5473	ogxrs5a55vzq	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-20 12:42:59.454266-05	2026-12-21 07:01:07.877005-05	j5lvlktpebrn	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5576	mx4khsaanwh7	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 08:00:04.427142-05	2026-12-22 08:58:47.685449-05	cnbcogx76lic	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5488	vgjkatnb7aro	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 07:14:06.03665-05	2026-12-21 08:12:33.448205-05	vxpzrl3bec5p	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5586	sjvbqjhhmhwo	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-22 09:41:26.325815-05	2026-12-22 10:40:06.491246-05	y2eo3eye2ju2	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5269	6jxokq2pnhmn	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-17 13:19:05.052589-05	2026-12-17 14:18:01.655642-05	fhpgrxjzn6nt	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5384	xc4btlycxhs2	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-18 16:59:04.336092-05	2026-12-18 17:57:34.008858-05	fvbi33lpfnk5	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5495	yszatz7fwvgf	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 08:59:01.919722-05	2026-12-21 09:57:19.336229-05	crvbeiu4eerp	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5268	uc5i7k5zcg2n	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-17 13:16:46.272806-05	2026-12-17 14:27:49.51299-05	eb6pekdodcnw	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5736	lz7ybksbpp47	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 17:44:08.64538-05	2026-12-24 06:55:00.387889-05	ncfyg6frujgj	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5594	jqjzf7wyntbp	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 10:53:36.553524-05	2026-12-22 11:52:06.506747-05	d3tbtddtbveq	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5425	el5b4plnmiw7	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-19 10:08:59.185265-05	2026-12-19 11:07:33.707523-05	oanmzsjqhutr	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5272	72j4agivword	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-17 13:54:24.744146-05	2026-12-17 15:10:00.265468-05	h54tpulr2d3f	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5424	lydqajeow3sz	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-19 10:08:50.36565-05	2026-12-19 11:10:17.462374-05	epj5mtkjai56	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5600	rxnyniz6fwy2	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-22 11:38:42.815005-05	2026-12-22 12:37:13.382259-05	vkvnejzndrwj	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5436	ducmxrq3oqiz	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-19 11:53:30.324352-05	2026-12-19 12:51:40.319313-05	pefyuf5wgiui	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5746	2f7snaizstp7	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 21:31:25.518191-05	2026-12-24 07:28:02.304559-05	xjx7mis2ywp7	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5604	dfy6ltzngpdl	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 12:02:18.398971-05	2026-12-22 13:00:58.46305-05	pvu7azifbbat	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5522	gg73qjqvf4ds	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 12:09:24.808153-05	2026-12-21 13:08:07.058273-05	xwkipycqrojy	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5750	mdxoqks36dnt	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-24 06:59:23.958735-05	2026-12-24 08:00:53.356706-05	zyphw4jxwu2p	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5527	o6psl3qw4vip	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 12:51:48.134814-05	2026-12-21 13:50:05.792486-05	pc44w3vzrs6u	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5606	yhovgnrw3pjs	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-22 12:37:13.403021-05	2026-12-22 13:35:24.366836-05	rxnyniz6fwy2	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5753	77vu4cmecqag	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-24 07:05:11.543178-05	2026-12-24 08:03:49.191424-05	7rouhnaziamn	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5536	f7fl34o74lff	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-21 14:32:25.121117-05	2026-12-21 15:31:05.758389-05	cmiovqictnam	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5759	f6vjbpqm2ltn	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-24 08:03:49.214573-05	2026-12-24 09:02:37.436583-05	77vu4cmecqag	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5765	hznagkzv53xd	3e302adc-084e-42d7-8d6e-896c534f0253	f	2026-12-24 09:05:32.945013-05	2026-12-24 09:05:32.945013-05	dteoyiyvcuvy	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5541	ejicahoi6moj	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 15:05:23.676268-05	2026-12-21 16:03:59.460076-05	wwwlmf45j2sa	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5611	otqp3t6s54rg	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 13:00:58.479715-05	2026-12-22 13:59:51.538544-05	dfy6ltzngpdl	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5547	fixfi32ozqkm	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-21 15:46:38.455666-05	2026-12-21 16:45:02.895094-05	ogjo44z3pt6r	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5552	qpqo3gjmzlzt	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-21 16:29:52.797652-05	2026-12-21 17:27:54.411951-05	ncu4qfm3gkbp	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5555	p4j7mpdznai3	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-21 17:02:37.618135-05	2026-12-21 18:01:10.681529-05	iqncrocog6fz	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5612	kroxmhuoovmb	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-22 13:35:24.397075-05	2026-12-22 14:34:00.133274-05	yhovgnrw3pjs	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5615	ouq2aqhlgmvn	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 13:49:39.823635-05	2026-12-22 14:48:06.15362-05	zritska3zjbn	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5614	mzqnsxqxc6r2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 13:49:25.682396-05	2026-12-22 14:48:20.868512-05	w7a7rloqyhay	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5617	od25rbsptfgg	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 13:59:51.5434-05	2026-12-22 14:58:26.491749-05	otqp3t6s54rg	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5618	hnvywhoqpyoe	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 14:08:37.815682-05	2026-12-22 15:07:05.099469-05	asnghfqvnpvx	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5621	lwu75gghcawv	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 14:48:06.179837-05	2026-12-22 15:46:36.140707-05	ouq2aqhlgmvn	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5622	cbnbslyevwx5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 14:48:20.871516-05	2026-12-22 15:46:50.289856-05	mzqnsxqxc6r2	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5624	m2x5e5l52jaw	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 14:58:26.495581-05	2026-12-22 15:57:17.278538-05	od25rbsptfgg	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5629	6hi2ueezoimt	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 15:07:05.117207-05	2026-12-22 16:30:50.191363-05	hnvywhoqpyoe	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5630	ciw63ytgvzmf	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 15:46:36.162745-05	2026-12-22 16:44:41.617016-05	lwu75gghcawv	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5631	f4ua5xsgsldb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 15:46:50.291634-05	2026-12-22 16:45:38.82339-05	cbnbslyevwx5	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5619	u6azy5jgjx4l	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-22 14:34:00.160427-05	2026-12-23 10:12:47.005394-05	kroxmhuoovmb	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5693	zyphw4jxwu2p	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-23 12:32:03.399269-05	2026-12-24 06:59:23.9459-05	kkfm4gudnsn6	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5737	tobcxzikyun7	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 17:53:36.204646-05	2026-12-24 07:01:00.176913-05	dlrlpggz4zf4	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5633	jhe43enky2yz	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 15:57:17.286824-05	2026-12-22 16:55:47.005766-05	m2x5e5l52jaw	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5652	7rouhnaziamn	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-23 07:08:54.384087-05	2026-12-24 07:05:11.527508-05	efrw7r6d5ql7	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5751	ua4yin7jfpuj	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-24 07:01:00.183003-05	2026-12-24 07:59:12.12379-05	tobcxzikyun7	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5637	tsyx3k5yszuj	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 16:45:38.830373-05	2026-12-22 17:44:11.63193-05	f4ua5xsgsldb	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5757	gxvqrjxsyrh7	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-24 07:59:12.142997-05	2026-12-24 08:57:12.330942-05	ua4yin7jfpuj	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5639	7tcjzebxvs7f	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 16:55:47.00884-05	2026-12-22 17:54:17.104101-05	jhe43enky2yz	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5763	t2dxsub4zz5e	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-24 08:57:12.353043-05	2026-12-24 09:55:26.93377-05	gxvqrjxsyrh7	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5644	wj3cquzl5piq	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 17:54:17.106016-05	2026-12-22 18:53:11.460592-05	7tcjzebxvs7f	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5754	qoac5m5vca4b	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-24 07:28:02.330419-05	2026-12-24 10:34:53.164943-05	2f7snaizstp7	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5642	zxm4yzjx5fos	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-22 17:44:11.664984-05	2026-12-23 06:57:03.916551-05	tsyx3k5yszuj	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5766	6zh2epab3ghv	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-24 09:51:20.43074-05	2026-12-24 10:50:16.35985-05	jbcsky5norow	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5768	rdbjanirsvj5	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-24 09:55:26.958928-05	2026-12-24 10:53:30.131711-05	t2dxsub4zz5e	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5635	xaj3j6iwhu3n	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-22 16:30:50.215619-05	2026-12-23 07:03:01.892786-05	6hi2ueezoimt	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5646	efrw7r6d5ql7	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-22 18:53:11.487303-05	2026-12-23 07:08:54.376942-05	wj3cquzl5piq	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5636	2dknq4grumo7	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-22 16:44:41.648638-05	2026-12-23 07:13:24.843353-05	ciw63ytgvzmf	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5649	4puo3gmv5jjb	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 06:57:03.95304-05	2026-12-23 07:55:38.534148-05	zxm4yzjx5fos	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5651	3hy672a5ikdf	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-23 07:03:01.905582-05	2026-12-23 08:07:23.017877-05	xaj3j6iwhu3n	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5776	jezf6xq7zbsj	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-24 11:00:26.402295-05	2026-12-24 11:58:33.107866-05	g5snkaytfe6m	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5654	6xn6ufla4zi3	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 07:13:24.856059-05	2026-12-23 08:11:37.738446-05	2dknq4grumo7	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5655	fx43n5f5e4i7	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 07:55:38.566166-05	2026-12-23 08:54:34.916847-05	4puo3gmv5jjb	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5778	pcqxk6q2qom5	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-24 11:49:12.375663-05	2026-12-24 12:48:08.287869-05	kliachssmvwy	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5785	p74b6hsmaizf	560b44cc-6140-4064-bde7-4b42d59f8f70	f	2026-12-24 12:48:08.314553-05	2026-12-24 12:48:08.314553-05	pcqxk6q2qom5	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5658	pkbgvw2ihojt	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 08:11:37.753668-05	2026-12-23 09:09:39.708082-05	6xn6ufla4zi3	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5780	av6uajszzqiu	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-24 11:51:56.687961-05	2026-12-24 12:50:31.445641-05	tyhdslfvae3n	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5656	qdbzghlzdzbm	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-23 08:07:23.044924-05	2026-12-23 09:09:55.855164-05	3hy672a5ikdf	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5787	jhqj6uqd6fws	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	f	2026-12-24 12:57:23.441227-05	2026-12-24 12:57:23.441227-05	qnaawxkr27ah	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5789	euc7cvasi3wa	96a6c9e6-6e0f-47c1-84bd-0560a5616063	f	2026-12-24 16:22:45.544247-05	2026-12-24 16:22:45.544247-05	ftrcxr4zvyxg	ee3b2f51-c122-4e5a-b5be-3cdb30158d27
00000000-0000-0000-0000-000000000000	5659	vh6xufbg7tzv	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 08:54:34.942049-05	2026-12-23 09:53:30.883411-05	fx43n5f5e4i7	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5661	stljk5inn7at	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 09:09:39.7164-05	2026-12-23 10:07:47.58999-05	pkbgvw2ihojt	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5662	2c4n5si4ytm5	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-23 09:09:55.855583-05	2026-12-23 10:26:07.611944-05	qdbzghlzdzbm	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5664	66ayed4g777v	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 09:53:30.900844-05	2026-12-23 10:52:26.246632-05	vh6xufbg7tzv	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5666	yywyaoof3uzu	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 10:07:47.598937-05	2026-12-23 11:05:59.983681-05	stljk5inn7at	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5667	tsnkbp2d67iu	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 10:12:47.022883-05	2026-12-23 11:11:25.285199-05	u6azy5jgjx4l	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5669	6zzq6ixeorme	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-23 10:26:07.630221-05	2026-12-23 11:32:26.747805-05	2c4n5si4ytm5	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5675	kzdqn3txkaks	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 10:52:26.256492-05	2026-12-23 11:51:21.468815-05	66ayed4g777v	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5679	bjuojy6ypz5k	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 11:06:00.005076-05	2026-12-23 12:04:30.222831-05	yywyaoof3uzu	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5681	ag65nkltwk4c	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 11:11:25.295916-05	2026-12-23 12:10:09.831778-05	tsnkbp2d67iu	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5685	kkfm4gudnsn6	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-23 11:32:26.767785-05	2026-12-23 12:32:03.377907-05	6zzq6ixeorme	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5687	c2lfegbsil4a	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 11:51:21.481296-05	2026-12-23 12:50:16.912472-05	kzdqn3txkaks	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5691	3lzguixgw62y	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 12:04:30.231772-05	2026-12-23 13:02:38.725089-05	bjuojy6ypz5k	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5692	wkgp5jyuktdh	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 12:10:09.855197-05	2026-12-23 13:43:23.075355-05	ag65nkltwk4c	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5697	5mkly2tiyvei	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 12:50:16.914801-05	2026-12-23 13:49:12.268078-05	c2lfegbsil4a	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5721	u7yiommeuiok	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 15:40:15.024835-05	2026-12-23 16:38:21.493868-05	fzjp5vwq5dws	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5722	rwrad3acdmg2	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 15:46:41.209772-05	2026-12-23 16:45:37.836819-05	pfu34j3q2u5z	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5724	xpscyd25ijpj	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 15:57:31.439159-05	2026-12-23 16:55:32.186525-05	crlzhrfqjsdj	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5700	37n4zkhxyxkr	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 13:02:38.743064-05	2026-12-23 14:00:39.10058-05	3lzguixgw62y	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5741	jdet2epdsr5w	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 19:34:25.421385-05	2026-12-23 20:32:55.607118-05	wmszxeakq5kc	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5744	xjx7mis2ywp7	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 20:32:55.643066-05	2026-12-23 21:31:25.503147-05	jdet2epdsr5w	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5703	bmk7ay37cs2k	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 13:43:23.093281-05	2026-12-23 14:41:40.533642-05	wkgp5jyuktdh	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5706	anjcipj5ms6o	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 13:49:12.278361-05	2026-12-23 14:48:08.458758-05	5mkly2tiyvei	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5755	jpph4qd5jr7n	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-24 07:53:42.638803-05	2026-12-24 08:52:23.654058-05	javq5mdohs5x	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5707	zwslr5xuh4fs	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 14:00:39.128908-05	2026-12-23 14:59:01.407216-05	37n4zkhxyxkr	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5758	dteoyiyvcuvy	3e302adc-084e-42d7-8d6e-896c534f0253	t	2026-12-24 08:00:53.371102-05	2026-12-24 09:05:32.925821-05	mdxoqks36dnt	82bc1dba-b381-4d14-a3a6-b015a882c357
00000000-0000-0000-0000-000000000000	5761	jbcsky5norow	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-24 08:52:23.67568-05	2026-12-24 09:51:20.393707-05	jpph4qd5jr7n	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5712	fzjp5vwq5dws	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-23 14:41:40.538288-05	2026-12-23 15:40:15.013226-05	bmk7ay37cs2k	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5714	pfu34j3q2u5z	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-23 14:48:08.473711-05	2026-12-23 15:46:41.19336-05	anjcipj5ms6o	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5716	crlzhrfqjsdj	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-23 14:59:01.422698-05	2026-12-23 15:57:31.428253-05	zwslr5xuh4fs	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5764	sk5uvdp3bfit	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-24 09:02:37.461075-05	2026-12-24 10:01:32.108777-05	f6vjbpqm2ltn	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5769	g5snkaytfe6m	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-24 10:01:32.135948-05	2026-12-24 11:00:26.384752-05	sk5uvdp3bfit	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5771	jjwefxz37rkc	20e5b569-51e1-4cb9-8a5d-27f006db12b7	t	2026-12-24 10:34:53.193418-05	2026-12-24 11:33:23.449318-05	qoac5m5vca4b	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5777	tuo25insanev	20e5b569-51e1-4cb9-8a5d-27f006db12b7	f	2026-12-24 11:33:23.472871-05	2026-12-24 11:33:23.472871-05	jjwefxz37rkc	d2c2d663-88c6-4fcf-9c60-e6ac931b894e
00000000-0000-0000-0000-000000000000	5773	kliachssmvwy	560b44cc-6140-4064-bde7-4b42d59f8f70	t	2026-12-24 10:50:16.38072-05	2026-12-24 11:49:12.357474-05	6zh2epab3ghv	7ebf4e49-1c2a-455d-86a7-ea357ffc7847
00000000-0000-0000-0000-000000000000	5775	tyhdslfvae3n	ed699b78-767c-412c-8de8-37f1aea9a105	t	2026-12-24 10:53:30.173877-05	2026-12-24 11:51:56.674446-05	rdbjanirsvj5	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5784	ewpm54hikpqn	b85a47cb-134b-483e-a728-e5bef63d319c	f	2026-12-24 12:12:34.397016-05	2026-12-24 12:12:34.397016-05	\N	8716747e-ae47-49d9-960a-35d381ba6096
00000000-0000-0000-0000-000000000000	5786	x32ashlst2ky	ed699b78-767c-412c-8de8-37f1aea9a105	f	2026-12-24 12:50:31.461696-05	2026-12-24 12:50:31.461696-05	av6uajszzqiu	9ab25d0b-0675-404c-a1ae-a40cc8c235b3
00000000-0000-0000-0000-000000000000	5781	qnaawxkr27ah	1f1283f2-02c4-4191-a9ac-9ec14bf2b07a	t	2026-12-24 11:58:33.117728-05	2026-12-24 12:57:23.421356-05	jezf6xq7zbsj	37a11253-8202-42db-b7d9-863d39eba1e5
00000000-0000-0000-0000-000000000000	5788	ftrcxr4zvyxg	96a6c9e6-6e0f-47c1-84bd-0560a5616063	t	2026-12-24 15:24:14.614066-05	2026-12-24 16:22:45.515496-05	\N	ee3b2f51-c122-4e5a-b5be-3cdb30158d27
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_providers" ("id", "resource_id", "created_at", "updated_at", "disabled") FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_providers" ("id", "sso_provider_id", "entity_id", "metadata_xml", "metadata_url", "attribute_mapping", "created_at", "updated_at", "name_id_format", "dedicated_scope") FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_relay_states" ("id", "sso_provider_id", "request_id", "for_email", "redirect_to", "created_at", "updated_at", "flow_state_id") FROM stdin;
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_tokens" ("id", "sso_provider_id", "token_hash", "prefix", "created_at", "expires_at", "revoked_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_users" ("id", "sso_provider_id", "user_id", "resource", "created_at", "updated_at", "deleted_at") FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_domains" ("id", "sso_provider_id", "domain", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_challenges" ("id", "user_id", "challenge_type", "session_data", "created_at", "expires_at") FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_credentials" ("id", "user_id", "credential_id", "public_key", "attestation_type", "aaguid", "sign_count", "transports", "backup_eligible", "backed_up", "friendly_name", "created_at", "updated_at", "last_used_at") FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 5789, true);


--
-- PostgreSQL database dump complete
--

-- \unrestrict N5dvnFkar8npwKyf531BcJwkCdsBeBanHgfiSpLP1lWAHX8VAzNhsW1BEC62RV5

RESET ALL;
