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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(255),
    phone_nr character varying(15)
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- Name: customers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customers_id_seq OWNER TO postgres;

--
-- Name: customers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customers_id_seq OWNED BY public.customers.id;


--
-- Name: employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employees (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(255),
    phone_nr character varying(15),
    hire_date date NOT NULL,
    salary numeric(7,2) NOT NULL,
    CONSTRAINT employees_hire_date_check CHECK ((hire_date >= '2024-01-01'::date)),
    CONSTRAINT employees_salary_check CHECK ((salary > (0)::numeric))
);


ALTER TABLE public.employees OWNER TO postgres;

--
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employees_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employees_id_seq OWNER TO postgres;

--
-- Name: employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employees_id_seq OWNED BY public.employees.id;


--
-- Name: ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ingredients (
    id integer NOT NULL,
    supplier_id integer NOT NULL,
    name character varying(100) NOT NULL,
    quantity numeric(10,2) NOT NULL,
    unit character varying(10) NOT NULL,
    price_per_unit numeric(8,2) NOT NULL,
    CONSTRAINT ingredients_price_per_unit_check CHECK ((price_per_unit > (0)::numeric)),
    CONSTRAINT ingredients_unit_check CHECK (((unit)::text = ANY ((ARRAY['kg'::character varying, 'g'::character varying, 'mg'::character varying, 'l'::character varying, 'ml'::character varying, 'pcs'::character varying])::text[])))
);


ALTER TABLE public.ingredients OWNER TO postgres;

--
-- Name: ingredients_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ingredients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ingredients_id_seq OWNER TO postgres;

--
-- Name: ingredients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ingredients_id_seq OWNED BY public.ingredients.id;


--
-- Name: order_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_products (
    id integer NOT NULL,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity numeric(10,2) NOT NULL,
    CONSTRAINT order_products_quantity_check CHECK ((quantity > (0)::numeric))
);


ALTER TABLE public.order_products OWNER TO postgres;

--
-- Name: order_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_products_id_seq OWNER TO postgres;

--
-- Name: order_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_products_id_seq OWNED BY public.order_products.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    employee_id integer NOT NULL,
    customer_id integer NOT NULL,
    value numeric(15,2) NOT NULL,
    order_date date NOT NULL,
    CONSTRAINT orders_order_date_check CHECK ((order_date >= '2024-01-01'::date)),
    CONSTRAINT orders_value_check CHECK ((value > (0)::numeric))
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: packaging; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.packaging (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    material character varying(50) NOT NULL,
    quantity numeric(10,2) NOT NULL,
    price_per_piece numeric(8,2) NOT NULL,
    CONSTRAINT packaging_price_per_piece_check CHECK ((price_per_piece > (0)::numeric))
);


ALTER TABLE public.packaging OWNER TO postgres;

--
-- Name: packaging_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.packaging_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.packaging_id_seq OWNER TO postgres;

--
-- Name: packaging_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.packaging_id_seq OWNED BY public.packaging.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    packaging_id integer NOT NULL,
    name character varying(50) NOT NULL,
    price numeric(8,2) NOT NULL,
    CONSTRAINT products_price_check CHECK ((price > (0)::numeric))
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: recipes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recipes (
    id integer NOT NULL,
    ingredients_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity numeric(10,2) NOT NULL,
    CONSTRAINT recipes_quantity_check CHECK ((quantity > (0)::numeric))
);


ALTER TABLE public.recipes OWNER TO postgres;

--
-- Name: recipes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.recipes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.recipes_id_seq OWNER TO postgres;

--
-- Name: recipes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.recipes_id_seq OWNED BY public.recipes.id;


--
-- Name: shifts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shifts (
    id integer NOT NULL,
    employee_id integer NOT NULL,
    shift_start time without time zone NOT NULL,
    shift_end time without time zone NOT NULL,
    shift_date date NOT NULL,
    CONSTRAINT shifts_shift_date_check CHECK ((shift_date >= '2024-01-01'::date))
);


ALTER TABLE public.shifts OWNER TO postgres;

--
-- Name: shifts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.shifts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.shifts_id_seq OWNER TO postgres;

--
-- Name: shifts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.shifts_id_seq OWNED BY public.shifts.id;


--
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    address character varying(255) NOT NULL,
    email character varying(255),
    phone_nr character varying(15)
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- Name: suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.suppliers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_id_seq OWNER TO postgres;

