-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Placeholders in MySQL.sublime-syntax"

-- FROM <placeholder>
SELECT a FROM {t};
-- <- meta.statement.select.sql - meta.braces
-- ^^^^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--               ^ - meta.statement
--            ^^^ meta.table-name.sql constant.other.placeholder.test

-- FROM <placeholder>.<placeholder> JOIN <placeholder>
SELECT a FROM {db}.{t} JOIN {u} ON 1;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                  ^ - meta.statement
--            ^^^^ meta.table-name.sql constant.other.placeholder.test
--                 ^^^ meta.table-name.sql constant.other.placeholder.test
--                          ^^^ meta.table-name.sql constant.other.placeholder.test

-- UPDATE <placeholder>
UPDATE {t} SET a = 1;
-- <- meta.statement.update.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                  ^ - meta.statement
--     ^^^ meta.table-name.sql constant.other.placeholder.test

-- DELETE FROM <placeholder>
DELETE FROM {t};
-- <- meta.statement.delete.sql
-- ^^^^^^^^^^^^ meta.statement.delete.sql
--             ^ - meta.statement
--          ^^^ meta.table-name.sql constant.other.placeholder.test

-- INSERT INTO <placeholder>
INSERT INTO {t} VALUES (1);
-- <- meta.statement.insert.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                     ^^^ meta.statement.insert.sql meta.group.sql
--                        ^ - meta.statement - meta.group
--          ^^^ meta.table-name.sql constant.other.placeholder.test

-- DROP TABLE <placeholder>
DROP TABLE {t};
-- <- meta.statement.drop.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--            ^ - meta.statement - meta.table
--         ^^^ meta.table-name.sql constant.other.placeholder.test

-- DROP TABLE IF EXISTS <placeholder>
DROP TABLE IF EXISTS {t};
-- <- meta.statement.drop.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                      ^ - meta.statement - meta.table
--                   ^^^ meta.table-name.sql constant.other.placeholder.test

-- CREATE TABLE <placeholder>
CREATE TABLE {t} (a int);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--               ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                      ^ - meta.statement - meta.table - meta.group
--           ^^^ entity.name.struct.table.sql constant.other.placeholder.test

-- CREATE TABLE IF NOT EXISTS <placeholder>_suffix
CREATE TABLE IF NOT EXISTS {p}_items (a int);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                          ^ - meta.statement - meta.table - meta.group
--                         ^^^ entity.name.struct.table.sql constant.other.placeholder.test
--                            ^^^^^^ entity.name.struct.table.sql

-- placeholders inside names
SELECT x.{b}, col_{n} FROM db_{env}.t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                   ^ - meta.statement
--       ^^^ meta.column-name.sql constant.other.placeholder.test
--                ^^^ meta.column-name.sql constant.other.placeholder.test
--                            ^^^^^ meta.table-name.sql constant.other.placeholder.test

-- placeholders as qualifiers of columns (their end is unknown to the lookahead for dots)
UPDATE t SET {t}.a = 1, x_{t}.b = 2;
-- <- meta.statement.update.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                 ^ - meta.statement
--           ^^^ constant.other.placeholder.test
--              ^ punctuation.accessor.dot.sql - meta.column-name - meta.table-name - meta.database-name
--               ^ meta.column-name.sql - meta.table-name - meta.database-name
--                 ^ keyword.operator.assignment.sql
--                        ^^^ constant.other.placeholder.test
--                           ^ punctuation.accessor.dot.sql - meta.column-name - meta.table-name - meta.database-name
--                            ^ meta.column-name.sql - meta.table-name - meta.database-name
--                              ^ keyword.operator.assignment.sql

