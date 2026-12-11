CREATE UNIQUE INDEX idx_op_team ON mv_team_load (team);

REFRESH MATERIALIZED VIEW CONCURRENTLY mv_team_load;