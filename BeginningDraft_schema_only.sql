--
-- PostgreSQL database dump
--

\restrict A99AFTrzSEveKlFySS4TfaGKZnm6F7E6XIbJc8twIc5T9JClurQ4CbvHnXz4sIZ

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-05-15 06:38:53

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
-- TOC entry 26 (class 2615 OID 30474)
-- Name: core; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA core;


ALTER SCHEMA core OWNER TO postgres;

--
-- TOC entry 27 (class 2615 OID 30475)
-- Name: features; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA features;


ALTER SCHEMA features OWNER TO postgres;

--
-- TOC entry 28 (class 2615 OID 30505)
-- Name: raw; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA raw;


ALTER SCHEMA raw OWNER TO postgres;

--
-- TOC entry 25 (class 2615 OID 30473)
-- Name: staging; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA staging;


ALTER SCHEMA staging OWNER TO postgres;

--
-- TOC entry 24 (class 2615 OID 28716)
-- Name: tiger; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA tiger;


ALTER SCHEMA tiger OWNER TO postgres;

--
-- TOC entry 23 (class 2615 OID 18363)
-- Name: topology; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA topology;


ALTER SCHEMA topology OWNER TO postgres;

--
-- TOC entry 15490 (class 0 OID 0)
-- Dependencies: 23
-- Name: SCHEMA topology; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA topology IS 'PostGIS Topology schema';


--
-- TOC entry 6 (class 3079 OID 18552)
-- Name: address_standardizer; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS address_standardizer WITH SCHEMA public;


--
-- TOC entry 15491 (class 0 OID 0)
-- Dependencies: 6
-- Name: EXTENSION address_standardizer; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION address_standardizer IS 'Used to parse an address into constituent elements. Generally used to support geocoding address normalization step.';


--
-- TOC entry 7 (class 3079 OID 18560)
-- Name: address_standardizer_data_us; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS address_standardizer_data_us WITH SCHEMA public;


--
-- TOC entry 15492 (class 0 OID 0)
-- Dependencies: 7
-- Name: EXTENSION address_standardizer_data_us; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION address_standardizer_data_us IS 'Address Standardizer US dataset example';


--
-- TOC entry 13 (class 3079 OID 28704)
-- Name: fuzzystrmatch; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS fuzzystrmatch WITH SCHEMA public;


--
-- TOC entry 15493 (class 0 OID 0)
-- Dependencies: 13
-- Name: EXTENSION fuzzystrmatch; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION fuzzystrmatch IS 'determine similarities and distance between strings';


--
-- TOC entry 15 (class 3079 OID 29149)
-- Name: h3; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS h3 WITH SCHEMA public;


--
-- TOC entry 15494 (class 0 OID 0)
-- Dependencies: 15
-- Name: EXTENSION h3; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION h3 IS 'H3 bindings for PostgreSQL';


--
-- TOC entry 2 (class 3079 OID 16389)
-- Name: postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;


--
-- TOC entry 15495 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis IS 'PostGIS geometry and geography spatial types and functions';


--
-- TOC entry 3 (class 3079 OID 17471)
-- Name: postgis_raster; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_raster WITH SCHEMA public;


--
-- TOC entry 15496 (class 0 OID 0)
-- Dependencies: 3
-- Name: EXTENSION postgis_raster; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_raster IS 'PostGIS raster types and functions';


--
-- TOC entry 16 (class 3079 OID 29265)
-- Name: h3_postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS h3_postgis WITH SCHEMA public;


--
-- TOC entry 15497 (class 0 OID 0)
-- Dependencies: 16
-- Name: EXTENSION h3_postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION h3_postgis IS 'H3 PostGIS integration';


--
-- TOC entry 12 (class 3079 OID 18793)
-- Name: mobilitydb; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS mobilitydb WITH SCHEMA public;