-- placeholders as qualifiers of objects (their end is unknown to the lookahead for dots)
SELECT a FROM x_{s}.t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--              ^^^ constant.other.placeholder.test
--                 ^ punctuation.accessor.dot.sql
--                  ^ meta.table-name.sql - meta.database-name
DROP EVENT {s}.e;
-- <- meta.statement.drop.sql - meta.event
-- ^^ meta.statement.drop.sql - meta.event
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.event.sql
--              ^ - meta.statement - meta.event
--         ^^^ constant.other.placeholder.test
--            ^ punctuation.accessor.dot.sql
--             ^ meta.event-name.sql - meta.database-name
CREATE EVENT {s}.e ON SCHEDULE AT now() DO DELETE FROM t;
-- <- meta.statement.create.sql - meta.event
-- ^^^^ meta.statement.create.sql - meta.event
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql - meta.function-call
--                                ^^^ meta.statement.create.sql meta.event.sql meta.function-call.identifier.sql - meta.group
--                                   ^^ meta.statement.create.sql meta.event.sql meta.function-call.arguments.sql meta.group.sql
--                                     ^^^^ meta.statement.create.sql meta.event.sql - meta.function-call - meta.group - meta.statement.delete
--                                         ^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql meta.statement.delete.sql
--                                                      ^ - meta.statement - meta.event
--           ^^^ constant.other.placeholder.test
--              ^ punctuation.accessor.dot.sql
--               ^ entity.name.event.sql - meta.database-name

-- suffix of a placeholder ending in a word character
SELECT %s_total FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                    ^ - meta.statement
--     ^^ constant.other.placeholder.test
--       ^^^^^^ meta.column-name.sql

-- a placeholder as value stays no name
SELECT a FROM t WHERE b = {v};
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--                        ^^^ constant.other.placeholder.test - meta.column-name - meta.table-name

-- <like predicate> with placeholders in a double quoted <pattern>
SELECT a FROM t WHERE b LIKE "%s{v}%";
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                   ^ - meta.statement - meta.string
--                           ^ string.quoted.double.sql punctuation.definition.string.begin.sql
--                            ^^^^^ constant.other.placeholder.test - constant.other.wildcard
--                                 ^ string.quoted.double.sql constant.other.wildcard.percent.sql
--                                  ^ string.quoted.double.sql punctuation.definition.string.end.sql
--                                   ^ punctuation.terminator.statement.sql

-- DELETE <placeholder> (without FROM)
DELETE {t};
-- <- meta.statement.delete.sql
-- ^^^^^^^ meta.statement.delete.sql
--        ^ - meta.statement
--     ^^^ meta.table-name.sql constant.other.placeholder.test

-- comments before FROM and the target of DELETE
DELETE /* c */ FROM /* d */ {t};
-- <- meta.statement.delete.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                             ^ - meta.statement
--     ^^^^^^^ comment.block.sql
--             ^^^^ keyword.other.sql
--                  ^^^^^^^ comment.block.sql
--                          ^^^ meta.table-name.sql constant.other.placeholder.test

-- comment before the target of DELETE (without FROM)
DELETE /* c */ {t};
-- <- meta.statement.delete.sql
-- ^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                ^ - meta.statement
--     ^^^^^^^ comment.block.sql
--             ^^^ meta.table-name.sql constant.other.placeholder.test

-- comments on their own lines of DELETE
DELETE
/* c */
-- <- meta.statement.delete.sql
-- ^^^^ meta.statement.delete.sql
-- ^^^^ comment.block.sql
FROM
-- <- meta.statement.delete.sql keyword.other.sql
-- ^ meta.statement.delete.sql
/* d */
-- <- meta.statement.delete.sql
-- ^^^^ meta.statement.delete.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.delete.sql meta.table-name.sql constant.other.placeholder.test
-- ^ - meta.statement

-- comments on their own lines of UPDATE
UPDATE
/* c */
-- <- meta.statement.update.sql
-- ^^^^ meta.statement.update.sql
-- ^^^^ comment.block.sql
{t} SET a = 1;
-- <- meta.statement.update.sql meta.table-name.sql constant.other.placeholder.test
-- ^^^^^^^^^^ meta.statement.update.sql
--           ^ - meta.statement

-- comments on their own lines around IF EXISTS
DROP TABLE
/* c */
-- <- meta.statement.drop.sql meta.table.sql
-- ^^^^ meta.statement.drop.sql meta.table.sql
-- ^^^^ comment.block.sql
IF EXISTS
-- <- meta.statement.drop.sql meta.table.sql keyword.control.conditional.if.sql
-- ^^^^^^ meta.statement.drop.sql meta.table.sql
/* d */
-- <- meta.statement.drop.sql meta.table.sql
-- ^^^^ meta.statement.drop.sql meta.table.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.table.sql meta.table-name.sql constant.other.placeholder.test
-- ^ - meta.statement - meta.table

