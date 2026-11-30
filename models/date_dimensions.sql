WITH CTE AS (

select
DEMO.DEMO_SCHEMA.BIKE.STARTED_AT
from
{{ source('demo', 'bike') }}
)

select
*
from
CTE