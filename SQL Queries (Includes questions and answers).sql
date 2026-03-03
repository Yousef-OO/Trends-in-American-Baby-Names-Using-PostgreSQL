/* List the overall top five names in alphabetical order and find out if each name is "Classic" or "Trendy." ((the name is considered "Classic" if it appears in 50 or more years, and "Trendy" otherwise) */


SELECT
	first_name,
	SUM(num) AS sum,
	CASE 	
		WHEN COUNT(year) >= 50 THEN 'Classic'
		ELSE 'Trendy'
	END AS popularity_type
FROM baby_names
GROUP BY first_name
ORDER BY first_name
LIMIT 5;


-----------------------------------------------------------------

-- What were the top 20 male names overall, and how did the name Paul rank?


SELECT
    RANK() OVER(ORDER BY sum DESC) AS name_rank,
    first_name,
    sum
FROM (
    SELECT
        first_name,
        COUNT(first_name) AS sum
    FROM baby_names
    WHERE sex = 'M'
    GROUP BY first_name
    ORDER BY COUNT(first_name) DESC
    LIMIT 20
) AS top_names;

-- the name 'Paul' has been ranked the 13th popular name in the united states 



-----------------------------------------------------------------

-- Which female names appeared in both 1920 and 2020?


SELECT
	first_name,
	COUNT(first_name) AS total_occurrences
FROM baby_names
WHERE sex = 'F' AND year IN (1920, 2020)
GROUP BY first_name
HAVING COUNT(first_name) > 1;


