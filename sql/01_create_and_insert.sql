--10
CREATE SEQUENCE PACIENT_SEQ START WITH 1;
CREATE SEQUENCE ANGAJAT_SEQ START WITH 1;
CREATE SEQUENCE DEPARTAMENT_SEQ START WITH 1;
CREATE SEQUENCE SPECIALIZARE_SEQ START WITH 1;
CREATE SEQUENCE CABINET_SEQ START WITH 1;
CREATE SEQUENCE PROGRAMARE_SEQ START WITH 1;
CREATE SEQUENCE TRATAMENT_SEQ START WITH 1;
CREATE SEQUENCE PRODUS_SEQ START WITH 1;
CREATE SEQUENCE FURNIZOR_SEQ START WITH 1;
CREATE SEQUENCE COMANDA_SEQ START WITH 1;
CREATE SEQUENCE FACTURA_SEQ START WITH 1;


--11
--tabela pacient
CREATE TABLE PACIENT(
id_pacient NUMBER(4) DEFAULT PACIENT_SEQ.NEXTVAL PRIMARY KEY,
nume VARCHAR2(50) NOT NULL,
prenume VARCHAR2(50) NOT NULL,
telefon VARCHAR2(10) NOT NULL,
email VARCHAR2(50) 
);

INSERT INTO PACIENT(nume, prenume, telefon, email)
VALUES('Pop', 'Andrei', '0711335178', 'andrei@gmail.com');

INSERT INTO PACIENT(nume, prenume, telefon, email)
VALUES('Belceanu', 'Maria', '0723926729', 'maria@gmail.com');

INSERT INTO PACIENT(nume, prenume, telefon, email)
VALUES('Dumitru', 'Pavel', '0773260890', 'pavel@yahoo.com');

INSERT INTO PACIENT(nume, prenume, telefon, email)
VALUES('Barbu', 'Eric', '0743188902', 'eric@gmail.com');

INSERT INTO PACIENT(nume, prenume, telefon, email)
VALUES('Savulescu', 'Ema', '0784216247', 'ema@yahoo.com');

INSERT INTO PACIENT(nume, prenume, telefon, email)
VALUES('Trandafir', 'Carmen', '0768032611', 'carmen@gmail.com');

INSERT INTO PACIENT(nume, prenume, telefon, email)
VALUES('Enescu', 'Elisa', '0742816454', 'elisa@gmail.com');

INSERT INTO PACIENT(nume, prenume, telefon, email)
VALUES('Vladescu', 'Radu', '0770835862', 'radu@yahoo.com');

SELECT *
FROM PACIENT
ORDER BY id_pacient;


--tabela departament
CREATE TABLE DEPARTAMENT(
id_departament NUMBER(4) DEFAULT DEPARTAMENT_SEQ.NEXTVAL PRIMARY KEY,
nume_departament VARCHAR2(50) NOT NULL,
etaj NUMBER(2) NOT NULL
);

INSERT INTO DEPARTAMENT(nume_departament, etaj)
VALUES('Ortodontie', 1);

INSERT INTO DEPARTAMENT(nume_departament, etaj)
VALUES('Chirurgie dentara', 2);

INSERT INTO DEPARTAMENT(nume_departament, etaj)
VALUES('Implantologie', 2);

INSERT INTO DEPARTAMENT(nume_departament, etaj)
VALUES('Radiologie', 1);

INSERT INTO DEPARTAMENT(nume_departament, etaj)
VALUES('Pedodontie', 3);

INSERT INTO DEPARTAMENT(nume_departament, etaj)
VALUES('Endodontie', 3);

SELECT *
FROM DEPARTAMENT
ORDER BY id_departament;



