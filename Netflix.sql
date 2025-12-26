CREATE DATABASE NetflixDB;

USE NetflixDB;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    registration_date DATE NOT NULL,
    plan ENUM('Basic', 'Standard', 'Premium') DEFAULT 'Basic'
);

CREATE TABLE Movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    genre VARCHAR(100) NOT NULL,
    release_year YEAR NOT NULL,
    rating DECIMAL(3, 1) NOT NULL
);

CREATE TABLE WatchHistory (
    watch_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    movie_id INT,
    watched_date DATE NOT NULL,
    completion_percentage INT CHECK (completion_percentage >= 0 AND completion_percentage <= 100),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);

CREATE TABLE Reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    user_id INT,
    review_text TEXT,
    rating DECIMAL(2, 1) CHECK (rating >= 0 AND rating <= 5),
    review_date DATE NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

INSERT INTO Users (name, email, registration_date, plan) 
VALUES
('John Doe', 'john.doe@example.com', '2024-01-10', 'Premium'),
('Jane Smith', 'jane.smith@example.com', '2024-01-15', 'Standard'),
('Alice Johnson', 'alice.johnson@example.com', '2024-02-01', 'Basic'),
('Bob Brown', 'bob.brown@example.com', '2024-02-20', 'Premium');

INSERT INTO Movies (title, genre, release_year, rating) 
VALUES
('Stranger Things', 'Drama', 2016, 8.7),
('Breaking Bad', 'Crime', 2008, 9.5),
('The Crown', 'History', 2016, 8.6),
('The Witcher', 'Fantasy', 2019, 8.2),
('Black Mirror', 'Sci-Fi', 2011, 8.8);

INSERT INTO WatchHistory (user_id, movie_id, watched_date, completion_percentage) 
VALUES
(1, 1, '2024-02-05', 100),
(2, 2, '2024-02-06', 80),
(3, 3, '2024-02-10', 50),
(4, 4, '2024-02-15', 100),
(1, 5, '2024-02-18', 90);

INSERT INTO Reviews (movie_id, user_id, review_text, rating, review_date) 
VALUES
(1, 1, 'Amazing storyline and great characters!', 4.5, '2024-02-07'),
(2, 2, 'Intense and thrilling!', 5.0, '2024-02-08'),
(3, 3, 'Good show, but slow at times.', 3.5, '2024-02-12'),
(4, 4, 'Fantastic visuals and acting.', 4.8, '2024-02-16');

SELECT * FROM Users;
SELECT * FROM Movies;
SELECT * FROM WatchHistory;
SELECT * FROM Reviews;


-- 1. List all users subscribed to the Premium plan:
SELECT name from Users where plan = 'Premium';

-- 2. Retrieve all movies in the Drama genre with a rating higher than 8.5:
SELECT title from Movies 
where rating > 8.5 AND genre = 'Drama';

-- 3. Find the average rating of all movies released after 2015:
SELECT avg(rating) as AverageRating from Movies where release_year > '2015';

-- 4. List the names of users who have watched the movie Stranger Things along with their completion percentage:
SELECT Users.name, WatchHistory.completion_percentage from Users join WatchHistory
on Users.user_id = WatchHistory.user_id
where WatchHistory.movie_id = 1;

-- 5. Find the name of the user(s) who rated a movie the highest among all reviews:
SELECT Users.name, Reviews.rating as Highest_rating from Users join Reviews
on Users.user_id = Reviews.user_id
where Reviews.rating = (select max(rating) from Reviews);

-- 6. Calculate the number of movies watched by each user and sort by the highest count:
Select Users.name, count(WatchHistory.user_id) as Movies_Watched from Users 
join WatchHistory on Users.user_id = WatchHistory.user_id 
group by WatchHistory.user_id
order by WatchHistory.user_id asc;

-- 7.List all movies watched by John Doe, including their genre, rating, and his completion percentage:
SELECT Users.name,  Movies.genre, Movies.rating, WatchHistory.completion_percentage
from Users join WatchHistory on WatchHistory.user_id =  Users.user_id
join Movies on WatchHistory.movie_id =  Movies.movie_id
where Users.name = 'John Doe';

-- 8.Update the movie's rating for Stranger Things:
UPDATE Movies set rating = '9.0' where title = 'Stranger Things';

-- 9.Remove all reviews for movies with a rating below 4.0:
DELETE from Reviews WHERE rating < 4.0;

-- 10. Fetch all users who have reviewed a movie but have not watched it completely (completion percentage < 100):
SELECT Users.name, Reviews.rating, WatchHistory.completion_percentage from Users join Reviews
on Users.user_id = Reviews.user_id
join WatchHistory on WatchHistory.movie_id = Reviews.movie_id
where WatchHistory.completion_percentage < 100;

-- 11. List all movies watched by John Doe along with their genre and his completion percentage:
SELECT Users.name,  Movies.genre, Movies.rating, WatchHistory.completion_percentage
from Users join WatchHistory on WatchHistory.user_id =  Users.user_id
join Movies on WatchHistory.movie_id =  Movies.movie_id
where Users.name = 'John Doe';

-- 12.Retrieve all users who have reviewed the movie Stranger Things, including their review text and rating:
SELECT Users.name, Reviews.review_text, Reviews.rating from Users join Reviews
on Reviews.user_id =  Users.user_id
where Reviews.movie_id = 1;

-- 13. Fetch the watch history of all users, including their name, email, movie title, genre, watched date, and completion percentage:
SELECT Users.name, Users.email, Movies.title, Movies.genre, WatchHistory.watched_date, WatchHistory.completion_percentage
from Users join WatchHistory on WatchHistory.user_id =  Users.user_id
join Movies on WatchHistory.movie_id =  Movies.movie_id;

-- 14.List all movies along with the total number of reviews and average rating for each movie, including only movies with at least two reviews:
SELECT Movies.title, count(Reviews.review_id) as ReviewCount, avg(Reviews.rating) as AverageRating
from Movies join Reviews on Movies.movie_id =  Reviews.movie_id
Group by Movies.movie_id
Having count(Reviews.review_id) >= 2;
