--
-- PostgreSQL database dump
--

-- Dumped from database version 17.2
-- Dumped by pg_dump version 17.2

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

ALTER TABLE ONLY public.stocks DROP CONSTRAINT "FK_stocks_suppliers_SupplierId";
ALTER TABLE ONLY public.stocks DROP CONSTRAINT "FK_stocks_products_ProductCode";
ALTER TABLE ONLY public.sales DROP CONSTRAINT "FK_sales_products_ProductCode";
ALTER TABLE ONLY public.sales DROP CONSTRAINT "FK_sales_customers_CustomerId";
ALTER TABLE ONLY public.productions DROP CONSTRAINT "FK_productions_products_ProductCode";
ALTER TABLE ONLY public."productSuppliers" DROP CONSTRAINT "FK_productSuppliers_suppliers_SupplierId";
ALTER TABLE ONLY public."productSuppliers" DROP CONSTRAINT "FK_productSuppliers_products_ProductCode";
ALTER TABLE ONLY public.orders DROP CONSTRAINT "FK_orders_managers_ManagerId";
ALTER TABLE ONLY public.orders DROP CONSTRAINT "FK_orders_customers_CustomerId";
ALTER TABLE ONLY public.orders DROP CONSTRAINT "FK_orders_admins_AdminId";
ALTER TABLE ONLY public.carts DROP CONSTRAINT "FK_carts_products_ProductCode";
ALTER TABLE ONLY public.carts DROP CONSTRAINT "FK_carts_orders_OrderId";
DROP INDEX public."IX_stocks_SupplierId";
DROP INDEX public."IX_stocks_ProductCode";
DROP INDEX public."IX_sales_ProductCode";
DROP INDEX public."IX_sales_CustomerId";
DROP INDEX public."IX_productions_ProductCode";
DROP INDEX public."IX_productSuppliers_SupplierId";
DROP INDEX public."IX_productSuppliers_ProductCode";
DROP INDEX public."IX_orders_ManagerId";
DROP INDEX public."IX_orders_CustomerId";
DROP INDEX public."IX_orders_AdminId";
DROP INDEX public."IX_carts_ProductCode";
DROP INDEX public."IX_carts_OrderId";
ALTER TABLE ONLY public.suppliers DROP CONSTRAINT "PK_suppliers";
ALTER TABLE ONLY public.stocks DROP CONSTRAINT "PK_stocks";
ALTER TABLE ONLY public.settings DROP CONSTRAINT "PK_settings";
ALTER TABLE ONLY public.sales DROP CONSTRAINT "PK_sales";
ALTER TABLE ONLY public.products DROP CONSTRAINT "PK_products";
ALTER TABLE ONLY public.productions DROP CONSTRAINT "PK_productions";
ALTER TABLE ONLY public."productSuppliers" DROP CONSTRAINT "PK_productSuppliers";
ALTER TABLE ONLY public.orders DROP CONSTRAINT "PK_orders";
ALTER TABLE ONLY public.managers DROP CONSTRAINT "PK_managers";
ALTER TABLE ONLY public.logs DROP CONSTRAINT "PK_logs";
ALTER TABLE ONLY public.customers DROP CONSTRAINT "PK_customers";
ALTER TABLE ONLY public.carts DROP CONSTRAINT "PK_carts";
ALTER TABLE ONLY public.admins DROP CONSTRAINT "PK_admins";
ALTER TABLE ONLY public."__EFMigrationsHistory" DROP CONSTRAINT "PK___EFMigrationsHistory";
DROP TABLE public.suppliers;
DROP TABLE public.stocks;
DROP TABLE public.settings;
DROP TABLE public.sales;
DROP TABLE public.products;
DROP TABLE public.productions;
DROP TABLE public."productSuppliers";
DROP TABLE public.orders;
DROP TABLE public.managers;
DROP TABLE public.logs;
DROP TABLE public.customers;
DROP TABLE public.carts;
DROP TABLE public.admins;
DROP TABLE public."__EFMigrationsHistory";
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: __EFMigrationsHistory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL
);


ALTER TABLE public."__EFMigrationsHistory" OWNER TO postgres;

--
-- Name: admins; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admins (
    "Id" uuid NOT NULL,
    "FullName" text NOT NULL,
    "Phone" text NOT NULL,
    "Email" text NOT NULL,
    "PasswordHash" text NOT NULL,
    "Role" text NOT NULL
);


ALTER TABLE public.admins OWNER TO postgres;

--
-- Name: carts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carts (
    "Id" uuid NOT NULL,
    "OrderId" uuid NOT NULL,
    "ProductCode" uuid NOT NULL,
    "Quantity" integer NOT NULL
);


ALTER TABLE public.carts OWNER TO postgres;

--
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    "Id" uuid NOT NULL,
    "FullName" text NOT NULL,
    "Phone" text NOT NULL,
    "Email" text NOT NULL,
    "PasswordHash" text NOT NULL,
    "Role" text NOT NULL,
    "OrdersCount" integer NOT NULL
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- Name: logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.logs (
    "Id" uuid NOT NULL,
    "UserName" text NOT NULL,
    "Action" text NOT NULL,
    "Timestamp" timestamp with time zone NOT NULL
);


ALTER TABLE public.logs OWNER TO postgres;

--
-- Name: managers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.managers (
    "Id" uuid NOT NULL,
    "FullName" text NOT NULL,
    "Phone" text NOT NULL,
    "Email" text NOT NULL,
    "PasswordHash" text NOT NULL,
    "Role" text NOT NULL,
    "OrderCount" integer NOT NULL
);


ALTER TABLE public.managers OWNER TO postgres;

--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    "Id" uuid NOT NULL,
    "CustomerId" uuid NOT NULL,
    "ManagerId" uuid NOT NULL,
    "OrderDate" timestamp with time zone NOT NULL,
    "PaymentMethod" text NOT NULL,
    "DeliveryMethod" text NOT NULL,
    "Implementation" text NOT NULL,
    "AdminId" uuid
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: productSuppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."productSuppliers" (
    "Id" uuid NOT NULL,
    "ProductCode" uuid NOT NULL,
    "SupplierId" uuid NOT NULL,
    "Price" numeric NOT NULL
);


