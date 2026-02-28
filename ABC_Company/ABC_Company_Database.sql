/*
-- Author: Gabriel
-- Last update: February 27, 2026
-- Title: ABC Company Database
Description:
This is a non-real company database. Created and used for academica and practical purposes.
Feel free to use it without any restriction!
Follow me on github: gabi64309
*/
-- Create database
CREATE DATABASE abc_company;
-- Use the database
USE abc_company;
-- Create tables
-- "Country" saves all countries
CREATE TABLE Country (
 country_code INT NOT NULL AUTO_INCREMENT, PRIMARY KEY(country_code),
 country_name VARCHAR(100) NOT NULL,
 phone_code VARCHAR(100) NOT NULL
);
-- 'Customer' is the table for storing our clients' information
CREATE TABLE Customer (
 customer_id INT NOT NULL AUTO_INCREMENT, PRIMARY KEY(customer_id),
 country_code INT NOT NULL, FOREIGN KEY(country_code) REFERENCES Country(country_code),
 customer_firstName VARCHAR(100) NOT NULL,
 customer_lastName VARCHAR(100) NOT NULL,
 customer_phone VARCHAR(100) NOT NULL,
 customer_email VARCHAR(150) NOT NULL
);
-- 'DataCenter' have the information of our data centers
CREATE TABLE DataCenter (
 dataCenter_id INT NOT NULL AUTO_INCREMENT, PRIMARY KEY(dataCenter_id),
 country_code INT NOT NULL, FOREIGN KEY(country_code) REFERENCES Country(country_code),
 dataCenter_name VARCHAR(150) NOT NULL
);
-- Insert registers
INSERT INTO Country(country_name, phone_code) VALUES
('Panama', '+507'),
('Colombia', '+57'),
('Salvador', '+503'),
('United States', '+1'),
('England', '+44'),
('Canada', '+1'),
('Poland', '+48'),
('Spain', '+34'),
('Scotland', '+44'),
('Turkey', '+90'),
('Mexico', '+52'),
('Germany', '+49'),
('Czechia', '+420');
INSERT INTO Customer(country_code, customer_firstName, customer_lastName, customer_phone, customer_email) VALUES
(1, 'Gabriel', 'Suason', '67665231', 'gabi@gmail.com'),
(4, 'Mary', 'Scott', '1203945', 'Mary@hotmail.com'),
(5, 'Liam', 'Power', '234234324234', 'Liam@cam.uk'),
(11, 'Mario', 'Vergara', '24242424', 'mario@gmail.com'),
(5, 'Logan', 'Summers', '45345345534', 'loganSummers1@ox.ac.uk'),
(8, 'Lucas', 'Ruiz', '547567588989', 'lucasRuiz2@ub.es'),
(4, 'Scott', 'Finn', '242423424', 'scottFinn3@harvard.edu'),
(4, 'Michael', 'Winters', '82732372131', 'michaelWinters@yale.edu');
INSERT INTO DataCenter(country_code, dataCenter_name) VALUES
(12, 'GE DATA1'),
(4, 'US DATA1'),
(4, 'US DATA2'),
(1, 'PA DATA1'),
(5, 'ENG DATA1');
/*
-- Keys for queries:
-- "c" for table "Costumer"
-- "p" for table "Country"
-- "d" for table "DataCenter"
*/
-- "JOIN" queries
SELECT 
    c.customer_id,
    c.customer_firstName,
    c.customer_lastName,
    p.country_name AS customer_country,
    d.dataCenter_name,
    p2.country_name AS dataCenter_country,
    c2.customer_firstName AS same_country_customer

FROM Customer c

-- JOIN Customer-Country
INNER JOIN Country p 
    ON c.country_code = p.country_code

-- JOIN Country-DataCenter
LEFT JOIN DataCenter d 
    ON p.country_code = d.country_code

-- JOIN DataCenter-Country
LEFT JOIN Country p2 
    ON d.country_code = p2.country_code

-- Second reference Customer-Country
INNER JOIN Country p3 
    ON c.country_code = p3.country_code

-- Other reference DataCenter-Country
LEFT JOIN Country p4 
    ON d.country_code = p4.country_code

-- Self JOIN Customer (costumers from the same country)
LEFT JOIN Customer c2 
    ON c.country_code = c2.country_code
    AND c.customer_id <> c2.customer_id

ORDER BY 
    p.country_name ASC,
    c.customer_lastName ASC;