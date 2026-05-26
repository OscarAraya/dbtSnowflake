# dbtSnowflake project

## Personal Notes:
If you ever want to debug any object, you need to target the object. This will show you the final query that was executed by Snowflake. Can be manually done by accessing the target folder.

code target/run/airbnb/models/dim/model_name.sql

Seed is a file placed in the seeds' folder and dbt loads it directly into Snowflake as a table.

dbt seed

Command to check if all the references in the project are okay

dbt compile

You can also check the Source Freshness by adding a config to the source.yml file then executing the following command:

dbt source freshness

If you would like to implement SCD Type 2 in some tables, it could be done by using the snapshots. You need to create a YAML file in the snapshots folder.

dbt snapshot

You're able to create YAML files for testing purposes (schema.yml).

dbt test

For singular test

dbt test -s dim_listings_minimum_nights

To test custom Macros, you could use the following command

dbt compile/show --inline 'SELECT * FROM  {{ ref("dim_listings_cleansed") }} WHERE {{ no_empty_strings(ref("dim_listings_cleansed")) }}'

To generate Documentation, use the following command

dbt docs generate