-- QUESTION WITH QUERIES 

-- Q7  find houses with rent above the average rent.
SELECT house_id, type, rent_price FROM house
WHERE rent_price > (SELECT AVG(rent_price) FROM house);

-- Q8 show all houses in a city with the owner name.

DELIMITER //
CREATE PROCEDURE get_houses_by_city(IN p_city VARCHAR(40))
BEGIN
  SELECT h.house_id, h.type, h.rent_price, o.name AS owner
  FROM house h
  JOIN address a ON h.address_id = a.address_id
  JOIN owner   o ON h.owner_id   = o.owner_id
  WHERE a.city = p_city;
END //
DELIMITER ;
CALL get_houses_by_city('Berlin');

-- Q9  create a view that shows house, owner and city. Then use it.
CREATE VIEW v_house_details AS
SELECT h.house_id, h.type, h.bedrooms, h.rent_price, o.name AS owner, a.city
FROM house h
JOIN owner   o ON h.owner_id   = o.owner_id
JOIN address a ON h.address_id = a.address_id;

SELECT * FROM v_house_details WHERE city = 'Berlin';

-- Q10  create a view of active leases (leases with no end date).

CREATE VIEW v_active_leases AS
SELECT l.lease_id, t.name AS tenant, l.house_id, l.monthly_rent, l.start_date
FROM lease l
JOIN tenant t ON l.tenant_id = t.tenant_id
WHERE l.end_date IS NULL;

SELECT * FROM v_active_leases;


-- Q11Create an index on city and check it with EXPLAIN.

CREATE INDEX idx_address_city ON address(city);
    
EXPLAIN SELECT * FROM address WHERE city = 'Berlin';

-- Q12. Trigger: block a lease if end_date is before start_date.

DELIMITER //
CREATE TRIGGER trg_lease_dates
BEFORE INSERT ON lease
FOR EACH ROW
BEGIN
  IF NEW.end_date IS NOT NULL AND NEW.end_date < NEW.start_date THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'end_date must be after start_date';
  END IF;
END //
DELIMITER ;

SHOW TRIGGERS;



