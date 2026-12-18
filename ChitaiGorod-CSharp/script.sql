--
-- PostgreSQL database dump
--

\restrict ltkLesGAi4D9zYi4a7ghLpX7Hj2sXEMtNKjnlAgcSucRey7t6V7fcTCbs3FsbMh

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- *not* creating schema, since initdb creates it


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS '';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Adress; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Adress" (
    "ID" integer NOT NULL,
    "Index" integer NOT NULL,
    "Street_ID" integer NOT NULL,
    "House_Number" integer NOT NULL
);


--
-- Name: Adress_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Adress_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Adress_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Adress_ID_seq" OWNED BY public."Adress"."ID";


--
-- Name: Category; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Category" (
    "ID" integer NOT NULL,
    "Name" character varying NOT NULL
);


--
-- Name: Category_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Category_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Category_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Category_ID_seq" OWNED BY public."Category"."ID";


--
-- Name: City; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."City" (
    "ID" integer NOT NULL,
    "Name" character varying NOT NULL
);


--
-- Name: City_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."City_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: City_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."City_ID_seq" OWNED BY public."City"."ID";


--
-- Name: Ed_izm; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Ed_izm" (
    "ID" integer NOT NULL,
    "Name" character varying NOT NULL
);


--
-- Name: Ed_izm_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Ed_izm_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Ed_izm_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Ed_izm_ID_seq" OWNED BY public."Ed_izm"."ID";


--
-- Name: Postavshik; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Postavshik" (
    "ID" integer NOT NULL,
    "Name" character varying NOT NULL
);


--
-- Name: Postavshik_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Postavshik_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Postavshik_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Postavshik_ID_seq" OWNED BY public."Postavshik"."ID";


--
-- Name: Proizvoditel; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Proizvoditel" (
    "ID" integer NOT NULL,
    "Name" character varying
);


--
-- Name: Proizvoditel_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Proizvoditel_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Proizvoditel_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Proizvoditel_ID_seq" OWNED BY public."Proizvoditel"."ID";


--
-- Name: Role; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Role" (
    "ID" integer NOT NULL,
    "Name" character varying NOT NULL
);


--
-- Name: Role_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Role_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Role_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Role_ID_seq" OWNED BY public."Role"."ID";


--
-- Name: SostavZakaza; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."SostavZakaza" (
    "ID" integer NOT NULL,
    "Zakaz_ID" integer NOT NULL,
    "Article" character varying NOT NULL,
    "Count" integer NOT NULL
);


--
-- Name: SostavZakaza_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."SostavZakaza_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: SostavZakaza_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."SostavZakaza_ID_seq" OWNED BY public."SostavZakaza"."ID";


--
-- Name: Statuses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Statuses" (
    "ID" integer NOT NULL,
    "Name" character varying NOT NULL
);


--
-- Name: Statuses_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Statuses_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Statuses_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Statuses_ID_seq" OWNED BY public."Statuses"."ID";


--
-- Name: Streets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Streets" (
    "ID" integer NOT NULL,
    "Name" character varying NOT NULL,
    "City_ID" integer NOT NULL
);


--
-- Name: Streets_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Streets_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Streets_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Streets_ID_seq" OWNED BY public."Streets"."ID";


--
-- Name: Tovari; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Tovari" (
    "Article" character varying NOT NULL,
    "Name" character varying NOT NULL,
    "Ed_Izm_ID" integer NOT NULL,
    "Price" numeric(12,2) NOT NULL,
    "Postavshik_ID" integer NOT NULL,
    "Proizvoditel_ID" integer NOT NULL,
    "Category_ID" integer NOT NULL,
    "Skidka" integer,
    "Count" integer NOT NULL,
    "Description" character varying,
    "Photo" character varying NOT NULL
);


--
-- Name: Users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Users" (
    "ID" integer NOT NULL,
    "Famil" character varying NOT NULL,
    "Name" character varying NOT NULL,
    "Otchestvo" character varying,
    "Login" character varying NOT NULL,
    "Password" character varying NOT NULL,
    "Role_ID" integer NOT NULL
);


--
-- Name: Users_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Users_ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Users_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Users_ID_seq" OWNED BY public."Users"."ID";