--
-- TOC entry 15498 (class 0 OID 0)
-- Dependencies: 12
-- Name: EXTENSION mobilitydb; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION mobilitydb IS 'MobilityDB geospatial trajectory data management & analysis platform';


--
-- TOC entry 11 (class 3079 OID 18787)
-- Name: ogr_fdw; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS ogr_fdw WITH SCHEMA public;


--
-- TOC entry 15499 (class 0 OID 0)
-- Dependencies: 11
-- Name: EXTENSION ogr_fdw; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION ogr_fdw IS 'foreign-data wrapper for GIS data access';


--
-- TOC entry 17 (class 3079 OID 29323)
-- Name: pg_sphere; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_sphere WITH SCHEMA public;


--
-- TOC entry 15500 (class 0 OID 0)
-- Dependencies: 17
-- Name: EXTENSION pg_sphere; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_sphere IS 'spherical objects with useful functions, operators and index support';


--
-- TOC entry 18 (class 3079 OID 30434)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- TOC entry 15501 (class 0 OID 0)
-- Dependencies: 18
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- TOC entry 4 (class 3079 OID 18032)
-- Name: pgrouting; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgrouting WITH SCHEMA public;


--
-- TOC entry 15502 (class 0 OID 0)
-- Dependencies: 4
-- Name: EXTENSION pgrouting; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgrouting IS 'pgRouting Extension';


--
-- TOC entry 9 (class 3079 OID 18680)
-- Name: pointcloud; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pointcloud WITH SCHEMA public;


--
-- TOC entry 15503 (class 0 OID 0)
-- Dependencies: 9
-- Name: EXTENSION pointcloud; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pointcloud IS 'data type for lidar point clouds';


--
-- TOC entry 10 (class 3079 OID 18776)
-- Name: pointcloud_postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pointcloud_postgis WITH SCHEMA public;


--
-- TOC entry 15504 (class 0 OID 0)
-- Dependencies: 10
-- Name: EXTENSION pointcloud_postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pointcloud_postgis IS 'integration for pointcloud LIDAR data and PostGIS geometry data';


--
-- TOC entry 8 (class 3079 OID 18603)
-- Name: postgis_sfcgal; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_sfcgal WITH SCHEMA public;


--
-- TOC entry 15505 (class 0 OID 0)
-- Dependencies: 8
-- Name: EXTENSION postgis_sfcgal; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_sfcgal IS 'PostGIS SFCGAL functions';


--
-- TOC entry 14 (class 3079 OID 28717)
-- Name: postgis_tiger_geocoder; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_tiger_geocoder WITH SCHEMA tiger;


--
-- TOC entry 15506 (class 0 OID 0)
-- Dependencies: 14
-- Name: EXTENSION postgis_tiger_geocoder; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_tiger_geocoder IS 'PostGIS tiger geocoder and reverse geocoder';


--
-- TOC entry 5 (class 3079 OID 18364)
-- Name: postgis_topology; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_topology WITH SCHEMA topology;


--
-- TOC entry 15507 (class 0 OID 0)
-- Dependencies: 5
-- Name: EXTENSION postgis_topology; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_topology IS 'PostGIS topology spatial types and functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 364 (class 1259 OID 30624)
-- Name: incident_cluster_members; Type: TABLE; Schema: core; Owner: postgres
--

CREATE TABLE core.incident_cluster_members (
    incident_cluster_id bigint NOT NULL,
    incident_id bigint NOT NULL,
    source_name text NOT NULL,
    match_confidence numeric
);


ALTER TABLE core.incident_cluster_members OWNER TO postgres;

--
-- TOC entry 363 (class 1259 OID 30608)
-- Name: incident_clusters; Type: TABLE; Schema: core; Owner: postgres
--

