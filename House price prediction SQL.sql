-- CREATE A NEW DATABASE FOR THE HOUSE PRICE PREDICTION PROJECT
create database house_prediction_project;

-- SELECT THE DATABASE TO USE FOR ALL SUBSEQUENT OPERATIONS
use house_prediction_project;

-- CREATE A STAGING TABLE WITH ALL COLUMNS SET TO VARCHAR DATATYPE
-- REASON: THE ORIGINAL DATASET CONTAINS "NA" STRING VALUES IN NUMERIC COLUMNS
-- IF WE USE INT OR DECIMAL DATATYPES DIRECTLY, MySQL WILL REJECT THOSE "NA" ROWS
-- USING VARCHAR FOR ALL COLUMNS ALLOWS US TO IMPORT THE ENTIRE DATASET WITHOUT ANY ROW LOSS
-- WE WILL CLEAN THE DATA AND CONVERT DATATYPES AFTER SUCCESSFUL IMPORT
create table houseprice_prediction(
	Id varchar(50), 
	MSSubClass varchar(50), 
	MSZoning varchar(50),
	LotFrontage varchar(50), 
	LotArea varchar(50),
	Street varchar(50),
	Alley varchar(50),
	LotShape varchar(50), 
	LandContour varchar(50), 
	Utilities varchar(50), 
	LotConfig varchar(50), 
	LandSlope varchar(50), 
	Neighborhood varchar(50), 
	Condition1 varchar(50),
	Condition2 varchar(50),
	BldgType varchar(50),
	HouseStyle varchar(50), 
	OverallQual varchar(50), 
	OverallCond varchar(50),
	YearBuilt varchar(50),
	YearRemodAdd varchar(50), 
	RoofStyle varchar(50),
	RoofMatl varchar(50),
	Exterior1st varchar(50), 
	Exterior2nd varchar(50), 
	MasVnrType varchar(50),
	MasVnrArea varchar(50),
	ExterQual varchar(50),
	ExterCond varchar(50),
	Foundation varchar(50), 
	BsmtQual varchar(50),
	BsmtCond varchar(50),
	BsmtExposure varchar(50), 
	BsmtFinType1 varchar(50),
	BsmtFinSF1 varchar(50), 
	BsmtFinType2 varchar(50), 
	BsmtFinSF2 varchar(50), 
	BsmtUnfSF varchar(50), 
	TotalBsmtSF varchar(50), 
	Heating varchar(50), 
	HeatingQC varchar(50), 
	CentralAir varchar(50), 
	Electrical varchar(50), 
	1stFlrSF varchar(50), 
	2ndFlrSF varchar(50),
	LowQualFinSF varchar(50), 
	GrLivArea varchar(50), 
	BsmtFullBath varchar(50), 
	BsmtHalfBath varchar(50), 
	FullBath varchar(50), 
	HalfBath varchar(50), 
	BedroomAbvGr varchar(50), 
	KitchenAbvGr varchar(50), 
	KitchenQual varchar(50), 
	TotRmsAbvGrd varchar(50), 
	Functional varchar(50), 
	Fireplaces varchar(50),
	FireplaceQu varchar(50), 
	GarageType varchar(50), 
	GarageYrBlt varchar(50), 
	GarageFinish varchar(50), 
	GarageCars varchar(50), 
	GarageArea varchar(50), 
	GarageQual varchar(50), 
	GarageCond varchar(50), 
	PavedDrive varchar(50), 
	WoodDeckSF varchar(50), 
	OpenPorchSF varchar(50), 
	EnclosedPorch varchar(50), 
	3SsnPorch varchar(50), 
	ScreenPorch varchar(50), 
	PoolArea varchar(50), 
	PoolQC varchar(50), 
	Fence varchar(50), 
	MiscFeature varchar(50), 
	MiscVal varchar(50), 
	MoSold varchar(50), 
	YrSold varchar(50), 
	SaleType varchar(50), 
	SaleCondition varchar(50), 
	SalePrice varchar(50)
);

-- VERIFY TOTAL RECORD COUNT TO CONFIRM ALL ROWS WERE IMPORTED SUCCESSFULLY
select count(*) from houseprice_prediction;

-- CONVERT ID COLUMN FROM VARCHAR TO INT SINCE IT CONTAINS ONLY NUMERIC IDENTIFIERS
alter table houseprice_prediction
modify Id int;

-- COUNT NON-NA VALUES IN LOTFRONTAGE TO DETERMINE THE VALID SAMPLE SIZE FOR MEDIAN CALCULATION
select count(*) from houseprice_prediction
where LotFrontage <> 'NA';

-- CALCULATE THE MEDIAN VALUE OF LOTFRONTAGE BY SKIPPING TO THE MIDDLE ROW USING OFFSET
-- OFFSET 600 IS USED BASED ON THE COUNT OF NON-NA ROWS (ADJUST IF ROW COUNT DIFFERS)
select cast(LotFrontage as decimal(10,2)) as median_value
from houseprice_prediction
where LotFrontage <> 'NA'
order by cast(LotFrontage as decimal(10,2))
limit 1 offset 600;