--tabela angajat
CREATE TABLE ANGAJAT(
id_angajat NUMBER(4) DEFAULT ANGAJAT_SEQ.NEXTVAL PRIMARY KEY,
nume VARCHAR2(50) NOT NULL,
prenume VARCHAR2(50) NOT NULL,
salariu NUMBER(6) NOT NULL,
telefon VARCHAR2(10) NOT NULL,
data_angajare DATE NOT NULL,
id_departament NUMBER(4) NOT NULL,
FOREIGN KEY (id_departament) REFERENCES DEPARTAMENT(id_departament)
);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Mateiescu', 'Sebastian', 8500, '0713845267', DATE '2021-03-12', 1);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Ciobanu', 'Irina', 7200, '0792643815', DATE '2020-06-16', 2);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Neagu', 'Tudor', 9100, '0735182946', DATE '2019-09-11', 3);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Dragan', 'Crina', 5000, '0774821635', DATE '2023-01-05', 4);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Manole', 'Diana', 6000, '0749316285', DATE '2018-11-18', 5);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Predescu', 'Claudiu', 5400, '0726471938', DATE '2022-04-30', 6);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Stanciu', 'Mihail', 4700, '0781359246', DATE '2023-07-14', 1);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Barbulescu', 'Horia', 11000, '0752948173', DATE '2016-04-22', 2);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Dobre', 'Ana', 7900, '0763814592', DATE '2021-08-21', 3);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Pavelescu', 'Iulian', 5750, '0715928364', DATE '2022-12-17', 4);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Pascalopol', 'Alina', 6000, '0794381652', DATE '2019-05-03', 5);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Sandu', 'Maia', 5800, '0742869315', DATE '2021-10-11', 6);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Lupu', 'Sorana', 9300, '0728351946', DATE '2019-02-28', 1);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Serban', 'Elena', 7600, '0771946283', DATE '2020-07-07', 2);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Tamas', 'Andreea', 8400, '0758632194', DATE '2018-06-19', 3);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Rosu', 'Valentin', 5000, '0732946815', DATE '2023-01-24', 4);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Grigorescu', 'Vlad', 6500, '0716283954', DATE '2022-09-15', 5);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Stanescu', 'Ioana', 6200, '0784529316', DATE '2021-03-13', 6);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Tecuceanu', 'Sorina', 7100, '0769142853', DATE '2020-11-01', 1);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Barca', 'Victoria', 8700, '0745739182', DATE '2018-04-22', 2);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Ghita', 'Razvan', 7000, '0725819436', DATE '2017-08-14', 4);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Dinu', 'Eliza', 8000, '0783642159', DATE '2020-02-27', 6);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Vasile', 'Adrian', 6900, '0736418529', DATE '2021-06-08', 1);

INSERT INTO ANGAJAT(nume, prenume, salariu, telefon, data_angajare, id_departament)
VALUES('Manea', 'Denisa', 7400, '0719583246', DATE '2019-10-17', 3);

SELECT *
FROM ANGAJAT
ORDER BY id_angajat;


--subentitatea medic
CREATE TABLE MEDIC(
id_angajat NUMBER(4) PRIMARY KEY,
parafa VARCHAR2(20) NOT NULL UNIQUE,
grad VARCHAR2(30) NOT NULL,
FOREIGN KEY(id_angajat) REFERENCES ANGAJAT(id_angajat)
);

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(1, 'PAR1543', 'Medic specialist');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(3, 'PAR1298', 'Medic primar');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(8, 'PAR0022', 'Medic specialist');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(5, 'PAR3452', 'Medic primar');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(15, 'PAR5672', 'Medic specialist');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(13, 'PAR1782', 'Medic primar');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(19, 'PAR7432', 'Medic specialist');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(20, 'PAR1008', 'Medic primar');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(21, 'PAR4829', 'Medic specialist');

INSERT INTO MEDIC(id_angajat, parafa, grad)
VALUES(22, 'PAR5210', 'Medic primar');

SELECT *
FROM MEDIC
ORDER BY id_angajat;


