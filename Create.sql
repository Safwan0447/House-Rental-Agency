-- CREATION OF THE DATABASE AND TABLES
SHOW DATABASES;

CREATE DATABASE house_rental;

USE house_rental;

CREATE TABLE owner (owner_id INT PRIMARY KEY AUTO_INCREMENT,name VARCHAR(50) NOT NULL,phone VARCHAR(20) );

CREATE TABLE agent (agent_id INT PRIMARY KEY AUTO_INCREMENT,name VARCHAR(50) NOT NULL,phone VARCHAR(20) );

CREATE TABLE address (address_id INT PRIMARY KEY AUTO_INCREMENT,street VARCHAR(80) NOT NULL,city VARCHAR(40) NOT NULL,zip VARCHAR(10) );

CREATE TABLE house (house_id INT PRIMARY KEY AUTO_INCREMENT,bedrooms INT NOT NULL,type VARCHAR(20) NOT NULL,rent_price DECIMAL(10,2) NOT NULL,
                    owner_id INT NOT NULL,agent_id INT NOT NULL,address_id INT NOT NULL UNIQUE,FOREIGN KEY (owner_id) REFERENCES owner(owner_id),
                    FOREIGN KEY (agent_id)   REFERENCES agent(agent_id), FOREIGN KEY (address_id) REFERENCES address(address_id) );

CREATE TABLE tenant (tenant_id INT PRIMARY KEY AUTO_INCREMENT,name VARCHAR(50) NOT NULL,phone VARCHAR(12) );

CREATE TABLE lease (lease_id INT PRIMARY KEY AUTO_INCREMENT,house_id INT NOT NULL,tenant_id INT NOT NULL,monthly_rent DECIMAL(10,2) NOT NULL,
					start_date DATE NOT NULL, end_date DATE, FOREIGN KEY (house_id)  REFERENCES house(house_id), 
                    FOREIGN KEY (tenant_id) REFERENCES tenant(tenant_id) );
                    
CREATE TABLE payment (payment_id INT PRIMARY KEY AUTO_INCREMENT,lease_id INT NOT NULL,amount DECIMAL(10,2) NOT NULL,pay_date DATE NOT NULL,method VARCHAR(20),
                      FOREIGN KEY (lease_id) REFERENCES lease(lease_id));




