CREATE OR REPLACE VIEW top_batsmen AS
SELECT
    batsman,
    SUM(batsman_runs) AS total_runs
FROM fact_deliveries
GROUP BY batsman
ORDER BY total_runs DESC;

-- TEAM WIN PERCENTAGE 
CREATE OR REPLACE VIEW team_win_pct AS
SELECT
    winner,
    COUNT(*) AS wins,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM dim_matches),
        2
    ) AS win_percentage
FROM dim_matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY win_percentage DESC;


--RUNS BY VENUE-- 
CREATE OR REPLACE VIEW venue_runs AS
SELECT
    m.venue,
    SUM(f.total_runs) AS total_runs
FROM fact_deliveries f
JOIN dim_matches m
ON f.match_id = m.match_id
GROUP BY m.venue
ORDER BY total_runs DESC;


-- TOP BOWLERS--

CREATE OR REPLACE VIEW top_bowlers AS
SELECT
    bowler,
    COUNT(*) AS wickets
FROM fact_deliveries
WHERE dismissal_kind IS NOT NULL
GROUP BY bowler
ORDER BY wickets DESC;

