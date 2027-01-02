-- SYNTAX TEST "Packages/SQL/Cassandra.sublime-syntax"

-- ----------------------------------------------------------------------------
-- ADD IDENTITY statements
-- ----------------------------------------------------------------------------

-- ADD IDENTITY IF NOT EXISTS <identity> TO ROLE <role name>
ADD IDENTITY IF NOT EXISTS i TO ROLE 'r' ;
--                         @ reference
--                                    @ reference

-- ----------------------------------------------------------------------------
-- COMMENT statements
-- ----------------------------------------------------------------------------

-- COMMENT ON TABLE <table name> IS NULL
COMMENT ON TABLE ks.t IS NULL;
--               @@ reference
--                  @ reference

-- COMMENT ON COLUMNFAMILY <table name> IS <string literal>
COMMENT ON COLUMNFAMILY t IS 'text';
--                      @ reference

-- COMMENT ON COLUMN <table name> . <column name> IS <string literal>
COMMENT ON COLUMN ks.t.c IS 'text';
--                @@ reference
--                   @ reference
--                     @ reference

-- COMMENT ON TYPE <udt name> IS <string literal>
COMMENT ON TYPE ks.ty IS 'text';
--              @@ reference
--                 @@ reference

-- COMMENT ON FIELD <udt name> . <field name> IS <string literal>
COMMENT ON FIELD ty.f IS 'text';
--               @@ reference
--                  @ reference

-- COMMENT ON KEYSPACE <keyspace name> IS
COMMENT ON KEYSPACE ks IS;
--                  @@ reference

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- <call statement>: meta.function-call covers the name of the routine only
CALL d.s.p(1);
--       @ reference

-- <direct invocation>: a method is no built-in type or function of the same name
SELECT (x).char(1) * 2 FROM t;
--      @ reference
--         @@@@ reference
--                          @ reference

-- ----------------------------------------------------------------------------
-- ALTER KEYSPACE statements
-- ----------------------------------------------------------------------------

-- ALTER KEYSPACE IF EXISTS <keyspace name> WITH <option> AND <option>
ALTER KEYSPACE IF EXISTS k WITH replication = {'class': 'SimpleStrategy'} AND durable_writes = true;
--                       @ reference

-- ALTER KEYSPACE <keyspace name> WITH
ALTER KEYSPACE k WITH;
--             @ reference

-- ----------------------------------------------------------------------------
-- ALTER MATERIALIZED VIEW statements
-- ----------------------------------------------------------------------------

-- ALTER MATERIALIZED VIEW <view name> WITH <table options>
ALTER MATERIALIZED VIEW mv WITH comment = 'x';
--                      @@ reference

-- ALTER MATERIALIZED VIEW <name> (one word per line)
    ALTER
    MATERIALIZED
    VIEW
    x;
--  @ reference

-- ALTER MATERIALIZED VIEW IF EXISTS <view name> WITH <table options>
ALTER MATERIALIZED VIEW IF EXISTS mv WITH comment = 'x';
--                                @@ reference

-- ----------------------------------------------------------------------------
-- ALTER ROLE statements
-- ----------------------------------------------------------------------------

-- ALTER ROLE <role name> WITH
ALTER ROLE r WITH;
--         @ reference

-- ALTER ROLE IF EXISTS <role name> WITH <role options>
ALTER ROLE IF EXISTS r WITH LOGIN = true;
--                   @ reference

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLE <table name> ADD <column name> <cql type>
ALTER TABLE someentity_by_somefield add usefulfield text;
--          @@@@@@@@@@@@@@@@@@@@@@@ reference
--                                      @@@@@@@@@@@ definition

-- ALTER TABLE <table name> ADD <column name> <cql type>
ALTER TABLE someentity_by_somefield
--          @@@@@@@@@@@@@@@@@@@@@@@ reference
    add usefulfield text;
--      @@@@@@@@@@@ definition

-- ALTER TABLE <table name> ADD ( <column definition> [ , ... ] )
ALTER TABLE t ADD (a int, b text);
--          @ reference
--                 @ reference
--                        @ reference

-- ALTER TABLE IF EXISTS <table name> DROP ( <column name> [ , ... ] )
ALTER TABLE IF EXISTS t DROP (a, b);
--                    @ reference
--                            @ reference
--                               @ reference

-- ALTER TABLE <table name> RENAME <column name> TO <column name> AND <column name> TO <column name>
ALTER TABLE t RENAME a TO b AND c TO d;
--          @ reference
--                   @ reference
--                        @ reference
--                              @ reference
--                                   @ reference

-- ALTER TABLE <table name> ADD IF NOT EXISTS <column name> <cql type> STATIC , <column name> <cql type> MASKED WITH <function call> , <column name> <cql type> ;
ALTER TABLE t ADD IF NOT EXISTS a int STATIC, b uuid MASKED WITH mask_inner(1, 2), c frozen<list<int>>;
--          @ reference
--                              @ definition
--                                            @ definition
--                                                               @@@@@@@@@@ reference
--                                                                                 @ definition

