-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Placeholders in TSQL.sublime-syntax"

-- FROM <placeholder>
SELECT a FROM {t};
-- <- meta.statement.select.sql - meta.braces
--^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--               ^ - meta.statement
--            ^^^ meta.table-name.sql constant.other.placeholder.test

-- FROM <placeholder>.<placeholder> JOIN <placeholder>
SELECT a FROM {db}.{t} JOIN {u} ON 1;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                  ^ - meta.statement
--            ^^^^ meta.table-name.sql constant.other.placeholder.test
--                 ^^^ meta.table-name.sql constant.other.placeholder.test
--                          ^^^ meta.table-name.sql constant.other.placeholder.test

-- UPDATE <placeholder>
UPDATE {t} SET a = 1;
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                  ^ - meta.statement
--     ^^^ meta.table-name.sql constant.other.placeholder.test

-- DELETE FROM <placeholder>
DELETE FROM {t};
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^ meta.statement.delete.sql
--             ^ - meta.statement
--          ^^^ meta.table-name.sql constant.other.placeholder.test

-- INSERT INTO <placeholder>
INSERT INTO {t} VALUES (1);
-- <- meta.statement.insert.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                     ^^^ meta.statement.insert.sql meta.group.sql
--                        ^ - meta.statement - meta.group
--          ^^^ meta.table-name.sql constant.other.placeholder.test

-- DROP TABLE <placeholder>
DROP TABLE {t};
-- <- meta.statement.drop.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--            ^ - meta.statement - meta.table
--         ^^^ meta.table-name.sql constant.other.placeholder.test

-- DROP TABLE IF EXISTS <placeholder>
DROP TABLE IF EXISTS {t};
-- <- meta.statement.drop.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                      ^ - meta.statement - meta.table
--                   ^^^ meta.table-name.sql constant.other.placeholder.test

-- CREATE TABLE <placeholder>
CREATE TABLE {t} (a int);
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--               ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                      ^ - meta.statement - meta.table - meta.group
--           ^^^ entity.name.struct.table.sql constant.other.placeholder.test

-- CREATE TABLE IF NOT EXISTS <placeholder>_suffix
CREATE TABLE IF NOT EXISTS {p}_items (a int);
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                          ^ - meta.statement - meta.table - meta.group
--                         ^^^ entity.name.struct.table.sql constant.other.placeholder.test
--                            ^^^^^^ entity.name.struct.table.sql

-- placeholders inside names
SELECT x.{b}, col_{n} FROM db_{env}.t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                   ^ - meta.statement
--       ^^^ meta.column-name.sql constant.other.placeholder.test
--                ^^^ meta.column-name.sql constant.other.placeholder.test
--                            ^^^^^ meta.table-name.sql constant.other.placeholder.test

-- placeholders as qualifiers of columns (their end is unknown to the lookahead for dots)
UPDATE t SET {t}.a = 1, x_{t}.b = 2;
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                 ^ - meta.statement
--           ^^^ constant.other.placeholder.test
--              ^ punctuation.accessor.dot.sql - meta.column-name - meta.table-name - meta.database-name
--               ^ meta.column-name.sql - meta.table-name - meta.database-name
--                 ^ keyword.operator.assignment.sql
--                        ^^^ constant.other.placeholder.test
--                           ^ punctuation.accessor.dot.sql - meta.column-name - meta.table-name - meta.database-name
--                            ^ meta.column-name.sql - meta.table-name - meta.database-name
--                              ^ keyword.operator.assignment.sql

-- suffix of a placeholder ending in a word character
SELECT %s_total FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                    ^ - meta.statement
--     ^^ constant.other.placeholder.test
--       ^^^^^^ meta.column-name.sql

-- a placeholder as value stays no name
SELECT a FROM t WHERE b = {v};
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--                        ^^^ constant.other.placeholder.test - meta.column-name - meta.table-name

-- <like wildcard> <character set> with a placeholder
SELECT a FROM t WHERE b LIKE '[^{x}0-9]%';
-- <- meta.statement.select.sql - meta.string - meta.set.like
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string - meta.set.like
--                           ^ meta.statement.select.sql meta.string.like.sql - meta.set.like
--                            ^^^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.set.like.sql
--                                     ^^ meta.statement.select.sql meta.string.like.sql - meta.set
--                                       ^ - meta.statement - meta.string
--                            ^ string.quoted.single.sql keyword.control.set.begin.sql
--                             ^ string.quoted.single.sql keyword.control.set.negation.sql
--                              ^^^ constant.other.placeholder.test
--                                 ^ string.quoted.single.sql - keyword - constant.other.range
--                                  ^ string.quoted.single.sql constant.other.range.sql
--                                   ^ string.quoted.single.sql - keyword - constant.other.range
--                                    ^ string.quoted.single.sql keyword.control.set.end.sql
--                                     ^ string.quoted.single.sql constant.other.wildcard.percent.sql
--                                      ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.terminator.statement.sql

