-- SYNTAX TEST "Packages/SQL/SQLite.sublime-syntax"

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- <literal value> ::= TRUE | FALSE | CURRENT_TIME | CURRENT_DATE | CURRENT_TIMESTAMP
SELECT TRUE, FALSE, CURRENT_TIME, CURRENT_DATE, CURRENT_TIMESTAMP;
--                  @@@@@@@@@@@@ reference
--                                @@@@@@@@@@@@ reference
--                                              @@@@@@@@@@@@@@@@@ reference

-- <result column> ::= <expression> [ AS <column alias> ] (a string as alias)
SELECT 1 AS 'total', 2 AS [x y], 3 AS `z`;
--           @@@@@ reference
--                         @@@ reference
--                                     @ reference

-- <binary operator> ::= '<' | '>' | '<=' | '>=' | = | == | '!=' | '<>' | AND | OR ; <unary operator> ::= NOT
SELECT a == b AND c != d OR NOT e <> f;
--     @ reference
--          @ reference
--                @ reference
--                     @ reference
--                              @ reference
--                                   @ reference

-- <expression> { ISNULL | NOTNULL | NOT NULL } | <expression> IS [ NOT ] [ DISTINCT FROM ] <expression>
SELECT a ISNULL, b NOTNULL, c NOT NULL, d IS NOT DISTINCT FROM e;
--     @ reference
--               @ reference
--                          @ reference
--                                      @ reference
--                                                             @ reference

-- <expression> [ NOT ] { LIKE | GLOB | REGEXP | MATCH } <expression> [ ESCAPE <expression> ]
SELECT a LIKE 'x!%' ESCAPE '!', b NOT GLOB '*[a-z]?', c REGEXP 'd', e MATCH 'f' FROM t;
--     @ reference
--                              @ reference
--                                                    @ reference
--                                                                  @ reference
--                                                                                   @ reference

-- <expression> [ NOT ] IN [ <schema name> . ] <table name>
SELECT a IN t, b NOT IN s.u, c IN (1, 2), d IN json_each(e) FROM v;
--     @ reference
--          @ reference
--             @ reference
--                      @ reference
--                        @ reference
--                           @ reference
--                                        @ reference
--                                             @@@@@@@@@ reference
--                                                       @ reference
--                                                               @ reference

-- CAST ( <expression> AS <type name> )
SELECT CAST(a AS UNSIGNED BIG INT), CAST(b AS VARYING CHARACTER(9)), CAST(c AS any);
--     @@@@ reference
--          @ reference
--                                  @@@@ reference
--                                       @ reference
--                                                                   @@@@ reference
--                                                                        @ reference

-- <function call> ::= <function name> ( [ DISTINCT ] <expression> [ <order by clause> ] ) [ <filter clause> ] [ <over clause> ]
SELECT count(DISTINCT a) FILTER (WHERE b), group_concat(c, ',' ORDER BY d) OVER w, my_fn(e) FROM t;
--     @@@@@ reference
--                    @ reference
--                                     @ reference
--                                         @@@@@@@@@@@@ reference
--                                                      @ reference
--                                                                      @ reference
--                                                                              @ reference
--                                                                                 @@@@@ reference
--                                                                                       @ reference
--                                                                                               @ reference

-- CASE [ <expression> ] { WHEN <expression> THEN <expression> } ... [ ELSE <expression> ] END
SELECT CASE a WHEN 1 THEN 2 ELSE 3 END, EXISTS (SELECT 1);
--          @ reference

-- <raise function> ::= RAISE ( IGNORE ) | RAISE ( { ROLLBACK | ABORT | FAIL } , <expression> )
SELECT RAISE(IGNORE), raise(ROLLBACK, 'a'), RAISE(ABORT, 'b'), RAISE(FAIL, 'c');
--     @@@@@ reference
--                    @@@@@ reference
--                                          @@@@@ reference
--                                                             @@@@@ reference

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLE <table name> RENAME [ COLUMN ] <column name> TO <new column name>
ALTER TABLE t RENAME COLUMN a TO b; ALTER TABLE t RENAME c TO d;
--          @ reference
--                          @ reference
--                               @ reference
--                                              @ reference
--                                                       @ reference
--                                                            @ reference