--subentitatea asitent
CREATE TABLE ASISTENT(
id_angajat NUMBER(4) PRIMARY KEY,
nivel VARCHAR2(30) NOT NULL,
calificare VARCHAR2(50) NOT NULL,
FOREIGN KEY(id_angajat) REFERENCES ANGAJAT(id_angajat)
);

INSERT INTO ASISTENT(id_angajat, nivel, calificare)
VALUES(4, 'Junior', 'Asistent radiologie');

INSERT INTO ASISTENT(id_angajat, nivel, calificare)
VALUES(9, 'Senior', 'Asistent implantologie');

INSERT INTO ASISTENT(id_angajat, nivel, calificare)
VALUES(12, 'Junior', 'Asistent endodontie');

INSERT INTO ASISTENT(id_angajat, nivel, calificare)
VALUES(14, 'Senior', 'Asistent chirurgie dentara');

INSERT INTO ASISTENT(id_angajat, nivel, calificare)
VALUES(16, 'Junior', 'Asistent radiologie');

INSERT INTO ASISTENT(id_angajat, nivel, calificare)
VALUES(17, 'Senior', 'Asistent pedodontie');

INSERT INTO ASISTENT(id_angajat, nivel, calificare)
VALUES(18, 'Junior', 'Asistent endodontie');

INSERT INTO ASISTENT(id_angajat, nivel, calificare)
VALUES(23, 'Senior', 'Asistent ortodontie');

SELECT *
FROM ASISTENT
ORDER BY id_angajat;


--subentitatea receptioner
CREATE TABLE RECEPTIONER(
id_angajat NUMBER(4) PRIMARY KEY,
tura NUMBER(1) NOT NULL,
FOREIGN KEY(id_angajat) REFERENCES ANGAJAT(id_angajat)
);

INSERT INTO RECEPTIONER(id_angajat, tura)
VALUES(7,1);

INSERT INTO RECEPTIONER(id_angajat, tura)
VALUES(2,2);

INSERT INTO RECEPTIONER(id_angajat, tura)
VALUES(24,1);

INSERT INTO RECEPTIONER(id_angajat, tura)
VALUES(10,2);

INSERT INTO RECEPTIONER(id_angajat, tura)
VALUES(11,1);

INSERT INTO RECEPTIONER(id_angajat, tura)
VALUES(6,2);

SELECT *
FROM RECEPTIONER
ORDER BY id_angajat;


--tabela specializare
CREATE TABLE SPECIALIZARE(
id_specializare NUMBER(4) DEFAULT SPECIALIZARE_SEQ.NEXTVAL PRIMARY KEY,
nume_specializare VARCHAR2(50) NOT NULL,
descriere VARCHAR2(100)
);

INSERT INTO SPECIALIZARE(nume_specializare, descriere)
VALUES('Ortodontie', 'Corectarea pozitiei dintilor si a muscaturii');

INSERT INTO SPECIALIZARE(nume_specializare, descriere)
VALUES('Chirurgie dentara', 'Interventii chirurgicale orale si dentare');

INSERT INTO SPECIALIZARE(nume_specializare, descriere)
VALUES('Implantologie', 'Inserarea implanturilor dentare');

INSERT INTO SPECIALIZARE(nume_specializare, descriere)
VALUES('Radiologie', 'Realizarea si interpretarea radiografiilor dentare');

INSERT INTO SPECIALIZARE(nume_specializare, descriere)
VALUES('Pedodontie', 'Tratamentul stomatologic al copiilor');

INSERT INTO SPECIALIZARE(nume_specializare, descriere)
VALUES('Endodontie', 'Tratamente de canal si afectiuni dentare interne');

INSERT INTO SPECIALIZARE(nume_specializare, descriere)
VALUES('Protetica dentara', 'Refacerea si inlocuirea dintilor lipsa');

INSERT INTO SPECIALIZARE(nume_specializare, descriere)
VALUES('Parodontologie', 'Tratamentul afectiunilor gingivale');

