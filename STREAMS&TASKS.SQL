CREATE OR REPLACE STREAM deliveries_stream
ON TABLE staging.deliveries_clean;

SELECT * FROM deliveries_stream;

-- Automated Task--

CREATE OR REPLACE TASK update_player_stats
WAREHOUSE = ipl_wh
SCHEDULE = 'USING CRON 0 0 * * * UTC'
AS
INSERT INTO analytics.player_stats
SELECT batsman, SUM(batsman_runs)
FROM staging.deliveries_clean
GROUP BY batsman;


SELECT * FROM deliveries_stream;

