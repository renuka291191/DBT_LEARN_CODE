select
    city,
    temperature as temp_celsius,
    {{ celsius_to_fahrenheit('temperature') }} as temp_fahrenheit
from {{source('raw','CITY_TEMPERATURE')}}