SELECT *
FROM SPECIALIZARE
ORDER BY id_specializare;

--tabela cabinet
CREATE TABLE CABINET(
id_cabinet NUMBER(4) DEFAULT CABINET_SEQ.NEXTVAL PRIMARY KEY,
numar NUMBER(3) NOT NULL,
dotari VARCHAR2(20) NOT NULL,
id_departament NUMBER(4) NOT NULL,
FOREIGN KEY(id_departament) REFERENCES DEPARTAMENT(id_departament)
);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(101, 'standard', 1);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(102, 'modern', 1);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(201, 'avansat', 2);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(202, 'modern', 2);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(203, 'standard', 2);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(204, 'avansat', 3);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(205, 'modern', 3);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(103, 'avansat', 4);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(301, 'standard', 5);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(302, 'modern', 6);

INSERT INTO CABINET(numar, dotari, id_departament)
VALUES(303, 'avansat', 6);

SELECT *
FROM CABINET
ORDER BY id_cabinet;

--tabela programare
CREATE TABLE PROGRAMARE(
id_programare NUMBER(4) DEFAULT PROGRAMARE_SEQ.NEXTVAL PRIMARY KEY,
id_pacient NUMBER(4) NOT NULL,
id_medic NUMBER(4) NOT NULL,
id_asistent NUMBER(4) NOT NULL,
id_receptioner NUMBER(4) NOT NULL,
id_cabinet NUMBER(4) NOT NULL,
data DATE NOT NULL,
ora VARCHAR2(5) NOT NULL,
FOREIGN KEY(id_pacient) REFERENCES PACIENT(id_pacient),
FOREIGN KEY(id_medic) REFERENCES MEDIC(id_angajat),
FOREIGN KEY(id_asistent) REFERENCES ASISTENT(id_angajat),
FOREIGN KEY(id_receptioner) REFERENCES RECEPTIONER(id_angajat),
FOREIGN KEY(id_cabinet) REFERENCES CABINET(id_cabinet)
);

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(1, 1, 23, 7, 1, DATE '2026-03-07', '09:00');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(2, 13, 23, 24, 2, DATE '2026-03-07', '11:00');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(3, 8, 14, 2, 3, DATE '2026-09-11', '10:30');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(4, 20, 14, 2, 4, DATE '2026-05-24', '14:00');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(5, 21, 4, 10, 8, DATE '2026-08-20', '09:30');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(6, 22, 16, 10, 8, DATE '2026-08-20', '13:00');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(7, 5, 17, 11, 9, DATE '2026-03-09', '10:00');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(8, 19, 12, 6, 10, DATE '2026-04-22', '15:30');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(1, 19, 18, 6, 11, DATE '2026-01-03', '09:00');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(2, 1, 23, 7, 2, DATE '2026-01-03', '12:00');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(3, 13, 23, 24, 1, DATE '2026-03-22', '11:30');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(4, 8, 14, 2, 5, DATE '2026-03-22', '16:00');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(5, 20, 14, 2, 3, DATE '2026-01-01', '08:30');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(6, 22, 4, 10, 8, DATE '2026-11-11', '13:30');

INSERT INTO PROGRAMARE(id_pacient, id_medic, id_asistent, id_receptioner, id_cabinet, data, ora)
VALUES(7, 5, 17, 11, 9, DATE '2026-09-15', '10:30');

SELECT *
FROM PROGRAMARE
ORDER BY id_programare;


--tabela tratament
CREATE TABLE TRATAMENT(
id_tratament NUMBER(4) DEFAULT TRATAMENT_SEQ.NEXTVAL PRIMARY KEY,
nume_tratament VARCHAR2(50) NOT NULL,
pret NUMBER(6) NOT NULL,
durata NUMBER(3) NOT NULL
);

INSERT INTO TRATAMENT(nume_tratament, pret, durata)
VALUES('Consultatie', 150, 30);

