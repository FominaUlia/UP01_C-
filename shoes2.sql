--
-- PostgreSQL database dump
--

\restrict IA5dP52EZER9gS1BwBhctT5tjxytDlmZboLN7hgnn6uGGlJtxQA9dC7R6k4qkeg

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-02 21:14:48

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
-- TOC entry 219 (class 1259 OID 19977)
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    id_category integer NOT NULL,
    category character varying(50) NOT NULL
);


ALTER TABLE public.category OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 19982)
-- Name: category_id_category_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.category_id_category_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.category_id_category_seq OWNER TO postgres;

--
-- TOC entry 5113 (class 0 OID 0)
-- Dependencies: 220
-- Name: category_id_category_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.category_id_category_seq OWNED BY public.category.id_category;


--
-- TOC entry 221 (class 1259 OID 19983)
-- Name: composition; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.composition (
    id_composition integer NOT NULL,
    composition character varying(600) NOT NULL
);


ALTER TABLE public.composition OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 19990)
-- Name: composition_id_composition_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.composition_id_composition_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.composition_id_composition_seq OWNER TO postgres;

--
-- TOC entry 5114 (class 0 OID 0)
-- Dependencies: 222
-- Name: composition_id_composition_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.composition_id_composition_seq OWNED BY public.composition.id_composition;


--
-- TOC entry 223 (class 1259 OID 19991)
-- Name: order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."order" (
    id_order integer NOT NULL,
    number_order integer NOT NULL,
    data_order timestamp without time zone NOT NULL,
    id_user integer NOT NULL,
    id_category integer NOT NULL,
    product_name character varying(500) NOT NULL,
    id_production integer NOT NULL,
    id_size integer NOT NULL,
    quantity integer NOT NULL,
    price numeric(10,2) NOT NULL
);


ALTER TABLE public."order" OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 20006)
-- Name: order_id_order_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_id_order_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_id_order_seq OWNER TO postgres;

--
-- TOC entry 5115 (class 0 OID 0)
-- Dependencies: 224
-- Name: order_id_order_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_id_order_seq OWNED BY public."order".id_order;


--
-- TOC entry 225 (class 1259 OID 20007)
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    id_product integer NOT NULL,
    id_category integer NOT NULL,
    id_subcategory integer NOT NULL,
    img character varying(800) NOT NULL,
    product_name character varying(500) NOT NULL,
    id_production integer NOT NULL,
    description character varying(700) NOT NULL,
    composition character varying(700) NOT NULL,
    price numeric(10,2) NOT NULL
);


ALTER TABLE public.product OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 20021)
-- Name: product_id_product_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_id_product_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_id_product_seq OWNER TO postgres;

--
-- TOC entry 5116 (class 0 OID 0)
-- Dependencies: 226
-- Name: product_id_product_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_id_product_seq OWNED BY public.product.id_product;


--
-- TOC entry 227 (class 1259 OID 20022)
-- Name: production; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.production (
    id_production integer NOT NULL,
    production character varying(150) NOT NULL
);


ALTER TABLE public.production OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 20027)
-- Name: production_id_production_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.production_id_production_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.production_id_production_seq OWNER TO postgres;

--
-- TOC entry 5117 (class 0 OID 0)
-- Dependencies: 228
-- Name: production_id_production_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.production_id_production_seq OWNED BY public.production.id_production;


--
-- TOC entry 229 (class 1259 OID 20028)
-- Name: role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role (
    id integer NOT NULL,
    role character varying(150) NOT NULL
);


ALTER TABLE public.role OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 20033)
-- Name: role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.role_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.role_id_seq OWNER TO postgres;

--
-- TOC entry 5118 (class 0 OID 0)
-- Dependencies: 230
-- Name: role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.role_id_seq OWNED BY public.role.id;


--
-- TOC entry 231 (class 1259 OID 20034)
-- Name: size; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.size (
    id_size integer NOT NULL,
    size numeric(4,2) NOT NULL
);


ALTER TABLE public.size OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 20039)
-- Name: size_id_size_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.size_id_size_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.size_id_size_seq OWNER TO postgres;

--
-- TOC entry 5119 (class 0 OID 0)
-- Dependencies: 232
-- Name: size_id_size_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.size_id_size_seq OWNED BY public.size.id_size;


--
-- TOC entry 233 (class 1259 OID 20040)
-- Name: stock_item; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stock_item (
    id_stock_item integer NOT NULL,
    product_name character varying(600) NOT NULL,
    id_production integer NOT NULL,
    id_size integer NOT NULL,
    quantity_for_order integer NOT NULL
);


ALTER TABLE public.stock_item OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 20050)
-- Name: stock_item_id_stock_item_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.stock_item_id_stock_item_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.stock_item_id_stock_item_seq OWNER TO postgres;

--
-- TOC entry 5120 (class 0 OID 0)
-- Dependencies: 234
-- Name: stock_item_id_stock_item_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.stock_item_id_stock_item_seq OWNED BY public.stock_item.id_stock_item;


--
-- TOC entry 235 (class 1259 OID 20051)
-- Name: subcategory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subcategory (
    id_subcategory integer NOT NULL,
    subcategory character varying(100) NOT NULL
);


