/*=====================================================================================
This script creates and alters the STORED PROCEDURE that loads and transforms all data 
from the bronze layer tables into the silver layer tables.
Whenever we want to upload new data, we just need to write'EXEC silver.load_larviva'.

I had a lot of trouble because of the CTEs used in the ALF table, but all I had to do 
was to add a ; before the WITH clause!
=====================================================================================*/

ALTER   PROCEDURE [silver].[load_larviva] AS
BEGIN 
	DECLARE @start_time DATETIME, @end_time DATETIME, @silver_start_time DATETIME, @silver_end_time DATETIME; -- this determines the type of data in each variable

	BEGIN TRY 
		SET @silver_start_time = GETDATE();
		PRINT '
		
		';
		PRINT '======================';
		PRINT 'Loading Silver Layer';
		PRINT '======================'

/*============================================
				ALF SILVER TABLE
============================================*/

		SET @start_time = GETDATE(); 
		PRINT '>> Truncating table: silver.alf_master_table';
		TRUNCATE TABLE silver.alf_master_table; 

		PRINT '>> Inserting data into: silver.alf_master_table'

		;WITH CTE_pivoted_alf_qnty_pk AS( 
										SELECT
											CONCAT(feeding_date,feeding_time,tank_from_qnt) AS alf_id,
											*
										FROM(
												SELECT
													feeding_date,
													feeding_time,
													SUBSTRING(TRIM(tank),5,len(tank)) AS tank_from_qnt,
													quantity
												FROM bronze.alf_master_table
												UNPIVOT (
														quantity FOR tank in (qnty1, qnty2, qnty3, qnty4, qnty5, qnty6, qnty7, qnty8, qnty9, qnty10, qnty11, qnty12, qnty13, qnty14, qnty15, qnty16, qnty17, qnty18, qnty19, qnty20, qnty21, qnty22, qnty23, qnty24, qnty25, qnty26, qnty27, qnty28)
															) AS t 
											) AS a) --this CTE pivots the tanks and type of artemia from columns into rows

		, CTE_pivoted_alf_type_pk AS(
									SELECT
										CONCAT(feeding_date,feeding_time,tank_from_type) AS alf_id,
										*
									FROM(
										SELECT
											feeding_date,
											feeding_time,
											SUBSTRING(TRIM(tank),5,len(tank)) AS tank_from_type,
											type	
										FROM bronze.alf_master_table
										UNPIVOT (
											type FOR tank in (type1, type2, type3, type4, type5, type6, type7, type8, type9, type10, type11, type12, type13, type14, type15, type16, type17, type18, type19, type20, type21, type22, type23, type24, type25, type26, type27, type28)
												) AS t
										) AS b) -- this CTE pivots the tanks and amount of artemia from columns into rows

		, CTE_alf_master_pivot AS(
									SELECT
										tpk.feeding_date,
										tpk.feeding_time,
										tpk.tank_from_type,
										tpk.type,
										qpk.quantity
									FROM CTE_pivoted_alf_type_pk AS tpk
									LEFT JOIN CTE_pivoted_alf_qnty_pk AS qpk
									ON tpk.alf_id = qpk.alf_id 
								 ) -- this CTE connects the amount and types of artemia so that we have one table with all the info

		INSERT INTO silver.alf_master_table (
			pk,
			feeding_date,
			feeding_time,
			tank,
			life_feed_type,
			quantity_per_dose)

		SELECT
			CONCAT(feeding_date,tank_from_type) AS pk,
			feeding_date,
			feeding_time,
			tank_from_type,
			CASE
				 WHEN type LIKE '%A1%' THEN 'EG'
				 WHEN type LIKE '%A0%' THEN 'AF'
				 WHEN type IS NULL THEN 'NO ARTEMIA'
				 WHEN type LIKE '%ROTI%' THEN 'ROT'
				 WHEN type LIKE '%ALG%' THEN 'ALGAE'
				 ELSE 'EG' -- this make sure that we only have EG and AF as artemia types. The reason why the default is EG is bc in a trial with different multigains, we called them names without A1, so the system is not able to identify it as EG
			END artemia_type,
			quantity
		FROM CTE_alf_master_pivot
		WHERE quantity IS NOT NULL
		ORDER BY feeding_date,tank_from_type

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';