INSERT INTO TRATAMENT(nume_tratament, pret, durata)
VALUES('Extractie', 300, 45);

INSERT INTO TRATAMENT(nume_tratament, pret, durata)
VALUES('Implant', 2500, 90);

INSERT INTO TRATAMENT(nume_tratament, pret, durata)
VALUES('Radiografie', 100, 15);

INSERT INTO TRATAMENT(nume_tratament, pret, durata)
VALUES('Tratament carie copil', 200, 40);

INSERT INTO TRATAMENT(nume_tratament, pret, durata)
VALUES('Tratament de canal', 600, 60);

INSERT INTO TRATAMENT(nume_tratament, pret, durata)
VALUES('Montare aparat dentar', 3500, 120);

SELECT *
FROM TRATAMENT
ORDER BY id_tratament;


--tabela produs
CREATE TABLE PRODUS(
id_produs NUMBER(4) DEFAULT PRODUS_SEQ.NEXTVAL PRIMARY KEY,
nume_produs VARCHAR2(50) NOT NULL,
categorie VARCHAR2(50) NOT NULL,
stoc NUMBER(5) NOT NULL,
pret NUMBER(8,2) NOT NULL
);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Manusa medicala', 'Consumabile', 500, 2.5);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Anestezic', 'Consumabile', 100, 25);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Seringa', 'Consumabile', 200, 3);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Aparat dentar metalic', 'Ortodontie', 15, 3500);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Implant', 'Implantologie', 20, 1200);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Fir sutura', 'Chirurgie dentara', 80, 35);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Film radiografie', 'Radiologie', 100, 15);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Sigilant dentar', 'Pedodontie', 35, 45);

INSERT INTO PRODUS(nume_produs, categorie, stoc, pret)
VALUES('Gutaperca', 'Endodontie', 70, 25);

SELECT *
FROM PRODUS
ORDER BY id_produs;


--tabela furnizor
CREATE TABLE FURNIZOR(
id_furnizor NUMBER(4) DEFAULT FURNIZOR_SEQ.NEXTVAL PRIMARY KEY,
nume_furnizor VARCHAR2(50) NOT NULL,
telefon VARCHAR2(10) NOT NULL,
adresa VARCHAR2(100) NOT NULL
);

INSERT INTO FURNIZOR(nume_furnizor, telefon, adresa)
VALUES('DentalMed', '0717826710', 'Str. Ceahlaul 12, Bucuresti');

INSERT INTO FURNIZOR(nume_furnizor, telefon, adresa)
VALUES('OrtoDent', '0743782117', 'Str. Banului 45, Cluj');

INSERT INTO FURNIZOR(nume_furnizor, telefon, adresa)
VALUES('Symbiox', '0737194670', 'Bd. Primaverii 20, Bucuresti');

INSERT INTO FURNIZOR(nume_furnizor, telefon, adresa)
VALUES('Implant World', '0745678901', 'Str. Victoriei 8, Ilfov');

INSERT INTO FURNIZOR(nume_furnizor, telefon, adresa)
VALUES('Medic Work', '0756789012', 'Str. Stejarului 15, Arges');

SELECT *
FROM FURNIZOR
ORDER BY id_furnizor;


--tabela comanda
CREATE TABLE COMANDA(
id_comanda NUMBER(4) DEFAULT COMANDA_SEQ.NEXTVAL PRIMARY KEY,
data DATE NOT NULL
);

INSERT INTO COMANDA(data)
VALUES(DATE '2026-01-15');

INSERT INTO COMANDA(data)
VALUES(DATE '2026-02-03');

INSERT INTO COMANDA(data)
VALUES(DATE '2026-02-20');

INSERT INTO COMANDA(data)
VALUES(DATE '2026-03-11');

INSERT INTO COMANDA(data)
VALUES(DATE '2026-04-08');

