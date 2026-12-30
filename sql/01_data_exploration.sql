show databases;
use ev_population;
show tables;
describe electric_vehicle_population;

select `model year`, make, model from electric_vehicle_population;

select count(*) as total_records from electric_vehicle_population;

select * from electric_vehicle_population limit 10;

select count(*) as total_records, count(`VIN (1-10)`) as total_VIN, 
count(County) as country_count, count(City) as city_count
from electric_vehicle_population;

select count(*) as total_records, 
count(`VIN (1-10)`) as total_VIN, 
count(County) as country_count, 
count(City) as city_count,
count(Model) as Model_count,
count(`Electric Range`) as electric_range_count,
count(Make) as Make_count,
count(`Clean Alternative Fuel Vehicle (CAFV) Eligibility`) as CAFV_count,
count(`Electric Vehicle Type`) as EV_type_count,
count(State) as state_count,
count(`Postal Code`) as pin_count,
count(`Legislative District`) as district_count,
count(`DOL Vehicle ID`) as DOL_count,
count(`Vehicle Location`) as location_count,
count(`Electric Utility`) as utility_count,
count(`2020 GEOID`) as Geoid_count 
from electric_vehicle_population;

select count(*) as total_records, 
count(distinct `DOL Vehicle ID`) as DOL_count
from electric_vehicle_population;

select `DOL Vehicle ID`, count(*) as total_count
from electric_vehicle_population
group by `DOL Vehicle ID`
having count(*) > 1;

select `VIN (1-10)`, count(*) as total_vin_count
from electric_vehicle_population
group by `VIN (1-10)`
having count(*) >1 order by count(*) desc;
        
select count(`VIN (1-10)`) as vin_count 
from (select `VIN (1-10)`, count(*) as total_vin_count
		from electric_vehicle_population
		group by `VIN (1-10)`
		having count(*) >1 order by count(*) desc) as grouped_vin;

/*Finding:
VIN (1-10) contains only a 10-character VIN prefix.
15,140 prefixes appear more than once.
DOL Vehicle ID has unique values across all 303,439 records.
Therefore, DOL Vehicle ID is a stronger candidate for a unique identifier.*/

select count(*) 
from electric_vehicle_population
where county in ('');

select count(*) 
from electric_vehicle_population 
where city = '';

select count(*) total_records,
sum(case when County = '' then 1 else 0 end) as blank_country, 
sum(case when City = '' then 1 else 0 end) as blank_city,
sum(case when Make = '' then 1 else 0 end) as blank_make,
sum(case when Model = '' then 1 else 0 end) as blank_model,
sum(case when State = '' then 1 else 0 end) as blank_state,
sum(case when `VIN (1-10)` = '' then 1 else 0 end) as blank_vin,
sum(case when `Electric Vehicle Type` = '' then 1 else 0 end) as blank_vehicle_type,
sum(case when `Clean Alternative Fuel Vehicle (CAFV) Eligibility` = '' then 1 else 0 end) as blank_cafv,
sum(case when `Vehicle Location` = '' then 1 else 0 end) as blank_vehicle_location,
sum(case when `Electric Utility` = '' then 1 else 0 end) as blank_utility
from electric_vehicle_population ;


select * 
from electric_vehicle_population 
where `Vehicle Location` = '';

select count(*) as total_records
from electric_vehicle_population 
where trim(`Vehicle Location`) = '';

-- Data Quality Check 
select count(*) total_records,
sum(case when trim(County)= '' then 1 else 0 end) as blank_country, 
sum(case when trim(City) = '' then 1 else 0 end) as blank_city,
sum(case when trim(Make) = '' then 1 else 0 end) as blank_make,
sum(case when trim(Model) = '' then 1 else 0 end) as blank_model,
sum(case when trim(State) = '' then 1 else 0 end) as blank_state,
sum(case when trim(`VIN (1-10)`) = '' then 1 else 0 end) as blank_vin,
sum(case when trim(`Electric Vehicle Type`) = '' then 1 else 0 end) as blank_vehicle_type,
sum(case when trim(`Clean Alternative Fuel Vehicle (CAFV) Eligibility`) = '' then 1 else 0 end) as blank_cafv,
sum(case when trim(`Vehicle Location`) = '' then 1 else 0 end) as blank_vehicle_location,
sum(case when trim(`Electric Utility`) = '' then 1 else 0 end) as blank_utility
from electric_vehicle_population ;


-- =========================================
--  Data Quality Check: Blank Text Values
-- =========================================

-- Checked 10 text columns using TRIM().
-- Total records: 303,439.
-- Vehicle Location: 10 blank values.
-- Other 9 checked columns: 0 blank values.
-- No additional whitespace-only values detected.

select Count(*) as total_records,
sum(case when `electric range` is null then 1 else 0 end) as null_range,
sum(case when `electric range` = 0 then 1 else 0 end) as zero_range
from electric_vehicle_population;


select count(*) as total_records, `Electric Vehicle Type`, 
sum(case when `electric range` = 0 then 1 else 0 end) as `electric range`
from electric_vehicle_population
group by `Electric Vehicle Type`;


select `model year`, count(*) as total_records, 
sum(case when `electric range` = 0 then 1 else 0 end) as `electric range`,
((sum(case when `electric range` = 0 then 1 else 0 end) / count(*)) * 100) as zero_percentage
from electric_vehicle_population 
group by `model year` 
order by `model year` desc;

select `model year`, `electric vehicle type`, count(*) as total_records, 
sum(case when `electric range` = 0 then 1 else 0 end) as `electric range`,
((sum(case when `electric range` = 0 then 1 else 0 end) / count(*)) * 100) as zero_percentage
from electric_vehicle_population 
group by `model year`, `electric vehicle type` 
order by `model year` desc;


-- CAFV vs Electric Range Findings:
-- All 200,310 BEV records with zero Electric Range
-- have CAFV eligibility marked as unknown.
-- All classified BEV records have non-zero Electric Range.
-- All PHEV records have non-zero Electric Range.

select `electric vehicle type`, 
`Clean Alternative Fuel Vehicle (CAFV) Eligibility` as CAFV,
count(*) as total_records,
sum(case when `electric range` = 0 then 1 else 0 end) as `zero electric range`
from electric_vehicle_population 
group by `electric vehicle type`, CAFV;

select `electric vehicle type`, 
`Clean Alternative Fuel Vehicle (CAFV) Eligibility` as CAFV,
count(*) as total_records,
sum(case when `electric range` != 0 then 1 else 0 end) as `Non zero electric range`
from electric_vehicle_population 
group by `electric vehicle type`, CAFV;
-- Finding:
-- All 200,310 BEV records with zero Electric Range
-- have CAFV eligibility marked as unknown.
-- All BEV records with eligible or not-eligible CAFV
-- status have non-zero Electric Range.
-- All PHEV records have non-zero Electric Range.