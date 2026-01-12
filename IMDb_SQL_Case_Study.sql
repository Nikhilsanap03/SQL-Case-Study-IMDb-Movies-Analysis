USE imdb;

/* Now that you have imported the data sets, let’s explore some of the tables. 
 To begin with, it is beneficial to know the shape of the tables and whether any column has null values.
 Further in this segment, you will take a look at 'movies' and 'genre' tables.*/

-- data exploration : - 
/* Step 1 --> Creating of Database and using database

Step 2 --> Data Exploration
    Missing values table - movie, names, role_mapping, rating
    Descriptive Stats - Mean, Median (numerical values), Mode (categorical),
    Maximum, Minimum
    Outlier Detection (Excessive values) - As such no extreme values are within movie table

    Eg:
    - 1,2,3,4,5 --> mean = 3, median = 3
    - 1,2,3,4,10 --> mean = 4, median = 3

Step 3 --> Data Preprocessing / Data Cleaning

    1. Handling of missing values:
        (i) Check whether the column is numerical or categorical.
        (ii) If number of missing values are greater than 25% of the data,
             the column can be omitted according to domain knowledge
             remove the column 
		(iii) if column is important and it cannot be omitted then cap the valuees,and the missing values 
        percentage 25% then we have to cap the cvalues 
        (iv) <25% then the definately cape the values


--  missing values 
-- director_mapping table --
*/
DELIMITER //

CREATE PROCEDURE miss_val_direct(IN col TEXT)
BEGIN
    SELECT count(*)
    FROM movie
    WHERE worlwide_gross_income IS NULL;
END //

DELIMITER ;

call miss_val_direct("movie_id");
call miss_val_direct("name_id")

DELIMITER //

CREATE PROCEDURE miss_val_genre(IN col TEXT)
BEGIN
    SELECT col
    FROM genre
    WHERE col IS NULL;
END //

DELIMITER ;

call miss_val_direct("movie_id");
call miss_val_direct("genre")

DELIMITER //

CREATE PROCEDURE miss_val_movie(IN col TEXT)
BEGIN
    SELECT col
    FROM movie
    WHERE col IS NULL;
END //

DELIMITER ;

call miss_val_movie("id");
call miss_val_movie("title");
call miss_val_movie("year");
call miss_val_movie("date_published");
call miss_val_movie("duration");
call miss_val_movie("country");
call miss_val_movie("worlwide_gross_income");
call miss_val_movie("languages");
call miss_val_movie("production_company");


-- Segment 1:
DELIMITER //

CREATE PROCEDURE miss_val_pract()
BEGIN
    SELECT COUNT(*) AS missing_count
    FROM movie
    WHERE worlwide_gross_income IS NULL;
END //

DELIMITER ;
call miss_val_pract()

SELECT 
    (COUNT(*) * 100.0 / (SELECT COUNT(*) FROM movie)) AS missing_percentage
FROM movie
WHERE worlwide_gross_income IS NULL;

ALTER TABLE movie
DROP COLUMN gross_income;



SET SQL_SAFE_UPDATES = 0;

UPDATE movie
SET worlwide_gross_income = 
    REPLACE(worlwide_gross_income, '$', '');
    

UPDATE movie
SET worlwide_gross_income = REPLACE(worlwide_gross_income, 'INR ', '');

ALTER TABLE movie
MODIFY worlwide_gross_income BIGINT;

-- checking data integrity
Describe movie ;
Describe director_mapping;
Describe genre;
Describe names;
Describe ratings;
Describe role_mapping;


select AVG(worlwide_gross_income) from movie


-- descripetive stas for fill value

select avg(worlwide_gross_income)  from movie;
select avg(duration)  from movie;

select max(worlwide_gross_income) from movie;
select min(worlwide_gross_income) from movie;

select max(duration) from movie;
select min(duration) from movie;

select count(*) from movie ;
-- median calculation 
select (count(*)+ 1) / 2 from movie
-- median 3999
-- median value = 

