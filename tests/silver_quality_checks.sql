-- ** Quaity Checks ** 

-- Check for duplicate or nulls is primary key.
-- Expectations :- No Results.

SELECT 
	prd_id,
	COUNT(*)
FROM crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) != 1 OR COUNT(*) = NULL;

-- Check for unwanted spaces in strings
-- Expectations :- No Results.

SELECT 
	prd_key,
    LENGTH(prd_key) len_prd_key,
    LENGTH(TRIM(prd_key)) trim_len_prd_key,
    prd_nm,
    LENGTH(prd_nm) len_prd_nm,
    LENGTH(TRIM(prd_nm)) trim_len_prd_nm
FROM crm_prd_info
WHERE 
	LENGTH(TRIM(prd_key)) != LENGTH(prd_key) OR
	LENGTH(TRIM(prd_nm)) != LENGTH(prd_nm);
    
-- Check for NUll or negative numbers
-- Expectations :- No Results.

SELECT 
	prd_cost,
    prd_id
FROM crm_prd_info
WHERE 
	prd_cost <= 0 OR 
    prd_cost IS NULL;
    
-- Data standardization & consistency

SELECT DISTINCT
prd_line
FROM crm_prd_info;

-- Check for invalid dates

SELECT 
COUNT(*)
FROM crm_prd_info
WHERE prd_start_dt > prd_end_dt;

