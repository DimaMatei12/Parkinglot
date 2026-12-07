-- PASUL 1: Creeaza baza de date parkinglot si utilizatorul ParkingLotUser
CREATE DATABASE IF NOT EXISTS parkinglot CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;

CREATE USER IF NOT EXISTS 'ParkingLotUser'@'%' IDENTIFIED BY 'ParkingLotPassword';
ALTER USER 'ParkingLotUser'@'%' IDENTIFIED BY 'ParkingLotPassword';
GRANT ALL PRIVILEGES ON parkinglot.* TO 'ParkingLotUser'@'%';
FLUSH PRIVILEGES;