CREATE TABLE core.incident_clusters (
    incident_cluster_id bigint NOT NULL,
    cluster_type text,
    canonical_severity_score numeric,
    canonical_status text,
    representative_road_segment_id bigint,
    started_at timestamp with time zone,
    ended_at timestamp with time zone,
    centroid_geom public.geometry(Point,4326),
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE core.incident_clusters OWNER TO postgres;

--
-- TOC entry 362 (class 1259 OID 30607)
-- Name: incident_clusters_incident_cluster_id_seq; Type: SEQUENCE; Schema: core; Owner: postgres
--

CREATE SEQUENCE core.incident_clusters_incident_cluster_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.incident_clusters_incident_cluster_id_seq OWNER TO postgres;

--
-- TOC entry 15508 (class 0 OID 0)
-- Dependencies: 362
-- Name: incident_clusters_incident_cluster_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: postgres
--

ALTER SEQUENCE core.incident_clusters_incident_cluster_id_seq OWNED BY core.incident_clusters.incident_cluster_id;


--
-- TOC entry 366 (class 1259 OID 30645)
-- Name: lane_closures; Type: TABLE; Schema: core; Owner: postgres
--

CREATE TABLE core.lane_closures (
    closure_id bigint NOT NULL,
    source_name text NOT NULL,
    source_closure_id text,
    road_segment_id bigint,
    road_name text,
    direction text,
    closure_type text,
    description text,
    affected_lanes text,
    lanes_closed integer,
    total_lanes integer,
    scheduled_start_at timestamp with time zone,
    scheduled_end_at timestamp with time zone,
    actual_start_at timestamp with time zone,
    actual_end_at timestamp with time zone,
    status text,
    location_geom public.geometry(Geometry,4326),
    fetched_at timestamp with time zone DEFAULT now() NOT NULL,
    raw_response_id uuid
);


ALTER TABLE core.lane_closures OWNER TO postgres;

--
-- TOC entry 365 (class 1259 OID 30644)
-- Name: lane_closures_closure_id_seq; Type: SEQUENCE; Schema: core; Owner: postgres
--

CREATE SEQUENCE core.lane_closures_closure_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.lane_closures_closure_id_seq OWNER TO postgres;

--
-- TOC entry 15509 (class 0 OID 0)
-- Dependencies: 365
-- Name: lane_closures_closure_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: postgres
--

ALTER SEQUENCE core.lane_closures_closure_id_seq OWNED BY core.lane_closures.closure_id;


--
-- TOC entry 355 (class 1259 OID 30521)
-- Name: road_segments; Type: TABLE; Schema: core; Owner: postgres
--

CREATE TABLE core.road_segments (
    road_segment_id bigint NOT NULL,
    road_name text,
    direction text,
    functional_class text,
    speed_limit_mph numeric,
    lane_count integer,
    source_primary text,
    source_segment_id text,
    geom public.geometry(LineString,4326) NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE core.road_segments OWNER TO postgres;

--
-- TOC entry 354 (class 1259 OID 30520)
-- Name: road_segments_road_segment_id_seq; Type: SEQUENCE; Schema: core; Owner: postgres
--

CREATE SEQUENCE core.road_segments_road_segment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.road_segments_road_segment_id_seq OWNER TO postgres;

--
-- TOC entry 15510 (class 0 OID 0)
-- Dependencies: 354
-- Name: road_segments_road_segment_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: postgres
--

ALTER SEQUENCE core.road_segments_road_segment_id_seq OWNED BY core.road_segments.road_segment_id;


--
-- TOC entry 368 (class 1259 OID 30672)
-- Name: source_fetch_log; Type: TABLE; Schema: core; Owner: postgres
--

CREATE TABLE core.source_fetch_log (
    fetch_log_id bigint NOT NULL,
    source_name text NOT NULL,
    endpoint_name text NOT NULL,
    started_at timestamp with time zone NOT NULL,
    finished_at timestamp with time zone,
    success boolean NOT NULL,
    http_status_code integer,
    records_received integer,
    records_inserted integer,
    error_message text
);


ALTER TABLE core.source_fetch_log OWNER TO postgres;

--
-- TOC entry 367 (class 1259 OID 30671)
-- Name: source_fetch_log_fetch_log_id_seq; Type: SEQUENCE; Schema: core; Owner: postgres
--

CREATE SEQUENCE core.source_fetch_log_fetch_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.source_fetch_log_fetch_log_id_seq OWNER TO postgres;

--
-- TOC entry 15511 (class 0 OID 0)
-- Dependencies: 367
-- Name: source_fetch_log_fetch_log_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: postgres
--

ALTER SEQUENCE core.source_fetch_log_fetch_log_id_seq OWNED BY core.source_fetch_log.fetch_log_id;


--
-- TOC entry 357 (class 1259 OID 30535)
-- Name: source_road_segment_map; Type: TABLE; Schema: core; Owner: postgres
--

CREATE TABLE core.source_road_segment_map (
    map_id bigint NOT NULL,
    source_name text NOT NULL,
    source_segment_id text,
    source_road_name text,
    source_direction text,
    road_segment_id bigint,
    match_method text,
    match_confidence numeric,
    source_geom public.geometry(Geometry,4326),
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE core.source_road_segment_map OWNER TO postgres;

--
-- TOC entry 356 (class 1259 OID 30534)
-- Name: source_road_segment_map_map_id_seq; Type: SEQUENCE; Schema: core; Owner: postgres
--

CREATE SEQUENCE core.source_road_segment_map_map_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.source_road_segment_map_map_id_seq OWNER TO postgres;

--
-- TOC entry 15512 (class 0 OID 0)
-- Dependencies: 356
-- Name: source_road_segment_map_map_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: postgres
--

ALTER SEQUENCE core.source_road_segment_map_map_id_seq OWNED BY core.source_road_segment_map.map_id;


--
-- TOC entry 359 (class 1259 OID 30553)
-- Name: traffic_flow_observations; Type: TABLE; Schema: core; Owner: postgres
--

CREATE TABLE core.traffic_flow_observations (
    flow_observation_id bigint NOT NULL,
    source_name text NOT NULL,
    source_record_id text,
    road_segment_id bigint,
    observed_at timestamp with time zone NOT NULL,
    fetched_at timestamp with time zone DEFAULT now() NOT NULL,
    current_speed_mph numeric,
    free_flow_speed_mph numeric,
    current_travel_time_sec numeric,
    free_flow_travel_time_sec numeric,
    delay_sec numeric,
    congestion_ratio numeric,
    jam_factor numeric,
    confidence_score numeric,
    geom public.geometry(Geometry,4326),
    raw_response_id uuid
);


ALTER TABLE core.traffic_flow_observations OWNER TO postgres;

--
-- TOC entry 358 (class 1259 OID 30552)
-- Name: traffic_flow_observations_flow_observation_id_seq; Type: SEQUENCE; Schema: core; Owner: postgres
--

CREATE SEQUENCE core.traffic_flow_observations_flow_observation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.traffic_flow_observations_flow_observation_id_seq OWNER TO postgres;

--
-- TOC entry 15513 (class 0 OID 0)
-- Dependencies: 358
-- Name: traffic_flow_observations_flow_observation_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: postgres
--

ALTER SEQUENCE core.traffic_flow_observations_flow_observation_id_seq OWNED BY core.traffic_flow_observations.flow_observation_id;


--
-- TOC entry 361 (class 1259 OID 30580)
-- Name: traffic_incidents; Type: TABLE; Schema: core; Owner: postgres
--

CREATE TABLE core.traffic_incidents (
    incident_id bigint NOT NULL,
    source_name text NOT NULL,
    source_incident_id text,
    incident_type text,
    incident_subtype text,
    severity text,
    severity_score numeric,
    status text,
    road_segment_id bigint,
    road_name text,
    direction text,
    description text,
    lanes_blocked integer,
    total_lanes integer,
    started_at timestamp with time zone,
    ended_at timestamp with time zone,
    last_updated_at timestamp with time zone,
    fetched_at timestamp with time zone DEFAULT now() NOT NULL,
    location_geom public.geometry(Geometry,4326),
    raw_response_id uuid
);


ALTER TABLE core.traffic_incidents OWNER TO postgres;

--
-- TOC entry 360 (class 1259 OID 30579)
-- Name: traffic_incidents_incident_id_seq; Type: SEQUENCE; Schema: core; Owner: postgres
--

CREATE SEQUENCE core.traffic_incidents_incident_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE core.traffic_incidents_incident_id_seq OWNER TO postgres;

--
-- TOC entry 15514 (class 0 OID 0)
-- Dependencies: 360
-- Name: traffic_incidents_incident_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: postgres
--

ALTER SEQUENCE core.traffic_incidents_incident_id_seq OWNED BY core.traffic_incidents.incident_id;


--
-- TOC entry 370 (class 1259 OID 30686)
-- Name: segment_time_features; Type: TABLE; Schema: features; Owner: postgres
--

CREATE TABLE features.segment_time_features (
    feature_id bigint NOT NULL,
    road_segment_id bigint,
    feature_time timestamp with time zone NOT NULL,
    avg_speed_5min numeric,
    avg_speed_15min numeric,
    avg_speed_60min numeric,
    avg_jam_factor_5min numeric,
    avg_jam_factor_15min numeric,
    min_congestion_ratio_15min numeric,
    active_incident_count_1mi integer,
    active_incident_count_3mi integer,
    active_lane_closure_count_1mi integer,
    transtar_incident_nearby boolean,
    tomtom_incident_nearby boolean,
    here_incident_nearby boolean,
    target_congested_next_15min boolean,
    target_avg_speed_next_15min numeric,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE features.segment_time_features OWNER TO postgres;

--
-- TOC entry 369 (class 1259 OID 30685)
-- Name: segment_time_features_feature_id_seq; Type: SEQUENCE; Schema: features; Owner: postgres
--

CREATE SEQUENCE features.segment_time_features_feature_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE features.segment_time_features_feature_id_seq OWNER TO postgres;

--
-- TOC entry 15515 (class 0 OID 0)
-- Dependencies: 369
-- Name: segment_time_features_feature_id_seq; Type: SEQUENCE OWNED BY; Schema: features; Owner: postgres
--

ALTER SEQUENCE features.segment_time_features_feature_id_seq OWNED BY features.segment_time_features.feature_id;


--
-- TOC entry 353 (class 1259 OID 30506)
-- Name: api_responses; Type: TABLE; Schema: raw; Owner: postgres
--

CREATE TABLE raw.api_responses (
    response_id uuid DEFAULT gen_random_uuid() NOT NULL,
    source_name text NOT NULL,
    endpoint_name text NOT NULL,
    request_url text,
    request_params jsonb,
    response_body jsonb NOT NULL,
    http_status_code integer,
    fetched_at timestamp with time zone DEFAULT now() NOT NULL,
    bbox public.geometry(Polygon,4326),
    notes text
);


ALTER TABLE raw.api_responses OWNER TO postgres;

--
-- TOC entry 15180 (class 2604 OID 30611)
-- Name: incident_clusters incident_cluster_id; Type: DEFAULT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.incident_clusters ALTER COLUMN incident_cluster_id SET DEFAULT nextval('core.incident_clusters_incident_cluster_id_seq'::regclass);


--
-- TOC entry 15183 (class 2604 OID 30648)
-- Name: lane_closures closure_id; Type: DEFAULT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.lane_closures ALTER COLUMN closure_id SET DEFAULT nextval('core.lane_closures_closure_id_seq'::regclass);


--
-- TOC entry 15171 (class 2604 OID 30524)
-- Name: road_segments road_segment_id; Type: DEFAULT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.road_segments ALTER COLUMN road_segment_id SET DEFAULT nextval('core.road_segments_road_segment_id_seq'::regclass);


--
-- TOC entry 15185 (class 2604 OID 30675)
-- Name: source_fetch_log fetch_log_id; Type: DEFAULT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.source_fetch_log ALTER COLUMN fetch_log_id SET DEFAULT nextval('core.source_fetch_log_fetch_log_id_seq'::regclass);


--
-- TOC entry 15174 (class 2604 OID 30538)
-- Name: source_road_segment_map map_id; Type: DEFAULT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.source_road_segment_map ALTER COLUMN map_id SET DEFAULT nextval('core.source_road_segment_map_map_id_seq'::regclass);


--
-- TOC entry 15176 (class 2604 OID 30556)
-- Name: traffic_flow_observations flow_observation_id; Type: DEFAULT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_flow_observations ALTER COLUMN flow_observation_id SET DEFAULT nextval('core.traffic_flow_observations_flow_observation_id_seq'::regclass);


--
-- TOC entry 15178 (class 2604 OID 30583)
-- Name: traffic_incidents incident_id; Type: DEFAULT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_incidents ALTER COLUMN incident_id SET DEFAULT nextval('core.traffic_incidents_incident_id_seq'::regclass);


--
-- TOC entry 15186 (class 2604 OID 30689)
-- Name: segment_time_features feature_id; Type: DEFAULT; Schema: features; Owner: postgres
--

ALTER TABLE ONLY features.segment_time_features ALTER COLUMN feature_id SET DEFAULT nextval('features.segment_time_features_feature_id_seq'::regclass);


--
-- TOC entry 15304 (class 2606 OID 30633)
-- Name: incident_cluster_members incident_cluster_members_pkey; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.incident_cluster_members
    ADD CONSTRAINT incident_cluster_members_pkey PRIMARY KEY (incident_cluster_id, incident_id);


--
-- TOC entry 15302 (class 2606 OID 30618)
-- Name: incident_clusters incident_clusters_pkey; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.incident_clusters
    ADD CONSTRAINT incident_clusters_pkey PRIMARY KEY (incident_cluster_id);


--
-- TOC entry 15308 (class 2606 OID 30656)
-- Name: lane_closures lane_closures_pkey; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.lane_closures
    ADD CONSTRAINT lane_closures_pkey PRIMARY KEY (closure_id);


--
-- TOC entry 15310 (class 2606 OID 30658)
-- Name: lane_closures lane_closures_source_name_source_closure_id_key; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.lane_closures
    ADD CONSTRAINT lane_closures_source_name_source_closure_id_key UNIQUE (source_name, source_closure_id);


--
-- TOC entry 15285 (class 2606 OID 30532)
-- Name: road_segments road_segments_pkey; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.road_segments
    ADD CONSTRAINT road_segments_pkey PRIMARY KEY (road_segment_id);


--
-- TOC entry 15312 (class 2606 OID 30684)
-- Name: source_fetch_log source_fetch_log_pkey; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.source_fetch_log
    ADD CONSTRAINT source_fetch_log_pkey PRIMARY KEY (fetch_log_id);


--
-- TOC entry 15288 (class 2606 OID 30545)
-- Name: source_road_segment_map source_road_segment_map_pkey; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.source_road_segment_map
    ADD CONSTRAINT source_road_segment_map_pkey PRIMARY KEY (map_id);


--
-- TOC entry 15293 (class 2606 OID 30565)
-- Name: traffic_flow_observations traffic_flow_observations_pkey; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_flow_observations
    ADD CONSTRAINT traffic_flow_observations_pkey PRIMARY KEY (flow_observation_id);


--
-- TOC entry 15298 (class 2606 OID 30591)
-- Name: traffic_incidents traffic_incidents_pkey; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_incidents
    ADD CONSTRAINT traffic_incidents_pkey PRIMARY KEY (incident_id);


--
-- TOC entry 15300 (class 2606 OID 30593)
-- Name: traffic_incidents traffic_incidents_source_name_source_incident_id_key; Type: CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_incidents
    ADD CONSTRAINT traffic_incidents_source_name_source_incident_id_key UNIQUE (source_name, source_incident_id);


--
-- TOC entry 15316 (class 2606 OID 30696)
-- Name: segment_time_features segment_time_features_pkey; Type: CONSTRAINT; Schema: features; Owner: postgres
--

ALTER TABLE ONLY features.segment_time_features
    ADD CONSTRAINT segment_time_features_pkey PRIMARY KEY (feature_id);


--
-- TOC entry 15318 (class 2606 OID 30698)
-- Name: segment_time_features segment_time_features_road_segment_id_feature_time_key; Type: CONSTRAINT; Schema: features; Owner: postgres
--

ALTER TABLE ONLY features.segment_time_features
    ADD CONSTRAINT segment_time_features_road_segment_id_feature_time_key UNIQUE (road_segment_id, feature_time);


--
-- TOC entry 15282 (class 2606 OID 30519)
-- Name: api_responses api_responses_pkey; Type: CONSTRAINT; Schema: raw; Owner: postgres
--

ALTER TABLE ONLY raw.api_responses
    ADD CONSTRAINT api_responses_pkey PRIMARY KEY (response_id);


--
-- TOC entry 15289 (class 1259 OID 30578)
-- Name: idx_flow_geom; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_flow_geom ON core.traffic_flow_observations USING gist (geom);


--
-- TOC entry 15290 (class 1259 OID 30576)
-- Name: idx_flow_observed_at; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_flow_observed_at ON core.traffic_flow_observations USING btree (observed_at);


--
-- TOC entry 15291 (class 1259 OID 30577)
-- Name: idx_flow_segment_time; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_flow_segment_time ON core.traffic_flow_observations USING btree (road_segment_id, observed_at);


--
-- TOC entry 15294 (class 1259 OID 30606)
-- Name: idx_incidents_geom; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_incidents_geom ON core.traffic_incidents USING gist (location_geom);


--
-- TOC entry 15295 (class 1259 OID 30605)
-- Name: idx_incidents_segment; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_incidents_segment ON core.traffic_incidents USING btree (road_segment_id);


--
-- TOC entry 15296 (class 1259 OID 30604)
-- Name: idx_incidents_time; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_incidents_time ON core.traffic_incidents USING btree (started_at, ended_at);


--
-- TOC entry 15305 (class 1259 OID 30670)
-- Name: idx_lane_closures_geom; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_lane_closures_geom ON core.lane_closures USING gist (location_geom);


--
-- TOC entry 15306 (class 1259 OID 30669)
-- Name: idx_lane_closures_time; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_lane_closures_time ON core.lane_closures USING btree (scheduled_start_at, scheduled_end_at);


--
-- TOC entry 15283 (class 1259 OID 30533)
-- Name: idx_road_segments_geom; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_road_segments_geom ON core.road_segments USING gist (geom);


--
-- TOC entry 15286 (class 1259 OID 30551)
-- Name: idx_source_road_segment_map_geom; Type: INDEX; Schema: core; Owner: postgres
--

CREATE INDEX idx_source_road_segment_map_geom ON core.source_road_segment_map USING gist (source_geom);


--
-- TOC entry 15313 (class 1259 OID 30705)
-- Name: idx_segment_time_features_segment_time; Type: INDEX; Schema: features; Owner: postgres
--

CREATE INDEX idx_segment_time_features_segment_time ON features.segment_time_features USING btree (road_segment_id, feature_time);


--
-- TOC entry 15314 (class 1259 OID 30704)
-- Name: idx_segment_time_features_time; Type: INDEX; Schema: features; Owner: postgres
--

CREATE INDEX idx_segment_time_features_time ON features.segment_time_features USING btree (feature_time);


--
-- TOC entry 15325 (class 2606 OID 30634)
-- Name: incident_cluster_members incident_cluster_members_incident_cluster_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.incident_cluster_members
    ADD CONSTRAINT incident_cluster_members_incident_cluster_id_fkey FOREIGN KEY (incident_cluster_id) REFERENCES core.incident_clusters(incident_cluster_id);


--
-- TOC entry 15326 (class 2606 OID 30639)
-- Name: incident_cluster_members incident_cluster_members_incident_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.incident_cluster_members
    ADD CONSTRAINT incident_cluster_members_incident_id_fkey FOREIGN KEY (incident_id) REFERENCES core.traffic_incidents(incident_id);


--
-- TOC entry 15324 (class 2606 OID 30619)
-- Name: incident_clusters incident_clusters_representative_road_segment_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.incident_clusters
    ADD CONSTRAINT incident_clusters_representative_road_segment_id_fkey FOREIGN KEY (representative_road_segment_id) REFERENCES core.road_segments(road_segment_id);


--
-- TOC entry 15327 (class 2606 OID 30664)
-- Name: lane_closures lane_closures_raw_response_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.lane_closures
    ADD CONSTRAINT lane_closures_raw_response_id_fkey FOREIGN KEY (raw_response_id) REFERENCES raw.api_responses(response_id);


--
-- TOC entry 15328 (class 2606 OID 30659)
-- Name: lane_closures lane_closures_road_segment_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.lane_closures
    ADD CONSTRAINT lane_closures_road_segment_id_fkey FOREIGN KEY (road_segment_id) REFERENCES core.road_segments(road_segment_id);


--
-- TOC entry 15319 (class 2606 OID 30546)
-- Name: source_road_segment_map source_road_segment_map_road_segment_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.source_road_segment_map
    ADD CONSTRAINT source_road_segment_map_road_segment_id_fkey FOREIGN KEY (road_segment_id) REFERENCES core.road_segments(road_segment_id);


--
-- TOC entry 15320 (class 2606 OID 30571)
-- Name: traffic_flow_observations traffic_flow_observations_raw_response_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_flow_observations
    ADD CONSTRAINT traffic_flow_observations_raw_response_id_fkey FOREIGN KEY (raw_response_id) REFERENCES raw.api_responses(response_id);


--
-- TOC entry 15321 (class 2606 OID 30566)
-- Name: traffic_flow_observations traffic_flow_observations_road_segment_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_flow_observations
    ADD CONSTRAINT traffic_flow_observations_road_segment_id_fkey FOREIGN KEY (road_segment_id) REFERENCES core.road_segments(road_segment_id);


--
-- TOC entry 15322 (class 2606 OID 30599)
-- Name: traffic_incidents traffic_incidents_raw_response_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_incidents
    ADD CONSTRAINT traffic_incidents_raw_response_id_fkey FOREIGN KEY (raw_response_id) REFERENCES raw.api_responses(response_id);


--
-- TOC entry 15323 (class 2606 OID 30594)
-- Name: traffic_incidents traffic_incidents_road_segment_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: postgres
--

ALTER TABLE ONLY core.traffic_incidents
    ADD CONSTRAINT traffic_incidents_road_segment_id_fkey FOREIGN KEY (road_segment_id) REFERENCES core.road_segments(road_segment_id);


--
-- TOC entry 15329 (class 2606 OID 30699)
-- Name: segment_time_features segment_time_features_road_segment_id_fkey; Type: FK CONSTRAINT; Schema: features; Owner: postgres
--

ALTER TABLE ONLY features.segment_time_features
    ADD CONSTRAINT segment_time_features_road_segment_id_fkey FOREIGN KEY (road_segment_id) REFERENCES core.road_segments(road_segment_id);


-- Completed on 2026-05-15 06:38:53

--
-- PostgreSQL database dump complete
--

\unrestrict A99AFTrzSEveKlFySS4TfaGKZnm6F7E6XIbJc8twIc5T9JClurQ4CbvHnXz4sIZ