/*============================================
		  FINAL SAMPLING SILVER TABLE
============================================*/

		SET @start_time = GETDATE(); 
		PRINT '>> Truncating table: silver.final_sampling_master_table';
		TRUNCATE TABLE silver.final_sampling_master_table; 

		PRINT '>> Inserting data into: silver.final_sampling_master_table'
		
		INSERT INTO silver.final_sampling_master_table(
			pk ,
			final_date,
			tank,
			pooled_weight_1_g,
			pooled_number_1,
			pooled_weight_2_g,
			pooled_number_2,
			pooled_weight_3_g,
			pooled_number_3,
			pooled_weight_4_g,
			pooled_number_4,
			killed_biomass_g,
			transferred_biomass_g,
			initial_larvae,
			ww_w_moist_g,
			ww_wo_moist_g,
			pooled_transferred_weight_1_g,
			pooled_transferred_number_1,
			pooled_transferred_weight_2_g,
			pooled_transferred_number_2,
			pooled_transferred_weight_3_g,
			pooled_transferred_number_3,
			pooled_transferred_weight_4_g,
			pooled_transferred_number_4)

		SELECT
			CONCAT(final_date,tank) AS pk,
			final_date,
			tank,
			fweight1 AS pooled_weight_1_g,
			number1 AS pooled_number_1,
			fweight2 AS pooled_weight_2_g,
			number2 AS pooled_number_2,
			fweight3 AS pooled_weight_3_g,
			number3 AS pooled_number_3,
			fweight4 AS pooled_weight_4_g,
			number4 AS pooled_number_4,
			killed_biomass AS killed_biomass_g,
			transferred_biomass AS transferred_biomass_g,
			initial_larvae,
			ww_w_moist AS wetweight_w_moist_g,
			ww_wo_moist AS wetweight_wout_moist_g,
			rweight1 AS pooled_transferred_weight_1_g,
			rnumber1 AS pooled_transferred_number_1,
			rweight2 AS pooled_transferred_weight_2_g,
			rnumber2 AS pooled_transferred_number_2,
			rweight3 AS pooled_transferred_weight_3_g,
			rnumber3 AS pooled_transferred_number_3,
			rweight4 AS pooled_transferred_weight_4_g,
			rnumber4 AS pooled_transferred_number_4
		FROM bronze.final_sampling_master_table

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';
/*============================================
				GC SILVER TABLE
============================================*/

		SET @start_time = GETDATE();
		PRINT '>> Truncating table: silver.gc_master_table';
		TRUNCATE TABLE silver.gc_master_table;

		PRINT '>> Inserting data into: silver.gc_master_table'

		INSERT INTO silver.gc_master_table (
			pk,
			gc_date,
			tank,
			larvae,
			rot,
			art,
			md,
			sbi,
			blf,
			leftovers)

		SELECT 
			CONCAT(gc_date,tank) AS pk,
			gc_date,
			tank,
			larvae,
			CASE WHEN rot IS NULL THEN 0
				 ELSE rot
			END rot,
			CASE WHEN art IS NULL THEN 0
				 ELSE art
			END art,
			CASE WHEN md IS NULL THEN 0
				 ELSE md
			END md,
			CASE WHEN sbi = 'NO' THEN 0
				 WHEN sbi = 'YES' THEN 1
				 ELSE sbi -- this is done so that it is easier afterwards to do the calculations of SBI%
			END sbi,
			CASE WHEN blf = 'YES' THEN 'BEFORE LF'
				 WHEN blf = 'NO' THEN 'AFTER LF'
				 ELSE blf -- this is done to normalise the data. The old ALF system used YES and NO instead of BEFORE LF and AFTER LF 
			END blf,
			leftovers
		FROM bronze.gc_master_table
		WHERE rot IS NOT NULL OR art IS NOT NULL OR md IS NOT NULL -- The gc file always had 50 rows of larvae, so here we are removing the rows without larvae, i.e, 0 rots, 0 art and 0 md

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';
/*============================================
				LENGTH SILVER TABLE
============================================*/

		SET @start_time = GETDATE();
		PRINT '>> Truncating table: silver.length_master_table';
		TRUNCATE TABLE silver.length_master_table;

		PRINT '>> Inserting data into: silver.length_master_table'

		INSERT INTO silver.length_master_table(
			pk,
			sampling_date,
			tank,
			larvae_length)

		SELECT 
			CONCAT(sampling_date, tank) AS pk,
			sampling_date,
			tank,
			larvae_length
		FROM bronze.length_master_table

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';

/*============================================
				MAX SILVER TABLE
============================================*/

		SET @start_time = GETDATE();
		PRINT '>> Truncating table: silver.max_master_table';
		TRUNCATE TABLE silver.max_master_table;

		PRINT '>> Inserting data into: silver.max_master_table'

		INSERT INTO silver.max_master_table(
			pk,
			feeding_date,
			tank,
			desired_feed,
			extra_amount,
			remaining,
			fed_by_hand)

		SELECT 	
			CONCAT(feeding_date, SUBSTRING(TRIM(tank),3,len(tank))) AS pk,
			feeding_date,
			SUBSTRING(TRIM(tank),3,len(tank)) AS tank, -- the tank names in the MAX file are T1 instead of just 1, and so on, so we need to trim the name of the tank
			CASE WHEN desired_feed IS NULL THEN 0
				 ELSE desired_feed
				 END desired_feed,
			CASE WHEN extra_amount IS NULL THEN 0
				 ELSE extra_amount
				 END extra_amount,
			CASE WHEN remaining IS NULL THEN 0
				 ELSE remaining
				 END remaining,
			CASE WHEN fed_by_hand IS NULL THEN 0
				 ELSE fed_by_hand
				 END fed_by_hand
		FROM bronze.max_master_table
		WHERE on_off = 'ON' AND desired_feed IS NOT NULL AND desired_feed != 0 -- this eliminates the tanks that were not in use

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';