SELECT *
FROM COMANDA
ORDER BY id_comanda;


--tabela factura
CREATE TABLE FACTURA(
id_factura NUMBER(4) DEFAULT FACTURA_SEQ.NEXTVAL PRIMARY KEY,
suma NUMBER(8,2) NOT NULL,
metoda_plata VARCHAR2(30) NOT NULL
);

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(12500, 'Card');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(8750, 'Card');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(2100, 'Transfer bancar');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(650, 'Numerar');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(1450, 'Transfer bancar');


INSERT INTO FACTURA(suma, metoda_plata)
VALUES(150, 'Card');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(150, 'Numerar');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(300, 'Card');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(200, 'Numerar');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(600, 'Card');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(600, 'Transfer bancar');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(150, 'Card');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(150, 'Numerar');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(300, 'Card');

INSERT INTO FACTURA(suma, metoda_plata)
VALUES(300, 'Numerar');

SELECT *
FROM FACTURA
ORDER BY id_factura;


--subentitatea factura_consultatie
CREATE TABLE FACTURA_CONSULTATIE(
id_factura NUMBER(4) PRIMARY KEY,
id_programare NUMBER(4) NOT NULL,
reducere NUMBER(5,2),
compensare NUMBER(5,2),
FOREIGN KEY(id_factura) REFERENCES FACTURA(id_factura),
FOREIGN KEY(id_programare) REFERENCES PROGRAMARE(id_programare)
);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(6, 1, 0, NULL);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(7, 2, 10, NULL);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(8, 4, 0, 50);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(9, 7, 0, NULL);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(10, 8, 5, 100);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(11, 9, 0, NULL);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(12, 10, 5, NULL);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(13, 11, 0, NULL);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(14, 12, 0, 75);

INSERT INTO FACTURA_CONSULTATIE(id_factura, id_programare, reducere, compensare)
VALUES(15, 13, 20, NULL);

SELECT *
FROM FACTURA_CONSULTATIE
ORDER BY id_factura;


--subentitatea factura_aprovizionare
CREATE TABLE FACTURA_APROVIZIONARE(
id_factura NUMBER(4) PRIMARY KEY,
id_comanda NUMBER(4) NOT NULL,
cost_transport NUMBER(5,2),
termen_livrare DATE,
FOREIGN KEY(id_factura) REFERENCES FACTURA(id_factura),
FOREIGN KEY(id_comanda) REFERENCES COMANDA(id_comanda)
);

INSERT INTO FACTURA_APROVIZIONARE(id_factura, id_comanda, cost_transport, termen_livrare)
VALUES(1, 1, 100, DATE '2026-01-22');

INSERT INTO FACTURA_APROVIZIONARE(id_factura, id_comanda, cost_transport, termen_livrare)
VALUES(2, 2, 40.5, DATE '2026-02-09');

INSERT INTO FACTURA_APROVIZIONARE(id_factura, id_comanda, cost_transport, termen_livrare)
VALUES(3, 3, 605, DATE '2026-02-24');

INSERT INTO FACTURA_APROVIZIONARE(id_factura, id_comanda, cost_transport, termen_livrare)
VALUES(4, 4, 350, DATE '2026-03-14');

INSERT INTO FACTURA_APROVIZIONARE(id_factura, id_comanda, cost_transport, termen_livrare)
VALUES(5, 5, 800, DATE '2026-04-16');

SELECT *
FROM FACTURA_APROVIZIONARE
ORDER BY id_factura;


