--1ST STEP: Figure out how many different names we have for the AF and EG

SELECT DISTINCT 
		type1,
		type2,
		type3,
		type4,
		type5,
		type6,
		type7,
		type8,
		type9,
		type10,
		type11,
		type12,
		type13,
		type14,
		type15,
		type16,
		type17,
		type18,
		type19,
		type20,
		type21,
		type22,
		type23,
		type24,
		type25,
		type26,
		type27,
		type28
FROM bronze.alf_master_table

--2ND STEP: change the different codes to AF or EG

SELECT DISTINCT
		type1,
		type2,
		type3,
		type4,
		type5,
		type6,
		type7,
		type8,
		type9,
		type10,
		type11,
		type12,
		type13,
		type14,
		type15,
		type16,
		type17,
		type18,
		type19,
		type20,
		type21,
		type22,
		type23,
		type24,
		type25,
		type26,
		type27,
		type28
FROM (
SELECT
	CASE WHEN type1 LIKE '%A1%' THEN 'EG'
		 WHEN type1 LIKE '%A0%' THEN 'AF'
		 WHEN type1 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type1,
	CASE WHEN type2 LIKE '%A1%' THEN 'EG'
		 WHEN type2 LIKE '%A0%' THEN 'AF'
		 WHEN type2 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type2,
	CASE WHEN type3 LIKE '%A1%' THEN 'EG'
		 WHEN type3 LIKE '%A0%' THEN 'AF'
		 WHEN type3 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type3,
	CASE WHEN type4 LIKE '%A1%' THEN 'EG'
		 WHEN type4 LIKE '%A0%' THEN 'AF'
		 WHEN type4 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type4,
		CASE WHEN type5 LIKE '%A1%' THEN 'EG'
		 WHEN type5 LIKE '%A0%' THEN 'AF'
		 WHEN type5 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type5,
	CASE WHEN type6 LIKE '%A1%' THEN 'EG'
		 WHEN type6 LIKE '%A0%' THEN 'AF'
		 WHEN type6 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type6,
		CASE WHEN type7 LIKE '%A1%' THEN 'EG'
		 WHEN type7 LIKE '%A0%' THEN 'AF'
		 WHEN type7 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type7,
		CASE WHEN type8 LIKE '%A1%' THEN 'EG'
		 WHEN type8 LIKE '%A0%' THEN 'AF'
		 WHEN type8 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type8,
		CASE WHEN type9 LIKE '%A1%' THEN 'EG'
		 WHEN type9 LIKE '%A0%' THEN 'AF'
		 WHEN type9 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type9,
		CASE WHEN type10 LIKE '%A1%' THEN 'EG'
		 WHEN type10 LIKE '%A0%' THEN 'AF'
		 WHEN type10 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type10,
	CASE WHEN type11 LIKE '%A1%' THEN 'EG'
		 WHEN type11 LIKE '%A0%' THEN 'AF'
		 WHEN type11 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type11,
		CASE WHEN type12 LIKE '%A1%' THEN 'EG'
		 WHEN type12 LIKE '%A0%' THEN 'AF'
		 WHEN type12 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type12,
		CASE WHEN type13 LIKE '%A1%' THEN 'EG'
		 WHEN type13 LIKE '%A0%' THEN 'AF'
		 WHEN type13 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type13,
		CASE WHEN type14 LIKE '%A1%' THEN 'EG'
		 WHEN type14 LIKE '%A0%' THEN 'AF'
		 WHEN type14 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type14,
		CASE WHEN type15 LIKE '%A1%' THEN 'EG'
		 WHEN type15 LIKE '%A0%' THEN 'AF'
		 WHEN type15 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type15,
		CASE WHEN type16 LIKE '%A1%' THEN 'EG'
		 WHEN type16 LIKE '%A0%' THEN 'AF'
		 WHEN type16 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type16,
		CASE WHEN type17 LIKE '%A1%' THEN 'EG'
		 WHEN type17 LIKE '%A0%' THEN 'AF'
		 WHEN type17 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type17,
		CASE WHEN type18 LIKE '%A1%' THEN 'EG'
		 WHEN type18 LIKE '%A0%' THEN 'AF'
		 WHEN type18 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type18,
		CASE WHEN type19 LIKE '%A1%' THEN 'EG'
		 WHEN type19 LIKE '%A0%' THEN 'AF'
		 WHEN type19 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type19,
		CASE WHEN type20 LIKE '%A1%' THEN 'EG'
		 WHEN type20 LIKE '%A0%' THEN 'AF'
		 WHEN type20 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type20,
		CASE WHEN type21 LIKE '%A1%' THEN 'EG'
		 WHEN type21 LIKE '%A0%' THEN 'AF'
		 WHEN type21 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type21,
		CASE WHEN type22 LIKE '%A1%' THEN 'EG'
		 WHEN type22 LIKE '%A0%' THEN 'AF'
		 WHEN type22 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type22,
		CASE WHEN type23 LIKE '%A1%' THEN 'EG'
		 WHEN type23 LIKE '%A0%' THEN 'AF'
		 WHEN type23 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type23,
		CASE WHEN type24 LIKE '%A1%' THEN 'EG'
		 WHEN type24 LIKE '%A0%' THEN 'AF'
		 WHEN type24 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type24,
	CASE WHEN type25 LIKE '%A1%' THEN 'EG'
		 WHEN type25 LIKE '%A0%' THEN 'AF'
		 WHEN type25 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type25,
		CASE WHEN type26 LIKE '%A1%' THEN 'EG'
		 WHEN type26 LIKE '%A0%' THEN 'AF'
		 WHEN type26 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type26,
		CASE WHEN type27 LIKE '%A1%' THEN 'EG'
		 WHEN type27 LIKE '%A0%' THEN 'AF'
		 WHEN type27 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type27,
		CASE WHEN type28 LIKE '%A1%' THEN 'EG'
		 WHEN type28 LIKE '%A0%' THEN 'AF'
		 WHEN type28 IS NULL THEN 'NO ARTEMIA'
	ELSE 'EG'
	END type28
FROM bronze.alf_master_table)t
