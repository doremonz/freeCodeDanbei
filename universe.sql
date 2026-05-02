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
    name character varying(30) NOT NULL,
    galaxy_number integer NOT NULL,
    number_of_planets numeric,
    galaxy_id integer NOT NULL,
    mapped boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(30) NOT NULL,
    galaxy_number integer,
    moon_id integer NOT NULL,
    planet_id integer,
    craters boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(30) NOT NULL,
    galaxy_number integer,
    number_of_moons numeric,
    life_supporting boolean,
    planet_id integer NOT NULL,
    moon_id integer,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: primary_lifeforms; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.primary_lifeforms (
    name character varying(30) NOT NULL,
    home_planet text,
    terran boolean,
    primary_lifeforms_id integer NOT NULL
);


ALTER TABLE public.primary_lifeforms OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(30) NOT NULL,
    galaxy_number integer,
    lifespan_in_years numeric,
    notes text,
    dying boolean,
    star_id integer NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('milky way', 1, 100000000, 1, NULL);
INSERT INTO public.galaxy VALUES ('gusty garden', 2, 40000, 2, NULL);
INSERT INTO public.galaxy VALUES ('gateway galaxy', 3, 30000, 3, NULL);
INSERT INTO public.galaxy VALUES ('thunder cats', 4, 70000, 4, NULL);
INSERT INTO public.galaxy VALUES ('transformers universe', 5, 70000, 5, NULL);
INSERT INTO public.galaxy VALUES ('six one six', 6, 10000000, 6, NULL);
INSERT INTO public.galaxy VALUES ('Diaclone', 7, 4000000, 7, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('moon', 1, 1, 1, NULL);
INSERT INTO public.moon VALUES ('moonbase 1', 5, 16, 2, NULL);
INSERT INTO public.moon VALUES ('prakhir', 1, 9, 3, NULL);
INSERT INTO public.moon VALUES ('tethys', 1, 22, 4, NULL);
INSERT INTO public.moon VALUES ('oberon', 1, 21, 5, NULL);
INSERT INTO public.moon VALUES ('umbriel', 1, 20, 6, NULL);
INSERT INTO public.moon VALUES ('triton', 1, 19, 7, NULL);
INSERT INTO public.moon VALUES ('charon', 1, 18, 8, NULL);
INSERT INTO public.moon VALUES ('moonbase 2', 5, 17, 9, NULL);
INSERT INTO public.moon VALUES ('rhea', 1, 15, 10, NULL);
INSERT INTO public.moon VALUES ('phoebe', 1, 14, 11, NULL);
INSERT INTO public.moon VALUES ('mimas', 1, 13, 12, NULL);
INSERT INTO public.moon VALUES ('iapetus', 1, 12, 12, NULL);
INSERT INTO public.moon VALUES ('hyperion', 1, 11, 10, NULL);
INSERT INTO public.moon VALUES ('enceladus', 1, 10, 9, NULL);
INSERT INTO public.moon VALUES ('dione', 1, 8, 8, NULL);
INSERT INTO public.moon VALUES ('io', 1, 7, 7, NULL);
INSERT INTO public.moon VALUES ('ganymede', 1, 6, 6, NULL);
INSERT INTO public.moon VALUES ('europa', 1, 5, 5, NULL);
INSERT INTO public.moon VALUES ('callisto', 1, 4, 4, NULL);
INSERT INTO public.moon VALUES ('amalthea', 1, 3, 3, NULL);
INSERT INTO public.moon VALUES ('deimos', 1, 2, 2, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Eternia', 6, 3, false, 4, 4, 4);
INSERT INTO public.planet VALUES ('Asgard', 6, 3, true, 5, 2, 2);
INSERT INTO public.planet VALUES ('Earth', 1, 1, false, 1, 1, 1);
INSERT INTO public.planet VALUES ('Neptune', 1, 42, false, 12, 3, 1);
INSERT INTO public.planet VALUES ('Venus', 1, 36, false, 11, 6, 1);
INSERT INTO public.planet VALUES ('Pluto', 1, 1, false, 6, 7, 1);
INSERT INTO public.planet VALUES ('Mercury', 1, 10, false, 10, 8, 1);
INSERT INTO public.planet VALUES ('Jupiter', 1, 95, false, 9, 9, 1);
INSERT INTO public.planet VALUES ('Mars', 1, 2, false, 8, 10, 1);
INSERT INTO public.planet VALUES ('Cybertron', 5, 2, true, 2, 17, 5);
INSERT INTO public.planet VALUES ('Thundera', 4, 1, false, 3, 11, 4);
INSERT INTO public.planet VALUES ('Saturn', 1, 274, true, 7, 19, 1);


--
-- Data for Name: primary_lifeforms; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.primary_lifeforms VALUES ('human', 'Earth', true, 1);
INSERT INTO public.primary_lifeforms VALUES ('cybertronian', 'Cybertron', false, 2);
INSERT INTO public.primary_lifeforms VALUES ('eternian', 'Eternia', true, 3);
INSERT INTO public.primary_lifeforms VALUES ('thunderan', 'Thrd Earth', true, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sun', 1, 1000000000, 'It is the sun', true, 1, 1);
INSERT INTO public.star VALUES ('Eight Bit Sun', 2, 1000000000, 'It is the 8 bit sun', false, 2, 2);
INSERT INTO public.star VALUES ('Sixteen Bit Sun', 3, 200000000, 'It is the 16 bit sun', false, 3, 3);
INSERT INTO public.star VALUES ('Red Sun', 4, 800000000, 'It is the Silver Hawks sun', true, 4, 4);
INSERT INTO public.star VALUES ('Unicrons Tanner', 5, 800000000, 'It is the Transformers sun', true, 5, 5);
INSERT INTO public.star VALUES ('Marvel Sun', 6, 825000000, 'It is the Marvel comics sun', true, 6, 6);
INSERT INTO public.star VALUES ('Diaclone Sun', 7, 425000000, 'It is the Diaclone micro sun', true, 7, 7);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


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
-- Name: planet planet_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_moon_id_key UNIQUE (moon_id);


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
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: primary_lifeforms primary_lifeforms_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.primary_lifeforms
    ADD CONSTRAINT primary_lifeforms_name_key UNIQUE (name);


--
-- Name: primary_lifeforms primary_lifeforms_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.primary_lifeforms
    ADD CONSTRAINT primary_lifeforms_pkey PRIMARY KEY (primary_lifeforms_id);


--
-- Name: star star_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_key UNIQUE (galaxy_id);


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
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