-- ALTER TABLE <table name> ADD <column name> <cql type> CHECK <column constraint> , <column name> <cql type>
ALTER TABLE t ADD x int CHECK x > 0, y int;
--          @ reference
--                @ definition
--                            @ reference
--                                   @ definition

-- ALTER TABLE <table name> ALTER <column name> TYPE
ALTER TABLE t ALTER c TYPE;
--          @ reference
--                  @ reference

-- ----------------------------------------------------------------------------
-- ALTER TYPE statements
-- ----------------------------------------------------------------------------

-- ALTER TYPE <udt name> ADD <field definition>
ALTER TYPE ty ADD c int;
--         @@ reference
--                @ definition

-- ALTER TYPE IF EXISTS <udt name> ADD IF NOT EXISTS <field definition>
ALTER TYPE IF EXISTS ty ADD IF NOT EXISTS c frozen<list<text>>;
--                   @@ reference
--                                        @ definition

-- ALTER TYPE <udt name> RENAME IF EXISTS <identifier> TO <identifier> AND <identifier> TO <identifier>
ALTER TYPE ty RENAME IF EXISTS a TO b AND c TO d;
--         @@ reference
--                             @ reference
--                                  @ reference
--                                        @ reference
--                                             @ reference

-- ALTER TYPE <udt name> RENAME <identifier> TO
ALTER TYPE ty RENAME a TO;
--         @@ reference
--                   @ reference

-- ALTER TYPE <udt name> ALTER <field name> TYPE
ALTER TYPE ty ALTER c TYPE;
--         @@ reference
--                  @ reference

-- ALTER TYPE <udt name>
ALTER TYPE ty
--         @@ reference
ALTER TABLE t DROP c;
--          @ reference
--                 @ reference

-- ----------------------------------------------------------------------------
-- ALTER USER statements
-- ----------------------------------------------------------------------------

-- ALTER USER IF EXISTS <role name> NOSUPERUSER
ALTER USER IF EXISTS u NOSUPERUSER;
--                   @ reference

-- ALTER USER <role name> WITH
ALTER USER u WITH;
--         @ reference

-- ----------------------------------------------------------------------------
-- BATCH statements
-- ----------------------------------------------------------------------------

-- BEGIN BATCH <modification statement> ; <modification statement> ; APPLY BATCH
BEGIN BATCH
  INSERT INTO t (a, b) VALUES (1, 2);
--            @ reference
--               @ reference
--                  @ reference
  UPDATE t SET b = 3 WHERE a = 1;
--       @ reference
--             @ reference
--                         @ reference
APPLY BATCH;

-- BEGIN BATCH <modification statement> APPLY BATCH ;
BEGIN BATCH DELETE FROM t WHERE a = 1 APPLY BATCH ;
--                      @ reference
--                              @ reference

-- BEGIN BATCH <incomplete statement> APPLY BATCH
BEGIN BATCH a APPLY BATCH; SELECT 1;
--          @ reference

-- ----------------------------------------------------------------------------
-- BEGIN statements
-- ----------------------------------------------------------------------------

-- BEGIN TRANSACTION [ <let statement> ; ... ] [ <select statement> ; ] [ <conditional statement> ]
--   [ <modification statement> ; ... ] COMMIT TRANSACTION
BEGIN TRANSACTION
  LET row1 = (SELECT balance, status FROM accounts WHERE id = ?);
--                   @@@@@@@ reference
--                            @@@@@@ reference
--                                        @@@@@@@@ reference
--                                                       @@ reference
  SELECT row1.balance, row1.status;
--       @@@@ reference
--            @@@@@@@ reference
--                     @@@@ reference
--                          @@@@@@ reference
  IF row1.balance >= 100 AND row1.status IS NOT NULL THEN
--   @@@@ reference
--        @@@@@@@ reference
--                           @@@@ reference
--                                @@@@@@ reference
    UPDATE accounts SET balance = balance - 100 WHERE id = ?;
--         @@@@@@@@ reference
--                      @@@@@@@ reference
--                                @@@@@@@ reference
--                                                    @@ reference
  ELSE IF row1.balance < 0 THEN
--        @@@@ reference
--             @@@@@@@ reference
    DELETE FROM accounts WHERE id = ?;
--              @@@@@@@@ reference
--                             @@ reference
  ELSE
    INSERT INTO accounts (id) VALUES (?);
--              @@@@@@@@ reference
--                        @@ reference
  END IF
  UPDATE accounts SET balance = 0 WHERE id = ?;
--       @@@@@@@@ reference
--                    @@@@@@@ reference
--                                      @@ reference
COMMIT TRANSACTION;

-- ----------------------------------------------------------------------------
-- COPY statements
-- ----------------------------------------------------------------------------

