-- SYNTAX TEST "Packages/SQL/Cassandra/tests/test_embed_sql_placeholders.sublime-syntax"

-- FROM <placeholder>
SELECT a FROM {t};
-- <- meta.statement.select.sql - meta.braces
--^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--               ^ - meta.statement
--            ^^^ variable.name.table.sql constant.other.placeholder.test

-- UPDATE <placeholder>
UPDATE {t} SET a = 1;
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                  ^ - meta.statement
--     ^^^ variable.name.table.sql constant.other.placeholder.test

-- DELETE FROM <placeholder>
DELETE FROM {t};
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^ meta.statement.delete.sql
--             ^ - meta.statement
--          ^^^ variable.name.table.sql constant.other.placeholder.test

-- INSERT INTO <placeholder>
INSERT INTO {t} VALUES (1);
-- <- meta.statement.insert.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                     ^^^ meta.statement.insert.sql meta.group.sql
--                        ^ - meta.statement - meta.group
--          ^^^ variable.name.table.sql constant.other.placeholder.test

-- DROP TABLE <placeholder>
DROP TABLE {t};
-- <- meta.statement.drop.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--            ^ - meta.statement - meta.table
--         ^^^ variable.name.table.sql constant.other.placeholder.test

-- DROP TABLE IF EXISTS <placeholder>
DROP TABLE IF EXISTS {t};
-- <- meta.statement.drop.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                      ^ - meta.statement - meta.table
--                   ^^^ variable.name.table.sql constant.other.placeholder.test

-- CREATE TABLE <placeholder>
CREATE TABLE {t} (a int);
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--               ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                      ^ - meta.statement - meta.table - meta.group
--           ^^^ entity.name.table.sql constant.other.placeholder.test

-- CREATE TABLE IF NOT EXISTS <placeholder>_suffix
CREATE TABLE IF NOT EXISTS {p}_items (a int);
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                          ^ - meta.statement - meta.table - meta.group
--                         ^^^ entity.name.table.sql constant.other.placeholder.test
--                            ^^^^^^ entity.name.table.sql

-- placeholders inside names
SELECT x.{b}, col_{n} FROM db_{env}.t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                   ^ - meta.statement
--       ^^^ variable.name.column.sql constant.other.placeholder.test
--                ^^^ variable.name.column.sql constant.other.placeholder.test
--                            ^^^^^ variable.name.table.sql constant.other.placeholder.test

-- suffix of a placeholder ending in a word character
SELECT %s_total FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                    ^ - meta.statement
--     ^^ constant.other.placeholder.test
--       ^^^^^^ variable.name.column.sql

-- a placeholder as value stays no name
SELECT a FROM t WHERE b = {v};
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--                        ^^^ constant.other.placeholder.test - variable.name.column - variable.name.table

-- DELETE <placeholder> (without FROM)
DELETE {t};
-- <- meta.statement.delete.sql
--^^^^^^^^ meta.statement.delete.sql
--        ^ - meta.statement
--     ^^^ constant.other.placeholder.test - variable.name.table

-- comments before FROM and the target of DELETE
DELETE /* c */ FROM /* d */ {t};
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                             ^ - meta.statement
--     ^^^^^^^ comment.block.sql
--             ^^^^ keyword.other.sql
--                  ^^^^^^^ comment.block.sql
--                          ^^^ variable.name.table.sql constant.other.placeholder.test

-- comment before the target of DELETE (without FROM)
DELETE /* c */ {t};
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                ^ - meta.statement
--     ^^^^^^^ comment.block.sql
--             ^^^ constant.other.placeholder.test - variable.name.table

-- DELETE <placeholder> FROM <placeholder>
DELETE {c} FROM {t};
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                 ^ - meta.statement
--     ^^^ constant.other.placeholder.test - variable.name.table
--         ^^^^ keyword.other.sql
--              ^^^ variable.name.table.sql constant.other.placeholder.test

-- comments on their own lines of DELETE
DELETE
/* c */
-- <- meta.statement.delete.sql
--^^^^^ meta.statement.delete.sql
-- ^^^^ comment.block.sql
FROM
-- <- meta.statement.delete.sql keyword.other.sql
--^^ meta.statement.delete.sql
/* d */
-- <- meta.statement.delete.sql
--^^^^^ meta.statement.delete.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.delete.sql variable.name.table.sql constant.other.placeholder.test
--^ meta.statement.delete.sql
-- ^ - meta.statement

