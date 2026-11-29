SELECT 
  state,
  name,
  gender,
  SUM(number) AS total_nacimientos
FROM 
  `bigquery-public-data.usa_names.usa_1910_current`
WHERE 
  year = 2020
GROUP BY 
  state, name, gender
ORDER BY 
  total_nacimientos DESC
LIMIT 10;