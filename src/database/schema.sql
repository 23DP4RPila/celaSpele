CREATE DATABASE `celaspele`;

CREATE TABLE `lietotaji` (
	id INT AUTO_INCREMENT PRIMARY KEY;
	lietotajvards VARCHAR(25) NOT NULL;
	epasts VARCHAR(50) NOT NULL;
	parole_hash VARCHAR(255) NOT NULL;
	loma ENUM(`lietotajs`, `administrators`) NOT NULL DEFAULT 'lietotajs';
	roblox_id VARCHAR(25);
	izveides_datums DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;

);

CREATE TABLE `parkapumu_veidi` (
	id INT NOT NULL PRIMARY KEY;
	kods INT NOT NULL;
	nosaukums VARCHAR(100) NOT NULL;
	apraksts VARCHAR(250) NOT NULL;
	soda_punkti INT;
);


CREATE TABLE `parkapumi` (
	id INT NOT NULL PRIMARY KEY;
	parkapums INT;
	soda_punkti INT;
	lietotaja_id INT;
	vieta VARCHAR(120);
	laiks DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
	FOREIGN KEY (lietotaja_id) REFERENCES lietotaji(id);
	FOREIGN KEY (parkapums) REFERENCES parkapumu_veidi(id);
	FOREIGN KEY (soda_punkti) REFERENCES parkapumu_veidi(soda_punkti);
);