-- fill value with mean 
 update movie
 set worlwide_gross_income = 24648317.6801
 where worlwide_gross_income is null ;
 
 SELECT ID, worlwide_gross_income,duration,
 ROW_NUMBER() OVER() AS "ROW"
 FROM MOVIE
 ORDER BY duration asc
 
 -- duration median = 99
 update movie
 set duration  =  99 
 where worlwide_gross_income is null ;

select * from movie
where country is null;

update movie
set country = "Not defined"
where country is null

select * from movie
where languages is null;

update movie
set languages = "Not defined"
where languages is null;

select * from movie
where languages is null;

select * from movie
where production_company is null;

update movie
set production_company = "Not defined"
where production_company is null;

SELECT COUNT(*) FROM genre
WHERE movie_id  IS NULL

USE imdb;

UPDATE NAME 
SET 

SELECT COUNT(*)  FROM NAMES
WHERE name IS NULL

-- IF DATE OF BIRTH IS NOT AVALAIBLE SO WE PUT FIRST JAN OF THE YEAR
UPDATE NAMES
SET date_of_birth ="1878-01-01"
WHERE date_of_birth IS NULL

UPDATE NAMES
SET known_for_movies ="NO DATA"
WHERE known_for_movies IS NULL




-- Q1. Find the total number of rows in each table of the schema?
-- Type your code below:
SELECT count(*) FROM 
MOVIE;
SELECT count(*) FROM 
MOVIE;
SELECT count(*) FROM 
MOVIE;
SELECT count(*) FROM 
MOVIE;


-- Q2. Which columns in the movie table have null values?
-- Type your code below:









-- Now as you can see four columns of the movie table has null values. Let's look at the at the movies released each year. 
-- Q3. Find the total number of movies released each year? How does the trend look month wise? (Output expected)

/* Output format for the first part:

+---------------+-------------------+
| Year			|	number_of_movies|
+-------------------+----------------
|	2017		|	2134			|
|	2018		|		.			|
|	2019		|		.			|
+---------------+-------------------+


Output format for the second part of the question:
+---------------+-------------------+
|	month_num	|	number_of_movies|
+---------------+----------------
|	1			|	 134			|
|	2			|	 231			|
|	.			|		.			|
+---------------+-------------------+ */
-- Type your code below:

SELECT MONTHNAME(date_published) AS month_num ,COUNT(ID) AS number_of_movies
FROM MOVIE
GROUP BY MONTHNAME(date_published)
ORDER BY COUNT(ID) DESC 

-- MARCH 824


 






/*The highest number of movies is produced in the month of March.
So, now that you have understood the month-wise trend of movies, let’s take a look at the other details in the movies table. 
We know USA and India produces huge number of movies each year. Lets find the number of movies produced by USA or India for the last year.*/
  
-- Q4. How many movies were produced in the USA or India in the year 2019??
-- Type your code below:

SELECT YEAR(date_published),COUNT(ID),COUNTRY
FROM movie
WHERE  (COUNTRY = "INDIA" OR COUNTRY = "USA") AND YEAR(date_published) = 2019
GROUP BY YEAR(date_published),COUNTRY









/* USA and India produced more than a thousand movies(you know the exact number!) in the year 2019.
Exploring table Genre would be fun!! 
Let’s find out the different genres in the dataset.*/

-- Q5. Find the unique list of the genres present in the data set?
-- Type your code below:

SELECT COUNT(movie_id), genre FROM genre
GROUP BY genre








/* So, RSVP Movies plans to make a movie of one of these genres.
Now, wouldn’t you want to know which genre had the highest number of movies produced in the last year?
Combining both the movie and genres table can give more interesting insights. */

-- Q6.Which genre had the highest number of movies produced overall?
-- Type your code below:


SELECT COUNT(movie_id), genre FROM genre
GROUP BY genre
ORDER BY COUNT(movie_id) DESC
LIMIT 1;






/* So, based on the insight that you just drew, RSVP Movies should focus on the ‘Drama’ genre. 
But wait, it is too early to decide. A movie can belong to two or more genres. 
So, let’s find out the count of movies that belong to only one genre.*/