-- no CQL statement, but a command of cqlsh: COPY <table name> TO <file name>
    COPY t TO 'f.csv';
--  @@@@ reference
--       @ reference

-- ----------------------------------------------------------------------------
-- CREATE AGGREGATE statements
-- ----------------------------------------------------------------------------

-- CREATE OR REPLACE AGGREGATE IF NOT EXISTS <function name> ( <arguments signature> )
--   SFUNC <function name> STYPE <cql type> FINALFUNC <function name> INITCOND <term>
CREATE OR REPLACE AGGREGATE IF NOT EXISTS ks.average (int)
--                                        @@ reference
--                                           @@@@@@@ definition
    SFUNC avg_state STYPE tuple<int, bigint> FINALFUNC avg_final INITCOND (0, 0);
--        @@@@@@@@@ reference
--                                                     @@@@@@@@@ reference

-- CREATE AGGREGATE <function name> ( <arguments signature> ) SFUNC
CREATE AGGREGATE a (int) SFUNC;
--               @ definition

-- ----------------------------------------------------------------------------
-- CREATE FUNCTION statements
-- ----------------------------------------------------------------------------

-- CREATE OR REPLACE FUNCTION IF NOT EXISTS <function name> ( <arguments declaration> )
--   RETURNS NULL ON NULL INPUT RETURNS <cql type> LANGUAGE <identifier> AS $$ <string> $$
CREATE OR REPLACE FUNCTION IF NOT EXISTS ks.f (a int, b text)
--                                       @@ reference
--                                          @ definition
    RETURNS NULL ON NULL INPUT RETURNS text LANGUAGE java AS $$ return b; $$;

-- <string> ::= $$ <characters> $$ (no tagged dollar quotes)
SELECT $x$ a $x$ FROM t;
--      @ reference
--         @ reference
--            @ reference
--                    @ reference

-- CREATE FUNCTION <function name> ( <arguments declaration> ) RETURNS
CREATE FUNCTION f (a int) RETURNS;
--              @ definition

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

-- CREATE INDEX <index name> ON <table name> ( KEYS ( <column name> ) )
CREATE INDEX todo_dates ON users (KEYS(todo));
--           @@@@@@@@@@ definition
--                         @@@@@ reference
--                                @@@@ reference
--                                     @@@@ reference

-- CREATE INDEX <index name> ON <table name> ( ENTRIES ( <column name> ) )
CREATE INDEX entries_idx ON race (ENTRIES(race_wins));
--           @@@@@@@@@@@ definition
--                          @@@@ reference
--                                @@@@@@@ reference
--                                        @@@@@@@@@ reference

-- CREATE INDEX <index name> ON <table name> ( FULL ( <column name> ) )
CREATE INDEX rnumbers_idx ON cycling.race_starts (FULL(rnumbers));
--           @@@@@@@@@@@@ definition
--                           @@@@@@@ reference
--                                   @@@@@@@@@@@ reference
--                                                @@@@ reference
--                                                     @@@@@@@@ reference

-- CREATE INDEX IF NOT EXISTS <index name> ON <table name> ( <index identifier> )
--   USING <index type>
CREATE INDEX IF NOT EXISTS i ON t (b) USING 'sai';
--                         @ definition
--                              @ reference
--                                 @ reference

-- CREATE INDEX ON <table name> ( VALUES ( <column name> ) )
CREATE INDEX ON t (VALUES(m));
--              @ reference
--                 @@@@@@ reference
--                        @ reference

-- CREATE CUSTOM INDEX <name> (one word per line)
    CREATE
    CUSTOM
    INDEX
    x;
--  @ definition

-- ----------------------------------------------------------------------------
-- CREATE KEYSPACE statements
-- ----------------------------------------------------------------------------

-- CREATE KEYSPACE IF NOT EXISTS <keyspace name> WITH <option> AND <option>
CREATE KEYSPACE IF NOT EXISTS k
--                            @ definition
    WITH replication = {'class': 'NetworkTopologyStrategy', 'dc1': 3} AND durable_writes = false;

-- CREATE KEYSPACE <keyspace name> WITH
CREATE KEYSPACE k WITH;
--              @ definition

-- ----------------------------------------------------------------------------
-- CREATE MATERIALIZED VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE MATERIALIZED VIEW IF NOT EXISTS <view name> AS <select statement>
--   PRIMARY KEY ( <primary key> ) WITH <identifier> = <constant>
CREATE MATERIALIZED VIEW IF NOT EXISTS foo_by_bar AS
--                                     @@@@@@@@@@ definition
    SELECT *
    FROM foo
--       @@@ reference
    WHERE bar IS NOT NULL
--        @@@ reference
    PRIMARY KEY (foo_id, bar_id)
--               @@@@@@ reference
--                       @@@@@@ reference
    WITH comment = 'allow querying by relationship more easily';

