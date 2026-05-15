-- 001_init_schema.sql
-- Creates the base schemas and tables for the Houston real-time traffic pipeline.

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS core;
CREATE SCHEMA IF NOT EXISTS features;

CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS pgrouting;
CREATE EXTENSION IF NOT EXISTS h3;
CREATE EXTENSION IF NOT EXISTS h3_postgis;

-- ============================================================
-- RAW LAYER
-- Stores original API responses from TomTom, HERE, and TranStar.
-- ============================================================

CREATE TABLE IF NOT EXISTS raw.api_responses (
    response_id uuid PRIMARY KEY DEFAULT gen_random_uuid(),

    source_name text NOT NULL,
    endpoint_name text NOT NULL,

    request_url text,
    request_params jsonb,

    response_body jsonb NOT NULL,
    http_status_code integer,

    fetched_at timestamptz NOT NULL DEFAULT now(),

    bbox geometry(Polygon, 4326),
    notes text
);

-- ============================================================
-- CORE LAYER
-- Canonical road network.
-- ============================================================

CREATE TABLE IF NOT EXISTS core.road_segments (
    road_segment_id bigserial PRIMARY KEY,

    road_name text,
    direction text,
    functional_class text,

    speed_limit_mph numeric,
    lane_count integer,

    source_primary text,
    source_segment_id text,

    geom geometry(LineString, 4326) NOT NULL,

    created_at timestamptz DEFAULT now(),
    updated_at timestamptz DEFAULT now()

    CONSTRAINT road_segments_source_unique
    UNIQUE (source_primary, source_segment_id)
);

-- Maps TomTom/HERE/TranStar source road segments to your canonical road segments.
CREATE TABLE IF NOT EXISTS core.source_road_segment_map (
    map_id bigserial PRIMARY KEY,

    source_name text NOT NULL,
    source_segment_id text,

    source_road_name text,
    source_direction text,

    road_segment_id bigint
        REFERENCES core.road_segments(road_segment_id),

    match_method text,
    match_confidence numeric,

    source_geom geometry(Geometry, 4326),

    created_at timestamptz DEFAULT now()
);

-- Real-time traffic speed / travel-time observations.
CREATE TABLE IF NOT EXISTS core.traffic_flow_observations (
    flow_observation_id bigserial PRIMARY KEY,

    source_name text NOT NULL,
    source_record_id text,

    road_segment_id bigint
        REFERENCES core.road_segments(road_segment_id),

    observed_at timestamptz NOT NULL,
    fetched_at timestamptz NOT NULL DEFAULT now(),

    current_speed_mph numeric,
    free_flow_speed_mph numeric,

    current_travel_time_sec numeric,
    free_flow_travel_time_sec numeric,

    delay_sec numeric,
    congestion_ratio numeric,
    jam_factor numeric,
    confidence_score numeric,

    geom geometry(Geometry, 4326),

    raw_response_id uuid
        REFERENCES raw.api_responses(response_id)
);

-- Incidents from TomTom, HERE, and TranStar.
CREATE TABLE IF NOT EXISTS core.traffic_incidents (
    incident_id bigserial PRIMARY KEY,

    source_name text NOT NULL,
    source_incident_id text,

    incident_type text,
    incident_subtype text,

    severity text,
    severity_score numeric,

    status text,

    road_segment_id bigint
        REFERENCES core.road_segments(road_segment_id),

    road_name text,
    direction text,
    description text,

    lanes_blocked integer,
    total_lanes integer,

    started_at timestamptz,
    ended_at timestamptz,
    last_updated_at timestamptz,

    fetched_at timestamptz NOT NULL DEFAULT now(),

    location_geom geometry(Geometry, 4326),

    raw_response_id uuid
        REFERENCES raw.api_responses(response_id),

    CONSTRAINT traffic_incidents_source_unique
        UNIQUE (source_name, source_incident_id)
);

-- Lane closures, construction closures, blocked lanes, planned closures.
CREATE TABLE IF NOT EXISTS core.lane_closures (
    closure_id bigserial PRIMARY KEY,

    source_name text NOT NULL,
    source_closure_id text,

    road_segment_id bigint
        REFERENCES core.road_segments(road_segment_id),

    road_name text,
    direction text,

    closure_type text,
    description text,

    affected_lanes text,
    lanes_closed integer,
    total_lanes integer,

    scheduled_start_at timestamptz,
    scheduled_end_at timestamptz,

    actual_start_at timestamptz,
    actual_end_at timestamptz,

    status text,

    location_geom geometry(Geometry, 4326),

    fetched_at timestamptz NOT NULL DEFAULT now(),

    raw_response_id uuid
        REFERENCES raw.api_responses(response_id),

    CONSTRAINT lane_closures_source_unique
        UNIQUE (source_name, source_closure_id)
);

-- Logs every API polling attempt.
CREATE TABLE IF NOT EXISTS core.source_fetch_log (
    fetch_log_id bigserial PRIMARY KEY,

    source_name text NOT NULL,
    endpoint_name text NOT NULL,

    started_at timestamptz NOT NULL,
    finished_at timestamptz,

    success boolean NOT NULL,

    http_status_code integer,

    records_received integer,
    records_inserted integer,

    error_message text
);

-- Optional but useful: clusters duplicate incidents from multiple providers.
-- Example: TomTom, HERE, and TranStar may all report the same crash.
CREATE TABLE IF NOT EXISTS core.incident_clusters (
    incident_cluster_id bigserial PRIMARY KEY,

    cluster_type text,

    canonical_severity_score numeric,
    canonical_status text,

    representative_road_segment_id bigint
        REFERENCES core.road_segments(road_segment_id),

    started_at timestamptz,
    ended_at timestamptz,

    centroid_geom geometry(Point, 4326),

    created_at timestamptz DEFAULT now(),
    updated_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS core.incident_cluster_members (
    incident_cluster_id bigint NOT NULL
        REFERENCES core.incident_clusters(incident_cluster_id),

    incident_id bigint NOT NULL
        REFERENCES core.traffic_incidents(incident_id),

    source_name text NOT NULL,
    match_confidence numeric,

    PRIMARY KEY (incident_cluster_id, incident_id)
);

-- ============================================================
-- FEATURES LAYER
-- ML-ready time-window features.
-- ============================================================

CREATE TABLE IF NOT EXISTS features.segment_time_features (
    feature_id bigserial PRIMARY KEY,

    road_segment_id bigint
        REFERENCES core.road_segments(road_segment_id),

    feature_time timestamptz NOT NULL,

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

    created_at timestamptz DEFAULT now(),

    CONSTRAINT segment_time_features_segment_time_unique
        UNIQUE (road_segment_id, feature_time)
);