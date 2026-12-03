Create table pracownik (
id_pracownika int auto_increment primary key,
imie varchar(40) not null,
nazwisko varchar(60) not null,
data_urodzenia DATE not null 
);

INSERT INTO pracownik (imie, nazwisko, data_urodzenia)
VALUES 
	('Jan', 'Kowalski', '1989-01-22'),
    ('Frank', 'Nowak', '1999-05-10'),
    ('Adam', 'Kopniak', '2000-12-05');

SELECT * FROM pracownik;

UPDATE pracownik
SET data_urodzenia = '2001-06-15'
WHERE id_pracownika = 2;

create table zadanie (
id_zadania int auto_increment primary key,
nazwa_zadania varchar(150) not null,
priorytet enum('normalny', 'wysoki', 'niski'),
opis longtext,
pracownik INT null, foreign key(pracownik) REFERENCES pracownik(id_pracownika) ON DELETE SET NULL
);

SELECT * FROM zadanie;

ALTER TABLE zadanie 
MODIFY priorytet ENUM('normalny', 'wysoki', 'niski') default ('normalny');

INSERT INTO zadanie (nazwa_zadania, priorytet, opis, pracownik) 
VALUES 	('Przygotowywanie raportu', 'wysoki', 'Wykonać raport jak w najszybszym czasie', 1),
		('Sprawdzanie wyników poprzednich raportów', default, 'Sprawdzić wyniki raportów', 2),
		('Wykonać różnicę między raportami świeżymi, a nowymi raportami', 'niski', 'Porównać różnicę', 3);
        
SELECT * FROM zadanie;

CREATE TABLE projekt (
	id_projektu int auto_increment primary key,
    nazwa_projektu VARCHAR(150),
    data_rozpoczęcia DATE not null,
    data_zakonczenia DATE
);

ALTER TABLE projekt ADD menedzer_projektu INT, ADD CONSTRAINT
FOREIGN KEY (menedzer_projektu) REFERENCES pracownik(id_pracownika);

SELECT * FROM projekt;

INSERT INTO projekt (nazwa_projektu, data_rozpoczęcia, data_zakonczenia, menedzer_projektu)
VALUES ('Aplikacja na telefon', '2026-10-29', null, 2),
('Ulepszenie systemu bezpieczeństwa', '2025-12-20', '2026-05-07', 1);

SELECT * FROM projekt;

ALTER TABLE zadanie ADD COLUMN projekt INT, ADD CONSTRAINT
FOREIGN KEY (projekt) REFERENCES projekt(id_projektu) ON DELETE CASCADE;

SELECT * FROM zadanie;

UPDATE zadanie SET projekt = 3 WHERE id_zadania = 3;

CREATE TABLE sprint (
id_sprintu INT auto_increment primary key,
numer_sprintu INT UNSIGNED,
data_rozpoczecia DATE,
data_zakończenia DATE
);
ALTER TABLE zadanie ADD COLUMN sprint INT, ADD FOREIGN KEY (sprint) references sprint(id_sprintu)  ON DELETE SET NULL;

select * FROM sprint;
SELECT * FROM zadanie;
INSERT INTO sprint (numer_sprintu, data_rozpoczecia, data_zakończenia) values
(1, '2000-05-10', '2000-05-20');

UPDATE zadanie set sprint = 1 WHERE id_zadania in (1,2);

SELECT * FROM status;
CREATE TABLE status (
id_statusu INT auto_increment primary key,
nazwa_statusu VARCHAR(20)
);

INSERT INTO status (nazwa_statusu) values
('status 1'),
('status 2'),
('status 3');

CREATE TABLE zadanie_has_status (
id_zdarzenia INT auto_increment primary key,
id_zadania INT null, foreign key(id_zadania) REFERENCES zadanie(id_zadania) ON DELETE SET NULL,
id_statusu INT null, foreign key(id_statusu) references status(id_statusu) ON DELETE SET NULL,
data_zdarzenia DATETIME DEFAULT current_timestamp
);

INSERT INTO zadanie_has_status (id_zdarzenia, id_zadania, id_statusu) VALUES
(1, 1 , 1),
(2, 2 , 2),
(3, 3, 3);
DELETE FROM zadanie_has_status WHERE id_zdarzenia = 3;
SELECT * FROM zadanie_has_status;

DELETE FROM projekt WHERE id_projektu = 1;
SELECT * from projekt;
SELECT * FROM zadanie;
ALTER TABLE zadanie drop foreign key zadanie_ibfk_3;
DROP TABLE sprint;

-- lab_04 -- 
SELECT * FROM pracownik;
ALTER TABLE zadanie 
DROP FOREIGN KEY zadanie_ibfk_1
;

ALTER TABLE projekt 
DROP FOREIGN KEY projekt_ibfk_1
;

ALTER TABLE pracownik MODIFY id_pracownika INT AUTO_INCREMENT NOT NULL;
ALTER TABLE pracownik
DROP PRIMARY KEY 
;

ALTER TABLE pracownik
MODIFY id_pracownika INT PRIMARY KEY
;

ALTER TABLE zadanie 
ADD constraint fk_zadanie_pracownik
	FOREIGN KEY (pracownik) references pracownik(id_pracownika)
    on delete set null
;
SELECT * FROM projekt;
ALTER TABLE projekt 
ADD constraint fk_menedzer_projektu
	FOREIGN KEY (menedzer_projektu) references pracownik(id_pracownika)
;


ALTER TABLE zadanie 
ADD COLUMN godziny_szacowane INTEGER DEFAULT 8
;
SELECT * FROM zadanie;
SELECT * FROM projekt;
UPDATE zadanie SET godziny_szacowane = 4 WHERE id_zadania = 1;