-- CREATE MATERIALIZED VIEW <view name> AS <select statement> PRIMARY KEY ( <primary key> )
--   WITH CLUSTERING ORDER BY ( <column name> DESC ) AND <option>
CREATE MATERIALIZED VIEW mv AS SELECT a, b FROM t WHERE a IS NOT NULL AND b IS NOT NULL PRIMARY KEY (b, a)
--                       @@ definition
--                                    @ reference
--                                       @ reference
--                                              @ reference
--                                                      @ reference
--                                                                        @ reference
--                                                                                                   @ reference
--                                                                                                      @ reference
    WITH CLUSTERING ORDER BY (a DESC) AND comment = 'x';
--                            @ reference

-- CREATE MATERIALIZED VIEW <name> (one word per line)
    CREATE
    MATERIALIZED
    VIEW
    x;
--  @ definition

-- ----------------------------------------------------------------------------
-- CREATE ROLE statements
-- ----------------------------------------------------------------------------

-- CREATE ROLE <role name>
CREATE ROLE r;
--          @ definition

-- CREATE ROLE IF NOT EXISTS <role name> WITH SUPERUSER = <boolean> AND OPTIONS = <map literal>
CREATE ROLE IF NOT EXISTS r WITH SUPERUSER = true AND OPTIONS = {'k': 'v'};
--                        @ definition

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE TABLE <table name> ( ... , PRIMARY KEY ( ( <column name> , <reserved word> ) , <column name> ) ) (a reserved word stays a keyword)
CREATE TABLE t (a int, PRIMARY KEY ((a, INTO), b));
--           @ definition
--              @ definition
--                                   @ reference
--                                             @ reference

-- CREATE TABLE IF NOT EXISTS <table name> ( <column name> <cql type> PRIMARY KEY
--   , <column definition> )
CREATE TABLE IF NOT EXISTS date_by_userid (
--                         @@@@@@@@@@@@@@ definition
    userid uuid PRIMARY KEY,
--  @@@@@@ definition
    "date" timestamp
--   @@@@ definition
);

-- CREATE TABLE IF NOT EXISTS <table name> ( <column definition> [ , ... ]
--   PRIMARY KEY ( <partition key> , <clustering columns> ) )
--   WITH CLUSTERING ORDER BY ( <column name> DESC , <column name> ASC )
CREATE TABLE IF NOT EXISTS someentity_by_somefield (
--                         @@@@@@@@@@@@@@@@@@@@@@@ definition
    entityid uuid,
--  @@@@@@@@ definition
    datecreated timestamp,
--  @@@@@@@@@@@ definition
    somefield int,
--  @@@@@@@@@ definition
    anotherfield text
--  @@@@@@@@@@@@ definition
PRIMARY KEY (entityid, datecreated, somefield)
--           @@@@@@@@ reference
--                     @@@@@@@@@@@ reference
--                                  @@@@@@@@@ reference
) WITH CLUSTERING ORDER BY (datecreated DESC, somefield ASC);
--                          @@@@@@@@@@@ reference
--                                            @@@@@@@@@ reference

-- CREATE TABLE <table name> ( <column definition> [ , ... ] , PRIMARY KEY ( <partition key> ) )
-- https://docs.datastax.com/en/cql-oss/3.x/cql/cql_reference/cqlCreateIndex.html
CREATE TABLE myschema.users (
--           @@@@@@@@ reference
--                    @@@@@ definition
   userID uuid,
-- @@@@@@ definition
   fname text,
-- @@@@@ definition
   lname text,
-- @@@@@ definition
   email text,
-- @@@@@ definition
   address text,
-- @@@@@@@ definition
   zip int,
-- @@@ definition
   state text,
-- @@@@@ definition
   PRIMARY KEY (userID)
--              @@@@@@ reference
 );

-- CREATE TABLE <table name> ( <column name> <cql type> PRIMARY KEY , <column name> <cql type> STATIC ,
--   <column name> VECTOR < <cql type> , <integer> > )
CREATE TABLE t (a int PRIMARY KEY, b text STATIC, v vector<float, 3>);
--           @ definition
--              @ definition
--                                 @ definition
--                                                @ definition

-- CREATE TABLE <table name> ( <column name> <data type> PRIMARY KEY ,
--   <column name> <data type> STATIC MASKED WITH <function name> ( <term> , <term> ) ,
--   <column name> <data type> MASKED WITH DEFAULT ) ;
    CREATE TABLE t (k int PRIMARY KEY, v text STATIC MASKED WITH mask_inner(1, null),
--               @ definition
--                  @ definition
--                                     @ definition
--                                                               @@@@@@@@@@ reference
      w date MASKED WITH DEFAULT);
--    @ definition

-- CREATE TABLE <table name> ( <column name> <cql type> [ STATIC ] CHECK <column constraint> [ AND <column constraint> ... ] [ PRIMARY KEY ] , ... )
CREATE TABLE t (a int CHECK a > 0 AND a <= 100 PRIMARY KEY, b text CHECK NOT NULL AND LENGTH() < 256, c int STATIC);
--           @ definition
--              @ definition
--                          @ reference
--                                    @ reference
--                                                          @ definition
--                                                                                    @@@@@@ reference
--                                                                                                    @ definition

