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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: five_table; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.five_table (
    five_table_id integer NOT NULL,
    name character varying(30) NOT NULL,
    type character varying(30) NOT NULL,
    row3 character varying(30) NOT NULL
);


ALTER TABLE public.five_table OWNER TO freecodecamp;

--
-- Name: five_table_table_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.five_table_table_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.five_table_table_id_seq OWNER TO freecodecamp;

--
-- Name: five_table_table_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.five_table_table_id_seq OWNED BY public.five_table.five_table_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_type text NOT NULL,
    age_in_millions_of_years integer,
    description text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(30) NOT NULL,
    moon_type text NOT NULL,
    age_in_million_of_year integer,
    life boolean,
    planet_id integer,
    moon_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(30) NOT NULL,
    planet_type text,
    age_in_million_of_year integer,
    life boolean,
    star_id integer,
    planet_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer,
    star_type text NOT NULL,
    age_in_million_of_year integer,
    weight_solar_masses numeric(10,2)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: five_table five_table_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.five_table ALTER COLUMN five_table_id SET DEFAULT nextval('public.five_table_table_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: five_table; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.five_table VALUES (1, 'its', 'so', 'hard');
INSERT INTO public.five_table VALUES (3, 'help', 'me', 'please');
INSERT INTO public.five_table VALUES (4, 'need', 'more', 'time');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky way', 'Spiral', 13600, 'Galaxy chứa Hệ Mặt Trời');
INSERT INTO public.galaxy VALUES (2, 'Andromede', 'Spiral', 10000, 'Gần nhất với Milky Way');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 10000, 'Thành viên nhóm Local Group');
INSERT INTO public.galaxy VALUES (4, 'Sombero', 'Lenticular', 13000, 'Hình dáng như chiếc nón sombrero');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 14000, 'Nổi tiếng với cánh tay xoắn ốc rõ');
INSERT INTO public.galaxy VALUES (6, 'LMC', 'Irregular', 13000, 'Vệ tinh của Milky Way');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Moon', 'Rocky', 4500, false, 3, 1);
INSERT INTO public.moon VALUES ('Phobos', 'Phobos', 4500, false, 4, 2);
INSERT INTO public.moon VALUES ('Deimos', 'Rocky', 4500, false, 4, 3);
INSERT INTO public.moon VALUES ('Io', 'Rocky', 4500, false, 5, 4);
INSERT INTO public.moon VALUES ('Europa', 'Icy', 4500, false, 5, 5);
INSERT INTO public.moon VALUES ('Ganymede', 'Icy/Rocky', 4500, false, 5, 6);
INSERT INTO public.moon VALUES ('Callisto', 'Icy/Rocky', 4500, false, 5, 7);
INSERT INTO public.moon VALUES ('Titan', 'Icy', 4500, false, 6, 8);
INSERT INTO public.moon VALUES ('Enceladus', 'Icy', 4500, false, 6, 9);
INSERT INTO public.moon VALUES ('Rhea', 'Icy', 4500, false, 6, 10);
INSERT INTO public.moon VALUES ('Dione', 'Icy', 4500, false, 6, 11);
INSERT INTO public.moon VALUES ('Tethys', 'Icy', 4500, false, 6, 12);
INSERT INTO public.moon VALUES ('Mimas', 'Icy', 4500, false, 6, 13);
INSERT INTO public.moon VALUES ('Miranda', 'Icy/Rocky', 4500, false, 7, 14);
INSERT INTO public.moon VALUES ('Ariel', 'Icy', 4500, false, 7, 15);
INSERT INTO public.moon VALUES ('Umbriel', 'Icy', 4500, false, 7, 16);
INSERT INTO public.moon VALUES ('Titania', 'Icy', 4500, false, 7, 17);
INSERT INTO public.moon VALUES ('Oberon', 'Icy', 4500, false, 7, 18);
INSERT INTO public.moon VALUES ('Triton', 'Icy', 4500, false, 7, 19);
INSERT INTO public.moon VALUES ('Nereid', 'Icy', 4500, false, 7, 20);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', 'Terrestrial', 4500, false, 1, 1);
INSERT INTO public.planet VALUES ('Venus', 'Terrestrial', 4500, false, 1, 2);
INSERT INTO public.planet VALUES ('Earth', 'Terrestrial', 4500, true, 1, 3);
INSERT INTO public.planet VALUES ('Mars', 'Terrestrial', 4500, false, 1, 4);
INSERT INTO public.planet VALUES ('Jupiter', 'Gas Giant', 4500, false, 1, 5);
INSERT INTO public.planet VALUES ('Saturn', 'Gas Giant', 4500, false, 1, 6);
INSERT INTO public.planet VALUES ('Proxima b', 'Exoplanet', 4500, false, 2, 7);
INSERT INTO public.planet VALUES ('Kepler-22b', 'Exoplanet', 4000, false, 3, 8);
INSERT INTO public.planet VALUES ('Kepler-452b', 'Exoplanet', 6000, false, 3, 9);
INSERT INTO public.planet VALUES ('Gliese 581g', 'Exoplanet', 7000, false, 4, 10);
INSERT INTO public.planet VALUES ('TRAPPIST-1e', 'Exoplanet', 5000, false, 5, 11);
INSERT INTO public.planet VALUES ('HD 209458 b', 'Hot Jupiter', 4000, false, 6, 12);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type', 4600, 1.00);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M-type', 4500, 0.12);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'A-type', 250, 2.02);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'M-type', 8000, 20.00);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 'B-type', 8000, 21.00);
INSERT INTO public.star VALUES (6, 'Andromeda A', 2, 'F-type', 6000, 1.50);


--
-- Name: five_table_table_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.five_table_table_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: five_table five_table_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.five_table
    ADD CONSTRAINT five_table_name_key UNIQUE (name);


--
-- Name: five_table five_table_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.five_table
    ADD CONSTRAINT five_table_pkey PRIMARY KEY (five_table_id);


--
-- Name: five_table five_table_row3_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.five_table
    ADD CONSTRAINT five_table_row3_key UNIQUE (row3);


--
-- Name: five_table five_table_type_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.five_table
    ADD CONSTRAINT five_table_type_key UNIQUE (type);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