-- DELETE <placeholder> (without FROM)
DELETE {t};
-- <- meta.statement.delete.sql
--^^^^^^^^ meta.statement.delete.sql
--        ^ - meta.statement
--     ^^^ meta.table-name.sql constant.other.placeholder.test

-- comments before FROM and the target of DELETE
DELETE /* c */ FROM /* d */ {t};
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                             ^ - meta.statement
--     ^^^^^^^ comment.block.sql
--             ^^^^ keyword.other.sql
--                  ^^^^^^^ comment.block.sql
--                          ^^^ meta.table-name.sql constant.other.placeholder.test

-- comment before the target of DELETE (without FROM)
DELETE /* c */ {t};
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                ^ - meta.statement
--     ^^^^^^^ comment.block.sql
--             ^^^ meta.table-name.sql constant.other.placeholder.test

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
-- <- meta.statement.delete.sql meta.table-name.sql constant.other.placeholder.test
--^ meta.statement.delete.sql
-- ^ - meta.statement

-- comments on their own lines of UPDATE
UPDATE
/* c */
-- <- meta.statement.update.sql
--^^^^^ meta.statement.update.sql
-- ^^^^ comment.block.sql
{t} SET a = 1;
-- <- meta.statement.update.sql meta.table-name.sql constant.other.placeholder.test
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
-- <- meta.statement.drop.sql meta.table.sql meta.table-name.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.table.sql
-- ^ - meta.statement - meta.table

-- ALTER TABLE <placeholder>
ALTER TABLE {t} ADD c int;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                       ^ - meta.statement - meta.table
--          ^^^ meta.table-name.sql constant.other.placeholder.test

-- INSERT <placeholder> (without INTO)
INSERT {t} VALUES (1);
-- <- meta.statement.insert.sql - meta.group
--^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                ^^^ meta.statement.insert.sql meta.group.sql
--                   ^ - meta.statement - meta.group
--     ^^^ meta.table-name.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>;
DROP VIEW {t};
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^ meta.statement.drop.sql meta.view.sql
--           ^ - meta.statement - meta.view
--        ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>; (comment before the name)
DROP VIEW /* c */ {t};
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--                   ^ - meta.statement - meta.view
--        ^^^^^^^ comment.block.sql
--                ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP TRIGGER <placeholder>;
DROP TRIGGER {t};
-- <- meta.statement.drop.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--              ^ - meta.statement - meta.trigger
--           ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP TRIGGER <placeholder>; (comment before the name)
DROP TRIGGER /* c */ {t};
-- <- meta.statement.drop.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                      ^ - meta.statement - meta.trigger
--           ^^^^^^^ comment.block.sql
--                   ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP TYPE <placeholder>;
DROP TYPE {t};
-- <- meta.statement.drop.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^^ meta.statement.drop.sql meta.type.sql
--           ^ - meta.statement - meta.type
--        ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP TYPE <placeholder>; (comment before the name)
DROP TYPE /* c */ {t};
-- <- meta.statement.drop.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.type.sql
--                   ^ - meta.statement - meta.type
--        ^^^^^^^ comment.block.sql
--                ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP SEQUENCE <placeholder>;
DROP SEQUENCE {t};
-- <- meta.statement.drop.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--               ^ - meta.statement - meta.sequence
--            ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP SEQUENCE <placeholder>; (comment before the name)
DROP SEQUENCE /* c */ {t};
-- <- meta.statement.drop.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--                       ^ - meta.statement - meta.sequence
--            ^^^^^^^ comment.block.sql
--                    ^^^ meta.other-name.sql constant.other.placeholder.test

-- ALTER VIEW <placeholder> AS SELECT 1;
ALTER VIEW {t} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
--^^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                        ^ - meta.statement - meta.view
--         ^^^ meta.other-name.sql constant.other.placeholder.test

-- ALTER VIEW <placeholder> AS SELECT 1; (comment before the name)
ALTER VIEW /* c */ {t} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
--^^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                        ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                ^ - meta.statement - meta.view
--         ^^^^^^^ comment.block.sql
--                 ^^^ meta.other-name.sql constant.other.placeholder.test

