-- SYNTAX TEST reindent "Packages/SQL/Cassandra.sublime-syntax"
CREATE TABLE t (
    k int,
    m map<text, int>,
    PRIMARY KEY (k)
);

BEGIN UNLOGGED BATCH
    INSERT INTO t (k) VALUES (1); // then
    UPDATE t SET m = {
        'a': 1
    } WHERE k = 1;
APPLY BATCH;

BEGIN TRANSACTION
    LET x = (SELECT k FROM t WHERE k = 1);
    IF x IS NULL THEN
        INSERT INTO t (k) VALUES (1);
    END IF
COMMIT TRANSACTION;
SELECT * FROM t;
