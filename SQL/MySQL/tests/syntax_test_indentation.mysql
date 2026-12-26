-- SYNTAX TEST reindent "Packages/SQL/MySQL.sublime-syntax"
CREATE PROCEDURE p(
    IN a INT,
    OUT b INT
)
BEGIN
    DECLARE x INT DEFAULT 0;
    DECLARE CONTINUE HANDLER FOR NOT FOUND
    BEGIN
        SET x = 1;
    END;
    IF a > 0 THEN
        SET b = 1;
    ELSEIF a < 0 THEN -- negative
        SET b = -1;
    ELSE /* zero */
        SET b = IF(a IS NULL, 2, 3);
    END IF;
    CASE a
    WHEN 1 THEN
        SET b = 1;
    WHEN 2 THEN
        SET b = 2;
    ELSE
        SET b = 3;
    END CASE;
    my_loop: LOOP
        LEAVE my_loop;
    END LOOP my_loop;
    WHILE x < 10 DO
        SET x = x + 1;
    END WHILE;
    REPEAT
        SET x = x - 1;
    UNTIL x = 0
    END REPEAT;
    lbl: BEGIN
        SELECT CASE x
            WHEN 1 THEN 'one'
            ELSE 'many'
        END AS name,
        b
        FROM t
        WHERE c IN (
            SELECT d
            FROM e
        );
    END lbl;
    INSERT INTO t (a, b)
    VALUES (1,
        2);
END;

BEGIN NOT ATOMIC
    SELECT 1;
END;

BEGIN;
DELETE FROM t; -- then do nothing
# then
UPDATE t SET a = 'then';
SELECT `begin` FROM t; /* loop */
COMMIT;
BEGIN WORK;
GRANT SELECT ON t TO u;

SELECT CASE WHEN a THEN 1
ELSE 2 END AS x,
b
FROM t;
CREATE EVENT e
ON SCHEDULE EVERY 1 DAY
DO
    DELETE FROM t;
CREATE EVENT f
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    DELETE FROM t;
END;
SELECT 1;