-- CREATE SCHEMA <placeholder>;
CREATE SCHEMA {t};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--               ^ - meta.statement - meta.schema
--            ^^^ entity.name.struct.database.sql constant.other.placeholder.test

-- CREATE SCHEMA <placeholder>; (comment before the name)
CREATE SCHEMA /* c */ {t};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                       ^ - meta.statement - meta.schema
--            ^^^^^^^ comment.block.sql
--                    ^^^ entity.name.struct.database.sql constant.other.placeholder.test

-- CREATE DATABASE <placeholder>;
CREATE DATABASE {t};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                 ^ - meta.statement - meta.schema
--              ^^^ entity.name.struct.database.sql constant.other.placeholder.test

-- CREATE DATABASE <placeholder>; (comment before the name)
CREATE DATABASE /* c */ {t};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                         ^ - meta.statement - meta.schema
--              ^^^^^^^ comment.block.sql
--                      ^^^ entity.name.struct.database.sql constant.other.placeholder.test

-- ALTER DATABASE <placeholder> SET x = 1;
ALTER DATABASE {t} SET x = 1;
-- <- meta.statement.alter.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                          ^ - meta.statement - meta.schema
--             ^^^ meta.database-name.sql constant.other.placeholder.test

-- ALTER DATABASE <placeholder> SET x = 1; (comment before the name)
ALTER DATABASE /* c */ {t} SET x = 1;
-- <- meta.statement.alter.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                  ^ - meta.statement - meta.schema
--             ^^^^^^^ comment.block.sql
--                     ^^^ meta.database-name.sql constant.other.placeholder.test

-- USE <placeholder>;
USE {t};
-- <- meta.statement.use.sql
--^^^^^ meta.statement.use.sql
--     ^ - meta.statement
--  ^^^ meta.database-name.sql constant.other.placeholder.test

-- USE <placeholder>; (comment before the name)
USE /* c */ {t};
-- <- meta.statement.use.sql
--^^^^^^^^^^^^^ meta.statement.use.sql
--             ^ - meta.statement
--  ^^^^^^^ comment.block.sql
--          ^^^ meta.database-name.sql constant.other.placeholder.test

-- CREATE INDEX <placeholder> ON t (a);
CREATE INDEX {t} ON t (a);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                    ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                       ^ - meta.statement - meta.index - meta.group
--           ^^^ entity.name.struct.index.sql constant.other.placeholder.test

-- CREATE INDEX <placeholder> ON t (a); (comment before the name)
CREATE INDEX /* c */ {t} ON t (a);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                            ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                               ^ - meta.statement - meta.index - meta.group
--           ^^^^^^^ comment.block.sql
--                   ^^^ entity.name.struct.index.sql constant.other.placeholder.test

-- DROP INDEX <placeholder>;
DROP INDEX {t};
-- <- meta.statement.drop.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--            ^ - meta.statement - meta.index
--         ^^^ meta.index-name.sql constant.other.placeholder.test

-- DROP INDEX <placeholder>; (comment before the name)
DROP INDEX /* c */ {t};
-- <- meta.statement.drop.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                    ^ - meta.statement - meta.index
--         ^^^^^^^ comment.block.sql
--                 ^^^ meta.index-name.sql constant.other.placeholder.test

-- GRANT SELECT ON <placeholder> TO u;
GRANT SELECT ON {t} TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                      ^ - meta.statement
--              ^^^ meta.table-name.sql constant.other.placeholder.test

-- GRANT SELECT ON <placeholder> TO u; (comment before the name)
GRANT SELECT ON /* c */ {t} TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                              ^ - meta.statement
--              ^^^^^^^ comment.block.sql
--                      ^^^ meta.table-name.sql constant.other.placeholder.test

-- GRANT SELECT ON t TO <placeholder>;
GRANT SELECT ON t TO {t};
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                      ^ - meta.statement
--                   ^^^ meta.role-name.sql constant.other.placeholder.test

-- GRANT SELECT ON t TO <placeholder>; (comment before the name)
GRANT SELECT ON t TO /* c */ {t};
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                              ^ - meta.statement
--                   ^^^^^^^ comment.block.sql
--                           ^^^ meta.role-name.sql constant.other.placeholder.test