-- Q7. How many movies belong to only one genre?
-- Type your code below:


SELECT COUNT(movie_id), genre FROM genre
GROUP BY genre
ORDER BY COUNT(movie_id) DESC







/* There are more than three thousand movies which has only one genre associated with them.
So, this figure appears significant. 
Now, let's find out the possible duration of RSVP Movies’ next project.*/

-- Q8.What is the average duration of movies in each genre? 
-- (Note: The same movie can belong to multiple genres.)
SELECT AVG(M.duration),G.genre 
FROM MOVIE M 
INNER JOIN genre G
ON M.ID = G.movie_id
GROUP BY G.genre
ORDER BY AVG(M.duration) DESC



/* Output format:

+---------------+-------------------+
| genre			|	avg_duration	|
+-------------------+----------------
|	thriller	|		105			|
|	.			|		.			|
|	.			|		.			|
+---------------+-------------------+ */
-- Type your code below:









/* Now you know, movies of genre 'Drama' (produced highest in number in 2019) has the average duration of 106.77 mins.
Lets find where the movies of genre 'thriller' on the basis of number of movies.*/

-- Q9.What is the rank of the ‘thriller’ genre of movies among all the genres in terms of number of movies produced? 
-- (Hint: Use the Rank function)


/* Output format:
+---------------+-------------------+---------------------+
| genre			|		movie_count	|		genre_rank    |	
+---------------+-------------------+---------------------+
|drama			|	2312			|			2		  |
+---------------+-------------------+---------------------+*/
-- Type your code below:
SELECT genre, COUNT(movie_id) AS NUMBER_OF_MOVIES,
RANK() OVER( ORDER BY  COUNT(movie_id) ASC ) AS "GENERE_RANK"
FROM GENRE 
GROUP BY genre
WHERE GENRE = "THRILLER"
ORDER BY genre









/*Thriller movies is in top 3 among all genres in terms of number of movies
 In the previous segment, you analysed the movies and genres tables. 
 In this segment, you will analyse the ratings table as well.
To start with lets get the min and max values of different columns in the table*/




-- Segment 2:




-- Q10.  Find the minimum and maximum values in  each column of the ratings table except the movie_id column?
/* Output format:
+---------------+-------------------+---------------------+----------------------+-----------------+-----------------+
| min_avg_rating|	max_avg_rating	|	min_total_votes   |	max_total_votes 	 |min_median_rating|miX_median_rating|
+---------------+-------------------+---------------------+----------------------+-----------------+-----------------+
|		0		|			5		|	       177		  |	   2000	    		 |		0	       |	8			 |
+---------------+-------------------+---------------------+----------------------+-----------------+-----------------+*/
-- Type your code below:

SELECT MIN(avg_rating) AS min_avg_rating , MAX(avg_rating) AS max_avg_rating ,
 MIN(total_votes) AS min_total_votes, MAX(total_votes) AS 
 max_total_votes,  MIN(median_rating) AS min_median_rating, MAX(median_rating) AS mix_median_rating
 from ratings





    

/* So, the minimum and maximum values in each column of the ratings table are in the expected range. 
This implies there are no outliers in the table. 
Now, let’s find out the top 10 movies based on average rating.*/

-- Q11. Which are the top 10 movies based on average rating?
/* Output format:
+---------------+-------------------+---------------------+
| title			|		avg_rating	|		movie_rank    |
+---------------+-------------------+---------------------+
| Fan			|		9.6			|			5	  	  |
|	.			|		.			|			.		  |
|	.			|		.			|			.		  |
|	.			|		.			|			.		  |
+---------------+-------------------+---------------------+*/
-- Type your code below:
-- Keep in mind that multiple movies can be at the same rank. You only have to find out the top 10 movies (if there are more than one movies at the 10th place, consider them all.)
select movie_id , avg_rating
from ratings
order by avg_rating desc
limit 10;







