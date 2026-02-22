USE pubs;
/*Challenge 1*/
/*Table Analysis*/
SELECT *
FROM authors;
SELECT COUNT(*) 
FROM titleauthor;

/*Challenge Query*/
SELECT authors.au_id AS "AUTHOR ID", au_lname AS "LAST NAME", au_fname AS "FIRST NAME", titles.title AS "TITLE", publishers.pub_name AS "PUBLISHER"
FROM authors
INNER JOIN titleauthor
ON authors.au_id = titleauthor.au_id
INNER JOIN titles
ON titles.title_id = titleauthor.title_id
INNER JOIN publishers
ON publishers.pub_id = titles.pub_id
ORDER BY authors.au_id, titles.title;

/*Confirm total rows*/
SELECT COUNT(*)
FROM authors
INNER JOIN titleauthor
ON authors.au_id = titleauthor.au_id
INNER JOIN titles
ON titles.title_id = titleauthor.title_id
INNER JOIN publishers
ON publishers.pub_id = titles.pub_id;

/*Challenge 2*/
/*COUNT titleauthor*/
SELECT COUNT(*)
FROM titleauthor;

SELECT authors.au_id AS "AUTHOR ID", au_lname AS "LAST NAME", au_fname AS "FIRST NAME", publishers.pub_name AS "PUBLISHER",
COUNT(titleauthor.title_id) AS "TITLE COUNT"
FROM authors
INNER JOIN titleauthor
ON authors.au_id = titleauthor.au_id
INNER JOIN titles
ON titles.title_id = titleauthor.title_id
INNER JOIN publishers
ON publishers.pub_id = titles.pub_id
GROUP BY authors.au_id, au_lname, au_fname, publishers.pub_name
ORDER BY authors.au_id, publishers.pub_name;

/*Confirm COUNT*/
SELECT COUNT(*)
FROM authors
INNER JOIN titleauthor
ON authors.au_id = titleauthor.au_id
INNER JOIN titles
ON titles.title_id = titleauthor.title_id
INNER JOIN publishers
ON publishers.pub_id = titles.pub_id;

/*Challenge 3*/
SELECT authors.au_id AS "AUTHOR ID", au_lname AS "LAST NAME", au_fname AS "FIRST NAME",
SUM(sales.qty) AS "TOTAL"
FROM authors
INNER JOIN titleauthor
ON authors.au_id = titleauthor.au_id
INNER JOIN titles
ON titles.title_id = titleauthor.title_id
INNER JOIN sales
ON titles.title_id = sales.title_id
GROUP BY authors.au_id, au_lname, au_fname
ORDER BY TOTAL DESC
LIMIT 3;

/*Challenge 4*/
SELECT authors.au_id AS "AUTHOR ID", au_lname AS "LAST NAME", au_fname AS "FIRST NAME",
COALESCE(SUM(sales.qty), 0) AS "TOTAL"
FROM authors
LEFT JOIN titleauthor
ON authors.au_id = titleauthor.au_id
LEFT JOIN titles
ON titles.title_id = titleauthor.title_id
LEFT JOIN sales
ON titles.title_id = sales.title_id
GROUP BY authors.au_id, au_lname, au_fname
ORDER BY TOTAL DESC;