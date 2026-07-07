create database sample7;
use sample7;
-- create the database (if not exists)
CREATE DATABASE IF NOT EXISTS retail_db;
-- use the database
USE retail_db;
-- create the odi_cricket table
CREATE TABLE odi_cricket_data(
player_name VARCHAR(100),
role VARCHAR(50),
total_runs INT,
strike_rate VARCHAR (50), 
total_balls_faced INT,
total_wickets_taken INT,
total_runs_conceded INT,
total_matches_played INT,
matches_played_as_batter INT,
matches_played_as_bowler INT,
matches_won INT,
matches_lost INT,
player_of_match_awards INT,
team VARCHAR(50),
average VARCHAR(50),
percentage VARCHAR (255)
);
select * from odi_cricket_data;
desc table odi_cricket_data;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile=1;
LOAD DATA INFILE '/Users/komaljadhav/Downloads/ODI_data (1).csv'
INTO TABLE odi_data
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
select * from odi_data;
-- categorizing players by Role
SELECT player_name, role,
CASE
WHEN role='Batter' THEN 'Batsman'
WHEN role='Bowler' THEN 'Bowler'
ELSE 'ALL-Rounder'
    END AS player_category
FROM odi_data;
-- classifying players Based on Runs scorded 
SELECT player_name, total_runs,
CASE
WHEN total_runs>=10000 THEN 'Legend'
WHEN total_runs BETWEEN 5000 AND 9999 THEN 'Great player'
WHEN total_runs BETWEEN 1000 AND 4999 THEN 'Average palyer'
ELSE 'Newcomer'
END AS player_class
FROM odi_data;
-- Evaluatng Bowling performance (Wicket Taken)
SELECT player_name , total_wickets_taken,CASE
WHEN total_wickets_taken>300 THEN 'Elite Bowler'
WHEN total_wickets_taken BETWEEN 50 AND 299 THEN 'Devloping Bowler'
ELSE' Part-Time Bowler'
END AS bowling_category
FROM odi_data;
-- Classifiyng players by Matches Won
SELECT player_name, matches_won,CASE
WHEN matches_won>=300 THEN 'Match Winner'
WHEN matches_won BETWEEN 200 AND 299 THEN'Consistent performer'
WHEN matches_won BETWEEN 100 AND 199 THEN 'Contributor'
ELSE'Less Impactful'
END AS match_impact
 FROM odi_data;
 -- Categorizing player of the match Awards
 SELECT player_name,player_of_match_awards,CASE
 WHEN player_of_match_awards>30 THEN 'Superstar'
 WHEN player_of_match_awards BETWEEN 15 AND 29 THEN 'key player'
 WHEN player_of_match_awards BETWEEN 5 AND 14 THEN 'Occasional star'
 ELSE'Rare Winner'
 END AS award_cateory
 FROM odi_data;
update odi_data
set strike_rate = substring_index(strike_rate,".",2);
update odi_data
set average = substring_index (average,".",2);
SELECT player_name,team,total_runs,strike_rate FROM odi_data WHERE role='Batter' ORDER BY total_runs DESC LIMIT 10;
SELECT player_name,team,total_wickets_taken,total_runs_conceded,total_overs_bowled FROM odi_data WHERE total_wickets_taken>0 
ORDER BY total_wickets_taken DESC LIMIT 10;
INSERT INTO odi_data(player_name,role,total_runs,strike_rate,total_balls_faced,total_wickets_taken,total_runs_conceded,total_overs_bowled,
total_matches_played,matches_played_as_batter,matches_played_as_bowler,matches_won,matches_lost,player_of_match_awards,team,average,percentage)
VALUES('New Player','Batter',5000 ,85.50 ,6000 ,0 ,0 ,0 ,200 ,200 ,0 ,120 ,80 ,15 ,'India',45.5 ,50.75);
UPDATE odi_data SET strike_rate=90.25 WHERE player_name ='V Kohli';
DELETE FROM odi_data WHERE total_matches_palyed < 50;





