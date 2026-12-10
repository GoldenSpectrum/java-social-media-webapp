CREATE DATABASE IF NOT EXISTS SocialDB;
USE SocialDB;

CREATE TABLE IF NOT EXISTS follows (
    user_name VARCHAR(50) PRIMARY KEY,
    follow1 VARCHAR(50),
    follow2 VARCHAR(50),
    follow3 VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS posts (
    user_name VARCHAR(50) PRIMARY KEY,
    post1 TEXT,
    post2 TEXT,
    post3 TEXT,
    post4 TEXT,
    post5 TEXT
);

INSERT INTO follows (user_name, follow1, follow2, follow3) 
VALUES ('user1', 'user2', 'user3', 'user4'),
       ('user2', 'user1', 'user4', NULL),
       ('user3', 'user1', NULL, NULL);

INSERT INTO posts (user_name, post1, post2, post3, post4, post5) 
VALUES ('user1', 'Post 1 from user1', 'Post 2 from user1', 'Post 3 from user1', 'Post 4 from user1', 'Post 5 from user1'),
       ('user2', 'Post 1 from user2', 'Post 2 from user2', 'Post 3 from user2', NULL, NULL),
       ('user3', 'User3 checking in!', NULL, NULL, NULL, NULL),
       ('user4', 'User4 says hi!', NULL, NULL, NULL, NULL);

CREATE TABLE IF NOT EXISTS account (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    user_role ENUM('user', 'admin', 'super admin') NOT NULL
);

INSERT INTO account (user_name, password, user_role) VALUES 
('user', 'test123', 'user'),
('admin', 'test123', 'admin'),
('spadmin', 'test123', 'super admin'), 
('user1', 'test123', 'user'),
('admin1', 'test123', 'admin'),
('spadmin1', 'test123', 'super admin'), 
('user2', 'test123', 'user'),
('admin2', 'test123', 'admin'),
('spadmin2', 'test123', 'super admin'), 
('user3', 'test123', 'user'),
('admin3', 'test123', 'admin'),
('spadmin3', 'test123', 'super admin'), 
('user4', 'test123', 'user'),
('admin4', 'test123', 'admin'),
('spadmin4', 'test123', 'super admin');

CREATE TABLE messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO messages (username, message) VALUES
('user1', 'I am having trouble logging in.'),
('user2', 'How do I reset my password?'),
('user3', 'Can I change my email address?'),
('user4', 'The website is running slow for me.'),
('user5', 'Where can I update my profile details?'),
('user6', 'I received an error while posting.'),
('user7', 'How can I contact support?'),
('user8', 'Is there a way to delete my account?'),
('user9', 'I forgot my username, what should I do?'),
('user10', 'How do I enable two-factor authentication?');