/* Do you find you favourite movie FAN in the top 10 movies with an average rating of 9.6? If not, please check your code again!!
So, now that you know the top 10 movies, do you think character actors and filler actors can be from these movies?
Summarising the ratings table based on the movie counts by median rating can give an excellent insight.*/

-- Q12. Summarise the ratings table based on the movie counts by median ratings.
/* Output format:

+---------------+-------------------+
| median_rating	|	movie_count		|
+-------------------+----------------
|	1			|		105			|
|	.			|		.			|
|	.			|		.			|
+---------------+-------------------+ */
-- Type your code below:
-- Order by is good to have
select median_rating,count(movie_id) as movie_count
from ratings
group by median_rating;








/* Movies with a median rating of 7 is highest in number. 
Now, let's find out the production house with which RSVP Movies can partner for its next project.*/

-- Q13. Which production house has produced the most number of hit movies (average rating > 8)??
/* Output format:
+------------------+-------------------+---------------------+
|production_company|movie_count	       |	prod_company_rank|
+------------------+-------------------+---------------------+
| The Archers	   |		1		   |			1	  	 |
+------------------+-------------------+---------------------+*/
-- Type your code below:

select production_company , count(id) as movie_count ,
DENSE_RANK() over( order by count(id) desc  ) as "prod_company_rank"
from movie m
join ratings r
on m.id = r.movie_id
where avg_rating > 8
group by production_company;







-- It's ok if RANK() or DENSE_RANK() is used too
-- Answer can be Dream Warrior Pictures or National Theatre Live or both

-- Q14. How many movies released in each genre during March 2017 in the USA had more than 1,000 votes?
/* Output format:

+---------------+-------------------+
| genre			|	movie_count		|
+-------------------+----------------
|	thriller	|		105			|
|	.			|		.			|
|	.			|		.			|
+---------------+-------------------+ */
-- Type your code below:
select * from movie
select genre , count(movie_id) 
from genre g
join movie m 
on m.id = g.movie_id 
where year(m.date_published) = "2017" and monthname(m.date_published) = "march"
group by genre







-- Lets try to analyse with a unique problem statement.
-- Q15. Find movies of each genre that start with the word ‘The’ and which have an average rating > 8?
/* Output format:
+---------------+-------------------+---------------------+
| title			|		avg_rating	|		genre	      |
+---------------+-------------------+---------------------+
| Theeran		|		8.3			|		Thriller	  |
|	.			|		.			|			.		  |
|	.			|		.			|			.		  |
|	.			|		.			|			.		  |
+---------------+-------------------+---------------------+*/
-- Type your code below:
select m.title, r.avg_rating , g.genre 
from movie m
inner join ratings r
on m.id = r.movie_id
join genre g
on m.id = g.movie_id
where m.title like "The%" and   r.avg_rating > 8.3 











-- You should also try your hand at median rating and check whether the ‘median rating’ column gives any significant insights.
-- Q16. Of the movies released between 1 April 2018 and 1 April 2019, how many were given a median rating of 8?
-- Type your code below:

select m.title , r.avg_rating 
from movie m
join ratings r
 on m.id = r.movie_id
WHERE m.date_published BETWEEN '2018-04-01' AND '2019-04-30';








-- Once again, try to solve the problem given below.
-- Q17. Do German movies get more votes than Italian movies? 
-- Hint: Here you have to find the total number of votes for both German and Italian movies.
-- Type your code below:

select sum(r.total_votes) , m.languages 
from movie m
join ratings r
 on m.id = r.movie_id
 where languages = "German" or languages = "Italian"
 group by m.languages 







-- Answer is Yes

/* Now that you have analysed the movies, genres and ratings tables, let us now analyse another table, the names table. 
Let’s begin by searching for null values in the tables.*/




-- Segment 3:



-- Q18. Which columns in the names table have null values??
/*Hint: You can find null values for individual columns or follow below output format
+---------------+-------------------+---------------------+----------------------+
| name_nulls	|	height_nulls	|date_of_birth_nulls  |known_for_movies_nulls|
+---------------+-------------------+---------------------+----------------------+
|		0		|			123		|	       1234		  |	   12345	    	 |
+---------------+-------------------+---------------------+----------------------+*/
-- Type your code below:

