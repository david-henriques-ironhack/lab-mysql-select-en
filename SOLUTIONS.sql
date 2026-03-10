USE pubs;
SHOW tables;
SELECT * FROM authors;
SELECT * FROM titleauthor;
SELECT * FROM titles;
SELECT * FROM publishers;

SELECT
    a.au_id AS AUTHOR_ID,
    a.au_lname AS LAST_NAME,
    a.au_fname AS FIRST_NAME,
    t.title AS TITLE,
    p.pub_name AS PUBLISHER
FROM authors a
JOIN titleauthor ta
    ON a.au_id = ta.au_id
JOIN titles t
    ON ta.title_id = t.title_id
JOIN publishers p
    ON t.pub_id = p.pub_id;

CREATE VIEW Author_title_publisherr AS    
SELECT 
    a.au_lname AS LAST_NAME,
    a.au_fname AS FIRST_NAME,
    COUNT(t.title) AS NUM_TITLE,
    p.pub_name AS PUBLISHER,
    ta.title_id,
    a.au_id
FROM authors a
JOIN titleauthor ta
    ON a.au_id = ta.au_id
JOIN titles t
    ON ta.title_id = t.title_id
JOIN publishers p
    ON t.pub_id = p.pub_id
GROUP BY ta.title_id, a.au_lname, a.au_fname, p.pub_name, a.au_id
ORDER BY NUM_TITLE DESC;

SELECT * FROM sales;

SELECT 
	au.au_id AS Author_ID,
    au.FIRST_NAME,
    au.LAST_NAME,
	SUM(s.qty) AS TOTAL
FROM sales s
JOIN Author_title_publisherr au
ON au.title_id = s.title_id
GROUP BY au.FIRST_NAME, au.LAST_NAME, au.au_id
ORDER BY TOTAL DESC
LIMIT 3;

SELECT 
	au.au_id AS Author_ID,
    au.FIRST_NAME,
    au.LAST_NAME,
	COALESCE(SUM(s.qty),0) AS TOTAL
FROM sales s
JOIN Author_title_publisherr au
ON au.title_id = s.title_id
GROUP BY au.FIRST_NAME, au.LAST_NAME, au.au_id
ORDER BY TOTAL DESC
LIMIT 23;


    