--
-- Name: Zakazi; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Zakazi" (
    "ID_Zakaz" integer NOT NULL,
    "Date_Zakaza" date NOT NULL,
    "Date_dostavka" date,
    "Adress vidahi" integer NOT NULL,
    "Client_ID" integer NOT NULL,
    "Code receipt " character varying(3),
    "Status_ID" integer NOT NULL
);


--
-- Name: Zakazi_ID_Zakaz_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Zakazi_ID_Zakaz_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Zakazi_ID_Zakaz_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Zakazi_ID_Zakaz_seq" OWNED BY public."Zakazi"."ID_Zakaz";


--
-- Name: Adress ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Adress" ALTER COLUMN "ID" SET DEFAULT nextval('public."Adress_ID_seq"'::regclass);


--
-- Name: Category ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Category" ALTER COLUMN "ID" SET DEFAULT nextval('public."Category_ID_seq"'::regclass);


--
-- Name: City ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."City" ALTER COLUMN "ID" SET DEFAULT nextval('public."City_ID_seq"'::regclass);


--
-- Name: Ed_izm ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Ed_izm" ALTER COLUMN "ID" SET DEFAULT nextval('public."Ed_izm_ID_seq"'::regclass);


--
-- Name: Postavshik ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Postavshik" ALTER COLUMN "ID" SET DEFAULT nextval('public."Postavshik_ID_seq"'::regclass);


--
-- Name: Proizvoditel ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Proizvoditel" ALTER COLUMN "ID" SET DEFAULT nextval('public."Proizvoditel_ID_seq"'::regclass);


--
-- Name: Role ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Role" ALTER COLUMN "ID" SET DEFAULT nextval('public."Role_ID_seq"'::regclass);


--
-- Name: SostavZakaza ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SostavZakaza" ALTER COLUMN "ID" SET DEFAULT nextval('public."SostavZakaza_ID_seq"'::regclass);


--
-- Name: Statuses ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Statuses" ALTER COLUMN "ID" SET DEFAULT nextval('public."Statuses_ID_seq"'::regclass);


--
-- Name: Streets ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Streets" ALTER COLUMN "ID" SET DEFAULT nextval('public."Streets_ID_seq"'::regclass);


--
-- Name: Users ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Users" ALTER COLUMN "ID" SET DEFAULT nextval('public."Users_ID_seq"'::regclass);


--
-- Name: Zakazi ID_Zakaz; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Zakazi" ALTER COLUMN "ID_Zakaz" SET DEFAULT nextval('public."Zakazi_ID_Zakaz_seq"'::regclass);


--
-- Data for Name: Adress; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Adress" ("ID", "Index", "Street_ID", "House_Number") FROM stdin;
1	420151	1	32
2	125061	2	8
3	630370	3	24
28	125837	3	40
4	400562	4	32
5	614510	5	47
6	410542	6	46
7	620839	7	8
8	443890	8	1
18	625590	8	20
26	394242	8	43
9	603379	9	46
10	603721	10	41
11	410172	11	13
12	614611	12	50
13	454311	13	19
14	660007	14	19
15	603036	15	4
16	394060	16	43
17	410661	17	50
19	625683	18	44
20	450983	19	26
21	394782	20	3
24	344288	20	1
22	603002	21	28
23	450558	22	30
25	614164	23	30
27	660540	24	25
29	125703	25	49
30	625283	26	46
31	614753	27	35
32	426030	5	44
33	450375	28	44
34	625560	29	12
35	630201	19	17
36	190949	30	26
\.


--
-- Data for Name: Category; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Category" ("ID", "Name") FROM stdin;
1	Художественная литература
2	Учебник для вузов
3	Хрестоматия
4	Учебное пособие
\.


--
-- Data for Name: City; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."City" ("ID", "Name") FROM stdin;
1	 г. Лесной
\.


--
-- Data for Name: Ed_izm; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Ed_izm" ("ID", "Name") FROM stdin;
1	шт.
\.