-- comment before the modifiers of DELETE
DELETE /* c */ QUICK FROM {t};
-- <- meta.statement.delete.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                           ^ - meta.statement
--     ^^^^^^^ comment.block.sql
--             ^^^^^ storage.modifier.mysql
--                        ^^^ meta.table-name.sql constant.other.placeholder.test

-- comment before the modifiers of UPDATE
UPDATE /* c */ IGNORE {t} SET a = 1;
-- <- meta.statement.update.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                 ^ - meta.statement
--     ^^^^^^^ comment.block.sql
--             ^^^^^^ storage.modifier.mysql
--                    ^^^ meta.table-name.sql constant.other.placeholder.test

-- ALTER TABLE <placeholder>
ALTER TABLE {t} ADD c int;
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                       ^ - meta.statement - meta.table
--          ^^^ meta.table-name.sql constant.other.placeholder.test

-- INSERT <placeholder> (without INTO)
INSERT {t} VALUES (1);
-- <- meta.statement.insert.sql - meta.group
-- ^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                ^^^ meta.statement.insert.sql meta.group.sql
--                   ^ - meta.statement - meta.group
--     ^^^ meta.table-name.sql constant.other.placeholder.test

-- comment before the modifiers of INSERT
INSERT /* c */ IGNORE {t} VALUES (1);
-- <- meta.statement.insert.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                               ^^^ meta.statement.insert.sql meta.group.sql
--                                  ^ - meta.statement - meta.group
--     ^^^^^^^ comment.block.sql
--             ^^^^^^ storage.modifier.mysql
--                    ^^^ meta.table-name.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>;
DROP VIEW {t};
-- <- meta.statement.drop.sql - meta.view
-- ^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^ meta.statement.drop.sql meta.view.sql
--           ^ - meta.statement - meta.view
--        ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>; (comment before the name)
DROP VIEW /* c */ {t};
-- <- meta.statement.drop.sql - meta.view
-- ^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--                   ^ - meta.statement - meta.view
--        ^^^^^^^ comment.block.sql
--                ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP TRIGGER <placeholder>;
DROP TRIGGER {t};
-- <- meta.statement.drop.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--              ^ - meta.statement - meta.trigger
--           ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP TRIGGER <placeholder>; (comment before the name)
DROP TRIGGER /* c */ {t};
-- <- meta.statement.drop.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                      ^ - meta.statement - meta.trigger
--           ^^^^^^^ comment.block.sql
--                   ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP SEQUENCE <placeholder>;
DROP SEQUENCE {t};
-- <- meta.statement.drop.sql - meta.sequence
-- ^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--               ^ - meta.statement - meta.sequence
--            ^^^ meta.other-name.sql constant.other.placeholder.test

-- DROP SEQUENCE <placeholder>; (comment before the name)
DROP SEQUENCE /* c */ {t};
-- <- meta.statement.drop.sql - meta.sequence
-- ^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--                       ^ - meta.statement - meta.sequence
--            ^^^^^^^ comment.block.sql
--                    ^^^ meta.other-name.sql constant.other.placeholder.test

-- ALTER VIEW <placeholder> AS SELECT 1;
ALTER VIEW {t} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
-- ^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                        ^ - meta.statement - meta.view
--         ^^^ meta.other-name.sql constant.other.placeholder.test

-- ALTER VIEW <placeholder> AS SELECT 1; (comment before the name)
ALTER VIEW /* c */ {t} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
-- ^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                        ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                ^ - meta.statement - meta.view
--         ^^^^^^^ comment.block.sql
--                 ^^^ meta.other-name.sql constant.other.placeholder.test

-- CREATE SCHEMA <placeholder>;
CREATE SCHEMA {t};
-- <- meta.statement.create.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--               ^ - meta.statement - meta.schema
--            ^^^ entity.name.struct.database.sql constant.other.placeholder.test

-- CREATE SCHEMA <placeholder>; (comment before the name)
CREATE SCHEMA /* c */ {t};
-- <- meta.statement.create.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                       ^ - meta.statement - meta.schema
--            ^^^^^^^ comment.block.sql
--                    ^^^ entity.name.struct.database.sql constant.other.placeholder.test