ALTER TABLE public.subcategory OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 20056)
-- Name: subcategory_id_subcategory_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.subcategory_id_subcategory_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subcategory_id_subcategory_seq OWNER TO postgres;

--
-- TOC entry 5121 (class 0 OID 0)
-- Dependencies: 236
-- Name: subcategory_id_subcategory_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.subcategory_id_subcategory_seq OWNED BY public.subcategory.id_subcategory;


--
-- TOC entry 237 (class 1259 OID 20057)
-- Name: user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."user" (
    id_user integer NOT NULL,
    surname character varying(100) NOT NULL,
    name character varying(100) NOT NULL,
    patronymic character varying(100) NOT NULL,
    login character varying(100) NOT NULL,
    id_role integer NOT NULL
);


ALTER TABLE public."user" OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 20066)
-- Name: user_id_user_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_id_user_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_id_user_seq OWNER TO postgres;

--
-- TOC entry 5122 (class 0 OID 0)
-- Dependencies: 238
-- Name: user_id_user_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_id_user_seq OWNED BY public."user".id_user;


--
-- TOC entry 4901 (class 2604 OID 20067)
-- Name: category id_category; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category ALTER COLUMN id_category SET DEFAULT nextval('public.category_id_category_seq'::regclass);


--
-- TOC entry 4902 (class 2604 OID 20068)
-- Name: composition id_composition; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.composition ALTER COLUMN id_composition SET DEFAULT nextval('public.composition_id_composition_seq'::regclass);


--
-- TOC entry 4903 (class 2604 OID 20069)
-- Name: order id_order; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order" ALTER COLUMN id_order SET DEFAULT nextval('public.order_id_order_seq'::regclass);


--
-- TOC entry 4904 (class 2604 OID 20070)
-- Name: product id_product; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product ALTER COLUMN id_product SET DEFAULT nextval('public.product_id_product_seq'::regclass);


--
-- TOC entry 4905 (class 2604 OID 20071)
-- Name: production id_production; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.production ALTER COLUMN id_production SET DEFAULT nextval('public.production_id_production_seq'::regclass);


--
-- TOC entry 4906 (class 2604 OID 20072)
-- Name: role id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role ALTER COLUMN id SET DEFAULT nextval('public.role_id_seq'::regclass);


--
-- TOC entry 4907 (class 2604 OID 20073)
-- Name: size id_size; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.size ALTER COLUMN id_size SET DEFAULT nextval('public.size_id_size_seq'::regclass);


--
-- TOC entry 4908 (class 2604 OID 20074)
-- Name: stock_item id_stock_item; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stock_item ALTER COLUMN id_stock_item SET DEFAULT nextval('public.stock_item_id_stock_item_seq'::regclass);


--
-- TOC entry 4909 (class 2604 OID 20075)
-- Name: subcategory id_subcategory; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategory ALTER COLUMN id_subcategory SET DEFAULT nextval('public.subcategory_id_subcategory_seq'::regclass);


--
-- TOC entry 4910 (class 2604 OID 20076)
-- Name: user id_user; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user" ALTER COLUMN id_user SET DEFAULT nextval('public.user_id_user_seq'::regclass);


--
-- TOC entry 5088 (class 0 OID 19977)
-- Dependencies: 219
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.category (id_category, category) VALUES (1, 'Детская обувь');
INSERT INTO public.category (id_category, category) VALUES (2, 'Женская обувь');
INSERT INTO public.category (id_category, category) VALUES (3, 'Мужская обувь');


