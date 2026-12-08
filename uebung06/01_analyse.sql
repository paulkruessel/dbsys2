-- 2b): Isolation
COMMIT;
ALTER SESSION SET ISOLATION_LEVEL = SERIALIZABLE;
-- Für 2a) Reset:
-- ALTER SESSION SET ISOLATION_LEVEL = READ COMMITTED;
-- Erst das ausführen
SELECT SUM(kontostand) FROM girokonto
WHERE land = 'D';
-- Jetzt 02_ueberweisung.sql ausführen
-- dann dieser Block:
SELECT SUM(kontostand) FROM girokonto
WHERE land = 'CH';
COMMIT;