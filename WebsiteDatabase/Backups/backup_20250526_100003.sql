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
027e1b6f-e6df-4169-acd8-72fd28d7cad2	92f4a54a-e1e1-49a0-85cd-6af776fb3421	a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d	1
c2c14935-9496-4eed-94c7-e1b9a8ef2f3f	507de13c-0f4a-4b3f-9b24-eeaed443ac49	b3c4d5e6-7f8a-9b0c-1d2e-3f4a5b6c7d8e	1
95b71fea-5cb1-4d2c-b041-8f9d79656d59	db2eb3dd-3090-4c49-9952-12bbe1b60745	b3c4d5e6-7f8a-9b0c-1d2e-3f4a5b6c7d8e	1
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers ("Id", "FullName", "Phone", "Email", "PasswordHash", "Role", "OrdersCount") FROM stdin;
df2ac111-7fc4-4985-b500-38bffe14dbb0	Романюк Богдан Олександрович	0991119901	romanyk@gmail.com	$2a$11$hO044rXav6OiZ5CuwTQ9ouGjbC7/a/JwMklfQJK174L7HRR2Z0yJW	Customer	0
9686fb9a-e0d6-467d-be02-0cce6e42a3bb	Сергей Сергеев Анатольевич	0998889779	customer1@gmail.com	$2a$11$4rGj3LNQAxg5EKH8l1arzeSMw1FWrphN3pAEDU5lBDC/MT3tj9b3u	Customer	0
806b3180-4dbc-4ac5-bc03-79cc9da5a0a7	Сергей Сергеев Анатольевич	0998889779	customer1@gmail.com	$2a$11$E.BkHXAp/QSqJtMn0OOwpe/447ldK18HOKAcdEJhI2GmIgHFYS9hm	Customer	0
83161d6e-4521-4bef-84a8-c1ad623e6fec	Челін Максим Вікторович	0995761231	customer3@gmail.com	$2a$11$C3Xz627FhxDQiyPwcb7Rt.e1cMOq.nCPxj.LLjvLjXZU1Kjcsg9uS	Customer	2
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
30b3865b-a032-4f66-a44e-93b6141e23aa	unknown	Read all suppliers	2025-05-03 11:36:42+03
e5377ef1-8499-49ea-ac2b-c2a23fa86df4	unknown	Read all suppliers	2025-05-03 11:52:38+03
f279efa4-c1ca-4614-824c-1ff7713e36cf	unknown	Read all suppliers	2025-05-03 11:53:31+03
bea4aa8b-04f4-433a-a323-377ea5e981e0	unknown	Read all suppliers	2025-05-03 11:53:40+03
86ae6fb4-21e1-4dd8-b0ff-dd83818680a2	unknown	Read all suppliers	2025-05-03 12:15:26+03
c1c9ea5e-550b-4e22-a769-739c6fa7da5f	unknown	Read all suppliers	2025-05-03 12:22:54+03
3a25fee1-dad1-4788-9708-a9a9d2c98633	unknown	Read all suppliers	2025-05-03 12:24:24+03
88798b6c-0517-422c-95f3-39f4d100de1e	unknown	Read all suppliers	2025-05-04 15:50:43+03
840716b9-4336-4b5c-9521-2ab530aa75e0	unknown	Read stock	2025-05-04 15:50:43+03
16eac0d4-3e1d-4b80-9965-7feec66c9c53	unknown	Read production	2025-05-04 15:50:55+03
e82f7dd4-4639-44cc-b4ed-63a0def35645	unknown	Read all sales	2025-05-04 15:51:10+03
4f55dba1-9559-40c6-a8c1-376a9bb712ad	unknown	Read product settings	2025-05-04 15:51:15+03
367b8104-9ae7-4f77-985e-390da3685a43	unknown	Read all customers	2025-05-04 15:51:25+03
cd771995-3048-478b-9e8f-1f729fbc1d8b	unknown	Read managers	2025-05-04 15:51:37+03
bb2b29c9-9970-49ca-a10b-829ce2c92b5b	unknown	Read all suppliers	2025-05-04 15:51:42+03
bbef2a57-1f8e-4180-9ffc-116911ecb43b	unknown	Read all sales	2025-05-04 15:53:45+03
850a9160-37cb-478a-9f25-7c213dbb37a3	unknown	Read managers	2025-05-04 16:02:05+03
196dc0e2-5370-463c-b1b4-167e2e374936	unknown	Read product settings	2025-05-04 16:05:15+03
fe4627b8-56f4-49d3-b04e-44eddc645714	unknown	Read managers	2025-05-04 16:11:11+03
6de6cf16-eb47-4827-8674-b94966f634c2	bul@gmail.com	Read all sales	2025-05-04 16:14:32+03
3dcee029-d4ee-43f4-a4d8-65a0a57e98e4	unknown	Read all suppliers	2025-05-04 16:20:34+03
1c154ac2-5a6c-4e8f-95c4-154c77b1f10b	unknown	Read production	2025-05-05 12:42:46+03
80751591-dbdd-4084-bab3-8711080c950a	unknown	Read all products	2025-05-05 14:21:37+03
3db5b716-a0b4-4636-a259-558d618c2a58	unknown	Read products sorted to high	2025-05-05 14:30:32+03
0212694d-5683-4102-aebf-9073d764a8fc	unknown	Read products sorted to low	2025-05-05 14:30:41+03
8e0ad300-4aeb-446b-93d2-68b5e94533d2	unknown	Read products in stock	2025-05-05 14:30:45+03
bf8ea8e8-89f3-4798-807e-1c29a319f2e0	unknown	Read managers	2025-05-05 14:33:20+03
410d28d9-6ee8-4da3-aa3a-fe671915b315	unknown	Read all products	2025-05-05 14:33:39+03
9c43d526-727a-4ed8-ba02-f358aa2e1140	unknown	Read all products	2025-05-05 15:07:23+03
49d01030-55c5-4aea-9c34-7109fdf700e7	unknown	Read all products	2025-05-05 15:07:24+03
b9e8f9dd-1ca1-487b-bce6-a033fa48a57e	unknown	Read managers	2025-05-05 15:07:25+03
0463699d-012f-4d0b-ab4d-0836464f25cc	unknown	Read managers	2025-05-06 08:56:38+03
a48bcd5c-d8e6-4bc3-81df-da1ee84770cd	unknown	Read managers	2025-05-06 08:56:51+03
c436476c-025a-4c0f-943f-701f27525219	unknown	Read all products	2025-05-06 08:58:00+03
b9ee2b5a-be0a-46fe-9241-3c89625002ec	unknown	Read all products	2025-05-06 08:58:29+03
8c6d7c8a-e920-4a04-a7f9-2ec918a1c08c	unknown	Read all products	2025-05-06 08:58:31+03
5054f0a1-d914-412f-a8f3-9cc779aedfab	unknown	Read all products	2025-05-06 08:58:32+03
b7479120-810f-4266-bb2e-45b5208f7bb7	unknown	Read all products	2025-05-06 08:58:33+03
be85103e-1d65-4fb9-8d15-0c7c79ef0191	unknown	Read all products	2025-05-06 08:58:58+03
972fb100-5f81-4d99-bcff-b1016b5e03a8	unknown	Read all products	2025-05-06 13:11:44+03
f05759e7-4a02-4007-8f6a-ef6b13487002	unknown	Read managers	2025-05-06 13:11:47+03
22e05520-5710-438f-9f65-db9e00a71ea6	unknown	Create order	2025-05-06 13:11:55+03
b86d92a0-85a1-4627-bd79-529056b722d2	unknown	Read managers	2025-05-06 13:12:52+03
8f57d385-d987-41e2-969f-474f093f1cd4	unknown	Read all products	2025-05-06 13:18:32+03
373b8d6f-3307-4fdd-94bf-d6b0692fd244	unknown	Read managers	2025-05-06 13:18:36+03
7d08c541-0c79-4a92-9e4a-8bee70cb50fc	unknown	Create order	2025-05-06 13:18:45+03
f49ac375-4155-41aa-9d00-48b4bee4a8b7	unknown	Read managers	2025-05-06 13:21:11+03
29010405-ded4-4308-8c39-bbd731d3a9e0	unknown	Read all customers	2025-05-06 13:23:24+03
f053ae3b-07a9-4ef7-bf82-a174c293e05f	unknown	Read all customers	2025-05-06 13:26:22+03
577d8807-7b98-4bda-8ca0-bb0f5cf86033	unknown	Read all customers	2025-05-06 13:40:36+03
10be0adb-7b1a-4c28-950d-431c056f245c	unknown	Read all products	2025-05-06 14:58:39+03
152361fe-c78b-42e5-9d64-1689a2dd189d	unknown	Read all products	2025-05-06 15:02:06+03
a40b9dc5-63c8-4a88-a1c4-4500eaed5353	unknown	Read all products	2025-05-06 15:02:19+03
fbcf3690-2a96-40a8-8769-fd4e75ff3e17	unknown	Read products sorted to high	2025-05-06 15:04:14+03
dd50c9f7-3db3-4381-a0d6-7db856cc62e9	unknown	Read products sorted to low	2025-05-06 15:04:16+03
cad3377f-b777-4325-8b59-67e774e49e78	unknown	Read products sorted to low	2025-05-06 15:04:22+03
14991033-bb93-4e8a-8a8f-7d5cadc1e73a	unknown	Read products sorted to high	2025-05-06 15:04:23+03
cd2de753-d388-46ad-9f9a-57084c49f4f8	unknown	Read products sorted to high	2025-05-06 15:04:25+03
159035f6-b120-4240-b5ad-681ad0aea1f5	unknown	Read products sorted to high	2025-05-06 15:04:28+03
91249f1a-9fe8-47ca-b5af-5ebb60df2c26	unknown	Read products sorted to high	2025-05-06 15:04:29+03
cbfeb7c9-849d-4efe-aeba-32ba1815f8f1	unknown	Read products sorted to low	2025-05-06 15:05:13+03
ebe4fb1a-eaf1-4f32-94dc-f88cfb05014f	unknown	Read products in stock	2025-05-06 15:05:15+03
bf620b6d-778b-448e-ae93-86a47e5f24fc	unknown	Read all products	2025-05-06 15:05:21+03
b706d297-93d8-46af-bf5a-d06d2ea8386e	unknown	Read products in stock	2025-05-06 15:07:46+03
c340d480-212c-4809-befb-fab3bab4b3b0	unknown	Read products sorted to high	2025-05-06 15:07:48+03
ba8a7d42-c10d-4d2e-a178-4abe9d1e46ff	unknown	Read all products	2025-05-06 15:07:48+03
3f46e3d9-a49d-48bb-947a-e005f23a77d4	unknown	Read products sorted to low	2025-05-06 15:10:32+03
b1e74b20-2b41-44d5-995d-b85a65d34484	unknown	Read products sorted to high	2025-05-06 15:10:37+03
6803be04-0f90-4db6-aae3-94c13d87e00d	unknown	Read all products	2025-05-06 18:57:33+03
640e9444-b51d-4787-910b-898000dfdc36	unknown	Read all suppliers	2025-05-06 20:32:59+03
30a4df92-da05-4402-9faf-9027e3f17f7b	bul@gmail.com	Read product settings	2025-05-06 20:46:17+03
6cfc04ff-801d-4574-8ab1-6cab12794bb0	bul@gmail.com	Read all sales	2025-05-06 20:46:32+03
75ef53db-7e19-4511-9b87-3c4fd408a3ca	bul@gmail.com	Read product settings	2025-05-06 20:46:36+03
b5f9df2d-06ea-4a6a-abc7-0aa73c8d0400	customer1@gmail.com	Read all products	2025-05-07 07:07:54+03
be921c77-18b2-43dc-a1a5-fce63c64963b	customer1@gmail.com	Read managers	2025-05-07 07:09:32+03
9343fb86-20b5-44b0-ac6e-bc5fcc3e2e44	customer1@gmail.com	Read managers	2025-05-07 07:09:35+03
c29b43ad-e856-4e08-b2a8-42b8aa8ee9ba	customer1@gmail.com	Read all products	2025-05-07 07:09:48+03
e3565e95-8f3c-41c1-8ef6-7f1538c217fe	bul@gmail.com	Read product settings	2025-05-07 07:10:41+03
c2e00631-6225-441f-a88a-eff743ebc180	bul@gmail.com	Read stock	2025-05-07 07:10:47+03
2e040205-41a3-42f7-b1fc-392ad78febe2	bul@gmail.com	Read all sales	2025-05-07 07:10:53+03
25893d23-ceab-45ac-a7bf-843ad84b436b	bul@gmail.com	Read product settings	2025-05-07 07:11:00+03
4f9117c5-6db5-45c6-9cb9-968b9efaee8c	bul@gmail.com	Read production	2025-05-07 07:11:02+03
19753d57-4511-4ac8-ab99-c49e75fa5df3	bul@gmail.com	Read all customers	2025-05-07 07:11:04+03
a6d9a0e9-ecc5-42ff-ad31-bd4ff1e1d256	bul@gmail.com	Read all customers	2025-05-07 07:12:12+03
507a09f7-56bb-4668-9c21-44124254726e	bul@gmail.com	Read managers	2025-05-07 07:12:28+03
4f7a1709-5dee-4faa-ac1d-c77a58f1b69d	bul@gmail.com	Read all suppliers	2025-05-07 07:12:37+03
bf29e7b7-221b-4043-b197-c34494feba35	bul@gmail.com	Read backups	2025-05-07 07:13:58+03
aa7f4b97-a7c3-400a-8f27-28e4a7f41f98	customer3@gmail.com	Read all products	2025-05-07 07:14:37+03
f7c1fb6b-d1c0-48ae-b3b7-0858e5b17bed	customer3@gmail.com	Read products sorted to high	2025-05-07 07:21:13+03
f6938261-9057-4363-9722-55f3f48775af	customer3@gmail.com	Read all products	2025-05-07 07:21:15+03
05e3a913-0f2c-465e-bef1-4c046605cddb	customer3@gmail.com	Read all products	2025-05-07 07:21:57+03
40193480-570a-4a06-9c5f-609d1c228ebe	customer3@gmail.com	Read products sorted to high	2025-05-07 07:22:09+03
8f347386-5813-4221-a688-0f5615002f7c	customer3@gmail.com	Read products sorted to high	2025-05-07 07:22:35+03
15368cd3-6016-46c9-9d66-de9bb96e5c7f	customer3@gmail.com	Read products sorted to low	2025-05-07 07:22:38+03
b6654261-2c37-4908-b6f7-6d8551598f7a	customer3@gmail.com	Read products in stock	2025-05-07 07:22:40+03
a67b034c-2ad1-4eb0-8139-0dd11f6319d7	customer3@gmail.com	Read all products	2025-05-07 07:22:46+03
c7f36fd0-c0d2-4aa3-9903-502458ca3fba	customer3@gmail.com	Read managers	2025-05-07 07:23:01+03
d36c0313-1362-405e-ac49-3f204ed7d46e	customer3@gmail.com	Create order	2025-05-07 07:23:24+03
8936cd59-722e-4581-bafc-0b98c8d177f9	customer3@gmail.com	Read all products	2025-05-07 07:24:38+03
a9fdd441-cd38-48c1-947f-463fe2000ca3	manager1@gmail.com	Read product settings	2025-05-07 07:26:19+03
56b502a5-7b12-4c19-be4a-d35ee0d92ae6	manager1@gmail.com	Read stock	2025-05-07 07:29:05+03
f4a5fa20-d183-4791-90f4-cc605ba6c7ee	manager1@gmail.com	Read high of stock	2025-05-07 07:29:24+03
722e60ea-ec30-4fc5-ab98-d4b0f0c30772	manager1@gmail.com	Read all sales	2025-05-07 07:29:56+03
fef3c05d-f9f6-486e-84d1-1a8b0ac17a42	manager1@gmail.com	Read product settings	2025-05-07 07:31:00+03
58fb1098-b904-4cb5-b9ed-464b113be3ac	manager1@gmail.com	Read all suppliers	2025-05-07 07:31:09+03
025815cd-3f65-41ef-8935-b684073b58f3	manager1@gmail.com	Read all customers	2025-05-07 07:31:20+03
6ccff7ae-a202-4202-8301-661ec62c7b80	manager1@gmail.com	Read all customers	2025-05-07 07:33:13+03
937849eb-dc2c-43e2-b0d6-d12bf6fa759c	bul@gmail.com	Read product settings	2025-05-07 07:33:26+03
d75cd49a-83c8-46ef-a9b0-4cf8a2b9677f	bul@gmail.com	Read backups	2025-05-07 07:33:30+03
caf1c970-7709-45fa-b08d-c4c7d40f6ce2	bul@gmail.com	Read all suppliers	2025-05-07 07:35:18+03
8dd1d878-bfef-4b9f-89fa-051b929c3cd9	bul@gmail.com	Create supplier	2025-05-07 07:35:34+03
2783383c-c9b1-4148-be66-88be85fb5c80	bul@gmail.com	Read all suppliers	2025-05-07 07:35:34+03
29a32e39-b04a-4522-a0ae-0fb7ca6673ee	bul@gmail.com	Read backups	2025-05-07 07:35:38+03
ee6d66a1-6766-46c2-b2b8-493097b71c9a	bul@gmail.com	Read backups	2025-05-07 09:07:52+03
befa0039-072f-48a8-8618-6a1d91ad2b98	bul@gmail.com	Read product settings	2025-05-19 09:36:03+03
22ef4612-eaa4-4f82-81f7-c25f0aaed769	bul@gmail.com	Read backups	2025-05-19 09:36:12+03
d24c282f-9c86-4381-90f2-3eba25b1d8c5	customer3@gmail.com	Read all products	2025-05-20 19:45:04+03
695fe128-c40d-427b-9801-e8c5accafc63	manager1@gmail.com	Read product settings	2025-05-20 19:46:30+03
c0f57583-437b-410e-9603-e1ddfc6a856f	manager1@gmail.com	Read product settings	2025-05-20 21:50:58+03
743e0fde-3a16-4d4a-b418-3e6a08eaff4a	manager1@gmail.com	Read all suppliers	2025-05-20 21:51:01+03
20197920-ef80-4ae1-99fe-62f73dae597b	manager1@gmail.com	Read all suppliers	2025-05-20 21:56:08+03
8cf1dbc2-0e83-4fbc-8722-dac3df2d127a	bul@gmail.com	Read product settings	2025-05-20 21:56:49+03
1bb88834-29cd-4fa1-a302-b53274655afe	bul@gmail.com	Read all suppliers	2025-05-20 21:56:54+03
ea6624c6-c72d-4749-ad2b-405a68226d5a	bul@gmail.com	Create supplier	2025-05-20 21:58:00+03
104174c0-cd9f-4fb4-8d33-c08ce457ef50	bul@gmail.com	Read all suppliers	2025-05-20 21:58:00+03
d1ac12eb-6b7f-4e4c-97b3-7c68c69295c9	bul@gmail.com	Read production	2025-05-20 21:58:13+03
08863eac-8b3c-4e3b-882a-1b0660d974a3	bul@gmail.com	Read production	2025-05-20 21:59:41+03
32b50f19-cc9d-4607-bb3a-b220d8e436e0	bul@gmail.com	Read production	2025-05-20 22:01:27+03
e16d40b5-099e-4900-a785-6f8960540744	bul@gmail.com	Read production	2025-05-20 22:01:29+03
bda2047a-1393-4648-9c0d-bbc2a8721d4c	bul@gmail.com	Delete production item	2025-05-20 22:02:15+03
6ccf710f-854a-4485-87b2-8f24a9ebfc74	bul@gmail.com	Read production	2025-05-20 22:02:15+03
48311c9a-f66b-49cc-a921-1511a4638538	bul@gmail.com	Read production	2025-05-20 22:02:17+03
bb2d8207-47c8-4581-9766-0f07b9b2283d	bul@gmail.com	Read production	2025-05-20 22:03:22+03
4f7ba93a-bd18-4271-aa82-5df1c476103a	bul@gmail.com	Read production	2025-05-20 22:03:45+03
e64c1c95-453d-453b-a00f-6e71bcf1c052	bul@gmail.com	Read production	2025-05-20 22:04:12+03
ccf528b1-5c41-4670-9e31-e8c830944f04	bul@gmail.com	Read production	2025-05-20 22:08:56+03
cb998981-623f-427a-99ba-7467abab6dac	bul@gmail.com	Read production	2025-05-20 22:09:07+03
1d4e344f-3fbe-4e9f-ae36-4e91575c29d7	bul@gmail.com	Read production	2025-05-20 22:09:15+03
fa4ed893-7840-4fb9-9247-6cd4ef0f33e0	bul@gmail.com	Read production	2025-05-20 22:09:23+03
2efb57cc-6ac4-4464-9bb9-5121a2eb5aff	bul@gmail.com	Read production	2025-05-20 22:09:51+03
8b66f470-5cf1-4aae-b1cb-ceb208ea4c7f	bul@gmail.com	Read production	2025-05-20 22:10:38+03
561775d0-3923-470e-97e0-8317a1e39413	bul@gmail.com	Read production	2025-05-20 22:10:43+03
5f47d7d4-ebd6-4af6-96de-6aa06acc6ce5	bul@gmail.com	Read production	2025-05-20 22:12:08+03
2f7cf4bf-88d2-4209-8d4f-eeb49b62244e	bul@gmail.com	Read production	2025-05-20 22:15:49+03
f266a9c8-c925-42bf-9344-41c3774fd3d2	bul@gmail.com	Read production	2025-05-20 22:16:01+03
c845dbf2-930c-4ed1-9a15-ae3c9006e248	bul@gmail.com	Create production item	2025-05-20 22:16:31+03
66ffc795-08e7-48e3-8d27-bf3608127912	bul@gmail.com	Read production	2025-05-20 22:16:31+03
a8c50266-2335-451e-a042-6b6fd7f26376	bul@gmail.com	Read production	2025-05-20 22:17:37+03
bc5c1a11-d98f-411a-b86c-4f896462fa25	bul@gmail.com	Read production	2025-05-20 22:19:26+03
abf65d90-bc55-4bfa-bfe6-0dc22369d354	bul@gmail.com	Read production	2025-05-20 22:21:02+03
7bbafef2-1cd5-45e9-8c2c-b76291076a39	bul@gmail.com	Read production	2025-05-20 22:21:10+03
6f1325fa-3507-4334-a1be-34c685729221	bul@gmail.com	Read production	2025-05-20 22:22:47+03
c49d8107-4f96-4ef5-ad03-a76261003031	bul@gmail.com	Read production	2025-05-20 22:24:03+03
6601cbe6-4504-4e22-8e36-ce32f4d657ba	bul@gmail.com	Read production	2025-05-20 22:28:55+03
9ebfe337-8b03-4979-99fc-a64231e70dca	bul@gmail.com	Read production	2025-05-20 22:32:27+03
6181d1cf-d1f4-472a-8409-bc367f798096	bul@gmail.com	Read production	2025-05-20 22:35:54+03
dd75f814-e669-4f9e-8349-5da09eee5437	bul@gmail.com	Read production	2025-05-20 22:40:18+03
9fae2657-fe64-4fee-9bcc-b421efae9c77	bul@gmail.com	Read production	2025-05-20 22:42:04+03
d66f7561-f374-4d47-b585-a36ec4231683	bul@gmail.com	Read production by date	2025-05-20 22:42:32+03
cc6aa0ce-c879-4b72-bf20-6e90c564dea5	bul@gmail.com	Read production by date	2025-05-20 22:43:20+03
e562750a-fd08-4e6f-84b1-23fefe832d12	bul@gmail.com	Read production	2025-05-20 22:44:17+03
7b3ebe42-4c82-46f2-9625-7b6c6405a4de	bul@gmail.com	Read production by date	2025-05-20 22:44:53+03
8adcab70-2841-4325-927f-1639c1d8c45f	bul@gmail.com	Read production quantity	2025-05-20 22:45:09+03
a9ce4992-e6fb-410f-bb64-8727ff9d2597	bul@gmail.com	Read production	2025-05-20 22:45:16+03
c57c8ccf-c96d-4f33-8f2b-6f45693a3242	bul@gmail.com	Read production	2025-05-20 22:46:19+03
36a44245-b2aa-4d54-98a6-b5a661d13d52	bul@gmail.com	Read production	2025-05-20 22:46:23+03
2bc53a71-4535-456b-97f9-c334e9ff28ed	bul@gmail.com	Read production	2025-05-20 22:46:31+03
42c7b7c2-520b-4af9-9027-4477aca82514	bul@gmail.com	Read production	2025-05-20 22:48:02+03
4fbb6956-1d09-4843-9bce-24ca019d7b74	bul@gmail.com	Read production	2025-05-20 22:48:07+03
73d0f2bf-5f3a-458a-bf6d-514cf8c4d90c	bul@gmail.com	Read production	2025-05-20 22:51:11+03
e6cefad6-6c3b-4d46-8298-f3527929ce38	bul@gmail.com	Read production	2025-05-20 22:51:14+03
be33a4e0-8ba0-4297-812c-e78f34684efd	bul@gmail.com	Read production by code	2025-05-20 22:51:21+03
c90670a9-97e8-48ce-b18b-4cd8c082bbee	bul@gmail.com	Read production	2025-05-20 22:51:30+03
3518c1ce-983b-414f-986c-5fd0111405e1	bul@gmail.com	Delete production item	2025-05-20 22:51:57+03
20fd0439-c4ee-4784-a89a-6c14309336f5	bul@gmail.com	Read production	2025-05-20 22:51:57+03
0f4e8522-e2e1-4735-82a2-009ce37be1a4	bul@gmail.com	Read all suppliers	2025-05-20 22:52:06+03
9ff6e0e8-70ed-47f2-a2df-77deb5872086	bul@gmail.com	Read product settings	2025-05-20 22:52:11+03
dd3f1331-0233-43f3-a173-72f0a19ac5f8	bul@gmail.com	Read stock	2025-05-20 22:52:13+03
b630135c-f695-4b87-96c8-94393244fc60	bul@gmail.com	Read production	2025-05-20 22:52:16+03
2727d6d5-a639-4267-a45d-4b6c067aa55e	bul@gmail.com	Read all sales	2025-05-20 22:52:18+03
2a6ee93d-81b1-4705-a7fd-4aee31aed18a	bul@gmail.com	Read product settings	2025-05-20 22:54:00+03
bad440ca-507f-41ff-aca9-cbd2cd73db36	bul@gmail.com	Read all customers	2025-05-20 22:54:15+03
c6b56cfd-f6de-4395-8569-b14d9c6f225b	bul@gmail.com	Read all customers	2025-05-20 22:57:23+03
f7699365-f12b-4976-83f6-5ab90a92b583	bul@gmail.com	Read all sales	2025-05-20 22:57:26+03
6c426a61-dd4a-4278-b6eb-d78a114817c3	bul@gmail.com	Read sales by customer	2025-05-20 22:57:48+03
e07b4a7e-0584-4d50-9296-4897606f9902	bul@gmail.com	Read top sales	2025-05-20 22:57:54+03
a79e29f0-a3fa-48cb-b8f1-c5b358163bb0	bul@gmail.com	Read all sales	2025-05-20 22:57:57+03
3458eec6-eacb-4ad2-bf38-a88929c3de21	bul@gmail.com	Read all suppliers	2025-05-20 22:58:03+03
6c369e54-c558-4883-87b7-d43d5711d02e	bul@gmail.com	Read backups	2025-05-20 22:58:06+03
969cca23-cc86-4845-81ff-90172d71a603	bul@gmail.com	Read product settings	2025-05-20 23:00:23+03
35db18f0-0350-44cd-9a18-c7354f11bc97	bul@gmail.com	Read backups	2025-05-20 23:00:26+03
62754b23-87a0-42ff-b07c-2ed3bf91370f	unknown	Restore database state from list	2025-05-20 23:15:34+03
6cab2c72-bd85-4ea9-b9e1-0bc952683846	bul@gmail.com	Read all suppliers	2025-05-20 23:15:39+03
d6e4aa7f-2c11-41d9-abcf-7d881c1d7089	bul@gmail.com	Read product settings	2025-05-26 06:58:48+03
f6181a9e-c8df-47d7-9dab-d669ea83c7c5	bul@gmail.com	Read stock	2025-05-26 06:58:55+03
4524a14b-ef9f-43d2-bfd5-dde4a4e28be1	bul@gmail.com	Read all sales	2025-05-26 06:58:59+03
0b0a9c05-a4a5-4f6a-94ea-b0dbdd479ca1	bul@gmail.com	Read all suppliers	2025-05-26 06:59:05+03
cc2cad1e-f287-4536-bbb7-d8c2ebda516e	bul@gmail.com	Read backups	2025-05-26 06:59:29+03
75d4f22e-19dc-4b61-92eb-c6ea16e03a75	bul@gmail.com	Read all suppliers	2025-05-26 06:59:36+03
143256ed-3ecb-4bb9-ae14-2da270e922fa	bul@gmail.com	Create supplier	2025-05-26 06:59:47+03
533265e3-458c-4c51-b4b4-d9a028f4064b	bul@gmail.com	Read all suppliers	2025-05-26 06:59:47+03
4bc8ae60-faf4-4460-b069-799870cb4ccc	bul@gmail.com	Delete supplier	2025-05-26 06:59:57+03
7c636b3b-636d-495c-a818-5bcbc92e815a	bul@gmail.com	Read all suppliers	2025-05-26 06:59:57+03
c116f08b-3207-420c-8e87-e00c8ea208a2	bul@gmail.com	Read backups	2025-05-26 07:00:00+03
\.


