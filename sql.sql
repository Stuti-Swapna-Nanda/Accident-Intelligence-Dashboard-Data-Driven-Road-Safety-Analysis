use [Road Accident]

select * from road_accident

-- FIND CY CASUALITIES
select sum(number_of_casualties) as CY_Casualties
from road_accident
where YEAR(accident_date) ='2022'

-- FIND CY ACCIDENTS
select count(distinct accident_index) as CY_Accidents
from road_accident
where YEAR(accident_date) ='2022'

-- FIND CY FATAL CASUALTIES
select sum(number_of_casualties) as CY_Fatal_Casualties
from road_accident
where YEAR(accident_date) ='2022' and accident_severity='Fatal'

-- FIND CY SERIOUS CASUALTIES
select sum(number_of_casualties) as CY_Serious_Casualties
from road_accident
where YEAR(accident_date) ='2022' and accident_severity='Serious'

-- FIND CY SLIGHT CASUALTIES
select sum(number_of_casualties) as CY_Slight_Casualties
from road_accident
where YEAR(accident_date) ='2022' and accident_severity='Slight'

-- FIND PERCENTAGE OF CY SLIGHT CASUALTIES
select cast(sum(number_of_casualties) as decimal(10,2)) * 100/
(select cast(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where YEAR(accident_date) ='2022' and accident_severity='Slight'

-- FIND PERCENTAGE OF CY SERIOUS CASUALTIES
select cast(sum(number_of_casualties) as decimal(10,2)) * 100/
(select cast(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where YEAR(accident_date) ='2022' and accident_severity='Serious'

-- FIND PERCENTAGE OF CY FATAL CASUALTIES
select cast(sum(number_of_casualties) as decimal(10,2)) * 100/
(select cast(sum(number_of_casualties) as decimal(10,2)) from road_accident) as PCT
from road_accident
where YEAR(accident_date) ='2022' and accident_severity='Fatal'

-- FINDING CASUALTIES BY VEHICLE TYPE
SELECT
    CASE
        WHEN vehicle_type IN ('Agricultural vehicle') THEN 'Agricultural'

        WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') THEN 'Cars'

        WHEN vehicle_type IN (
            'Motorcycle 125cc and under',
            'Motorcycle 50cc and under',
            'Motorcycle over 125cc and up to 500cc',
            'Motorcycle over 500cc',
            'Pedal cycle'
        ) THEN 'Bike'

        WHEN vehicle_type IN (
            'Bus or coach (17 or more pass seats)',
            'Minibus (8 - 16 passenger seats)'
        ) THEN 'Bus'

        WHEN vehicle_type IN (
            'Goods 7.5 tonnes mgw and over',
            'Goods over 3.5t. and under 7.5t',
            'Van / Goods 3.5 tonnes mgw or under'
        ) THEN 'Van'

        ELSE 'Other'
    END AS vehicle_group,

    SUM(number_of_casualties) AS CY_Casualties

FROM road_accident

WHERE YEAR(accident_date) = '2022'

GROUP BY
    CASE
        WHEN vehicle_type IN ('Agricultural vehicle') THEN 'Agricultural'

        WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') THEN 'Cars'

        WHEN vehicle_type IN (
            'Motorcycle 125cc and under',
            'Motorcycle 50cc and under',
            'Motorcycle over 125cc and up to 500cc',
            'Motorcycle over 500cc',
            'Pedal cycle'
        ) THEN 'Bike'

        WHEN vehicle_type IN (
            'Bus or coach (17 or more pass seats)',
            'Minibus (8 - 16 passenger seats)'
        ) THEN 'Bus'

        WHEN vehicle_type IN (
            'Goods 7.5 tonnes mgw and over',
            'Goods over 3.5t. and under 7.5t',
            'Van / Goods 3.5 tonnes mgw or under'
        ) THEN 'Van'

        ELSE 'Other'
    END;


-- FIND CY MONTH WISE CASUALITIES
select DATENAME(MONTH,accident_date) as Month ,sum(number_of_casualties) as CY_Casualties
from road_accident
where year(accident_date) ='2022'
group by DATENAME(MONTH,accident_date)

--FIND CASUALTIES BY ROAD TYPE
select road_type, sum(number_of_casualties) as CY_Casualties
from road_accident
where year(accident_date) ='2022'
group by road_type

--FIND CASUALTIES BY URBAN OR RURAL AREAS
select urban_or_rural_area, sum(number_of_casualties) AS Total_Casualties,
CAST(sum(number_of_casualties) AS DECIMAL(10,2)) * 100/
(select CAST(sum(number_of_casualties) AS DECIMAL(10,2)) * 100 from road_accident where year(accident_date) ='2022')
as PCT
from road_accident
where year(accident_date) ='2022'
group by urban_or_rural_area


--FIND CASUALTIES BY LIGHT CONDITIONS
SELECT
    CASE
        WHEN light_conditions IN ('Daylight') THEN 'Day'
        WHEN light_conditions IN (
            'Darkness - lighting unknown',
            'Darkness - lights lit',
            'Darkness - lights unlit',
            'Darkness - no lighting'
        ) THEN 'Night'
    END AS light_Condition,

    CAST(
        CAST(SUM(number_of_casualties) AS DECIMAL(10,2)) * 100 /
        (
            SELECT CAST(SUM(number_of_casualties) AS DECIMAL(10,2))
            FROM road_accident
            WHERE YEAR(accident_date) = '2022'
        )
    AS DECIMAL(10,2)) AS CY_Casualties_PCT

FROM road_accident
WHERE YEAR(accident_date) = '2022'

GROUP BY
    CASE
        WHEN light_conditions IN ('Daylight') THEN 'Day'
        WHEN light_conditions IN (
            'Darkness - lighting unknown',
            'Darkness - lights lit',
            'Darkness - lights unlit',
            'Darkness - no lighting'
        ) THEN 'Night'
    END;

    --FINDING TOP 10 LOCATIONS BY CASUALTIES
    select top 10 local_authority,sum(number_of_casualties) as Total_Casualties
    from road_accident
    group by local_authority
    order by Total_Casualties desc