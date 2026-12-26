-- Hotel database - table creation and fictional sample data
-- Run once in a new Hotel schema.
CREATE SCHEMA IF NOT EXISTS Hotel;
USE Hotel;

CREATE TABLE Guest (
    guestId INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(30) NOT NULL,
    lastName VARCHAR(30) NOT NULL,
    phoneNumber VARCHAR(20),
    emailAddress VARCHAR(100)
);

CREATE TABLE `Event` (
    eventId INT AUTO_INCREMENT PRIMARY KEY,
    eventType VARCHAR(30) NOT NULL,
    eventDate DATE NOT NULL
);

CREATE TABLE Staff (
    staffId INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(30) NOT NULL,
    lastName VARCHAR(30) NOT NULL,
    phoneNumber VARCHAR(20),
    emailAddress VARCHAR(100)
);

CREATE TABLE Room (
    roomId INT PRIMARY KEY,
    status VARCHAR(20) NOT NULL,
    size VARCHAR(20) NOT NULL,
    CONSTRAINT roomStatus CHECK (status IN ('Available', 'Occupied', 'Cleaning')),
    CONSTRAINT roomSize CHECK (size IN ('Single', 'Double', 'Twin', 'Family', 'Suite'))
);

CREATE TABLE Booking (
    bookingId INT AUTO_INCREMENT PRIMARY KEY,
    bookingType VARCHAR(20) NOT NULL,
    paymentType VARCHAR(20) NOT NULL,
    bookingDate DATE NOT NULL,
    fee DECIMAL(8,2) NOT NULL,
    roomId INT,
    eventId INT,
    guestId INT NOT NULL,
    CONSTRAINT bookingTypeCheck CHECK (bookingType IN ('Room', 'Venue')),
    CONSTRAINT paymentTypeCheck CHECK (paymentType IN ('Cash', 'Card', 'Bank Transfer')),
    CONSTRAINT feeCheck CHECK (fee > 0),
    CONSTRAINT bookingReference CHECK (
        (bookingType = 'Room' AND roomId IS NOT NULL AND eventId IS NULL)
        OR (bookingType = 'Venue' AND eventId IS NOT NULL AND roomId IS NULL)
    ),
    CONSTRAINT FK_Booking_Room FOREIGN KEY (roomId) REFERENCES Room(roomId),
    CONSTRAINT FK_Booking_Event FOREIGN KEY (eventId) REFERENCES `Event`(eventId),
    CONSTRAINT FK_Booking_Guest FOREIGN KEY (guestId) REFERENCES Guest(guestId)
        ON UPDATE CASCADE
);