-- comments on their own lines of UPDATE
UPDATE
/* c */
-- <- meta.statement.update.sql
--^^^^^ meta.statement.update.sql
-- ^^^^ comment.block.sql
{t} SET a = 1;
-- <- meta.statement.update.sql variable.name.table.sql constant.other.placeholder.test
--^^^^^^^^^^^ meta.statement.update.sql
--           ^ - meta.statement

-- comments on their own lines around IF EXISTS
DROP TABLE
/* c */
-- <- meta.statement.drop.sql meta.table.sql
--^^^^^ meta.statement.drop.sql meta.table.sql
-- ^^^^ comment.block.sql
IF EXISTS
-- <- meta.statement.drop.sql meta.table.sql keyword.control.conditional.if.sql
--^^^^^^^ meta.statement.drop.sql meta.table.sql
/* d */
-- <- meta.statement.drop.sql meta.table.sql
--^^^^^ meta.statement.drop.sql meta.table.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.table.sql variable.name.table.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.table.sql
-- ^ - meta.statement - meta.table

-- ALTER TABLE <placeholder>
ALTER TABLE {t} ADD c int;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                       ^ - meta.statement - meta.table
--          ^^^ variable.name.table.sql constant.other.placeholder.test

-- INSERT <placeholder> (without INTO)
INSERT {t} VALUES (1);
-- <- meta.statement.insert.sql - meta.group
--^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                ^^^ meta.statement.insert.sql meta.group.sql
--                   ^ - meta.statement - meta.group
--     ^^^ variable.name.table.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>;
DROP VIEW {t};
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^ meta.statement.drop.sql meta.view.sql
--           ^ - meta.statement - meta.view
--        ^^^ variable.name.other.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>; (comment before the name)
DROP VIEW /* c */ {t};
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--                   ^ - meta.statement - meta.view
--        ^^^^^^^ comment.block.sql
--                ^^^ variable.name.other.sql constant.other.placeholder.test

-- DROP TRIGGER <placeholder>;
DROP TRIGGER {t};
-- <- meta.statement.drop.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--              ^ - meta.statement - meta.trigger
--           ^^^ variable.name.other.sql constant.other.placeholder.test

-- DROP TRIGGER <placeholder>; (comment before the name)
DROP TRIGGER /* c */ {t};
-- <- meta.statement.drop.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                      ^ - meta.statement - meta.trigger
--           ^^^^^^^ comment.block.sql
--                   ^^^ variable.name.other.sql constant.other.placeholder.test

-- DROP TYPE <placeholder>;
DROP TYPE {t};
-- <- meta.statement.drop.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^^ meta.statement.drop.sql meta.type.sql
--           ^ - meta.statement - meta.type
--        ^^^ variable.name.other.sql constant.other.placeholder.test

-- DROP TYPE <placeholder>; (comment before the name)
DROP TYPE /* c */ {t};
-- <- meta.statement.drop.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.type.sql
--                   ^ - meta.statement - meta.type
--        ^^^^^^^ comment.block.sql
--                ^^^ variable.name.other.sql constant.other.placeholder.test

-- CREATE KEYSPACE <placeholder>;
CREATE KEYSPACE {t};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                 ^ - meta.statement - meta.schema
--              ^^^ entity.name.database.sql constant.other.placeholder.test

-- CREATE KEYSPACE <placeholder>; (comment before the name)
CREATE KEYSPACE /* c */ {t};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                         ^ - meta.statement - meta.schema
--              ^^^^^^^ comment.block.sql
--                      ^^^ entity.name.database.sql constant.other.placeholder.test

-- USE <placeholder>;
USE {t};
-- <- meta.statement.use.sql
--^^^^^ meta.statement.use.sql
--     ^ - meta.statement
--  ^^^ variable.name.database.sql constant.other.placeholder.test

-- USE <placeholder>; (comment before the name)
USE /* c */ {t};
-- <- meta.statement.use.sql
--^^^^^^^^^^^^^ meta.statement.use.sql
--             ^ - meta.statement
--  ^^^^^^^ comment.block.sql
--          ^^^ variable.name.database.sql constant.other.placeholder.test

