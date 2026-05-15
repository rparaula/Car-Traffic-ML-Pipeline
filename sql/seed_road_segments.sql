-- 003_seed_road_segments.sql
-- Small starter road network for testing ingestion.
-- These are approximate test geometries, not production-grade road segment geometry.

INSERT INTO core.road_segments (
    road_name,
    direction,
    functional_class,
    speed_limit_mph,
    lane_count,
    source_primary,
    source_segment_id,
    geom
)
VALUES
(
    'I-10 Katy Freeway',
    'EB',
    'freeway',
    65,
    5,
    'manual',
    'manual_i10_katy_eb_001',
    ST_GeomFromText('LINESTRING(-95.7600 29.7850, -95.6500 29.7830)', 4326)
),
(
    'I-10 Katy Freeway',
    'WB',
    'freeway',
    65,
    5,
    'manual',
    'manual_i10_katy_wb_001',
    ST_GeomFromText('LINESTRING(-95.6500 29.7840, -95.7600 29.7860)', 4326)
),
(
    'I-45 North Freeway',
    'NB',
    'freeway',
    65,
    4,
    'manual',
    'manual_i45_north_nb_001',
    ST_GeomFromText('LINESTRING(-95.3700 29.7600, -95.3900 29.8500)', 4326)
),
(
    'I-45 North Freeway',
    'SB',
    'freeway',
    65,
    4,
    'manual',
    'manual_i45_north_sb_001',
    ST_GeomFromText('LINESTRING(-95.3900 29.8500, -95.3700 29.7600)', 4326)
),
(
    'US-59 Southwest Freeway',
    'NB',
    'freeway',
    65,
    4,
    'manual',
    'manual_us59_sw_nb_001',
    ST_GeomFromText('LINESTRING(-95.5200 29.6900, -95.4100 29.7350)', 4326)
),
(
    'US-59 Southwest Freeway',
    'SB',
    'freeway',
    65,
    4,
    'manual',
    'manual_us59_sw_sb_001',
    ST_GeomFromText('LINESTRING(-95.4100 29.7350, -95.5200 29.6900)', 4326)
),
(
    'Loop 610 West',
    'NB',
    'freeway',
    60,
    4,
    'manual',
    'manual_610_west_nb_001',
    ST_GeomFromText('LINESTRING(-95.4600 29.6800, -95.4600 29.8000)', 4326)
),
(
    'Loop 610 West',
    'SB',
    'freeway',
    60,
    4,
    'manual',
    'manual_610_west_sb_001',
    ST_GeomFromText('LINESTRING(-95.4550 29.8000, -95.4550 29.6800)', 4326)
)
ON CONFLICT DO NOTHING;