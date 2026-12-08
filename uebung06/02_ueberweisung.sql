UPDATE DBSYS13.girokonto SET kontostand = kontostand - 500 WHERE
name = 'A';
UPDATE DBSYS13.girokonto SET kontostand = kontostand + 500 WHERE
name = 'F';
COMMIT;