--
-- Name: suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.suppliers_id_seq OWNED BY public.suppliers.id;


--
-- Name: customers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers ALTER COLUMN id SET DEFAULT nextval('public.customers_id_seq'::regclass);


--
-- Name: employees id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees ALTER COLUMN id SET DEFAULT nextval('public.employees_id_seq'::regclass);


--
-- Name: ingredients id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredients ALTER COLUMN id SET DEFAULT nextval('public.ingredients_id_seq'::regclass);


--
-- Name: order_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_products ALTER COLUMN id SET DEFAULT nextval('public.order_products_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: packaging id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packaging ALTER COLUMN id SET DEFAULT nextval('public.packaging_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: recipes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recipes ALTER COLUMN id SET DEFAULT nextval('public.recipes_id_seq'::regclass);


--
-- Name: shifts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts ALTER COLUMN id SET DEFAULT nextval('public.shifts_id_seq'::regclass);


--
-- Name: suppliers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id SET DEFAULT nextval('public.suppliers_id_seq'::regclass);


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (id, name, email, phone_nr) FROM stdin;
1	Alice Smith	alice.smith@example.com	123-456-7890
2	Bob Jones	bob.jones@example.com	098-765-4321
3	Charlie Brown	charlie.brown@example.com	234-567-8901
4	David Clark	david.clark@example.com	345-678-9012
5	Eva Green	eva.green@example.com	456-789-0123
6	Frank White	frank.white@example.com	567-890-1234
7	Grace Lee	grace.lee@example.com	678-901-2345
9	Ivy Harris	ivy.harris@example.com	890-123-4567
10	Jack Walker	jack.walker@example.com	901-234-5678
8	Hannah White	hannah.black@example.com	789-012-3456
\.


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employees (id, name, email, phone_nr, hire_date, salary) FROM stdin;
1	Zephyr Quinn	zephyr.quinn@company.com	321-654-9870	2024-02-10	5600.00
2	Indira Blake	indira.blake@company.com	543-876-2109	2024-03-15	6500.00
3	Caspian North	caspian.north@company.com	765-432-1098	2024-04-05	5900.00
\.


--
-- Data for Name: ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ingredients (id, supplier_id, name, quantity, unit, price_per_unit) FROM stdin;
1	1	Flour	50.00	kg	2.00
2	2	Sugar	30.00	kg	1.80
3	3	Yeast	1.00	kg	5.00
4	4	Butter	25.00	kg	3.20
5	6	Eggs	200.00	pcs	0.25
6	7	Vanilla Extract	0.50	l	10.00
7	3	Baking Powder	1.00	kg	4.50
8	3	Salt	5.00	kg	0.80
9	8	Milk	10.00	l	1.30
10	2	Cocoa Powder	2.00	kg	8.50
11	2	Honey	10.00	kg	7.00
12	2	Cinnamon	500.00	g	2.50
13	2	Nutmeg	250.00	g	3.00
14	5	Almonds	1.00	kg	15.00
15	2	Chocolate Chips	5.00	kg	6.00
16	3	Wheat Germ	2.00	kg	4.00
17	3	Sourdough Starter	1.00	kg	5.50
18	1	Oats	5.00	kg	2.40
19	7	Lemon Zest	200.00	g	4.20
20	2	Maple Syrup	5.00	l	12.00
\.


--
-- Data for Name: order_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_products (id, order_id, product_id, quantity) FROM stdin;
1	1	1	10.00
4	4	1	5.00
5	4	3	2.00
6	4	8	20.00
7	5	2	4.00
8	5	10	244.00
9	5	12	1.00
29	1	2	1.00
31	1	12	5.00
32	1	4	6.00
38	13	2	10.00
39	13	6	1.00
40	13	12	1.00
41	14	2	5.00
42	14	6	1.00
44	14	5	1.00
45	15	1	3.00
46	15	11	5.00
47	15	14	2.00
48	15	10	3.00
49	16	5	1.00
50	16	10	2.00
51	16	9	5.00
52	17	2	5.00
53	18	6	1.00
54	18	13	10.00
55	19	15	10.00
56	19	12	1.00
57	19	8	5.00
67	21	8	5.00
69	22	15	2.00
70	22	9	5.00
71	23	9	5.00
72	23	14	2.00
73	24	8	10.00
74	24	13	5.00
79	24	5	1.00
80	26	7	2.00
81	26	8	1.00
82	27	15	1.00
83	27	12	2.00
84	27	3	1.00
85	27	2	2.00
86	22	2	1.00
87	28	9	5.00
89	28	12	1.00
90	29	2	4.00
91	29	5	4.00
92	30	3	20.00
93	31	1	1.00
94	32	2	5.00
95	32	9	2.00
96	32	5	1.00
97	32	6	1.00
98	32	7	2.00
99	32	12	1.00
100	33	4	2.00
101	33	5	1.00
102	33	9	1.00
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, employee_id, customer_id, value, order_date) FROM stdin;
4	2	6	221.10	2025-01-12
1	2	1	100.00	2025-01-01
13	3	7	54.00	2025-01-13
14	3	9	32.80	2025-01-13
15	3	1	39.80	2025-01-15
16	2	7	35.10	2025-01-21
17	1	2	11.00	2025-01-14
18	2	2	108.00	2025-01-13
19	1	8	104.00	2025-01-13
21	1	4	50.00	2025-01-15
23	3	9	17.90	2025-01-13
24	3	1	145.00	2025-01-14
26	1	7	35.00	2025-01-14
27	3	2	38.20	2025-01-14
22	2	1	22.30	2025-01-13
28	2	4	20.00	2025-01-14
29	2	3	68.80	2025-01-15
30	1	4	36.00	2025-01-15
31	1	9	3.50	2025-01-15
32	3	4	88.00	2025-01-15
33	3	2	21.30	2025-01-19
5	1	4	950.00	2025-01-17
\.


