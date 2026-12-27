-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Placeholders in PostgreSQL.sublime-syntax"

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

-- CLOSE <placeholder>.<cursor name>
CLOSE {b}.c;
-- <- meta.statement.cursor.sql
--^^^^^^^^^ meta.statement.cursor.sql
--         ^ - meta.statement
--    ^^^ constant.other.placeholder.test
--       ^ punctuation.accessor.dot.sql - variable.namespace
--        ^ meta.cursor-name.sql - variable.namespace
--         ^ punctuation.terminator.statement.sql - meta.cursor-name

-- placeholders as qualifiers of objects (their end is unknown to the lookahead for dots)
DROP INDEX {s}.i;
-- <- meta.statement.drop.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--              ^ - meta.statement - meta.index
--         ^^^ constant.other.placeholder.test
--            ^ punctuation.accessor.dot.sql
--             ^ meta.index-name.sql - meta.database-name
CREATE INDEX {s}.i ON t (a);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                      ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                         ^ - meta.statement - meta.index - meta.group
--           ^^^ constant.other.placeholder.test
--              ^ punctuation.accessor.dot.sql
--               ^ entity.name.struct.index.sql - meta.database-name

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

-- <like predicate> with placeholders in an <escape string constant> <pattern>
SELECT a FROM t WHERE b LIKE E'{x}%s--%' AND c;
-- <- meta.statement.select.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                      ^^^^^^ meta.statement.select.sql - meta.string
--                                            ^ - meta.statement
--                           ^ storage.type.string.sql
--                            ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^^^ constant.other.placeholder.test
--                                ^^ constant.other.placeholder.test - constant.other.wildcard
--                                  ^^ string.quoted.single.sql - comment
--                                    ^ string.quoted.single.sql constant.other.wildcard.percent.sql
--                                     ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^^^ keyword.operator.logical.sql - comment
--                                            ^ punctuation.terminator.statement.sql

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
--    ^^^^^^^^^ meta.statement.alter.sql meta.view.sql
--             ^^^ - meta.statement - meta.view
--                ^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--         ^^^ meta.other-name.sql constant.other.placeholder.test

-- ALTER VIEW <placeholder> AS SELECT 1; (comment before the name)
ALTER VIEW /* c */ {t} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
--^^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql
--                     ^^^ - meta.statement - meta.view
--                        ^^^^^^^^ meta.statement.select.sql
--                                ^ - meta.statement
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

-- SET ROLE <placeholder>;
SET ROLE {t};
-- <- meta.statement.set.sql
--^^^^^^^^^^ meta.statement.set.sql
--          ^ - meta.statement
--       ^^^ meta.role-name.sql constant.other.placeholder.test

-- SET ROLE <placeholder>; (comment before the name)
SET ROLE /* c */ {t};
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                  ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^ meta.role-name.sql constant.other.placeholder.test

-- ALTER ROLE <placeholder> RENAME TO y;
ALTER ROLE {t} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                        ^ - meta.statement - meta.role
--         ^^^ meta.role-name.sql constant.other.placeholder.test

-- ALTER ROLE <placeholder> RENAME TO y; (comment before the name)
ALTER ROLE /* c */ {t} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                ^ - meta.statement - meta.role
--         ^^^^^^^ comment.block.sql
--                 ^^^ meta.role-name.sql constant.other.placeholder.test

-- LOCK TABLE <placeholder>;
LOCK TABLE {t};
-- <- meta.statement.lock.sql
--^^^^^^^^^^^^ meta.statement.lock.sql
--            ^ - meta.statement
--         ^^^ meta.table-name.sql constant.other.placeholder.test

-- LOCK TABLE <placeholder>; (comment before the name)
LOCK TABLE /* c */ {t};
-- <- meta.statement.lock.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                    ^ - meta.statement
--         ^^^^^^^ comment.block.sql
--                 ^^^ meta.table-name.sql constant.other.placeholder.test

-- CALL <placeholder>(1);
CALL {t}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^ meta.statement.call.sql - meta.function-call
--   ^^^ meta.statement.call.sql meta.function-call.identifier.sql - meta.group
--      ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql
--         ^ - meta.statement - meta.function-call - meta.group
--   ^^^ support.function.sql constant.other.placeholder.test

-- CALL <placeholder>(1); (comment before the name)
CALL /* c */ {t}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^^^^^^^^^ meta.statement.call.sql - meta.function-call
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
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql constant.other.placeholder.test
--^^ meta.statement.alter.sql meta.view.sql
--  ^^^ - meta.statement - meta.view
--     ^^^^^^^^ meta.statement.select.sql
--             ^ - meta.statement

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