-- REPLACE ALL NA VALUES IN LOTFRONTAGE WITH THE CALCULATED MEDIAN VALUE (69)
-- MEDIAN IS PREFERRED OVER MEAN TO AVOID SKEW FROM EXTREME OUTLIERS
UPDATE houseprice_prediction
SET LotFrontage = '69' WHERE LotFrontage = 'NA';

-- CONVERT LOTFRONTAGE AND LOTAREA TO INT AFTER NA VALUES HAVE BEEN HANDLED
alter table houseprice_prediction
modify LotFrontage int,
modify LotArea int;

-- REPLACE NA VALUES IN ALLEY WITH A MEANINGFUL LABEL INDICATING NO ALLEY ACCESS
Update houseprice_prediction
set Alley = 'No Alley Access' where Alley = 'NA';

-- CONVERT QUALITY, CONDITION, AND YEAR COLUMNS TO INT FOR NUMERICAL ANALYSIS
alter table houseprice_prediction
modify OverallQual int,
modify OverallCond int,
modify YearBuilt int,
modify YearRemodAdd int;

-- FIND THE MOST FREQUENTLY OCCURRING MASONRY VENEER TYPE TO USE AS MODE REPLACEMENT FOR NA
select MasVnrType
from houseprice_prediction
where MasVnrType <> 'NA'
group by MasVnrType
order by count(*) desc
limit 1;

-- REPLACE NA VALUES IN MASONRY VENEER TYPE WITH 'NONE' (MEANING NO VENEER PRESENT)
update houseprice_prediction
set MasVnrType = 'None' where MasVnrType = 'NA';

-- REPLACE NA VALUES IN MASONRY VENEER AREA WITH 0 SINCE NO VENEER MEANS ZERO AREA
update houseprice_prediction
set MasVnrArea = '0' where MasVnrArea = 'NA';

-- CONVERT MASONRY VENEER AREA TO INT AFTER NA REPLACEMENT IS COMPLETE
alter table houseprice_prediction
modify MasVnrArea int;

-- REPLACE NA VALUES IN BASEMENT QUALITY WITH 'NONE' TO INDICATE NO BASEMENT EXISTS
update houseprice_prediction
set BsmtQual = 'None' where BsmtQual = 'NA';

-- REPLACE NA VALUES IN BASEMENT CONDITION WITH 'NONE' TO INDICATE NO BASEMENT EXISTS
update houseprice_prediction
set BsmtCond = 'None' where BsmtCond = 'NA';

-- DUPLICATE SAFETY UPDATE: RE-APPLY BASEMENT CONDITION NA FIX TO ENSURE NO RECORDS ARE MISSED
update houseprice_prediction
set BsmtCond = 'None' where BsmtCond = 'NA';

-- REPLACE NA VALUES IN BASEMENT EXPOSURE WITH 'NONE' TO INDICATE NO BASEMENT OR NO EXPOSURE DATA
update houseprice_prediction
set BsmtExposure = 'None' where BsmtExposure = 'NA';

-- REPLACE NA IN BASEMENT FINISH TYPE 1 WITH 'NONE' TO INDICATE UNFINISHED OR ABSENT BASEMENT
update houseprice_prediction
set BsmtFinType1 = 'None' where BsmtFinType1 = 'NA';

-- REPLACE NA IN BASEMENT FINISH TYPE 2 WITH 'NONE' TO INDICATE NO SECONDARY FINISH TYPE
update houseprice_prediction
set BsmtFinType2 = 'None' where BsmtFinType2 = 'NA';

-- CONVERT ALL BASEMENT SQUARE FOOTAGE COLUMNS TO INT AFTER CLEANING
alter table houseprice_prediction
modify BsmtFinSF1 int,
modify BsmtFinSF2 int,
modify BsmtUnfSF int,
modify TotalBsmtSF int;

-- FIND THE MOST COMMON ELECTRICAL SYSTEM TYPE TO USE AS MODE REPLACEMENT FOR NA
select Electrical
from houseprice_prediction
where Electrical <> 'NA'
group by Electrical
order by count(*) desc
limit 1;

-- REPLACE THE SINGLE NA VALUE IN ELECTRICAL COLUMN WITH THE MODE VALUE 'SBrkr'
update houseprice_prediction
set Electrical = 'SBrkr' where Electrical = 'NA';

-- CONVERT ALL AREA, BATH, BEDROOM, KITCHEN, AND ROOM COUNT COLUMNS TO INT AFTER NA CLEANUP
alter table houseprice_prediction
modify 1stFlrSF int,
modify 2ndFlrSF int,
modify LowQualFinSF int,
modify GrLivArea int,
modify BsmtFullBath int,
modify BsmtHalfBath int,
modify FullBath int,
modify HalfBath int,
modify BedroomAbvGr int,
modify KitchenAbvGr int,
modify TotRmsAbvGrd int,
modify Fireplaces int;

-- REPLACE NA IN FIREPLACE QUALITY WITH 'NONE' TO INDICATE NO FIREPLACE IS PRESENT
update houseprice_prediction
set FireplaceQu = 'None' where FireplaceQu = 'NA';

-- REPLACE NA IN GARAGE TYPE WITH 'NONE' TO INDICATE NO GARAGE IS PRESENT
update houseprice_prediction
set GarageType = 'None' where GarageType = 'NA';

