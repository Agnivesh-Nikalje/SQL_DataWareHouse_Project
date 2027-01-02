/*
=======================================
Generating required Databases for DataWareHouse.
=======================================
# Purpose:
	This script creates required databases for project. It creates 3 distinct databases named bronze, silver and gold.
	Before creating databases it checks weather the database already exists or not, if exists it drops the database and create a fresh one.

# Warning:
	Running this script will result in deletion of already existing databases of same name.
    Ust this to only create new DataWareHouse.

*/

DROP DATABASE IF EXISTS bronze;
CREATE DATABASE IF NOT EXISTS bronze;

DROP DATABASE IF EXISTS silver;
CREATE DATABASE IF NOT EXISTS silver;

DROP DATABASE IF EXISTS gold;
CREATE DATABASE IF NOT EXISTS gold;
