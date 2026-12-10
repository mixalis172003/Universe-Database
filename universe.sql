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
    name character varying(40),
    age integer NOT NULL,
    description text NOT NULL,
    discovery_year integer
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
    name character varying(40),
    age integer NOT NULL,
    description text NOT NULL,
    around_planet boolean,
    discovery_year integer,
    planet_id integer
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
    name character varying(40),
    age integer NOT NULL,
    description text NOT NULL,
    it_has_moon boolean,
    discovery_year integer,
    star_id integer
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
    name character varying(40),
    age integer NOT NULL,
    description text NOT NULL,
    galaxy_id integer NOT NULL,
    discovery_year integer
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
-- Name: sun; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.sun (
    sun_id integer NOT NULL,
    name character varying(40),
    age integer NOT NULL,
    description text NOT NULL,
    perimeter numeric(20,2),
    discovery_year integer
);


ALTER TABLE public.sun OWNER TO freecodecamp;

--
-- Name: sun_sun_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.sun_sun_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sun_sun_id_seq OWNER TO freecodecamp;

--
-- Name: sun_sun_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.sun_sun_id_seq OWNED BY public.sun.sun_id;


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
-- Name: sun sun_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun ALTER COLUMN sun_id SET DEFAULT nextval('public.sun_sun_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 'Our home galaxy', 1610);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 'Nearest major galaxy', 964);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 'Spiral galaxy', 1654);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 9000, 'Spiral galaxy', 1773);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 11000, 'Bright galaxy', 1781);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 8000, 'Ring galaxy', 1941);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 4500, 'Earth natural satellite', true, 0, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500, 'Small moon of Mars', true, 1877, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 'Outer moon of Mars', true, 1877, 4);
INSERT INTO public.moon VALUES (4, 'Io', 4500, 'Volcanic moon of Jupiter', true, 1610, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 4500, 'Icy moon of Jupiter', true, 1610, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500, 'Largest moon of Jupiter', true, 1610, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4500, 'Moon of Jupiter', true, 1610, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 4500, 'Largest moon of Saturn', true, 1655, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 4500, 'Icy moon of Saturn', true, 1789, 6);
INSERT INTO public.moon VALUES (10, 'Rhea', 4500, 'Moon of Saturn', true, 1672, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 4500, 'Moon of Saturn', true, 1684, 6);
INSERT INTO public.moon VALUES (12, 'Tethys', 4500, 'Moon of Saturn', true, 1684, 6);
INSERT INTO public.moon VALUES (13, 'Mimas', 4500, 'Moon of Saturn', true, 1789, 6);
INSERT INTO public.moon VALUES (14, 'Titania', 4500, 'Moon of Uranus', true, 1787, 7);
INSERT INTO public.moon VALUES (15, 'Oberon', 4500, 'Moon of Uranus', true, 1787, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', 4500, 'Moon of Uranus', true, 1851, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 4500, 'Moon of Uranus', true, 1851, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 4500, 'Moon of Neptune', true, 1846, 8);
INSERT INTO public.moon VALUES (19, 'Charon', 4500, 'Moon of Pluto', true, 1978, 9);
INSERT INTO public.moon VALUES (20, 'Dysnomia', 4500, 'Moon of Eris', true, 2005, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4500, 'Smallest planet in the Solar System', false, 0, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 4500, 'Second planet from the Sun', false, 0, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 4540, 'Our home planet', true, 0, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 4500, 'The Red Planet', true, 0, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4500, 'Largest planet in the Solar System', true, 0, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 4500, 'Planet known for its rings', true, 0, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 4500, 'Ice giant planet', true, 0, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 4500, 'Farthest planet from the Sun', true, 0, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 4500, 'Dwarf planet', true, 1930, 1);
INSERT INTO public.planet VALUES (10, 'Ceres', 4500, 'Dwarf planet in the asteroid belt', false, 1801, 1);
INSERT INTO public.planet VALUES (11, 'Eris', 4500, 'Dwarf planet beyond Neptune', true, 2005, 1);
INSERT INTO public.planet VALUES (12, 'Haumea', 4500, 'Dwarf planet with an elongated shape', true, 2004, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 'Our home star', 1, 1500);
INSERT INTO public.star VALUES (2, 'Sirius', 200, 'Brightest star in the night sky', 2, 1844);
INSERT INTO public.star VALUES (3, 'Vega', 450, 'Bright blue-white star', 3, 1850);
INSERT INTO public.star VALUES (4, 'Polaris', 70, 'The North Star', 4, 1840);
INSERT INTO public.star VALUES (5, 'Rigel', 8, 'Blue supergiant star', 5, 1837);
INSERT INTO public.star VALUES (6, 'Betelgeuse', 10, 'Red supergiant star', 6, 1836);


--
-- Data for Name: sun; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.sun VALUES (1, 'Sun', 4600, 'Star at the center of the Solar System', 4379000.00, 0);
INSERT INTO public.sun VALUES (2, 'Sirius', 200, 'Brightest star in the night sky', 0.00, 1844);
INSERT INTO public.sun VALUES (3, 'Vega', 450, 'Bright blue-white star', 0.00, 1850);
INSERT INTO public.sun VALUES (4, 'Polaris', 70, 'The North Star', 0.00, 1840);
INSERT INTO public.sun VALUES (5, 'Rigel', 8, 'Blue supergiant star', 0.00, 1837);
INSERT INTO public.sun VALUES (6, 'Betelgeuse', 10, 'Red supergiant star', 0.00, 1836);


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
-- Name: sun_sun_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.sun_sun_id_seq', 6, true);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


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
-- Name: sun sun_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun
    ADD CONSTRAINT sun_pkey PRIMARY KEY (sun_id);


--
-- Name: sun sun_sun_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun
    ADD CONSTRAINT sun_sun_id_key UNIQUE (sun_id);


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