CREATE TABLE Clean (
    staffId INT NOT NULL,
    roomId INT NOT NULL,
    PRIMARY KEY (staffId, roomId),
    CONSTRAINT FK_Clean_Staff FOREIGN KEY (staffId) REFERENCES Staff(staffId)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT FK_Clean_Room FOREIGN KEY (roomId) REFERENCES Room(roomId)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- All names, contact details and bookings are fictional sample data.
INSERT INTO Guest (guestId, firstName, lastName, phoneNumber, emailAddress) VALUES
(1, 'Aoife', 'Murphy', '0000000101', 'aoife.murphy@example.com'),
(2, 'Daniel', 'Walsh', '0000000102', 'daniel.walsh@example.com'),
(3, 'Sarah', 'Byrne', '0000000103', 'sarah.byrne@example.com'),
(4, 'Michael', 'Ryan', '0000000104', 'michael.ryan@example.com'),
(5, 'Emma', 'Kelly', '0000000105', 'emma.kelly@example.com'),
(6, 'Adam', 'Nowak', '0000000106', 'adam.nowak@example.com'),
(7, 'Ciara', 'Doyle', '0000000107', 'ciara.doyle@example.com'),
(8, 'Jack', 'OBrien', '0000000108', 'jack.obrien@example.com'),
(9, 'Sophie', 'Nolan', '0000000109', 'sophie.nolan@example.com'),
(10, 'Liam', 'Brennan', '0000000110', 'liam.brennan@example.com'),
(11, 'Julia', 'Kowalska', '0000000111', 'julia.kowalska@example.com'),
(12, 'Conor', 'Hayes', '0000000112', 'conor.hayes@example.com');

INSERT INTO `Event` (eventId, eventType, eventDate) VALUES
(1, 'Wedding', '2026-10-24'),
(2, 'Birthday', '2026-11-07'),
(3, 'Conference', '2026-11-14'),
(4, 'Wedding', '2026-11-21'),
(5, 'Christening', '2026-11-22'),
(6, 'Christmas Party', '2026-12-12'),
(7, 'Birthday', '2026-12-19');

INSERT INTO Staff (staffId, firstName, lastName, phoneNumber, emailAddress) VALUES
(1, 'Mary', 'Keane', '0000000201', 'mary.keane@example.com'),
(2, 'Patrick', 'Dunne', '0000000202', 'patrick.dunne@example.com'),
(3, 'Anna', 'Zielinska', '0000000203', 'anna.zielinska@example.com'),
(4, 'Laura', 'Power', '0000000204', 'laura.power@example.com'),
(5, 'Sean', 'Reilly', '0000000205', 'sean.reilly@example.com'),
(6, 'Kasia', 'Wojcik', '0000000206', 'kasia.wojcik@example.com'),
(7, 'Niamh', 'Foley', '0000000207', 'niamh.foley@example.com'),
(8, 'Thomas', 'McGrath', '0000000208', 'thomas.mcgrath@example.com');

INSERT INTO Room (roomId, status, size) VALUES
(101, 'Available', 'Single'),
(102, 'Occupied', 'Single'),
(103, 'Cleaning', 'Double'),
(104, 'Available', 'Double'),
(105, 'Occupied', 'Double'),
(106, 'Available', 'Twin'),
(107, 'Cleaning', 'Twin'),
(108, 'Available', 'Family'),
(109, 'Occupied', 'Suite'),
(110, 'Available', 'Suite');

-- Room bookings have no eventId and venue bookings have no roomId.
INSERT INTO Booking (bookingId, bookingType, paymentType, bookingDate, fee, roomId, eventId, guestId) VALUES
(1, 'Venue', 'Bank Transfer', '2026-09-10', 4200.00, NULL, 1, 1),
(2, 'Room', 'Card', '2026-10-01', 95.00, 101, NULL, 2),
(3, 'Venue', 'Card', '2026-10-03', 650.00, NULL, 2, 3),
(4, 'Room', 'Cash', '2026-10-10', 140.00, 103, NULL, 4),
(5, 'Room', 'Card', '2026-10-11', 125.00, 104, NULL, 1),
(6, 'Venue', 'Bank Transfer', '2026-10-12', 1100.00, NULL, 3, 5),
(7, 'Room', 'Card', '2026-10-15', 180.00, 108, NULL, 6),
(8, 'Venue', 'Bank Transfer', '2026-10-18', 3800.00, NULL, 4, 7),
(9, 'Room', 'Card', '2026-10-20', 210.00, 109, NULL, 8),
(10, 'Room', 'Cash', '2026-10-22', 115.00, 106, NULL, 9),
(11, 'Venue', 'Card', '2026-11-01', 480.00, NULL, 5, 10),
(12, 'Room', 'Card', '2026-11-04', 95.00, 102, NULL, 3),
(13, 'Room', 'Card', '2026-11-06', 130.00, 105, NULL, 2),
(14, 'Room', 'Cash', '2026-11-08', 120.00, 107, NULL, 11),
(15, 'Venue', 'Bank Transfer', '2026-11-10', 1450.00, NULL, 6, 5),
(16, 'Room', 'Card', '2026-11-13', 135.00, 103, NULL, 7),
(17, 'Room', 'Cash', '2026-11-15', 100.00, 101, NULL, 10),
(18, 'Venue', 'Card', '2026-11-17', 720.00, NULL, 7, 9),
(19, 'Room', 'Card', '2026-11-23', 190.00, 108, NULL, 6),
(20, 'Room', 'Card', '2026-11-28', 220.00, 109, NULL, 11);

-- Each room has between one and three staff assigned to clean it.
INSERT INTO Clean (staffId, roomId) VALUES
(1, 101),
(2, 102),
(1, 103),
(3, 103),
(4, 104),
(2, 105),
(5, 105),
(6, 106),
(3, 107),
(4, 107),
(1, 108),
(5, 108),
(6, 108),
(2, 109),
(4, 109),
(7, 109),
(3, 110),
(7, 110);

COMMIT;