--
-- Data for Name: Postavshik; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Postavshik" ("ID", "Name") FROM stdin;
1	Виктор Астафьев
2	Гилберт Кит Честертон
3	Кирилл Каланджи
4	Людмила Улицкая
5	Аркадий Гайдар
6	Юрий Родичев
7	Дэниел Джей Барретт
8	Шон Кэрролл
9	Яков Гордин
10	Иосиф Бродский
11	Янь Чуннянь Янь Чуннянь
12	Дмитрий Мережковский
13	Дмитрий Щербаков
14	Роджер Осборн, Дэн Стерджис
15	Любовь Беликова, Инна Ерофеева, Татьяна Шутова
16	Сергей Моргачев
17	Екатерина Габарта, Ирина Игнатьева
18	Татьяна Лопаткина, Софья Маннапова
\.


--
-- Data for Name: Proizvoditel; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Proizvoditel" ("ID", "Name") FROM stdin;
1	Яуза
2	Т8 Издательские технологии
3	Прогресс книга
4	Время
6	Неолит
7	Амрита-Русь
8	Златоуст
9	Аспект Пресс
10	ВКН
5	Лениздат
\.


--
-- Data for Name: Role; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Role" ("ID", "Name") FROM stdin;
1	Администратор
2	Менеджер
3	Авторизированный клиент
\.


--
-- Data for Name: SostavZakaza; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."SostavZakaza" ("ID", "Zakaz_ID", "Article", "Count") FROM stdin;
1	1	А112Т4	2
2	1	G843H5	2
3	2	G843H5	1
4	2	А112Т4	1
5	3	D325D4	10
6	3	S432T5	10
7	4	F325D4	4
8	4	D325D4	4
9	5	G432G6	20
10	5	H542F5	20
11	6	А112Т4	2
12	6	G843H5	2
13	7	C346F5	3
14	7	F256G6	3
15	8	F325D4	1
16	8	G432G6	1
17	9	J532V5	1
18	9	F256G6	1
19	10	F256G6	5
20	10	J532V5	5
\.


--
-- Data for Name: Statuses; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Statuses" ("ID", "Name") FROM stdin;
1	Завершен
2	Новый
\.


--
-- Data for Name: Streets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Streets" ("ID", "Name", "City_ID") FROM stdin;
1	 ул. Вишневая	1
2	 ул. Подгорная	1
3	 ул. Шоссейная	1
4	 ул. Зеленая	1
5	 ул. Маяковского	1
6	 ул. Светлая	1
7	 ул. Цветочная	1
8	 ул. Коммунистическая	1
9	 ул. Спортивная	1
10	 ул. Гоголя	1
11	 ул. Северная	1
12	 ул. Молодежная	1
13	 ул. Новая	1
14	 ул. Октябрьская	1
15	 ул. Садовая	1
16	 ул. Фрунзе	1
17	 ул. Школьная	1
18	 ул. 8 Марта	1
19	 ул. Комсомольская	1
20	 ул. Чехова	1
21	 ул. Дзержинского	1
22	 ул. Набережная	1
23	  ул. Степная	1
24	 ул. Солнечная	1
25	 ул. Партизанская	1
26	 ул. Победы	1
27	 ул. Полевая	1
28	ул. Клубная	1
29	 ул. Некрасова	1
30	 ул. Мичурина	1
\.


