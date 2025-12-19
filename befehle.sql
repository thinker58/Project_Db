INSERT INTO Kunden (KundenID, Vorname, Nachname, Email, Telefonnummer, Adresse, Stadt, PLZ)
VALUES (1, 'Max', 'Mustermann', 'max.mustermann@example.com', '+491234567890', 'Musterstraße 1', 'Musterstadt', '12345');
INSERT INTO Kunden (KundenID, Vorname, Nachname, Email, Telefonnummer, Adresse, Stadt, PLZ)
VALUES (2, 'Maximilian', 'Mustermann', 'max.123mustermann@example.com', '+491234567890', 'Musterstraße 21', 'Musterstadt2', '12344');
INSERT INTO Kunden (KundenID, Vorname, Nachname, Email, Telefonnummer, Adresse, Stadt, PLZ)
VALUES (3, 'Rashid', 'Frau', 'max5.mustermann@example.com', '+491234567890', 'Musterstraße 1', 'Musterstadt3', '12344');
INSERT INTO Kunden (KundenID, Vorname, Nachname, Email, Telefonnummer, Adresse, Stadt, PLZ)
VALUES (4, 'Ali', 'Joghurt', 'max3.mustermann@example.com', '+491234567890', 'Musterstraße 16', 'Musterstadt4', '12345');
INSERT INTO Kunden (KundenID, Vorname, Nachname, Email, Telefonnummer, Adresse, Stadt, PLZ)
VALUES (5, 'Heinrich', 'Musli', 'max2.mustermann@example.com', '+491234567890', 'Musterstraße 31', 'Musterstadt5', '12345');
INSERT INTO Kunden (KundenID, Vorname, Nachname, Email, Telefonnummer, Adresse, Stadt, PLZ)
VALUES 6, 'Tobias', 'Cornflakes', 'max1.mustermann@example.com', '+491234567890', 'Musterstraße 12', 'Musterstadt6', '12345');

INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Email, Telefonnummer, Position)
VALUES (1, 'Erika', 'Musterfrau', 'erika.musterfrau@example.com', '+491234567891', 'Knecht');
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Email, Telefonnummer, Position)
VALUES (2, 'Daria', 'Kreativ', 'erika2.musterfrau@example.com', '+49123456782', 'Ausbildung');
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Email, Telefonnummer, Position)
VALUES (3, 'Holga', 'Nachname', 'erika244.musterfrau@example.com', '+491234567893', 'CEO');
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Email, Telefonnummer, Position)
VALUES (4, 'Jurgen', 'Heinrich', 'erika2.musterfrau@example.com', '+491234567894', 'Buchhalter');
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Email, Telefonnummer, Position)
VALUES (5, 'Adrian', 'Ketchup', 'erika321.musterfrau@example.com', '+491234567895', 'Putzfrau');
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Email, Telefonnummer, Position)
VALUES (6, 'Anna', 'Mayo', 'erika333.musterfrau@example.com', '+491234567897', 'Manager');


INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID)
VALUES (1, 'Herr der Ringe', 2012, 'Wie der name schon sagt', 'DVD, Blue-Ray', 'PC, CD-Lesegerät', 12, 2);
INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID)
VALUES (2, 'Winnie Pooh', 1997, 'Der honig liebende', 'DVD, RTL', 'PC', 0, 1);
INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID)
VALUES (3, 'Herr der Ringe 2', 2020, 'Fortführung von 1', 'DVD', 'PC', 12, 3);
INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID)
VALUES (4, 'Tony Hawk', 2012, 'Skaterspiel', 'Konsolenspiel', 'PS5', 12, 1);
INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID)
VALUES (5, 'Frozen', 2020, 'Kinderfilm', 'DVD', 'PC', 12, 1);
INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID)
VALUES (6, 'Far cry', 2018, 'Konsolen spiel', 'Konsolenspiel', 'PC, PS5, XBOX', 12, 4);
INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID)
VALUES (7, 'Legend of Zelda', 2007, 'adasklfhaskjhfd', 'IDK', 'XBOX Series One', 12, 1);
INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID)
VALUES (8, 'Beispielmedium', 2020, 'Ein Beispielmedium zur Demonstration', 'DVD', 'PC', 12, 1);

INSERT INTO Altersfreigabe (FreigabeID, Mindestalter, Bezeichnung, Im_System, Beschreibung)
VALUES (1, 0, 'FSK 0', 'Deutsches System', 'Freigegeben ab 0 Jahren');
INSERT INTO Altersfreigabe (FreigabeID, Mindestalter, Bezeichnung, Im_System, Beschreibung)
VALUES (2, 12, 'FSK 12', 'Deutsches System', 'Freigegeben ab 12 Jahren');
INSERT INTO Altersfreigabe (FreigabeID, Mindestalter, Bezeichnung, Im_System, Beschreibung)
VALUES (3, 16, 'FSK 16', 'Deutsches System', 'Freigegeben ab 16 Jahren');
INSERT INTO Altersfreigabe (FreigabeID, Mindestalter, Bezeichnung, Im_System, Beschreibung)
VALUES (4, 18, 'FSK 18', 'Deutsches System', 'Freigegeben ab 18 Jahren');