-- ALTER ROLE <placeholder> RENAME TO y;
ALTER ROLE {t} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--             ^^^^^^^^^^^^ - meta.statement - meta.role
--         ^^^ meta.role-name.sql constant.other.placeholder.test

-- ALTER ROLE <placeholder> RENAME TO y; (comment before the name)
ALTER ROLE /* c */ {t} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                     ^^^^^^^^^^^^ - meta.statement - meta.role
--         ^^^^^^^ comment.block.sql
--                 ^^^ meta.role-name.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>; (words on several lines)
DROP
VIEW
/* c */
-- <- meta.statement.drop.sql meta.view.sql
--^^^^^ meta.statement.drop.sql meta.view.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.view.sql meta.other-name.sql constant.other.placeholder.test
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
-- <- meta.statement.drop.sql meta.trigger.sql meta.other-name.sql constant.other.placeholder.test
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
-- <- meta.statement.drop.sql meta.type.sql meta.other-name.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.type.sql
-- ^ - meta.statement - meta.type

-- DROP SEQUENCE <placeholder>; (words on several lines)
DROP
SEQUENCE
/* c */
-- <- meta.statement.drop.sql meta.sequence.sql
--^^^^^ meta.statement.drop.sql meta.sequence.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.sequence.sql meta.other-name.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.sequence.sql
-- ^ - meta.statement - meta.sequence

-- ALTER VIEW <placeholder> AS SELECT 1; (words on several lines)
ALTER
VIEW
/* c */
-- <- meta.statement.alter.sql meta.view.sql
--^^^^^ meta.statement.alter.sql meta.view.sql
-- ^^^^ comment.block.sql
{t} AS SELECT 1;
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql constant.other.placeholder.test - meta.statement.select
--^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--     ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--             ^ - meta.statement - meta.view

-- CREATE SCHEMA <placeholder>; (words on several lines)
CREATE
SCHEMA
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql constant.other.placeholder.test
--^ meta.statement.create.sql meta.schema.sql
-- ^ - meta.statement - meta.schema

-- CREATE DATABASE <placeholder>; (words on several lines)
CREATE
DATABASE
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql constant.other.placeholder.test
--^ meta.statement.create.sql meta.schema.sql
-- ^ - meta.statement - meta.schema

-- ALTER DATABASE <placeholder> SET x = 1; (words on several lines)
ALTER
DATABASE
/* c */
-- <- meta.statement.alter.sql meta.schema.sql
--^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^^^ comment.block.sql
{t} SET x = 1;
-- <- meta.statement.alter.sql meta.schema.sql meta.database-name.sql constant.other.placeholder.test
--^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--           ^ - meta.statement - meta.schema

-- USE <placeholder>; (words on several lines)
USE
/* c */
-- <- meta.statement.use.sql
--^^^^^ meta.statement.use.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.use.sql meta.database-name.sql constant.other.placeholder.test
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
-- <- meta.statement.create.sql meta.index.sql entity.name.struct.index.sql constant.other.placeholder.test - meta.group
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
-- <- meta.statement.drop.sql meta.index.sql meta.index-name.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.index.sql
-- ^ - meta.statement - meta.index

-- GRANT SELECT ON <placeholder> TO u; (words on several lines)
GRANT
SELECT
ON
/* c */
-- <- meta.statement.grant.sql
--^^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{t} TO u;
-- <- meta.statement.grant.sql meta.table-name.sql constant.other.placeholder.test
--^^^^^^ meta.statement.grant.sql
--      ^ - meta.statement

-- GRANT SELECT ON t TO <placeholder>; (words on several lines)
GRANT
SELECT
ON
t
TO
/* c */
-- <- meta.statement.grant.sql
--^^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.grant.sql meta.role-name.sql constant.other.placeholder.test
--^ meta.statement.grant.sql
-- ^ - meta.statement

-- ALTER ROLE <placeholder> RENAME TO y; (words on several lines)
ALTER
ROLE
/* c */
-- <- meta.statement.alter.sql meta.role.sql
--^^^^^ meta.statement.alter.sql meta.role.sql
-- ^^^^ comment.block.sql
{t} RENAME TO y;
-- <- meta.statement.alter.sql meta.role.sql meta.role-name.sql constant.other.placeholder.test
--^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^^^^^ - meta.statement - meta.role

