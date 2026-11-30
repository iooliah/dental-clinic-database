--12
--cerere 1
--a) subcerere sincronizată cu 3 tabele (PROGRAMARE, ARE, SPECIALIZARE), e) 3 funcții pe șiruri (INITCAP, SUBSTR, INSTR), o funcție pe date (MONTHS_BETWEEN) și o expresie CASE
--Afișați numele complet (prima literă cu majusculă), domeniul de email și operatorul telefonic al pacienților care au beneficiat de cel puțin o programare la un medic ce deținea, 
--cu cel puțin un an înainte de data programării, o specializare în domeniul ortodonției sau al endodonției.
SELECT INITCAP(P.nume) || ' ' || INITCAP(P.prenume) AS nume_pacient, SUBSTR(P.email, INSTR(P.email,'@') + 1) AS domeniu_email,
CASE SUBSTR(P.telefon,1,3)
    WHEN '072' THEN 'DigiNet'
    WHEN '073' THEN 'DigiNet'
    WHEN '074' THEN 'TeleSun'
    WHEN '075' THEN 'TeleSun'
    WHEN '076' THEN 'Electra'
    WHEN '077' THEN 'Electra'
    ELSE 'Alt operator'
END AS operator_telefon
FROM PACIENT P
WHERE EXISTS(
    SELECT 1
    FROM PROGRAMARE PR
    JOIN ARE ARE ON PR.id_medic = ARE.id_angajat
    JOIN SPECIALIZARE S ON ARE.id_specializare = S.id_specializare
    WHERE PR.id_pacient = P.id_pacient AND MONTHS_BETWEEN(PR.data, ARE.data_obtinerii)>=12 AND S.nume_specializare IN ('Ortodontie', 'Endodontie')
);

--cerere 2
--f) 2 blocuri WITH (venituri_departament și medie_venituri), e) o funcție pe șir (UPPER) și 2 funcții pe date (TO_CHAR, NEXT_DAY)
--Pentru fiecare departament, calculați numărul de programări, venitul total, prima dată de programare și prima zi liberă de luni după ultima programare, 
--păstrând doar departamentele al căror venit total depășeste venitul mediu al departamentelor din clinică.
WITH venituri_departament AS(
    SELECT A.id_departament, UPPER(D.nume_departament) AS departament, COUNT(DISTINCT P.id_programare) AS nr_programari,
    SUM(T.pret) AS venit_total, MIN(P.data) AS prima_data, MAX(P.data) AS ultima_data
    FROM ANGAJAT A
    JOIN DEPARTAMENT D ON A.id_departament = D.id_departament
    JOIN PROGRAMARE P ON A.id_angajat = P.id_medic
    JOIN INCLUDE I ON P.id_programare = I.id_programare
    JOIN TRATAMENT T ON I.id_tratament = T.id_tratament
    GROUP BY A.id_departament, UPPER(D.nume_departament)
),
medie_venituri AS(
    SELECT AVG(venit_total) AS medie
    FROM venituri_departament
)
SELECT departament, nr_programari, venit_total, TO_CHAR(prima_data, 'DD-MM-YYYY') AS prima_programare, NEXT_DAY(ultima_data, 'MONDAY') AS zi_libera_luni
FROM venituri_departament
WHERE venit_total >(
    SELECT medie 
    FROM medie_venituri
);


--cerere 3
--d) ordonări (ORDER BY), funcția NVL (pentru reducere și compensare) și funcția DECODE (pentru tip_plata)
--Pentru fiecare factură de consultație, afișați suma originală, reducerea și compensarea aplicate (cu 0 acolo unde nu există), 
--suma rezultată, tipul plății (electronic sau cash) și pacientul, ordonate descrescător după suma rezultată
SELECT FC.id_factura, F.suma AS suma_originala, NVL(FC.reducere, 0) as reducere,
NVL(FC.compensare, 0) AS compensare, F.suma - (NVL(FC.reducere, 0) * F.suma /100) - NVL(FC.compensare, 0) AS suma_rezultata,
DECODE(F.metoda_plata, 'Card', 'Plata electronica', 'Transfer bancar', 'Plata electronica', 'Numerar', 'Plata cash', 'Necunoscut') AS tip_plata,
P.nume, P.prenume, PR.data
FROM FACTURA F
JOIN FACTURA_CONSULTATIE FC ON F.id_factura = FC.id_factura
JOIN PROGRAMARE PR ON FC.id_programare = PR.id_programare
JOIN PACIENT P ON PR.id_pacient = P.id_pacient
ORDER BY suma_rezultata DESC, FC.id_factura;