-- REPLACE NA IN GARAGE YEAR BUILT WITH 0 TO INDICATE NO GARAGE WAS EVER BUILT
update houseprice_prediction
set GarageYrBlt = '0' where GarageYrBlt = 'NA';

-- CONVERT GARAGE YEAR BUILT TO INT AFTER REPLACING NA WITH 0
alter table houseprice_prediction
modify GarageYrBlt int;

-- REPLACE NA IN GARAGE FINISH WITH 'NONE' TO INDICATE GARAGE IS ABSENT OR UNFINISHED
update houseprice_prediction
set GarageFinish = 'None' where GarageFinish = 'NA';

-- CONVERT GARAGE CARS AND GARAGE AREA TO INT FOR NUMERICAL CALCULATIONS
alter table houseprice_prediction
modify GarageCars int,
modify GarageArea int;

-- REPLACE NA IN GARAGE QUALITY WITH 'NONE' WHERE GARAGE CONDITION IS ALSO NA
update houseprice_prediction
set GarageQual = 'None' where GarageQual = 'NA';

-- REPLACE NA IN GARAGE CONDITION WITH 'NONE' TO INDICATE NO GARAGE OR MISSING CONDITION DATA
update houseprice_prediction
set GarageCond = 'None' where GarageCond = 'NA';

-- CONVERT ALL PORCH, DECK, AND POOL AREA COLUMNS TO INT AFTER DATA CLEANING
alter table houseprice_prediction
modify WoodDeckSF int,
modify OpenPorchSF int,
modify EnclosedPorch int,
modify 3SsnPorch int,
modify ScreenPorch int,
modify PoolArea int;

-- REPLACE NA IN POOL QUALITY WITH 'NONE' TO INDICATE NO POOL IS PRESENT
update houseprice_prediction
set PoolQC = 'None' where PoolQC = 'NA';

-- REPLACE NA IN FENCE WITH 'NONE' TO INDICATE NO FENCE IS PRESENT
update houseprice_prediction
set Fence = 'None' where Fence = 'NA';

-- REPLACE NA IN MISCELLANEOUS FEATURE WITH 'NONE' TO INDICATE NO EXTRA FEATURE IS PRESENT
update houseprice_prediction
set MiscFeature = 'None' where MiscFeature = 'NA';

-- CONVERT REMAINING SALE AND MISCELLANEOUS COLUMNS TO INT TO FINALIZE DATATYPE CORRECTIONS
alter table houseprice_prediction
modify MiscVal int,
modify MoSold int,
modify YrSold int,
modify SalePrice int;

