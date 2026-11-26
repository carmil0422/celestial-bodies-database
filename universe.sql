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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    diameter_km numeric NOT NULL,
    is_potentially_hazardous boolean NOT NULL,
    discovery_year integer
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type text NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth_ly numeric NOT NULL,
    has_life boolean NOT NULL,
    is_visible boolean NOT NULL,
    star_count_billions integer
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
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    composition text NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days numeric NOT NULL,
    is_tidally_locked boolean NOT NULL,
    has_atmosphere boolean NOT NULL,
    crater_count integer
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
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type text NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_star_au numeric NOT NULL,
    has_life boolean NOT NULL,
    has_rings boolean NOT NULL,
    moon_count integer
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type text NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    mass_solar numeric NOT NULL,
    is_main_sequence boolean NOT NULL,
    has_planets boolean NOT NULL,
    temperature_kelvin integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 939.4, false, 1801);
INSERT INTO public.asteroid VALUES (2, 'Apophis', 0.37, true, 2004);
INSERT INTO public.asteroid VALUES (3, 'Bennu', 0.49, true, 1999);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 13600, 0, true, true, 250);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 2537000, false, true, 1000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12000, 3000000, false, true, 40);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Lenticular', 13250, 29350000, false, false, 800);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 400, 23000000, false, false, 160);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Elliptical', 13240, 53500000, false, false, 1200);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Rocky', 3474, 27.3, true, false, 50000);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Carbonaceous rock', 22, 0.32, true, false, 1200);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Carbonaceous rock', 12, 1.26, true, false, 400);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Silicate and sulfur', 3643, 1.77, true, true, 150);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Water ice and silicate', 3121, 3.55, true, true, 40);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Ice and rock', 5268, 7.15, true, true, 2500);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Ice and rock', 4821, 16.69, true, true, 9000);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 'Water ice', 167, 0.50, true, false, 300);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 'Ice and hydrocarbon', 5150, 15.95, true, true, 120);
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 'Water ice', 504, 1.37, true, true, 800);
INSERT INTO public.moon VALUES (11, 'Mimas', 6, 'Water ice', 396, 0.94, true, false, 1500);
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 'Water ice and rock', 1528, 4.52, true, false, 2000);
INSERT INTO public.moon VALUES (13, 'Iapetus', 6, 'Ice and rock', 1470, 79.32, true, false, 1800);
INSERT INTO public.moon VALUES (14, 'Dione', 6, 'Water ice and rock', 1123, 2.74, true, false, 1400);
INSERT INTO public.moon VALUES (15, 'Tethys', 6, 'Water ice', 1062, 1.89, true, false, 1100);
INSERT INTO public.moon VALUES (16, 'Titania', 7, 'Ice and rock', 1578, 8.71, true, false, 950);
INSERT INTO public.moon VALUES (17, 'Oberon', 7, 'Ice and rock', 1523, 13.46, true, false, 1300);
INSERT INTO public.moon VALUES (18, 'Miranda', 7, 'Ice and rock', 472, 1.41, true, false, 600);
INSERT INTO public.moon VALUES (19, 'Triton', 8, 'Nitrogen ice and rock', 2707, 5.88, true, true, 300);
INSERT INTO public.moon VALUES (20, 'Proteus', 8, 'Water ice', 420, 1.12, true, false, 500);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 4500, 0.39, false, false, 0);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 4500, 0.72, false, false, 0);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 4500, 1.0, true, false, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 4500, 1.52, false, false, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas giant', 4500, 5.20, false, true, 95);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas giant', 4500, 9.58, false, true, 146);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant', 4500, 19.2, false, true, 28);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice giant', 4500, 30.05, false, true, 16);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 2, 'Exoplanet', 4500, 0.05, false, false, 0);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 2, 'Super-Earth', 4500, 1.49, false, false, 0);
INSERT INTO public.planet VALUES (11, 'Kepler-452b', 1, 'Super-Earth', 6000, 1.05, false, false, 0);
INSERT INTO public.planet VALUES (12, 'HD 189733b', 2, 'Hot Jupiter', 2200, 0.03, false, false, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type main-sequence', 4600, 1.0, true, true, 5778);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Red dwarf', 4500, 0.12, true, true, 3042);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'Main-sequence', 242, 2.06, true, false, 9940);
INSERT INTO public.star VALUES (4, 'Alpheratz', 2, 'Binary star', 60, 3.8, true, false, 13800);
INSERT INTO public.star VALUES (5, 'Beta Trianguli', 3, 'White giant', 500, 3.5, false, false, 8010);
INSERT INTO public.star VALUES (6, 'M87 Core Star A', 6, 'Supergiant', 1000, 15.0, false, false, 12500);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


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
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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

