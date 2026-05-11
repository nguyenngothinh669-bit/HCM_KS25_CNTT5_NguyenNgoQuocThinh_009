CREATE DATABASE hackthon009_db ;
USE hackthon009_db ; 

CREATE TABLE Passengers (
	passenger_id VARCHAR(5) PRIMARY KEY , 
    full_name VARCHAR(100) NOT NULL , 
    email VARCHAR(100) NOT NULL UNIQUE , 
    phone VARCHAR(15) NOT NULL UNIQUE 
) ; 

CREATE TABLE Airlines (
	airline_id VARCHAR(5) PRIMARY KEY, 
    airline_name VARCHAR(100) NOT NULL UNIQUE 
);

CREATE TABLE Flights (
	flight_id VARCHAR(5) PRIMARY KEY, 
    route_name VARCHAR(100) NOT NULL , 
    airline_id VARCHAR(5) NOT NULL ,
    ticket_price DECIMAL(10,2) NOT NULL ,
    available_seats INT NOT NULL ,
    
    CONSTRAINT fk_airline_id FOREIGN KEY (airline_id) REFERENCES Airlines(airline_id) 
) ;

CREATE TABLE Bookings (
	booking_id INT PRIMARY KEY AUTO_INCREMENT , 
    passenger_id VARCHAR(5) NOT NULL ,
    flight_id VARCHAR(5) NOT NULL , 
    status VARCHAR(20) NOT NULL ,
    booking_date DATE NOT NULL ,
    
    CONSTRAINT fk_passenger_id FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id) ,
    CONSTRAINT fk_flight_id FOREIGN KEY (flight_id) REFERENCES Flights (flight_id) 
) ; 

INSERT INTO Passengers (passenger_id ,full_name ,email,phone) 
VALUES 
('P01','Trần văn Bình','binh.tv@gmail.com','0981111111'),
('P02','Lê Thị Hoa','hoa.lt@gmail.com','0982222222'),
('P03','Nguyễn Trọng Tuấn','tuan.nt@gmail.com','0983333333'),
('P04','Hoàng Minh Châu','chau.hm@gmail.com','0984444444'),
('P05','Đinh Kiều Oanh','oanh.dk@gmail.com','0985555555');

INSERT INTO Airlines (airline_id,airline_name) VALUES 
('A01','VietNam Airlines'),
('A02','VietJet Air'),
('A03','Bamboo Airways'),
('A04','Pacific Airlines') ;

INSERT INTO Flights (flight_id,route_name,airline_id,ticket_price,available_seats) VALUES 
('F01','HN-HCM','A01',2500000.00,50) ,
('F02','HN-DN','A01',1500000.00,50) ,
('F03','HCM-DN','A02',1200000.00,50) ,
('F04','HN-PQ','A03',3000000.00,50) ,
('F05','HCM-DL','A04',1000000.00,50) ; 

INSERT INTO Bookings (passenger_id,flight_id,status,booking_date) VALUES 
('P01','F01','Booked','2025-10-01') , 
('P02','F03','Boarded','2025-10-02') , 
('P01','F02','Boarded','2025-10-03') , 
('P04','F05','Cancelled','2025-10-04') , 
('P05','F01','Booked','2025-10-05') ;

SET SQL_SAFE_UPDATES = 0 ; 
UPDATE Flights
SET available_seats = available_seats +10 , ticket_price =ticket_price * 1.05
WHERE route_name ='HN_PQ' ;
SET SQL_SAFE_UPDATES = 1 ;

 UPDATE Passengers 
 SET phone = '099999999'
 WHERE passenger_id = 'P03' ; 
 
 DELETE FROM Bookings 
 WHERE status='Cancelled' AND booking_date < '2025-10-03' ; 
 
 
 -- 6 
 SELECT flight_id , route_name ,ticket_price 
 FROM Flights 
 WHERE available_seats > 0 AND (ticket_price BETWEEN 1200000 AND 2500000) ; 
 
 -- 7 
 SELECT full_name , email 
 FROM Passengers 
 WHERE full_Name LIKE 'Trần%' ; 
 
 -- 8
 SELECT booking_id ,passenger_id ,booking_date 
 FROM Bookings 
 ORDER BY booking_date DESC ; 
 
 -- 9
 SELECT * FROM Flights 
 ORDER BY ticket_price DESC 
 LIMIT 3 ; 
 
 -- 10 
 SELECT route_name ,available_seats 
 FROM Flights 
 LIMIT 2 OFFSET 2 ; 
 
 -- 11 
 SELECT b.booking_id,full_name ,route_name ,b.booking_date 
 FROM Bookings b
 JOIN Passengers p ON p.passenger_id = b.passenger_id 
 JOIN Flights f ON f.flight_id = b.flight_id 
 WHERE b.status = 'Booked' ; 
 
 -- 12 
 SELECT f.route_name , COUNT(a.airline_id) AS total_airlines 
 FROM Flights f
 LEFT JOIN Airlines a ON a.airline_id = f.airline_id 
 GROUP by f.route_name ; 
 
 -- 13 
 SELECT status , COUNT(booking_id) AS total_bookings  
 FROM Bookings 
 GROUP BY status ; 
 
-- 14 
 SELECT p.full_name, COUNT(b.booking_id) AS total_bookings
 FROM Passengers p 
 JOIN Bookings b ON b.passenger_id = p.passenger_id 
 GROUP BY p.full_name ,b.booking_id 
 HAVING total_bookings >= 2 ; 

-- 15 
 SELECT flight_id , route_name , ticket_price 
 FROM Flights 
 WHERE ticket_price < (SELECT AVG(ticket_price) AS avg_price FROM Flights ) ; 

-- 16 
SELECT DISTINCT  p.full_name , p.phone 
FROM Passengers p
JOIN Bookings b ON b.passenger_id = p.passenger_id 
JOIN Flights f ON b.flight_id = f.flight_id 
JOIN Airlines a ON a.airline_id = f.airline_id 
WHERE f.route_name = 'HN-HCM' ; 
 