-- 004_add_model_predictions.sql
-- Stores real-time model predictions generated from segment_time_features.

CREATE TABLE IF NOT EXISTS features.segment_traffic_predictions (
    prediction_id bigserial PRIMARY KEY,

    road_segment_id bigint NOT NULL
        REFERENCES core.road_segments(road_segment_id),

    feature_id bigint
        REFERENCES features.segment_time_features(feature_id),

    prediction_made_at timestamptz NOT NULL DEFAULT now(),

    target_time timestamptz NOT NULL,
    prediction_horizon_minutes integer NOT NULL,

    predicted_speed_mph numeric,
    predicted_congestion_probability numeric,
    predicted_class text,

    model_name text NOT NULL,
    model_version text NOT NULL,

    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_predictions_segment_target_time
ON features.segment_traffic_predictions (road_segment_id, target_time);

CREATE INDEX IF NOT EXISTS idx_predictions_made_at
ON features.segment_traffic_predictions (prediction_made_at);

CREATE INDEX IF NOT EXISTS idx_predictions_model_version
ON features.segment_traffic_predictions (model_name, model_version);