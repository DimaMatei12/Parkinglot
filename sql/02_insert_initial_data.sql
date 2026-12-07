-- PASUL 2: Ruleaza DUPA primul deploy in GlassFish (dupa ce JPA a creat tabelele users, cars, usergroups)
USE parkinglot;

-- User admin cu parola 'admin' (hash SHA-256 hex)
INSERT IGNORE INTO `users` (`id`, `email`, `password`, `username`)
VALUES (-1, 'admin@admin.com', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'admin');

INSERT IGNORE INTO `cars` (`id`, `licensePlate`, `parkingSpot`, `owner_id`)
VALUES (-1, 'SB01ABC', 'Spot 1', -1),
       (-2, 'SB02ABC', 'Spot 2', -1);

INSERT IGNORE INTO `usergroups` (`id`, `usergroup`, `username`)
VALUES (-1, 'WRITE_CARS', 'admin'),
       (-2, 'READ_CARS', 'admin'),
       (-3, 'WRITE_USERS', 'admin'),
       (-4, 'READ_USERS', 'admin');