--cerere 4
--b) subcereri nesincronizate în clauza FROM (PRG și FCT)
--Afișați pacienții, numărul total de programări înregistrate și suma totală a facturilor asociate programărilor lor, folosind două rezultate intermediare
SELECT P.nume, P.prenume, PRG.nr_programari, FCT.suma_totala
FROM PACIENT P
JOIN(
    SELECT PR.id_pacient, COUNT(PR.id_programare) AS nr_programari
    FROM PROGRAMARE PR
    GROUP BY PR.id_pacient
)PRG ON P.id_pacient = PRG.id_pacient
JOIN(
    SELECT PR.id_pacient, SUM(F.suma) AS suma_totala
    FROM PROGRAMARE PR
    JOIN FACTURA_CONSULTATIE FC 
    ON PR.id_programare = FC.id_programare
    JOIN FACTURA F 
    ON FC.id_factura = F.id_factura
    GROUP BY PR.id_pacient
)FCT ON P.id_pacient = FCT.id_pacient
ORDER BY FCT.suma_totala DESC;


--cerere 5
--c) grupări de date (GROUP BY PR.categorie), funcții grup (COUNT, SUM, AVG), filtrare la nivel de grupuri cu subcerere nesincronizată în HAVING în care intervin 3 tabele (PRODUS, APROVIZIONEAZA, COMANDA), 
--b) subcerere nesincronizată în clauză FROM
--Pentru fiecare categorie de produse, calculați numărul de produse distincte aprovizionate, cantitatea și valoarea totală a aprovizionărilor, 
--afișând doar categoriile a căror valoare totală depășește valoarea medie comandată în fiecare categorie din clinică.
SELECT PR.categorie, COUNT(DISTINCT PR.id_produs) AS nr_produse, 
SUM(AP.cantitate) AS cantitate_totala, SUM(AP.cantitate * AP.pret) AS valoare_totala
FROM PRODUS PR
JOIN APROVIZIONEAZA AP ON PR.id_produs = AP.id_produs
JOIN COMANDA C ON AP.id_comanda = C.id_comanda
GROUP BY PR.categorie
HAVING SUM(AP.cantitate * AP.pret)>(
    SELECT AVG(valoare_categorie)
    FROM(
        SELECT PR2.categorie, SUM(AP2.cantitate * AP2.pret) AS valoare_categorie
        FROM PRODUS PR2
        JOIN APROVIZIONEAZA AP2 ON PR2.id_produs = AP2.id_produs
        JOIN COMANDA C2 ON AP2.id_comanda = C2.id_comanda
        GROUP BY PR2.categorie
    )
);




--13
--operatia 1. update
--actualizeaza reducerea la 10% pentru toate facturile de consultatie ale pacientilor care au avut cel putin 2 programari
UPDATE FACTURA_CONSULTATIE FC
SET FC.reducere = 10
WHERE FC.id_programare IN(
    SELECT PR.id_programare
    FROM PROGRAMARE PR
    WHERE PR.id_pacient IN(
        SELECT PR2.id_pacient
        FROM PROGRAMARE PR2
        GROUP BY PR2.id_pacient
        HAVING COUNT(PR2.id_programare)>=2
    )
);

--operatia 2. delete
--sterge programarile care nu au nicio factura asociata si niciun tratament inclus
DELETE FROM PROGRAMARE PR
WHERE PR.id_programare NOT IN(
    SELECT id_programare
    FROM FACTURA_CONSULTATIE
)
AND PR.id_programare NOT IN(
    SELECT id_programare
    FROM INCLUDE
);

--operatia 3. update
--actualizeaza salariul, marindu-l cu 5%, medicilor cu 2 sau mai multe specializari
UPDATE ANGAJAT A
SET A.salariu = A.salariu * 1.05
WHERE A.id_angajat IN(
    SELECT ARE.id_angajat
    FROM ARE ARE
    GROUP BY ARE.id_angajat
    HAVING COUNT(ARE.id_specializare)>=2
);




--14
--creare vizualizare complexa 
CREATE VIEW VIEW_FACTURI_PROGRAMARI AS
SELECT PR.id_programare, P.nume || ' ' || P.prenume AS nume_pacient, F.id_factura, F.suma, FC.reducere
FROM PROGRAMARE PR
JOIN PACIENT P ON P.id_pacient = PR.id_pacient
JOIN FACTURA_CONSULTATIE FC ON PR.id_programare = FC.id_programare
JOIN FACTURA F ON FC.id_factura = F.id_factura;

--permis update
UPDATE VIEW_FACTURI_PROGRAMARI
SET reducere = 15
WHERE id_factura = 6;