ALTER TABLE public."productSuppliers" OWNER TO postgres;

--
-- Name: productions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.productions (
    "Id" uuid NOT NULL,
    "ProductCode" uuid NOT NULL,
    "Quantity" integer NOT NULL,
    "StartDate" timestamp with time zone NOT NULL,
    "EndDate" timestamp with time zone NOT NULL
);


ALTER TABLE public.productions OWNER TO postgres;

--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    "Id" uuid NOT NULL,
    "Name" text NOT NULL,
    "Description" text NOT NULL,
    "Price" numeric NOT NULL,
    "Image_URL" text NOT NULL
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sales (
    "Id" uuid NOT NULL,
    "ProductCode" uuid NOT NULL,
    "CustomerId" uuid NOT NULL,
    "Quantity" integer NOT NULL,
    "SaleDate" timestamp with time zone NOT NULL,
    "TotalPrice" numeric NOT NULL
);


ALTER TABLE public.sales OWNER TO postgres;

--
-- Name: settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.settings (
    "Id" integer NOT NULL,
    "StartDate" timestamp with time zone NOT NULL,
    "EndDate" timestamp with time zone NOT NULL,
    "DatabaseStoragePath" text NOT NULL
);


ALTER TABLE public.settings OWNER TO postgres;

--
-- Name: settings_Id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.settings ALTER COLUMN "Id" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public."settings_Id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: stocks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stocks (
    "Id" uuid NOT NULL,
    "ProductCode" uuid NOT NULL,
    "SupplierId" uuid NOT NULL,
    "Quantity" integer NOT NULL,
    "ArrivalDate" timestamp with time zone NOT NULL
);


ALTER TABLE public.stocks OWNER TO postgres;

--
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    "Id" uuid NOT NULL,
    "FullName" text NOT NULL,
    "Phone" text NOT NULL,
    "CompanyName" text NOT NULL,
    "Adress" text NOT NULL
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- Data for Name: __EFMigrationsHistory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."__EFMigrationsHistory" ("MigrationId", "ProductVersion") FROM stdin;
20250429124646_initial	9.0.4
\.


--
-- Data for Name: admins; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admins ("Id", "FullName", "Phone", "Email", "PasswordHash", "Role") FROM stdin;
16b57c6d-784a-4053-83d5-6068b66c6c32	Oleh Lysenko	0669990201	mainadmin@gmail.com	$2a$11$aeP2aM9WVrNDahoikdMCluHb/qQVIwYW77t4quhGbvij95o84IyFy	Admin
2ef9ad82-50b2-4e01-9fa5-f321a62b1c56	Admin Adminka	0999991111	admin2@gmail.com	$2a$11$pRjzRdP19TxLezegmsgRZevMpBChXgEhiUH75ANuzhQFxJ5ZA/AzW	Admin
c4b63db1-64e6-4dc9-b269-d458cd8bff0f	Thug Life	078321342	adminka@gmail.com	$2a$11$6s8PIDKxKo6bRrLHDAlyvepYTA5JP7ZcxDq8mGoSsDEeZanM8hkNi	Admin
4d019237-b3aa-48cf-ac0f-843a4066f00f	asdsafsdfsdf	094324823	lox@gmail.com	$2a$11$WRLH2GbbMrvS.R1KhXUp9.d6PEqxQ.vWN953PdaCrqgXZ1V.cXHTC	Admin
9fb656a3-c455-465f-979a-98ed29de3b0f	Була Бул Булович	0987663812	bul@gmail.com	$2a$11$RZocplpCblBYigc5dzp8tu6184GmWuPJdPoNEM2J2TerCYNlMP0Si	Admin
\.


--
-- Data for Name: carts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carts ("Id", "OrderId", "ProductCode", "Quantity") FROM stdin;
462b7e6a-8d7b-4c41-bd14-ae9c47b7a6e8	21804b7d-34df-4d69-8079-8a098bd4e07d	c1a2c3d4-8b2a-4a8b-7a3b-4a5f6d7a8b9c	1
05008cca-de69-4749-a55c-a684f3462b6b	04948359-26f4-4d5e-b62d-936172bd5912	a3b4c5d6-7e8f-4a0b-1c2d-3e4f5a6b7c8d	1
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers ("Id", "FullName", "Phone", "Email", "PasswordHash", "Role", "OrdersCount") FROM stdin;
df2ac111-7fc4-4985-b500-38bffe14dbb0	Романюк Богдан Олександрович	0991119901	romanyk@gmail.com	$2a$11$hO044rXav6OiZ5CuwTQ9ouGjbC7/a/JwMklfQJK174L7HRR2Z0yJW	Customer	0
9686fb9a-e0d6-467d-be02-0cce6e42a3bb	Сергей Сергеев Анатольевич	0998889779	customer1@gmail.com	$2a$11$4rGj3LNQAxg5EKH8l1arzeSMw1FWrphN3pAEDU5lBDC/MT3tj9b3u	Customer	0
806b3180-4dbc-4ac5-bc03-79cc9da5a0a7	Сергей Сергеев Анатольевич	0998889779	customer1@gmail.com	$2a$11$E.BkHXAp/QSqJtMn0OOwpe/447ldK18HOKAcdEJhI2GmIgHFYS9hm	Customer	0
\.