/*============================================
		   MORTALITIES SILVER TABLE
============================================*/
	
		SET @start_time = GETDATE();
		PRINT '>> Truncating table: silver.morts_som_master_table';
		TRUNCATE TABLE silver.morts_master_table;

		PRINT '>> Inserting data into: silver.morts_som_master_table'
		INSERT INTO silver.morts_master_table(
			pk,
			morts_date,
			tank,
			deads,
			alive,
			sampled)

		SELECT
			CONCAT(morts_date,tank) AS pk,
			morts_date,
			tank,
			CASE WHEN deads IS NULL THEN 0
				 ELSE deads
			END deads,
			CASE WHEN alive IS NULL THEN 0
				 ELSE alive
			END alive,
			CASE WHEN sampled IS NULL THEN 0
				 ELSE sampled
			END sampled
		FROM bronze.morts_som_master_table

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';

		
/*============================================
		     SOM SILVER TABLE
============================================*/

		SET @start_time = GETDATE();
		PRINT '>> Truncating table: silver.som_master_table';
		TRUNCATE TABLE silver.som_master_table;

		PRINT '>> Inserting data into: silver.som_master_table'
		INSERT INTO silver.som_master_table(
			pk,
			som_date,
			tank,
			faeces_percentage,
			time1,
			dph1,
			time2,
			dph2,
			time3,
			dph3,
			time4,
			dph4)

		SELECT
			CONCAT(morts_date,tank) AS pk,
			morts_date,
			tank,
			(faeces_percentage * 100) AS faeces_percentage,
			time1,
			dph1,
			time2,
			dph2,
			time3,
			dph3,
			time4,
			dph4
		FROM bronze.morts_som_master_table

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';

/*============================================
			PRIMARY KEY SILVER TABLE
============================================*/

		SET @start_time = GETDATE();
		PRINT '>> Truncating table: silver.primary_key_master_table';
		TRUNCATE TABLE silver.primary_key_master_table;

		PRINT '>> Inserting data into: silver.primary_key_master_table'
		INSERT INTO silver.primary_key_master_table(
			pk,
			trial_date,
			tank,
			dph,
			treatment,
			trial_alias,
			project_code)

		SELECT
			CONCAT(trial_date, tank) AS pk,
			trial_date,
			tank,
			dph,
			treatment,
			trial_code,
			project_code
		FROM bronze.primary_key_master_table

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';

/*============================================
				WEIGHT SILVER TABLE
============================================*/

		SET @start_time = GETDATE();
		PRINT '>> Truncating table: silver.weight_master_table';
		TRUNCATE TABLE silver.weight_master_table;

		PRINT '>> Inserting data into: silver.weight_master_table'
		INSERT INTO silver.weight_master_table(
			pk,
			sampling_date,
			tank,
			empty_tray,
			number_of_larvae,
			tray_with_larvae,
			pooled_wet_weight)

		SELECT
			CONCAT(sampling_date,tank) AS pk,
			sampling_date,
			tank,
			empty_tray,
			number_of_larvae,
			tray_with_larvae,
			pooled_wet_weight
		FROM bronze.weight_master_table
		WHERE empty_tray IS NOT NULL AND tray_with_larvae IS NOT NULL -- in some trials we miss the empty_tray or tray_with_larvae values. This gets rid of those rows

		SET @end_time = GETDATE();
		PRINT 'Load duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR)+' seconds';
		PRINT '
		';

-----------SILVER LAYER LOADING END ----------------------

	SET @silver_end_time = GETDATE();
		PRINT '=======================================================';
		PRINT 'Total Silver layer loading time :'+ CAST(DATEDIFF(second, @silver_start_time, @silver_end_time) AS NVARCHAR)+' seconds';
		PRINT '=======================================================';
		PRINT '
		';

	END TRY
	BEGIN CATCH -- this part will only run if SQL failed to execute the previous TRY
		PRINT '!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!';
		PRINT 'ERROR OCCURED DURING LOADING SILVER LAYER';
		PRINT '!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!';
		PRINT 'ERROR MESSAGE:' + ERROR_MESSAGE();
		PRINT 'ERROR NUMBER :' + CAST(ERROR_NUMBER() AS NVARCHAR);
	END CATCH
END
