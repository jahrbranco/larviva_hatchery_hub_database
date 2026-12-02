/*=====================================================================================
This script creates the STORED PROCEDURE that loads all data into the respective tables.
Whenever we want to upload new data, we just need to write'EXEC bronze.load_larviva'.

It is important that the csv files used follow these rules:
-Have american date format
-Dots '.' instead of commas ',' to separate the decimals
-In columns that have time, the hours, minutes and seconds need to be separated by ':'
-There should be no excel errors in the cells
=====================================================================================*/

CREATE OR ALTER PROCEDURE bronze.load_larviva AS
BEGIN

	DECLARE @start_time DATETIME, @end_time DATETIME, @bronze_start_time DATETIME, @bronze_end_time DATETIME; -- this determines the type of data in each variable

	BEGIN TRY -- This is done to try and see if there are any errors in the code
		SET @bronze_start_time = GETDATE();
		PRINT '======================';
		PRINT 'Loading Bronze Layer';
		PRINT '======================'


---------ALF KEY TABLE---------
	SET @start_time = GETDATE(); --this step and lines 37 and 38 are just to calculate the duration of each loading and see where we might have a bottleneck
	PRINT '>> Truncating table: bronze.alf_master_table';
	TRUNCATE TABLE bronze.alf_master_table; -- this deletes all existing data in the table

	PRINT '>> Inserting data into: bronze.alf_master_table'
	BULK INSERT bronze.alf_master_table
	FROM 'C:\Users\joabr\OneDrive - Biomar Group A S\Skrivebord\Unit M Data Warehouse\TRIALS DATA\MASTER_TABLES\csv_files\alf_master_table.csv'
	WITH (
		FIRSTROW = 2, -- this tells SQL that the data starts on the second row of the csv file
		FIELDTERMINATOR = ',', --this tells SQL that the data is seperated by commas
		TABLOCK -- this is purely for performance, as it locks the csv file while it is being loaded to the table
		);

	SET @end_time = GETDATE();
	PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
	PRINT '
		';

---------GC TABLE---------
	SET @start_time = GETDATE();
	PRINT '>> Truncating table: bronze.gc_master_table';
	TRUNCATE TABLE bronze.gc_master_table;

	PRINT '>> Inserting data into: bronze.gc_master_table'
	BULK INSERT bronze.gc_master_table
	FROM 'C:\Users\joabr\OneDrive - Biomar Group A S\Skrivebord\Unit M Data Warehouse\TRIALS DATA\MASTER_TABLES\csv_files\gc_master_table.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

	SET @end_time = GETDATE();
	PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
	PRINT '
		';

---------LENGTH TABLE---------
	SET @start_time = GETDATE();
	PRINT '>> Truncating table: bronze.length_master_table';
	TRUNCATE TABLE bronze.length_master_table;

	PRINT '>> Inserting data into: bronze.length_master_table'
	BULK INSERT bronze.length_master_table
	FROM 'C:\Users\joabr\OneDrive - Biomar Group A S\Skrivebord\Unit M Data Warehouse\TRIALS DATA\MASTER_TABLES\csv_files\length_master_table.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

	SET @end_time = GETDATE();
	PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
	PRINT '
		';

---------MAX TABLE---------
	SET @start_time = GETDATE();
	PRINT '>> Truncating table: bronze.max_master_table';
	TRUNCATE TABLE bronze.max_master_table;

	PRINT '>> Inserting data into: bronze.max_master_table'
	BULK INSERT bronze.max_master_table
	FROM 'C:\Users\joabr\OneDrive - Biomar Group A S\Skrivebord\Unit M Data Warehouse\TRIALS DATA\MASTER_TABLES\csv_files\max_master_table.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

	SET @end_time = GETDATE();
	PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
	PRINT '
		';

---------MORTALITIES AND SOM TABLE---------
	SET @start_time = GETDATE();
	PRINT '>> Truncating table: bronze.morts_som_master_table';
	TRUNCATE TABLE bronze.morts_som_master_table;

	PRINT '>> Inserting data into: bronze.morts_som_master_table'
	BULK INSERT bronze.morts_som_master_table
	FROM 'C:\Users\joabr\OneDrive - Biomar Group A S\Skrivebord\Unit M Data Warehouse\TRIALS DATA\MASTER_TABLES\csv_files\morts_som_master_table.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

	SET @end_time = GETDATE();
	PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
	PRINT '
		';

---------PRIMARY KEY TABLE---------
	SET @start_time = GETDATE();
	PRINT '>> Truncating table: bronze.primary_key_master_table';
	TRUNCATE TABLE bronze.primary_key_master_table; -- this deletes all the data in the table and makes it faster to upload

	PRINT '>> Inserting data into: bronze.primary_key_master_table'
	BULK INSERT bronze.primary_key_master_table
	FROM 'C:\Users\joabr\OneDrive - Biomar Group A S\Skrivebord\Unit M Data Warehouse\TRIALS DATA\MASTER_TABLES\csv_files\primary_key_master_table.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK -- this is purely for performance, as it locks the csv file while it is being loaded to the table
		);

	SET @end_time = GETDATE();
	PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
	PRINT '
		';

---------WEIGHT TABLE---------
	SET @start_time = GETDATE();
	PRINT '>> Truncating table: bronze.weight_master_table';
	TRUNCATE TABLE bronze.weight_master_table;

	PRINT '>> Inserting data into: bronze.weight_master_table'
	BULK INSERT bronze.weight_master_table
	FROM 'C:\Users\joabr\OneDrive - Biomar Group A S\Skrivebord\Unit M Data Warehouse\TRIALS DATA\MASTER_TABLES\csv_files\weight_master_table.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
		);

	SET @end_time = GETDATE();
	PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
	PRINT '
		';

-----------BRONZE LAYER LOADING END ----------------------
	SET @bronze_end_time = GETDATE();
		PRINT '=======================================================';
		PRINT 'Total Bronze layer loading time :'+ CAST(DATEDIFF(second, @bronze_start_time, @bronze_end_time) AS NVARCHAR)+' seconds';
		PRINT '=======================================================';
		PRINT '
		';
	END TRY
	BEGIN CATCH -- this part will only run if SQL failed to execute the previous TRY
		PRINT '!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!';
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
		PRINT '!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!';
		PRINT 'ERROR MESSAGE:' + ERROR_MESSAGE();
		PRINT 'ERROR NUMBER :' + CAST(ERROR_NUMBER() AS NVARCHAR);
	END CATCH
END