--
-- Data for Name: managers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.managers ("Id", "FullName", "Phone", "Email", "PasswordHash", "Role", "OrderCount") FROM stdin;
228a532a-3342-44ea-9d0c-10f362468c25	Яков Виктор Викторович	0990101988	manager1@gmail.com	$2a$11$bpce8m2uXHm81x2Btgz4fOX6/acO/07Rmwwlk8ySe5vGbWe6rrY22	Manager	0
262bfcd0-dd0d-4ce6-83a0-f858ed9ebf7e	Симонов Павел Техников	0998761122	manager2@gmail.com	$2a$11$bWeXnRDDQOGQajqTCoos1uKoXxVs29iTPlRBEd//ujurLVLwuuIRy	Manager	3
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders ("Id", "CustomerId", "ManagerId", "OrderDate", "PaymentMethod", "DeliveryMethod", "Implementation", "AdminId") FROM stdin;
85c5ff8b-b733-454f-95fc-16771a93483d	df2ac111-7fc4-4985-b500-38bffe14dbb0	262bfcd0-dd0d-4ce6-83a0-f858ed9ebf7e	2025-04-30 22:50:44.411679+03	paypal	novapost	In process	\N
21804b7d-34df-4d69-8079-8a098bd4e07d	df2ac111-7fc4-4985-b500-38bffe14dbb0	228a532a-3342-44ea-9d0c-10f362468c25	2025-05-01 01:47:42.325718+03	applepay	ukrpost	In process	\N
04948359-26f4-4d5e-b62d-936172bd5912	9686fb9a-e0d6-467d-be02-0cce6e42a3bb	228a532a-3342-44ea-9d0c-10f362468c25	2025-05-01 12:40:45.564352+03	applepay	novapost	Done	\N
92f4a54a-e1e1-49a0-85cd-6af776fb3421	9686fb9a-e0d6-467d-be02-0cce6e42a3bb	262bfcd0-dd0d-4ce6-83a0-f858ed9ebf7e	2025-05-06 16:11:55.083816+03	card	ukrpost	In process	\N
507de13c-0f4a-4b3f-9b24-eeaed443ac49	83161d6e-4521-4bef-84a8-c1ad623e6fec	262bfcd0-dd0d-4ce6-83a0-f858ed9ebf7e	2025-05-06 16:18:45.42208+03	paypal	novapost	In process	\N
db2eb3dd-3090-4c49-9952-12bbe1b60745	83161d6e-4521-4bef-84a8-c1ad623e6fec	262bfcd0-dd0d-4ce6-83a0-f858ed9ebf7e	2025-05-07 10:23:23.981994+03	applepay	novapost	In process	\N
\.


