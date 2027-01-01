WITH TRIPS AS (
    select
    ride_id,
    rideable_type,
    DATE(TO_TIMESTAMP(started_at)) as TRIP_DATE,
    START_STATION_ID,
    END_STATION_ID,
    MEMBER_CSUAL AS MEMBER_CASUAL,
    DATEDIFF(second,TO_TIMESTAMP(STARTED_AT),TO_TIMESTAMP(ENDED_AT)) AS TRIP_DURATION_SECONDS
    from {{ source('demo', 'bike') }}
    where started_at !='started_at'
)
select *
from trips