/* Armin Kamitz, Björn Bröhl, Emre Ülker Videothek */
DROP TABLE Kunde CASCADE CONSTRAINTS;
DROP TABLE Mitarbeiter CASCADE CONSTRAINTS;
DROP TABLE Medium CASCADE CONSTRAINTS;
DROP TABLE Altersfreigabe CASCADE CONSTRAINTS;
DROP TABLE Genre CASCADE CONSTRAINTS;
DROP TABLE Lieferung CASCADE CONSTRAINTS;
DROP TABLE Exemplar CASCADE CONSTRAINTS;
DROP TABLE Ausleihe CASCADE CONSTRAINTS;
DROP TABLE RE_MEDIUM_GENRE CASCADE CONSTRAINTS;


CREATE TABLE Kunde(
KundenID INTEGER PRIMARY KEY,
Anrede CHARACTER(4) CHECK (Anrede IN ('Herr','Frau')),
Nachname VARCHAR(30) NOT NULL,
Vorname VARCHAR(50)NOT NULL,
Geburtsdatum DATE,
Adresse VARCHAR (50),
Telefonnummer VARCHAR2(16) UNIQUE,
Email VARCHAR (50) UNIQUE,
CONSTRAINT chk_email_kunde CHECK (REGEXP_LIKE(Email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')),
CONSTRAINT chk_telefonnummer_kunde CHECK (REGEXP_LIKE(Telefonnummer, '^\+[1-9][0-9]{7,14}$'))
);

CREATE TABLE Ausleihe(
AusleihID INTEGER PRIMARY KEY,
Ausleihdatum DATE,
Rueckgabedatum DATE,
Rueckgabe_erfolgt VARCHAR (5) DEFAULT 'NEIN' CHECK(Rueckgabe_erfolgt IN('Ja','Nein')),
CONSTRAINT chk_rueckgabe CHECK (Rueckgabedatum >= Ausleihdatum)
);

CREATE TABLE Mitarbeiter(
MitarbeiterID NUMBER PRIMARY KEY,
Vorname VARCHAR(50) NOT NULL,
Nachname VARCHAR(30) NOT NULL,
Geburtsdatum DATE,
Email VARCHAR(50) UNIQUE,
Telefonnummer VARCHAR2(16) UNIQUE,
CONSTRAINT chk_email_mitarbeiter CHECK (REGEXP_LIKE(Email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')),
CONSTRAINT chk_telefonnummer_mitarbeiter CHECK (REGEXP_LIKE(Telefonnummer, '^\+[1-9][0-9]{7,14}$')),
Position VARCHAR(30) CHECK(Position in('Filialleiter','Teamleiter','Mitarbeiter','Werkstudent'))
);

CREATE TABLE Exemplar(
ExemplarID NUMBER PRIMARY KEY,
Zustand VARCHAR(15) NOT NULL,
CONSTRAINT chk_zustand_exemplar CHECK(ZUSTAND IN('Neuwertig','Sehr Gut','Gut','In Ordnung','Defekt')),
verfuegbar VARCHAR(5) CHECK(verfuegbar IN('Ja','Nein')),
CONSTRAINT chk_verfuegbar_defekt_exemplar CHECK ((Zustand = 'Defekt' AND verfuegbar = 'Nein') OR (Zustand <> 'Defekt'))
);

CREATE TABLE Medium(
MediumID NUMBER PRIMARY KEY,
Titel VARCHAR(50),
--Erscheinungsjahr DATE,
Erscheinungsjahr NUMBER(4),
--chk_ercheinungsjahr kann nicht dynamisch genutzt werden ...
CONSTRAINT chk_erscheinungsjahr_medium CHECK (Erscheinungsjahr BETWEEN 1900 AND 2025),
Beschreibung VARCHAR(200),
Im_Format VARCHAR(30),
Plattform VARCHAR(30)
-- Format ist ein SQL BEFEHL(?), deshalb Im_Format unbenannt
);

CREATE TABLE Altersfreigabe(
FreigabeID NUMBER PRIMARY KEY,
Mindestalter NUMBER(2),
Bezeichnung VARCHAR(50),
Im_System VARCHAR(30),
Beschreibung VARCHAR(100),
-- System ist ein SQL BEFEHL(?), deshalb Im_System unbenannt
CONSTRAINT chk_mindestalter_altersfreigabe CHECK(Mindestalter IN(0,6,12,16,18))
);

CREATE TABLE Genre(
GenreID NUMBER PRIMARY KEY,
Bezeichnung VARCHAR(30),
Beschreibung VARCHAR(30)
);

CREATE TABLE Lieferung(
LieferungID NUMBER PRIMARY KEY,
Firmenname VARCHAR(30),
Adresse VARCHAR(50),
Telefonnummer VARCHAR2(16) CHECK (REGEXP_LIKE(Telefonnummer, '^\+[1-9][0-9]{7,14}$')),
Email VARCHAR(50) UNIQUE,
CONSTRAINT chk_email_lieferung CHECK (REGEXP_LIKE(Email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')),
Lieferdatum DATE
);

CREATE TABLE RE_MEDIUM_GENRE(
    GenreID NUMBER,
    MediumID NUMBER,
    FOREIGN KEY (GenreID) REFERENCES Genre(GenreID),
    FOREIGN KEY (MediumID) REFERENCES Medium(MediumID)
);

ALTER TABLE Kunde
ADD (Stadt VARCHAR2(50))
ADD (Postleitzahl NUMBER(5));

ALTER TABLE Lieferung
ADD (MITARBEITERID NUMBER)
ADD (FOREIGN KEY (MITARBEITERID) REFERENCES Mitarbeiter(MITARBEITERID));

ALTER TABLE Exemplar 
ADD (MediumID NUMBER)
ADD (AusleihID Number)
ADD (LieferungID NUMBER)
ADD(FOREIGN KEY (MediumID)REFERENCES Medium(MediumID))
ADD(FOREIGN KEY (AusleihID)REFERENCES Ausleihe(AusleihID))
ADD (FOREIGN KEY (LieferungID) REFERENCES Lieferung(LieferungID));

ALTER TABLE Ausleihe
ADD (MitarbeiterID Number)
ADD (KundenID NUMBER)
ADD (FOREIGN KEY (KundenID) REFERENCES Kunde(KundenID))
ADD (FOREIGN KEY (MitarbeiterID) REFERENCES Mitarbeiter(MitarbeiterID));

ALTER TABLE MEDIUM
ADD(FreigabeID Number)
ADD (Fortsetzung_von NUMBER)
ADD (FOREIGN KEY (FreigabeID) REFERENCES Altersfreigabe(FreigabeID))
ADD (FOREIGN KEY (Fortsetzung_von) REFERENCES MEDIUM(MEDIUMID));

--Kunde
INSERT INTO Kunde (KundenID, Anrede, Nachname, Vorname, Geburtsdatum, Adresse, Telefonnummer, Email, Stadt, Postleitzahl)
VALUES (1, 'Herr', 'Müller', 'Max', TO_DATE('1990-05-12','YYYY-MM-DD'), 'Musterstraße 1', '+491701234567', 'max.mueller@example.com', 'Berlin', 10115);

INSERT INTO Kunde (KundenID, Anrede, Nachname, Vorname, Geburtsdatum, Adresse, Telefonnummer, Email, Stadt, Postleitzahl)
VALUES (2, 'Frau', 'Schmidt', 'Anna', TO_DATE('1985-09-30','YYYY-MM-DD'), 'Beispielweg 5', '+491761234568', 'anna.schmidt@example.com', 'Hamburg', 20095);

INSERT INTO Kunde (KundenID, Anrede, Nachname, Vorname, Geburtsdatum, Adresse, Telefonnummer, Email, Stadt, Postleitzahl)
VALUES (3, 'Herr', 'Meier', 'Peter', TO_DATE('2000-01-20','YYYY-MM-DD'), 'Hauptstraße 10', '+491771234569', 'peter.meier@example.com', 'München', 80331);

--Mitarbeiter
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Geburtsdatum, Email, Telefonnummer, Position)
VALUES (1, 'Laura', 'Fischer', TO_DATE('1980-07-15','YYYY-MM-DD'), 'laura.fischer@example.com', '+491601234567', 'Filialleiter');

INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Geburtsdatum, Email, Telefonnummer, Position)
VALUES (2, 'Tom', 'Becker', TO_DATE('1992-03-22','YYYY-MM-DD'), 'tom.becker@example.com', '+491701234568', 'Mitarbeiter');

INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Geburtsdatum, Email, Telefonnummer, Position)
VALUES (3, 'Sophie', 'Neumann', TO_DATE('1995-11-10','YYYY-MM-DD'), 'sophie.neumann@example.com', '+491751234569', 'Teamleiter');

--Ausleihe
INSERT INTO Ausleihe (AusleihID, Ausleihdatum, Rueckgabedatum, Rueckgabe_erfolgt,KundenID, MitarbeiterID )
VALUES (1, TO_DATE('2025-11-10','YYYY-MM-DD'), TO_DATE('2025-11-15','YYYY-MM-DD'), 'Nein', 1, 2);

INSERT INTO Ausleihe (AusleihID, Ausleihdatum, Rueckgabedatum, Rueckgabe_erfolgt, KundenID,MitarbeiterID)
VALUES (2, TO_DATE('2025-11-11','YYYY-MM-DD'), TO_DATE('2025-11-18','YYYY-MM-DD'), 'Nein', 2, 1);

INSERT INTO Ausleihe (AusleihID, Ausleihdatum, Rueckgabedatum, Rueckgabe_erfolgt, KundenID,MitarbeiterID )
VALUES (3, TO_DATE('2025-11-12','YYYY-MM-DD'), TO_DATE('2025-11-19','YYYY-MM-DD'), 'Nein', 3, 3);

--Lieferung
INSERT INTO Lieferung (LieferungID, Firmenname, Adresse, Telefonnummer, Email, Lieferdatum, MitarbeiterID)
VALUES (1, 'Mediashop GmbH', 'Lieferstraße 1', '+491601234570', 'kontakt@mediashop.de', TO_DATE('2025-11-01','YYYY-MM-DD'), 1);

INSERT INTO Lieferung (LieferungID, Firmenname, Adresse, Telefonnummer, Email, Lieferdatum, MitarbeiterID)
VALUES (2, 'Filmcenter AG', 'Hauptweg 2', '+491601234571', 'info@filmcenter.de', TO_DATE('2025-11-05','YYYY-MM-DD'), 2);

INSERT INTO Lieferung (LieferungID, Firmenname, Adresse, Telefonnummer, Email, Lieferdatum, MitarbeiterID)
VALUES (3, 'VideoPro GmbH', 'Beispielallee 3', '+491601234572', 'service@videopro.de', TO_DATE('2025-11-08','YYYY-MM-DD'), 3);



--Altersfreigabe
INSERT INTO Altersfreigabe (FreigabeID, Mindestalter, Bezeichnung, Im_System, Beschreibung)
VALUES (1, 0, 'FSK 0', 'FSK', 'Freigegeben ohne Altersbeschränkung');

INSERT INTO Altersfreigabe (FreigabeID, Mindestalter, Bezeichnung, Im_System, Beschreibung)
VALUES (2, 6, 'FSK 6', 'FSK', 'Freigegeben ab 6 Jahren');

INSERT INTO Altersfreigabe (FreigabeID, Mindestalter, Bezeichnung, Im_System, Beschreibung)
VALUES (3, 12, 'FSK 12', 'FSK', 'Freigegeben ab 12 Jahren');

--Medium
INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID, Fortsetzung_von)
VALUES (1, 'Film A', 2020, 'Actionfilm', 'DVD', 'Netflix', 12, 3, NULL);

INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID, Fortsetzung_von)
VALUES (2, 'Film B', 2018, 'Kinderfilm', 'BluRay', 'Disney+', 0, 1, NULL);

INSERT INTO Medium (MediumID, Titel, Erscheinungsjahr, Beschreibung, Im_Format, Plattform, Mindestalter, FreigabeID, Fortsetzung_von)
VALUES (3, 'Film C', 2021, 'Komödie', 'DVD', 'Amazon Prime', 6, 2, 1);

--Genre
INSERT INTO Genre (GenreID, Bezeichnung, Beschreibung)
VALUES (1, 'Action', 'Actionreiche Filme');

INSERT INTO Genre (GenreID, Bezeichnung, Beschreibung)
VALUES (2, 'Komödie', 'Lustige Filme');

INSERT INTO Genre (GenreID, Bezeichnung, Beschreibung)
VALUES (3, 'Kinderfilm', 'Filme für Kinder');





--Exemplar
INSERT INTO Exemplar (ExemplarID, Zustand, verfuegbar, MediumID, AusleihID, LieferungID)
VALUES (1, 'Neuwertig', 'Ja', 1, NULL, 1);

INSERT INTO Exemplar (ExemplarID, Zustand, verfuegbar, MediumID, AusleihID, LieferungID)
VALUES (2, 'Gut', 'Ja', 2, NULL, 2);

INSERT INTO Exemplar (ExemplarID, Zustand, verfuegbar, MediumID, AusleihID, LieferungID)
VALUES (3, 'Defekt', 'Nein', 3, NULL, 3);

--RE_MEDIUM_GENRE
INSERT INTO RE_MEDIUM_GENRE (GenreID, MediumID)
VALUES (1, 1);

INSERT INTO RE_MEDIUM_GENRE (GenreID, MediumID)
VALUES (2, 3);

INSERT INTO RE_MEDIUM_GENRE (GenreID, MediumID)
VALUES (3, 2);

COMMIT;

/*

-- Prüfe ob CHECK ((Zustand = 'Defekt' AND verfuegbar = 'Nein') OR (Zustand <> 'Defekt'))
INSERT INTO Exemplar (ExemplarID, Zustand, verfuegbar) VALUES (1, 'Defekt', 'Ja');

-- Telefonummer ohne +49
INSERT INTO Kunde (KundenID, Anrede, Nachname, Vorname, Geburtsdatum, Adresse, Telefonnummer, Email, Stadt, Postleitzahl)
VALUES (2, 'Frau', 'Schmidt', 'Anna', TO_DATE('1985-09-30','YYYY-MM-DD'), 'Beispielweg 5', '1761234567', 'anna.schmidt@example.com', 'Hamburg', 20095);

-- Unique keine dopplung
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Geburtsdatum, Email, Telefonnummer, Position)
VALUES (4, 'Laura', 'Fischer', TO_DATE('1980-07-15','YYYY-MM-DD'), 'laura.fischer@example.com', '+491601234567', 'Filialleiter');
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Geburtsdatum, Email, Telefonnummer, Position)
VALUES (5, 'Laura', 'Fischer', TO_DATE('1980-07-15','YYYY-MM-DD'), 'laura.fischer@example.com', '+491601234567', 'Filialleiter');

-- Primary keine dopplung
INSERT INTO Mitarbeiter (MitarbeiterID, Vorname, Nachname, Geburtsdatum, Email, Telefonnummer, Position)
VALUES (5, 'Laura', 'Fischer', TO_DATE('1980-07-15','YYYY-MM-DD'), 'laura.fischer@exale.com', '+49163124567', 'Filialleiter');

-- Mindestalter 0,6,12,16 oder 18
INSERT INTO Altersfreigabe (FreigabeID, Mindestalter, Bezeichnung, Im_System, Beschreibung)
VALUES (10, 13, 'FSK 12', 'FSK', 'Freigegeben ab 12 Jahren');

-- NOT NULL
INSERT INTO Kunde (KundenID, Anrede,  Vorname, Geburtsdatum, Adresse, Telefonnummer, Email, Stadt, Postleitzahl)
VALUES (9, 'Herr',  'Max', TO_DATE('1990-05-12','YYYY-MM-DD'), 'Musterstraße 1', '+491703134567', 'max.mue3ler@example.com', 'Berlin', 10115);
*/