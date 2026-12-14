-- INSERTION OF THE DATA

USE house_rental;

INSERT INTO owner (name, phone) VALUES
('Anna Schmidt','030-1001'),
('Max Weber','030-1002'),
('Lena Fischer','089-1003'),
('Paul Braun','040-1004'),
('Eva Klein','0221-1005');          

INSERT INTO agent (name, phone) VALUES
('Tom Becker','030-2001'),
('Julia Koch','089-2002'),
('Ben Wolf','040-2003'),
('Mia Hahn','0221-2004');             

INSERT INTO address (street, city, zip) VALUES
('Rosenweg 1','Berlin','10115'),
('Lindenstr 5','Berlin','10117'),
('Parkallee 9','Berlin','10119'),
('Isarweg 3','Munich','80331'),
('Maxstr 12','Munich','80333'),
('Elbstr 7','Hamburg','20095'),
('Hafenweg 2','Hamburg','20097'),
('Domstr 4','Cologne','50667'),
('Ringstr 8','Cologne','50668'),
('Spreeweg 6','Berlin','10243');

INSERT INTO house (bedrooms, type, rent_price, owner_id, agent_id, address_id) VALUES
(2,'Apartment', 900,1,1,1),
(3,'House',1400,1,1,2),
(1,'Studio', 650,2,1,3),
(2,'Apartment',1200,2,2,4),
(4,'House',2100,3,2,5),
(2,'Apartment', 950,3,2,6),
(3,'House',1600,4,3,7),
(1,'Studio', 700,4,3,8),
(2,'Apartment', 850,1,3,9),
(3,'House',1500,2,1,10);          

INSERT INTO tenant (name, phone) VALUES
('Sara Ali','0151-01'),
('John Miller','0151-02'),
('Nina Roy','0151-03'),
('Omar Khan','0151-04'),
('Lucas Meyer','0151-05'),
('Emma Stone','0151-06'),
('Ravi Patel','0151-07'),
('Chloe Dubois','0151-08');                                   

INSERT INTO lease (house_id, tenant_id, monthly_rent, start_date, end_date) VALUES
(1,1, 900,'2024-01-01','2024-12-31'),
(2,2,1400,'2024-03-01',NULL),
(3,3, 650,'2023-06-01','2024-05-31'),
(4,4,1200,'2024-02-01',NULL),
(5,5,2100,'2024-04-01','2025-03-31'),
(6,6, 950,'2023-09-01','2024-08-31'),
(7,1,1600,'2025-01-01',NULL),
(8,2, 700,'2025-02-01',NULL);  

INSERT INTO payment (lease_id, amount, pay_date, method) VALUES
(1, 900,'2024-01-05','Bank Transfer'),
(1, 900,'2024-02-05','Bank Transfer'),
(1, 900,'2024-03-05','Card'),
(2,1400,'2024-03-05','Card'),
(2,1400,'2024-04-05','Card'),
(3, 650,'2023-06-05','Cash'),
(3, 650,'2023-07-05','Cash'),
(4,1200,'2024-02-05','Bank Transfer'),
(4,1200,'2024-03-05','Bank Transfer'),
(5,2100,'2024-04-05','Card'),
(6, 950,'2023-09-05','Cash'),
(6, 950,'2023-10-05','Card'),
(7,1600,'2025-01-05','Bank Transfer');