-- CREATE INDEX <placeholder> ON t (a);
CREATE INDEX {t} ON t (a);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                    ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                       ^ - meta.statement - meta.index - meta.group
--           ^^^ entity.name.index.sql constant.other.placeholder.test

-- CREATE INDEX <placeholder> ON t (a); (comment before the name)
CREATE INDEX /* c */ {t} ON t (a);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                            ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                               ^ - meta.statement - meta.index - meta.group
--           ^^^^^^^ comment.block.sql
--                   ^^^ entity.name.index.sql constant.other.placeholder.test

-- DROP INDEX <placeholder>;
DROP INDEX {t};
-- <- meta.statement.drop.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--            ^ - meta.statement - meta.index
--         ^^^ variable.name.index.sql constant.other.placeholder.test

-- DROP INDEX <placeholder>; (comment before the name)
DROP INDEX /* c */ {t};
-- <- meta.statement.drop.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                    ^ - meta.statement - meta.index
--         ^^^^^^^ comment.block.sql
--                 ^^^ variable.name.index.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>; (words on several lines)
DROP
VIEW
/* c */
-- <- meta.statement.drop.sql meta.view.sql
--^^^^^ meta.statement.drop.sql meta.view.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.view.sql variable.name.other.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.view.sql
-- ^ - meta.statement - meta.view

-- DROP TRIGGER <placeholder>; (words on several lines)
DROP
TRIGGER
/* c */
-- <- meta.statement.drop.sql meta.trigger.sql
--^^^^^ meta.statement.drop.sql meta.trigger.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.trigger.sql variable.name.other.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.trigger.sql
-- ^ - meta.statement - meta.trigger

-- DROP TYPE <placeholder>; (words on several lines)
DROP
TYPE
/* c */
-- <- meta.statement.drop.sql meta.type.sql
--^^^^^ meta.statement.drop.sql meta.type.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.type.sql variable.name.other.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.type.sql
-- ^ - meta.statement - meta.type

-- CREATE KEYSPACE <placeholder>; (words on several lines)
CREATE
KEYSPACE
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.create.sql meta.schema.sql entity.name.database.sql constant.other.placeholder.test
--^ meta.statement.create.sql meta.schema.sql
-- ^ - meta.statement - meta.schema

-- USE <placeholder>; (words on several lines)
USE
/* c */
-- <- meta.statement.use.sql
--^^^^^ meta.statement.use.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.use.sql variable.name.database.sql constant.other.placeholder.test
--^ meta.statement.use.sql
-- ^ - meta.statement

-- CREATE INDEX <placeholder> ON t (a); (words on several lines)
CREATE
INDEX
/* c */
-- <- meta.statement.create.sql meta.index.sql
--^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^^ comment.block.sql
{t} ON t (a);
-- <- meta.statement.create.sql meta.index.sql entity.name.index.sql constant.other.placeholder.test - meta.group
--^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--       ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--          ^ - meta.statement - meta.index - meta.group

-- DROP INDEX <placeholder>; (words on several lines)
DROP
INDEX
/* c */
-- <- meta.statement.drop.sql meta.index.sql
--^^^^^ meta.statement.drop.sql meta.index.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.index.sql variable.name.index.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.index.sql
-- ^ - meta.statement - meta.index

-- FROM <placeholder>.<placeholder>
SELECT a FROM {db}.{t};
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                    ^ - meta.statement
--            ^^^^ variable.name.table.sql constant.other.placeholder.test
--                 ^^^ variable.name.table.sql constant.other.placeholder.test

-- outputs as columns of an index
CREATE INDEX i ON t ({b});
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                  ^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                       ^ - meta.statement - meta.index - meta.group
--                   ^^^ variable.name.column.sql

-- outputs as columns of a partition key
CREATE TABLE t (a int, b int, PRIMARY KEY (({a}, b)));
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                        ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql
--                                                  ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                                   ^ - meta.statement - meta.table - meta.group
--                                          ^^^ variable.name.column.sql

-- outputs as <keyspace name>s of DESCRIBE
DESCRIBE KEYSPACE {k};
-- <- meta.statement.describe.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                   ^ - meta.statement
--                ^^^ variable.name.database.sql