-- <column constraint> ::= <function name> ( ) | <column name> <operator> <term> , the column declaration ends at ','
CREATE TABLE t (c text NOT NULL CHECK JSON(), d date CHECK d >= '1900-01-01' AND REGEXP() != 'x', e int);
--           @ definition
--              @ definition
--                                    @@@@ reference
--                                            @ definition
--                                                         @ reference
--                                                                               @@@@@@ reference
--                                                                                                @ definition

-- CREATE TABLE <table name> ( ... ) WITH CLUSTERING ORDER BY ( <column name>
--   ASC , <column name> DESC )
CREATE TABLE t (k int, a int, b int, PRIMARY KEY (k, a, b)) WITH CLUSTERING ORDER BY (a ASC, b DESC);
--           @ definition
--              @ definition
--                     @ definition
--                            @ definition
--                                                @ reference
--                                                   @ reference
--                                                      @ reference
--                                                                                    @ reference
--                                                                                           @ reference

-- CREATE TABLE IF NOT EXISTS <table name> LIKE <table name>
--   WITH INDEXES AND COMMENTS AND SECURITY LABELS AND <option>
CREATE TABLE IF NOT EXISTS k.a LIKE k.b WITH INDEXES AND COMMENTS AND SECURITY LABELS AND comment = 'x';
--                         @ reference
--                           @ definition
--                                  @ reference
--                                    @ reference

-- ----------------------------------------------------------------------------
-- CREATE TRIGGER statements
-- ----------------------------------------------------------------------------

-- CREATE TRIGGER IF NOT EXISTS <trigger name> ON <table name> USING <string>
CREATE TRIGGER IF NOT EXISTS tr ON t USING 'org.apache.cassandra.Trigger';
--                           @@ definition
--                                 @ reference

-- CREATE TRIGGER <trigger name> ON <table name> USING
CREATE TRIGGER x ON t USING;
--             @ definition
--                  @ reference

-- ----------------------------------------------------------------------------
-- CREATE TYPE statements
-- ----------------------------------------------------------------------------

-- CREATE TYPE <udt name> ( <field definition> [ , <field definition> ... ] )
CREATE TYPE user_defined_type (
--          @@@@@@@@@@@@@@@@@ definition
    type1 timestamp,
--  @@@@@ definition
    type2 text,
--  @@@@@ definition
    type3 counter,
--  @@@@@ definition
    type4 boolean,
--  @@@@@ definition
    type5 blob,
--  @@@@@ definition
    type6 inet);
--  @@@@@ definition

-- CREATE TYPE IF NOT EXISTS <udt name> ( <field definition> ,
--   <identifier> FROZEN < LIST < <cql type> > > )
CREATE TYPE IF NOT EXISTS ks.ty (a int, b frozen<list<text>>);
--                        @@ reference
--                           @@ definition
--                               @ definition
--                                      @ definition

-- ----------------------------------------------------------------------------
-- CREATE USER statements
-- ----------------------------------------------------------------------------

-- CREATE USER <role name>
CREATE USER u;
--          @ definition

-- CREATE USER IF NOT EXISTS <role name> WITH PASSWORD <string> SUPERUSER
CREATE USER IF NOT EXISTS u WITH PASSWORD 'x' SUPERUSER;
--                        @ definition

-- ----------------------------------------------------------------------------
-- DELETE statements
-- ----------------------------------------------------------------------------

-- DELETE FROM <table name> WHERE <where clause> IF <condition> AND <condition>
DELETE FROM t WHERE a = 1 IF b = 2 AND c > 3;
--          @ reference
--                  @ reference
--                           @ reference
--                                     @ reference

-- DELETE <simple selection> (FROM missing, ends at the next statement)
DELETE c
--     @ reference
SELECT a FROM t;
--     @ reference
--            @ reference

-- ----------------------------------------------------------------------------
-- DESCRIBE statements
-- ----------------------------------------------------------------------------

-- DESCRIBE KEYSPACE <keyspace name>
DESCRIBE KEYSPACE ks;
--                @@ reference

-- DESCRIBE { TABLE | COLUMNFAMILY } <table name> | DESCRIBE INDEX <index name>
DESCRIBE TABLE ks.t; DESCRIBE COLUMNFAMILY t; DESCRIBE INDEX i;
--             @@ reference
--                @ reference
--                                         @ reference
--                                                           @ reference

-- DESCRIBE MATERIALIZED VIEW <view name> | DESCRIBE TYPE <type name>
DESCRIBE MATERIALIZED VIEW ks.v; DESCRIBE TYPE ks.ty;
--                         @@ reference
--                            @ reference
--                                             @@ reference
--                                                @@ reference

