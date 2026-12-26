-- SYNTAX TEST reindent "Packages/SQL/AnsiSQL.sublime-syntax"
CREATE PROCEDURE p()
BEGIN ATOMIC
    FOR r AS SELECT a FROM t DO
        IF r.a > 0 THEN
            SET x = r.a;
        END IF;
    END FOR;
    REPEAT
        SET x = x - 1;
    UNTIL x = 0 END REPEAT;
    SET y = CASE
        WHEN x = 0 THEN 1
        ELSE 2
    END;
END;

CREATE TABLE t (
    a INTEGER,
    b INTEGER ARRAY[
        10
    ]
);

SELECT a
FROM t;