--
-- Data for Name: Tovari; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Tovari" ("Article", "Name", "Ed_Izm_ID", "Price", "Postavshik_ID", "Proizvoditel_ID", "Category_ID", "Skidka", "Count", "Description", "Photo") FROM stdin;
G843H5	Тайны и загадки отца БраунаТайны и загадки отца Брауна	1	193.00	2	1	1	30	9	Гилберт Кит Честертон — признанный классик английской литературы, один из самых ярких писателей первой половины XX века. Классикой стали его романы и многочисленные эссе, однако любовь массового читателя принесли ему рассказы об отце Брауне, тихом, застенчивом священнике, мастерски раскрывающем наиболее запутанные загадки и преступления. 	2.jpg
D325D4	Девайс	1	1599.00	3	2	1	5	12	Молодой фрилансер Захар Скаро устраивается на очередную подработку. Задача, казалось бы, тривиальная: тестирование нового устройства. Вот только вопрос в том, тестированием какой реальности занимается этот новый Девайс?	3.jpg
S432T5	Необыкновенное обыкновенное чудо. Школьные истории	1	549.00	4	2	1	15	15	\N	4.jpg
F325D4	Чук и Гек	1	209.00	5	2	1	18	3	В книгу вошли повести и рассказы Аркадия Петровича Гайдара: "Чук и Гек", "Горячий камень" и "Сказка о военной тайне, о Мальчише-Кибальчише и его твердом слове"	5.jpg
G432G6	Информационная безопасность. Национальные стандарты Российской Федерации. 3-е издание. Учебное пособие	1	3899.00	6	3	2	22	3	В учебном пособии рассмотрено более 300 действующих открытых документов национальной системы стандартизации Российской Федерации, включая международные и межгосударственные стандарты в области информационной безопасности по состоянию на начало 2023 года.	6.jpg
H542F5	Linux. Командная строка. Лучшие практики	1	1799.00	7	3	2	4	5	Перейдите на новый уровень работы в Linux! Если вы системный администратор, разработчик программного обеспечения, SRE-инженер или пользователь Linux, книга поможет вам работать быстрее, элегантнее и эффективнее. 	7.jpg
C346F5	Квантовые миры и возникновение пространства-времени	1	1349.00	8	3	2	5	4	Шон Кэрролл — физик-теоретик и один из самых известных в мире популяризаторов науки — заставляет нас по-новому взглянуть на физику. Столкновение с главной загадкой квантовой механики полностью поменяет наши представления о пространстве и времени.	8.jpg
F256G6	Вселенная. Происхождение жизни, смысл нашего существования и огромный космос	1	1799.00	8	3	2	6	2	Знаменитый физик Шон Кэрролл в свойственной ему увлекательной манере объясняет принципы, которые лежат в основах научных революций от Дарвина до Эйнштейна, и показывает как невероятные научные открытия последнего столетия изменили наш мир.	9.jpg
J532V5	Пушкин. Бродский. Империя и судьба. В 2-х томах (комплект из 2-х книг)	1	529.00	9	4	3	8	6	Первая книга двухтомника «Пушкин. Бродский. Империя и судьба» пронизана пушкинской темой. Пушкин — «певец империи и свободы» — присутствует даже там, где он впрямую не упоминается, ибо его судьба, как и судьба других героев книги, органично связана с трагедией великой империи.	10.jpg
G643F4	Иосиф Бродский. Избранные эссе (комплект из 6-ти книг)	1	4925.00	10	5	3	2	24	Шесть сборников избранных эссе Иосифа Бродского (1940-1996), великого поэта, драматурга, мыслителя, лауреата Нобелевской премии по литературе (1987): «Будущее или далекое прошлое», «Верь своей боли», «Как читать книгу», «О русской литературе», «О тирании», «Путеводитель по переименованному городу». Все тексты представлены на английском языке и в переводе на русский и открывают автора не только как поэта, но как историка, критика, и глубокого и ироничного мыслителя.	11.jpg
J326V5	Тысячелетие императорской керамикиv	1	2599.00	11	5	3	5	4	Фарфор стал величайшим символом китайской культуры. Это одно из выдающихся изобретений, внесших неоценимый вклад в мировую цивилизацию. 	12.jpg
J632F6	Вечные спутники: Портреты из всемирной литературы	1	1599.00	12	5	3	0	6	Книга "Вечные спутники" - это цикл критических очерков о культуре и великих литераторах, сопровождавших жизнь и творчество русского писателя, поэта, литературного критика и общественного деятеля Дмитрия Мережковского (1865–1941). 	13.jpg
А112Т4	Прокляты и убиты	1	585.00	1	1	1	25	6	Роман-эпопею "Прокляты и убиты" Виктора Астафьева по праву считают одним из самых сильных и пронзительных произведений отечественной военной прозы.	1.jpg
G632H6	Формирование литературной репутации Н.Г.Чернышевского в ХIX-XXI веках	1	1349.00	13	6	3	2	8	Монография Д. А. Щербакова - новаторская. Поэтапно рассмотрены не только многочисленные суждения известных отечественных и зарубежных критиков, литературоведов, философов и политиков, различным образом характеризовавших Н. Г. Чернышевского в связи и вне связи со знаменитым романом "Что делать? 	14.jpg
G543F5	Религиозные верования с древнейших времен до наших дней	1	879.00	13	7	3	4	6	Настоящее издание представляет собой сборник переводов лекций по истории дохристианских и нехристианских религий, прочитанных в Лондоне в период с 1888 по 1891 гг. авторитетными исследователями данного раздела религиоведения. 	16.jpg
M642E5	Теория искусства. Краткий путеводитель	1	879.00	14	6	3	3	2	\N	15.jpg
B653G6	Русский язык: Первые шаги. Часть 3. Учебное пособие	1	2699.00	15	8	4	8	9	Пособие является завершающей частью учебного комплекса. Третья часть содержит 10 уроков (21-30, последний-повторительный). Усвоение лексико-грамматического материала рассчитано примерно на 200-240 часов аудиторных занятий. 	17.jpg
J735J7	Синтетический образ индивидуального психического мира	1	1099.00	16	8	3	9	4	Психика подобна определенным объектам, это фиксируют сами люди в языке и искусстве. В данном исследовании рассматриваются в этом плане образы сосуда, воронки, дерева и крепости.	18.jpg
H436H7	Английский язык в спорте: Учебное пособие	1	1999.00	17	9	4	2	0	Учебное пособие подготовлено для слушателей, изу чающих английский язык как язык специальности	19.jpg
H475R5	Лексика и грамматика современного китайского языка (к тому II учебника «Новый практический курс китайского языка» под редакцией Лю Сюня): учебное пособие	1	608.00	18	10	4	25	12	Пособие выступает дополнением ко второму тому учебника «Новый практический курс китайского языка» (под редакцией Лю Сюня). 	20.jpg
\.