-- CREATE DATABASE <placeholder>;
CREATE DATABASE {t};
-- <- meta.statement.create.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                 ^ - meta.statement - meta.schema
--              ^^^ entity.name.struct.database.sql constant.other.placeholder.test

-- CREATE DATABASE <placeholder>; (comment before the name)
CREATE DATABASE /* c */ {t};
-- <- meta.statement.create.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                         ^ - meta.statement - meta.schema
--              ^^^^^^^ comment.block.sql
--                      ^^^ entity.name.struct.database.sql constant.other.placeholder.test

-- ALTER DATABASE <placeholder> SET x = 1;
ALTER DATABASE {t} SET x = 1;
-- <- meta.statement.alter.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                          ^ - meta.statement - meta.schema
--             ^^^ meta.database-name.sql constant.other.placeholder.test

-- ALTER DATABASE <placeholder> SET x = 1; (comment before the name)
ALTER DATABASE /* c */ {t} SET x = 1;
-- <- meta.statement.alter.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                  ^ - meta.statement - meta.schema
--             ^^^^^^^ comment.block.sql
--                     ^^^ meta.database-name.sql constant.other.placeholder.test

-- USE <placeholder>;
USE {t};
-- <- meta.statement.use.sql
-- ^^^^ meta.statement.use.sql
--     ^ - meta.statement
--  ^^^ meta.database-name.sql constant.other.placeholder.test

-- USE <placeholder>; (comment before the name)
USE /* c */ {t};
-- <- meta.statement.use.sql
-- ^^^^^^^^^^^^ meta.statement.use.sql
--             ^ - meta.statement
--  ^^^^^^^ comment.block.sql
--          ^^^ meta.database-name.sql constant.other.placeholder.test

-- CREATE INDEX <placeholder> ON t (a);
CREATE INDEX {t} ON t (a);
-- <- meta.statement.create.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                    ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                       ^ - meta.statement - meta.index - meta.group
--           ^^^ entity.name.struct.index.sql constant.other.placeholder.test

-- CREATE INDEX <placeholder> ON t (a); (comment before the name)
CREATE INDEX /* c */ {t} ON t (a);
-- <- meta.statement.create.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                            ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                               ^ - meta.statement - meta.index - meta.group
--           ^^^^^^^ comment.block.sql
--                   ^^^ entity.name.struct.index.sql constant.other.placeholder.test

-- DROP INDEX <placeholder>;
DROP INDEX {t};
-- <- meta.statement.drop.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--            ^ - meta.statement - meta.index
--         ^^^ meta.index-name.sql constant.other.placeholder.test

-- DROP INDEX <placeholder>; (comment before the name)
DROP INDEX /* c */ {t};
-- <- meta.statement.drop.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                    ^ - meta.statement - meta.index
--         ^^^^^^^ comment.block.sql
--                 ^^^ meta.index-name.sql constant.other.placeholder.test

-- GRANT SELECT ON <placeholder> TO u;
GRANT SELECT ON {t} TO u;
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                      ^ - meta.statement
--              ^^^ meta.table-name.sql constant.other.placeholder.test

-- GRANT SELECT ON <placeholder> TO u; (comment before the name)
GRANT SELECT ON /* c */ {t} TO u;
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                              ^ - meta.statement
--              ^^^^^^^ comment.block.sql
--                      ^^^ meta.table-name.sql constant.other.placeholder.test

-- GRANT SELECT ON t TO <placeholder>;
GRANT SELECT ON t TO {t};
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                      ^ - meta.statement
--                   ^^^ meta.role-name.sql constant.other.placeholder.test

-- GRANT SELECT ON t TO <placeholder>; (comment before the name)
GRANT SELECT ON t TO /* c */ {t};
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                              ^ - meta.statement
--                   ^^^^^^^ comment.block.sql
--                           ^^^ meta.role-name.sql constant.other.placeholder.test