-- ALTER TABLE <table name> ADD [ COLUMN ] <column definition>
ALTER TABLE t ADD COLUMN a VARCHAR(10) NOT NULL DEFAULT 'x';
--          @ reference
--                       @ definition

-- ALTER TABLE <table name> DROP [ COLUMN ] <column name>
ALTER TABLE t DROP COLUMN a; ALTER TABLE t DROP b;
--          @ reference
--                        @ reference
--                                       @ reference
--                                              @ reference

-- ALTER TABLE <table name> ADD [ CONSTRAINT <constraint name> ] CHECK ( <expression> ) [ <conflict clause> ]
ALTER TABLE t ADD CONSTRAINT c CHECK (a > 0) ON CONFLICT ABORT;
--          @ reference
--                           @ definition
--                                    @ reference

-- ALTER TABLE <table name> DROP CONSTRAINT <constraint name>
ALTER TABLE t DROP CONSTRAINT c;
--          @ reference
--                            @ reference

-- ALTER TABLE <table name> ALTER [ COLUMN ] <column name> { DROP NOT NULL | SET NOT NULL [ <conflict clause> ] }
ALTER TABLE t ALTER COLUMN a SET NOT NULL ON CONFLICT FAIL; ALTER TABLE t ALTER b DROP NOT NULL;
--          @ reference
--                         @ reference
--                                                                      @ reference
--                                                                              @ reference

-- ----------------------------------------------------------------------------
-- ANALYZE statements
-- ----------------------------------------------------------------------------

-- ANALYZE [ <schema name> | [ <schema name> . ] <table or index name> ]
ANALYZE; ANALYZE main; ANALYZE main.t;
--               @@@@ reference
--                             @@@@ reference
--                                  @ reference

-- ----------------------------------------------------------------------------
-- ATTACH statements
-- ----------------------------------------------------------------------------

-- ATTACH <expression> AS <schema name>
ATTACH ':mem' || 'ory:' AS m;
--                         @ definition

-- ----------------------------------------------------------------------------
-- BEGIN statements
-- ----------------------------------------------------------------------------

-- BEGIN [ DEFERRED | IMMEDIATE | EXCLUSIVE ] [ TRANSACTION [ <transaction name> ] ]
BEGIN; BEGIN DEFERRED; BEGIN IMMEDIATE TRANSACTION; BEGIN EXCLUSIVE TRANSACTION tx;
--                                                                              @@ reference

-- ----------------------------------------------------------------------------
-- COMMIT statements
-- ----------------------------------------------------------------------------

-- { COMMIT | END } [ TRANSACTION [ <transaction name> ] ]
COMMIT; COMMIT TRANSACTION tx; END; END TRANSACTION;
--                         @@ reference

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

-- CREATE [ UNIQUE ] INDEX [ IF NOT EXISTS ] [ <schema name> . ] <index name> ON <table name> ( <indexed column> [ , ... ] ) [ WHERE <expression> ]
CREATE UNIQUE INDEX IF NOT EXISTS s.i ON t (a COLLATE nocase DESC, lower(b)) WHERE a > 0;
--                                @ reference
--                                  @ definition
--                                       @ reference
--                                          @ reference
--                                                                 @@@@@ reference
--                                                                       @ reference
--                                                                                 @ reference

-- <indexed column> ::= <expression> [ COLLATE <collation name> ] [ ASC | DESC ]
CREATE INDEX i ON t (a ASC, b COLLATE rtrim ASC);
--           @ definition
--                @ reference
--                   @ reference
--                          @ reference

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE [ TEMP | TEMPORARY ] TABLE [ IF NOT EXISTS ] [ <schema name> . ] <table name> ( <column definition> [ , ... ] ) [ <table options> ]
CREATE TEMP TABLE IF NOT EXISTS s.t (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT) WITHOUT ROWID, STRICT;
--                              @ reference
--                                @ definition
--                                   @@ definition
--                                                                         @@@@ definition