--
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Users" ("ID", "Famil", "Name", "Otchestvo", "Login", "Password", "Role_ID") FROM stdin;
1	Тестовый	Пользователь	1	demo1@example.invalid	Demo-1	1
2	Тестовый	Пользователь	2	demo2@example.invalid	Demo-2	1
3	Тестовый	Пользователь	3	demo3@example.invalid	Demo-3	1
4	Тестовый	Пользователь	4	demo4@example.invalid	Demo-4	2
5	Тестовый	Пользователь	5	demo5@example.invalid	Demo-5	2
6	Тестовый	Пользователь	6	demo6@example.invalid	Demo-6	2
7	Тестовый	Пользователь	7	demo7@example.invalid	Demo-7	3
8	Тестовый	Пользователь	8	demo8@example.invalid	Demo-8	3
9	Тестовый	Пользователь	9	demo9@example.invalid	Demo-9	3
10	Тестовый	Пользователь	10	demo10@example.invalid	Demo-10	3
\.


--
-- Data for Name: Zakazi; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Zakazi" ("ID_Zakaz", "Date_Zakaza", "Date_dostavka", "Adress vidahi", "Client_ID", "Code receipt ", "Status_ID") FROM stdin;
1	2024-02-27	2024-04-20	1	7	901	1
4	2024-02-20	2024-04-23	11	10	904	1
5	2024-03-17	2024-04-24	2	7	905	1
6	2024-03-01	2024-04-25	15	8	906	1
7	2024-03-30	2024-04-26	3	9	907	1
8	2024-03-31	2024-04-27	19	10	908	2
9	2024-04-02	2024-04-28	5	7	909	2
10	2024-04-03	2024-04-29	19	7	910	2
3	2024-03-21	2024-04-22	11	9	903	1
2	2023-09-28	2024-04-21	15	8	902	1
\.


--
-- Name: Adress_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Adress_ID_seq"', 1, true);


--
-- Name: Category_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Category_ID_seq"', 1, true);


--
-- Name: City_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."City_ID_seq"', 1, true);


--
-- Name: Ed_izm_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Ed_izm_ID_seq"', 1, true);


--
-- Name: Postavshik_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Postavshik_ID_seq"', 1, true);


--
-- Name: Proizvoditel_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Proizvoditel_ID_seq"', 1, true);


--
-- Name: Role_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Role_ID_seq"', 1, true);


--
-- Name: SostavZakaza_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."SostavZakaza_ID_seq"', 21, true);


--
-- Name: Statuses_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Statuses_ID_seq"', 2, true);


--
-- Name: Streets_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Streets_ID_seq"', 1, true);


--
-- Name: Users_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Users_ID_seq"', 1, true);


--
-- Name: Zakazi_ID_Zakaz_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Zakazi_ID_Zakaz_seq"', 12, true);


--
-- Name: Adress Adress_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Adress"
    ADD CONSTRAINT "Adress_pkey" PRIMARY KEY ("ID");


