/*
=============================================
Silver Layer : Table Creation
=============================================
Purpose : 
	Creates fresh and essential tables to load data into form the bronze database.
    This script checks for the existance of tables like
		.)crm_cust_info
        .)crm_prd_info
        .)crm_sales_details
        .)epr_PX_CAT_G1V
        .)erp_CUST_AZ12
        .)erp_LOCA101
	in silver database, if exists it will drop them and create's new table for the project.

Warining :
	Execution of this script will result in deletion of existing tables in silver database.
*/


USE silver;

DROP TABLE IF EXISTS silver.crm_cust_info;
CREATE TABLE silver.crm_cust_info (
	cst_id INT,
    cst_key VARCHAR(50),
    cst_firstname VARCHAR(50),
    cst_lastname VARCHAR(50),
    cst_marital_status CHAR(10),
    cst_gender CHAR(10),
    cst_create_date DATE,
    dwh_create_date TIMESTAMP DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.crm_prd_info;
CREATE TABLE silver.crm_prd_info(
	prd_id INT,
    cat_id VARCHAR(50),
    prd_key VARCHAR(50),
    prd_nm VARCHAR(50),
    prd_cost INT,
    prd_line VARCHAR(15),
    prd_start_dt DATE,
    prd_end_dt DATE,
    dwh_create_date TIMESTAMP DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.crm_sales_details;
CREATE TABLE silver.crm_sales_details(
	sls_ord_num VARCHAR(50),
    sls_prd_key VARCHAR(50),
    sls_cust_id INT,
    sls_order_dt DATE,
    sls_ship_dt DATE,
    sls_due_dt DATE,
    sls_slaes INT,
    sls_quantity INT,
    sls_price INT,
    dwh_create_date TIMESTAMP DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.erp_CUST_AZ12;
CREATE TABLE silver.erp_CUST_AZ12(
	CID VARCHAR(50),
    BDATE DATE,
    GEN VARCHAR(10),
    dwh_create_date TIMESTAMP DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.erp_LOCA101;
CREATE TABLE silver.erp_LOCA101(
	CID VARCHAR(50),
    CNTRY VARCHAR(50),
    dwh_create_date TIMESTAMP DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.epr_PX_CAT_G1V2;
CREATE TABLE silver.epr_PX_CAT_G1V2(
	ID VARCHAR(10),
    CAT VARCHAR(50),
    SUBCAT VARCHAR(50),
    MAINTENANCE VARCHAR(3),
    dwh_create_date TIMESTAMP DEFAULT NOW()
);
