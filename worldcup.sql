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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    year integer NOT NULL,
    round character varying(50) NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (353, 2018, 'Final', 705, 706, 4, 2);
INSERT INTO public.games VALUES (354, 2018, 'Third Place', 707, 708, 2, 0);
INSERT INTO public.games VALUES (355, 2018, 'Semi-Final', 706, 708, 2, 1);
INSERT INTO public.games VALUES (356, 2018, 'Semi-Final', 705, 707, 1, 0);
INSERT INTO public.games VALUES (357, 2018, 'Quarter-Final', 706, 714, 3, 2);
INSERT INTO public.games VALUES (358, 2018, 'Quarter-Final', 708, 716, 2, 0);
INSERT INTO public.games VALUES (359, 2018, 'Quarter-Final', 707, 718, 2, 1);
INSERT INTO public.games VALUES (360, 2018, 'Quarter-Final', 705, 720, 2, 0);
INSERT INTO public.games VALUES (361, 2018, 'Eighth-Final', 708, 722, 2, 1);
INSERT INTO public.games VALUES (362, 2018, 'Eighth-Final', 716, 724, 1, 0);
INSERT INTO public.games VALUES (363, 2018, 'Eighth-Final', 707, 726, 3, 2);
INSERT INTO public.games VALUES (364, 2018, 'Eighth-Final', 718, 728, 2, 0);
INSERT INTO public.games VALUES (365, 2018, 'Eighth-Final', 706, 730, 2, 1);
INSERT INTO public.games VALUES (366, 2018, 'Eighth-Final', 714, 732, 2, 1);
INSERT INTO public.games VALUES (367, 2018, 'Eighth-Final', 720, 734, 2, 1);
INSERT INTO public.games VALUES (368, 2018, 'Eighth-Final', 705, 736, 4, 3);
INSERT INTO public.games VALUES (369, 2014, 'Final', 737, 736, 1, 0);
INSERT INTO public.games VALUES (370, 2014, 'Third Place', 739, 718, 3, 0);
INSERT INTO public.games VALUES (371, 2014, 'Semi-Final', 736, 739, 1, 0);
INSERT INTO public.games VALUES (372, 2014, 'Semi-Final', 737, 718, 7, 1);
INSERT INTO public.games VALUES (373, 2014, 'Quarter-Final', 739, 746, 1, 0);
INSERT INTO public.games VALUES (374, 2014, 'Quarter-Final', 736, 707, 1, 0);
INSERT INTO public.games VALUES (375, 2014, 'Quarter-Final', 718, 722, 2, 1);
INSERT INTO public.games VALUES (376, 2014, 'Quarter-Final', 737, 705, 1, 0);
INSERT INTO public.games VALUES (377, 2014, 'Eighth-Final', 718, 754, 2, 1);
INSERT INTO public.games VALUES (378, 2014, 'Eighth-Final', 722, 720, 2, 0);
INSERT INTO public.games VALUES (379, 2014, 'Eighth-Final', 705, 758, 2, 0);
INSERT INTO public.games VALUES (380, 2014, 'Eighth-Final', 737, 760, 2, 1);
INSERT INTO public.games VALUES (381, 2014, 'Eighth-Final', 739, 728, 2, 1);
INSERT INTO public.games VALUES (382, 2014, 'Eighth-Final', 746, 764, 2, 1);
INSERT INTO public.games VALUES (383, 2014, 'Eighth-Final', 736, 724, 1, 0);
INSERT INTO public.games VALUES (384, 2014, 'Eighth-Final', 707, 768, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (705, 'France');
INSERT INTO public.teams VALUES (706, 'Croatia');
INSERT INTO public.teams VALUES (707, 'Belgium');
INSERT INTO public.teams VALUES (708, 'England');
INSERT INTO public.teams VALUES (714, 'Russia');
INSERT INTO public.teams VALUES (716, 'Sweden');
INSERT INTO public.teams VALUES (718, 'Brazil');
INSERT INTO public.teams VALUES (720, 'Uruguay');
INSERT INTO public.teams VALUES (722, 'Colombia');
INSERT INTO public.teams VALUES (724, 'Switzerland');
INSERT INTO public.teams VALUES (726, 'Japan');
INSERT INTO public.teams VALUES (728, 'Mexico');
INSERT INTO public.teams VALUES (730, 'Denmark');
INSERT INTO public.teams VALUES (732, 'Spain');
INSERT INTO public.teams VALUES (734, 'Portugal');
INSERT INTO public.teams VALUES (736, 'Argentina');
INSERT INTO public.teams VALUES (737, 'Germany');
INSERT INTO public.teams VALUES (739, 'Netherlands');
INSERT INTO public.teams VALUES (746, 'Costa Rica');
INSERT INTO public.teams VALUES (754, 'Chile');
INSERT INTO public.teams VALUES (758, 'Nigeria');
INSERT INTO public.teams VALUES (760, 'Algeria');
INSERT INTO public.teams VALUES (764, 'Greece');
INSERT INTO public.teams VALUES (768, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 384, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 768, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

