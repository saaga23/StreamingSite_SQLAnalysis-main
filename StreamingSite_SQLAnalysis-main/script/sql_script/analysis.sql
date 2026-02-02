SELECT *
FROM song2;


SELECT *
FROM event2;


--------   Query 1: Find the Top 10 Most Played Songs

SELECT s.title, COUNT(*) AS play_count
FROM event2 e
JOIN song2 as s
ON e.artist = s.artist_name
WHERE e.page = 'NextSong'
GROUP BY s.title
ORDER BY play_count DESC
LIMIT 10;


-- Business Meaning: This query helps identify the top 10 songs2 that are the most frequently played on the platform2.
-- It can be used to understand user preferences and potentially promote these popular songs2 or artists2


















----------- Query 2: Identify the Most Active Users

SELECT userId, COUNT(*) AS play_count
FROM event2
WHERE page = 'NextSong'
GROUP BY userId
ORDER BY play_count DESC
LIMIT 1;


-- Business Meaning: By identifying the most active users2 based on the number of songs2 played,
-- the platform2 can target these users2 for engagement campaigns, loyalty rewards, or user feedback to enhance their experience2.
















-------------- Query 3: Determine the Most Popular Artist2


SELECT s.artist_name, COUNT(*) AS play_count
FROM event2 AS e
JOIN song2 AS s 
ON e.artist = s.artist_name
WHERE e.page = 'NextSong'
GROUP BY s.artist_name
ORDER BY play_count DESC
LIMIT 10;

-- Business Meaning: This query finds the most popular artist2 based on the total number of plays of their songs2.
 -- The streaming service2 can use this information for marketing, curation, and collaborations with the top artist2.
 
 
 
 
 
 
 
 
 
 
 -- Query 4: Analyze the Distribution of Songs2 by Year
 
 
 SELECT s.year, COUNT(*) AS song_count
FROM song2 s
GROUP BY s.year
ORDER BY s.year;


-- Business Meaning: This query provides insights into the distribution of songs2 by release year.
--  It helps in understanding the age of songs2 in the library and whether there is a preference for newer or older music among users2.











-- Query 5: Calculate the Percentage of Users2 Who Listen to More Than One Song2 Per Session

SELECT
    COUNT(DISTINCT e.userId) AS total_users,
    COUNT(DISTINCT CASE WHEN subquery.song_count_per_session > 1 THEN e.userId END) AS users_with_multiple_songs
FROM event2 e
JOIN (
    SELECT sessionId, COUNT(*) AS song_count_per_session
    FROM event2
    WHERE page = 'NextSong'
    GROUP BY sessionId
) subquery
ON e.sessionId = subquery.sessionId;

/*
Business Meaning: This query calculates the percentage of users2 who listen to more than one song2 in a single session.
 It helps assess user engagement and whether users2 are exploring multiple songs2 during their sessions or just listening to a single track2.
*/

















----------- query 6 Most Popular Locations for Song2 Streaming


SELECT location, COUNT(*) AS play_count
FROM event2
WHERE page = 'NextSong'
GROUP BY location
ORDER BY play_count DESC
LIMIT 5;

/*Business Meaning: This query identifies the top 5 locations (based on user location information) where users2 stream songs2 the most.
 It can be used for targeted advertising or localizing content.
*/
















----------- query 7. Frequency of Page Visits by User Level

SELECT level, page, COUNT(*) AS visit_count
FROM event2
GROUP BY level, page;


/* Business Meaning: This query provides a breakdown of page visits by user level2 (free or paid).
 It helps understand how different user levels2 interact with different pages on the platform2.
*/

















--------  query 8 Most Popular Methods for Accessing the Service

SELECT method, COUNT(*) AS access_count
FROM event2
GROUP BY method
ORDER BY access_count DESC;

/*

Business Meaning: This query helps in understanding the most popular methods users2 use to access the music streaming service2 (e.g., mobile app, web browser).
 This insight can influence the development of platform-specific features.
*/