--
-- Data for Name: logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.logs ("Id", "UserName", "Action", "Timestamp") FROM stdin;
7a49990d-075a-4662-a470-b8751f104d68	unknown	Read all products	2025-04-30 13:09:05+03
c22c8bb3-d2e7-4993-bc82-c49372aae33d	unknown	Read stock	2025-04-30 13:09:26+03
0a71df24-1882-4119-b02a-7a8792d81c6a	unknown	Read production	2025-04-30 13:09:47+03
97a22651-e1fc-4f55-9ac2-6e4d9e411961	unknown	Read managers	2025-04-30 13:10:10+03
d153b45e-d85c-46ea-9ac6-c833a562167f	unknown	Read managers	2025-04-30 13:34:12+03
bc4214b1-7de9-462c-b2b1-b958f83022bb	unknown	Read managers	2025-04-30 14:04:40+03
535c963a-acc7-4fe6-bed0-aa1d184c6ef4	unknown	Read managers	2025-04-30 14:04:40+03
c2799ff9-e729-4ea6-abd3-178f0156a080	unknown	Read managers	2025-04-30 14:04:40+03
0bc962cb-5367-4ecc-bd02-b23ab61988bb	unknown	Delete manager	2025-04-30 14:04:54+03
6a2c016e-79e9-4e1b-a5ec-a22fb887c805	unknown	Read managers	2025-04-30 14:04:54+03
f11e8b0c-70dd-438d-abbf-2a4f94bd3100	unknown	Read all products	2025-04-30 16:15:21+03
8f22cebf-7dd4-4088-b0dd-c5ac3cc516be	unknown	Read all products	2025-04-30 16:19:44+03
100fbd84-1cdb-4189-8d34-01e367790182	unknown	Read all products	2025-04-30 16:50:18+03
d3cabab8-20d4-40d1-951a-8d89f9657426	unknown	Read all products	2025-04-30 16:51:25+03
dcd8f95b-a898-43a9-a661-4f5c24009c61	unknown	Read all products	2025-04-30 16:53:35+03
fceb4291-6b6a-42fe-8b5f-e8e6fc418c66	unknown	Read all products	2025-04-30 16:53:36+03
3ff2fe9f-5f51-400c-835a-cf28f65c37be	unknown	Read all products	2025-04-30 16:54:30+03
ea0b578c-71c7-498d-857b-4138d371e4dc	unknown	Read all products	2025-04-30 16:56:07+03
2a14906e-df0b-42c1-aef6-7f05f41aee13	unknown	Read all products	2025-04-30 17:01:21+03
abf2f11b-bde5-46ae-8450-82f0ed1c9a60	unknown	Read all products	2025-04-30 17:03:31+03
e17ff42e-08a8-4e10-8773-2a7f12afc2fb	unknown	Read all products	2025-04-30 17:13:31+03
5b5cedfa-079a-4eda-9209-f35e819cb60a	unknown	Read all products	2025-04-30 17:16:19+03
b6e1e833-1768-4f46-89ab-afd66f3a5fad	unknown	Read all products	2025-04-30 17:16:20+03
bb9af961-1220-402f-99ed-3d4471624356	unknown	Read all products	2025-04-30 17:16:21+03
1d2da874-7a3d-4df0-bbb3-451e6da7f303	unknown	Read all products	2025-04-30 17:16:21+03
49b74a25-8eed-46dd-982f-4a820eb20bcd	unknown	Read all products	2025-04-30 17:18:28+03
20613882-dffd-42e2-ab66-36683d3493a5	unknown	Read all products	2025-04-30 17:19:04+03
52b97899-74a4-4030-89c0-64f96ae47dcb	unknown	Read all products	2025-04-30 17:24:12+03
beadd194-5279-4341-9f2d-5428787f244c	unknown	Read all products	2025-04-30 17:24:13+03
688dded9-1df5-4a57-81cd-c922c3274090	unknown	Read all products	2025-04-30 17:24:13+03
2c21f50c-6d52-4632-9319-cb97b6233ebe	unknown	Read all products	2025-04-30 17:24:14+03
c3ee16d0-1446-43af-9de0-73c4626dbaa8	unknown	Read all products	2025-04-30 17:24:14+03
35da93fd-d03a-4a9b-b860-b5407da7afd1	unknown	Read all products	2025-04-30 17:24:14+03
f5a4ec7b-bc3b-4006-a3ed-c0596973724b	unknown	Read all products	2025-04-30 17:24:37+03
0b815346-e41e-4309-869a-594d15e28639	unknown	Read all products	2025-04-30 17:24:38+03
92c80141-be7b-46d1-8e84-ef38484f7259	unknown	Read all products	2025-04-30 17:25:04+03
bd688313-fa47-4647-8b16-201ca739a82a	unknown	Read all products	2025-04-30 17:25:05+03
d8c5b9ca-9d0a-4ca1-8829-0bf166e6cafa	unknown	Read all products	2025-04-30 17:25:05+03
f178bfea-8f6d-4ea4-bfd6-1f784998f5fe	unknown	Read all products	2025-04-30 17:25:06+03
c143b82a-92ea-4cc2-a018-319c2d70eba1	unknown	Read all products	2025-04-30 17:25:06+03
4d20bdc8-517b-420b-ae85-7bf58b5c2a12	unknown	Read all products	2025-04-30 17:25:08+03
e6d38d22-143a-4fad-ab66-1da0b9e0dc39	unknown	Read all products	2025-04-30 17:27:13+03
f5b1fc02-57fd-4ccb-b9c9-571bee3f84ee	unknown	Read all products	2025-04-30 17:31:29+03
0cb7e70c-e24b-4245-9aab-7f1e0d5242f6	unknown	Read all products	2025-04-30 17:36:40+03
aadc2340-21cf-434a-8a5d-adb9501bbc13	unknown	Read all products	2025-04-30 18:06:23+03
762e8b42-d96f-4dd9-98a0-0b9db46e158d	unknown	Read all products	2025-04-30 18:08:58+03
060b62e6-58f6-4bff-bf67-cf7ce0e589ec	unknown	Read all products	2025-04-30 18:15:30+03
950a106c-1ca8-4b78-abaf-fa1c6d827da6	unknown	Read all products	2025-04-30 18:15:31+03
8a7441e7-3188-4e8a-a5c5-fd0ded0e0b38	unknown	Read all products	2025-04-30 18:24:25+03
1c54098c-5e46-4216-8847-31a769e2fb27	unknown	Read all products	2025-04-30 18:25:59+03
9802a138-44c4-4ae1-8580-0eb4fca68e2e	unknown	Read all products	2025-04-30 18:35:02+03
d93b629f-d846-4191-bf09-7aa1aa0d01d3	unknown	Read all products	2025-04-30 18:35:56+03
4f5a4a6d-0557-4bfc-920b-4465b51f6a39	unknown	Read all products	2025-04-30 18:37:00+03
e1f6b0ce-181e-4365-8dff-a377600f7ceb	unknown	Read all products	2025-04-30 18:43:17+03
7c1790a8-1ac3-413d-a858-8b532804d1fb	unknown	Read all products	2025-04-30 19:00:54+03
04923b74-e9a9-4c8f-86e2-508d929bc86d	unknown	Read managers	2025-04-30 19:17:35+03
7ae7b4d8-60a8-4c2b-9b60-dd6051ab522f	unknown	Read managers	2025-04-30 19:25:22+03
5fe17465-04c0-40ae-af65-2482f4477cb8	unknown	Read managers	2025-04-30 19:30:06+03
1260db89-59ea-4481-88a8-5c6ba073b24c	unknown	Read managers	2025-04-30 19:30:21+03
1aa425ad-bf9c-431d-a684-6955a23f3127	unknown	Read managers	2025-04-30 19:43:07+03
6020bd8a-ef29-41ef-b8b2-990b9b9e9cd0	unknown	Read all products	2025-04-30 19:44:39+03
265ef7a0-c2ed-4200-8255-acd9dbe45098	unknown	Read managers	2025-04-30 19:44:50+03
017b0a27-dd45-4c5c-a4ec-9ff7b5eef194	unknown	Read managers	2025-04-30 19:50:18+03
f08bd86a-e1cc-4048-b4b2-76850c5868bb	unknown	Read managers	2025-04-30 19:50:24+03
80c0c9cb-1e73-45c6-9588-c66f3205b952	unknown	Create order	2025-04-30 19:50:46+03
01c31bd6-cb9a-4b4b-86d7-0b99fcb58c85	unknown	Read managers	2025-04-30 22:38:33+03
df442589-917e-47f9-b2ed-89ccc2e56371	unknown	Read managers	2025-04-30 22:44:10+03
a6f331b4-d6ec-4cb8-b97c-d8163f518d58	unknown	Read managers	2025-04-30 22:44:14+03
58b40271-1026-4a75-8b54-f6b3f435a01f	unknown	Read managers	2025-04-30 22:47:32+03
3a14fe29-43fd-4476-94b5-8d39f2e8e115	unknown	Create order	2025-04-30 22:47:44+03
11a8edd3-3761-4805-bd2a-9fbb711d3910	unknown	Read all products	2025-04-30 23:08:49+03
0d7d1b5c-fc34-46d6-9fa4-b5ecebba3a58	unknown	Read all products	2025-04-30 23:09:14+03
8e512458-cff9-412a-be29-050097225a3a	unknown	Read managers	2025-04-30 23:09:16+03
73fbb3da-d411-4a4e-a846-2aab23977530	unknown	Read all products	2025-04-30 23:12:48+03
98adad54-007f-4b45-a315-0b9606f6f182	unknown	Read all products	2025-04-30 23:13:01+03
06a06f10-6172-4079-ada2-777b644f3a2b	unknown	Read all products	2025-04-30 23:14:29+03
8ab0fd93-31c3-4a44-9fcd-17f4b93f5c52	unknown	Read all products	2025-05-01 08:34:09+03
60862b48-2a48-4a13-acfc-f5b93d553c37	unknown	Read all products	2025-05-01 08:37:45+03
fc1f224f-d30b-4c95-a66f-66a480e3c30d	unknown	Read all products	2025-05-01 08:39:55+03
515dc9eb-2eb8-4ec3-a9f9-ade257e02be0	unknown	Read all products	2025-05-01 08:40:15+03
03a15a6a-f720-45b6-a0f4-66c00eecf7b3	unknown	Read all products	2025-05-01 08:41:07+03
e7f0e978-d426-4dbe-a530-2499caf62831	unknown	Read products sorted to high	2025-05-01 08:42:34+03
a4f46bae-202b-4cc3-abdf-07aef4f96f89	unknown	Read products sorted to low	2025-05-01 08:42:41+03
1b159679-37f4-471d-b841-5679abf9d1f4	unknown	Read all products	2025-05-01 08:42:48+03
c7ae94c7-68d2-4452-8a75-56ec49cbe2c9	unknown	Read all products	2025-05-01 08:44:39+03
5880b990-9347-4a71-812b-b0ebf8d51141	unknown	Read all products	2025-05-01 08:45:44+03
5cc4e026-18c7-44f7-a0b4-6487a2fc7846	unknown	Read products sorted to high	2025-05-01 08:47:47+03
f90f175b-7668-4754-964a-76d66bbc784e	unknown	Read all products	2025-05-01 09:05:05+03
7a8ee793-0755-4daa-8bcf-a068bc6cd275	unknown	Read all products	2025-05-01 09:16:17+03
f1bb4223-b4ca-40eb-b63f-462f809f0f81	unknown	Read all products	2025-05-01 09:29:23+03
32d4f5e7-0976-4d3b-936f-a5f998edf518	unknown	Read all products	2025-05-01 09:33:51+03
9b918ab0-9a04-4c16-9aea-1bb87441360b	unknown	Read all products	2025-05-01 09:33:56+03
62353aba-ca7b-4e16-8ad2-1b5f4dfbadb7	unknown	Read all products	2025-05-01 09:35:54+03
679837ad-cc32-40c7-aa5e-4fbce8607093	unknown	Read products sorted to high	2025-05-01 09:36:31+03
cfaa7339-3f68-423e-951b-329a4b05f764	unknown	Read products sorted to low	2025-05-01 09:36:40+03
d6db522f-bcc0-4760-8896-7712f9c939a6	unknown	Read all products	2025-05-01 09:36:54+03
41ff8a8a-7510-43a7-b50b-e4829a5fb042	unknown	Read all products	2025-05-01 09:36:57+03
56f64c77-ecbc-4370-b15e-3211497e5c33	unknown	Read all products	2025-05-01 09:37:17+03
7970f0a1-1d56-4902-8c54-2ddf9fafcd5c	unknown	Read all products	2025-05-01 09:40:10+03
b01ba435-588c-48c1-9951-aef559579a11	unknown	Read managers	2025-05-01 09:40:20+03
65cf2e14-db55-44e6-830e-f843781a39f9	unknown	Read all products	2025-05-01 09:40:35+03
4aef1a5c-2ddb-4c20-8bf8-c1aecadddace	unknown	Read managers	2025-05-01 09:40:38+03
7cf0f5cf-aa3a-43e5-83a3-3d741fe585df	unknown	Create order	2025-05-01 09:40:45+03
212e8a56-9a5a-4585-bb33-46703e568897	unknown	Read all products	2025-05-01 09:44:17+03
14364a8c-3fa2-40e5-a192-2f5c6287563f	unknown	Read products sorted to high	2025-05-01 09:44:27+03
bbb83c26-7544-45ea-a494-481b6989af51	unknown	Read all products	2025-05-01 09:44:37+03
7b486b67-a1f3-45fa-ab5d-932af6b8d93c	unknown	Read products sorted to low	2025-05-01 09:44:41+03
bda5fc0f-2485-4895-9b3e-5b264f27ab38	unknown	Read all products	2025-05-01 09:45:18+03
f9ef14d6-15d0-40a9-a875-28da07da9808	unknown	Read all products	2025-05-01 09:52:14+03
883a01f4-3683-4f65-83c8-46b02bf92323	unknown	Read products in stock	2025-05-01 09:52:22+03
30558aec-ecd6-4434-8289-fd5997de894c	unknown	Read all products	2025-05-01 09:52:31+03
990c8174-196d-44b2-a9fd-878d62202187	unknown	Read managers	2025-05-01 10:03:25+03
8dd3b874-f375-4843-b046-73eda92b0463	unknown	Read all products	2025-05-01 10:06:19+03
cb54df02-3b6d-431b-abc2-2df17948e2ae	unknown	Read all products	2025-05-01 10:06:34+03
0c879df0-4b0b-4ebf-99a4-2d7eb20e94ce	unknown	Read all products	2025-05-01 10:08:58+03
1ddc6d6d-b8e8-4f30-a672-a2aaee3277fa	unknown	Read all products	2025-05-01 10:13:54+03
81a64f10-b9ab-4a2a-85d7-89da9e9abdb0	unknown	Read all products	2025-05-01 10:17:16+03
db172f57-e07c-4834-b5ce-961c93006f13	unknown	Read all products	2025-05-01 10:17:39+03
a9de75a5-7a89-4c17-b59f-9a65c6a96623	unknown	Read managers	2025-05-01 10:17:45+03
88e2f86f-e468-42e9-ab3f-6760a202415e	unknown	Read stock	2025-05-01 11:00:26+03
a4a5a7b2-12da-4528-88af-54db32b41b0d	unknown	Read stock	2025-05-01 11:02:15+03
f34edebc-cb63-41ce-9b7a-086b01311811	unknown	Read managers	2025-05-01 11:09:24+03
510c6ee7-2e21-4c9b-a359-aaff35e50d7a	unknown	Read managers	2025-05-01 11:10:26+03
fecb1990-4f9d-4713-aabb-32c286c0330e	unknown	Read stock	2025-05-01 11:10:47+03
bca8e790-fd18-4168-b80e-f29aee793c7f	unknown	Read managers	2025-05-01 11:11:16+03
13b64881-62ef-48fd-af30-81e1b5cb7097	unknown	Read managers	2025-05-01 12:15:56+03
74c4082a-dbc2-4b90-908a-f7fd19dc3f38	unknown	Read managers	2025-05-01 12:15:56+03
301024a0-f82b-4533-837d-2ed3253876ab	unknown	Read product settings	2025-05-01 12:17:35+03
d610cbe2-9491-4cd6-b799-7a0e1f5c03b8	unknown	Read stock	2025-05-01 12:20:14+03
0b1799e7-7334-4cf6-8f3d-7117f109bd53	unknown	Read stock	2025-05-01 12:22:27+03
2615645c-4a89-421c-99d9-390be8f4b6b3	unknown	Read product settings	2025-05-01 12:22:32+03
3148427d-c347-4043-8a84-a97d5828754e	unknown	Read product settings	2025-05-01 12:25:05+03
bfdcab2d-7eda-4532-a39d-620bd4772ec9	unknown	Read stock	2025-05-01 12:37:39+03
f67d0cb8-2725-4efd-9df4-7a0d94e39177	unknown	Read stock	2025-05-01 13:11:07+03
bf87f4c8-6bfc-4207-949d-d2338bc24551	unknown	Read production	2025-05-01 13:14:56+03
fedf66e9-6625-45fc-baf4-e74aaa446290	unknown	Read production	2025-05-01 13:16:55+03
3fea25da-8ad2-4741-afae-5540a7a122e0	unknown	Read all customers	2025-05-01 13:25:20+03
053a2212-2b6c-4a2a-9de9-f8e3a95569fd	unknown	Read production	2025-05-01 13:27:52+03
3c7d5cf5-ff43-4f02-b977-864c79488ae9	unknown	Read all sales	2025-05-01 13:27:58+03
e1895e2b-7c66-4c99-95d5-2cc1d4530d56	unknown	Read all sales	2025-05-01 13:28:59+03
2c00067d-fa49-4f81-8a60-56a8403d4f43	unknown	Read all sales	2025-05-01 13:40:35+03
97083137-ef64-455e-9b6b-52f6836e121d	unknown	Update order implementation	2025-05-01 14:03:01+03
8e580a05-ff22-4a7d-9e53-32107a49ac31	unknown	Read all sales	2025-05-01 14:03:20+03
214e5e1f-a753-4557-a8e1-8ef282916257	unknown	Read all products	2025-05-01 14:03:54+03
836c1fe4-59f4-4830-8b04-2ff22e42f7b7	unknown	Read all products	2025-05-01 14:08:49+03
ca9866b6-2ff9-4170-85f1-6bd95fba6aa5	unknown	Read product settings	2025-05-01 14:12:31+03
f4437543-39c1-4462-88b5-026ba4373124	unknown	Read product settings	2025-05-01 14:14:20+03
5f1e7e45-6a85-4bba-8d8a-05ce431082d4	unknown	Read stock	2025-05-01 14:14:29+03
66296467-ab85-4a1b-b8fd-16ef6f95cd1a	unknown	Read product settings	2025-05-01 14:33:42+03
b78b6fb0-4766-4e8e-940e-ba25a312aaf7	unknown	Read product settings	2025-05-01 18:49:26+03
2029763f-10d3-43b9-8f40-f98e2da69dba	unknown	Read all suppliers	2025-05-01 19:16:59+03
f70cba6f-3131-4d42-9469-357b15e33f1b	unknown	Read all suppliers	2025-05-01 19:18:51+03
8af6a26e-139f-42bd-b396-f502188ab1a0	unknown	Read all suppliers	2025-05-01 19:18:54+03
ee14807b-4c5d-4a42-85b5-d7c66bba21bb	unknown	Read all suppliers	2025-05-01 19:22:21+03
5c911c94-478d-486a-974b-dc753d04041f	unknown	Update supplier	2025-05-01 19:26:09+03
a1f244fd-082d-464f-a79d-592b109a09ad	unknown	Read all suppliers	2025-05-01 19:26:15+03
c87d67cd-4ff9-4c7e-9913-dbd3848f86b3	unknown	Read all suppliers	2025-05-01 19:26:51+03
2eeeca58-b4b3-43d1-80ed-944fa5163546	unknown	Read all suppliers	2025-05-01 19:28:08+03
a3656439-57f0-4b81-93a3-91287d99cd1d	unknown	Read all suppliers	2025-05-01 19:28:58+03
cfa2b2aa-0d1d-46f0-8fbf-0e4e1a5610c2	unknown	Read all suppliers	2025-05-01 19:33:04+03
7a77c0b1-b8e3-4a08-a283-ab3fd2726465	unknown	Read all suppliers	2025-05-01 19:33:05+03
f451d39d-2d31-4af2-a012-79bf091e5f7f	unknown	Read all suppliers	2025-05-01 19:33:05+03
9fef2e5c-84fb-4941-a36a-c0c060bf2c05	unknown	Read all suppliers	2025-05-01 19:32:59+03
cef04b47-d7cf-4de1-9c37-1575d62a3074	unknown	Update supplier	2025-05-01 19:34:02+03
026863f3-9273-4b0f-ac9d-92dec5ad1abf	unknown	Read all suppliers	2025-05-01 19:34:15+03
70464cb7-2088-4b85-a7d2-e9070ade7006	unknown	Update supplier	2025-05-01 19:36:08+03
982e979f-3832-4795-8a03-6ce0f4f11d40	unknown	Read all suppliers	2025-05-01 19:37:56+03
190cb43a-4c7a-4aaa-b8ed-8b318af2cb87	unknown	Read product settings	2025-05-01 19:39:16+03
58f60f4a-fa29-4387-8053-08aedd5736fb	unknown	Read stock	2025-05-01 19:39:35+03
8029cfdb-c8fc-4529-bc6e-5f7a1777a386	unknown	Read all suppliers	2025-05-01 20:50:53+03
7f85f10d-21e8-41fb-9059-10f407f97183	unknown	Read all suppliers	2025-05-01 20:51:07+03
5932706a-bb74-48e8-9782-a550c474fc88	unknown	Read all suppliers	2025-05-01 20:53:34+03
22abc93e-4c31-429d-b475-99676221b898	unknown	Read all suppliers	2025-05-01 20:55:39+03
0691c701-e0d7-4f7e-8f7f-3972fc2726c4	unknown	Read product settings	2025-05-01 20:57:16+03
778a144a-b723-4bf9-b788-2c259bc9d381	unknown	Read product settings	2025-05-01 20:57:44+03
8a332736-84ac-475e-98c3-359b8d9d1643	unknown	Read product settings	2025-05-01 21:02:50+03
25f50350-9e84-48d4-900c-14049f8e35a7	unknown	Delete product	2025-05-01 21:03:13+03
57711556-1021-40f6-b088-e1756fdeaf39	unknown	Read product settings	2025-05-01 21:03:15+03
a156eada-0043-4db4-b829-04b471cdbc11	unknown	Read all suppliers	2025-05-01 21:03:30+03
901f2151-2286-4e18-9943-efc6e922b7a1	unknown	Read all suppliers	2025-05-01 21:18:46+03
198838df-09d4-4dd2-9b46-1d754185346b	unknown	Read product settings	2025-05-03 10:07:26+03
5e9e4ae6-f6d9-4164-bb08-49c6d03ee53a	unknown	Read product settings	2025-05-03 10:09:09+03
c7cd7ed7-7ea9-4705-8af0-0aff8c88cc8d	unknown	Read all suppliers	2025-05-03 10:09:17+03
b8bee0cf-8732-4289-b0b5-6e2e822d7c54	unknown	Read all suppliers	2025-05-03 10:23:26+03
b86714f2-e20b-4ca1-b8b4-0a36d6c0fa8a	unknown	Create supplier	2025-05-03 11:19:14+03
1ffb624e-4dd8-4ff2-abeb-6b88aabd2866	unknown	Read all suppliers	2025-05-03 11:19:18+03
c008a274-2cc8-400f-a754-b3e486abbf00	unknown	Read all suppliers	2025-05-03 11:20:25+03
ba892974-a2ca-43bd-85b3-856233d00af9	unknown	Read all suppliers	2025-05-03 11:24:22+03
d03fff31-3872-4d18-a741-2209ebd038c9	unknown	Read all suppliers	2025-05-03 11:34:09+03
25cf01ca-1156-49c0-83da-666b9993571a	unknown	Read all suppliers	2025-05-03 11:34:23+03
d2435662-0776-4f44-b38f-ecc313d65635	unknown	Read all suppliers	2025-05-03 11:35:19+03
6e9a627d-b621-4452-97a0-035b56af1e96	unknown	Read all suppliers	2025-05-03 11:35:20+03
74d4a4ff-9e7f-42dc-8db6-54fdf1a8835c	unknown	Read all suppliers	2025-05-03 11:35:36+03
63892284-02c1-40f1-9e43-04a0e220bb11	unknown	Read all suppliers	2025-05-03 11:35:20+03
46a164f0-3000-49b5-8ffa-b7520a02d505	unknown	Delete supplier	2025-05-03 11:35:33+03
7f8f0b7d-2830-49ea-add6-52cc62b34eb9	unknown	Read all suppliers	2025-05-03 11:24:36+03
\.


