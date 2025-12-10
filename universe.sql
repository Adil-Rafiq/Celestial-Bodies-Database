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
-- Name: black_hole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_hole (
    black_hole_id integer NOT NULL,
    name character varying(50) NOT NULL,
    mass numeric(20,3),
    galaxy_id integer NOT NULL
);


ALTER TABLE public.black_hole OWNER TO freecodecamp;

--
-- Name: black_hole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_hole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_hole_id_seq OWNER TO freecodecamp;

--
-- Name: black_hole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_hole_id_seq OWNED BY public.black_hole.black_hole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    dist_from_earth integer,
    age_in_millions_of_years numeric(10,3),
    type character varying(20),
    discovered_by character varying(50)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    dist_from_planet numeric(10,2),
    radius numeric(10,2)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    dist_from_earth integer,
    age_in_millions_of_years numeric(10,3),
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: black_hole black_hole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole ALTER COLUMN black_hole_id SET DEFAULT nextval('public.black_hole_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: black_hole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_hole VALUES (1, 'Sagittarius A*', 4300000.000, 1);
INSERT INTO public.black_hole VALUES (2, 'Andromeda Central BH', 140000000.000, 2);
INSERT INTO public.black_hole VALUES (3, 'Triangulum Central BH', 3000000.000, 3);
INSERT INTO public.black_hole VALUES (4, 'Whirlpool Central BH', 100000000.000, 4);
INSERT INTO public.black_hole VALUES (5, 'Sombrero Central BH', 800000000.000, 5);
INSERT INTO public.black_hole VALUES (6, 'Pinwheel Central BH', 150000000.000, 6);
INSERT INTO public.black_hole VALUES (7, 'Centaurus A Central BH', 550000000.000, 7);
INSERT INTO public.black_hole VALUES (8, 'Messier 81 Central BH', 700000000.000, 8);
INSERT INTO public.black_hole VALUES (9, 'Messier 82 Central BH', 600000000.000, 9);
INSERT INTO public.black_hole VALUES (10, 'NGC 1300 Central BH', 500000000.000, 10);
INSERT INTO public.black_hole VALUES (11, 'NGC 4414 Central BH', 300000000.000, 11);
INSERT INTO public.black_hole VALUES (12, 'NGC 6744 Central BH', 400000000.000, 12);
INSERT INTO public.black_hole VALUES (13, 'NGC 1232 Central BH', 250000000.000, 13);
INSERT INTO public.black_hole VALUES (14, 'NGC 2997 Central BH', 200000000.000, 14);
INSERT INTO public.black_hole VALUES (15, 'NGC 6946 Central BH', 100000000.000, 15);
INSERT INTO public.black_hole VALUES (16, 'NGC 2403 Central BH', 150000000.000, 16);
INSERT INTO public.black_hole VALUES (17, 'NGC 3256 Central BH', 500000000.000, 17);
INSERT INTO public.black_hole VALUES (18, 'NGC 3310 Central BH', 120000000.000, 18);
INSERT INTO public.black_hole VALUES (19, 'NGC 4038 Central BH', 350000000.000, 19);
INSERT INTO public.black_hole VALUES (20, 'NGC 4039 Central BH', 300000000.000, 20);
INSERT INTO public.black_hole VALUES (21, 'NGC 4258 Central BH', 390000000.000, 21);
INSERT INTO public.black_hole VALUES (22, 'NGC 4565 Central BH', 250000000.000, 22);
INSERT INTO public.black_hole VALUES (23, 'NGC 4736 Central BH', 100000000.000, 23);
INSERT INTO public.black_hole VALUES (24, 'NGC 5055 Central BH', 400000000.000, 24);
INSERT INTO public.black_hole VALUES (25, 'NGC 5194 Central BH', 450000000.000, 25);
INSERT INTO public.black_hole VALUES (26, 'NGC 5195 Central BH', 200000000.000, 26);
INSERT INTO public.black_hole VALUES (27, 'NGC 5866 Central BH', 350000000.000, 27);
INSERT INTO public.black_hole VALUES (28, 'NGC 7331 Central BH', 500000000.000, 28);
INSERT INTO public.black_hole VALUES (29, 'NGC 772 Central BH', 100000000.000, 29);
INSERT INTO public.black_hole VALUES (30, 'NGC 1365 Central BH', 650000000.000, 30);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 13600.000, 'Spiral', 'Unknown');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, 10000.000, 'Spiral', 'Abd al-Rahman al-Sufi');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 3000000, 12000.000, 'Spiral', 'Giovanni Battista Hodierna');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 23000000, 9000.000, 'Spiral', 'Charles Messier');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 31200000, 9000.000, 'Spiral', 'Pierre Méchain');
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 21000000, 8000.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (7, 'Centaurus A', 13000000, 11000.000, 'Elliptical', 'James Dunlop');
INSERT INTO public.galaxy VALUES (8, 'Messier 81', 12000000, 9000.000, 'Spiral', 'Johann Elert Bode');
INSERT INTO public.galaxy VALUES (9, 'Messier 82', 12000000, 8000.000, 'Irregular', 'Johann Elert Bode');
INSERT INTO public.galaxy VALUES (10, 'NGC 1300', 61000000, 10000.000, 'Barred Spiral', 'John Herschel');
INSERT INTO public.galaxy VALUES (11, 'NGC 4414', 62000000, 9500.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (12, 'NGC 6744', 30000000, 13000.000, 'Spiral', 'James Dunlop');
INSERT INTO public.galaxy VALUES (13, 'NGC 1232', 66000000, 12000.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (14, 'NGC 2997', 45000000, 10000.000, 'Spiral', 'James Dunlop');
INSERT INTO public.galaxy VALUES (15, 'NGC 6946', 22000000, 9000.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (16, 'NGC 2403', 9000000, 12000.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (17, 'NGC 3256', 100000000, 8500.000, 'Irregular', 'John Herschel');
INSERT INTO public.galaxy VALUES (18, 'NGC 3310', 50000000, 8000.000, 'Spiral', 'John Herschel');
INSERT INTO public.galaxy VALUES (19, 'NGC 4038', 70000000, 9500.000, 'Irregular', 'William Herschel');
INSERT INTO public.galaxy VALUES (20, 'NGC 4039', 70000000, 9500.000, 'Irregular', 'William Herschel');
INSERT INTO public.galaxy VALUES (21, 'NGC 4258', 23000000, 10000.000, 'Spiral', 'Johann Bode');
INSERT INTO public.galaxy VALUES (22, 'NGC 4565', 30000000, 12000.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (23, 'NGC 4736', 15000000, 10000.000, 'Spiral', 'Pierre Méchain');
INSERT INTO public.galaxy VALUES (24, 'NGC 5055', 30000000, 12000.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (25, 'NGC 5194', 23000000, 9000.000, 'Spiral', 'Charles Messier');
INSERT INTO public.galaxy VALUES (26, 'NGC 5195', 23000000, 9000.000, 'Irregular', 'Charles Messier');
INSERT INTO public.galaxy VALUES (27, 'NGC 5866', 44000000, 11000.000, 'Lenticular', 'William Herschel');
INSERT INTO public.galaxy VALUES (28, 'NGC 7331', 40000000, 12000.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (29, 'NGC 772', 115000000, 9000.000, 'Spiral', 'William Herschel');
INSERT INTO public.galaxy VALUES (30, 'NGC 1365', 56000000, 13000.000, 'Barred Spiral', 'John Herschel');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 384.40, 1737.10);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 9.38, 11.30);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 23.46, 6.20);
INSERT INTO public.moon VALUES (4, 'Io', 5, 421.70, 1821.60);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 670.90, 1560.80);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 1070.40, 2634.10);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 1882.70, 2410.30);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 181.00, 83.50);
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 11400.00, 85.00);
INSERT INTO public.moon VALUES (10, 'Titan', 6, 1221.80, 2575.50);
INSERT INTO public.moon VALUES (11, 'Rhea', 6, 527.00, 763.80);
INSERT INTO public.moon VALUES (12, 'Iapetus', 6, 3561.30, 734.50);
INSERT INTO public.moon VALUES (13, 'Dione', 6, 377.40, 561.40);
INSERT INTO public.moon VALUES (14, 'Tethys', 6, 294.70, 531.10);
INSERT INTO public.moon VALUES (15, 'Enceladus', 6, 238.00, 252.10);
INSERT INTO public.moon VALUES (16, 'Mimas', 6, 185.50, 198.20);
INSERT INTO public.moon VALUES (17, 'Miranda', 7, 129.80, 235.80);
INSERT INTO public.moon VALUES (18, 'Ariel', 7, 191.00, 578.90);
INSERT INTO public.moon VALUES (19, 'Umbriel', 7, 266.00, 584.70);
INSERT INTO public.moon VALUES (20, 'Titania', 7, 436.00, 788.90);
INSERT INTO public.moon VALUES (21, 'Oberon', 7, 583.00, 761.40);
INSERT INTO public.moon VALUES (22, 'Triton', 8, 354.80, 1353.40);
INSERT INTO public.moon VALUES (23, 'Proteus', 8, 117.60, 210.00);
INSERT INTO public.moon VALUES (24, 'Nereid', 8, 551.00, 170.00);
INSERT INTO public.moon VALUES (25, 'Larissa', 8, 73.50, 97.00);
INSERT INTO public.moon VALUES (26, 'Despina', 8, 52.50, 74.00);
INSERT INTO public.moon VALUES (27, 'Galatea', 8, 61.00, 66.00);
INSERT INTO public.moon VALUES (28, 'Hippocamp', 8, 105.30, 34.00);
INSERT INTO public.moon VALUES (29, 'Hyperion', 6, 148.00, 135.00);
INSERT INTO public.moon VALUES (30, 'Phoebe', 6, 12930.00, 106.00);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Closest to Sun', false, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Second planet', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Home of humans', true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red planet', false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas giant', false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Ringed giant', false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant', false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice giant', false, true, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'Exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (10, 'Gliese 581g', 'Exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (11, 'Proxima b', 'Exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 'Hot Jupiter', false, true, 3);
INSERT INTO public.planet VALUES (13, '51 Pegasi b', 'Hot Jupiter', false, true, 3);
INSERT INTO public.planet VALUES (14, 'Tau Ceti e', 'Exoplanet', false, true, 4);
INSERT INTO public.planet VALUES (15, 'Kepler-442b', 'Exoplanet', false, true, 5);
INSERT INTO public.planet VALUES (16, 'Kepler-186f', 'Exoplanet', false, true, 6);
INSERT INTO public.planet VALUES (17, 'TRAPPIST-1b', 'Exoplanet', false, true, 7);
INSERT INTO public.planet VALUES (18, 'TRAPPIST-1c', 'Exoplanet', false, true, 7);
INSERT INTO public.planet VALUES (19, 'TRAPPIST-1d', 'Exoplanet', false, true, 7);
INSERT INTO public.planet VALUES (20, 'TRAPPIST-1e', 'Exoplanet', false, true, 7);
INSERT INTO public.planet VALUES (21, 'TRAPPIST-1f', 'Exoplanet', false, true, 7);
INSERT INTO public.planet VALUES (22, 'TRAPPIST-1g', 'Exoplanet', false, true, 7);
INSERT INTO public.planet VALUES (23, 'TRAPPIST-1h', 'Exoplanet', false, true, 7);
INSERT INTO public.planet VALUES (24, 'Luyten b', 'Exoplanet', false, true, 8);
INSERT INTO public.planet VALUES (25, 'LHS 1140 b', 'Exoplanet', false, true, 9);
INSERT INTO public.planet VALUES (26, 'HD 40307 g', 'Exoplanet', false, true, 10);
INSERT INTO public.planet VALUES (27, 'Kepler-452b', 'Exoplanet', false, true, 11);
INSERT INTO public.planet VALUES (28, 'Kepler-186c', 'Exoplanet', false, true, 12);
INSERT INTO public.planet VALUES (29, 'Kepler-62f', 'Exoplanet', false, true, 13);
INSERT INTO public.planet VALUES (30, 'Kepler-22c', 'Exoplanet', false, true, 14);
INSERT INTO public.planet VALUES (31, 'Kepler-10b', 'Exoplanet', false, true, 15);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our Solar System star', 0, 4600.000, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Closest star to Sun', 4, 4500.000, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 'Part of the Alpha Centauri system', 4, 5000.000, 1);
INSERT INTO public.star VALUES (4, 'Alpha Centauri B', 'Binary companion', 4, 5000.000, 1);
INSERT INTO public.star VALUES (5, 'Sirius', 'Brightest star in the night sky', 8, 242.000, 1);
INSERT INTO public.star VALUES (6, 'Vega', 'Bright star in Lyra', 25, 455.000, 1);
INSERT INTO public.star VALUES (7, 'Rigel', 'Blue supergiant', 860, 8.000, 1);
INSERT INTO public.star VALUES (8, 'Betelgeuse', 'Red supergiant', 642, 10.000, 1);
INSERT INTO public.star VALUES (9, 'Polaris', 'North Star', 433, 70.000, 1);
INSERT INTO public.star VALUES (10, 'Altair', 'Bright star in Aquila', 16, 1000.000, 1);
INSERT INTO public.star VALUES (11, 'Antares', 'Red supergiant', 550, 12.000, 1);
INSERT INTO public.star VALUES (12, 'Aldebaran', 'Red giant', 65, 6250.000, 1);
INSERT INTO public.star VALUES (13, 'Spica', 'Binary star in Virgo', 250, 12.000, 1);
INSERT INTO public.star VALUES (14, 'Fomalhaut', 'Bright star in Piscis Austrinus', 25, 440.000, 1);
INSERT INTO public.star VALUES (15, 'Deneb', 'Blue-white supergiant', 2600, 10.000, 1);
INSERT INTO public.star VALUES (16, 'Regulus', 'Bright star in Leo', 79, 900.000, 1);
INSERT INTO public.star VALUES (17, 'Castor', 'Multiple star system', 51, 200.000, 1);
INSERT INTO public.star VALUES (18, 'Pollux', 'Binary star in Gemini', 34, 724.000, 1);
INSERT INTO public.star VALUES (19, 'Arcturus', 'Red giant', 37, 7300.000, 1);
INSERT INTO public.star VALUES (20, 'Capella', 'Multiple star system', 42, 6500.000, 1);
INSERT INTO public.star VALUES (21, 'Bellatrix', 'Blue giant', 250, 8.000, 1);
INSERT INTO public.star VALUES (22, 'Alnilam', 'Blue supergiant', 1340, 10.000, 1);
INSERT INTO public.star VALUES (23, 'Mintaka', 'Blue supergiant', 915, 10.000, 1);
INSERT INTO public.star VALUES (24, 'Alnitak', 'Blue supergiant', 800, 10.000, 1);
INSERT INTO public.star VALUES (25, 'Saiph', 'Blue supergiant', 720, 10.000, 1);
INSERT INTO public.star VALUES (26, 'Mirzam', 'Blue-white star', 500, 8.000, 1);
INSERT INTO public.star VALUES (27, 'Rigel Kentaurus', 'Triple star system', 4, 5000.000, 1);
INSERT INTO public.star VALUES (28, 'Procyon', 'Binary star system', 11, 2000.000, 1);
INSERT INTO public.star VALUES (29, 'Achernar', 'Blue star', 139, 10.000, 1);
INSERT INTO public.star VALUES (30, 'Hadar', 'Blue-white star', 390, 10.000, 1);
INSERT INTO public.star VALUES (31, 'Altair B', 'Companion star', 16, 1000.000, 1);


--
-- Name: black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_hole_id_seq', 30, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 30, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 30, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 31, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 31, true);


--
-- Name: black_hole black_hole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_name_key UNIQUE (name);


--
-- Name: black_hole black_hole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_pkey PRIMARY KEY (black_hole_id);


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
-- Name: black_hole black_hole_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