-- INSERT DATA INTO DATABASE AFTER RUNNING THE ABOVE QUERY (YOU CAN REFER TO THE VIDEO NAMED "MY SQL DATA IMPORT" AVAILABLE IN THE PROJECT FILE 
-- CONFIRM WHETHER ALL THE RECORDS WERE SUCCESSFULLY IMPORTED INTO DATABASE, THE TOTAL RECORDS SHOULD BE 1460
-- CHECK BY RUNNING BELOW QUERY TO SEE THE COUNT OF ALL THE RECORDS IMPORTED
select count(*) from houseprice_prediction;

-- 1. RETRIEVE ALL COLUMNS AND ROWS FROM THE HOUSE PRICE DATASET TO GET A FULL OVERVIEW OF THE DATA.
select * from houseprice_prediction;

-- 2. SELECT ONLY THE SALEPRICE AND NEIGHBORHOOD COLUMNS TO FOCUS ON PRICING BY LOCATION.
select SalePrice, Neighborhood from houseprice_prediction;

-- 3. FILTER HOUSES WHERE SALEPRICE EXCEEDS 200,000 TO IDENTIFY HIGHER-VALUE PROPERTIES.
select * from houseprice_prediction where SalePrice > 200000;

-- 4. RETRIEVE HOUSES CONSTRUCTED AFTER THE YEAR 2000 TO ANALYZE NEWER PROPERTIES.
select * from houseprice_prediction where YearBuilt > 2000;

-- 5. FILTER RECORDS WHERE THE BEDROOM COUNT IS MORE THAN 3 TO FIND LARGER HOMES.
select * from houseprice_prediction where BedroomAbvGr > 3;

-- 6. SHOW HOUSES WHERE THE GARAGE AREA IS GREATER THAN 500 SQ FT, INDICATING SPACIOUS GARAGES.
select * from houseprice_prediction where GarageArea > 500;

-- 7.  FILTER HOUSES BY A SPECIFIC NEIGHBORHOOD NAME TO ANALYZE A TARGETED LOCATION.
select * from houseprice_prediction where Neighborhood = 'CollgCr';

-- 8. RETRIEVE HOUSES THAT HAVE EXACTLY 2 FLOORS.
select * from houseprice_prediction where 1stFlrSF <> 0 and 2ndFlrSF <> 0;

-- 9. FIND HOUSES WHERE THE TOTAL BASEMENT AREA EXCEEDS 1000 SQ FT.
select * from houseprice_prediction where TotalBsmtSF > 1000;

-- 10. DISPLAY THE TOP 10 MOST EXPENSIVE HOUSES. 
select * from houseprice_prediction 
order by SalePrice desc
limit 10;

-- 11. FILTER HOUSES WITH AN OVERALL QUALITY RATING GREATER THAN 7 TO FIND HIGH-QUALITY PROPERTIES. 
select * from houseprice_prediction where OverallQual > 7;

-- 12. RETRIEVE HOUSES WHERE LIVING AREA FALLS BETWEEN 1500 AND 2500 SQ FT.
select * from houseprice_prediction where GrLivArea between 1500 and 2500;

-- 13. RETRIEVE HOUSES WHERE SALEPRICE IS NULL. 
select * from houseprice_prediction where SalePrice is null;

-- 14. EXCLUDE HOUSES LOCATED IN THE OLDTOWN NEIGHBORHOOD.
select * from houseprice_prediction where Neighborhood <> 'OldTown';

-- 15. FILTER HOUSES SOLD AFTER THE YEAR 2008. 
select * from houseprice_prediction where YrSold > 2008;

-- 16. RETRIEVE HOUSES THAT HAVE CENTRAL AIR CONDITIONING.
select * from houseprice_prediction where CentralAir = 'Y';

-- 17. FIND HOUSES WITH MORE THAN 2 FULL OR TOTAL BATHROOMS.
select *, (BsmtFullBath + BsmtHalfBath + FullBath + HalfBath) as Total_Bathrooms from houseprice_prediction
having Total_Bathrooms > 2;

-- 18. FILTER PROPERTIES WHERE THE LOT AREA EXCEEDS 10,000 SQ FT FOR LARGE LOT ANALYSIS.
select * from houseprice_prediction where LotArea > 10000;

-- 19. IDENTIFY HOUSES WITHOUT A GARAGE. 
select * from houseprice_prediction where GarageArea = 0;

-- 20. SHOW HOUSES WHERE KITCHEN QUALITY IS RATED AS 'EX' (EXCELLENT).
select * from houseprice_prediction where KitchenQual = "Ex";

-- 21. SORT ALL HOUSES BY SALEPRICE IN ASCENDING ORDER TO SEE CHEAPEST HOUSES FIRST. 
select * from houseprice_prediction 
order by SalePrice;

-- 22. SORT ALL HOUSES BY SALEPRICE IN DESCENDING ORDER TO SEE MOST EXPENSIVE HOUSES FIRST. 
select * from houseprice_prediction 
order by SalePrice desc;

-- 23. ORDER RECORDS BY YEAR BUILT DESCENDING TO DISPLAY THE NEWEST HOUSES AT THE TOP.
select * from houseprice_prediction 
order by YearBuilt desc;

-- 24. SORT RESULTS FIRST BY NEIGHBORHOOD ALPHABETICALLY, THEN BY SALEPRICE WITHIN EACH GROUP. 
select Neighborhood, avg(SalePrice) as avg_saleprice from houseprice_prediction
group by Neighborhood
order by avg_saleprice desc;

-- 25. ORDER BY LOTAREA ASCENDING TO SHOW HOUSES WITH THE SMALLEST LOT SIZES FIRST. 
select * from houseprice_prediction 
order by LotArea;

-- 26. SORT BY OVERALL QUALITY IN DESCENDING ORDER TO RANK HOUSES FROM HIGHEST TO LOWEST QUALITY.
select * from houseprice_prediction
order by OverallQual desc;

-- 27. DISPLAY OLDEST HOUSES FIRST BY SORTING YEARBUILT IN ASCENDING ORDER.
select * from houseprice_prediction
order by YearBuilt;

-- 28. ORDER HOUSES BY GARAGEAREA TO ANALYZE GARAGE SIZE DISTRIBUTION ACROSS ALL RECORDS.
select * from houseprice_prediction
order by GarageArea;

-- 29. SORT BY LIVING AREA DESCENDING TO SHOW HOUSES WITH THE LARGEST LIVING SPACE FIRST.
select * from houseprice_prediction
order by GrLivArea desc;

-- 30. RETRIEVE THE TOP 5 CHEAPEST HOUSES.
select * from houseprice_prediction
order by SalePrice
limit 5;

-- 31. CALCULATE THE AVERAGE SALEPRICE ACROSS ALL HOUSES IN THE DATASET.
select avg(SalePrice) as avg_saleprice from houseprice_prediction;

-- 32. FIND THE HIGHEST SALEPRICE RECORDED IN THE ENTIRE DATASET.
select max(SalePrice) as max_saleprice from houseprice_prediction;

-- 33. FIND THE LOWEST SALEPRICE RECORDED IN THE DATASET.
select min(SalePrice) as min_saleprice from houseprice_prediction;

-- 34. COUNT THE TOTAL NUMBER OF HOUSE RECORDS AVAILABLE IN THE DATASET.
select count(*) from houseprice_prediction;

-- 35. CALCULATE THE AVERAGE GARAGE AREA ACROSS ALL HOUSES.
select avg(GarageArea) as avg_garagearea from houseprice_prediction;

-- 36. FIND THE TOTAL BASEMENT AREA FOR ALL HOUSES COMBINED.
select sum(TotalBsmtSF) as Total_basement from houseprice_prediction;

-- 37. FIND THE AVERAGE LIVING AREA ACROSS ALL PROPERTIES.
select avg(GrLivArea) as avg_livingarea from houseprice_prediction;

-- 38. COUNT THE NUMBER OF HOUSES IN EACH NEIGHBORHOOD.
select neighborhood, count(*) as house_count  from houseprice_prediction
group by Neighborhood;

-- 39. CALCULATE THE TOTAL COMBINED SALE VALUE OF ALL HOUSES IN THE DATASET.
select sum(SalePrice) as Total_saleValue from houseprice_prediction;

-- 40. FIND THE AVERAGE LOT AREA ACROSS ALL PROPERTIES IN THE DATASET.
select avg(LotArea) as avg_lotarea from houseprice_prediction;

-- 41. CALCULATE THE AVERAGE SALEPRICE GROUPED BY EACH NEIGHBORHOOD.
select neighborhood, avg(SalePrice) as avg_saleprice from houseprice_prediction
group by Neighborhood;

-- 42. COUNT HOW MANY HOUSES BELONG TO EACH HOUSE STYLE CATEGORY.
select HouseStyle, count(*) as house_count from houseprice_prediction
group by HouseStyle;

-- 43. FIND THE HIGHEST SALE PRICE RECORDED WITHIN EACH NEIGHBORHOOD
select Neighborhood, max(SalePrice) as max_saleprice from houseprice_prediction
group by Neighborhood
order by max_saleprice desc;

-- 44. IDENTIFY THE LOWEST SALE PRICE FOR EACH YEAR THE HOUSES WERE SOLD.
select YrSold, min(SalePrice) as min_saleprice from houseprice_prediction
group by YrSold
order by YrSold asc;

-- 45. CALCULATE THE AVERAGE GARAGE AREA FOR EACH NEIGHBORHOOD SEPARATELY.
select Neighborhood, avg(GarageArea) as avg_garage_area from houseprice_prediction
group by Neighborhood;

-- 46. COUNT THE NUMBER OF HOUSES AT EACH OVERALL QUALITY RATING LEVEL.
Select OverallQual, count(*) as count_of_houses from houseprice_prediction
group by OverallQual 
order by OverallQual desc;

-- 47. CALCULATE THE TOTAL LOT AREA FOR EACH NEIGHBORHOOD.
Select Neighborhood, sum(LotArea) as total_lotarea from houseprice_prediction
group by Neighborhood;

-- 48. FIND THE AVERAGE AGE OF HOUSES (BASED ON YEARBUILT) GROUPED BY NEIGHBORHOOD.
select neighborhood, round(avg(year(current_date())-YearBuilt),2) as avg_house_age from houseprice_prediction
group by neighborhood;

-- 49. COUNT HOW MANY HOUSES WERE SOLD IN EACH YEAR.
select YrSold, count(*) as houses_sold from houseprice_prediction
group by YrSold
order by YrSold asc;

-- 50. CALCULATE THE AVERAGE BASEMENT AREA BROKEN DOWN BY HOUSE STYLE.
select HouseStyle, avg(TotalBsmtSF) as avg_basementArea from houseprice_prediction
group by HouseStyle
order by avg_basementArea asc;

-- 51. FILTER NEIGHBORHOODS WHERE THE AVERAGE SALEPRICE IS ABOVE 200,000.
select neighborhood, avg(SalePrice) as avg_saleprice from houseprice_prediction
group by neighborhood
having avg_saleprice > 200000
order by avg_saleprice;

-- 52. SHOW ONLY NEIGHBORHOODS THAT CONTAIN MORE THAN 20 HOUSES.
select neighborhood, count(*) as no_of_houses from houseprice_prediction
group by Neighborhood
having no_of_houses > 20;

-- 53. DISPLAY HOUSE STYLES WHERE THE AVERAGE OVERALLQUAL RATING IS GREATER THAN 7.
select HouseStyle, avg(OverallQual) as avg_quality from houseprice_prediction
group by HouseStyle
having avg_quality > 7; 
-- None of the HouseStyle has avg_quality > 7, so output will be blank

-- 54. FIND YEARS WHERE TOTAL HOUSE SALES EXCEEDED 50 RECORDS.
select YrSold, count(*) as no_of_houses_sold from houseprice_prediction
group by YrSold
having no_of_houses_sold > 50
order by YrSold asc;

-- 55. SHOW NEIGHBORHOODS WHERE THE MAXIMUM SALEPRICE IS ABOVE 500,000.
select neighborhood, max(SalePrice) as max_saleprice from houseprice_prediction
group by neighborhood
having max_saleprice > 500000
order by max_saleprice desc;

-- 56. FILTER NEIGHBORHOODS WHERE THE AVERAGE GARAGE AREA EXCEEDS 400 SQ FT.
select neighborhood, round(avg(GarageArea),0) as avg_garagearea from houseprice_prediction
group by neighborhood
having avg_garagearea > 400
order by avg_garagearea asc;

-- 57. FIND OVERALLQUAL GROUPS WHERE THE AVERAGE SALEPRICE IS ABOVE 250,000.
select OverallQual, avg(SalePrice) as avg_saleprice from houseprice_prediction
group by OverallQual
having avg_saleprice > 250000
order by OverallQual desc;

-- 58. DISPLAY HOUSE STYLES THAT HAVE MORE THAN 30 RECORDS IN THE DATASET.
select HouseStyle, count(*) as HouseStyle_count from houseprice_prediction
group by HouseStyle
having HouseStyle_count > 30;

-- 59. SHOW NEIGHBORHOODS WHERE THE MINIMUM SALEPRICE EXCEEDS 100,000.
select neighborhood, min(SalePrice) as min_saleprice from houseprice_prediction 
group by neighborhood
having min_saleprice > 100000;

-- 60. FILTER YEARS WHERE THE AVERAGE SALEPRICE IS BELOW 150,000.
select YrSold, avg(SalePrice) as avg_saleprice from houseprice_prediction
group by YrSold
having avg_saleprice < 150000;
-- Returns Empty output because None of the YrSold's avg_saleprice is below 150000

-- 61 & 67. -- CATEGORIZE HOUSES AS CHEAP, MEDIUM, OR EXPENSIVE BASED ON SALEPRICE RANGES.
SELECT SalePrice,
    CASE
        WHEN SalePrice <= 250000 THEN 'Cheap'
        WHEN SalePrice BETWEEN 250000 AND 500000 THEN 'Medium'
        ELSE 'Expensive'
    END AS house_category
FROM
    houseprice_prediction;
    
-- 62. CREATE DESCRIPTIVE QUALITY LABELS (E.G., POOR, AVERAGE, HIGH) FROM THE OVERALL QUALITY.
SELECT 
    OverallQual,
    CASE
        WHEN OverallQual <= 4 THEN 'Poor'
        WHEN OverallQual BETWEEN 5 AND 7 THEN 'Medium'
        ELSE 'High'
    END AS Quality_ranking
FROM
    houseprice_prediction; 
    
-- 63. SHOW GARAGE STATUS AS 'NOT AVAILABLE' OR 'AVAILABLE'.
select GarageType, 
case
	when GarageType = "None" then "Not Available"
    else "Available" end as GarageStatus
from houseprice_prediction;

-- 64. CATEGORIZE HOUSES AS NEW, MIDDLE-AGED, OR OLD BASED ON THE YEARBUILT COLUMN
select YearBuilt, year(current_date()) - YearBuilt as House_age, 
CASE
	when year(current_date()) - YearBuilt < 50 then "New"
    when year(current_date()) - YearBuilt between 50 and 100 then "Middle-Aged"
    when year(current_date()) - YearBuilt > 100 then "Old" end as houseage_category
from houseprice_prediction;

-- 65. CREATE LOT SIZE LABELS (SMALL, MEDIUM, BIG) BASED ON LOTAREA VALUES.
select LotArea, 
case 
	when LotArea <= 70000 then "Small Lot Area"
    when LotArea between 70000 and 140000 then "Medium Lot Area"
    else "Big Lot Area" end as Lot_size_category 
from houseprice_prediction;

-- 66. CLASSIFY NEIGHBORHOODS INTO LOW, MEDIUM, OR HIGH PRICE CATEGORIES USING AVERAGE SALEPRICE RANGES.
select neighborhood, avg(SalePrice) as avg_saleprice, 
case 
	when avg_saleprice <= 150000 then "Low"
    when avg_saleprice between 150000 and 250000 then "Medium"
    else "High" end as Neighborhood_category
from houseprice_prediction;

-- 68. SHOW 'NOT AVAILABLE ' OR 'AVAILABLE' BASED ON TOTALBSMTSF VALUE FOR BASEMENT AVAILABILITY STATUS. 
SELECT 
    *,
    CASE
        WHEN TotalBsmtSF = 0 THEN 'Not Available'
        ELSE 'Available'
    END AS Basement_Availability
FROM
    houseprice_prediction;
 
 -- 69.CREATE TREND LABELS (HIGH, MEDIUM, LOW) BASED ON THE YEAR OF SALE USING CASE. 
 select YrSold, count(*) as Sales,
 CASE
	WHEN count(*) > 400 THEN 'High'
	WHEN count(*) BETWEEN 200 AND 400 THEN 'Medium'
	ELSE 'Low' end as SalesTrend
from houseprice_prediction
group by YrSold
order by YrSold;

-- 70. CATEGORIZE LIVING AREA INTO SMALL, MEDIUM, OR LARGE LIVING AREA BASED ON ITS AREA.
select *, case
when GrLivArea <=2000 then "Small Live Area"
when GrLivArea between 2000 and 4000 then "Medium Live Area"
else "large Live Area" end as LiveAreaCapacity
from houseprice_prediction;

-- 71. ASSIGN A RANK TO EACH HOUSE BASED ON SALEPRICE.
select *, rank() over (order by Saleprice desc) as SalePrice_rank from houseprice_prediction;

-- 72. USE DENSE_RANK() TO RANK HOUSES BY LIVING AREA.
select *, dense_rank() over (order by GrLivArea desc) as livAreaRank from houseprice_prediction;

-- 73. ASSIGN ROW NUMBERS FOR EACH NEIGHBORHOOD.
select *, row_number() over (partition by neighborhood order by Id) as Neighborhood_row_number from houseprice_prediction;

-- 74. CALCULATE A RUNNING CUMULATIVE TOTAL OF SALEPRICE.
select *, sum(saleprice) 
over (order by Id rows between unbounded preceding and current row) as running_total 
from houseprice_prediction;

-- 75. FETCH THE PREVIOUS ROW'S SALEPRICE FOR COMPARISON WITH THE CURRENT RECORD.
select *, lag(SalePrice) over (order by Id) as previous_sale_price from houseprice_prediction;

-- 76. FETCH THE NEXT ROW'S SALEPRICE TO ANALYZE FORWARD PRICE TRENDS.
select *, lead(SalePrice) over (order by Id) as previous_sale_price from houseprice_prediction;

-- 77. COMPUTE NEIGHBORHOOD-LEVEL AVERAGE PRICES ALONGSIDE EACH ROW.
select *, round(avg(Saleprice) over (partition by Neighborhood),2) as avg_saleprice from houseprice_prediction;

-- 78. RANK HOUSES BY SALEPRICE WITHIN EACH NEIGHBORHOOD.
select*, rank() over (partition by neighborhood order by SalePrice) as house_rank from houseprice_prediction;

-- 79. FILTER TOP 3 RANKS TO FIND THE 3 MOST EXPENSIVE HOUSES PER NEIGHBORHOOD. 
select * from (
select*, rank() over (partition by neighborhood order by SalePrice desc) as house_rank from houseprice_prediction) 
as ranked where house_rank <=3
order by neighborhood,house_rank;

-- 80. CALCULATE A MOVING AVERAGE OF SALEPRICE.
select *, avg(saleprice) 
over (order by Id rows between unbounded preceding and current row) as moving_avg
from houseprice_prediction;

-- 81. FIND THE OVERALL AVERAGE SALEPRICE AND FILTER HOUSES THAT EXCEED IT.
select * from houseprice_prediction where SalePrice > (select avg(SalePrice) from houseprice_prediction)
order by SalePrice desc;

-- 82. FIND HOUSES THAT HAVE THE LARGEST GARAGEAREA.
select * from houseprice_prediction where GarageArea = (select max(GarageArea) from houseprice_prediction);

-- 83. FIND THE NEIGHBORHOOD WHOSE AVERAGE SALEPRICE IS THE HIGHEST.
select neighborhood, avg(saleprice) as avgprice from houseprice_prediction group by Neighborhood having avg(saleprice) = (
select max(avg_saleprice) from (
select avg(SalePrice) as avg_saleprice from houseprice_prediction group by neighborhood) 
as max_avgprice);
-- Output will be blank because there are no neighborhoods with highest average price

-- 84. FIND THE OVERALL AVERAGE LIVING AREA AND RETURN HOUSES LARGER THAN THAT.
select * from houseprice_prediction where  GrLivArea > (select avg(GrLivArea) from houseprice_prediction);

-- 85. IDENTIFY THE HOUSE(S) WITH THE SMALLEST LOTAREA.
select * from houseprice_prediction where LotArea = (select min(LotArea) from houseprice_prediction);

-- 86. FILTER HOUSES BELONGING TO TOP-PERFORMING (HIGH AVG PRICE) NEIGHBORHOODS.
select * from houseprice_prediction where Neighborhood in (
select neighborhood from houseprice_prediction group by neighborhood having avg(saleprice) > 200000) 
order by neighborhood, SalePrice desc;

-- 87. COMPARE AND RETURN EACH HOUSE'S SALEPRICE GREATER THAN ITS NEIGHBORHOOD'S AVERAGE.
select * from houseprice_prediction h1 where h1.SalePrice > (
select avg(h2.SalePrice) from houseprice_prediction h2
where h2.Neighborhood = h1.Neighborhood)
order by h1.Neighborhood, h1.SalePrice desc;

-- 88. FIND THE OLDEST HOUSE IN EACH NEIGHBORHOOD.
select * from houseprice_prediction h1 where h1.YearBuilt = (select min(h2.YearBuilt) as min_yrbuilt from houseprice_prediction h2 where
h2.neighborhood = h1.Neighborhood)
order by neighborhood, Id;

-- 89. FIND THE MOST RECENTLY BUILT HOUSE.
select * from houseprice_prediction where YearBuilt = (select max(YearBuilt) as max_yrbuilt from houseprice_prediction);

-- 90. FIND THE OVERALL AVERAGE OVERALLQUAL AND FILTER HOUSES ABOVE THAT VALUE.
select * from houseprice_prediction where OverallQual > (select avg(OverallQual) as avg_qual from houseprice_prediction)
order by OverallQual desc;

-- 91. CREATE A STORED PROCEDURE THAT ACCEPTS A PRICE THRESHOLD PARAMETER AND RETURNS HOUSES ABOVE THAT PRICE.
Delimiter //
create PROCEDURE expensive_houses (in P_SalePrice int)
begin
	select * from houseprice_prediction where SalePrice > P_SalePrice
	order by SalePrice desc;
end //
Delimiter ;

call expensive_houses (500000);

-- 92. CREATE A VIEW THAT JOINS OR AGGREGATES DATA TO SUPPORT NEIGHBORHOOD-LEVEL PRICE ANALYSIS.
create view neighborhood_price as
select neighborhood, 
count(*) as TotalHouses, 
avg(SalePrice) as AvgPrice, 
max(SalePrice) as MaxPrice,
sum(SalePrice) as TotalPrice from houseprice_prediction
group by neighborhood;

-- 93. CREATE A SCALAR FUNCTION THAT TAKES YEARBUILT AS INPUT AND RETURNS THE CALCULATED HOUSE AGE.
delimiter //
CREATE FUNCTION houseage(YearBuilt int)
returns int
deterministic 
begin
	return year(curdate())-YearBuilt;
end//

delimiter ;

select id, YearBuilt, houseage(YearBuilt) as HouseAge
from houseprice_prediction
order by HouseAge desc;

-- 94. CREATE A TRIGGER ON THE HOUSEPRICE_PREDICTION TABLE THAT FIRES AUTOMATICALLY AFTER EACH INSERT OPERATION.
create table HouseAuditLog(Activity varchar(250), RecordId int AUTO_INCREMENT primary key, ActivityTime DATE);

delimiter //
create trigger trg_AfterInsertHouse
after Insert on houseprice_prediction for each row
begin
	insert into HouseAuditLog (Activity, ActivityTime) values ("Added new house", current_timestamp());
end //

delimiter ;

-- 95. CREATE A CLUSTERED INDEX ON THE ID COLUMN TO OPTIMIZE PRIMARY KEY-BASED LOOKUPS.
create index idx_HousePrice_Id
on houseprice_prediction(Id);

select * from houseprice_prediction where Id=1;

-- 96. CREATE A NON-CLUSTERED INDEX ON SALEPRICE TO SPEED UP PRICE-BASED FILTERING AND SORTING.
create index idx_HousePrice_SalePrice on houseprice_prediction(SalePrice desc, Neighborhood, GrLivArea, OverallQual);

select * from houseprice_prediction where SalePrice > 500000;

-- 97. WRITE A CTE (COMMON TABLE EXPRESSION) THAT RANKS HOUSES BY SALEPRICE AND FILTERS FOR TOP RESULTS.
with RankedHouses as (
	select Id, Neighborhood, SalePrice, GrLivArea, rank() over (order by SalePrice desc) as PriceRank from houseprice_prediction)

select * from RankedHouses;

-- 98. BUILD A DYNAMIC SQL QUERY TO FILTER DATA BASED ON RUNTIME PARAMETERS.
SET @MinPrice = 150000;
SET @Neighborhood = 'NAmes';

SET @sql = 'SELECT * FROM houseprice_prediction WHERE 1=1';

SET @sql = IF(
    @MinPrice IS NOT NULL,
    CONCAT(@sql, ' AND SalePrice > ', @MinPrice),
    @sql
);

SET @sql = IF(
    @Neighborhood IS NOT NULL,
    CONCAT(@sql, ' AND Neighborhood = ''', @Neighborhood, ''''),
    @sql
);

SET @sql = CONCAT(@sql, ' ORDER BY SalePrice DESC');

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 99. CREATE A TEMPORARY TABLE TO STORE AND WORK WITH TOP-PRICED HOUSES WITHIN THE SESSION.
create temporary table TopHouses as 
Select Id, Neighborhood, SalePrice, GrLivArea, OverallQual, YearBuilt from houseprice_prediction
order by SalePrice desc;

select * from TopHouses where OverallQual >=8 order by SalePrice desc;

drop table if exists TopHouses;

-- 100. BUILD A COMPREHENSIVE SQL REPORTING SCRIPT FOR HOUSE PRICE ANALYSIS.

-- Overview:
create view view_houseprice as
select id, neighborhood, SalePrice, Grlivarea, overallqual, yearbuilt, lotarea, garagearea, totalbsmtsf, year(curdate())-yearbuilt as HouseAge, 
case
	 when saleprice < 100000 then 'cheap'
     when saleprice < 250000 then 'Medium'
     else 'expensive' end as PriceCategory,
rank() over (PARTITION BY neighborhood order by saleprice desc) as House_Rank,
avg(saleprice) over (PARTITION BY neighborhood) as Neighborhood_Avg from houseprice_prediction;

-- Neighborhood summary view
create view neighborhood_view as
select neighborhood, count(*) as totalhouses, avg(saleprice) as avg_saleprice, max(saleprice) as max_saleprice, min(saleprice) as min_saleprice, avg(GrLivArea) as avgLivingArea
from houseprice_prediction
group by neighborhood;

-- Reporting Stored Procedure
delimiter //
create PROCEDURE HouseReport (in sp_Neighborhood varchar(50), in sp_minprice int, in sp_category varchar(20))
begin 
	select * from view_houseprice where (sp_Neighborhood is null or neighborhood = sp_Neighborhood)
    and saleprice >= ifnull(sp_minprice,0)
    and (sp_category is null or PriceCategory = sp_category) order by SalePrice desc;
end //

delimiter ;

call HouseReport('Names',150000,'Expensive');
call HouseReport(null, 300000, null);