--
-- Data for Name: managers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.managers ("Id", "FullName", "Phone", "Email", "PasswordHash", "Role", "OrderCount") FROM stdin;
228a532a-3342-44ea-9d0c-10f362468c25	Яков Виктор Викторович	0990101988	manager1@gmail.com	$2a$11$bpce8m2uXHm81x2Btgz4fOX6/acO/07Rmwwlk8ySe5vGbWe6rrY22	Manager	0
262bfcd0-dd0d-4ce6-83a0-f858ed9ebf7e	Симонов Павел Техников	0998761122	manager2@gmail.com	$2a$11$bWeXnRDDQOGQajqTCoos1uKoXxVs29iTPlRBEd//ujurLVLwuuIRy	Manager	0
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders ("Id", "CustomerId", "ManagerId", "OrderDate", "PaymentMethod", "DeliveryMethod", "Implementation", "AdminId") FROM stdin;
85c5ff8b-b733-454f-95fc-16771a93483d	df2ac111-7fc4-4985-b500-38bffe14dbb0	262bfcd0-dd0d-4ce6-83a0-f858ed9ebf7e	2025-04-30 22:50:44.411679+03	paypal	novapost	In process	\N
21804b7d-34df-4d69-8079-8a098bd4e07d	df2ac111-7fc4-4985-b500-38bffe14dbb0	228a532a-3342-44ea-9d0c-10f362468c25	2025-05-01 01:47:42.325718+03	applepay	ukrpost	In process	\N
04948359-26f4-4d5e-b62d-936172bd5912	9686fb9a-e0d6-467d-be02-0cce6e42a3bb	228a532a-3342-44ea-9d0c-10f362468c25	2025-05-01 12:40:45.564352+03	applepay	novapost	Done	\N
\.