select count(*) from names
where name is null;
select count(*) from names
where height is null;
select count(*) from names
where date_of_birth is null;
select count(*) from names
where known_for_movies is null;







/* There are no Null value in the column 'name'.
The director is the most important person in a movie crew. 
Let’s find out the top three directors in the top three genres who can be hired by RSVP Movies.*/

-- Q19. Who are the top three directors in the top three genres whose movies have an average rating > 8?
-- (Hint: The top three genres would have the most number of movies with an average rating > 8.)
/* Output format:

+---------------+-------------------+
| director_name	|	movie_count		|
+---------------+-------------------|
|James Mangold	|		4			|
|	.			|		.			|
|	.			|		.			|
+---------------+-------------------+ */
-- Type your code below:

select d.name_id,g.genre , r.avg_rating
from genre g 
join director_mapping d
on d.movie_id = g.movie_id
join ratings r
on d.movie_id = r.movie_id
where r.avg_rating > 8
group by name_id







/* James Mangold can be hired as the director for RSVP's next project. Do you remeber his movies, 'Logan' and 'The Wolverine'. 
Now, let’s find out the top two actors.*/

-- Q20. Who are the top two actors whose movies have a median rating >= 8?
/* Output format:

+---------------+-------------------+
| actor_name	|	movie_count		|
+-------------------+----------------
|Christain Bale	|		10			|
|	.			|		.			|
+---------------+-------------------+ */
-- Type your code below:
USE imdb ;
SELECT * FROM names;

select M.NAME , COUNT(movie_id) AS MOVIE_COUNT
FROM NAMES M
JOIN role_mapping R 
ON M.id = R.name_id
GROUP BY  M.NAME;
	





/* Have you find your favourite actor 'Mohanlal' in the list. If no, please check your code again. 
RSVP Movies plans to partner with other global production houses. 
Let’s find out the top three production houses in the world.*/

-- Q21. Which are the top three production houses based on the number of votes received by their movies?
/* Output format:
+------------------+--------------------+---------------------+
|production_company|vote_count			|		prod_comp_rank|
+------------------+--------------------+---------------------+
| The Archers		|		830			|		1	  		  |
|	.				|		.			|			.		  |
|	.				|		.			|			.		  |
+-------------------+-------------------+---------------------+*/
-- Type your code below:

select m.production_company , count(r.total_votes),
RANK() over(order by count(r.total_votes) desc )  as "prod_comp_rank"
from movie m
join ratings r 
on m.id = r.movie_id
group by m.production_company
limit 3;








/*Yes Marvel Studios rules the movie world.
So, these are the top three production houses based on the number of votes received by the movies they have produced.

Since RSVP Movies is based out of Mumbai, India also wants to woo its local audience. 
RSVP Movies also wants to hire a few Indian actors for its upcoming project to give a regional feel. 
Let’s find who these actors could be.*/

-- Q22. Rank actors with movies released in India based on their average ratings. Which actor is at the top of the list?
-- Note: The actor should have acted in at least five Indian movies. 
-- (Hint: You should use the weighted average based on votes. If the ratings clash, then the total number of votes should act as the tie breaker.)

/* Output format:
+---------------+-------------------+---------------------+----------------------+-----------------+
| actor_name	|	total_votes		|	movie_count		  |	actor_avg_rating 	 |actor_rank	   |
+---------------+-------------------+---------------------+----------------------+-----------------+
|	Yogi Babu	|			3455	|	       11		  |	   8.42	    		 |		1	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
+---------------+-------------------+---------------------+----------------------+-----------------+*/
-- Type your code below:

