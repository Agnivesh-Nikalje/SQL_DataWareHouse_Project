/*
=============================================
Bronze Layer : Table Creation
=============================================
Purpose : 
	Creates fresh and essential tables to load data into form the source.
    This script checks for the existance of tables like
		.)crm_cust_info
        .)crm_prd_info
        .)crm_sales_details
        .)epr_PX_CAT_G1V
        .)erp_CUST_AZ12
        .)erp_LOCA101
	in bronze database, if exists it will drop them and create's new table for the project.

Warining :
	Execution of this script will result in deletion of existing tables in bronze database.
*/


USE bronze;

DROP TABLE IF EXISTS bronze.crm_cust_info;
CREATE TABLE bronze.crm_cust_info (
	cst_id INT,
    cst_key VARCHAR(50),
    cst_firstname VARCHAR(50),
    cst_lastname VARCHAR(50),
    cst_marital_status CHAR(1),
    cst_gender CHAR(1),
    cst_create_date DATE
);

DROP TABLE IF EXISTS bronze.crm_prd_info;
CREATE TABLE bronze.crm_prd_info(
	prd_id INT,
    prd_key VARCHAR(50),
    prd_nm VARCHAR(50),
    prd_cost INT,
    prd_line CHAR(1),
    prd_start_dt DATE,
    prd_end_dt DATE
);

DROP TABLE IF EXISTS bronze.crm_sales_details;
CREATE TABLE bronze.crm_sales_details(
	sls_ord_num VARCHAR(50),
    sls_prd_key VARCHAR(50),
    sls_cust_id INT,
    sls_order_dt INT,
    sls_ship_dt INT,
    sls_due_dt INT,
    sls_slaes INT,
    sls_quantity INT,
    sls_price INT
);

DROP TABLE IF EXISTS bronze.erp_CUST_AZ12;
CREATE TABLE bronze.erp_CUST_AZ12(
	CID VARCHAR(50),
    BDATE DATE,
    GEN CHAR(1)
);

DROP TABLE IF EXISTS bronze.erp_LOCA101;
CREATE TABLE bronze.erp_LOCA101(
	CID VARCHAR(50),
    CNTRY VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.epr_PX_CAT_G1V2;
CREATE TABLE bronze.epr_PX_CAT_G1V2(
	ID VARCHAR(10),
    CAT VARCHAR(50),
    SUBCAT VARCHAR(50),
    MAINTENANCE VARCHAR(3)
);