--
-- Data for Name: productSuppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."productSuppliers" ("Id", "ProductCode", "SupplierId", "Price") FROM stdin;
\.


--
-- Data for Name: productions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.productions ("Id", "ProductCode", "Quantity", "StartDate", "EndDate") FROM stdin;
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products ("Id", "Name", "Description", "Price", "Image_URL") FROM stdin;
c4a8b1e2-5d9e-4d1a-9b7a-8d5e6f1e6a62	Rotary Hammer Makita HR2470	Powerful rotary hammer for drilling and chiseling concrete and brick.	3500	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/p/e/perforator-vitals-master-ra-2680bnavs-01-new-1000x1000_result.webp
c1a2c3d4-8b2a-4a8b-7a3b-4a5f6d7a8b9c	Orbital Sander Bosch GEX 150 Turbo	Professional orbital sander for surface finishing.	4500	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/d/w/dwe4233_.webp
d7e8f9a0-1a2b-3c4d-5e6f-7a8b9c0d1e2f	Jigsaw DeWalt DW331K	Electric jigsaw for precise cutting of wood and metal.	2800	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/z/p/zpl_950_profi.webp
a3b4c5d6-7e8f-4a0b-1c2d-3e4f5a6b7c8d	Cordless Drill Makita DDF453SHE	Compact cordless drill with reverse function and speed control.	3200	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/s/c/screenshot_12_21677837064.webp
e9f0a1b2-3c4d-5e6f-7a8b-9c0d1e2f3a4b	Angle Grinder Bosch GWS 7-115	Lightweight angle grinder for grinding and cutting materials.	2700	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/m/b/mbdjk6fz111.jpg
a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d	Planer Makita 1911B	Electric planer for woodworking surface treatment.	4200	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/2/9/295221.webp
b3c4d5e6-7f8a-9b0c-1d2e-3f4a5b6c7d8e	Router DeWalt DW621	Professional router for precise woodworking.	5200	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/m/a/makita_hm1512_1.jpg
c5d6e7f8-9a0b-1c2d-3e4f-5a6b7c8d9e0f	Cordless Screwdriver Makita DF330DWE	Compact cordless screwdriver with two speeds and reverse.	2500	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/1/4/14-028_001.webp
d7e8f9a0-1b2c-3d4e-5f6a-7b8c9d0e1f2a	Laser Level Bosch GLL 2-15	Compact laser level for precise alignment and marking.	3500	https://i.allo.ua/media/catalog/product/cache/3/small_image/212x184/9df78eab33525d08d6e5fb8d27136e95/1/0/1019579dsasc.jpg
\.