-- <column definition> ::= <column name> [ <type name> ] [ <column constraint> ] ... (without types)
CREATE TABLE t (a, b PRIMARY KEY DESC ON CONFLICT REPLACE, c GENERATED ALWAYS AS (a || b) STORED, d AS (1) VIRTUAL);
--           @ definition
--              @ definition
--                 @ definition
--                                                         @ definition
--                                                                                @ reference
--                                                                                     @ reference
--                                                                                                @ definition

-- <column constraint> ::= NOT NULL [ <conflict clause> ] | NULL | UNIQUE | CHECK ( <expression> ) | DEFAULT <constant value> | COLLATE <collation name>
CREATE TABLE t (a int NOT NULL ON CONFLICT IGNORE, b NULL, c UNIQUE ON CONFLICT ROLLBACK, d CHECK (d > 0), e DEFAULT -1, f DEFAULT abc, g COLLATE nocase);
--           @ definition
--              @ definition
--                                                 @ definition
--                                                         @ definition
--                                                                                        @ definition
--                                                                                                 @ reference
--                                                                                                         @ definition
--                                                                                                                       @ definition
--                                                                                                                                 @@@ definition
--                                                                                                                                      @ definition

-- <type name> ::= <name> ... [ ( <signed number> [ , <signed number> ] ) ]
CREATE TABLE t (a UNSIGNED BIG INT, b VARYING CHARACTER(255), c DOUBLE PRECISION, d my own type(1, 2) NOT NULL, e NVARCHAR(100), f ANY);
--           @ definition
--              @ definition
--                                  @ definition
--                                                            @ definition
--                                                                                @ definition
--                                                                                                              @ definition
--                                                                                                                               @ definition

-- <table constraint> ::= PRIMARY KEY ( <indexed column> [ , ... ] [ AUTOINCREMENT ] ) [ <conflict clause> ] | UNIQUE ( <indexed column> [ , ... ] ) [ <conflict clause> ]
CREATE TABLE t (a, b, CONSTRAINT pk PRIMARY KEY (a AUTOINCREMENT) ON CONFLICT REPLACE, UNIQUE (b DESC) ON CONFLICT ABORT);
--           @ definition
--              @ definition
--                 @ definition
--                               @@ definition
--                                               @ reference
--                                                                                             @ reference

-- <table constraint> ::= CHECK ( <expression> ) [ <conflict clause> ] | FOREIGN KEY ( <column name> [ , ... ] ) <foreign key clause>
CREATE TABLE t (a, CHECK (a) ON CONFLICT FAIL, FOREIGN KEY (a) REFERENCES p);
--           @ definition
--              @ definition
--                        @ reference
--                                                          @ reference
--                                                                        @ reference

-- ----------------------------------------------------------------------------
-- CREATE TRIGGER statements
-- ----------------------------------------------------------------------------

-- CREATE [ TEMP | TEMPORARY ] TRIGGER [ IF NOT EXISTS ] [ <schema name> . ] <trigger name> [ BEFORE | AFTER | INSTEAD OF ] { DELETE | INSERT | UPDATE [ OF <column name> [ , ... ] ] } ON <table name> [ FOR EACH ROW ] [ WHEN <expression> ] BEGIN <trigger statement> ; ... END
CREATE TEMP TRIGGER IF NOT EXISTS s.tr AFTER UPDATE OF a, b ON t FOR EACH ROW WHEN new.a > old.a BEGIN
--                                @ reference
--                                  @@ definition
--                                                     @ reference
--                                                        @ reference
--                                                             @ reference
--                                                                                     @ reference
--                                                                                             @ reference
  UPDATE OR IGNORE u SET x = new.a WHERE y = old.a;
--                 @ reference
--                       @ reference
--                               @ reference
--                                       @ reference
--                                               @ reference
  SELECT RAISE(ABORT, 'no') WHERE 1;
--       @@@@@ reference
END;

-- CREATE TRIGGER <trigger name> DELETE ON <table name> BEGIN <trigger statement> ; END (without trigger time)
CREATE TRIGGER tr DELETE ON t BEGIN DELETE FROM u; END;
--             @@ definition
--                          @ reference
--                                              @ reference