-- LIKE and PATINDEX patterns with placeholders
SELECT PATINDEX('%{a}%', x) FROM t WHERE y LIKE '{b}%';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call - meta.string
--     ^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.string
--             ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--              ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.like.sql
--                     ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                         ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group - meta.string
--                                              ^^^^^^ meta.statement.select.sql meta.string.like.sql - meta.function-call - meta.group
--                                                    ^ - meta.statement
--                ^^^ constant.other.placeholder.test
--                                               ^^^ constant.other.placeholder.test

-- <regular expression function> with placeholders and comment markers
SELECT REGEXP_LIKE(a, '{x}({y}[{z}])', '{f}') FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call - meta.string
--     ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.string
--                ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group.regexp - meta.string
--                    ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql - meta.group.regexp
--                        ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                            ^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql meta.group.regexp.sql meta.set.regexp.sql
--                                 ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                                  ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql - meta.group.regexp
--                                   ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group.regexp - meta.string
--                                     ^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql - meta.group.regexp
--                                          ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group.regexp - meta.string
--                                           ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group - meta.string
--                                                  ^ - meta.statement
--                     ^^^ constant.other.placeholder.test
--                         ^^^ constant.other.placeholder.test
--                             ^^^ constant.other.placeholder.test
--                                      ^^^ constant.other.placeholder.test
SELECT REGEXP_LIKE(a, '--(--[--])', '--') FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call - meta.string
--     ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.string
--                ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group.regexp - meta.string
--                    ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql - meta.group.regexp
--                       ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                          ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql meta.group.regexp.sql meta.set.regexp.sql
--                              ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                               ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql - meta.group.regexp
--                                ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group.regexp - meta.string
--                                  ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql - meta.group.regexp
--                                      ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group.regexp - meta.string
--                                       ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group - meta.string
--                                              ^ - meta.statement
--                    ^^^^^^^^^^^^ - comment
--                                  ^^^^ - comment

-- placeholders in <predicate source declaration>s of an <event session>
CREATE EVENT SESSION s ON SERVER ADD EVENT a.b (WHERE sqlserver.{p} = 1 AND p.x_%s = 2);
-- <- meta.statement.create.sql - meta.event-session
--^^^^^ meta.statement.create.sql - meta.event-session
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event-session.sql - meta.group
--                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event-session.sql meta.group.sql
--                                                                                     ^ - meta.statement - meta.event-session - meta.group
--                                                    ^^^^^^^^^ variable.namespace.sql
--                                                              ^^^ meta.other-name.sql constant.other.placeholder.test
--                                                                            ^^^^ meta.other-name.sql - meta.column-name
--                                                                                     ^ punctuation.terminator.statement.sql

-- outputs as <partition column name>s
ALTER TABLE t DROP CONSTRAINT c WITH (MOVE TO ps ({col}));
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                                   ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                               ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.group.sql
--                                                      ^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                       ^ - meta.statement - meta.table - meta.group
--                                                ^^^^^ meta.column-name.sql

-- outputs as XML namespace prefixes
WITH XMLNAMESPACES ('u' AS {n}) SELECT 1;
-- <- meta.statement.with.sql - meta.group
--^^^^^^^^^^^^^^^^^ meta.statement.with.sql - meta.group
--                 ^ meta.statement.with.sql meta.group.sql - meta.string
--                  ^^^ meta.statement.with.sql meta.group.sql meta.string.sql
--                     ^^^^^^^^ meta.statement.with.sql meta.group.sql - meta.string
--                             ^ meta.statement.with.sql - meta.group - meta.statement.select
--                              ^^^^^^^^ meta.statement.select.sql - meta.statement.with
--                                      ^ - meta.statement
--                         ^^^ entity.name.namespace.tsql

-- outputs as DBCC commands
DBCC {cmd} (t);
-- <- meta.statement.dbcc.sql - meta.function-call.identifier
--^^^ meta.statement.dbcc.sql - meta.function-call.identifier
--   ^^^^^^ meta.statement.dbcc.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--         ^^^ meta.statement.dbcc.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--            ^ - meta.statement - meta.group - meta.function-call.arguments
--   ^^^^^ support.function.dbcc.tsql
--         ^ punctuation.section.arguments.begin.sql

-- outputs as names in <broker priority> criteria
CREATE BROKER PRIORITY p FOR CONVERSATION SET (CONTRACT_NAME = {c});
-- <- meta.statement.create.sql - meta.broker-priority
--^^^^^ meta.statement.create.sql - meta.broker-priority
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.broker-priority.sql - meta.group
--                                            ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.broker-priority.sql meta.group.sql
--                                                                 ^ - meta.statement - meta.broker-priority - meta.group
--                                                             ^^^ meta.other-name.sql