--
-- Data for Name: sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sales ("Id", "ProductCode", "CustomerId", "Quantity", "SaleDate", "TotalPrice") FROM stdin;
48d31347-8bd2-45d5-8937-b30de5e5a3a5	a3b4c5d6-7e8f-4a0b-1c2d-3e4f5a6b7c8d	9686fb9a-e0d6-467d-be02-0cce6e42a3bb	1	2025-05-01 17:02:45.761647+03	3200
\.


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.settings ("Id", "StartDate", "EndDate", "DatabaseStoragePath") FROM stdin;
\.


--
-- Data for Name: stocks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stocks ("Id", "ProductCode", "SupplierId", "Quantity", "ArrivalDate") FROM stdin;
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5b6	c4a8b1e2-5d9e-4d1a-9b7a-8d5e6f1e6a62	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	10	2025-04-01 00:00:00+03
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5b7	c1a2c3d4-8b2a-4a8b-7a3b-4a5f6d7a8b9c	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	15	2025-04-02 00:00:00+03
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5b8	d7e8f9a0-1a2b-3c4d-5e6f-7a8b9c0d1e2f	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	20	2025-04-03 00:00:00+03
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5b9	a3b4c5d6-7e8f-4a0b-1c2d-3e4f5a6b7c8d	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	25	2025-04-04 00:00:00+03
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5ba	e9f0a1b2-3c4d-5e6f-7a8b-9c0d1e2f3a4b	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	30	2025-04-05 00:00:00+03
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5bc	a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	40	2025-04-07 00:00:00+03
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5bd	b3c4d5e6-7f8a-9b0c-1d2e-3f4a5b6c7d8e	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	50	2025-04-08 00:00:00+03
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5be	c5d6e7f8-9a0b-1c2d-3e4f-5a6b7c8d9e0f	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	5	2025-04-09 00:00:00+03
f8e9c7d6-5e7f-4d9a-a6b7-c1d2e3f4a5bf	d7e8f9a0-1b2c-3d4e-5f6a-7b8c9d0e1f2a	f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	0	2025-04-10 00:00:00+03
\.


