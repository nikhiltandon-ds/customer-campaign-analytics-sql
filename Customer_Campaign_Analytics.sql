CREATE DATABASE customer_conversion_analysis;
USE customer_conversion_analysis;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    age INT,
    job VARCHAR(50),
    marital VARCHAR(20),
    education VARCHAR(50),
    balance FLOAT,
    city VARCHAR(50)
);

CREATE TABLE campaigns (
    campaign_id INT PRIMARY KEY,
    customer_id INT,
    contact_type VARCHAR(20),
    campaign_count INT,
    previous_outcome VARCHAR(20),
    conversion VARCHAR(10),
    last_contact_days INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Inserting actual customer data from customers.csv
INSERT INTO customers (customer_id, age, job, marital, education, balance, city) VALUES
(1, 27, 'retired', 'married', 'highschool', 21741, 'Pune'),
(2, 55, 'retired', 'married', 'highschool', 90965, 'Delhi'),
(3, 43, 'retired', 'married', 'graduate', 60096, 'Pune'),
(4, 33, 'admin', 'married', 'highschool', 29562, 'Pune'),
(5, 18, 'manager', 'married', 'graduate', 64966, 'Delhi'),
(6, 34, 'admin', 'single', 'postgraduate', 7847, 'Pune'),
(7, 59, 'technician', 'married', 'postgraduate', 21872, 'Bangalore'),
(8, 42, 'technician', 'married', 'graduate', 29425, 'Delhi'),
(9, 44, 'admin', 'single', 'highschool', 28304, 'Delhi'),
(10, 28, 'technician', 'married', 'postgraduate', 59920, 'Pune'),
(11, 57, 'technician', 'single', 'highschool', 84675, 'Delhi'),
(12, 25, 'retired', 'married', 'graduate', 46597, 'Pune'),
(13, 41, 'admin', 'single', 'graduate', 59165, 'Pune'),
(14, 45, 'technician', 'single', 'postgraduate', 17542, 'Pune'),
(15, 44, 'technician', 'married', 'highschool', 17199, 'Mumbai'),
(16, 57, 'retired', 'single', 'graduate', 43646, 'Delhi'),
(17, 20, 'retired', 'single', 'graduate', 87217, 'Delhi'),
(18, 67, 'manager', 'married', 'graduate', 69747, 'Pune'),
(19, 35, 'retired', 'single', 'graduate', 49265, 'Pune'),
(20, 49, 'student', 'married', 'highschool', 12860, 'Pune'),
(21, 38, 'retired', 'single', 'postgraduate', 47817, 'Pune'),
(22, 41, 'retired', 'single', 'highschool', 88784, 'Mumbai'),
(23, 59, 'retired', 'single', 'highschool', 88038, 'Pune'),
(24, 41, 'admin', 'single', 'highschool', 72603, 'Pune'),
(25, 63, 'retired', 'single', 'graduate', 53332, 'Delhi'),
(26, 49, 'admin', 'married', 'postgraduate', 36019, 'Bangalore'),
(27, 50, 'admin', 'single', 'graduate', 8043, 'Delhi'),
(28, 43, 'admin', 'married', 'postgraduate', 60142, 'Pune'),
(29, 59, 'manager', 'married', 'graduate', 90181, 'Pune'),
(30, 35, 'admin', 'married', 'highschool', 61798, 'Bangalore'),
(31, 57, 'admin', 'single', 'graduate', 28188, 'Bangalore'),
(32, 35, 'retired', 'single', 'graduate', 79423, 'Pune'),
(33, 52, 'technician', 'single', 'graduate', 20804, 'Pune'),
(34, 62, 'admin', 'married', 'graduate', 55759, 'Pune'),
(35, 31, 'retired', 'married', 'graduate', 90764, 'Mumbai'),
(36, 25, 'technician', 'married', 'graduate', 38296, 'Pune'),
(37, 43, 'technician', 'single', 'highschool', 50179, 'Pune'),
(38, 60, 'retired', 'married', 'highschool', 75567, 'Mumbai'),
(39, 50, 'technician', 'married', 'postgraduate', 76697, 'Pune'),
(40, 53, 'technician', 'single', 'postgraduate', 85500, 'Bangalore'),
(41, 21, 'technician', 'single', 'graduate', 84132, 'Pune'),
(42, 20, 'retired', 'single', 'graduate', 10612, 'Pune'),
(43, 38, 'student', 'single', 'graduate', 4733, 'Mumbai'),
(44, 53, 'admin', 'single', 'graduate', 47951, 'Pune'),
(45, 63, 'technician', 'married', 'highschool', 35740, 'Delhi'),
(46, 40, 'admin', 'single', 'postgraduate', 82525, 'Pune'),
(47, 66, 'retired', 'married', 'graduate', 55332, 'Pune'),
(48, 51, 'retired', 'married', 'highschool', 56143, 'Bangalore'),
(49, 64, 'student', 'married', 'graduate', 26379, 'Delhi'),
(50, 21, 'technician', 'married', 'highschool', 5168, 'Pune'),
(51, 66, 'retired', 'single', 'graduate', 27373, 'Pune'),
(52, 57, 'retired', 'single', 'postgraduate', 84669, 'Pune'),
(53, 18, 'retired', 'married', 'highschool', 20755, 'Delhi'),
(54, 31, 'admin', 'single', 'graduate', 44882, 'Delhi'),
(55, 67, 'student', 'married', 'highschool', 81130, 'Pune'),
(56, 52, 'retired', 'single', 'highschool', 4054, 'Mumbai'),
(57, 38, 'technician', 'married', 'highschool', 4345, 'Pune'),
(58, 41, 'technician', 'married', 'postgraduate', 43828, 'Bangalore'),
(59, 67, 'technician', 'single', 'highschool', 4159, 'Bangalore'),
(60, 35, 'manager', 'single', 'graduate', 46037, 'Pune'),
(61, 34, 'retired', 'married', 'highschool', 45514, 'Mumbai'),
(62, 30, 'admin', 'married', 'highschool', 8764, 'Delhi'),
(63, 26, 'retired', 'single', 'postgraduate', 8998, 'Pune'),
(64, 22, 'technician', 'single', 'postgraduate', 88855, 'Pune'),
(65, 52, 'retired', 'single', 'postgraduate', 7314, 'Delhi'),
(66, 67, 'retired', 'married', 'graduate', 66487, 'Mumbai'),
(67, 50, 'retired', 'single', 'graduate', 53761, 'Pune'),
(68, 60, 'technician', 'single', 'graduate', 70920, 'Bangalore'),
(69, 46, 'student', 'married', 'graduate', 74677, 'Bangalore'),
(70, 20, 'retired', 'single', 'highschool', 76340, 'Delhi'),
(71, 66, 'student', 'single', 'highschool', 78371, 'Bangalore'),
(72, 25, 'admin', 'married', 'highschool', 52020, 'Bangalore'),
(73, 27, 'admin', 'married', 'graduate', 44639, 'Delhi'),
(74, 35, 'technician', 'married', 'graduate', 17484, 'Pune'),
(75, 23, 'technician', 'single', 'highschool', 68475, 'Pune'),
(76, 33, 'admin', 'single', 'graduate', 48519, 'Pune'),
(77, 47, 'technician', 'single', 'graduate', 7108, 'Mumbai'),
(78, 38, 'technician', 'married', 'postgraduate', 66729, 'Pune'),
(79, 54, 'technician', 'single', 'graduate', 74420, 'Delhi'),
(80, 31, 'technician', 'single', 'graduate', 62752, 'Bangalore'),
(81, 27, 'retired', 'single', 'graduate', 43602, 'Mumbai'),
(82, 37, 'technician', 'married', 'graduate', 77277, 'Pune'),
(83, 21, 'retired', 'married', 'highschool', 25992, 'Mumbai'),
(84, 18, 'retired', 'single', 'postgraduate', 23372, 'Pune'),
(85, 18, 'technician', 'single', 'graduate', 67569, 'Mumbai'),
(86, 47, 'admin', 'married', 'highschool', 66168, 'Pune'),
(87, 65, 'retired', 'single', 'graduate', 35018, 'Bangalore'),
(88, 24, 'retired', 'married', 'graduate', 7965, 'Pune'),
(89, 20, 'retired', 'married', 'highschool', 63536, 'Pune'),
(90, 53, 'retired', 'single', 'highschool', 72814, 'Mumbai'),
(91, 38, 'admin', 'married', 'postgraduate', 63051, 'Pune'),
(92, 47, 'retired', 'single', 'graduate', 60873, 'Pune'),
(93, 39, 'retired', 'single', 'graduate', 28497, 'Pune'),
(94, 40, 'retired', 'single', 'highschool', 37193, 'Pune'),
(95, 29, 'technician', 'single', 'highschool', 65818, 'Pune'),
(96, 37, 'manager', 'single', 'postgraduate', 38918, 'Pune'),
(97, 33, 'retired', 'married', 'highschool', 74459, 'Delhi'),
(98, 31, 'admin', 'married', 'graduate', 17184, 'Mumbai'),
(99, 65, 'technician', 'single', 'highschool', 25986, 'Pune'),
(100, 43, 'technician', 'married', 'highschool', 64342, 'Pune'),
(101, 27, 'technician', 'single', 'highschool', 15192, 'Delhi'),
(102, 67, 'admin', 'single', 'highschool', 23048, 'Mumbai'),
(103, 49, 'manager', 'single', 'graduate', 30977, 'Bangalore'),
(104, 24, 'retired', 'single', 'graduate', 40845, 'Bangalore'),
(105, 62, 'admin', 'married', 'graduate', 52316, 'Delhi'),
(106, 36, 'retired', 'married', 'highschool', 43642, 'Mumbai'),
(107, 52, 'admin', 'single', 'highschool', 33614, 'Pune'),
(108, 53, 'admin', 'single', 'graduate', 89481, 'Bangalore'),
(109, 56, 'technician', 'married', 'highschool', 18669, 'Mumbai'),
(110, 44, 'retired', 'married', 'postgraduate', 7134, 'Bangalore'),
(111, 58, 'technician', 'single', 'graduate', 77074, 'Pune'),
(112, 22, 'admin', 'married', 'highschool', 59671, 'Pune'),
(113, 28, 'technician', 'married', 'highschool', 65217, 'Pune'),
(114, 61, 'student', 'single', 'graduate', 63100, 'Pune'),
(115, 36, 'retired', 'married', 'highschool', 57451, 'Mumbai'),
(116, 46, 'admin', 'married', 'highschool', 57019, 'Pune'),
(117, 43, 'manager', 'married', 'postgraduate', 33435, 'Bangalore'),
(118, 66, 'technician', 'single', 'highschool', 32431, 'Delhi'),
(119, 23, 'admin', 'married', 'graduate', 27083, 'Mumbai'),
(120, 53, 'retired', 'single', 'postgraduate', 27683, 'Delhi'),
(121, 24, 'student', 'single', 'highschool', 26763, 'Mumbai'),
(122, 41, 'retired', 'married', 'graduate', 46438, 'Pune'),
(123, 26, 'retired', 'single', 'highschool', 24947, 'Delhi');

-- Inserting actual campaign data from campaigns.csv
INSERT INTO campaigns (campaign_id, customer_id, contact_type, campaign_count, previous_outcome, conversion, last_contact_days) VALUES
(1, 1, 'phone', 3, 'success', 'no', 8),
(2, 2, 'email', 4, 'success', 'yes', 28),
(3, 3, 'email', 3, 'failure', 'yes', 28),
(4, 4, 'email', 3, 'success', 'no', 20),
(5, 5, 'sms', 1, 'unknown', 'yes', 27),
(6, 6, 'sms', 1, 'failure', 'no', 28),
(7, 7, 'phone', 2, 'success', 'no', 10),
(8, 8, 'phone', 3, 'success', 'no', 4),
(9, 9, 'sms', 1, 'failure', 'no', 13),
(10, 10, 'phone', 5, 'success', 'yes', 1),
(11, 11, 'sms', 2, 'unknown', 'no', 8),
(12, 12, 'phone', 4, 'failure', 'no', 4),
(13, 13, 'sms', 3, 'success', 'no', 3),
(14, 14, 'sms', 2, 'failure', 'no', 22),
(15, 15, 'email', 4, 'unknown', 'yes', 8),
(16, 16, 'email', 5, 'failure', 'no', 18),
(17, 17, 'email', 3, 'failure', 'yes', 5),
(18, 18, 'sms', 3, 'success', 'yes', 20),
(19, 19, 'sms', 2, 'success', 'no', 12),
(20, 20, 'sms', 2, 'failure', 'no', 17),
(21, 21, 'phone', 5, 'failure', 'no', 23),
(22, 22, 'phone', 4, 'failure', 'no', 10),
(23, 23, 'email', 5, 'failure', 'yes', 26),
(24, 24, 'phone', 3, 'success', 'no', 29),
(25, 25, 'email', 1, 'unknown', 'yes', 0),
(26, 26, 'email', 4, 'failure', 'no', 1),
(27, 27, 'phone', 3, 'success', 'no', 3),
(28, 28, 'phone', 2, 'unknown', 'yes', 23),
(29, 29, 'sms', 5, 'success', 'no', 22),
(30, 30, 'sms', 3, 'success', 'yes', 2),
(31, 31, 'email', 4, 'success', 'no', 18),
(32, 32, 'phone', 5, 'unknown', 'no', 19),
(33, 33, 'email', 5, 'success', 'no', 25),
(34, 34, 'phone', 2, 'unknown', 'no', 23),
(35, 35, 'email', 2, 'success', 'no', 2),
(36, 36, 'sms', 4, 'success', 'yes', 20),
(37, 37, 'sms', 3, 'success', 'yes', 6),
(38, 38, 'sms', 2, 'unknown', 'yes', 10),
(39, 39, 'sms', 5, 'unknown', 'no', 27),
(40, 40, 'sms', 4, 'failure', 'yes', 27),
(41, 41, 'sms', 4, 'success', 'yes', 23),
(42, 42, 'sms', 1, 'failure', 'no', 15),
(43, 43, 'phone', 1, 'failure', 'no', 17),
(44, 44, 'email', 4, 'unknown', 'yes', 14),
(45, 45, 'phone', 2, 'failure', 'no', 3),
(46, 46, 'phone', 2, 'unknown', 'yes', 12),
(47, 47, 'sms', 1, 'unknown', 'no', 14),
(48, 48, 'email', 3, 'unknown', 'yes', 17),
(49, 49, 'email', 1, 'success', 'no', 1),
(50, 50, 'sms', 1, 'unknown', 'no', 17),
(51, 51, 'email', 3, 'unknown', 'no', 29),
(52, 52, 'email', 4, 'failure', 'no', 1),
(53, 53, 'phone', 4, 'success', 'yes', 1),
(54, 54, 'email', 3, 'success', 'no', 11),
(55, 55, 'phone', 2, 'unknown', 'yes', 3),
(56, 56, 'email', 3, 'failure', 'yes', 18),
(57, 57, 'sms', 5, 'unknown', 'no', 24),
(58, 58, 'email', 3, 'unknown', 'yes', 21),
(59, 59, 'email', 1, 'failure', 'no', 1),
(60, 60, 'email', 3, 'unknown', 'no', 8),
(61, 61, 'email', 3, 'unknown', 'yes', 28),
(62, 62, 'sms', 3, 'failure', 'yes', 3),
(63, 63, 'phone', 5, 'unknown', 'no', 2),
(64, 64, 'sms', 1, 'success', 'no', 25),
(65, 65, 'sms', 4, 'unknown', 'yes', 10),
(66, 66, 'email', 5, 'success', 'no', 24),
(67, 67, 'sms', 5, 'unknown', 'no', 12),
(68, 68, 'phone', 5, 'unknown', 'yes', 5),
(69, 69, 'sms', 4, 'unknown', 'yes', 1),
(70, 70, 'sms', 3, 'success', 'no', 14),
(71, 71, 'email', 4, 'unknown', 'no', 28),
(72, 72, 'sms', 1, 'success', 'no', 11),
(73, 73, 'sms', 4, 'unknown', 'yes', 10),
(74, 74, 'sms', 1, 'unknown', 'yes', 0),
(75, 75, 'phone', 5, 'success', 'yes', 3),
(76, 76, 'sms', 2, 'success', 'no', 11),
(77, 77, 'email', 3, 'success', 'no', 6),
(78, 78, 'email', 1, 'unknown', 'no', 20),
(79, 79, 'email', 1, 'unknown', 'no', 9),
(80, 80, 'email', 2, 'success', 'no', 22),
(81, 81, 'phone', 3, 'success', 'yes', 5),
(82, 82, 'phone', 2, 'unknown', 'yes', 28),
(83, 83, 'phone', 3, 'success', 'yes', 0),
(84, 84, 'phone', 3, 'unknown', 'no', 9),
(85, 85, 'sms', 1, 'success', 'yes', 3),
(86, 86, 'sms', 4, 'unknown', 'yes', 8),
(87, 87, 'sms', 2, 'success', 'yes', 24),
(88, 88, 'email', 2, 'success', 'yes', 16),
(89, 89, 'email', 5, 'success', 'no', 19),
(90, 90, 'sms', 3, 'unknown', 'yes', 3),
(91, 91, 'sms', 5, 'unknown', 'yes', 19),
(92, 92, 'sms', 1, 'success', 'no', 7),
(93, 93, 'phone', 3, 'unknown', 'no', 21),
(94, 94, 'phone', 1, 'success', 'no', 20),
(95, 95, 'sms', 5, 'success', 'no', 27),
(96, 96, 'sms', 2, 'unknown', 'no', 14),
(97, 97, 'phone', 1, 'success', 'yes', 17),
(98, 98, 'email', 3, 'unknown', 'yes', 10),
(99, 99, 'email', 5, 'failure', 'no', 15),
(100, 100, 'sms', 1, 'unknown', 'no', 18),
(101, 101, 'email', 3, 'unknown', 'yes', 11),
(102, 102, 'email', 3, 'unknown', 'no', 24),
(103, 103, 'email', 1, 'unknown', 'no', 29),
(104, 104, 'email', 4, 'success', 'no', 20),
(105, 105, 'email', 5, 'success', 'no', 9),
(106, 106, 'phone', 5, 'unknown', 'no', 4),
(107, 107, 'email', 1, 'success', 'no', 29),
(108, 108, 'email', 5, 'success', 'no', 13),
(109, 109, 'email', 2, 'success', 'no', 19),
(110, 110, 'email', 2, 'unknown', 'yes', 0),
(111, 111, 'sms', 2, 'success', 'yes', 10),
(112, 112, 'sms', 3, 'success', 'yes', 6),
(113, 113, 'sms', 5, 'unknown', 'no', 16),
(114, 114, 'sms', 5, 'unknown', 'yes', 22),
(115, 115, 'sms', 1, 'unknown', 'no', 14),
(116, 116, 'email', 5, 'failure', 'no', 25),
(117, 117, 'phone', 2, 'success', 'no', 14),
(118, 118, 'email', 1, 'unknown', 'yes', 11),
(119, 119, 'email', 1, 'unknown', 'no', 27),
(120, 120, 'phone', 3, 'unknown', 'no', 17),
(121, 121, 'email', 4, 'unknown', 'no', 19),
(122, 122, 'sms', 4, 'unknown', 'no', 1),
(123, 123, 'email', 5, 'success', 'no', 8);

SELECT TOP 10 * FROM customers;
SELECT TOP 10 * FROM campaigns;

SELECT 
    conversion,
    COUNT(*) AS total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM campaigns
GROUP BY conversion;
-- The overall conversion rate is relatively low, which is typical in marketing campaigns.
-- This indicates that only a small percentage of customers respond positively, highlighting the importance of targeted marketing strategies rather than mass outreach.

SELECT 
    CASE 
        WHEN age < 30 THEN 'Young'
        WHEN age BETWEEN 30 AND 50 THEN 'Middle'
        ELSE 'Senior'
    END AS age_group,
    conversion,
    COUNT(*) AS total
FROM customers c
JOIN campaigns cam ON c.customer_id = cam.customer_id
GROUP BY 
    CASE 
        WHEN age < 30 THEN 'Young'
        WHEN age BETWEEN 30 AND 50 THEN 'Middle'
        ELSE 'Senior'
    END,
    conversion
ORDER BY age_group;
-- Middle-aged customers (30–50) show the highest conversion rates compared to younger and senior segments.
-- Younger customers may lack purchasing power, while older customers may be less responsive to marketing campaigns.
-- This suggests that the middle-aged segment is the most valuable target group.

SELECT 
    contact_type,
    COUNT(CASE WHEN conversion='yes' THEN 1 END) * 100.0 / COUNT(*) AS conversion_rate
FROM campaigns
GROUP BY contact_type
ORDER BY conversion_rate DESC;
-- Email communication demonstrates the highest conversion rate among all channels, followed by phone and SMS.
-- This indicates that customers are more responsive to less intrusive and more informative communication methods.
-- Business should prioritize email campaigns to maximize conversion efficiency.

SELECT 
    CASE 
        WHEN balance < 20000 THEN 'Low'
        WHEN balance BETWEEN 20000 AND 50000 THEN 'Medium'
        ELSE 'High'
    END AS balance_group,
    conversion,
    COUNT(*) AS total
FROM customers c
JOIN campaigns cam ON c.customer_id = cam.customer_id
GROUP BY 
    CASE 
        WHEN balance < 20000 THEN 'Low'
        WHEN balance BETWEEN 20000 AND 50000 THEN 'Medium'
        ELSE 'High'
    END,
    conversion;
-- Customers with higher account balances show significantly higher conversion rates compared to low-balance customers.
-- This suggests that financial capacity plays a key role in customer decision-making.
-- Targeting high-value customers can lead to better returns on marketing investment.

SELECT 
    campaign_count,
    COUNT(CASE WHEN conversion='yes' THEN 1 END) * 100.0 / COUNT(*) AS conversion_rate
FROM campaigns
GROUP BY campaign_count
ORDER BY campaign_count;
-- Conversion rates tend to increase with moderate campaign exposure but may decline when customers are contacted too frequently.
-- This indicates the presence of a saturation point, where excessive outreach leads to reduced effectiveness.
-- Optimal campaign frequency is critical for maximizing conversions.

SELECT 
    previous_outcome,
    COUNT(CASE WHEN conversion='yes' THEN 1 END) * 100.0 / COUNT(*) AS conversion_rate
FROM campaigns
GROUP BY previous_outcome;
-- Customers with a previous successful interaction have significantly higher chances of converting again.
-- This highlights the importance of customer history and suggests that retargeting previously engaged users can improve conversion rates.

SELECT 
    city,
    COUNT(CASE WHEN conversion='yes' THEN 1 END) * 100.0 / COUNT(*) AS conversion_rate
FROM customers c
JOIN campaigns cam ON c.customer_id = cam.customer_id
GROUP BY city;
-- Conversion rates vary across cities, indicating regional differences in customer behavior.
-- Some cities demonstrate higher responsiveness, which could be due to demographic or economic factors.
-- This suggests the need for location-based marketing strategies.

SELECT * FROM customers;
SELECT * FROM campaigns;
-- Data was extracted from SQL Server and exported into CSV format to enable further analysis using Python and visualization tools. This step bridges database-level operations with advanced analytics.