-- CREATE TRIGGER <trigger name> INSTEAD OF INSERT ON <view name> WHEN ( <expression> ) AND <expression> BEGIN ... END
CREATE TRIGGER tr INSTEAD OF INSERT ON v WHEN (new.a) AND new.b BEGIN SELECT 1; END;
--             @@ definition
--                                     @ reference
--                                                 @ reference
--                                                            @ reference

-- ----------------------------------------------------------------------------
-- CREATE VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE [ TEMP | TEMPORARY ] VIEW [ IF NOT EXISTS ] [ <schema name> . ] <view name> [ ( <column name> [ , ... ] ) ] AS <select statement>
CREATE TEMPORARY VIEW IF NOT EXISTS s.v (a, b) AS SELECT 1, 2;
--                                  @ reference
--                                    @ definition
--                                       @ reference
--                                          @ reference

-- CREATE TEMP VIEW <view name> AS <select statement>
CREATE TEMP VIEW v AS SELECT 1;
--               @ definition

-- ----------------------------------------------------------------------------
-- CREATE VIRTUAL TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE VIRTUAL TABLE [ IF NOT EXISTS ] [ <schema name> . ] <table name> USING <module name> [ ( <module argument> [ , ... ] ) ]
CREATE VIRTUAL TABLE IF NOT EXISTS s.f USING fts5(title, body UNINDEXED, content='t', tokenize = 'porter ascii');
--                                 @ reference
--                                   @ definition
--                                           @@@@ reference
--                                                @@@@@ definition
--                                                       @@@@ definition

-- CREATE VIRTUAL TABLE <table name> USING <module name> ( <module argument> [ , ... ] ) (R*Tree columns)
CREATE VIRTUAL TABLE r USING rtree(id, minX, +aux TEXT);
--                   @ definition
--                           @@@@@ reference
--                                 @@ definition
--                                     @@@@ definition
--                                            @@@ definition

-- ----------------------------------------------------------------------------
-- DELETE statements
-- ----------------------------------------------------------------------------

-- DELETE FROM [ <schema name> . ] <table name> [ AS <alias> ] [ INDEXED BY <index name> | NOT INDEXED ] [ WHERE <expression> ] [ <returning clause> ]
DELETE FROM s.t AS x INDEXED BY i WHERE a RETURNING *, a AS b;
--          @ reference
--            @ reference
--                 @ reference
--                              @ reference
--                                      @ reference
--                                                     @ reference
--                                                          @ reference
DELETE FROM t NOT INDEXED WHERE a ORDER BY b LIMIT 1 OFFSET 2;
--          @ reference
--                              @ reference
--                                         @ reference

-- ----------------------------------------------------------------------------
-- DETACH statements
-- ----------------------------------------------------------------------------

-- DETACH [ DATABASE ] <schema name>
DETACH DATABASE aux; DETACH m;
--              @@@ reference
--                          @ reference

-- ----------------------------------------------------------------------------
-- DROP INDEX statements
-- ----------------------------------------------------------------------------

-- DROP INDEX [ IF EXISTS ] [ <schema name> . ] <index name>
DROP INDEX IF EXISTS s.i;
--                   @ reference
--                     @ reference

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

-- DROP TABLE [ IF EXISTS ] [ <schema name> . ] <table name>
DROP TABLE IF EXISTS s.t;
--                   @ reference
--                     @ reference

-- ----------------------------------------------------------------------------
-- DROP TRIGGER statements
-- ----------------------------------------------------------------------------

-- DROP TRIGGER [ IF EXISTS ] [ <schema name> . ] <trigger name>
DROP TRIGGER IF EXISTS s.tr;
--                     @ reference
--                       @@ reference

-- ----------------------------------------------------------------------------
-- DROP VIEW statements
-- ----------------------------------------------------------------------------

-- DROP VIEW [ IF EXISTS ] [ <schema name> . ] <view name>
DROP VIEW v;
--        @ reference

-- DROP VIEW IF EXISTS <view name>
DROP VIEW IF EXISTS v;
--                  @ reference

-- ----------------------------------------------------------------------------
-- EXPLAIN statements
-- ----------------------------------------------------------------------------

