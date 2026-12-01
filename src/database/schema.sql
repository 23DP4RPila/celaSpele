CREATE DATABASE IF NOT EXISTS `celaspele`;
USE `celaspele`;

CREATE TABLE IF NOT EXISTS `lietotaji` (
	id INT AUTO_INCREMENT PRIMARY KEY,
	lietotajvards VARCHAR(25) NOT NULL,
	epasts VARCHAR(50) NOT NULL,
	parole_hash VARCHAR(255) NOT NULL,
	loma ENUM('lietotajs', 'administrators') NOT NULL DEFAULT 'lietotajs',
	roblox_id BIGINT UNIQUE,
	distance_m INT NOT NULL DEFAULT 0,
	izveides_datums DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE IF NOT EXISTS `parkapumu_veidi` (
	id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
	kods VARCHAR(40) NOT NULL UNIQUE,
	nosaukums VARCHAR(100) NOT NULL,
	apraksts VARCHAR(250) NOT NULL,
	soda_punkti INT NOT NULL DEFAULT 1
);


CREATE TABLE IF NOT EXISTS `parkapumi` (
	id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
	parkapums INT NOT NULL,
	soda_punkti INT NOT NULL,
	lietotaja_id INT NOT NULL,
	vieta VARCHAR(120),
	laiks DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY (lietotaja_id) REFERENCES lietotaji(id),
	FOREIGN KEY (parkapums) REFERENCES parkapumu_veidi(id)
);