--
-- Data for Name: packaging; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.packaging (id, name, material, quantity, price_per_piece) FROM stdin;
1	Paper Bags	Paper	1000.00	0.10
2	Cupcake Liners	Paper	500.00	0.05
3	Cake Boxes	Cardboard	100.00	1.50
4	Cookie Tins	Metal	50.00	2.00
5	Plastic Wrap	Plastic	2000.00	0.03
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, packaging_id, name, price) FROM stdin;
1	1	Sourdough Bread	3.50
2	1	Baguette	2.20
3	2	Chocolate Muffin	1.80
4	2	Blueberry Muffin	1.90
5	3	Vanilla Cake	15.00
6	3	Chocolate Cake	18.00
7	4	Cookie Box - Assorted	12.50
8	4	Gingerbread Cookies	10.00
9	5	Croissant	2.50
10	1	Whole Wheat Bread	3.80
11	2	Red Velvet Cupcake	2.50
12	3	Carrot Cake	14.00
13	4	Shortbread Cookies	9.00
14	5	Cinnamon Roll	2.70
15	1	Multigrain Bread	4.00
\.


--
-- Data for Name: recipes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recipes (id, ingredients_id, product_id, quantity) FROM stdin;
1	1	1	0.50
2	3	1	0.01
3	8	1	0.01
4	9	1	0.30
5	1	2	0.40
6	3	2	0.01
7	8	2	0.01
8	9	2	0.25
9	1	3	0.20
10	2	3	0.10
11	5	3	2.00
12	4	3	0.10
13	10	3	0.05
14	1	4	0.20
15	2	4	0.10
16	5	4	2.00
17	4	4	0.10
18	18	4	0.10
19	1	5	0.30
20	2	5	0.20
21	5	5	3.00
22	4	5	0.20
23	6	5	0.01
24	1	6	0.35
25	2	6	0.20
26	5	6	3.00
27	4	6	0.25
28	10	6	0.10
29	1	7	0.50
30	2	7	0.20
31	4	7	0.30
32	8	7	0.02
33	1	8	0.40
34	2	8	0.15
35	5	8	2.00
36	4	8	0.10
37	12	8	0.01
38	1	9	0.30
39	4	9	0.15
40	5	9	2.00
41	9	9	0.10
42	1	10	0.50
43	3	10	0.01
44	8	10	0.01
45	9	10	0.30
46	1	11	0.20
47	2	11	0.15
48	5	11	2.00
49	4	11	0.10
50	10	11	0.02
51	1	12	0.30
52	2	12	0.20
53	5	12	3.00
54	4	12	0.20
55	19	12	0.05
56	1	13	0.25
57	4	13	0.20
58	2	13	0.10
59	8	13	0.01
60	1	14	0.40
61	2	14	0.15
62	5	14	2.00
63	4	14	0.10
64	12	14	0.02
65	1	15	0.40
66	3	15	0.01
67	8	15	0.01
68	9	15	0.30
69	16	15	0.10
\.