-- EXPLAIN [ QUERY PLAN ] <sql statement>
EXPLAIN SELECT 1; EXPLAIN QUERY PLAN DELETE FROM t;
--                                               @ reference

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

-- INSERT [ OR { ABORT | FAIL | IGNORE | REPLACE | ROLLBACK } ] INTO [ <schema name> . ] <table name> [ AS <alias> ] [ ( <column name> [ , ... ] ) ] { VALUES ... | <select> | DEFAULT VALUES } [ <returning clause> ]
INSERT OR IGNORE INTO s.t AS x (a, b) VALUES (1, 2), (3, 4) RETURNING a;
--                    @ reference
--                      @ reference
--                           @ reference
--                              @ reference
--                                 @ reference
--                                                                    @ reference
INSERT OR ROLLBACK INTO t DEFAULT VALUES;
--                      @ reference

-- <upsert clause> ::= ON CONFLICT [ ( <indexed column> [ , ... ] ) [ WHERE <expression> ] ] DO { NOTHING | UPDATE SET <assignment> [ , ... ] [ WHERE <expression> ] }
INSERT INTO t (a) SELECT a FROM u WHERE true ON CONFLICT (a COLLATE nocase, b DESC) WHERE c DO UPDATE SET a = excluded.a, (b, d) = (1, 2) WHERE e ON CONFLICT DO NOTHING RETURNING *;
--          @ reference
--             @ reference
--                       @ reference
--                              @ reference
--                                                        @ reference
--                                                                          @ reference
--                                                                                        @ reference
--                                                                                                        @ reference
--                                                                                                            @@@@@@@@ reference
--                                                                                                                     @ reference
--                                                                                                                         @ reference
--                                                                                                                            @ reference
--                                                                                                                                              @ reference

-- ----------------------------------------------------------------------------
-- PRAGMA statements
-- ----------------------------------------------------------------------------

-- (pragmas taking a table or index name)
PRAGMA table_info(t); PRAGMA s.index_info('i'); PRAGMA foreign_key_check = t;
--                @ reference
--                           @ reference
--                                                                         @ reference

-- ----------------------------------------------------------------------------
-- REINDEX statements
-- ----------------------------------------------------------------------------

-- REINDEX [ <collation name> | [ <schema name> . ] <table or index name> ]
REINDEX; REINDEX nocase; REINDEX main.t;
--               @@@@@@ reference
--                               @@@@ reference
--                                    @ reference

-- ----------------------------------------------------------------------------
-- RELEASE SAVEPOINT statements
-- ----------------------------------------------------------------------------

-- RELEASE [ SAVEPOINT ] <savepoint name>
RELEASE SAVEPOINT s; RELEASE s;
--                @ reference
--                           @ reference

-- ----------------------------------------------------------------------------
-- REPLACE statements
-- ----------------------------------------------------------------------------

-- REPLACE INTO <table name> [ ( <column name> [ , ... ] ) ] { VALUES ... | <select> | DEFAULT VALUES }
REPLACE INTO t (a) VALUES (1);
--           @ reference
--              @ reference

-- ----------------------------------------------------------------------------
-- ROLLBACK statements
-- ----------------------------------------------------------------------------

-- ROLLBACK [ TRANSACTION [ <transaction name> ] ] [ TO [ SAVEPOINT ] <savepoint name> ]
ROLLBACK; ROLLBACK TRANSACTION tx; ROLLBACK TO s; ROLLBACK TRANSACTION TO SAVEPOINT s;
--                             @@ reference
--                                             @ reference
--                                                                                  @ reference

-- ----------------------------------------------------------------------------
-- SAVEPOINT statements
-- ----------------------------------------------------------------------------

-- SAVEPOINT <savepoint name>
SAVEPOINT s;
--        @ definition

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

-- <from clause> with joins, subqueries, table functions and INDEXED BY
SELECT * FROM t INDEXED BY i NATURAL LEFT OUTER JOIN u NOT INDEXED ON a CROSS JOIN json_each(b) AS j FULL JOIN v USING (c) RIGHT JOIN (SELECT 1) w;
--            @ reference
--                         @ reference
--                                                   @ reference
--                                                                    @ reference
--                                                                                 @@@@@@@@@ reference
--                                                                                           @ reference
--                                                                                                 @ reference
--                                                                                                             @ reference
--                                                                                                                      @ reference
--                                                                                                                                               @ reference

