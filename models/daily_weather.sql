WITH CTE_daily_weather as (

select

date(time) as daily_weather,
weather,
temp,
pressure,
humidity,
clouds

from {{ source('demo', 'weather') }}

limit 10

),

CTE_daily_weather_agg as (

select

daily_weather,
weather,
round(avg(temp),2) as avg_tmp,
round(avg(pressure),2) as avg_pressure,
round(avg(humidity),2) as avg_humidity,
round(avg(clouds),2) as avg_clouds,

ROW_NUMBER() OVER (PARTITION BY daily_weather ORDER BY count(weather) desc) AS row_number

from CTE_daily_weather

group by daily_weather, weather

qualify ROW_NUMBER() OVER (PARTITION BY daily_weather ORDER BY count(weather) desc) = 1

)

select 
*
from CTE_daily_weather_agg