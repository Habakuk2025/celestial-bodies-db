--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: celestial_bodies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.celestial_bodies (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    type character varying(20),
    mass real,
    radius real,
    distance_from_sun real
);


ALTER TABLE public.celestial_bodies OWNER TO postgres;

--
-- Name: celestial_bodies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.celestial_bodies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.celestial_bodies_id_seq OWNER TO postgres;

--
-- Name: celestial_bodies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.celestial_bodies_id_seq OWNED BY public.celestial_bodies.id;


--
-- Name: celestial_bodies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.celestial_bodies ALTER COLUMN id SET DEFAULT nextval('public.celestial_bodies_id_seq'::regclass);


--
-- Data for Name: celestial_bodies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.celestial_bodies (id, name, type, mass, radius, distance_from_sun) FROM stdin;
1	Mercury	Planet	0.33	2439.7	57.9
2	Venus	Planet	4.87	6051.8	108.2
3	Earth	Planet	5.97	6371	149.6
4	Mars	Planet	0.642	3389.5	227.9
5	Jupiter	Planet	1898	69911	778.5
6	Saturn	Planet	568	58232	1433.5
7	Uranus	Planet	86.8	25362	2872.5
8	Neptune	Planet	102	24622	4495.1
9	Pluto	Dwarf Planet	0.0146	1188.3	5906.4
10	Moon	Moon	0.073	1737.1	149.6
11	Phobos	Moon	1e-05	11.3	227.9
12	Deimos	Moon	1.8e-06	6.2	227.9
13	Io	Moon	0.089	1821.6	778.5
14	Europa	Moon	0.048	1560.8	778.5
15	Ganymede	Moon	0.148	2634.1	778.5
16	Callisto	Moon	0.107	2410.3	778.5
17	Titan	Moon	0.134	2575.5	1433.5
18	Rhea	Moon	0.023	763.8	1433.5
19	Miranda	Moon	0.00659	235.8	2872.5
20	Ariel	Moon	0.0122	578.9	2872.5
21	Umbriel	Moon	0.0127	584.7	2872.5
22	Titania	Moon	0.035	788.9	2872.5
23	Oberon	Moon	0.03	761.4	2872.5
24	Triton	Moon	0.214	1353.4	4495.1
25	Nereid	Moon	0.0002	170	4495.1
\.


--
-- Name: celestial_bodies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.celestial_bodies_id_seq', 25, true);


--
-- Name: celestial_bodies celestial_bodies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.celestial_bodies
    ADD CONSTRAINT celestial_bodies_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