--
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliers ("Id", "FullName", "Phone", "CompanyName", "Adress") FROM stdin;
f1a2b3c4-5d6e-7f8a-9b0c-1d2e3f4a5b6c	Бойцов Буй Бойцовович	0996660087	Бойцовский клуб	123 Supplier St, City, Country
\.


--
-- Name: settings_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."settings_Id_seq"', 1, false);


--
-- Name: __EFMigrationsHistory PK___EFMigrationsHistory; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."__EFMigrationsHistory"
    ADD CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId");


--
-- Name: admins PK_admins; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins
    ADD CONSTRAINT "PK_admins" PRIMARY KEY ("Id");


--
-- Name: carts PK_carts; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT "PK_carts" PRIMARY KEY ("Id");


--
-- Name: customers PK_customers; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT "PK_customers" PRIMARY KEY ("Id");


--
-- Name: logs PK_logs; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.logs
    ADD CONSTRAINT "PK_logs" PRIMARY KEY ("Id");


--
-- Name: managers PK_managers; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.managers
    ADD CONSTRAINT "PK_managers" PRIMARY KEY ("Id");


--
-- Name: orders PK_orders; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT "PK_orders" PRIMARY KEY ("Id");


--
-- Name: productSuppliers PK_productSuppliers; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."productSuppliers"
    ADD CONSTRAINT "PK_productSuppliers" PRIMARY KEY ("Id");


