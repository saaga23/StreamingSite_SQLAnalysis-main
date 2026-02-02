-- creating tables and assigning datatype for event

CREATE TABLE event2 (
    artist VARCHAR(255),
    auth VARCHAR(255),
    firstName VARCHAR(255),
    gender CHAR(1),
    itemInSession INT,
    lastName VARCHAR(255),
    length DECIMAL(10, 4),
    level VARCHAR(255),
    location VARCHAR(255),
    method VARCHAR(255),
    page VARCHAR(255),
    registration BIGINT,
    sessionId INT,
    song VARCHAR(255),
    status VARCHAR(255),
    ts BIGINT,
    userAgent TEXT,  -- Use TEXT for potentially long user agent strings
    userId INT
);



SELECT *
FROM event;

-- creating tables and assigning datatype for song

CREATE TABLE song2(
    artist_id VARCHAR(255),
    artist_latitude DECIMAL(10,5),
    artist_location VARCHAR(255),
    artist_longitude DECIMAL(10,5),
    artist_name VARCHAR(255),
    duration DECIMAL(10,5),
    num_songs INT,
    song_id VARCHAR(255),
    title VARCHAR(255),
    year YEAR
);

ALTER TABLE song MODIFY COLUMN year YEAR;





SELECT *
FROM song2;

SELECT*
FROM event2;