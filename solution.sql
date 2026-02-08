USE pubs;

-- Q1
CREATE TEMPORARY TABLE author_title_pub AS
SELECT  
	authors.au_id AS AUTHOR_ID, 
	au_fname AS FIRST_NAME, 
    au_lname AS SECOND_NAME,
    titles.title_id AS TITLE_ID,
    title AS TITLE,
    pub_name AS PUBLISHER
FROM authors
LEFT JOIN titleauthor
    ON authors.au_id = titleauthor.au_id
LEFT JOIN titles
	ON titles.title_id = titleauthor.title_id
LEFT JOIN publishers
	ON publishers.pub_id = titles.pub_id;
    

SELECT
	AUTHOR_ID,
    FIRST_NAME,
    SECOND_NAME,
    TITLE,
    PUBLISHER
FROM
	author_title_pub
WHERE 
	TITLE IS NOT NULL;

-- Q2
SELECT
	AUTHOR_ID,
    FIRST_NAME,
    SECOND_NAME,
    PUBLISHER,
    COUNT(TITLE) AS TITLE_COUNT
FROM
	author_title_pub
GROUP BY
	AUTHOR_ID,
    FIRST_NAME,
    SECOND_NAME,
    PUBLISHER
ORDER BY
	TITLE_COUNT DESC;

-- Q3
CREATE TEMPORARY TABLE agg_qty AS
SELECT title_id, SUM(qty) AS qty_sold FROM sales GROUP BY title_id;

SELECT *
FROM agg_qty;

SELECT 
	AUTHOR_ID,
    FIRST_NAME,
    SECOND_NAME,
    SUM(qty_sold) as qty_per_au -- reagrregate by autor
FROM author_title_pub
LEFT JOIN agg_qty
	ON agg_qty.title_id = author_title_pub.TITLE_ID
GROUP BY
	AUTHOR_ID,
    FIRST_NAME,
    SECOND_NAME
ORDER BY qty_per_au DESC
LIMIT 3;

-- Q4
SELECT 
	AUTHOR_ID,
    FIRST_NAME,
    SECOND_NAME,
    COALESCE(SUM(qty_sold), 0) as qty_per_au -- dispaly NULL as 0
FROM author_title_pub
LEFT JOIN agg_qty
	ON agg_qty.title_id = author_title_pub.TITLE_ID
GROUP BY
	AUTHOR_ID,
    FIRST_NAME,
    SECOND_NAME
ORDER BY qty_per_au DESC;





	