-- SET ROLE <placeholder>; (words on several lines)
SET
ROLE
/* c */
-- <- meta.statement.set.sql
--^^^^^ meta.statement.set.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.set.sql meta.role-name.sql constant.other.placeholder.test
--^ meta.statement.set.sql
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
--^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--             ^ - meta.statement - meta.role

-- LOCK TABLE <placeholder>; (words on several lines)
LOCK
TABLE
/* c */
-- <- meta.statement.lock.sql
--^^^^^ meta.statement.lock.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.lock.sql meta.table-name.sql constant.other.placeholder.test
--^ meta.statement.lock.sql
-- ^ - meta.statement

-- CALL <placeholder>(1); (words on several lines)
CALL
/* c */
-- <- meta.statement.call.sql
--^^^^^ meta.statement.call.sql
-- ^^^^ comment.block.sql
{t}(1);
-- <- meta.statement.call.sql meta.function-call.identifier.sql support.function.sql constant.other.placeholder.test - meta.group
--^ meta.statement.call.sql meta.function-call.identifier.sql - meta.group
-- ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql
--    ^ - meta.statement - meta.function-call - meta.group

-- <posix regex match> with placeholders in the pattern and its groups and sets
SELECT a ~ '{x}({y}|[{z}])', b ~ E'{v}({w}[{u}])' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group.regexp
--^^^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--         ^^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--             ^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                  ^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql meta.set.regexp.sql
--                       ^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                        ^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                         ^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                               ^^^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                                    ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                                        ^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql meta.set.regexp.sql
--                                             ^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                                              ^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                                               ^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                                                      ^ - meta.statement
--          ^^^ constant.other.placeholder.test
--              ^^^ constant.other.placeholder.test
--                   ^^^ constant.other.placeholder.test
--                                 ^^^ constant.other.placeholder.test
--                                     ^^^ constant.other.placeholder.test
--                                         ^^^ constant.other.placeholder.test