SELECT
    n.name AS actor_name,
    SUM(r.total_votes) AS total_votes,
    COUNT(m.id) AS movie_count,
    ROUND(
        SUM(r.avg_rating * r.total_votes) / SUM(r.total_votes),
        2
    ) AS actor_avg_rating,
    RANK() OVER (
        ORDER BY
            SUM(r.avg_rating * r.total_votes) / SUM(r.total_votes) DESC,
            SUM(r.total_votes) DESC
    ) AS actor_rank
FROM movie m
JOIN ratings r
    ON m.id = r.movie_id
JOIN role_mapping rm
    ON rm.movie_id = m.id
JOIN names n
    ON n.id = rm.name_id
WHERE m.country = 'India'
  AND rm.category = 'actor'
GROUP BY n.name
HAVING COUNT(m.id) >= 5;

 select * from movie ;






-- Top actor is Vijay Sethupathi

-- Q23.Find out the top five actresses in Hindi movies released in India based on their average ratings? 
-- Note: The actresses should have acted in at least three Indian movies. 
-- (Hint: You should use the weighted average based on votes. If the ratings clash, then the total number of votes should act as the tie breaker.)
/* Output format:
+---------------+-------------------+---------------------+----------------------+-----------------+
| actress_name	|	total_votes		|	movie_count		  |	actress_avg_rating 	 |actress_rank	   |
+---------------+-------------------+---------------------+----------------------+-----------------+
|	Tabu		|			3455	|	       11		  |	   8.42	    		 |		1	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
+---------------+-------------------+---------------------+----------------------+-----------------+*/
-- Type your code below:

SELECT
    n.name AS actor_name,
    SUM(r.total_votes) AS total_votes,
    COUNT(m.id) AS movie_count,
    ROUND(
        SUM(r.avg_rating * r.total_votes) / SUM(r.total_votes),
        2
    ) AS actor_avg_rating,
    RANK() OVER (
        ORDER BY
            SUM(r.avg_rating * r.total_votes) / SUM(r.total_votes) DESC,
            SUM(r.total_votes) DESC
    ) AS actor_rank
FROM movie m
JOIN ratings r
    ON m.id = r.movie_id
JOIN role_mapping rm
    ON rm.movie_id = m.id
JOIN names n
    ON n.id = rm.name_id
WHERE m.country = 'India'
  AND rm.category = 'actress'
GROUP BY n.name
HAVING COUNT(m.id) >= 3;







/* Taapsee Pannu tops with average rating 7.74. 
Now let us divide all the thriller movies in the following categories and find out their numbers.*/


/* Q24. Consider thriller movies having at least 25,000 votes. Classify them according to their average ratings in
   the following categories:  

			Rating > 8: Superhit
			Rating between 7 and 8: Hit
			Rating between 5 and 7: One-time-watch
			Rating < 5: Flop
	
    Note: Sort the output by average ratings (desc).
--------------------------------------------------------------------------------------------*/
/* Output format:
+---------------+-------------------+
| movie_name	|	movie_category	|
+---------------+-------------------+
|	Get Out		|			Hit		|
|		.		|			.		|
|		.		|			.		|
+---------------+-------------------+*/

-- Type your code below:

select m.title as 'movie_name' ,
case 
        when r.avg_rating > 8 then "Superhit"
		when r.avg_rating between 7 and 8 then "Hit"
		when r.avg_rating between 5 and 7 then "One-time-watch"
		when r.avg_rating < 5 then 'Flop'
            
 end as "movie_category"
 from movie m
 join ratings r
 on r.movie_id = m.id
 join genre g
 on g.movie_id = m.id
 where g.genre = "thriller" and r.total_votes > 25000;







/* Until now, you have analysed various tables of the data set. 
Now, you will perform some tasks that will give you a broader understanding of the data in this segment.*/

-- Segment 4:

-- Q25. What is the genre-wise running total and moving average of the average movie duration? 
-- (Note: You need to show the output table in the question.) 
/* Output format:
+---------------+-------------------+---------------------+----------------------+
| genre			|	avg_duration	|running_total_duration|moving_avg_duration  |
+---------------+-------------------+---------------------+----------------------+
|	comdy		|			145		|	       106.2	  |	   128.42	    	 |
|		.		|			.		|	       .		  |	   .	    		 |
|		.		|			.		|	       .		  |	   .	    		 |
|		.		|			.		|	       .		  |	   .	    		 |
+---------------+-------------------+---------------------+----------------------+*/
-- Type your code below:

