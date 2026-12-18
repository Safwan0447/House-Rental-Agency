-- QUESTION WITH QUERIES 

-- Select Queries to display the tables
SELECT * FROM owner;
SELECT * FROM agent;
SELECT * FROM address;
SELECT * FROM house;
SELECT * FROM tenant;
SELECT * FROM lease;
SELECT * FROM payment;


-- Q1 List houses with 2 or more bedrooms. Show the highest rent first.
SELECT house_id, type, bedrooms, rent_price FROM house WHERE bedrooms >= 2 ORDER BY rent_price DESC;

-- Q2 Show the average rent price for each house type.
SELECT type, COUNT(*) AS total_houses, ROUND(AVG(rent_price),2) AS avg_rent FROM house GROUP BY type;

-- Q3  Show each house with its owner, agent and city.
SELECT h.house_id, h.type, o.name AS owner, ag.name AS agent, a.city FROM house h
INNER JOIN owner o ON h.owner_id   = o.owner_id
INNER JOIN agent ag ON h.agent_id   = ag.agent_id
INNER JOIN address a ON h.address_id = a.address_id;

-- Q4 show all owners and how many houses each owns (include 0).
SELECT o.name, COUNT(h.house_id) AS houses_owned FROM owner o
LEFT JOIN house h ON o.owner_id = h.owner_id
GROUP BY o.owner_id, o.name;

-- Q5 show all tenants and their leases (include tenants with no lease).
SELECT t.name AS tenant, l.lease_id, l.monthly_rent FROM lease l
RIGHT JOIN tenant t ON l.tenant_id = t.tenant_id;