-- ALTER USER <placeholder> IDENTIFIED BY 'x';
ALTER USER {t} IDENTIFIED BY 'x';
-- <- meta.statement.alter.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.string
--                           ^^^ meta.statement.alter.sql meta.role.sql meta.string.sql
--                              ^ - meta.statement - meta.role - meta.string
--         ^^^ meta.role-name.sql constant.other.placeholder.test
--             ^^^^^^^^^^ keyword.other.sql

-- SET ROLE <placeholder>;
SET ROLE {t};
-- <- meta.statement.set.sql
-- ^^^^^^^^^ meta.statement.set.sql
--          ^ - meta.statement
--       ^^^ meta.role-name.sql constant.other.placeholder.test

-- SET ROLE <placeholder>; (comment before the name)
SET ROLE /* c */ {t};
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                  ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^ meta.role-name.sql constant.other.placeholder.test

-- DESCRIBE <placeholder>;
DESCRIBE {t};
-- <- meta.statement.explain.sql
-- ^^^^^^^^^ meta.statement.explain.sql
--          ^ - meta.statement
--       ^^^ meta.table-name.sql constant.other.placeholder.test

-- DESCRIBE <placeholder>; (comment before the name)
DESCRIBE /* c */ {t};
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.explain.sql
--                  ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^ meta.table-name.sql constant.other.placeholder.test

-- LOCK TABLE <placeholder>;
LOCK TABLE {t};
-- <- meta.statement.lock.sql
-- ^^^^^^^^^^^ meta.statement.lock.sql
--            ^ - meta.statement
--         ^^^ meta.table-name.sql constant.other.placeholder.test

-- LOCK TABLE <placeholder>; (comment before the name)
LOCK TABLE /* c */ {t};
-- <- meta.statement.lock.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                    ^ - meta.statement
--         ^^^^^^^ comment.block.sql
--                 ^^^ meta.table-name.sql constant.other.placeholder.test

-- CALL <placeholder>(1);
CALL {t}(1);
-- <- meta.statement.call.sql - meta.function-call
-- ^^ meta.statement.call.sql - meta.function-call
--   ^^^ meta.statement.call.sql meta.function-call.identifier.sql - meta.group
--      ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql
--         ^ - meta.statement - meta.function-call - meta.group
--   ^^^ support.function.sql constant.other.placeholder.test

-- CALL <placeholder>(1); (comment before the name)
CALL /* c */ {t}(1);
-- <- meta.statement.call.sql - meta.function-call
-- ^^^^^^^^^^ meta.statement.call.sql - meta.function-call
--           ^^^ meta.statement.call.sql meta.function-call.identifier.sql - meta.group
--              ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql
--                 ^ - meta.statement - meta.function-call - meta.group
--   ^^^^^^^ comment.block.sql
--           ^^^ support.function.sql constant.other.placeholder.test

-- DROP VIEW <placeholder>; (words on several lines)
DROP
VIEW
/* c */
-- <- meta.statement.drop.sql meta.view.sql
-- ^^^^ meta.statement.drop.sql meta.view.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.view.sql meta.other-name.sql constant.other.placeholder.test
-- ^ - meta.statement - meta.view

-- DROP TRIGGER <placeholder>; (words on several lines)
DROP
TRIGGER
/* c */
-- <- meta.statement.drop.sql meta.trigger.sql
-- ^^^^ meta.statement.drop.sql meta.trigger.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.trigger.sql meta.other-name.sql constant.other.placeholder.test
-- ^ - meta.statement - meta.trigger

-- DROP SEQUENCE <placeholder>; (words on several lines)
DROP
SEQUENCE
/* c */
-- <- meta.statement.drop.sql meta.sequence.sql
-- ^^^^ meta.statement.drop.sql meta.sequence.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.sequence.sql meta.other-name.sql constant.other.placeholder.test
-- ^ - meta.statement - meta.sequence

-- ALTER VIEW <placeholder> AS SELECT 1; (words on several lines)
ALTER
VIEW
/* c */
-- <- meta.statement.alter.sql meta.view.sql
-- ^^^^ meta.statement.alter.sql meta.view.sql
-- ^^^^ comment.block.sql
{t} AS SELECT 1;
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql constant.other.placeholder.test - meta.statement.select
-- ^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--     ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--             ^ - meta.statement - meta.view

