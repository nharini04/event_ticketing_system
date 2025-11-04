create database event_ticketing_system; 
use event_ticketing_system;
create table Events (event_id int primary key,event_name varchar(100),event_date date,venue varchar(100));
insert into Events values(1,'Music Fiesta', '2025-11-10', 'Chennai Trade Centre'),(2,'Tech Innovators Summit', '2025-12-05', 'Bangalore Convention Hall'),(3,'Food Carnival', '2025-12-25', 'Marina Bay Grounds'),(4,'Startup Expo', '2026-01-15', 'Hyderabad Expo Center'),(5,'Art and Culture Fest', '2026-02-10', 'Delhi Arts Pavilion');
select*from events;
create table Tickets (ticket_id int primary key,event_id int,price decimal(10,2),status varchar(20),FOREIGN KEY (event_id) REFERENCES Events(event_id));
insert into Tickets values(1,1, 499.00, 'Available'),(2,2, 799.00, 'Available'),(3,3, 299.00, 'Sold Out'),(4,4, 999.00, 'Available'),(5,5, 599.00, 'Available');
select*from tickets;
create table Customers (customer_id int primary key,name varchar(100),email varchar(100),phone varchar(15));
insert into Customers values(11,'Harini N', 'harini.n@example.com', '9876543210'),(22,'Rahul Kumar', 'rahul.kumar@example.com', '9123456789'),(33,'Sneha R', 'sneha.r@example.com', '9954321876'),(44,'Vijay S', 'vijay.s@example.com', '9098765432'),(55,'Ananya P', 'ananya.p@example.com', '9012345678');
select*from customers;
create table Reservations (reservation_id int primary key,customer_id INT,ticket_id INT,reservation_date DATE,FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id));
insert into Reservations values(1,11,1, '2025-11-05'),(2,22, 2, '2025-11-10'),(3,33, 3, '2025-12-01'),(4,44, 4, '2025-12-20'),(5,55, 5, '2026-01-05');
select*from reservation;
create table Sales (sale_id int primary key,event_id int,customer_id int,amount decimal(10,2),FOREIGN KEY (event_id) REFERENCES Events(event_id),FOREIGN KEY (customer_id) REFERENCES Customers(customer_id));
insert into Sales values(1, 1,11, 1200.00),(2, 3,22, 850.50),(3, 2,33, 1500.00),(4, 5,44, 950.75),(5, 4,55, 1100.00);
select*from sales;

#joins
select events.event_name,events.event_date,tickets.status from events inner join tickets on events.event_id = tickets.event_id;

# sub query
SELECT name
FROM Customers
WHERE customer_id IN (
  SELECT customer_id
  FROM Sales
  WHERE amount > 500
);

#store procedure
DELIMITER //

CREATE PROCEDURE GetEventReservations()
BEGIN
  SELECT 
    r.reservation_id,
    c.email,
    c.name,
    r.customer_id,
    r.reservation_date
  FROM Reservations r
  JOIN customers c 
    ON r.customer_id = c.customer_id
  ORDER BY c.customer_id;
END //

DELIMITER ;
CALL GetEventReservations();

#views
CREATE VIEW CustomerReservationView AS
SELECT
  c.customer_id,
  c.name AS customer_name,
  c.email,
  r.reservation_id,
  r.reservation_date
FROM Customers c
JOIN Reservations r
  ON c.customer_id = r.customer_id;

SELECT * FROM CustomerReservationView;

#trigger
DELIMITER $$

CREATE TRIGGER AftereventsDelete
AFTER DELETE ON events
FOR EACH ROW
BEGIN
  UPDATE Tickets
  SET available_tickets = available_tickets + 1
  WHERE Tickets.event_id = old.event_id;
END $$

DELIMITER ;
SHOW TRIGGERS;
drop TRIGGER AfterReservationDelete;
