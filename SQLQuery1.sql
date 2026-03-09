CREATE DATABASE INSTAGRAM;
USE INSTAGRAM;
-- 1. Users Table
CREATE TABLE users (
    user_id INT PRIMARY KEY IDENTITY(1,1),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100),
    bio TEXT,
    created_at DATETIME DEFAULT GETDATE()
);

-- 2. Posts Table
CREATE TABLE posts (
    post_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT,
    caption TEXT,
    image_url VARCHAR(255),
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 3. Likes Table
CREATE TABLE likes (
    like_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT,
    post_id INT,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id)
);

-- 4. Comments Table
CREATE TABLE comments (
    comment_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT,
    post_id INT,
    comment_text TEXT,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id)
);

-- 5. Follows Table
CREATE TABLE follows (
    follower_id INT,
    followee_id INT,
    created_at DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (follower_id, followee_id),
    FOREIGN KEY (follower_id) REFERENCES users(user_id),
    FOREIGN KEY (followee_id) REFERENCES users(user_id)
);

-- 6. Hashtags Table
CREATE TABLE hashtags (
    hashtag_id INT PRIMARY KEY IDENTITY(1,1),
    tag_name VARCHAR(50) UNIQUE NOT NULL
);

-- 7. Post_Hashtags Junction Table
CREATE TABLE post_hashtags (
    post_id INT,
    hashtag_id INT,
    PRIMARY KEY (post_id, hashtag_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (hashtag_id) REFERENCES hashtags(hashtag_id)
);
-- Insert Users
INSERT INTO users (username, email, bio) VALUES
('rahul_sharma', 'rahul@gmail.com', 'Photographer & traveler'),
('priya_k', 'priya@gmail.com', 'Foodie | Mumbai'),
('dev_codes', 'dev@gmail.com', 'Software dev by day'),
('sneha_art', 'sneha@gmail.com', 'Digital artist'),
('arjun99', 'arjun@gmail.com', 'Fitness freak '),
('meera_writes', 'meera@gmail.com', 'Book lover & blogger'),
('karan_vlogs', 'karan@gmail.com', 'Content creator'),
('anya_travels', 'anya@gmail.com', 'Solo traveler '),
('rohit_clicks', 'rohit@gmail.com', 'Street photographer'),
('neha_bakes', 'neha@gmail.com', 'Pastry chef ');

-- Insert Posts
INSERT INTO posts (user_id, caption, image_url) VALUES
(1, 'Golden hour at Goa beach 🌅', 'goa_sunset.jpg'),
(2, 'Homemade biryani recipe!', 'biryani.jpg'),
(3, 'My new VS Code setup 💻', 'vscode.jpg'),
(4, 'New digital art - Forest Spirit', 'forest_art.jpg'),
(5, 'Morning workout done! 💪', 'gym.jpg'),
(1, 'Mountains calling again 🏔️', 'mountains.jpg'),
(6, 'Currently reading: Atomic Habits', 'book.jpg'),
(7, 'Behind the scenes of my vlog', 'vlog_bts.jpg'),
(2, 'Mango cheesecake attempt 🍰', 'cheesecake.jpg'),
(8, 'Sunrise from 4000m altitude!', 'sunrise.jpg'),
(9, 'Rainy day street shots 🌧️', 'street.jpg'),
(10, 'Croissants fresh out of oven!', 'croissant.jpg'),
(3, 'Built my first REST API today', 'api.jpg'),
(4, 'Watercolor sunset painting', 'watercolor.jpg'),
(5, 'New PR on bench press!', 'bench.jpg');

-- Insert Hashtags
INSERT INTO hashtags (tag_name) VALUES
('travel'), ('food'), ('fitness'),
('art'), ('technology'), ('photography'),
('books'), ('lifestyle'), ('cooking'), ('motivation');

-- Insert Post_Hashtags
INSERT INTO post_hashtags (post_id, hashtag_id) VALUES
(1,1),(1,6),(2,2),(2,9),(3,5),(4,4),
(5,3),(5,10),(6,1),(7,7),(8,8),(9,2),
(9,9),(10,1),(11,6),(12,9),(13,5),(14,4),(15,3);

-- Insert Likes
INSERT INTO likes (user_id, post_id) VALUES
(2,1),(3,1),(4,1),(5,1),(6,1),
(1,2),(3,2),(7,2),(8,2),
(1,3),(2,3),(4,3),
(1,4),(2,4),(5,4),(6,4),(7,4),
(2,5),(3,5),(4,5),(6,5),
(1,6),(2,6),(3,6),(4,6),(5,6),(7,6),
(1,7),(2,7),(5,7),
(1,8),(2,8),(3,8),(4,8),
(1,9),(3,9),(5,9),(6,9),(7,9),
(1,10),(2,10),(3,10),(4,10),(5,10),(6,10),(8,10);

-- Insert Comments
INSERT INTO comments (user_id, post_id, comment_text) VALUES
(2,1,'Stunning shot! 😍'),
(3,1,'Which camera do you use?'),
(4,2,'Can you share the recipe?'),
(5,2,'Looks delicious!'),
(1,3,'Nice setup! What theme is that?'),
(2,4,'This is incredible art!'),
(1,5,'Inspiring! What is your routine?'),
(3,6,'Which mountains are these?'),
(4,7,'I love Atomic Habits!'),
(5,8,'Great content as always!'),
(1,9,'Love the cheesecake idea'),
(6,10,'Wow, breathtaking view!'),
(7,11,'Amazing street photography'),
(8,12,'These look so yummy 😋'),
(9,13,'Which framework did you use?'),
(10,14,'Beautiful colors!');

-- Insert Follows
INSERT INTO follows (follower_id, followee_id) VALUES
(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),
(1,2),(3,2),(5,2),(8,2),
(1,3),(2,3),(4,3),
(1,4),(2,4),(6,4),(7,4),
(2,5),(3,5),(1,5),
(1,6),(2,6),(4,6),
(1,7),(3,7),(5,7),(8,7),
(1,8),(2,8),(3,8),(4,8),(5,8),(6,8),(7,8);