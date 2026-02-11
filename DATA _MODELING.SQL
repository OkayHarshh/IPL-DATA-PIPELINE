
CREATE OR REPLACE TABLE dim_matches AS
SELECT
    match_id,
    season,
    city,
    date,
    team1,
    team2,
    winner,
    venue
FROM staging.matches_clean;


--FACT TABLE-- 

CREATE OR REPLACE TABLE fact_deliveries AS
SELECT
    match_id,
    inning,
    batting_team,
    bowling_team,
    over,
    ball,
    batsman,
    bowler,
    batsman_runs,
    total_runs,
    dismissal_kind
FROM staging.deliveries_clean;