--
-- TOC entry 5090 (class 0 OID 19983)
-- Dependencies: 221
-- Data for Name: composition; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.composition (id_composition, composition) VALUES (1, 'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ');
INSERT INTO public.composition (id_composition, composition) VALUES (2, 'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)');
INSERT INTO public.composition (id_composition, composition) VALUES (3, 'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА');
INSERT INTO public.composition (id_composition, composition) VALUES (4, 'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)');
INSERT INTO public.composition (id_composition, composition) VALUES (5, 'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина');
INSERT INTO public.composition (id_composition, composition) VALUES (6, 'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан');
INSERT INTO public.composition (id_composition, composition) VALUES (7, 'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук');
INSERT INTO public.composition (id_composition, composition) VALUES (8, 'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая');
INSERT INTO public.composition (id_composition, composition) VALUES (9, 'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан');
INSERT INTO public.composition (id_composition, composition) VALUES (10, 'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина');
INSERT INTO public.composition (id_composition, composition) VALUES (11, 'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР');
INSERT INTO public.composition (id_composition, composition) VALUES (12, 'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина');
INSERT INTO public.composition (id_composition, composition) VALUES (13, 'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа');
INSERT INTO public.composition (id_composition, composition) VALUES (14, 'Верх — кожа собственного производств, подкладка — кожа; подошва: резина');
INSERT INTO public.composition (id_composition, composition) VALUES (15, 'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа');
INSERT INTO public.composition (id_composition, composition) VALUES (16, 'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина');
INSERT INTO public.composition (id_composition, composition) VALUES (17, 'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина');
INSERT INTO public.composition (id_composition, composition) VALUES (18, 'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит');
INSERT INTO public.composition (id_composition, composition) VALUES (19, 'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина');
INSERT INTO public.composition (id_composition, composition) VALUES (20, 'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик');
INSERT INTO public.composition (id_composition, composition) VALUES (21, 'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан');
INSERT INTO public.composition (id_composition, composition) VALUES (22, 'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ');
INSERT INTO public.composition (id_composition, composition) VALUES (23, 'Верх —  сетка, подкладка — текстиль, подошва —  резина');
INSERT INTO public.composition (id_composition, composition) VALUES (24, 'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина');
INSERT INTO public.composition (id_composition, composition) VALUES (25, 'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина');
INSERT INTO public.composition (id_composition, composition) VALUES (26, 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина');
INSERT INTO public.composition (id_composition, composition) VALUES (27, 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП');
INSERT INTO public.composition (id_composition, composition) VALUES (28, 'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина');
INSERT INTO public.composition (id_composition, composition) VALUES (29, 'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал');
INSERT INTO public.composition (id_composition, composition) VALUES (30, 'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит');
INSERT INTO public.composition (id_composition, composition) VALUES (31, 'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП');


--
-- TOC entry 5092 (class 0 OID 19991)
-- Dependencies: 223
-- Data for Name: order; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (1, 1, '2026-04-02 00:00:00', 4, 1, 'Кроссовки детские «Звёздочка» экокожа', 1, 3, 1, 2190.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (20, 7, '2026-04-25 00:00:00', 14, 1, 'Кроссовки детские «Звёздочка» экокожа', 1, 4, 2, 2190.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (19, 7, '2026-04-25 00:00:00', 14, 1, 'Сапожки детские «Принцесса» кожаные', 6, 1, 1, 4290.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (6, 3, '2026-04-08 00:00:00', 7, 2, 'Кроссовки летние кожаные', 2, 21, 1, 8565.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (2, 1, '2026-04-02 00:00:00', 4, 1, 'Сандалии детские «Пчёлка» ортопедические летние', 7, 5, 1, 2790.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (26, 9, '2026-05-05 00:00:00', 5, 1, 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 5, 2, 3190.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (3, 2, '2026-04-05 00:00:00', 17, 2, 'Сапоги зимние натуральная кожа', 10, 19, 1, 25000.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (11, 4, '2026-04-12 00:00:00', 15, 2, 'Кроссовки кожаные', 12, 19, 1, 8765.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (4, 2, '2026-04-05 00:00:00', 17, 2, 'Босоножки «Песчаный берег» коричневые', 12, 23, 1, 7500.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (7, 3, '2026-04-08 00:00:00', 7, 2, 'Кроссовки «Стиль и комфорт»', 12, 18, 1, 7795.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (27, 10, '2026-05-08 00:00:00', 17, 2, 'Туфли классические лодочки натуральная кожа', 12, 18, 1, 7550.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (30, 10, '2026-05-08 00:00:00', 17, 2, 'Кроссовки кожаные', 12, 18, 2, 8765.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (29, 10, '2026-05-08 00:00:00', 17, 2, 'Демисезонные туфли натуральная кожа', 14, 19, 1, 12340.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (9, 4, '2026-04-12 00:00:00', 15, 2, 'Демисезонные туфли натуральная кожа', 14, 23, 1, 12340.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (28, 10, '2026-05-08 00:00:00', 17, 2, 'Босоножки женские «Летний бриз»', 14, 21, 1, 7130.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (8, 4, '2026-04-12 00:00:00', 15, 2, 'Туфли женские натуральная кожа с металлическими вставками', 13, 23, 1, 7757.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (5, 3, '2026-04-08 00:00:00', 7, 2, 'Сапоги трубы демисезонные замшевые', 11, 21, 1, 17000.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (10, 4, '2026-04-12 00:00:00', 15, 2, 'Босоножки женские «Летний бриз»', 14, 25, 1, 7130.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (12, 4, '2026-04-12 00:00:00', 15, 2, 'Сапоги осенние натуральная кожа', 10, 25, 1, 15000.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (15, 5, '2026-04-18 00:00:00', 12, 3, 'Кроссовки «Азимут Бег»', 15, 25, 1, 7890.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (21, 7, '2026-04-25 00:00:00', 14, 1, 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 11, 1, 1690.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (16, 6, '2026-04-22 00:00:00', 9, 3, 'Черные туфли в классическом стиле', 10, 27, 1, 24569.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (23, 8, '2026-04-28 00:00:00', 20, 3, 'Кроссовки «Азимут Бег»', 15, 27, 3, 7890.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (17, 6, '2026-04-22 00:00:00', 9, 3, 'Ботинки черные из натуральной кожи', 13, 31, 1, 14567.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (18, 6, '2026-04-22 00:00:00', 9, 3, 'Ботинки зимние классические', 10, 29, 1, 15670.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (13, 5, '2026-04-18 00:00:00', 12, 3, 'Кроссовки', 2, 29, 1, 9567.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (14, 5, '2026-04-18 00:00:00', 12, 3, 'Ботинки мужские демисезонные', 10, 29, 1, 21500.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (25, 9, '2026-05-05 00:00:00', 5, 1, 'Кроссовки детские «Гонщик» экокожа', 2, 16, 1, 2490.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (24, 8, '2026-04-28 00:00:00', 20, 3, 'Кроссовки для бега «Драйв»', 15, 33, 2, 6550.00);
INSERT INTO public."order" (id_order, number_order, data_order, id_user, id_category, product_name, id_production, id_size, quantity, price) VALUES (22, 8, '2026-04-28 00:00:00', 20, 3, 'Туфли из натуральной кожи', 16, 34, 1, 25625.00);


--
-- TOC entry 5094 (class 0 OID 20007)
-- Dependencies: 225
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (2, 1, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_KS_195213.png', 'Кроссовки детские «Гонщик» экокожа', 2, 'Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)', 2490.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (13, 2, 3, 'D:\Учеба\4 курс\УП01\Images\IMG_WSd_174332.png', 'Босоножки «Песчаный берег» коричневые', 12, 'Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа', 7500.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (1, 1, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_KS_195217.png', 'Кроссовки детские «Звёздочка» экокожа', 1, 'Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск', 'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ', 2190.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (3, 1, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_KS_195222.png', 'Кроссовки детские «Радуга» экокожа перфорированная', 3, 'Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда', 'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА', 1990.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (4, 1, 2, 'D:\Учеба\4 курс\УП01\Images\IMG_KB_185501.png', 'Сапожки детские «Снежинка» зимние на меху', 4, 'Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск', 'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)', 3490.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (5, 1, 2, 'D:\Учеба\4 курс\УП01\Images\IMG_KB_164816.png', 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 'Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск', 'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина', 3190.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (6, 1, 2, 'D:\Учеба\4 курс\УП01\Images\IMG_KB_164811.png', 'Сапожки детские «Принцесса» кожаные', 6, 'Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула', 'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан', 4290.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (7, 1, 3, 'D:\Учеба\4 курс\УП01\Images\IMG_KSd_195207.png', 'Сандалии детские «Пчёлка» ортопедические летние', 7, 'Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж', 'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук', 2790.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (8, 1, 3, 'D:\Учеба\4 курс\УП01\Images\IMG_KSd_185508.png', 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 'Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар', 'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая', 1690.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (9, 1, 4, 'D:\Учеба\4 курс\УП01\Images\IMG_KSho_185512.png', 'Туфли детские «Бантик» лаковые праздничные', 9, 'Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва', 'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан', 2390.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (10, 2, 2, 'D:\Учеба\4 курс\УП01\Images\IMG_WB_170905.png', 'Сапоги зимние натуральная кожа', 10, 'Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина', 25000.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (11, 2, 2, 'D:\Учеба\4 курс\УП01\Images\IMG_WB_170859.png', 'Сапоги осенние натуральная кожа', 10, 'Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР', 15000.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (12, 2, 2, 'D:\Учеба\4 курс\УП01\Images\IMG_WB_170906.png', 'Сапоги трубы демисезонные замшевые', 11, 'Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль', 'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина', 17000.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (14, 2, 3, 'D:\Учеба\4 курс\УП01\Images\IMG_WSd_185156.png', 'Женские босоножки «Черный кофе» со скульптурным каблуком', 13, 'Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — кожа собственного производств, подкладка — кожа; подошва: резина', 5600.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (15, 2, 3, 'D:\Учеба\4 курс\УП01\Images\IMG_WSd_185551.png', 'Босоножки женские «Летний бриз»', 14, 'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа', 7130.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (16, 2, 4, 'D:\Учеба\4 курс\УП01\Images\IMG_WSho_174409.png', 'Демисезонные туфли натуральная кожа', 14, 'Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина', 12340.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (17, 2, 4, 'D:\Учеба\4 курс\УП01\Images\IMG_WSho_185202.png', 'Туфли женские натуральная кожа с металлическими вставками', 13, 'Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина', 7757.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (18, 2, 4, 'D:\Учеба\4 курс\УП01\Images\IMG_WSho_185545.png', 'Туфли классические лодочки натуральная кожа', 12, 'Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит', 7550.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (19, 2, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_WS_174110.png', 'Кроссовки белые с оранжевым и красным', 2, 'Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина', 9450.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (20, 2, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_WS_185528.png', 'Кроссовки летние кожаные', 2, 'Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик', 8565.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (21, 2, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_WS_185535.png', 'Кроссовки кожаные', 12, 'Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан', 8765.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (22, 2, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_WS_185538.png', 'Кроссовки «Стиль и комфорт»', 12, 'Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ', 7795.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (23, 3, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_MS_185531.png', 'Кроссовки для бега «Драйв»', 15, 'Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх —  сетка, подкладка — текстиль, подошва —  резина', 6550.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (24, 3, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_MS_185532.png', 'Кроссовки «Азимут Бег» ', 15, 'Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 7890.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (25, 3, 1, 'D:\Учеба\4 курс\УП01\Images\IMG_MS_185533.png', 'Кроссовки', 2, 'Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 9567.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (26, 3, 4, 'D:\Учеба\4 курс\УП01\Images\IMG_MSho_190514.png', 'Черные туфли в классическом стиле — база для деловых образов', 10, 'Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина', 24569.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (27, 3, 4, 'D:\Учеба\4 курс\УП01\Images\IMG_MSho_190518.png', 'Туфли мужские светлые классика демисезонные', 16, 'Туфли на низком каблуке кожаные', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП', 10155.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (28, 3, 4, 'D:\Учеба\4 курс\УП01\Images\IMG_MSho_191612.png', 'Туфли из натуральной кожи', 16, 'Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина', 25625.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (29, 3, 6, 'D:\Учеба\4 курс\УП01\Images\IMG_MB_174349.png', 'Ботинки мужские демисезонные', 10, 'Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал', 21500.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (30, 3, 6, 'D:\Учеба\4 курс\УП01\Images\IMG_MB_191200.png', 'Ботинки черные из натуральной кожи', 13, 'Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит', 14567.00);
INSERT INTO public.product (id_product, id_category, id_subcategory, img, product_name, id_production, description, composition, price) VALUES (31, 3, 6, 'D:\Учеба\4 курс\УП01\Images\IMG_MB_191205.png', 'Ботинки зимние классические', 10, 'Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП', 15670.00);


--
-- TOC entry 5096 (class 0 OID 20022)
-- Dependencies: 227
-- Data for Name: production; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.production (id_production, production) VALUES (1, 'Малыш-Спорт');
INSERT INTO public.production (id_production, production) VALUES (2, 'Топ-Топ');
INSERT INTO public.production (id_production, production) VALUES (3, 'Лапушка');
INSERT INTO public.production (id_production, production) VALUES (4, 'Тёплые ножки');
INSERT INTO public.production (id_production, production) VALUES (5, 'Северята');
INSERT INTO public.production (id_production, production) VALUES (6, 'Весна');
INSERT INTO public.production (id_production, production) VALUES (7, 'Здоровый шаг');
INSERT INTO public.production (id_production, production) VALUES (8, 'Карапуз');
INSERT INTO public.production (id_production, production) VALUES (9, 'Маленький франт');
INSERT INTO public.production (id_production, production) VALUES (10, 'Барбари');
INSERT INTO public.production (id_production, production) VALUES (11, 'Твой комфорт');
INSERT INTO public.production (id_production, production) VALUES (12, 'Стиль и комфорт');
INSERT INTO public.production (id_production, production) VALUES (13, 'Кожевенные традиции');
INSERT INTO public.production (id_production, production) VALUES (14, 'Модный силуэт');
INSERT INTO public.production (id_production, production) VALUES (15, 'Азимут');
INSERT INTO public.production (id_production, production) VALUES (16, 'Берестов');


--
-- TOC entry 5098 (class 0 OID 20028)
-- Dependencies: 229
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.role (id, role) VALUES (1, 'Администратор');
INSERT INTO public.role (id, role) VALUES (2, 'Менеджер');
INSERT INTO public.role (id, role) VALUES (3, 'Авторизованный пользователь');


--
-- TOC entry 5100 (class 0 OID 20034)
-- Dependencies: 231
-- Data for Name: size; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.size (id_size, size) VALUES (1, 18.00);
INSERT INTO public.size (id_size, size) VALUES (2, 19.00);
INSERT INTO public.size (id_size, size) VALUES (3, 20.00);
INSERT INTO public.size (id_size, size) VALUES (4, 21.00);
INSERT INTO public.size (id_size, size) VALUES (5, 22.00);
INSERT INTO public.size (id_size, size) VALUES (6, 23.00);
INSERT INTO public.size (id_size, size) VALUES (7, 24.00);
INSERT INTO public.size (id_size, size) VALUES (8, 25.00);
INSERT INTO public.size (id_size, size) VALUES (9, 26.00);
INSERT INTO public.size (id_size, size) VALUES (10, 27.00);
INSERT INTO public.size (id_size, size) VALUES (11, 28.00);
INSERT INTO public.size (id_size, size) VALUES (12, 29.00);
INSERT INTO public.size (id_size, size) VALUES (13, 30.00);
INSERT INTO public.size (id_size, size) VALUES (14, 31.00);
INSERT INTO public.size (id_size, size) VALUES (15, 32.00);
INSERT INTO public.size (id_size, size) VALUES (16, 33.00);
INSERT INTO public.size (id_size, size) VALUES (17, 34.00);
INSERT INTO public.size (id_size, size) VALUES (18, 35.00);
INSERT INTO public.size (id_size, size) VALUES (19, 36.00);
INSERT INTO public.size (id_size, size) VALUES (20, 36.50);
INSERT INTO public.size (id_size, size) VALUES (21, 37.00);
INSERT INTO public.size (id_size, size) VALUES (22, 37.50);
INSERT INTO public.size (id_size, size) VALUES (23, 38.00);
INSERT INTO public.size (id_size, size) VALUES (24, 38.50);
INSERT INTO public.size (id_size, size) VALUES (25, 39.00);
INSERT INTO public.size (id_size, size) VALUES (26, 39.50);
INSERT INTO public.size (id_size, size) VALUES (27, 40.00);
INSERT INTO public.size (id_size, size) VALUES (28, 40.50);
INSERT INTO public.size (id_size, size) VALUES (29, 41.00);
INSERT INTO public.size (id_size, size) VALUES (30, 41.50);
INSERT INTO public.size (id_size, size) VALUES (31, 42.00);
INSERT INTO public.size (id_size, size) VALUES (32, 42.50);
INSERT INTO public.size (id_size, size) VALUES (33, 43.00);
INSERT INTO public.size (id_size, size) VALUES (34, 44.00);
INSERT INTO public.size (id_size, size) VALUES (35, 45.00);


--
-- TOC entry 5102 (class 0 OID 20040)
-- Dependencies: 233
-- Data for Name: stock_item; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (1, 'Кроссовки детские «Звёздочка» экокожа', 1, 3, 20);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (10, 'Кроссовки детские «Радуга» экокожа перфорированная', 3, 3, 30);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (12, 'Сапожки детские «Снежинка» зимние на меху', 4, 3, 15);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (18, 'Сапожки детские «Принцесса» кожаные', 6, 3, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (29, 'Туфли детские «Бантик» лаковые праздничные', 9, 3, 7);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (16, 'Сапожки детские «Принцесса» кожаные', 6, 1, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (27, 'Туфли детские «Бантик» лаковые праздничные', 9, 1, 7);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (2, 'Кроссовки детские «Звёздочка» экокожа', 1, 4, 20);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (13, 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 4, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (19, 'Сандалии детские «Пчёлка» ортопедические летние', 7, 4, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (9, 'Кроссовки детские «Радуга» экокожа перфорированная', 3, 2, 30);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (11, 'Сапожки детские «Снежинка» зимние на меху', 4, 2, 15);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (17, 'Сапожки детские «Принцесса» кожаные', 6, 2, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (28, 'Туфли детские «Бантик» лаковые праздничные', 9, 2, 7);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (3, 'Кроссовки детские «Звёздочка» экокожа', 1, 5, 20);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (14, 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 5, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (20, 'Сандалии детские «Пчёлка» ортопедические летние', 7, 5, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (4, 'Кроссовки детские «Звёздочка» экокожа', 1, 6, 20);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (15, 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 6, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (21, 'Сандалии детские «Пчёлка» ортопедические летние', 7, 6, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (5, 'Кроссовки детские «Звёздочка» экокожа', 1, 7, 20);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (22, 'Сандалии детские «Пчёлка» ортопедические летние', 7, 7, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (6, 'Кроссовки детские «Звёздочка» экокожа', 1, 8, 20);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (7, 'Кроссовки детские «Гонщик» экокожа', 2, 16, 2);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (8, 'Кроссовки детские «Гонщик» экокожа', 2, 17, 2);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (23, 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 10, 7);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (24, 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 11, 7);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (25, 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 12, 7);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (26, 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 13, 7);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (30, 'Сапоги зимние натуральная кожа', 10, 19, 12);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (31, 'Сапоги зимние натуральная кожа', 10, 21, 12);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (34, 'Сапоги трубы демисезонные замшевые', 11, 21, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (32, 'Сапоги осенние натуральная кожа', 10, 25, 2);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (35, 'Сапоги трубы демисезонные замшевые', 11, 25, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (33, 'Сапоги осенние натуральная кожа', 10, 27, 2);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (36, 'Сапоги трубы демисезонные замшевые', 11, 27, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (37, 'Босоножки «Песчаный берег» коричневые', 12, 19, 10);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (38, 'Босоножки «Песчаный берег» коричневые', 12, 21, 10);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (39, 'Босоножки «Песчаный берег» коричневые', 12, 23, 10);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (40, 'Босоножки «Песчаный берег» коричневые', 12, 25, 10);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (41, 'Босоножки «Песчаный берег» коричневые', 12, 27, 10);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (42, 'Женские босоножки «Черный кофе» со скульптурным каблуком', 13, 18, 3);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (43, 'Босоножки женские «Летний бриз»', 14, 21, 23);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (44, 'Босоножки женские «Летний бриз»', 14, 25, 23);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (45, 'Босоножки женские «Летний бриз»', 14, 27, 23);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (46, 'Демисезонные туфли натуральная кожа', 14, 19, 25);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (47, 'Демисезонные туфли натуральная кожа', 14, 21, 25);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (48, 'Демисезонные туфли натуральная кожа', 14, 23, 25);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (49, 'Туфли женские натуральная кожа с металлическими вставками', 13, 19, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (50, 'Туфли женские натуральная кожа с металлическими вставками', 13, 23, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (51, 'Туфли женские натуральная кожа с металлическими вставками', 13, 25, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (52, 'Туфли женские натуральная кожа с металлическими вставками', 13, 27, 4);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (53, 'Туфли классические лодочки натуральная кожа', 12, 18, 9);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (54, 'Туфли классические лодочки натуральная кожа', 12, 23, 9);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (55, 'Кроссовки белые с оранжевым и красным', 2, 18, 2);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (56, 'Кроссовки белые с оранжевым и красным', 2, 19, 2);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (57, 'Кроссовки летние кожаные', 2, 21, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (58, 'Кроссовки летние кожаные', 2, 22, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (59, 'Кроссовки летние кожаные', 2, 23, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (60, 'Кроссовки летние кожаные', 2, 24, 5);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (61, 'Кроссовки кожаные', 12, 18, 16);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (62, 'Кроссовки кожаные', 12, 19, 16);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (63, 'Кроссовки кожаные', 12, 23, 16);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (64, 'Кроссовки кожаные', 12, 25, 16);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (65, 'Кроссовки «Стиль и комфорт»', 12, 18, 3);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (66, 'Кроссовки «Стиль и комфорт»', 12, 23, 3);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (67, 'Кроссовки для бега «Драйв»', 15, 30, 18);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (68, 'Кроссовки для бега «Драйв»', 15, 31, 18);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (69, 'Кроссовки для бега «Драйв»', 15, 32, 18);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (70, 'Кроссовки для бега «Драйв»', 15, 33, 18);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (71, 'Кроссовки «Азимут Бег»', 15, 23, 50);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (72, 'Кроссовки «Азимут Бег»', 15, 24, 50);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (73, 'Кроссовки «Азимут Бег»', 15, 25, 50);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (74, 'Кроссовки «Азимут Бег»', 15, 26, 50);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (75, 'Кроссовки «Азимут Бег»', 15, 27, 50);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (76, 'Кроссовки «Азимут Бег»', 15, 29, 50);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (77, 'Кроссовки', 2, 29, 3);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (78, 'Кроссовки', 2, 31, 3);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (79, 'Кроссовки', 2, 34, 3);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (80, 'Черные туфли в классическом стиле', 10, 27, 23);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (81, 'Черные туфли в классическом стиле', 10, 29, 23);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (82, 'Черные туфли в классическом стиле', 10, 33, 23);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (83, 'Туфли мужские светлые классика демисезонные', 16, 31, 15);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (84, 'Туфли мужские светлые классика демисезонные', 16, 33, 15);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (85, 'Туфли мужские светлые классика демисезонные', 16, 34, 15);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (86, 'Туфли из натуральной кожи', 16, 34, 3);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (87, 'Ботинки мужские демисезонные', 10, 29, 1);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (88, 'Ботинки мужские демисезонные', 10, 31, 1);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (89, 'Ботинки черные из натуральной кожи', 13, 31, 20);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (90, 'Ботинки черные из натуральной кожи', 13, 33, 20);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (91, 'Ботинки зимние классические', 10, 29, 30);
INSERT INTO public.stock_item (id_stock_item, product_name, id_production, id_size, quantity_for_order) VALUES (92, 'Ботинки зимние классические', 10, 31, 30);


--
-- TOC entry 5104 (class 0 OID 20051)
-- Dependencies: 235
-- Data for Name: subcategory; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.subcategory (id_subcategory, subcategory) VALUES (1, 'Кроссовки');
INSERT INTO public.subcategory (id_subcategory, subcategory) VALUES (2, 'Сапоги');
INSERT INTO public.subcategory (id_subcategory, subcategory) VALUES (3, 'Босоножки');
INSERT INTO public.subcategory (id_subcategory, subcategory) VALUES (4, 'Туфли');
INSERT INTO public.subcategory (id_subcategory, subcategory) VALUES (5, 'цена');
INSERT INTO public.subcategory (id_subcategory, subcategory) VALUES (6, 'Ботинки');


--
-- TOC entry 5106 (class 0 OID 20057)
-- Dependencies: 237
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (1, 'Иванов', 'Иван', 'Сергеевич', 'isivanov', 1);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (2, 'Петров', 'Пётр', 'Алексеевич', 'papetrov', 2);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (3, 'Кузнецова', 'Екатерина', 'Андреевна', 'ekuznetsova', 2);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (4, 'Сидорова', 'Анна', 'Дмитриевна', 'asidorova', 3);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (5, 'Смирнов', 'Дмитрий', 'Владимирович', 'dsmirnov', 3);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (6, 'Попов', 'Алексей', 'Николаевич', 'apopov', 1);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (7, 'Васильева', 'Ольга', 'Игоревна', 'ovasileva', 3);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (8, 'Соколов', 'Павел', 'Викторович', 'psokolov', 2);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (9, 'Михайлова', 'Татьяна', 'Юрьевна', 'tmikhailova', 3);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (10, 'Новикова', 'Наталья', 'Сергеевна', 'nnovikova', 2);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (11, 'Фёдоров', 'Андрей', 'Максимович', 'afedorov', 1);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (12, 'Морозов', 'Сергей', 'Павлович', 'smorozov', 3);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (13, 'Волкова', 'Юлия', 'Александровна', 'jvolkova', 2);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (14, 'Алексеев', 'Артём', 'Евгеньевич', 'aalekseev', 3);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (15, 'Лебедева', 'Ирина', 'Владимировна', 'ilebedeva', 3);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (16, 'Егоров', 'Никита', 'Денисович', 'negorov', 2);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (17, 'Павлова', 'Елена', 'Петровна', 'epavlova', 3);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (18, 'Козлов', 'Роман', 'Олегович', 'rkozlov', 1);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (19, 'Степанова', 'Виктория', 'Романовна', 'vstepanova', 2);
INSERT INTO public."user" (id_user, surname, name, patronymic, login, id_role) VALUES (20, 'Николаев', 'Владимир', 'Иванович', 'vnikolaev', 3);


--
-- TOC entry 5123 (class 0 OID 0)
-- Dependencies: 220
-- Name: category_id_category_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.category_id_category_seq', 1, false);


--
-- TOC entry 5124 (class 0 OID 0)
-- Dependencies: 222
-- Name: composition_id_composition_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.composition_id_composition_seq', 1, false);


--
-- TOC entry 5125 (class 0 OID 0)
-- Dependencies: 224
-- Name: order_id_order_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_id_order_seq', 1, false);


--
-- TOC entry 5126 (class 0 OID 0)
-- Dependencies: 226
-- Name: product_id_product_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_id_product_seq', 1, false);


--
-- TOC entry 5127 (class 0 OID 0)
-- Dependencies: 228
-- Name: production_id_production_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.production_id_production_seq', 1, false);


--
-- TOC entry 5128 (class 0 OID 0)
-- Dependencies: 230
-- Name: role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_id_seq', 1, false);


--
-- TOC entry 5129 (class 0 OID 0)
-- Dependencies: 232
-- Name: size_id_size_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.size_id_size_seq', 1, false);


--
-- TOC entry 5130 (class 0 OID 0)
-- Dependencies: 234
-- Name: stock_item_id_stock_item_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stock_item_id_stock_item_seq', 1, false);


--
-- TOC entry 5131 (class 0 OID 0)
-- Dependencies: 236
-- Name: subcategory_id_subcategory_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subcategory_id_subcategory_seq', 1, false);


--
-- TOC entry 5132 (class 0 OID 0)
-- Dependencies: 238
-- Name: user_id_user_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_id_user_seq', 1, false);


--
-- TOC entry 4912 (class 2606 OID 20078)
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (id_category);


--
-- TOC entry 4914 (class 2606 OID 20080)
-- Name: composition composition_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.composition
    ADD CONSTRAINT composition_pkey PRIMARY KEY (id_composition);


--
-- TOC entry 4916 (class 2606 OID 20082)
-- Name: order order_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_pkey PRIMARY KEY (id_order);


--
-- TOC entry 4918 (class 2606 OID 20084)
-- Name: product product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (id_product);


--
-- TOC entry 4920 (class 2606 OID 20086)
-- Name: production production_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.production
    ADD CONSTRAINT production_pkey PRIMARY KEY (id_production);


--
-- TOC entry 4922 (class 2606 OID 20088)
-- Name: role role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_pkey PRIMARY KEY (id);


--
-- TOC entry 4924 (class 2606 OID 20090)
-- Name: size size_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.size
    ADD CONSTRAINT size_pkey PRIMARY KEY (id_size);


--
-- TOC entry 4926 (class 2606 OID 20092)
-- Name: stock_item stock_item_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stock_item
    ADD CONSTRAINT stock_item_pkey PRIMARY KEY (id_stock_item);


--
-- TOC entry 4928 (class 2606 OID 20094)
-- Name: subcategory subcategory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategory
    ADD CONSTRAINT subcategory_pkey PRIMARY KEY (id_subcategory);


--
-- TOC entry 4930 (class 2606 OID 20096)
-- Name: user user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (id_user);


--
-- TOC entry 4931 (class 2606 OID 20097)
-- Name: order order_id_category_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_id_category_fkey FOREIGN KEY (id_category) REFERENCES public.category(id_category) NOT VALID;


--
-- TOC entry 4932 (class 2606 OID 20102)
-- Name: order order_id_production_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_id_production_fkey FOREIGN KEY (id_production) REFERENCES public.production(id_production) NOT VALID;


--
-- TOC entry 4933 (class 2606 OID 20107)
-- Name: order order_id_size_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_id_size_fkey FOREIGN KEY (id_size) REFERENCES public.size(id_size) NOT VALID;


--
-- TOC entry 4934 (class 2606 OID 20112)
-- Name: order order_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_id_user_fkey FOREIGN KEY (id_user) REFERENCES public."user"(id_user) NOT VALID;


--
-- TOC entry 4935 (class 2606 OID 20117)
-- Name: product product_id_category_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_id_category_fkey FOREIGN KEY (id_category) REFERENCES public.category(id_category) NOT VALID;


--
-- TOC entry 4936 (class 2606 OID 20122)
-- Name: product product_id_production_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_id_production_fkey FOREIGN KEY (id_production) REFERENCES public.production(id_production) NOT VALID;


--
-- TOC entry 4937 (class 2606 OID 20127)
-- Name: product product_id_subcategory_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_id_subcategory_fkey FOREIGN KEY (id_subcategory) REFERENCES public.subcategory(id_subcategory) NOT VALID;


--
-- TOC entry 4938 (class 2606 OID 20132)
-- Name: stock_item stock_item_id_production_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stock_item
    ADD CONSTRAINT stock_item_id_production_fkey FOREIGN KEY (id_production) REFERENCES public.production(id_production) NOT VALID;


--
-- TOC entry 4939 (class 2606 OID 20137)
-- Name: stock_item stock_item_id_size_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stock_item
    ADD CONSTRAINT stock_item_id_size_fkey FOREIGN KEY (id_size) REFERENCES public.size(id_size) NOT VALID;


--
-- TOC entry 4940 (class 2606 OID 20142)
-- Name: user user_id_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_id_role_fkey FOREIGN KEY (id_role) REFERENCES public.role(id) NOT VALID;


-- Completed on 2026-12-02 21:14:48

--
-- PostgreSQL database dump complete
--

\unrestrict IA5dP52EZER9gS1BwBhctT5tjxytDlmZboLN7hgnn6uGGlJtxQA9dC7R6k4qkeg

