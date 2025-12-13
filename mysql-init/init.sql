CREATE DATABASE IF NOT EXISTS dashboard_db;
USE dashboard_db;

-- Drop table if exists
DROP TABLE IF EXISTS user;

-- Create user table
CREATE TABLE user (
  id INT NOT NULL AUTO_INCREMENT,
  email VARCHAR(255),
  name VARCHAR(255),
  password VARCHAR(255),
  phone_no VARCHAR(255),
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert data
INSERT INTO user (id, email, name, password, phone_no) VALUES
(268,'aman@gmail.com','Aman Ullah','1234','12345678'),
(269,'hidayat@gmail.com','HIDAYAT ULLAH','4321','12345678'),
(270,'asim@gmail.com','Asim Munir','1122','12345678'),
(271,'yousafzai@gmail.com','Yousafzai','8888','2145'),
(272,'yousafzai@gmail.com','Yousafzai','8888','2145'),
(273,'asad@gmail.com','Asad','1234','0998877'),
(274,'khan@gmail.com','khan','1111','99887776'),
(275,'admin@gmail','HIDAYAT ULLAH','6666','8888'),
(276,'alpha@gmail.ocm','alpha','2389','99999999'),
(277,'','','','');

-- Drop sequence table if exists
DROP TABLE IF EXISTS user_seq;

-- Create sequence table
CREATE TABLE user_seq (
  next_val BIGINT
);

-- Insert sequence value
INSERT INTO user_seq (next_val) VALUES (351);

