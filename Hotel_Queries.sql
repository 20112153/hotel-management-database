USE Hotel;

-- 1. List all guests in alphabetical order.
SELECT guestId, firstName, lastName, phoneNumber, emailAddress
FROM Guest
ORDER BY lastName, firstName;

-- 2. Show available rooms.
SELECT roomId, size, status
FROM Room
WHERE status = 'Available'
ORDER BY roomId;

-- 3. Show the different payment methods used for bookings.
SELECT DISTINCT paymentType
FROM Booking
ORDER BY paymentType;

-- 4. List venue bookings from November 2026.
SELECT bookingId, bookingDate, fee
FROM Booking
WHERE bookingType = 'Venue'
AND bookingDate BETWEEN '2026-11-01' AND '2026-11-30'
ORDER BY bookingDate;

-- 5. Show each booking with the name of the guest.
SELECT b.bookingId, CONCAT(g.firstName, ' ', g.lastName) AS guestName,
       b.bookingType, b.bookingDate, b.fee
FROM Booking b
JOIN Guest g ON b.guestId = g.guestId
ORDER BY b.bookingDate;

-- 6. Show room bookings with guest and room details.
SELECT b.bookingId, g.firstName, g.lastName, r.roomId, r.size, b.fee
FROM Booking b
JOIN Guest g ON b.guestId = g.guestId
JOIN Room r ON b.roomId = r.roomId
ORDER BY r.roomId, b.bookingId;

-- 7. Show venue bookings with the guest + event details.
SELECT b.bookingId, g.firstName, g.lastName, e.eventType, e.eventDate, b.fee
FROM Booking b
JOIN Guest g ON b.guestId = g.guestId
JOIN `Event` e ON b.eventId = e.eventId
ORDER BY e.eventDate;

-- 8. Show staff assigned to each room.
SELECT r.roomId, r.status, s.firstName, s.lastName
FROM Room r
JOIN Clean c ON r.roomId = c.roomId
JOIN Staff s ON c.staffId = s.staffId
ORDER BY r.roomId, s.lastName;

-- 9. Count the number of bookings of each type.
SELECT bookingType, COUNT(*) AS numberOfBookings
FROM Booking
GROUP BY bookingType;

-- 10. Calculate the total, average, lowest and highest fee for each booking type.
SELECT bookingType, SUM(fee) AS totalFees,
       ROUND(AVG(fee), 2) AS averageFee,
       MIN(fee) AS lowestFee, MAX(fee) AS highestFee
FROM Booking
GROUP BY bookingType;

-- 11. Calculate the number of bookings made using each payment method.
SELECT paymentType, COUNT(*) AS numberOfBookings, SUM(fee) AS totalFees
FROM Booking
GROUP BY paymentType
ORDER BY totalFees DESC;

-- 12. Show all guests and their number of bookings, including guests with none.
SELECT g.guestId, g.firstName, g.lastName, COUNT(b.bookingId) AS numberOfBookings
FROM Guest g
LEFT JOIN Booking b ON g.guestId = b.guestId
GROUP BY g.guestId, g.firstName, g.lastName
ORDER BY numberOfBookings DESC, g.guestId;

-- 13. Show guests who have made multiple bookings.
SELECT g.guestId, g.firstName, g.lastName, COUNT(b.bookingId) AS numberOfBookings
FROM Guest g
JOIN Booking b ON g.guestId = b.guestId
GROUP BY g.guestId, g.firstName, g.lastName
HAVING COUNT(b.bookingId) > 1
ORDER BY numberOfBookings DESC, g.guestId;

-- 14. Show all rooms and their number of bookings, including unbooked ones.
SELECT r.roomId, r.size, COUNT(b.bookingId) AS numberOfBookings
FROM Room r
LEFT JOIN Booking b ON r.roomId = b.roomId
GROUP BY r.roomId, r.size
ORDER BY r.roomId;

-- 15. Count the number of staff assigned to each room.
SELECT r.roomId, COUNT(c.staffId) AS numberOfStaff
FROM Room r
LEFT JOIN Clean c ON r.roomId = c.roomId
GROUP BY r.roomId
ORDER BY r.roomId;

-- 16. Show all staff and the number of rooms assigned to them.
SELECT s.staffId, s.firstName, s.lastName, COUNT(c.roomId) AS numberOfRooms
FROM Staff s
LEFT JOIN Clean c ON s.staffId = c.staffId
GROUP BY s.staffId, s.firstName, s.lastName
ORDER BY numberOfRooms DESC, s.staffId;

-- 17. Show the total booking fees for each event type.
SELECT e.eventType, COUNT(b.bookingId) AS numberOfBookings, SUM(b.fee) AS totalFees
FROM `Event` e
JOIN Booking b ON e.eventId = b.eventId
GROUP BY e.eventType
ORDER BY totalFees DESC;

-- 18. Show the staff assigned to rooms which  need cleaning.
SELECT r.roomId, s.firstName, s.lastName
FROM Room r
JOIN Clean c ON r.roomId = c.roomId
JOIN Staff s ON c.staffId = s.staffId
WHERE r.status = 'Cleaning'
ORDER BY r.roomId, s.lastName;

-- 19. Find guests whose surname begins with M.
SELECT guestId, firstName, lastName
FROM Guest
WHERE lastName LIKE 'M%'
ORDER BY lastName;

-- 20. Show available double, twin and family rooms.
SELECT roomId, size, status
FROM Room
WHERE size IN ('Double', 'Twin', 'Family')
AND status = 'Available'
ORDER BY roomId;

-- 21. Show guests who have not made a booking.
SELECT g.guestId, g.firstName, g.lastName
FROM Guest g
LEFT JOIN Booking b ON g.guestId = b.guestId
WHERE b.bookingId IS NULL
ORDER BY g.guestId;

-- 22. Show all staff and their assigned rooms, including unassigned staff.
SELECT s.staffId, s.firstName, s.lastName, c.roomId
FROM Clean c
RIGHT JOIN Staff s ON c.staffId = s.staffId
ORDER BY s.staffId, c.roomId;
