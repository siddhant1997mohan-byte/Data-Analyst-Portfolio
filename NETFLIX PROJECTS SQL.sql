create database netflix;
use netflix;

select * from netflix_;

## Movies vs TV shows count 

select type,
count(*) as total_movies
from netflix_
group by type;

## Top 10 countries with most content 

select country,
count(*) as top_countries
from netflix_
group by country
order by top_countries desc limit 10;

## Most common rating 

select rating,
count(*) as common_rating
from netflix_
group by rating
order by common_rating desc;

## Movie release after 2015 

SELECT title, release_year
FROM netflix_
WHERE release_year > 2015
AND type = 'Movie';

## TOP CATEGORIES GENERES

SELECT LISTED_IN,
COUNT(*) AS TOP_CATEGORIES_GENERES
FROM netflix_
GROUP BY listed_in
ORDER BY TOP_CATEGORIES_GENERES DESC;

## CONTENT ADDED EACH YEAR 

SELECT RELEASE_YEAR, 
COUNT(*) AS ADDED_EACH_YEAR
FROM netflix_
GROUP BY release_year 
order by release_year DESC;


select * from netflix_;

## FINDING UNIQUE COUNTRIES 

SELECT
COUNT(distinct COUNTRY) as UNIQUE_COUNTRIES
from netflix_;

## top 5 directors

select director, 
count(*) as top_directors
from netflix_
group by director
order by top_directors desc limit 5;

## Average release year by genre

SELECT listed_in,
AVG(release_year) AS avg_release_year
FROM netflix_
GROUP BY listed_in
ORDER BY avg_release_year DESC;

## movie release after avg year 

select title,release_year
from netflix_
where release_year > (
select 
avg(release_year) as avg_year
from netflix_);

## LONGEST DURATION MOVIES

SELECT title, duration
from netflix_
where duration = 
(
select max(duration)
from netflix_
);

## top producing country show
select * from netflix_; 

select title
from netflix_
where show_id in 
(
select show_id 
from netflix_
where country =
(
select country
from netflix_
group by country
order by count(*) desc 
limit 1
)
);


## RANKING 
## country ranking 

select country
rank() as 