with genre_AVG as (select genre,avg(duration) as AVG_duration 
from movie m
join genre g
on g.movie_id = m.id
group by genre)

select genre , AVG_duration,
SUM(avg_duration) OVER (
        ORDER BY genre
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_duration,
     ROUND(
        AVG(avg_duration) OVER (
            ORDER BY genre
            ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS moving_avg_duration
FROM genre_AVG;








-- Round is good to have and not a must have; Same thing applies to sorting


-- Let us find top 5 movies of each year with top 3 genres.

-- Q26. Which are the five highest-grossing movies of each year that belong to the top three genres? 
-- (Note: The top 3 genres would have the most number of movies.)

/* Output format:
+---------------+-------------------+---------------------+----------------------+-----------------+
| genre			|	year			|	movie_name		  |worldwide_gross_income|movie_rank	   |
+---------------+-------------------+---------------------+----------------------+-----------------+
|	comedy		|			2017	|	       indian	  |	   $103244842	     |		1	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
+---------------+-------------------+---------------------+----------------------+-----------------+*/
-- Type your code below:

-- Top 3 Genres based on most number of movies
WITH top_genres AS (
    SELECT
        g.genre
    FROM genre g
    GROUP BY g.genre
    ORDER BY COUNT(*) DESC
    LIMIT 3
),
ranked_movies AS (
    SELECT
        g.genre,
        m.year,
        m.title AS movie_name,
        m.worlwide_gross_income AS worldwide_gross_income,
        DENSE_RANK() OVER (
            PARTITION BY m.year
            ORDER BY m.worlwide_gross_income DESC
        ) AS movie_rank
    FROM movie m
    JOIN genre g
        ON g.movie_id = m.id
    JOIN top_genres tg
        ON tg.genre = g.genre
)
SELECT
    genre,
    year,
    movie_name,
    worldwide_gross_income,
    movie_rank
FROM ranked_movies
WHERE movie_rank <= 5
ORDER BY year, movie_rank;








-- Finally, let’s find out the names of the top two production houses that have produced the highest number of hits among multilingual movies.
-- Q27.  Which are the top two production houses that have produced the highest number of hits (median rating >= 8) among multilingual movies?
/* Output format:
+-------------------+-------------------+---------------------+
|production_company |movie_count		|		prod_comp_rank|
+-------------------+-------------------+---------------------+
| The Archers		|		830			|		1	  		  |
|	.				|		.			|			.		  |
|	.				|		.			|			.		  |
+-------------------+-------------------+---------------------+*/
-- Type your code below:
select production_company , count(id) as movie_count,
dense_Rank() over(order by count(id) desc ) as prod_comp_rank
from movie m
join ratings r 
on r.movie_id = m.id
where median_rating >= 8
group by production_company
limit 2;






-- Multilingual is the important piece in the above question. It was created using POSITION(',' IN languages)>0 logic
-- If there is a comma, that means the movie is of more than one language


-- Q28. Who are the top 3 actresses based on the number of Super Hit movies (Superhit movie: average rating of movie > 8) in 'drama' genre?

-- Note: Consider only superhit movies to calculate the actress average ratings.
-- (Hint: You should use the weighted average based on votes. If the ratings clash, then the total number of votes
-- should act as the tie breaker. If number of votes are same, sort alphabetically by actress name.)

/* Output format:
+---------------+-------------------+---------------------+----------------------+-----------------+
| actress_name	|	total_votes		|	movie_count		  |	  actress_avg_rating |actress_rank	   |
+---------------+-------------------+---------------------+----------------------+-----------------+
|	Laura Dern	|			1016	|	       1		  |	   9.6000		     |		1	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
|		.		|			.		|	       .		  |	   .	    		 |		.	       |
+---------------+-------------------+---------------------+----------------------+-----------------+*/

-- Type your code below:
 
WITH actress_stats AS (
    SELECT
        n.name AS actress_name,
        COUNT(rm.movie_id) AS movie_count,
        SUM(rt.total_votes) AS total_votes,
        ROUND(
            SUM(rt.avg_rating * rt.total_votes) / SUM(rt.total_votes),
            2
        ) AS actress_avg_rating
    FROM names n
    JOIN role_mapping rm
        ON rm.name_id = n.id
    JOIN ratings rt
        ON rt.movie_id = rm.movie_id
    WHERE rm.category = 'actress'
    GROUP BY n.name
)
SELECT
    actress_name,
    movie_count,
    total_votes,
    actress_avg_rating,
    DENSE_RANK() OVER (
        ORDER BY actress_avg_rating DESC
    ) AS actress_rank
FROM actress_stats
WHERE actress_avg_rating >= 8
limit 2;





/* Q29. Get the following details for top 9 directors (based on number of movies)
Director id
Name
Number of movies
Average inter movie duration in days
Average movie ratings
Total votes
Min rating
Max rating
total movie durations

Format:
+---------------+-------------------+---------------------+----------------------+--------------+--------------+------------+------------+----------------+
| director_id	|	director_name	|	number_of_movies  |	avg_inter_movie_days |	avg_rating	| total_votes  | min_rating	| max_rating | total_duration |
+---------------+-------------------+---------------------+----------------------+--------------+--------------+------------+------------+----------------+
|nm1777967		|	A.L. Vijay		|			5		  |	       177			 |	   5.65	    |	1754	   |	3.7		|	6.9		 |		613		  |
|	.			|		.			|			.		  |	       .			 |	   .	    |	.		   |	.		|	.		 |		.		  |
|	.			|		.			|			.		  |	       .			 |	   .	    |	.		   |	.		|	.		 |		.		  |
|	.			|		.			|			.		  |	       .			 |	   .	    |	.		   |	.		|	.		 |		.		  |
|	.			|		.			|			.		  |	       .			 |	   .	    |	.		   |	.		|	.		 |		.		  |
|	.			|		.			|			.		  |	       .			 |	   .	    |	.		   |	.		|	.		 |		.		  |
|	.			|		.			|			.		  |	       .			 |	   .	    |	.		   |	.		|	.		 |		.		  |
|	.			|		.			|			.		  |	       .			 |	   .	    |	.		   |	.		|	.		 |		.		  |
|	.			|		.			|			.		  |	       .			 |	   .	    |	.		   |	.		|	.		 |		.		  |
+---------------+-------------------+---------------------+----------------------+--------------+--------------+------------+------------+----------------+

--------------------------------------------------------------------------------------------*/
-- Type you code below:
WITH director_movies AS (
    SELECT
        n.id AS director_id,
        n.name AS director_name,
        m.id AS movie_id,
        m.date_published,
        m.duration,
        r.avg_rating,
        r.total_votes,
        LAG(m.date_published) OVER (
            PARTITION BY n.id
            ORDER BY m.date_published
        ) AS prev_release_date
    FROM director_mapping dm
    JOIN names n
        ON dm.name_id = n.id
    JOIN movie m
        ON dm.movie_id = m.id
    JOIN ratings r
        ON m.id = r.movie_id
),

director_stats AS (
    SELECT
        director_id,
        director_name,
        COUNT(movie_id) AS number_of_movies,
        ROUND(
            AVG(DATEDIFF(date_published, prev_release_date)),
            2
        ) AS avg_inter_movie_days,
        ROUND(AVG(avg_rating), 2) AS avg_movie_rating,
        SUM(total_votes) AS total_votes,
        MIN(avg_rating) AS min_rating,
        MAX(avg_rating) AS max_rating,
        SUM(duration) AS total_movie_duration
    FROM director_movies
    GROUP BY director_id, director_name
)

SELECT *
FROM director_stats
ORDER BY number_of_movies DESC
LIMIT 9;
 