--
-- Data for Name: productSuppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."productSuppliers" ("Id", "ProductCode", "SupplierId", "Price") FROM stdin;
3a3a9176-8d67-40a7-b97a-f9d5c012a210	a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d	adffef4e-4d91-4a0c-8d2a-537c1681e2f5	3300
e93d0d4b-88dc-4a78-83bc-32094d66e34b	a3b4c5d6-7e8f-4a0b-1c2d-3e4f5a6b7c8d	adffef4e-4d91-4a0c-8d2a-537c1681e2f5	4837
3c1bcb64-40f2-44a8-bd63-76aa90c086b4	b3c4d5e6-7f8a-9b0c-1d2e-3f4a5b6c7d8e	5b7c9a68-507d-43df-8614-b104351242d1	3866
\.


--
-- Data for Name: productions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.productions ("Id", "ProductCode", "Quantity", "StartDate", "EndDate") FROM stdin;
f3eb17d6-7e76-4437-942f-d6b97a0f7460	a3b4c5d6-7e8f-4a0b-1c2d-3e4f5a6b7c8d	15	2025-05-03 01:01:22.391133+03	2025-05-12 01:01:22.391133+03
b2521a39-cae3-4ce0-a618-d112b38ab0d9	b3c4d5e6-7f8a-9b0c-1d2e-3f4a5b6c7d8e	34	2025-04-29 01:01:22.391133+03	2025-05-13 01:01:22.391133+03
ae123456-9b8f-4c3e-95cd-7627e1112233	c1a2c3d4-8b2a-4a8b-7a3b-4a5f6d7a8b9c	22	2025-05-06 01:01:22.391133+03	2025-05-16 01:01:22.391133+03
be987654-2f4e-4834-94aa-3c1d34fa4567	c4a8b1e2-5d9e-4d1a-9b7a-8d5e6f1e6a62	30	2025-05-07 01:01:22.391133+03	2025-05-17 01:01:22.391133+03
ce246810-3f2a-4c2d-bc1a-89a34bcf6789	c5d6e7f8-9a0b-1c2d-3e4f-5a6b7c8d9e0f	40	2025-05-09 01:01:22.391133+03	2025-05-19 01:01:22.391133+03
de135791-4a5b-6c7d-8e9f-0a1b2c3d4e5f	d7e8f9a0-1a2b-3c4d-5e6f-7a8b9c0d1e2f	18	2025-05-10 01:01:22.391133+03	2025-05-20 01:01:22.391133+03
ee098765-5e4d-3c2b-1a0f-9e8d7c6b5a4f	d7e8f9a0-1b2c-3d4e-5f6a-7b8c9d0e1f2a	25	2025-05-11 01:01:22.391133+03	2025-05-21 01:01:22.391133+03
fe567890-6d7e-8f9a-0b1c-2d3e4f5a6b7c	e9f0a1b2-3c4d-5e6f-7a8b-9c0d1e2f3a4b	32	2025-05-12 01:01:22.391133+03	2025-05-22 01:01:22.391133+03
3ce71838-5946-4ac1-9f6f-532b04db4912	a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d	27	2025-05-06 00:00:00+03	2025-05-14 00:00:00+03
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
a2f0a1b2-3c4d-5e6f-7a8b-9c0d1e2f3a4b	a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d	9686fb9a-e0d6-467d-be02-0cce6e42a3bb	1	2025-05-01 10:15:00+03	4200
b3f1c2d3-4e5f-6a7b-8c9d-0e1f2a3b4c5d	a3b4c5d6-7e8f-4a0b-1c2d-3e4f5a6b7c8d	83161d6e-4521-4bef-84a8-c1ad623e6fec	2	2025-05-03 14:45:00+03	6400
c4a2d3e4-5f6a-7b8c-9d0e-1f2a3b4c5d6e	b3c4d5e6-7f8a-9b0c-1d2e-3f4a5b6c7d8e	df2ac111-7fc4-4985-b500-38bffe14dbb0	1	2025-05-04 09:30:00+03	5200
d5b3e4f5-6a7b-8c9d-0e1f-2a3b4c5d6e7f	d7e8f9a0-1a2b-3c4d-5e6f-7a8b9c0d1e2f	9686fb9a-e0d6-467d-be02-0cce6e42a3bb	3	2025-05-06 16:10:00+03	8400
e6c4f5a6-7b8c-9d0e-1f2a-3b4c5d6e7f80	e9f0a1b2-3c4d-5e6f-7a8b-9c0d1e2f3a4b	df2ac111-7fc4-4985-b500-38bffe14dbb0	2	2025-05-08 12:00:00+03	5400
f7d5a6b7-8c9d-0e1f-2a3b-4c5d6e7f8091	c5d6e7f8-9a0b-1c2d-3e4f-5a6b7c8d9e0f	83161d6e-4521-4bef-84a8-c1ad623e6fec	1	2025-05-10 11:20:00+03	2500
a8e6b7c8-9d0e-1f2a-3b4c-5d6e7f8091a2	c1a2c3d4-8b2a-4a8b-7a3b-4a5f6d7a8b9c	9686fb9a-e0d6-467d-be02-0cce6e42a3bb	1	2025-05-11 08:50:00+03	4500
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
a713f271-9222-4f7f-9abb-20afd3b21352	sadasdsa	08453454	asdgfggg	oifdsfsdfsdfsd
5b7c9a68-507d-43df-8614-b104351242d1	Ivan Petrov	+380631112233	ToolImport Ltd.	Kyiv, Khreshchatyk 12
adffef4e-4d91-4a0c-8d2a-537c1681e2f5	Anna Ivanova	+380671234567	BuildTools UA	Lviv, Shevchenka 22
30d69a16-c933-45b0-8209-1d6b2704f933	Serhii Bondarenko	+380501112233	ProfiTech Group	Dnipro, Haharina 101
951733ed-2ffb-4c25-801c-fe7dd9e96025	Lysenko Oleh	0991119900	БазаДаних	Dnipro, Yavortskogo 32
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