-- <posix regex match> with placeholders after options, in comments and in dollar-quoted patterns
SELECT a ~ '(?x){x}(?:{y}#{z}', b ~ '***={v}', c ~ E'***={w}' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^ meta.statement.select.sql - meta.string
--         ^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--          ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql
--              ^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                 ^^^^^^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql
--                           ^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                            ^^^^^^ meta.statement.select.sql - meta.string
--                                  ^^^^^^^^^ meta.statement.select.sql meta.string.regexp.sql
--                                           ^^^^^^ meta.statement.select.sql - meta.string
--                                                 ^^^^^^^^^^ meta.statement.select.sql meta.string.regexp.sql
--                                                           ^^^^^^^ meta.statement.select.sql - meta.string
--                                                                  ^ - meta.statement
--              ^^^ constant.other.placeholder.test
--                    ^^^ constant.other.placeholder.test
--                        ^^^ comment.line.number-sign.regexp.sql constant.other.placeholder.test
--                                       ^^^ constant.other.placeholder.test
--                                                       ^^^ constant.other.placeholder.test
SELECT a ~ $$(?x){x}(?:{y}#{z}$$, b ~ $$***={v}$$, c ~ $$[{w}](b{u}){p}$$, d SIMILAR TO $${s}(e{t})$$ FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^ meta.statement.select.sql - meta.string
--         ^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--           ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql
--               ^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                  ^^^^^^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql
--                            ^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                              ^^^^^^ meta.statement.select.sql - meta.string
--                                    ^^^^^^^^^^^ meta.statement.select.sql meta.string.regexp.sql
--                                               ^^^^^^ meta.statement.select.sql - meta.string
--                                                     ^^ meta.statement.select.sql meta.string.regexp.sql - meta.set.regexp
--                                                       ^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.set.regexp.sql - meta.group.regexp
--                                                            ^^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                                                                  ^^^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                                                                       ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                      ^^^^^ meta.statement.select.sql meta.string.like.sql - meta.group.regexp
--                                                                                           ^^^^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql
--                                                                                                 ^^ meta.statement.select.sql meta.string.like.sql - meta.group.regexp
--                                                                                                   ^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                                          ^ - meta.statement
--               ^^^ constant.other.placeholder.test
--                     ^^^ constant.other.placeholder.test
--                         ^^^ comment.line.number-sign.regexp.sql constant.other.placeholder.test
--                                          ^^^ constant.other.placeholder.test
--                                                        ^^^ constant.other.placeholder.test
--                                                              ^^^ constant.other.placeholder.test
--                                                                  ^^^ string.quoted.dollar.sql constant.other.placeholder.test
--                                                                                        ^^^ constant.other.placeholder.test
--                                                                                             ^^^ constant.other.placeholder.test

-- <similar predicate> with an <escape character> and placeholders in other string constants
SELECT a SIMILAR TO $$x!%{x}[{y}]({z})$$ ESCAPE '!', b SIMILAR TO E'x!%{u}[{v}]' ESCAPE '!' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^^^^^^^ meta.statement.select.sql meta.string.like.sql - meta.set.regexp
--                          ^^^^^ meta.statement.select.sql meta.string.like.sql meta.set.regexp.sql - meta.group.regexp
--                               ^^^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql - meta.set.regexp
--                                    ^^ meta.statement.select.sql meta.string.like.sql - meta.group.regexp
--                                      ^^^^^^^^ meta.statement.select.sql - meta.string
--                                              ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                 ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                ^^^^^^^^ meta.statement.select.sql meta.string.like.sql - meta.set.regexp
--                                                                        ^^^^^ meta.statement.select.sql meta.string.like.sql meta.set.regexp.sql
--                                                                             ^ meta.statement.select.sql meta.string.like.sql - meta.set.regexp
--                                                                              ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                      ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                                                         ^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                                ^ - meta.statement
--                     ^^ constant.character.escape.sql
--                       ^^^ constant.other.placeholder.test
--                           ^^^ constant.other.placeholder.test
--                                ^^^ constant.other.placeholder.test
--                                                                   ^^ constant.character.escape.sql
--                                                                     ^^^ constant.other.placeholder.test
--                                                                         ^^^ constant.other.placeholder.test

-- <like predicate> with placeholders in Unicode and dollar-quoted <pattern>s
SELECT a LIKE U&'--/*''{x}%', b LIKE $$--/*{y}%$$ FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--            ^^^^^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                          ^^^^^^^^^ meta.statement.select.sql - meta.string
--                                   ^^^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                               ^^^^^^^ meta.statement.select.sql - meta.string
--                                                      ^ - meta.statement
--            ^^^^^^^^^^^^^^ string.quoted.single.sql - comment
--              ^ punctuation.definition.string.begin.sql
--                   ^^ constant.character.escape.sql
--                     ^^^ constant.other.placeholder.test
--                        ^ constant.other.wildcard.percent.sql
--                                   ^^^^^^^^^^^^ string.quoted.dollar.sql - comment
--                                         ^^^ constant.other.placeholder.test
--                                            ^ constant.other.wildcard.percent.sql

-- <like predicate> with an <escape character> and placeholders in <escape string constant>s and <dollar-quoted string constant>s
SELECT a LIKE E'{x}!_' ESCAPE '!', b LIKE $${y}~_$$ ESCAPE '~', c LIKE '{z}#_' ESCAPE '#' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--            ^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                    ^^^^^^^^ meta.statement.select.sql - meta.string
--                            ^^^ meta.statement.select.sql meta.string.escape.sql
--                               ^^^^^^^^^ meta.statement.select.sql - meta.string
--                                        ^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                                 ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                         ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                            ^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                     ^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                                                            ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                    ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                                                       ^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                              ^ - meta.statement
--              ^^^ constant.other.placeholder.test
--                 ^^ constant.character.escape.sql
--                                          ^^^ constant.other.placeholder.test
--                                             ^^ constant.character.escape.sql
--                                                                      ^^^ constant.other.placeholder.test
--                                                                         ^^ constant.character.escape.sql

-- <like predicate> and <similar predicate> with placeholders beside an unknown <escape character>
SELECT a LIKE E'{x}\\_' ESCAPE 'x', b LIKE $${y}\_$$ ESCAPE 'x', c SIMILAR TO $${z}({u}[{v}])$$ ESCAPE 'x', d SIMILAR TO E'{w}({r}[{s}])' ESCAPE 'x' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--            ^^^^^^^^^ meta.statement.select.sql meta.string.like.sql - meta.group - meta.set
--                     ^^^^^^^^ meta.statement.select.sql - meta.string
--                             ^^^ meta.statement.select.sql meta.string.escape.sql
--                                ^^^^^^^^^ meta.statement.select.sql - meta.string
--                                         ^^^^^^^^^ meta.statement.select.sql meta.string.like.sql - meta.group - meta.set
--                                                  ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                          ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                             ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                            ^^^^^ meta.statement.select.sql meta.string.like.sql - meta.group - meta.set
--                                                                                 ^^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql - meta.set
--                                                                                     ^^^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql meta.set.regexp.sql
--                                                                                          ^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql - meta.set
--                                                                                           ^^ meta.statement.select.sql meta.string.like.sql - meta.group - meta.set
--                                                                                             ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                                     ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                                                                        ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                                                       ^^^^^ meta.statement.select.sql meta.string.like.sql - meta.group - meta.set
--                                                                                                                            ^^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql - meta.set
--                                                                                                                                ^^^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql meta.set.regexp.sql
--                                                                                                                                     ^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql - meta.set
--                                                                                                                                      ^ meta.statement.select.sql meta.string.like.sql - meta.group - meta.set
--                                                                                                                                       ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                                                                               ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                                                                                                                  ^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                                                                                         ^ - meta.statement
--              ^^^ constant.other.placeholder.test
--                   ^ constant.other.wildcard.underscore.sql
--                                           ^^^ constant.other.placeholder.test
--                                               ^ constant.other.wildcard.underscore.sql
--                                                                              ^^^ constant.other.placeholder.test
--                                                                                  ^^^ constant.other.placeholder.test
--                                                                                      ^^^ constant.other.placeholder.test
--                                                                                                                         ^^^ constant.other.placeholder.test
--                                                                                                                             ^^^ constant.other.placeholder.test
--                                                                                                                                 ^^^ constant.other.placeholder.test

-- <block> with placeholders in << <label name> >>, unquoted and delimited
DO $$ BEGIN <<l_{x}>> LOOP EXIT; END LOOP; <<"a {y}">> LOOP EXIT; END LOOP; END $$;
-- <- meta.statement.do.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^ meta.statement.do.sql meta.block.psql
--    ^^^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql - meta.statement.loop
--                    ^^^^ meta.statement.do.sql meta.block.psql meta.block.sql meta.statement.loop.sql
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql - meta.statement.loop
--                                                     ^^^^ meta.statement.do.sql meta.block.psql meta.block.sql meta.statement.loop.sql
--                                                         ^^^^^^^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql - meta.statement.loop
--                                                                             ^^^ meta.statement.do.sql meta.block.psql
--                                                                                ^ - meta.statement - meta.block
--          ^^^^^^^^^ entity.name.label.sql
--              ^^^ constant.other.placeholder.test
--                    ^^^^ keyword.control.loop.begin.sql - entity
--                                         ^^^^^^^^^^^ entity.name.label.sql
--                                              ^^^ constant.other.placeholder.test
--                                                     ^^^^ keyword.control.loop.begin.sql - entity

-- (placeholders end operators)
SELECT * FROM t WHERE a=%s AND b<{c} AND d @>%s AND e <->{f};
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                          ^ - meta.statement
--                     ^ keyword.operator.comparison.sql
--                      ^^ constant.other.placeholder.test
--                              ^ keyword.operator.comparison.sql
--                                         ^^ keyword.operator.sql
--                                           ^^ constant.other.placeholder.test
--                                                    ^^^ keyword.operator.psql
--                                                       ^^^ constant.other.placeholder.test

-- placeholders in composite targets of an <update statement>
UPDATE t SET cc.{f} = 1, cc.r_%s = 2;
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                  ^ - meta.statement
--           ^^ meta.column-name.sql - meta.table-name
--              ^^^ meta.column-name.sql constant.other.placeholder.test
--                       ^^ meta.column-name.sql - meta.table-name
--                          ^^^^ meta.column-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- comments and outputs behind a name in << <label name> >>
DO $$ << a {x} /* c */ >> BEGIN END; $$;
-- <- meta.statement.do.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql
--                        ^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql
--                                 ^^^^ meta.statement.do.sql meta.block.psql
--                                     ^ - meta.statement - meta.block
--         ^^^ entity.name.label.sql
--                     ^^ entity.name.label.sql punctuation.definition.label.end.psql

-- an output beginning a <label name>
DO $$ <<{a}_b>> BEGIN END; $$;
-- <- meta.statement.do.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql
--              ^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql
--                       ^^^^ meta.statement.do.sql meta.block.psql
--                           ^ - meta.statement - meta.block
--      ^^^ entity.name.label.sql
--         ^^ entity.name.label.sql
--           ^^ entity.name.label.sql punctuation.definition.label.end.psql