-- CREATE SCHEMA <placeholder>; (words on several lines)
CREATE
SCHEMA
/* c */
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql constant.other.placeholder.test
-- ^ - meta.statement - meta.schema

-- CREATE DATABASE <placeholder>; (words on several lines)
CREATE
DATABASE
/* c */
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql constant.other.placeholder.test
-- ^ - meta.statement - meta.schema

-- ALTER DATABASE <placeholder> SET x = 1; (words on several lines)
ALTER
DATABASE
/* c */
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^^^ comment.block.sql
{t} SET x = 1;
-- <- meta.statement.alter.sql meta.schema.sql meta.database-name.sql constant.other.placeholder.test
-- ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--           ^ - meta.statement - meta.schema

-- USE <placeholder>; (words on several lines)
USE
/* c */
-- <- meta.statement.use.sql
-- ^^^^ meta.statement.use.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.use.sql meta.database-name.sql constant.other.placeholder.test
-- ^ - meta.statement

-- CREATE INDEX <placeholder> ON t (a); (words on several lines)
CREATE
INDEX
/* c */
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^ meta.statement.create.sql meta.index.sql
-- ^^^^ comment.block.sql
{t} ON t (a);
-- <- meta.statement.create.sql meta.index.sql entity.name.struct.index.sql constant.other.placeholder.test - meta.group
-- ^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--       ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--          ^ - meta.statement - meta.index - meta.group

-- DROP INDEX <placeholder>; (words on several lines)
DROP
INDEX
/* c */
-- <- meta.statement.drop.sql meta.index.sql
-- ^^^^ meta.statement.drop.sql meta.index.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.index.sql meta.index-name.sql constant.other.placeholder.test
-- ^ - meta.statement - meta.index

-- GRANT SELECT ON <placeholder> TO u; (words on several lines)
GRANT
SELECT
ON
/* c */
-- <- meta.statement.grant.sql
-- ^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{t} TO u;
-- <- meta.statement.grant.sql meta.table-name.sql constant.other.placeholder.test
-- ^^^^^ meta.statement.grant.sql
--      ^ - meta.statement

-- GRANT SELECT ON t TO <placeholder>; (words on several lines)
GRANT
SELECT
ON
t
TO
/* c */
-- <- meta.statement.grant.sql
-- ^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.grant.sql meta.role-name.sql constant.other.placeholder.test
-- ^ - meta.statement

-- SET ROLE <placeholder>; (words on several lines)
SET
ROLE
/* c */
-- <- meta.statement.set.sql
-- ^^^^ meta.statement.set.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.set.sql meta.role-name.sql constant.other.placeholder.test
-- ^ - meta.statement

-- DESCRIBE <placeholder>; (words on several lines)
DESCRIBE
/* c */
-- <- meta.statement.explain.sql
-- ^^^^ meta.statement.explain.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.explain.sql meta.table-name.sql constant.other.placeholder.test
-- ^ - meta.statement

-- LOCK TABLE <placeholder>; (words on several lines)
LOCK
TABLE
/* c */
-- <- meta.statement.lock.sql
-- ^^^^ meta.statement.lock.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.lock.sql meta.table-name.sql constant.other.placeholder.test
-- ^ - meta.statement

-- CALL <placeholder>(1); (words on several lines)
CALL
/* c */
-- <- meta.statement.call.sql
-- ^^^^ meta.statement.call.sql
-- ^^^^ comment.block.sql
{t}(1);
-- <- meta.statement.call.sql meta.function-call.identifier.sql support.function.sql constant.other.placeholder.test - meta.group
-- ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql
--    ^ - meta.statement - meta.function-call - meta.group

-- LOCK TABLES <placeholder> (comment before TABLES)
LOCK /* c */ TABLES {t} READ;
-- <- meta.statement.lock.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                          ^ - meta.statement
--           ^^^^^^ keyword.other.noun.sql
--                  ^^^ meta.table-name.sql constant.other.placeholder.test

-- LOCK TABLES <placeholder> (words on several lines)
LOCK
/* c */
TABLES
-- <- meta.statement.lock.sql keyword.other.noun.sql
-- ^^^ meta.statement.lock.sql
{t} READ;
-- <- meta.statement.lock.sql meta.table-name.sql constant.other.placeholder.test
-- ^^^^^ meta.statement.lock.sql
--      ^ - meta.statement

