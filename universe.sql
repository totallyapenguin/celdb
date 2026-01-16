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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30),
    type text,
    galaxy_size integer NOT NULL,
    galaxy_mass character varying(20)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: life; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.life (
    life_id integer NOT NULL,
    alive boolean NOT NULL,
    name character varying(20) NOT NULL,
    planet_id integer
);


ALTER TABLE public.life OWNER TO freecodecamp;

--
-- Name: life_fake_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.life_fake_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.life_fake_id_seq OWNER TO freecodecamp;

--
-- Name: life_fake_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.life_fake_id_seq OWNED BY public.life.life_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30),
    moon_mass numeric,
    distance integer,
    moon_size numeric NOT NULL,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30),
    planet_mass numeric,
    gas_giant boolean,
    distance numeric,
    planet_size numeric NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    star_mass character varying(20),
    star_type character varying(10),
    main_sequence boolean,
    star_size integer NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: life life_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life ALTER COLUMN life_id SET DEFAULT nextval('public.life_fake_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milkyway', 'Sb', 27, '1.15x10^12');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'SA', 46, '1.15x10^12');
INSERT INTO public.galaxy VALUES (3, 'LMC', 'SBm', 10, '1x10^11');
INSERT INTO public.galaxy VALUES (4, 'SMC', 'SBm pec', 6, '7x10^9');
INSERT INTO public.galaxy VALUES (5, 'Triangulum', 'SAcd', 19, '5x10^10');
INSERT INTO public.galaxy VALUES (6, 'Messier forty nine', 'E2', 49, NULL);


--
-- Data for Name: life; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.life VALUES (1, true, 'mammal', 3);
INSERT INTO public.life VALUES (2, false, 'dead', 2);
INSERT INTO public.life VALUES (3, false, 'deader', 4);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 0.012, NULL, 0.27, 1);
INSERT INTO public.moon VALUES (2, 'Mimas', 0.0005, NULL, 0.12, 6);
INSERT INTO public.moon VALUES (3, 'Enceladus', 0.002, NULL, 0.14, 6);
INSERT INTO public.moon VALUES (4, 'Tethys', 0.008, NULL, 0.3, 6);
INSERT INTO public.moon VALUES (5, 'Dione', 0.015, NULL, 0.32, 6);
INSERT INTO public.moon VALUES (6, 'Rhea', 0.03, NULL, 0.44, 6);
INSERT INTO public.moon VALUES (7, 'Titan', 0.21, NULL, 0.75, 6);
INSERT INTO public.moon VALUES (8, 'Lapetus', 0.025, NULL, 0.42, 6);
INSERT INTO public.moon VALUES (9, 'Io', 1.22, NULL, 1.1, 5);
INSERT INTO public.moon VALUES (10, 'Europa', 0.54, NULL, 0.89, 5);
INSERT INTO public.moon VALUES (11, 'Ganymede', 2.01, NULL, 1.5, 5);
INSERT INTO public.moon VALUES (12, 'Callisto', 1.4, NULL, 1.3, 5);
INSERT INTO public.moon VALUES (13, 'Amalthea', 0.05, NULL, 0.0002, 5);
INSERT INTO public.moon VALUES (14, 'Triton', 0.29, NULL, 0.78, 8);
INSERT INTO public.moon VALUES (15, 'Phobos', NULL, NULL, 0.0005, 4);
INSERT INTO public.moon VALUES (16, 'Deimos', NULL, NULL, 0.0005, 4);
INSERT INTO public.moon VALUES (21, 'fake_1', NULL, NULL, 1, 1);
INSERT INTO public.moon VALUES (17, 'fake2', NULL, NULL, 1, 1);
INSERT INTO public.moon VALUES (18, 'fake3', NULL, NULL, 1, 1);
INSERT INTO public.moon VALUES (19, 'fake4', NULL, NULL, 1, 1);
INSERT INTO public.moon VALUES (20, 'fake5', NULL, NULL, 1, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0.055, false, 0.3, 0.38, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 0.8, false, 0.3, 0.95, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 1, false, 1, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 0.1, false, NULL, 0.5, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 317.8, true, NULL, 11.2, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 95.2, true, NULL, 9.5, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 14.5, false, NULL, 4, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 17.1, false, NULL, 3.8, 1);
INSERT INTO public.planet VALUES (9, 'fake1', NULL, NULL, NULL, 1, 3);
INSERT INTO public.planet VALUES (10, 'fake2', NULL, NULL, NULL, 1, 3);
INSERT INTO public.planet VALUES (12, 'fake4', NULL, NULL, NULL, 1, 2);
INSERT INTO public.planet VALUES (11, 'fake3', NULL, NULL, NULL, 1, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', '1', 'G2V', true, 109, 1);
INSERT INTO public.star VALUES (2, 'Gliese 445', '0.24', 'M4', true, 29, 1);
INSERT INTO public.star VALUES (3, 'Zeta Leporis', '1.46', 'A2', true, 163, 1);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', '0.12', 'M5', false, 16, 1);
INSERT INTO public.star VALUES (5, 'Barnards Star', '0.168', 'M4', false, 20, 1);
INSERT INTO public.star VALUES (6, 'Betelgeuse', '650', 'M1', false, 1635, 1);


--
-- Name: life_fake_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.life_fake_id_seq', 3, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_star_id_key UNIQUE (galaxy_id);


--
-- Name: life life_fakename_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life
    ADD CONSTRAINT life_fakename_key UNIQUE (name);


--
-- Name: life life_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life
    ADD CONSTRAINT life_pkey PRIMARY KEY (life_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: life life_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.life
    ADD CONSTRAINT life_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