-- <select statement> with GROUP BY, HAVING, WINDOW, ORDER BY and LIMIT <expression>, <expression>
SELECT a, count(*) FROM t GROUP BY a HAVING count(*) > 1 ORDER BY a DESC NULLS LAST LIMIT 10, 20;
--     @ reference
--        @@@@@ reference
--                      @ reference
--                                 @ reference
--                                          @@@@@ reference
--                                                                @ reference

-- <window definition> and <frame spec>
SELECT sum(a) OVER (w ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE TIES) FROM t WINDOW w AS (PARTITION BY b ORDER BY c GROUPS 1 PRECEDING EXCLUDE NO OTHERS);
--     @@@ reference
--         @ reference
--                  @ reference
--                                                                                        @ reference
--                                                                                                                    @ reference
--                                                                                                                               @ reference

-- SELECT [ DISTINCT | ALL ] ; <table or subquery> ::= <table name> [ AS ] <alias> ; <join operator> ::= INNER JOIN
SELECT ALL a FROM t AS x INNER JOIN u AS y ON 1;
--         @ reference
--                @ reference
--                     @ reference
--                                  @ reference
--                                       @ reference

-- <ordering term> ::= <expression> [ COLLATE <collation name> ] [ ASC | DESC ] [ NULLS { FIRST | LAST } ]
SELECT DISTINCT a FROM t ORDER BY a COLLATE nocase ASC NULLS FIRST;
--              @ reference
--                     @ reference
--                                @ reference

-- <frame spec> ::= { RANGE | ROWS | GROUPS } BETWEEN <frame start> AND <frame end>
SELECT sum(a) OVER (ORDER BY b RANGE BETWEEN CURRENT ROW AND 1 FOLLOWING EXCLUDE CURRENT ROW), count(*) OVER (GROUPS BETWEEN 1 PRECEDING AND UNBOUNDED FOLLOWING EXCLUDE GROUP) FROM t;
--     @@@ reference
--         @ reference
--                           @ reference
--                                                                                             @@@@@ reference
--                                                                                                                                                                                   @ reference

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

-- UPDATE [ OR <conflict resolution> ] [ <schema name> . ] <table name> [ AS <alias> ] [ INDEXED BY <index name> | NOT INDEXED ] SET <assignment> [ , ... ] [ FROM <from clause> ] [ WHERE <expression> ] [ <returning clause> ]
UPDATE OR FAIL s.t AS x NOT INDEXED SET a = 1, (b, c) = (2, 3) FROM u WHERE d RETURNING a;
--             @ reference
--               @ reference
--                    @ reference
--                                      @ reference
--                                              @ reference
--                                                 @ reference
--                                                                  @ reference
--                                                                          @ reference
--                                                                                      @ reference
UPDATE t INDEXED BY i SET a = a + 1;
--     @ reference
--                  @ reference
--                        @ reference
--                            @ reference

-- ----------------------------------------------------------------------------
-- VACUUM statements
-- ----------------------------------------------------------------------------

-- VACUUM [ <schema name> ] [ INTO <filename> ]
VACUUM; VACUUM main INTO 'backup.db'; VACUUM INTO :file;
--             @@@@ reference
--                                           @@@@ reference

-- ----------------------------------------------------------------------------
-- WITH statements
-- ----------------------------------------------------------------------------

-- WITH [ RECURSIVE ] <cte name> [ ( <column name> [ , ... ] ) ] AS [ NOT ] MATERIALIZED ( <select statement> ) [ , ... ] <statement>
WITH RECURSIVE c (x) AS MATERIALIZED (SELECT 1), d AS NOT MATERIALIZED (VALUES (2)) SELECT x FROM c;
--             @ definition
--                @ reference
--                                               @ definition
--                                                                                         @ reference
--                                                                                                @ reference
WITH c AS (SELECT 1) REPLACE INTO t SELECT * FROM c;
--   @ definition
--                                @ reference
--                                                @ reference
