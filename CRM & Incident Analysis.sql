# create the dataset
CREATE DATABASE crm_project;

# select the dataset
USE crm_project;

# create tables
CREATE TABLE tickets(
    ticket_id INT PRIMARY KEY,
    customer_id INT,
    issue_type VARCHAR(50),
    priority VARCHAR(20),
    status VARCHAR(20),
    created_date DATE,
    resolved_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE customers(
	customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    country VARCHAR(50),
    segment VARCHAR(30)
);
# insert the data into tables
INSERT INTO tickets(
	ticket_id, customer_id, issue_type, priority, status, created_date, resolved_date
) VALUES 
(1, 1, 'Bug', 'Critical', 'Resolved', '2024-01-05', '2024-01-06'),
(2, 2, 'Login Issue', 'High', 'Open', '2024-01-06', NULL),
(3, 1, 'Payment Issue', 'Medium', 'Resolved', '2024-01-07', '2024-01-08'),
(4, 3, 'Performance', 'High', 'Open', '2024-01-08', NULL),
(5, 4, 'Feature Request', 'Low', 'Resolved', '2024-01-09', '2024-01-10'),
(6, 2, 'Bug', 'Critical', 'Resolved', '2024-01-10', '2024-01-12'),
(7, 5, 'Performance', 'High', 'Open', '2024-01-11', NULL),
(8, 1, 'Payment Issue', 'Medium', 'Resolved', '2024-01-12', '2024-01-13'),
(9, 6, 'Login Issue', 'Medium', 'Resolved', '2024-01-13', '2024-01-14'),
(10, 3, 'Bug', 'High', 'Resolved', '2024-01-14', '2024-01-16'),
(11, 4, 'Performance', 'Medium', 'Open', '2024-01-15', NULL),
(12, 5, 'Payment Issue', 'Low', 'Resolved', '2024-01-16', '2024-01-17'),
(13, 2, 'Feature Request', 'Low', 'Resolved', '2024-01-17', '2024-01-18'),
(14, 6, 'Bug', 'Critical', 'Open', '2024-01-18', NULL),
(15, 1, 'Performance', 'High', 'Resolved', '2024-01-19', '2024-01-21'),
(16, 3, 'Login Issue', 'Medium', 'Resolved', '2024-01-20', '2024-01-21'),
(17, 4, 'Bug', 'High', 'Open', '2024-01-21', NULL),
(18, 5, 'Payment Issue', 'Medium', 'Resolved', '2024-01-22', '2024-01-23'),
(19, 6, 'Performance', 'High', 'Resolved', '2024-01-23', '2024-01-25'),
(20, 2, 'Login Issue', 'Medium', 'Open', '2024-01-24', NULL);

INSERT INTO customers(customer_id, customer_name, country, segment) VALUES
(1, 'Client A', 'France', 'Enterprise'),
(2, 'Client B', 'Germany', 'SMB'),
(3, 'Client C', 'France', 'Startup'),
(4, 'Client D', 'Spain', 'SMB'),
(5, 'Client E', 'UK', 'Startup'),
(6, 'Client F', 'Italy', 'SMB');

# display tables
SHOW TABLES;

# section 1 — Incident Overview
# 1.1 Total number of tickets
SELECT COUNT(*) AS total_tickets
FROM tickets;
# 1.2 Tickets by status (Open vs Resolved)
SELECT status, COUNT(*) AS nb_tickets
FROM tickets
GROUP BY status;
# 1.3 Tickets by priority
SELECT priority, COUNT(*) AS nb_tickets
FROM tickets
GROUP BY priority
ORDER BY nb_tickets DESC;

# section 2 - Critical Issues
# 2.1 How many critical tickets are still open?
SELECT COUNT(*) AS critical_open_tickets
FROM tickets
WHERE priority = 'Critical'
  AND status = 'Open';
# 2.2 — Which customer is affected?
SELECT c.customer_name, COUNT(t.ticket_id) AS critical_open_tickets
FROM tickets t
JOIN customers c ON t.customer_id = c.customer_id
WHERE t.priority = 'Critical'
  AND t.status = 'Open'
GROUP BY c.customer_name;

# section 3 - Support Performance (Resolution Time)
# 3.1 — Average resolution time (in days)
SELECT 
    AVG(DATEDIFF(resolved_date, created_date)) AS avg_resolution_days
FROM tickets
WHERE status = 'Resolved';
# 3.2 — Resolution time by priority (very important)
SELECT 
    priority,
    AVG(DATEDIFF(resolved_date, created_date)) AS avg_resolution_days
FROM tickets
WHERE status = 'Resolved'
GROUP BY priority
ORDER BY avg_resolution_days DESC;

# section 4 - Customer Impact
# 4.1 — Tickets per customer
SELECT 
    c.customer_name,
    COUNT(t.ticket_id) AS total_tickets
FROM tickets t
JOIN customers c ON t.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_tickets DESC;
# 4.2 — Open tickets by customer
SELECT 
    c.customer_name,
    COUNT(t.ticket_id) AS open_tickets
FROM tickets t
JOIN customers c ON t.customer_id = c.customer_id
WHERE t.status = 'Open'
GROUP BY c.customer_name
ORDER BY open_tickets DESC;

# section 5 — Issue Patterns
# 5.1 - What are the most common issue types?
SELECT 
    issue_type,
    COUNT(*) AS total_tickets
FROM tickets
GROUP BY issue_type
ORDER BY total_tickets DESC;
# 5.2 Are some issue types more likely to be critical?
SELECT 
    issue_type,
    COUNT(*) AS critical_tickets
FROM tickets
WHERE priority = 'Critical'
GROUP BY issue_type
ORDER BY critical_tickets DESC;






