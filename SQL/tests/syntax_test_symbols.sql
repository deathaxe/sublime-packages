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
