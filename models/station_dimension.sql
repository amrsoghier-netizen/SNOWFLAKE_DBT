WITH BIKE AS(
    select   
    START_STATION_ID as STATION_ID,
    START_STATION_NAME as STATION_NAME,
    start_lat as STATION_LAT,
    start_lng as STATION_LNG
    from  {{ source('demo', 'bike') }}
    where started_at !='started_at'
)
select * from bike