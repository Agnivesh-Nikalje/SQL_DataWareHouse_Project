/*
=============================================
Bronze Layer : Data Loading 
=============================================
Purpose : 
	This script is responsible for loading data from the source files into the tables.
    It will truncate all data from the existing table and load new data into it. 
    As well it locks the respective table for users until the data is refreshed.
    
Warning : 
	Execution of this script will result in deletion of all the existing data form the table and loading of new data.
    
*/


USE bronze;

-- =============================================
	
LOCK TABLES bronze.crm_cust_info WRITE;
TRUNCATE TABLE bronze.crm_cust_info; 
	
LOAD DATA LOCAL INFILE '/Users/agnivesh/Desktop/SQL/DataWarehouse/sql-data-warehouse-project-main/01_datasets/source_crm/cust_info.csv'
INTO TABLE crm_cust_info
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

UNLOCK TABLES;

-- =============================================

LOCK TABLES bronze.crm_prd_info WRITE;
TRUNCATE TABLE bronze.crm_prd_info;

LOAD DATA LOCAL INFILE '/Users/agnivesh/Desktop/SQL/DataWarehouse/sql-data-warehouse-project-main/01_datasets/source_crm/prd_info.csv'
INTO TABLE bronze.crm_prd_info
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r'
IGNORE 1 ROWS;

UNLOCK TABLES;

-- =============================================

LOCK TABLES bronze.crm_sales_details WRITE;
TRUNCATE TABLE bronze.crm_sales_details;

LOAD DATA LOCAL INFILE '/Users/agnivesh/Desktop/SQL/DataWarehouse/sql-data-warehouse-project-main/01_datasets/source_crm/sales_details.csv'
INTO TABLE bronze.crm_sales_details
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r'
IGNORE 1 ROWS;

UNLOCK TABLES;

-- =============================================

LOCK TABLES bronze.epr_PX_CAT_G1V2 WRITE; 
TRUNCATE TABLE bronze.epr_PX_CAT_G1V2;

LOAD DATA LOCAL INFILE '/Users/agnivesh/Desktop/SQL/DataWarehouse/sql-data-warehouse-project-main/01_datasets/source_erp/PX_CAT_G1V2.csv'
INTO TABLE bronze.epr_PX_CAT_G1V2
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r'
IGNORE 1 ROWS;

UNLOCK TABLES;

-- =============================================

LOCK TABLES bronze.erp_CUST_AZ12 WRITE; 
TRUNCATE TABLE bronze.erp_CUST_AZ12;

LOAD DATA LOCAL INFILE '/Users/agnivesh/Desktop/SQL/DataWarehouse/sql-data-warehouse-project-main/01_datasets/source_erp/CUST_AZ12.csv'
INTO TABLE bronze.erp_CUST_AZ12
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r'
IGNORE 1 ROWS; 

UNLOCK TABLES;

-- =============================================

LOCK TABLES bronze.erp_LOCA101 WRITE;
TRUNCATE TABLE bronze.erp_LOCA101; 

LOAD DATA LOCAL INFILE '/Users/agnivesh/Desktop/SQL/DataWarehouse/sql-data-warehouse-project-main/01_datasets/source_erp/LOC_A101.csv'
INTO TABLE bronze.erp_LOCA101
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r'
IGNORE 1 ROWS;
UNLOCK TABLES;