--
-- Data for Name: shifts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shifts (id, employee_id, shift_start, shift_end, shift_date) FROM stdin;
1	1	08:00:00	16:00:00	2024-01-10
2	2	16:00:00	00:00:00	2024-01-11
3	3	00:00:00	08:00:00	2024-01-12
4	1	08:00:00	16:00:00	2024-01-13
5	2	16:00:00	00:00:00	2024-01-14
\.


--
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliers (id, name, address, email, phone_nr) FROM stdin;
1	Flour Mills Ltd.	Strada Fabricii de Zahăr 123, Brașov, Romania	info@flourmills.com	123-456-7890
2	Sweetener Co.	Bulevardul Timișoara 456, București, Romania	contact@sweetenerco.com	234-567-8901
3	Yeast Solutions	Bulvevardul Revolutiei 63, Alba-Iulia, Romania	support@yeastsolutions.com	345-678-9012
4	Butter Farm Suppliers	Strada Brăilei 101, Galați, Romania	info@butterfarm.com	456-789-0123
5	Nutty Goods Ltd.	Kossuth Lajos utca 105, Budapest, Hungary	sales@nuttygoods.com	567-890-1234
6	Eggs & More Inc.	Gumpendorfer Str. 24, Vienna, Austria	service@eggsandmore.com	678-901-2345
7	Vanilla Essence Co.	Špitálska 707, Bratislava, Slovakia	sales@vanillaessence.com	789-012-3456
8	Dairy Products Ltd.	Bulevard Tsarigradsko Shose 101, Sofia, Bulgaria	contact@dairyproducts.com	890-123-4567
\.


--
-- Name: customers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customers_id_seq', 10, true);


--
-- Name: employees_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employees_id_seq', 3, true);


--
-- Name: ingredients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ingredients_id_seq', 20, true);


--
-- Name: order_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_products_id_seq', 102, true);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 33, true);


--
-- Name: packaging_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.packaging_id_seq', 5, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 15, true);


--
-- Name: recipes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.recipes_id_seq', 69, true);


--
-- Name: shifts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.shifts_id_seq', 5, true);


--
-- Name: suppliers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.suppliers_id_seq', 8, true);


--
-- Name: customers customers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_email_key UNIQUE (email);


--
-- Name: customers customers_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_name_key UNIQUE (name);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (id);


--
-- Name: employees employees_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_email_key UNIQUE (email);


--
-- Name: employees employees_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_name_key UNIQUE (name);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- Name: ingredients ingredients_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredients
    ADD CONSTRAINT ingredients_name_key UNIQUE (name);


--
-- Name: ingredients ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredients
    ADD CONSTRAINT ingredients_pkey PRIMARY KEY (id);


--
-- Name: order_products order_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_products
    ADD CONSTRAINT order_products_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: packaging packaging_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packaging
    ADD CONSTRAINT packaging_name_key UNIQUE (name);


--
-- Name: packaging packaging_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packaging
    ADD CONSTRAINT packaging_pkey PRIMARY KEY (id);


--
-- Name: products products_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_name_key UNIQUE (name);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: recipes recipes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recipes
    ADD CONSTRAINT recipes_pkey PRIMARY KEY (id);


--
-- Name: shifts shifts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_pkey PRIMARY KEY (id);


--
-- Name: suppliers suppliers_address_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_address_key UNIQUE (address);


--
-- Name: suppliers suppliers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_email_key UNIQUE (email);


--
-- Name: suppliers suppliers_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_name_key UNIQUE (name);


--
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (id);


--
-- Name: ingredients ingredients_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredients
    ADD CONSTRAINT ingredients_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON DELETE CASCADE;


--
-- Name: order_products order_products_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_products
    ADD CONSTRAINT order_products_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: order_products order_products_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_products
    ADD CONSTRAINT order_products_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: orders orders_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id) ON DELETE CASCADE;


--
-- Name: products products_packaging_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_packaging_id_fkey FOREIGN KEY (packaging_id) REFERENCES public.packaging(id) ON DELETE CASCADE;


--
-- Name: recipes recipes_ingredients_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recipes
    ADD CONSTRAINT recipes_ingredients_id_fkey FOREIGN KEY (ingredients_id) REFERENCES public.ingredients(id) ON DELETE CASCADE;


--
-- Name: recipes recipes_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recipes
    ADD CONSTRAINT recipes_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: shifts shifts_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