--
-- Name: Category Category_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Category"
    ADD CONSTRAINT "Category_pkey" PRIMARY KEY ("ID");


--
-- Name: City City_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."City"
    ADD CONSTRAINT "City_pkey" PRIMARY KEY ("ID");


--
-- Name: Ed_izm Ed_izm_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Ed_izm"
    ADD CONSTRAINT "Ed_izm_pkey" PRIMARY KEY ("ID");


--
-- Name: Postavshik Postavshik_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Postavshik"
    ADD CONSTRAINT "Postavshik_pkey" PRIMARY KEY ("ID");


--
-- Name: Proizvoditel Proizvoditel_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Proizvoditel"
    ADD CONSTRAINT "Proizvoditel_pkey" PRIMARY KEY ("ID");


--
-- Name: Role Role_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Role"
    ADD CONSTRAINT "Role_pkey" PRIMARY KEY ("ID");


--
-- Name: SostavZakaza SostavZakaza_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SostavZakaza"
    ADD CONSTRAINT "SostavZakaza_pkey" PRIMARY KEY ("ID");


--
-- Name: Statuses Statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Statuses"
    ADD CONSTRAINT "Statuses_pkey" PRIMARY KEY ("ID");


--
-- Name: Streets Streets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Streets"
    ADD CONSTRAINT "Streets_pkey" PRIMARY KEY ("ID");


--
-- Name: Tovari Tovari_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Tovari"
    ADD CONSTRAINT "Tovari_pkey" PRIMARY KEY ("Article");


--
-- Name: Users Users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_pkey" PRIMARY KEY ("ID");


--
-- Name: Zakazi Zakazi_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Zakazi"
    ADD CONSTRAINT "Zakazi_pkey" PRIMARY KEY ("ID_Zakaz");


--
-- Name: Tovari FK_Category; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Tovari"
    ADD CONSTRAINT "FK_Category" FOREIGN KEY ("Category_ID") REFERENCES public."Category"("ID");


--
-- Name: Streets FK_City_ID; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Streets"
    ADD CONSTRAINT "FK_City_ID" FOREIGN KEY ("City_ID") REFERENCES public."City"("ID");


--
-- Name: Tovari FK_Post; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Tovari"
    ADD CONSTRAINT "FK_Post" FOREIGN KEY ("Postavshik_ID") REFERENCES public."Postavshik"("ID");


--
-- Name: Tovari FK_Proizv; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Tovari"
    ADD CONSTRAINT "FK_Proizv" FOREIGN KEY ("Proizvoditel_ID") REFERENCES public."Proizvoditel"("ID");


--
-- Name: Users FK_Role; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "FK_Role" FOREIGN KEY ("Role_ID") REFERENCES public."Role"("ID");


--
-- Name: Adress FK_Street_ID; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Adress"
    ADD CONSTRAINT "FK_Street_ID" FOREIGN KEY ("Street_ID") REFERENCES public."Streets"("ID");


--
-- Name: Tovari FK_edIzmID; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Tovari"
    ADD CONSTRAINT "FK_edIzmID" FOREIGN KEY ("Ed_Izm_ID") REFERENCES public."Ed_izm"("ID");


--
-- Name: Zakazi fk_client; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Zakazi"
    ADD CONSTRAINT fk_client FOREIGN KEY ("Client_ID") REFERENCES public."Users"("ID") NOT VALID;


--
-- Name: Zakazi fk_status; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Zakazi"
    ADD CONSTRAINT fk_status FOREIGN KEY ("Status_ID") REFERENCES public."Statuses"("ID") NOT VALID;


--
-- Name: SostavZakaza fk_tovari; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SostavZakaza"
    ADD CONSTRAINT fk_tovari FOREIGN KEY ("Article") REFERENCES public."Tovari"("Article") NOT VALID;


--
-- Name: SostavZakaza fk_zakazi; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SostavZakaza"
    ADD CONSTRAINT fk_zakazi FOREIGN KEY ("Zakaz_ID") REFERENCES public."Zakazi"("ID_Zakaz") NOT VALID;


--
-- PostgreSQL database dump complete
--

\unrestrict ltkLesGAi4D9zYi4a7ghLpX7Hj2sXEMtNKjnlAgcSucRey7t6V7fcTCbs3FsbMh

