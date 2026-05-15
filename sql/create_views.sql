-- 005_create_views.sql
-- Convenience views for debugging, dashboards, and quick database checks.

CREATE OR REPLACE VIEW features.latest_segment_flow AS
SELECT DISTINCT ON (road_segment_id)
    flow_observation_id,
    road_segment_id,
    source_name,
    source_record_id,
    observed_at,
    fetched_at,
    current_speed_mph,
    free_flow_speed_mph,
    current_travel_time_sec,
    free_flow_travel_time_sec,
    delay_sec,
    congestion_ratio,
    jam_factor,
    confidence_score,
    geom
FROM core.traffic_flow_observations
WHERE road_segment_id IS NOT NULL
ORDER BY road_segment_id, observed_at DESC, fetched_at DESC;

CREATE OR REPLACE VIEW features.active_incidents AS
SELECT
    incident_id,
    source_name,
    source_incident_id,
    incident_type,
    incident_subtype,
    severity,
    severity_score,
    status,
    road_segment_id,
    road_name,
    direction,
    description,
    lanes_blocked,
    total_lanes,
    started_at,
    ended_at,
    last_updated_at,
    fetched_at,
    location_geom
FROM core.traffic_incidents
WHERE ended_at IS NULL
   OR lower(coalesce(status, '')) IN (
        'active',
        'open',
        'verified',
        'in_progress',
        'in progress'
   );

CREATE OR REPLACE VIEW features.active_lane_closures AS
SELECT
    closure_id,
    source_name,
    source_closure_id,
    road_segment_id,
    road_name,
    direction,
    closure_type,
    description,
    affected_lanes,
    lanes_closed,
    total_lanes,
    scheduled_start_at,
    scheduled_end_at,
    actual_start_at,
    actual_end_at,
    status,
    location_geom,
    fetched_at
FROM core.lane_closures
WHERE actual_end_at IS NULL
   OR scheduled_end_at IS NULL
   OR scheduled_end_at >= now();

CREATE OR REPLACE VIEW features.latest_fetch_status AS
SELECT DISTINCT ON (source_name, endpoint_name)
    fetch_log_id,
    source_name,
    endpoint_name,
    started_at,
    finished_at,
    success,
    http_status_code,
    records_received,
    records_inserted,
    error_message
FROM core.source_fetch_log
ORDER BY source_name, endpoint_name, started_at DESC;