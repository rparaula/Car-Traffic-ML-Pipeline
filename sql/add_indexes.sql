-- 002_add_indexes.sql
-- Adds indexes for real-time traffic lookups, time-series queries, and spatial joins.

CREATE INDEX IF NOT EXISTS idx_road_segments_geom
ON core.road_segments
USING gist (geom);

CREATE INDEX IF NOT EXISTS idx_source_road_segment_map_geom
ON core.source_road_segment_map
USING gist (source_geom);

CREATE INDEX IF NOT EXISTS idx_source_road_segment_map_source
ON core.source_road_segment_map (source_name, source_segment_id);

CREATE INDEX IF NOT EXISTS idx_flow_geom
ON core.traffic_flow_observations
USING gist (geom);

CREATE INDEX IF NOT EXISTS idx_flow_observed_at
ON core.traffic_flow_observations (observed_at);

CREATE INDEX IF NOT EXISTS idx_flow_segment_time
ON core.traffic_flow_observations (road_segment_id, observed_at);

CREATE INDEX IF NOT EXISTS idx_flow_source_time
ON core.traffic_flow_observations (source_name, observed_at);

CREATE INDEX IF NOT EXISTS idx_incidents_geom
ON core.traffic_incidents
USING gist (location_geom);

CREATE INDEX IF NOT EXISTS idx_incidents_segment
ON core.traffic_incidents (road_segment_id);

CREATE INDEX IF NOT EXISTS idx_incidents_time
ON core.traffic_incidents (started_at, ended_at);

CREATE INDEX IF NOT EXISTS idx_incidents_source
ON core.traffic_incidents (source_name, source_incident_id);

CREATE INDEX IF NOT EXISTS idx_incidents_status
ON core.traffic_incidents (status);

CREATE INDEX IF NOT EXISTS idx_lane_closures_geom
ON core.lane_closures
USING gist (location_geom);

CREATE INDEX IF NOT EXISTS idx_lane_closures_time
ON core.lane_closures (scheduled_start_at, scheduled_end_at);

CREATE INDEX IF NOT EXISTS idx_lane_closures_source
ON core.lane_closures (source_name, source_closure_id);

CREATE INDEX IF NOT EXISTS idx_source_fetch_log_source_started
ON core.source_fetch_log (source_name, endpoint_name, started_at);

CREATE INDEX IF NOT EXISTS idx_segment_time_features_time
ON features.segment_time_features (feature_time);

CREATE INDEX IF NOT EXISTS idx_segment_time_features_segment_time
ON features.segment_time_features (road_segment_id, feature_time);

CREATE INDEX IF NOT EXISTS idx_raw_api_responses_source_fetched
ON raw.api_responses (source_name, endpoint_name, fetched_at);