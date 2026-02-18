USE pubs;
-- Challenge 1
SELECT 
    a.au_id AS 'AUTHOR ID', 
    a.au_lname AS 'LAST NAME', 
    a.au_fname AS 'FIRST NAME', 
    tt.title AS 'TITLE', 
    p.pub_name AS 'PUBLISHER'
FROM authors AS a
JOIN titleauthor AS ta ON a.au_id = ta.au_id
JOIN titles AS tt ON ta.title_id = tt.title_id
JOIN publishers AS p ON tt.pub_id = p.pub_id;

-- Challenge 2
SELECT 
    a.au_id AS 'AUTHOR ID', 
    a.au_lname AS 'LAST NAME', 
    a.au_fname AS 'FIRST NAME', 
    p.pub_name AS 'PUBLISHER',
    COUNT( tt.title) AS 'TITULE COUNT'
FROM authors AS a
JOIN titleauthor AS ta ON a.au_id = ta.au_id
JOIN titles AS tt ON ta.title_id = tt.title_id
JOIN publishers AS p ON tt.pub_id = p.pub_id
GROUP BY a.au_id, p.pub_name;  

SELECT COUNT(*) AS ' TOTAL TITLEAUTHOR' -- verificate the total of title authors--
FROM titleauthor;  -- result = 25


-- Challenge 3 
-- The top 3 authors that sold the highst number of titles
SELECT
a.au_id AS 'AUTHOR ID', 
a.au_lname AS 'LAST NAME', 
a.au_fname AS 'FIRST NAME', 
SUM(sa.qty) AS 'TOTAL'
FROM authors AS a
INNER JOIN titleauthor AS ta ON a.au_id = ta.au_id
INNER JOIN sales AS sa ON ta.title_id = sa.title_id
GROUP BY a.au_id, a.au_lname, a.au_fname
ORDER BY TOTAL DESC -- from highest to lowest
LIMIT 3; -- Anne Ringer, Albert Ringer AND Marjorie Green


-- Chalenge 4            
-- Display all the authors who have sold from high to low, authors with 0 titles also appear

SELECT
a.au_id AS 'AUTHOR ID', 
a.au_lname AS 'LAST NAME', 
a.au_fname AS 'FIRST NAME', 
IFNULL(SUM(sa.qty),0) AS 'TOTAL'
FROM authors AS a
LEFT JOIN titleauthor AS ta ON a.au_id = ta.au_id
LEFT JOIN sales AS sa ON ta.title_id = sa.title_id
GROUP BY a.au_id, a.au_lname, a.au_fname
ORDER BY TOTAL DESC; -- from highest to lowest


