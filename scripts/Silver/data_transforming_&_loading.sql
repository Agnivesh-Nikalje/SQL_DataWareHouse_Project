/*
=============================================
Silver Layer : Data Loading 
=============================================
	Purpose :
    This script performs operation like 
		.)Removing Duplicates
        .)Removing unwanted spaces
		.)Data cleaning 
        .)Data formating 
        .)Data Enriching 
        .)Data Extraction
	on the raw data from bronze layer and loads it into silver layer.
    The script Truncate every table before loading data into it.

    Warning :
    Executing this script will cause deletion of existing data from the respective tables of Silver Layer
*/

-- ************************************************************************
-- Loading data into silver.crm_cust_info from,
-- bronze.crm_cust_info by cleaning and enriching it.

UPDATE bronze.crm_cust_info
SET cst_create_date = NULL
WHERE cst_create_date = 0000-00-00; -- To tackle Error 1292

TRUNCATE TABLE silver.crm_cust_info;
INSERT INTO silver.crm_cust_info(
	cst_id,
    cst_key,
    cst_firstname,
    cst_lastname,
    cst_marital_status,
    cst_gender,
    cst_create_date
    )
SELECT 
	cst_id,
	cst_key,
	TRIM(cst_firstname), -- Cleaning first_name
	TRIM(cst_lastname), -- Cleaning last_name
	CASE 
		WHEN TRIM(UPPER(cst_marital_status)) = 'M' THEN 'Married'
        WHEN TRIM(UPPER(cst_marital_status)) = 'S' THEN 'Single'
        ELSE 'N/A'
    END AS cst_marital_status, -- Enriching marital_status
	CASE
		WHEN TRIM(UPPER(cst_gender)) = 'M' THEN 'Male'
        WHEN TRIM(UPPER(cst_gender)) = 'F' THEN 'Female'
        ELSE 'N/A'
    END AS cst_gender, -- Enriching gender
	cst_create_date
FROM
(
SELECT 
*,
ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) flag_latest
FROM bronze.crm_cust_info
)t
WHERE flag_latest = 1; -- Removing duplicate cst_id and keeping latest ones.

-- ************************************************************************
-- Loading data into silver.crm_prd_info from,
-- bronze.crm_cust_info

TRUNCATE TABLE silver.crm_prd_info;
INSERT INTO silver.crm_prd_info(
	prd_id,
    cat_id,
    prd_key,
    prd_nm,
    prd_cost,
    prd_line,
    prd_start_dt,
    prd_end_dt
)
SELECT 
	prd_id,
    REPLACE(SUBSTRING(prd_key, 1, 5), '-', '_' ) AS cat_key, -- Extracting & Reformating cat_key
    SUBSTRING(prd_key, 7, LENGTH(prd_key)) AS prd_key, -- Extracting prd_key
	prd_nm,
	IFNULL(prd_cost, 0) AS prd_cost, -- Formating prd_cost
	CASE 
		WHEN UPPER(prd_line) = 'M' THEN 'MOUNTAIN'
        WHEN UPPER(prd_line) = 'R' THEN 'ROADS'
        WHEN UPPER(prd_line) = 'S' THEN 'OTHER SALES'
        WHEN UPPER(prd_line) = 'T' THEN 'TOURING'
        ELSE 'N/A'
	END AS prd_line, -- Enriching prd_line
	prd_start_dt,
    DATE_SUB(LEAD(prd_start_dt) OVER(PARTITION BY prd_key ORDER BY prd_start_dt), INTERVAL 1 DAY) AS prd_end_dt
FROM bronze.crm_prd_info;

-- ************************************************************************
-- Loading data into silver.crm_sales_details from,
-- bronze.crm_sales_details

TRUNCATE TABLE silver.crm_sales_details;
INSERT INTO silver.crm_sales_details(
	sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_slaes,
    sls_quantity,
    sls_price
)
SELECT
	sls_ord_num,
	sls_prd_key,
	sls_cust_id,
    CASE 
		WHEN sls_order_dt <=0 OR LENGTH(sls_order_dt) != 8 THEN NULL
        ELSE CAST(CAST(sls_order_dt AS CHAR(8)) AS DATE)
	END sls_order_dt, -- Cleaning Order date column
    CASE 
		WHEN sls_ship_dt <=0 OR LENGTH(sls_ship_dt) != 8 THEN NULL
        ELSE CAST(CAST(sls_ship_dt AS CHAR(8)) AS DATE)
	END sls_ship_dt, -- Cleaning Ship date column
    CASE 
		WHEN sls_due_dt <=0 OR LENGTH(sls_due_dt) != 8 THEN NULL
        ELSE CAST(CAST(sls_due_dt AS CHAR(8)) AS DATE)
	END sls_due_dt, -- Cleaning Due date column
    CASE
		WHEN sls_slaes IS NULL OR sls_slaes <= 0 OR sls_slaes != sls_quantity * ABS(sls_price) THEN sls_quantity * ABS(sls_price)
        ELSE sls_slaes
	END sls_slaes, -- Enriching sales
	sls_quantity,
	CASE 
		WHEN sls_price IS NULL OR sls_price <= 0 THEN sls_slaes/ NULLIF(sls_quantity,0)
        ELSE sls_price
	END sls_price -- Enriching price
FROM bronze.crm_sales_details;

-- ************************************************************************
-- Loading data into silver.erp_CUST_AZ12 from,
-- bronze.erp_CUST_AZ12.

TRUNCATE TABLE silver.erp_CUST_AZ12;
INSERT INTO silver.erp_CUST_AZ12(
	CID ,
    BDATE,
    GEN
)
SELECT 
CASE 
	WHEN CID LIKE 'NAS%' THEN SUBSTRING(CID, 4, LENGTH(CID))
	ELSE CID
END CID, -- Removing prefix from CID
BDATE,
CASE 
	WHEN UPPER(TRIM(GEN)) = 'M' THEN 'Male'
    WHEN UPPER(TRIM(GEN)) = 'F' THEN 'Female'
    ELSE 'N/A'
END GEN -- Enriching gender
FROM bronze.erp_CUST_AZ12;

-- ************************************************************************
-- Loading data into silver.erp_LOCA101 from,
-- bronze.erp_LOCA101.

TRUNCATE TABLE silver.erp_LOCA101;
INSERT INTO silver.erp_LOCA101(
	CID,
    CNTRY
)
SELECT 
	CASE 
		WHEN CID LIKE '%-%' THEN REPLACE(CID, '-', '')
        ELSE CID
    END CID, -- Formating CID
	CNTRY
FROM bronze.erp_LOCA101;

-- ************************************************************************
-- Loading data into silver.,epr_PX_CAT_G1V2
-- bronze.epr_PX_CAT_G1V2.

TRUNCATE TABLE silver.epr_PX_CAT_G1V2;
INSERT INTO silver.epr_PX_CAT_G1V2(
	ID,
    CAT,
    SUBCAT,
    MAINTENANCE
)
SELECT 
	CASE 
		WHEN ID LIKE '%-%' THEN REPLACE(ID, '-', '_')
        ELSE ID
    END ID, -- Formating ID
	CAT,
	SUBCAT,
	MAINTENANCE
FROM bronze.epr_PX_CAT_G1V2
