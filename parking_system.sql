CREATE DATABASE  parking_system;
USE parking_system;


CREATE TABLE  customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    phone       VARCHAR(15)  NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL
);

CREATE TABLE  admins (
    admin_id INT auto_increment  PRIMARY KEY,
    username VARCHAR(50)  NOT NULL,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE  parking_slots (
    slot_id      INT AUTO_INCREMENT PRIMARY KEY,
    slot_number  VARCHAR(20) NOT NULL UNIQUE,
    vehicle_type VARCHAR(20) NOT NULL,
    status       VARCHAR(20) NOT NULL DEFAULT 'Available'
);

CREATE TABLE  parking_records (
    record_id      INT AUTO_INCREMENT PRIMARY KEY,
    customer_id    INT          NOT NULL,
    slot_id        INT          NOT NULL,
    vehicle_number VARCHAR(20)  NOT NULL,
    vehicle_type   VARCHAR(20)  NOT NULL,
    entry_time     DATETIME     NOT NULL,
    exit_time      DATETIME,
    total_hours    FLOAT,
    amount         FLOAT,
    parking_status VARCHAR(20)  NOT NULL DEFAULT 'Parked',

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (slot_id)     REFERENCES parking_slots(slot_id)
);



INSERT INTO admins (username, password)
VALUES ('enter admin user name', 'admin passwoed');


INSERT INTO parking_slots (slot_number, vehicle_type, status) VALUES
('A1', 'Car',  'Available'),
('A2', 'Car',  'Available'),
('A3', 'Car',  'Available'),
('B1', 'Bike', 'Available'),
('B2', 'Bike', 'Available'),
('T1', 'Truck','Available');

DELIMITER $$

CREATE TRIGGER parking_record_trigger
BEFORE UPDATE ON parking_records
FOR EACH ROW
BEGIN

    -- Run only when exit time is added
    IF NEW.exit_time IS NOT NULL AND OLD.exit_time IS NULL THEN

        -- Calculate total hours
        SET NEW.total_hours =
            TIMESTAMPDIFF(MINUTE, NEW.entry_time, NEW.exit_time) / 60;

        -- Minimum charge for 1 hour
        IF NEW.total_hours < 1 THEN
            SET NEW.total_hours = 1;
        END IF;

        -- ₹10 per hour charge
        SET NEW.amount = NEW.total_hours * 10;

        -- Update status
        SET NEW.parking_status = 'Completed';

    END IF;

END$$

DELIMITER ;

select * from parking_records;

select * from parking_records where vehicle_type="car";

select * from customers;

select * from parking_slots;

SELECT * 
FROM parking_slots
WHERE status = 'Available';

INSERT INTO customers(name, phone, email, password)
VALUES
('Rahul', '9876543210', 'rahul@gmail.com', 'rahul123'),
('Anjali', '9123456780', 'anjali@gmail.com', 'anjali123'),
('Kiran', '9988776655', 'kiran@gmail.com', 'kiran123');

INSERT INTO parking_records
VALUES
(1, 1, 'KA01AB1234', 'Car',
 '2026-05-19 08:00:00',
 '2026-05-19 10:00:00',
 2,
 20,
 'Exited'),

(2, 3, 'KA05CD5678', 'Bike',
 '2026-05-19 09:30:00',
 NULL,
 NULL,
 NULL,
 'Parked');
 
SELECT *
FROM parking_slots
WHERE status = 'Occupied';

UPDATE parking_slots
SET status = 'Occupied'
WHERE slot_id = 2;

--current parked vehicle
SELECT
    c.name,
    pr.vehicle_number,
    ps.slot_number,
    pr.entry_time
FROM parking_records pr
JOIN customers c
ON pr.customer_id = c.customer_id
JOIN parking_slots ps
ON pr.slot_id = ps.slot_id
WHERE pr.parking_status = 'Parked';

--total revenue
SELECT SUM(amount) AS total_revenue
FROM parking_records;

-- month
SELECT 
    MONTH(entry_time) AS month,
    YEAR(entry_time) AS year,
    SUM(amount) AS total_revenue
FROM parking_records
WHERE amount IS NOT NULL
GROUP BY YEAR(entry_time), MONTH(entry_time)
ORDER BY year, month;

-- total slot
SELECT COUNT(*) AS total_slots
FROM parking_slots;

-- no of customer
SELECT COUNT(*) AS total_customers
FROM customers;

-- current revenue
SELECT 
    SUM(amount) AS todays_revenue
FROM parking_records
WHERE DATE(entry_time) = CURDATE();

DELETE FROM parking_slots
WHERE slot_id = 1;

DELETE FROM parking_slots
WHERE slot_number = 'A1';

--slots available for different vehicles
SELECT
    vehicle_type,
    COUNT(*) AS available_slots
FROM parking_slots
WHERE status = 'Available'
GROUP BY vehicle_type;

--slot never used
SELECT slot_number
FROM parking_slots
WHERE slot_id NOT IN
(
    SELECT DISTINCT slot_id
    FROM parking_records
    );
    









