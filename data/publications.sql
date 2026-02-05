SELECT 
  a.au_id AS AUTHOR_ID,
  a.au_lname AS LAST_NAME,
  a.au_fname AS FIRST_NAME,
  t.title AS TITLE,
  p.pub_name AS PUBLISHER
FROM 
  authors AS a
JOIN 
  titleauthor AS ta ON a.au_id = ta.au_id
JOIN 
  titles AS t ON ta.title_id = t.title_id
JOIN 
  publishers AS p ON t.pub_id = p.pub_id;

SELECT 
  a.au_id AS AUTHOR_ID,
  a.au_lname AS LAST_NAME,
  a.au_fname AS FIRST_NAME,
  p.pub_name AS PUBLISHER,
  COUNT(t.title) AS TITLE_COUNT
FROM 
  authors AS a
JOIN 
  titleauthor AS ta ON a.au_id = ta.au_id
JOIN 
  titles AS t ON ta.title_id = t.title_id
JOIN 
  publishers AS p ON t.pub_id = p.pub_id

GROUP BY 
  a.au_id, p.pub_id
ORDER BY 
  a.au_id, TITLE_COUNT DESC;

SELECT 
  a.au_id AS AUTHOR_ID,
  a.au_lname AS LAST_NAME,
  a.au_fname AS FIRST_NAME,
  SUM(t.ytd_sales) AS TOTAL
FROM 
  authors AS a
JOIN 
  titleauthor AS ta ON a.au_id = ta.au_id
JOIN 
  titles AS t ON ta.title_id = t.title_id
GROUP BY 
  a.au_id, a.au_lname, a.au_fname
ORDER BY 
  TOTAL DESC
LIMIT 3;

SELECT 
  a.au_id AS AUTHOR_ID,
  a.au_lname AS LAST_NAME,
  a.au_fname AS FIRST_NAME,
  COALESCE(SUM(t.ytd_sales), 0) AS TOTALSUM
FROM 
  authors AS a
JOIN 
  titleauthor AS ta ON a.au_id = ta.au_id
JOIN 
  titles AS t ON ta.title_id = t.title_id
GROUP BY 
  a.au_id, a.au_lname, a.au_fname
ORDER BY 
  TOTALSUM DESC;