--
-- Name: productions PK_productions; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productions
    ADD CONSTRAINT "PK_productions" PRIMARY KEY ("Id");


--
-- Name: products PK_products; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT "PK_products" PRIMARY KEY ("Id");


--
-- Name: sales PK_sales; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT "PK_sales" PRIMARY KEY ("Id");


--
-- Name: settings PK_settings; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.settings
    ADD CONSTRAINT "PK_settings" PRIMARY KEY ("Id");


--
-- Name: stocks PK_stocks; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT "PK_stocks" PRIMARY KEY ("Id");


--
-- Name: suppliers PK_suppliers; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT "PK_suppliers" PRIMARY KEY ("Id");


--
-- Name: IX_carts_OrderId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_carts_OrderId" ON public.carts USING btree ("OrderId");


--
-- Name: IX_carts_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_carts_ProductCode" ON public.carts USING btree ("ProductCode");


--
-- Name: IX_orders_AdminId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_orders_AdminId" ON public.orders USING btree ("AdminId");


--
-- Name: IX_orders_CustomerId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_orders_CustomerId" ON public.orders USING btree ("CustomerId");


--
-- Name: IX_orders_ManagerId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_orders_ManagerId" ON public.orders USING btree ("ManagerId");


--
-- Name: IX_productSuppliers_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_productSuppliers_ProductCode" ON public."productSuppliers" USING btree ("ProductCode");


--
-- Name: IX_productSuppliers_SupplierId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_productSuppliers_SupplierId" ON public."productSuppliers" USING btree ("SupplierId");


--
-- Name: IX_productions_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_productions_ProductCode" ON public.productions USING btree ("ProductCode");


--
-- Name: IX_sales_CustomerId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_sales_CustomerId" ON public.sales USING btree ("CustomerId");


--
-- Name: IX_sales_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_sales_ProductCode" ON public.sales USING btree ("ProductCode");


--
-- Name: IX_stocks_ProductCode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_stocks_ProductCode" ON public.stocks USING btree ("ProductCode");


--
-- Name: IX_stocks_SupplierId; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "IX_stocks_SupplierId" ON public.stocks USING btree ("SupplierId");


--
-- Name: carts FK_carts_orders_OrderId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT "FK_carts_orders_OrderId" FOREIGN KEY ("OrderId") REFERENCES public.orders("Id") ON DELETE CASCADE;


--
-- Name: carts FK_carts_products_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT "FK_carts_products_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.products("Id") ON DELETE CASCADE;


--
-- Name: orders FK_orders_admins_AdminId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT "FK_orders_admins_AdminId" FOREIGN KEY ("AdminId") REFERENCES public.admins("Id");


--
-- Name: orders FK_orders_customers_CustomerId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT "FK_orders_customers_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES public.customers("Id") ON DELETE CASCADE;


--
-- Name: orders FK_orders_managers_ManagerId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT "FK_orders_managers_ManagerId" FOREIGN KEY ("ManagerId") REFERENCES public.managers("Id") ON DELETE RESTRICT;


--
-- Name: productSuppliers FK_productSuppliers_products_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."productSuppliers"
    ADD CONSTRAINT "FK_productSuppliers_products_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.products("Id") ON DELETE CASCADE;


--
-- Name: productSuppliers FK_productSuppliers_suppliers_SupplierId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."productSuppliers"
    ADD CONSTRAINT "FK_productSuppliers_suppliers_SupplierId" FOREIGN KEY ("SupplierId") REFERENCES public.suppliers("Id") ON DELETE CASCADE;


--
-- Name: productions FK_productions_products_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productions
    ADD CONSTRAINT "FK_productions_products_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.products("Id") ON DELETE CASCADE;


--
-- Name: sales FK_sales_customers_CustomerId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT "FK_sales_customers_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES public.customers("Id") ON DELETE CASCADE;


--
-- Name: sales FK_sales_products_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT "FK_sales_products_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.products("Id") ON DELETE RESTRICT;


--
-- Name: stocks FK_stocks_products_ProductCode; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT "FK_stocks_products_ProductCode" FOREIGN KEY ("ProductCode") REFERENCES public.products("Id") ON DELETE CASCADE;


--
-- Name: stocks FK_stocks_suppliers_SupplierId; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stocks
    ADD CONSTRAINT "FK_stocks_suppliers_SupplierId" FOREIGN KEY ("SupplierId") REFERENCES public.suppliers("Id") ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

