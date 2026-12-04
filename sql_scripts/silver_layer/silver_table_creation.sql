/*
============================================================================================================
This query is used to create the tables in the silver layer. Some data transformation has been done from
the bronze layer to the silver layer, and some columns have been removed. I chose to upload as much information
as possible to the bronze player even if we don't use it. Then it is already in the database and in the future
we can use it if we see fit
============================================================================================================
*/



/*
ALF MASTER SILVER TABLE CREATION
	This table suffered major transformations from the bronze layer to the silver layer
as all tanks had to be converted into rows instead of columns 
*/
DROP TABLE silver.alf_master_table
CREATE TABLE silver.alf_master_table
	(
	pk VARCHAR(50),
	feeding_date DATE,
	feeding_time TIME,
	tank VARCHAR(50),
	life_feed_type VARCHAR(50),
	quantity_per_dose DECIMAL(25,3)
	)

GO

/*
FINAL SAMPLING MASTER TABLE CREATION
*/
DROP TABLE silver.final_sampling_master_table
CREATE TABLE silver.final_sampling_master_table(
	pk VARCHAR(50),
	final_date DATE,
	tank INT,
	pooled_weight_1_g DECIMAL(10,3),
	pooled_number_1 INT,
	pooled_weight_2_g DECIMAL(10,3),
	pooled_number_2 INT,
	pooled_weight_3_g DECIMAL(10,3),
	pooled_number_3 INT,
	pooled_weight_4_g DECIMAL(10,3),
	pooled_number_4 INT,
	killed_biomass_g DECIMAL(10,3),
	transferred_biomass_g DECIMAL(10,3),
	initial_larvae DECIMAL(10,3),
	ww_w_moist_g DECIMAL(10,3),
	ww_wo_moist_g DECIMAL(10,3),
	pooled_transferred_weight_1_g DECIMAL(10,3),
	pooled_transferred_number_1 INT,
	pooled_transferred_weight_2_g DECIMAL(10,3),
	pooled_transferred_number_2 INT,
	pooled_transferred_weight_3_g DECIMAL(10,3),
	pooled_transferred_number_3 INT,
	pooled_transferred_weight_4_g DECIMAL(10,3),
	pooled_transferred_number_4 INT
		)

GO


/*
GC MASTER TABLE CREATION
*/
DROP TABLE silver.gc_master_table
CREATE TABLE silver.gc_master_table
	(
	pk VARCHAR(50),
	gc_date DATE,
	tank INT,
	larvae INT,
	rot INT,
	art INT,
	md INT,
	sbi INT,
	blf VARCHAR(50),
	leftovers INT
	)

GO


/*
LENGTH MASTER TABLE CREATION
*/
DROP TABLE silver.length_master_table
CREATE TABLE silver.length_master_table
	(
	pk VARCHAR(50),
	sampling_date DATE,
	tank VARCHAR(50),
	larvae_length DECIMAL(6,3)
	)

GO


/*
WEIGTH MASTER TABLE CREATION
*/
DROP TABLE silver.weight_master_table
CREATE TABLE silver.weight_master_table
	(
	pk VARCHAR(50),
	sampling_date DATE,
	tank VARCHAR(50),
	empty_tray DECIMAL(6,4),
	number_of_larvae INT,
	tray_with_larvae DECIMAL(6,4),
	pooled_wet_weight DECIMAL(6,4)
	)

GO


/*
MAX MASTER TABLE CREATION
*/
DROP TABLE silver.max_master_table
CREATE TABLE silver.max_master_table
	(
	pk VARCHAR(50),
	feeding_date DATE,
	tank VARCHAR(50),
	desired_feed  DECIMAL(6,3),
	extra_amount  DECIMAL(6,3),
	remaining  DECIMAL(6,3),
	fed_by_hand  DECIMAL(6,3)
	)
GO


/*
MORTALITIES AND SHIT-O-METER MASTER TABLES CREATION
*/
DROP TABLE silver.morts_master_table
CREATE TABLE silver.morts_master_table
	(
	pk VARCHAR(50),
	morts_date DATE,
	tank INT,
	deads INT,
	alive INT,
	sampled INT
	)

GO

DROP TABLE silver.som_master_table
CREATE TABLE silver.som_master_table
	(
	pk VARCHAR(50),
	som_date DATE,
	tank INT,
	faeces_percentage DECIMAL (6,3),
	time1 TIME,
	dph1 INT,
	time2 TIME,
	dph2 INT,
	time3 TIME,
	dph3 INT,
	time4 TIME,
	dph4 INT
	)
GO


/*
PRIMARY KEY MASTER TABLE CREATION
*/

DROP TABLE silver.primary_key_master_table
CREATE TABLE silver.primary_key_master_table
	(
	pk VARCHAR(50),
	trial_date DATE,
	tank VARCHAR(50),
	dph INT,
	treatment VARCHAR(50),
	trial_alias VARCHAR(50),
	project_code VARCHAR(50)
	)