-- DESCRIBE FUNCTION <function name> | DESCRIBE AGGREGATE <aggregate name>
DESCRIBE FUNCTION ks.f; DESCRIBE AGGREGATE a;
--                @@ reference
--                   @ reference
--                                         @ reference

-- DESCRIBE <name>
DESCRIBE ks.t WITH INTERNALS;
--       @@ reference
--          @ reference

-- <select statement> <describe statement> (unterminated)
SELECT * FROM t DESCRIBE TABLES;
--            @ reference

-- <ordering clause> <describe statement> (DESC ending an ordering clause is no statement)
    a DESC, b DESC; DESCRIBE TABLES;
--  @ reference
--          @ reference

-- ----------------------------------------------------------------------------
-- DROP AGGREGATE statements
-- ----------------------------------------------------------------------------

-- DROP AGGREGATE IF EXISTS <function name>
DROP AGGREGATE IF EXISTS ks.average;
--                       @@ reference
--                          @@@@@@@ reference

-- ----------------------------------------------------------------------------
-- DROP FUNCTION statements
-- ----------------------------------------------------------------------------

-- DROP FUNCTION <function name> ( MAP < <data type> (unterminated, followed by a statement)
DROP FUNCTION f(map<text
--            @ reference
DROP INDEX i;
--         @ reference

-- DROP FUNCTION IF EXISTS <function name> ( <arguments signature> )
DROP FUNCTION IF EXISTS ks.f (int);
--                      @@ reference
--                         @ reference

-- ----------------------------------------------------------------------------
-- DROP IDENTITY statements
-- ----------------------------------------------------------------------------

-- DROP IDENTITY IF EXISTS <identity>
DROP IDENTITY IF EXISTS i;
--                      @ reference

-- ----------------------------------------------------------------------------
-- DROP INDEX statements
-- ----------------------------------------------------------------------------

-- DROP INDEX IF EXISTS <index name>
DROP INDEX IF EXISTS ks.i;
--                   @@ reference
--                      @ reference

-- ----------------------------------------------------------------------------
-- DROP KEYSPACE statements
-- ----------------------------------------------------------------------------

-- DROP KEYSPACE <keyspace name>
DROP KEYSPACE k;
--            @ reference

-- DROP KEYSPACE IF EXISTS <keyspace name>
DROP KEYSPACE IF EXISTS k;
--                      @ reference

-- ----------------------------------------------------------------------------
-- DROP MATERIALIZED VIEW statements
-- ----------------------------------------------------------------------------

-- DROP MATERIALIZED VIEW IF EXISTS <view name>
DROP MATERIALIZED VIEW IF EXISTS mv;
--                               @@ reference

-- DROP MATERIALIZED VIEW <name> (one word per line)
    DROP
    MATERIALIZED
    VIEW
    x;
--  @ reference

-- ----------------------------------------------------------------------------
-- DROP ROLE statements
-- ----------------------------------------------------------------------------

-- DROP ROLE <role name>
DROP ROLE r;
--        @ reference

-- DROP ROLE IF EXISTS <role name>
DROP ROLE IF EXISTS r;
--                  @ reference

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

-- DROP TABLE <table name>
DROP TABLE t;
--         @ reference

-- DROP TABLE IF EXISTS <table name>
DROP TABLE IF EXISTS userpermissions_by_userid;
--                   @@@@@@@@@@@@@@@@@@@@@@@@@ reference

-- ----------------------------------------------------------------------------
-- DROP TRIGGER statements
-- ----------------------------------------------------------------------------

-- DROP TRIGGER IF EXISTS <trigger name> ON <table name>
DROP TRIGGER IF EXISTS tr ON t;
--                     @@ reference
--                           @ reference

-- DROP TRIGGER <trigger name> ON <keyspace name> . <table name>
DROP TRIGGER tr ON ks.t;
--           @@ reference
--                 @@ reference
--                    @ reference

-- ----------------------------------------------------------------------------
-- DROP TYPE statements
-- ----------------------------------------------------------------------------

-- DROP TYPE <udt name>
DROP TYPE ty;
--        @@ reference

-- DROP TYPE IF EXISTS <udt name>
DROP TYPE IF EXISTS ks.ty;
--                  @@ reference
--                     @@ reference

-- ----------------------------------------------------------------------------
-- DROP USER statements
-- ----------------------------------------------------------------------------

-- DROP USER <role name>
DROP USER iffy ;
--        @@@@ reference

-- DROP USER IF EXISTS <role name>
DROP USER IF EXISTS iffy ;
--                  @@@@ reference

-- ----------------------------------------------------------------------------
-- GET statements
-- ----------------------------------------------------------------------------

-- GET DIAGNOSTICS <target> = <item> (ISO SQL, MySQL, PL/pgSQL)
    GET DIAGNOSTICS n = ROW_COUNT ;
--  @@@ reference
--      @@@@@@@@@@@ reference
--                  @ reference
--                      @@@@@@@@@ reference

-- ----------------------------------------------------------------------------
-- GRANT statements
-- ----------------------------------------------------------------------------

-- <list permissions statement> ::= LIST <permissions> ON ALL TABLES IN KEYSPACE <keyspace name> OF <role name>
LIST ALL PERMISSIONS ON ALL TABLES IN KEYSPACE ks OF r NORECURSIVE;
--                                             @@ reference
--                                                   @ reference

-- GRANT EXECUTE ON FUNCTION <function name> ( <cql type> ) TO <role name>
GRANT EXECUTE ON FUNCTION ks.f(int) TO r;
--                        @@ reference
--                           @ reference
--                                     @ reference

-- GRANT DESCRIBE ON ROLE <role name> TO <role name> (quoted names)
GRANT DESCRIBE ON ROLE 'r1' TO 'r2';
--                      @@ reference
--                              @@ reference

-- GRANT <permissions> ON <resource> TO <role name> (unterminated), DROP TABLE follows
GRANT SELECT ON t TO r
--              @ reference
--                   @ reference
DROP TABLE t2;
--         @@ reference

-- GRANT <role name> TO
GRANT r TO;
--    @ reference

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

-- INSERT INTO <table name> ( <column name> [ , ... ] ) VALUES ( <bind marker> [ , ... ] )
insert into something_by_countrycode (someid, countrycode) values (:someid, :countrycode);
--          @@@@@@@@@@@@@@@@@@@@@@@@ reference
--                                    @@@@@@ reference
--                                            @@@@@@@@@@@ reference

-- INSERT INTO <table name>
INSERT INTO t;
--          @ reference

-- ----------------------------------------------------------------------------
-- LIST statements
-- ----------------------------------------------------------------------------

-- LIST SELECT ON <resource> OF <role name> NORECURSIVE
LIST SELECT ON t OF r NORECURSIVE;
--             @ reference
--                  @ reference

-- LIST ALL PERMISSIONS ON ROLE <role name> OF <role name> NORECURSIVE
LIST ALL PERMISSIONS ON ROLE r1 OF 'r2' NORECURSIVE;
--                           @@ reference
--                                  @@ reference

-- ----------------------------------------------------------------------------
-- PREPARE statements
-- ----------------------------------------------------------------------------

-- PREPARE <name> FROM <statement> (ISO SQL, not CQL)
    PREPARE s FROM 'x' ;
--  @@@@@@@ reference
--          @ reference

-- ----------------------------------------------------------------------------
-- REVOKE statements
-- ----------------------------------------------------------------------------

-- REVOKE <role name> FROM <role name>
REVOKE r1 FROM r2;
--     @@ reference
--             @@ reference

-- REVOKE AUTHORIZE ON ROLE <role name> FROM <role name>
REVOKE AUTHORIZE ON ROLE r1 FROM r2;
--                       @@ reference
--                               @@ reference

-- REVOKE <permission> ON <resource> FROM
REVOKE SELECT ON TABLE t FROM;
--                     @ reference

-- ----------------------------------------------------------------------------
-- SECURITY LABEL statements
-- ----------------------------------------------------------------------------

-- SECURITY LABEL ON TABLE <table name> IS <string literal>
SECURITY LABEL ON TABLE ks.t IS 'label';
--                      @@ reference
--                         @ reference

-- SECURITY LABEL FOR <provider> ON COLUMN <table name> . <column name> IS NULL
SECURITY LABEL FOR p ON COLUMN t.c IS NULL;
--                 @ reference
--                             @ reference
--                               @ reference

-- SECURITY LABEL ON KEYSPACE <keyspace name> IS <string literal>
SECURITY LABEL ON KEYSPACE ks IS 'label';
--                         @@ reference

-- SECURITY LABEL ON FIELD <udt name> . <field name> IS <string literal>
SECURITY LABEL ON FIELD ks.ty.f IS 'label';
--                      @@ reference
--                         @@ reference
--                            @ reference

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

-- SELECT <selector> , token ( <column name> ) , <selector> FROM <table name>
--   WHERE <where clause> LIMIT <integer>
select someid, token(someid), something
--     @@@@@@ reference
--             @@@@@ reference
--                   @@@@@@ reference
--                            @@@@@@@@@ reference
from something_by_someid
--   @@@@@@@@@@@@@@@@@@@ reference
where token(someid) >= token(d821d7d8-8265-402e-9a72-c61ab8473ab6)
--    @@@@@ reference
--          @@@@@@ reference
--                     @@@@@ reference
and token(someid) <= token(cf0acefc-ccff-42a0-8753-65d82e9c9b0f)
--  @@@@@ reference
--        @@@@@@ reference
--                   @@@@@ reference
limit 2000;

-- SELECT * FROM <table name> (JOIN is no CQL keyword)
    select *
    from test_by_example
--       @@@@@@@@@@@@@@@ reference
    join fred -- there are no joins in CQL, so JOIN is no keyword
--  @@@@ reference
--       @@@@ reference

-- USE <keyspace name>
USE killrvideo;
--  @@@@@@@@@@ reference

-- SELECT WRITETIME ( <column name> ) FROM <table name> WHERE <where clause>
SELECT WRITETIME (first_name)
--     @@@@@@@@@ reference
--                @@@@@@@@@@ reference
FROM users
--   @@@@@ reference
WHERE last_name = 'Jones';
--    @@@@@@@@@ reference

-- SELECT TTL ( <column name> ) FROM <table name> WHERE <where clause>
SELECT TTL(race_name)
--     @@@ reference
--         @@@@@@@@@ reference
FROM cycling.calendar
--   @@@@@@@ reference
--           @@@@@@@@ reference
WHERE race_id=200;
--    @@@@@@@ reference

-- SELECT { TTL | WRITETIME | TOJSON | TOKEN | UUID | NOW } ( ... ) FROM <table name>
SELECT ttl(a), WriteTime(b), tojson(c), Token(d), UUID(), Now() FROM t;
--     @@@ reference
--         @ reference
--             @@@@@@@@@ reference
--                       @ reference
--                           @@@@@@ reference
--                                  @ reference
--                                      @@@@@ reference
--                                            @ reference
--                                                @@@@ reference
--                                                        @@@ reference
--                                                                   @ reference

-- SELECT JSON <selector> [ , <selector> ... ] FROM <table name>
-- https://docs.datastax.com/en/cql-oss/3.x/cql/cql_using/useQueryJSON.html
select json name, checkin_id, timestamp from checkin;
--          @@@@ reference
--                @@@@@@@@@@ reference
--                                           @@@@@@@ reference

-- SELECT DISTINCT <selector> FROM <table name>
SELECT DISTINCT a FROM t;
--              @ reference
--                     @ reference

-- SELECT <selector> , count ( * ) AS <identifier> FROM <table name>
--   WHERE <column name> IN ( <term> , <term> ) GROUP BY <column name>
--   ORDER BY <column name> ASC LIMIT <integer>
SELECT a, count(*) AS n FROM t WHERE a IN (1, 2) GROUP BY a ORDER BY b ASC LIMIT 10;
--     @ reference
--        @@@@@ reference
--                    @ reference
--                           @ reference
--                                   @ reference
--                                                        @ reference
--                                                                   @ reference

-- SELECT * FROM <table name> WHERE <column> = : <quoted identifier> AND <column> = : <identifier>
SELECT * FROM t WHERE k = :"Key" AND c = :c;
--            @ reference
--                    @ reference
--                                   @ reference

-- <selector> ::= CAST ( <selector> AS <cql type> ) | <column name> '[' <term> ']'
SELECT CAST(a AS text), m['k'] FROM t;
--     @@@@ reference
--          @ reference
--                      @ reference
--                                  @ reference

-- SELECT * FROM <table name> WHERE EXPR ( <index name> , <term> )
SELECT * FROM t WHERE EXPR(i, 'q');
--            @ reference
--                    @@@@ reference
--                         @ reference

-- SELECT * FROM <table name> ORDER BY <column name> ANN OF <term> DESC ,
--   <column name> ASC
SELECT * FROM t ORDER BY v ANN OF [1.0, 2.0] DESC, a ASC;
--            @ reference
--                       @ reference
--                                                 @ reference

-- ----------------------------------------------------------------------------
-- SOURCE statements
-- ----------------------------------------------------------------------------

-- no CQL statement, but a command of cqlsh: SOURCE <file name>
    SOURCE './myscript.cql';
--  @@@@@@ reference

-- ----------------------------------------------------------------------------
-- TRUNCATE statements
-- ----------------------------------------------------------------------------

-- TRUNCATE <table name>
TRUNCATE table1;
--       @@@@@@ reference

-- TRUNCATE TABLE <table name>
TRUNCATE TABLE t;
--             @ reference

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

-- UPDATE <table name> SET <column name> = <term>
update blah.table
--     @@@@ reference
--          @@@@@ reference
set x = 4
--  @ reference

-- UPDATE <table name> SET <column name> [ <term> ] = <term> WHERE <where clause>
--   IF <condition> AND <condition>
UPDATE t SET m['k'] = 'v' WHERE a = 1 IF b = 2 AND c = 3;
--     @ reference
--           @ reference
--                              @ reference
--                                       @ reference
--                                                 @ reference

-- UPDATE <table name> SET <assignment> (unterminated) USE <keyspace name>
UPDATE t SET a = 1
--     @ reference
--           @ reference
USE ks;
--  @@ reference

-- <list literal> ::= [ [ <term> [ , ... ] ] ]  (missing bracket)
UPDATE t SET a = [1, 2; SELECT b FROM t;
--     @ reference
--           @ reference
--                             @ reference
--                                    @ reference
