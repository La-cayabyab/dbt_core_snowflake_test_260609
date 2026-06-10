-- DCM-managed declarative definition of the scheduled task that runs the dbt project.
-- The task body invokes EXECUTE DBT PROJECT at runtime; DCM manages the task object only,
-- not the run itself. Gate this with `snow dcm plan` before deploying (see plan caveat).

DEFINE TASK dbt_la_db.dbt_la_schema.run_dbt
  WAREHOUSE = DBT_WH
  SCHEDULE = 'USING CRON */30 * * * * UTC'
AS EXECUTE DBT PROJECT dbt_la_db.dbt_la_schema.dbt_core_snowflake_test ARGS='build --target prod';