--tabela asociativa are
CREATE TABLE ARE(
id_angajat NUMBER(4) NOT NULL,
id_specializare NUMBER(4) NOT NULL,
data_obtinerii DATE NOT NULL,
PRIMARY KEY(id_angajat,id_specializare),
FOREIGN KEY(id_angajat) REFERENCES MEDIC(id_angajat),
FOREIGN KEY(id_specializare) REFERENCES SPECIALIZARE(id_specializare)
);

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(1, 1, DATE '2018-06-10');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(13, 1, DATE '2016-09-15');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(8, 2, DATE '2015-04-20');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(8, 3, DATE '2017-06-15');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(20, 2, DATE '2016-11-12');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(3, 3, DATE '2015-05-25');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(15, 3, DATE '2016-03-18');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(5, 5, DATE '2016-07-07');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(19, 1, DATE '2018-01-30');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(22, 6, DATE '2018-02-10');

INSERT INTO ARE(id_angajat, id_specializare, data_obtinerii)
VALUES(21, 4, DATE '2019-03-14');

SELECT *
FROM ARE
ORDER BY id_angajat, id_specializare;


--tabela asociativa include
CREATE TABLE INCLUDE(
id_programare NUMBER(4) NOT NULL,
id_tratament NUMBER(4) NOT NULL,
PRIMARY KEY(id_programare, id_tratament),
FOREIGN KEY(id_programare) REFERENCES PROGRAMARE(id_programare),
FOREIGN KEY(id_tratament) REFERENCES TRATAMENT(id_tratament)
);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(1,1);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(2,1);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(3,3);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(4,2);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(5,4);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(6,4);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(7,5);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(8,6);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(9,6);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(10,1);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(11,7);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(12,2);

INSERT INTO INCLUDE(id_programare, id_tratament)
VALUES(13,2);

SELECT *
FROM INCLUDE
ORDER BY id_programare, id_tratament;


--tabela asociativa utilizeaza
CREATE TABLE UTILIZEAZA(
id_tratament NUMBER(4) NOT NULL,
id_produs NUMBER(4) NOT NULL,
cantitate NUMBER(4) NOT NULL,
PRIMARY KEY(id_tratament, id_produs),
FOREIGN KEY(id_tratament) REFERENCES TRATAMENT(id_tratament),
FOREIGN KEY(id_produs) REFERENCES PRODUS(id_produs)
);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(1, 1, 2);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(1, 3, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(2, 1, 2);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(2, 2, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(2, 6, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(3, 1, 2);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(3, 2, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(3, 5, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(4, 7, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(5, 1, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(5, 8, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(6, 1, 2);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(6, 2, 1);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(6, 9, 2);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(7, 1, 2);

INSERT INTO UTILIZEAZA(id_tratament, id_produs, cantitate)
VALUES(7, 4, 1);

SELECT *
FROM UTILIZEAZA
ORDER BY id_tratament, id_produs;


--tabela asociativa aprovizioneaza
CREATE TABLE APROVIZIONEAZA(
id_produs NUMBER(4) NOT NULL,
id_comanda NUMBER(4) NOT NULL,
id_furnizor NUMBER(4) NOT NULL,
cantitate NUMBER(5) NOT NULL,
pret NUMBER(8,2) NOT NULL,
PRIMARY KEY(id_produs, id_comanda, id_furnizor),
FOREIGN KEY(id_produs) REFERENCES PRODUS(id_produs),
FOREIGN KEY(id_comanda) REFERENCES COMANDA(id_comanda),
FOREIGN KEY(id_furnizor) REFERENCES FURNIZOR(id_furnizor)
);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(1, 1, 1, 200, 2.30);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(3, 1, 1, 100, 2.80);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(4, 2, 2, 5, 3200.00);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(5, 2, 3, 10, 1100.00);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(6, 3, 3, 40, 32.00);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(7, 3, 3, 50, 14.00);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(1, 4, 5, 300, 2.20);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(2, 4, 5, 40, 22.50);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(5, 5, 3, 8, 1080.00);

INSERT INTO APROVIZIONEAZA(id_produs, id_comanda, id_furnizor, cantitate, pret)
VALUES(3, 5, 1, 80, 2.75);

SELECT *
FROM APROVIZIONEAZA
ORDER BY id_comanda, id_produs;