--nepermis insert
INSERT INTO VIEW_FACTURI_PROGRAMARI(id_programare, nume_pacient, id_factura, suma, reducere)
VALUES(20, 'Nicolae Albert', 30, 500, 10);



--15
--cerere ce utilizeaza operatia outerjoin pe minimum 4 tabele
--afisati toti angajatii si departamentele din care fac parte, programarile efectuate si tratamentele asociate acestora,
--chiar daca unele dintre aceste informatii lipsesc
SELECT A.id_angajat, A.nume || ' ' || A.prenume AS nume_angajat, D.nume_departament AS departament, 
PR.id_programare, PR.data, PR.ora, T.nume_tratament AS tratament
FROM ANGAJAT A
LEFT OUTER JOIN DEPARTAMENT D ON A.id_departament = D.id_departament
LEFT OUTER JOIN MEDIC M ON A.id_angajat = M.id_angajat
LEFT OUTER JOIN PROGRAMARE PR ON M.id_angajat = PR.id_medic
LEFT OUTER JOIN INCLUDE I ON PR.id_programare = I.id_programare
LEFT OUTER JOIN TRATAMENT T ON I.id_tratament = T.id_tratament
ORDER BY A.id_angajat, PR.data;


--cerere cu division
--afiseaza medicii care au avut programari in toate cabinetele departamentului de care apartin
SELECT A.id_angajat, A.nume || ' ' || A.prenume AS nume_medic, D.nume_departament AS departament
FROM ANGAJAT A
JOIN MEDIC M ON A.id_angajat = M.id_angajat
JOIN DEPARTAMENT D ON A.id_departament = D.id_departament
WHERE NOT EXISTS(
    SELECT 1
    FROM CABINET C
    WHERE C.id_departament = A.id_departament
    AND NOT EXISTS(
        SELECT 1
        FROM PROGRAMARE P
        WHERE P.id_medic = M.id_angajat AND P.id_cabinet = C.id_cabinet
    )
);


--cerere cu analiza top-n
--afisati top 3 pacienti cu cele mai multe tratamente efectuate
SELECT *
FROM(
    SELECT P.id_pacient, P.nume || ' ' || P.prenume AS nume_pacient, COUNT(I.id_tratament) AS nr_tratamente
    FROM PACIENT P
    JOIN PROGRAMARE PR ON P.id_pacient = PR.id_pacient
    JOIN INCLUDE I ON PR.id_programare = I.id_programare
    GROUP BY P.id_pacient, P.nume, P.prenume
    ORDER BY nr_tratamente DESC
)
WHERE ROWNUM <=3;



--16 
--neoptimizat
SELECT P.nume, P.prenume
FROM PACIENT P, PROGRAMARE PR, MEDIC M, ANGAJAT A, DEPARTAMENT D, INCLUDE I, TRATAMENT T
WHERE P.id_pacient = PR.id_pacient
AND PR.id_medic = M.id_angajat
AND M.id_angajat = A.id_angajat
AND A.id_departament = D.id_departament
AND PR.id_programare = I.id_programare
AND I.id_tratament = T.id_tratament
AND M.grad = 'Medic specialist'
AND D.nume_departament = 'Ortodontie'
AND T.pret>250;

--optimizat
SELECT PA.nume, PA.prenume
FROM(
    SELECT id_departament
    FROM DEPARTAMENT
    WHERE nume_departament = 'Ortodontie'
     )D
JOIN(
    SELECT id_angajat, id_departament
    FROM ANGAJAT
     )A
ON D.id_departament = A.id_departament
JOIN(
    SELECT id_angajat
    FROM MEDIC
    WHERE grad = 'Medic specialist'
     )M
ON A.id_angajat = M.id_angajat
JOIN(
    SELECT id_programare, id_pacient, id_medic
    FROM PROGRAMARE
     )P
ON M.id_angajat = P.id_medic
JOIN(
    SELECT id_pacient, nume, prenume
    FROM PACIENT
     )PA
ON P.id_pacient = PA.id_pacient
JOIN(
    SELECT id_programare,id_tratament
    FROM INCLUDE
     )I
ON P.id_programare = I.id_programare
JOIN(
    SELECT id_tratament
    FROM TRATAMENT
    WHERE pret > 250
     )T
ON I.id_tratament = T.id_tratament;



--17
--inainte de denormalizare
SELECT PR.id_programare, PR.data, PR.ora, P.nume, P.prenume, A.nume, A.prenume
FROM PROGRAMARE PR
JOIN PACIENT P ON PR.id_pacient = P.id_pacient
JOIN MEDIC M ON PR.id_medic = M.id_angajat
JOIN ANGAJAT A ON M.id_angajat = A.id_angajat;
