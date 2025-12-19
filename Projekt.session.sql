DROP TABLE IF EXISTS Kunde;
DROP TABLE IF EXISTS Mitarbeiter;
DROP TABLE IF EXISTS Medium;
DROP TABLE IF EXISTS Altersfreigabe;
DROP TABLE IF EXISTS Genre;
DROP TABLE IF EXISTS Lieferung;
DROP TABLE IF EXISTS Lieferant;
DROP TABLE IF EXISTS Exemplar;
DROP TABLE IF EXISTS Ausleih;



CREATE TABLE Kunde(
KundenID INTEGER PRIMARY KEY,
Anrede VARCHAR(5) CHECK (Anrede IN ('Herr','Frau')),
Nachname VARCHAR(30),
Vorname VARCHAR(50),
Geburtsdatum DATE,
Adresse VARCHAR (50),
Email VARCHAR (50),
Telefonnummer VARCHAR2(16)
    CHECK (REGEXP_LIKE(Telefonnummer, '^\+[1-9][0-9]{7,14}$'))
);

CREATE TABLE Ausleih(
AusleihID INTEGER PRIMARY KEY,
Ausleihdatum DATE,
Rueckgabedatum DATE,
Rueckgabe_erfolgt VARCHAR (5) CHECK(Rueckgabe_erfolgt IN('Ja','Nein'))
);

CREATE TABLE Mitarbeiter(
Mitarbeiter INTEGER PRIMARY KEY,
Vorname VARCHAR(50),
Nachname VARCHAR(30),
Geburtsdatum DATE,
Email VARCHAR(50),
Telefonnummer VARCHAR2(16)
    CHECK (REGEXP_LIKE(Telefonnummer, '^\+[1-9][0-9]{7,14}$')),
Position VARCHAR(30)
);

CREATE TABLE Exemplar(
ExemplarID INTEGER PRIMARY KEY,
Zustand VARCHAR(15)
CHECK(ZUSTAND IN('NEUWERTIG','SEHR GUT','GUT','In Ordnung','Defekt')),
verfuegbar VARCHAR(5) CHECK(verfuegbar IN('Ja','Nein'))
);


CREATE TABLE Medium(
MediumID INTEGER PRIMARY KEY,
Titel VARCHAR(50),
--Erscheinungsjahr DATE,
Erscheinungsjahr YEAR,
Beschreibung VARCHAR(200),
Im_Format VARCHAR(30),
Plattform VARCHAR(30),
Mindestalter NUMBER(2) 
    CHECK (Mindestalter BETWEEN 0 AND 18)
FreigabeID INTEGER 
    REFERENCES Altersfreigabe(FreigabeID),
CHECK (Erscheinungsjahr BETWEEN 1900 AND EXTRACT(YEAR FROM SYSDATE))
-- Format ist ein SQL BEFEHL(?), deshalb Im_Format unbenannt
);

CREATE TABLE Altersfreigabe(
FreigabeID INTEGER PRIMARY KEY,
Mindestalter NUMBER(2),
Bezeichnung VARCHAR(50),
Im_System VARCHAR(30),
Beschreibung VARCHAR(30)
-- System ist ein SQL BEFEHL(?), deshalb Im_System unbenannt
Mindestalter   NUMBER(2) CHECK (Mindestalter BETWEEN 0 AND 18),
);

CREATE TABLE Genre(
GenreID INTEGER PRIMARY KEY,
Bezeichnung VARCHAR(30),
Beschreibung VARCHAR(30)
);

CREATE TABLE Lieferung(
LieferungID INTEGER PRIMARY KEY,
Lieferdatm DATE
);

CREATE TABLE Lieferant(
LieferantID INTEGER PRIMARY KEY,
Firmenname VARCHAR(30),
Adresse VARCHAR(50),
Telefonnummer VARCHAR2(16)
    CHECK (REGEXP_LIKE(Telefonnummer, '^\+[1-9][0-9]{7,14}$')),
Email VARCHAR(50)
);




