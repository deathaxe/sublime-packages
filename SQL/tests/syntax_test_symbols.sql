-- SYNTAX TEST "Packages/SQL/SQL.sublime-syntax"

-- Goto Definition and Goto Reference

-- CREATE DATABASE <database name>
CREATE DATABASE shop;
--              @@@@ definition

-- CREATE ROLE <role name>
CREATE ROLE clerk;
--          @@@@@ definition

-- CREATE TABLE <table name> ( <column definition> [ , ... ] )
CREATE TABLE shop.users (id int, "full name" text REFERENCES people (name));
--           @@@@ reference
--                @@@@@ definition
--                       @@ definition
--                                @@@@@@@@@ definition
--                                                           @@@@@@ reference
--                                                                   @@@@ reference

-- CREATE INDEX <index name> ON <table name> ( <column name> )
CREATE INDEX by_id ON users (id);
--           @@@@@ definition
--                    @@@@@ reference
--                           @@ reference

-- CREATE VIEW <view name> AS SELECT <column name> FROM <table name>
CREATE VIEW admins AS SELECT id FROM users;
--          @@@@@@ definition
--                           @@ reference
--                                   @@@@@ reference

-- CREATE SEQUENCE <sequence name>
CREATE SEQUENCE ids;
--              @@@ definition

-- CREATE FUNCTION <function name> () RETURNS <type> RETURN <value>
CREATE FUNCTION total() RETURNS int RETURN 1;
--              @@@@@ definition

-- SELECT <function name> () , <column name> FROM <table name>
SELECT total(), u.id FROM users AS u;
--     @@@@@ reference
--              @ reference
--                @@ reference
--                        @@@@@ reference
--                                 @ reference

-- DROP INDEX <index name> ON <table name>
DROP INDEX by_id ON users;
--         @@@@@ reference
--                  @@@@@ reference

-- SELECT <column name> FROM <database name> . <schema name> . <table name>
SELECT id FROM shop.public.users;
--     @@ reference
--             @@@@ reference
--                  @@@@@@ reference
--                         @@@@@ reference

-- CREATE TABLE <table name> ( <column name> <type> CONSTRAINT <constraint name> NOT NULL )
CREATE TABLE items (pk int CONSTRAINT nn NOT NULL, CONSTRAINT uq UNIQUE (pk));
--           @@@@@ definition
--                  @@ definition
--                                    @@ definition
--                                                            @@ definition
--                                                                       @@ reference

-- ALTER TABLE <table name> DROP CONSTRAINT <constraint name>
ALTER TABLE items DROP CONSTRAINT uq;
--          @@@@@ reference
--                                @@ reference

-- ALTER TABLE <table name> RENAME CONSTRAINT <constraint name> TO <constraint name>
ALTER TABLE items RENAME CONSTRAINT nn TO no_nulls;
--          @@@@@ reference
--                                  @@ reference
--                                        @@@@@@@@ reference

-- WITH <query name> AS ( SELECT <value> AS <column alias> ) SELECT <column name> FROM <query name>
WITH recent AS (SELECT 1 AS total) SELECT total FROM recent;
--   @@@@@@ definition
--                          @@@@@ reference
--                                        @@@@@ reference
--                                                   @@@@@@ reference

-- DECLARE <cursor name> NO SCROLL CURSOR FOR <query>
DECLARE curs NO SCROLL CURSOR FOR SELECT 1;
--      @@@@ definition

-- FETCH FROM <cursor name>
FETCH FROM curs;
--         @@@@ reference

-- SAVEPOINT <savepoint name>
SAVEPOINT loaded;
--        @@@@@@ definition

-- ROLLBACK TO SAVEPOINT <savepoint name>
ROLLBACK TO SAVEPOINT loaded;
--                    @@@@@@ reference

-- RELEASE <savepoint name>
RELEASE loaded;
--      @@@@@@ reference