ALTER TABLE zadanie ALTER COLUMN godziny_szacowane SET DEFAULT 6;

INSERT INTO zadanie (nazwa_zadania) VALUES ('zad2');
DELETE FROM zadanie WHERE id_zadania = '4';

ALTER TABLE projekt 
ADD COLUMN opis_kratki VARCHAR(50) NULL;

ALTER TABLE projekt MODIFY opis_kratki 
VARCHAR(200);

UPDATE projekt SET opis_kratki = 'MVP' WHERE id_projektu = '2';

ALTER TABLE projekt DROP COLUMN opis_kratki;

ALTER TABLE projekt DROP FOREIGN KEY projekt_ibfk_2;

ALTER TABLE zadanie
ADD constraint fk_zadanie_projekt
	FOREIGN KEY (projekt) references projekt(id_projektu) ON DELETE SET NULL
;

DELETE FROM projekt WHERE id_projektu = '2';

SELECT * FROM zadanie;


-- LAB 6 --

SELECT * FROM EMPLOYE;
SELECT * FROM CLIENT;
SELECT * FROM `ORDER`;

-- zad1 --
SELECT AVG(pensja) AS srednia_pensji FROM EMPLOYE;
SELECT AVG(pensja) AS Srednia_pensji, JOB_POSITION_ID, COUNT(JOB_POSITION_ID) AS Liczba_pracowników FROM EMPLOYE GROUP BY JOB_POSITION_ID;
SELECT DEPARTMENT_ID, AVG(YEAR(CURRENT_DATE()) - YEAR(BIRTH_DATE)) AS Srednia_wieku FROM EMPLOYE WHERE DEPARTMENT_ID GROUP BY DEPARTMENT_ID;

-- zad2 --

SELECT DEPARTMENT_ID, SUM(pensja) as Pensja FROM EMPLOYE GROUP BY DEPARTMENT_ID ORDER BY DEPARTMENT_ID DESC;
SELECT JOB_POSITION_ID, AVG(pensja) AS s_pensja FROM EMPLOYE GROUP BY JOB_POSITION_ID HAVING COUNT(*) >= 3 AND AVG(pensja) > 3000;
SELECT DEPARTMENT_ID, COUNT(DISTINCT pensja) AS Rozne_pensje FROM EMPLOYE GROUP BY DEPARTMENT_ID HAVING COUNT(*) > 4 ORDER BY Rozne_pensje; 

-- zad3 --
CREATE TABLE DEPARTMENT AS SELECT * FROM company_2025.DEPARTMENT;
CREATE TABLE JOB_POSITION AS SELECT * FROM company_2025.JOB_POSITION;

SELECT * FROM DEPARTMENT;
SELECT * FROM JOB_POSITION;

SELECT DEPARTMENT_NAME, COUNT(EMPLOYE.JOB_POSITION_ID) AS Liczba_pracownikow FROM DEPARTMENT LEFT JOIN EMPLOYE ON EMPLOYE.DEPARTMENT_ID = DEPARTMENT.DEPARTMENT_ID GROUP BY DEPARTMENT_NAME;
SELECT DEPARTMENT_NAME, CONCAT(EMPLOYE.FIRST_NAME, ' ', EMPLOYE.LAST_NAME) AS Imie_Nazwisko FROM DEPARTMENT LEFT JOIN EMPLOYE ON EMPLOYE.DEPARTMENT_ID = DEPARTMENT.DEPARTMENT_ID;

-- zad4 --
SELECT EMPLOYE.LAST_NAME, DEPARTMENT.DEPARTMENT_NAME FROM DEPARTMENT NATURAL JOIN EMPLOYE WHERE EMPLOYE.BIRTH_DATE LIKE '1990-%' OR '2000-%';
SELECT CONCAT(EMPLOYE.FIRST_NAME, ' ', EMPLOYE.LAST_NAME) AS Imie_Nazwisko FROM DEPARTMENT NATURAL JOIN EMPLOYE WHERE DEPARTMENT_NAME = "Magazyn" ORDER BY EMPLOYE.BIRTH_DATE ASC LIMIT 5;
SELECT CONCAT(c1.SHORT_NAME, ' - ', c2.SHORT_NAME) AS NAZWA FROM CLIENT c1 INNER JOIN CLIENT c2 ON c1.CLIENT_ID + 5 = c2.CLIENT_ID; 

-- zad5 --
SELECT JOB_POSITION_ID, ROUND(AVG(EMPLOYE.pensja), 2) AS Srednie_zarobki FROM DEPARTMENT JOIN EMPLOYE ON EMPLOYE.DEPARTMENT_ID = DEPARTMENT.DEPARTMENT_ID WHERE DEPARTMENT.DEPARTMENT_NAME NOT IN ("IT", "HR") GROUP BY JOB_POSITION_ID HAVING COUNT(EMPLOYE.EMPLOYEE_NAME) > 3;
SELECT EMPLOYE.JOB_POSITION_ID, EMPLOYE.FIRST_NAME, EMPLOYE.LAST_NAME, zapy.Najmłodsza_osoba, zapy.Najstarsza_osoba, DEPARTMENT.DEPARTMENT_NAME FROM EMPLOYE JOIN DEPARTMENT ON EMPLOYE.DEPARTMENT_ID = DEPARTMENT.DEPARTMENT_ID JOIN(SELECT JOB_POSITION_ID, MAX(BIRTH_DATE) AS Najmłodsza_osoba, MIN(BIRTH_DATE) AS Najstarsza_osoba FROM EMPLOYE GROUP BY JOB_POSITION_ID) zapy ON EMPLOYE.JOB_POSITION_ID = zapy.JOB_POSITION_ID;