-- <regexp predicate> with placeholders in the pattern and its groups and sets
SELECT a REGEXP '{x}({y}|[{z}](--))', b RLIKE "{v}({w}[{u}](--))" FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group.regexp
-- ^^^^^^^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--              ^^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                  ^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                       ^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql meta.set.regexp.sql - meta.group.regexp meta.group.regexp
--                            ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                                ^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.group.regexp meta.group.regexp
--                                 ^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                                  ^^^^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                                            ^^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                                                ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                                                    ^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql meta.set.regexp.sql - meta.group.regexp meta.group.regexp
--                                                         ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                                                             ^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.group.regexp meta.group.regexp
--                                                              ^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                                                               ^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                                                                      ^ - meta.statement
--              ^^^^^^^^^^^^^^^^^^^^ - comment
--               ^^^ constant.other.placeholder.test
--                   ^^^ constant.other.placeholder.test
--                        ^^^ constant.other.placeholder.test
--                                            ^^^^^^^^^^^^^^^^^^^ - comment
--                                             ^^^ constant.other.placeholder.test
--                                                 ^^^ constant.other.placeholder.test
--                                                     ^^^ constant.other.placeholder.test

-- <match type> with placeholders
SELECT REGEXP_LIKE(a, 'x', '{f}'), REGEXP_LIKE(a, 'y', "{g}") FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
-- ^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                    ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql
--                       ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                         ^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                              ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                               ^^ meta.statement.select.sql - meta.function-call - meta.group
--                                 ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                            ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.regexp.sql
--                                                   ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                     ^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                                          ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                           ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                  ^ - meta.statement
--                          ^^^ constant.other.placeholder.test
--                                                      ^^^ constant.other.placeholder.test

-- wildcard names and patterns with placeholders
GRANT SELECT ON `db_{x}`.* TO '{u}'@'%{h}', "{v}"@"{i}", `{w}`@`{j}`;
-- <- meta.statement.grant.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                                  ^ - meta.statement
--                  ^^^ constant.other.placeholder.test
--                             ^^^ constant.other.placeholder.test
--                                    ^^^ constant.other.placeholder.test
--                                           ^^^ constant.other.placeholder.test
--                                                 ^^^ constant.other.placeholder.test
--                                                        ^^^ constant.other.placeholder.test
--                                                              ^^^ constant.other.placeholder.test
CHANGE REPLICATION FILTER REPLICATE_WILD_DO_TABLE = ('{d}%', "{e}");
-- <- meta.statement.change.sql keyword.other.verb.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.change.sql - meta.group
--                                                  ^ meta.statement.change.sql meta.group.sql - meta.string
--                                                   ^^^^^^ meta.statement.change.sql meta.group.sql meta.string.like.sql
--                                                         ^^ meta.statement.change.sql meta.group.sql - meta.string
--                                                           ^^^^^ meta.statement.change.sql meta.group.sql meta.string.like.sql
--                                                                ^ meta.statement.change.sql meta.group.sql - meta.string
--                                                                 ^ - meta.statement - meta.group
--                                                    ^^^ constant.other.placeholder.test
--                                                            ^^^ constant.other.placeholder.test

-- CALL ... : outputs as aliases of a library in <routine> USING
ALTER PROCEDURE p USING (lib1 AS {a});
-- <- meta.statement.alter.sql - meta.function
-- ^^^ meta.statement.alter.sql - meta.function
--    ^^^^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.alter.sql meta.function.identifier.sql
--               ^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.group - meta.function.identifier
--                      ^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql
--                                   ^ - meta.statement - meta.function - meta.group
--                               ^^^ meta.other-name.sql

-- outputs as library aliases without AS
ALTER PROCEDURE p USING (lib1 {a});
-- <- meta.statement.alter.sql - meta.function
-- ^^^ meta.statement.alter.sql - meta.function
--    ^^^^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.alter.sql meta.function.identifier.sql
--               ^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.group - meta.function.identifier
--                      ^^^^^^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql
--                                ^ - meta.statement - meta.function - meta.group
--                            ^^^ meta.other-name.sql
