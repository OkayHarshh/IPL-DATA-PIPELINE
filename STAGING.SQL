USE SCHEMA STAGING;

CREATE OR REPLACE TABLE matches_clean AS
SELECT
    id AS match_id,
    season,
    city,
   date,
    team1,
    team2,
    toss_winner,
    toss_decision,
    result,
    winner,
    venue
FROM raw.matches;



--  CLEAN DELIVERIES TABLE -- 
CREATE OR REPLACE TABLE deliveries_clean AS
SELECT
    match_id,
    inning,
    batting_team,
    bowling_team,
    over,
    ball,
    BATSMAN,
    bowler,
    batsman_runs,
    total_runs,
    dismissal_kind
FROM raw.deliveries;


SELECT COUNT(*) FROM raw.matches;
SELECT COUNT(*) FROM staging.matches_clean;

