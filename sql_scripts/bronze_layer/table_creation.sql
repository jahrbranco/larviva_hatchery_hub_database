/*
============================================================================================================
This were the queries used to create the bronze layer tables. This can be executed as one big query.

To make it faster to create the column names, open the csv file with the notepad and copy the first row
which has the column names used in the excel file.

It is also useful to open the files in excel to see what type of data is in each column.

The notepad is also very useful to replace ";" with "," or even to replace it with " INT," which was very
handy when creating the MAX table.
============================================================================================================
*/



/*
ALF MASTER TABLE CREATION
Some column names had to be change as to not have the same name as some function in SQL.
For example the column "date" had to be changed to "feeding_date"
*/
CREATE TABLE bronze.alf_master_table
	(
	feeding_date DATE,
	pc_date DATE,
	feeding_time TIME,
	mode VARCHAR(50),
	type1 VARCHAR(50),
	qnty1 INT,
	type2 VARCHAR(50),
	qnty2 INT,
	type3 VARCHAR(50),
	qnty3 INT,
	type4 VARCHAR(50),
	qnty4 INT,
	type5 VARCHAR(50),
	qnty5 INT,
	type6 VARCHAR(50),
	qnty6 INT,
	type7 VARCHAR(50),
	qnty7 INT,
	type8 VARCHAR(50),
	qnty8 INT,
	type9 VARCHAR(50),
	qnty9 INT,
	type10 VARCHAR(50),
	qnty10 INT,
	type11 VARCHAR(50),
	qnty11 INT,
	type12 VARCHAR(50),
	qnty12 INT,
	type13 VARCHAR(50),
	qnty13 INT,
	type14 VARCHAR(50),
	qnty14 INT,
	type15 VARCHAR(50),
	qnty15 INT,
	type16 VARCHAR(50),
	qnty16 INT,	
	type17 VARCHAR(50),
	qnty17 INT,
	type18 VARCHAR(50),
	qnty18 INT,
	type19 VARCHAR(50),
	qnty19 INT,
	type20 VARCHAR(50),
	qnty20 INT,
	type21 VARCHAR(50),
	qnty21 INT,
	type22 VARCHAR(50),
	qnty22 INT,
	type23 VARCHAR(50),
	qnty23 INT,
	type24 VARCHAR(50),
	qnty24 INT,
	type25 VARCHAR(50),
	qnty25 INT,
	type26 VARCHAR(50),
	qnty26 INT,
	type27 VARCHAR(50),
	qnty27 INT,
	type28 VARCHAR(50),
	qnty28 INT
	)

GO


/*
GC MASTER TABLE CREATION

Once again, some column names had to be changed
*/

CREATE TABLE bronze.gc_master_table
	(
	gc_date DATE,
	gc_time TIME,
	tank INT,
	larvae INT,
	rot INT,
	art INT,
	md INT,
	sbi VARCHAR(50),
	blf VARCHAR(50),
	leftovers INT
	)

GO


/*
LENGTH MASTER TABLE CREATION

Once again, some column names had to be changed
*/

CREATE TABLE bronze.length_master_table
	(
	sampling_date DATE,
	tank INT,
	larvae_length INT
	)

GO


/*
WEIGTH MASTER TABLE CREATION

Once again, some column names had to be changed
*/

CREATE TABLE bronze.weight_master_table
	(
	sampling_date DATE,
	tank INT,
	empty_tray INT,
	number_of_larvae INT,
	tray_with_larvae INT,
	pooled_wet_weight INT
	)

GO


/*
MAX MASTER TABLE CREATION

Once again, some column names had to be changed
*/

CREATE TABLE bronze.max_master_table
	(feeding_date DATE,
	on_off VARCHAR(50),
	tank INT,
	h9  INT,
	h10  INT,
	h11  INT,
	h12  INT,
	h13  INT,
	h14  INT,
	h15  INT,
	h16  INT,
	h17  INT,
	h18  INT,
	h19  INT,
	h20  INT,
	h21  INT,
	h22  INT,
	h23  INT,
	h0  INT,
	h1  INT,
	h2  INT,
	h3  INT,
	h4  INT,
	h5  INT,
	h6  INT,
	h7  INT,
	h8  INT,
	desired_feed  INT,
	extra_amount  INT,
	remaining  INT,
	fed_by_hand  INT,
	feed_type  VARCHAR(50),
	size1  VARCHAR(50),
	size2  VARCHAR(50),
	percentage_1  INT,
	percentage_2  INT,
	mg_per_shot_corrected  INT,
	F9  INT,
	F10  INT,
	F11  INT,
	F12  INT,
	F13  INT,
	F14  INT,
	F15  INT,
	F16  INT,
	F17  INT,
	F18  INT,
	F19  INT,
	F20  INT,
	F21  INT,
	F22  INT,
	F23  INT,
	F0  INT,
	F1  INT,
	F2  INT,
	F3  INT,
	F4  INT,
	F5  INT,
	F6  INT,
	F7  INT,
	F8 INT
	)

GO


/*
MORTALITIES AND SHIT-O-METER MASTER TABLE CREATION

Once again, some column names had to be changed
*/

CREATE TABLE bronze.morts_som_master_table
	(
	morts_date DATE,
	tank INT,
	deads INT,
	alive INT,
	sampled INT,
	faeces_percentage INT,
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

Once again, some column names had to be changed
*/

CREATE TABLE bronze.primary_key_master_table
	(
	trial_date VARCHAR(50), -- had to change this to varchar as I was getting an error when trying to load the dates, we can tranform it into a date in the silver layer
	tank INT,
	dph INT,
	treatment VARCHAR(50),
	trial_code VARCHAR(50),
	project_code VARCHAR(50)
	)
