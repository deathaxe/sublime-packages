-- SYNTAX TEST "Packages/SQL/AnsiSQL/tests/test_embed_sql_placeholders.sublime-syntax"

-- FROM <placeholder>
SELECT a FROM {t};
-- <- meta.statement.select.sql - meta.braces
--^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--               ^ - meta.statement
--            ^^^ variable.name.table.sql constant.other.placeholder.test

-- FROM <placeholder>.<placeholder> JOIN <placeholder>
SELECT a FROM {db}.{t} JOIN {u} ON 1;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                  ^ - meta.statement
--            ^^^^ variable.name.table.sql constant.other.placeholder.test
--                 ^^^ variable.name.table.sql constant.other.placeholder.test
--                          ^^^ variable.name.table.sql constant.other.placeholder.test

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

-- <binary string literal> with a placeholder behind an invalid digit
SELECT X'G{x}' FROM t;
-- <- meta.statement.select.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^ meta.statement.select.sql meta.string.sql
--            ^^^^^^^ meta.statement.select.sql - meta.string
--                   ^ - meta.statement
--     ^ storage.type.string.sql
--       ^ invalid.illegal.not-a-hex-digit.sql
--        ^^^ constant.other.placeholder.test
--           ^ punctuation.definition.string.end.sql
--             ^^^^ keyword.other.sql
--                   ^ punctuation.terminator.statement.sql

-- placeholders as qualifiers of columns (their end is unknown to the lookahead for dots)
UPDATE t SET {t}.a = 1, x_{t}.b = 2;
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                 ^ - meta.statement
--           ^^^ constant.other.placeholder.test
--              ^ punctuation.accessor.dot.sql - variable.name.column - variable.name.table - variable.name.database
--               ^ variable.name.column.sql - variable.name.table - variable.name.database
--                 ^ keyword.operator.assignment.sql
--                        ^^^ constant.other.placeholder.test
--                           ^ punctuation.accessor.dot.sql - variable.name.column - variable.name.table - variable.name.database
--                            ^ variable.name.column.sql - variable.name.table - variable.name.database
--                              ^ keyword.operator.assignment.sql

-- placeholders as qualifiers of objects (their end is unknown to the lookahead for dots)
SELECT a FROM x_{s}.t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--              ^^^ constant.other.placeholder.test
--                 ^ punctuation.accessor.dot.sql
--                  ^ variable.name.table.sql - variable.name.database
CREATE TABLE {s}.tbl (a int);
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                          ^ - meta.statement - meta.table - meta.group
--           ^^^ constant.other.placeholder.test
--              ^ punctuation.accessor.dot.sql
--               ^^^ entity.name.table.sql - variable.name.database
CREATE VIEW {s}.v AS SELECT 1;
-- <- meta.statement.create.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                   ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                           ^ - meta.statement - meta.view
--          ^^^ constant.other.placeholder.test
--             ^ punctuation.accessor.dot.sql
--              ^ entity.name.other.sql - variable.name.database
DROP VIEW {s}.v;
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--             ^ - meta.statement - meta.view
--        ^^^ constant.other.placeholder.test
--           ^ punctuation.accessor.dot.sql
--            ^ variable.name.other.sql - variable.name.database
CREATE FUNCTION {s}.f () RETURNS int RETURN 1;
-- <- meta.statement.create.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                   ^ meta.statement.create.sql meta.function.sql - meta.group - meta.function.identifier - meta.function.parameters
--                    ^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                      ^ meta.statement.create.sql meta.function.sql - meta.group - meta.function.parameters - meta.function.return-value
--                       ^^^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql - meta.function.body
--                                   ^^^^^^^^ meta.statement.create.sql meta.function.body.sql - meta.function.return-value
--                                           ^ - meta.statement - meta.function.body
--              ^^^ constant.other.placeholder.test
--                 ^ punctuation.accessor.dot.sql
--                  ^ entity.name.function.sql - variable.name.database
DROP FUNCTION {s}.f;
-- <- meta.statement.drop.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--            ^^^^^ meta.statement.drop.sql meta.function.identifier.sql
--                 ^ - meta.statement - meta.function.identifier
--            ^^^ constant.other.placeholder.test
--               ^ punctuation.accessor.dot.sql
--                ^ variable.name.procedure.sql - variable.name.database
GRANT EXECUTE ON FUNCTION {s}.f TO u;
-- <- meta.statement.grant.sql - meta.function
--^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.function
--               ^^^^^^^^^ meta.statement.grant.sql meta.function.sql - meta.function.identifier
--                        ^^^^^ meta.statement.grant.sql meta.function.identifier.sql
--                             ^^^^^ meta.statement.grant.sql - meta.function.identifier
--                                  ^ - meta.statement
--                        ^^^ constant.other.placeholder.test
--                           ^ punctuation.accessor.dot.sql
--                            ^ variable.name.procedure.sql - variable.name.database
SELECT CAST(a AS {s}.ty);
-- <- meta.statement.select.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--         ^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                      ^ - meta.statement - meta.function-call - meta.group
--               ^^^ constant.other.placeholder.test
--                  ^ punctuation.accessor.dot.sql
--                   ^^ support.type.sql - variable.name.database
CREATE TYPE {s}.ty AS int;
-- <- meta.statement.create.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
--                       ^ - meta.statement - meta.type
--          ^^^ constant.other.placeholder.test
--             ^ punctuation.accessor.dot.sql
--              ^^ entity.name.type.sql - variable.name.database
SELECT a COLLATE {s}.co;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^ - meta.statement
--               ^^^ constant.other.placeholder.test
--                  ^ punctuation.accessor.dot.sql
--                   ^^ constant.other.sql - variable.name.database
CREATE TABLE t (a char(1) CHARACTER SET {s}.cs);
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens
--                    ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens
--                                             ^ - meta.statement - meta.table - meta.group
--                                      ^^^ constant.other.placeholder.test
--                                         ^ punctuation.accessor.dot.sql
--                                          ^^ constant.other.sql - variable.name.database
ALTER TABLE t DROP CONSTRAINT {s}.co;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                  ^ - meta.statement - meta.table
--                            ^^^ constant.other.placeholder.test
--                               ^ punctuation.accessor.dot.sql
--                                ^^ variable.name.constraint.sql - variable.name.database
DROP SCHEMA {s}.d;
-- <- meta.statement.drop.sql - meta.schema
--^^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--               ^ - meta.statement - meta.schema
--          ^^^ constant.other.placeholder.test
--             ^ punctuation.accessor.dot.sql
--              ^ variable.name.database.sql
CREATE SCHEMA {s}.sc;
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                  ^ - meta.statement - meta.schema
--            ^^^ constant.other.placeholder.test
--               ^ punctuation.accessor.dot.sql
--                ^^ entity.name.database.sql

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

-- <similar predicate> with placeholders in groups and sets
SELECT a FROM t WHERE b SIMILAR TO '{x}%s({y}|%s)[{z}%s]' AND c;
-- <- meta.statement.select.sql - meta.group.regexp
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                                 ^^^^^^ meta.statement.select.sql meta.string.like.sql - meta.group.regexp
--                                       ^^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql - meta.set.regexp
--                                               ^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.set.regexp.sql - meta.group.regexp
--                                                      ^ meta.statement.select.sql meta.string.like.sql - meta.set.regexp
--                                                       ^^^^^^ meta.statement.select.sql - meta.set.regexp - meta.string
--                                                             ^ - meta.statement
--                                 ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^^^ constant.other.placeholder.test - constant.other.wildcard
--                                     ^^ constant.other.placeholder.test - constant.other.wildcard
--                                       ^ punctuation.section.group.begin.regexp.sql
--                                        ^^^ constant.other.placeholder.test - constant.other.wildcard
--                                           ^ keyword.operator.alternation.regexp.sql
--                                            ^^ constant.other.placeholder.test - constant.other.wildcard
--                                               ^ punctuation.definition.set.begin.regexp.sql
--                                                ^^^ constant.other.placeholder.test - constant.other.wildcard
--                                                   ^^ constant.other.placeholder.test - constant.other.wildcard

-- DELETE <placeholder> (without FROM)
DELETE {t};
-- <- meta.statement.delete.sql
--^^^^^^^^ meta.statement.delete.sql
--        ^ - meta.statement
--     ^^^ variable.name.table.sql constant.other.placeholder.test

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
--             ^^^ variable.name.table.sql constant.other.placeholder.test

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

-- DROP SEQUENCE <placeholder>;
DROP SEQUENCE {t};
-- <- meta.statement.drop.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--               ^ - meta.statement - meta.sequence
--            ^^^ variable.name.other.sql constant.other.placeholder.test

-- DROP SEQUENCE <placeholder>; (comment before the name)
DROP SEQUENCE /* c */ {t};
-- <- meta.statement.drop.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--                       ^ - meta.statement - meta.sequence
--            ^^^^^^^ comment.block.sql
--                    ^^^ variable.name.other.sql constant.other.placeholder.test

-- CREATE SCHEMA <placeholder>;
CREATE SCHEMA {t};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--               ^ - meta.statement - meta.schema
--            ^^^ entity.name.database.sql constant.other.placeholder.test

-- CREATE SCHEMA <placeholder>; (comment before the name)
CREATE SCHEMA /* c */ {t};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                       ^ - meta.statement - meta.schema
--            ^^^^^^^ comment.block.sql
--                    ^^^ entity.name.database.sql constant.other.placeholder.test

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

-- GRANT SELECT ON <placeholder> TO u;
GRANT SELECT ON {t} TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                      ^ - meta.statement
--              ^^^ variable.name.table.sql constant.other.placeholder.test

-- GRANT SELECT ON <placeholder> TO u; (comment before the name)
GRANT SELECT ON /* c */ {t} TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                              ^ - meta.statement
--              ^^^^^^^ comment.block.sql
--                      ^^^ variable.name.table.sql constant.other.placeholder.test

-- GRANT SELECT ON t TO <placeholder>;
GRANT SELECT ON t TO {t};
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                      ^ - meta.statement
--                   ^^^ variable.name.role.sql constant.other.placeholder.test

-- GRANT SELECT ON t TO <placeholder>; (comment before the name)
GRANT SELECT ON t TO /* c */ {t};
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                              ^ - meta.statement
--                   ^^^^^^^ comment.block.sql
--                           ^^^ variable.name.role.sql constant.other.placeholder.test

-- SET ROLE <placeholder>;
SET ROLE {t};
-- <- meta.statement.set.sql
--^^^^^^^^^^ meta.statement.set.sql
--          ^ - meta.statement
--       ^^^ variable.name.role.sql constant.other.placeholder.test

-- SET ROLE <placeholder>; (comment before the name)
SET ROLE /* c */ {t};
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                  ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^ variable.name.role.sql constant.other.placeholder.test

-- DESCRIBE <placeholder>;
DESCRIBE {t};
-- <- meta.statement.describe.sql
--^^^^^^^^^^ meta.statement.describe.sql
--          ^ - meta.statement
--       ^^^ variable.name.other.sql constant.other.placeholder.test

-- DESCRIBE <placeholder>; (comment before the name)
DESCRIBE /* c */ {t};
-- <- meta.statement.describe.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                  ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^ variable.name.other.sql constant.other.placeholder.test

-- CALL <placeholder>(1);
CALL {t}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^ meta.statement.call.sql - meta.function-call
--   ^^^ meta.statement.call.sql meta.function-call.identifier.sql - meta.group
--      ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql
--         ^ - meta.statement - meta.function-call - meta.group
--   ^^^ variable.function.sql constant.other.placeholder.test

-- CALL <placeholder>(1); (comment before the name)
CALL /* c */ {t}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^^^^^^^^^ meta.statement.call.sql - meta.function-call
--           ^^^ meta.statement.call.sql meta.function-call.identifier.sql - meta.group
--              ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql
--                 ^ - meta.statement - meta.function-call - meta.group
--   ^^^^^^^ comment.block.sql
--           ^^^ variable.function.sql constant.other.placeholder.test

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

-- DROP SEQUENCE <placeholder>; (words on several lines)
DROP
SEQUENCE
/* c */
-- <- meta.statement.drop.sql meta.sequence.sql
--^^^^^ meta.statement.drop.sql meta.sequence.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.drop.sql meta.sequence.sql variable.name.other.sql constant.other.placeholder.test
--^ meta.statement.drop.sql meta.sequence.sql
-- ^ - meta.statement - meta.sequence

-- CREATE SCHEMA <placeholder>; (words on several lines)
CREATE
SCHEMA
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.create.sql meta.schema.sql entity.name.database.sql constant.other.placeholder.test
--^ meta.statement.create.sql meta.schema.sql
-- ^ - meta.statement - meta.schema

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

-- GRANT SELECT ON <placeholder> TO u; (words on several lines)
GRANT
SELECT
ON
/* c */
-- <- meta.statement.grant.sql
--^^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{t} TO u;
-- <- meta.statement.grant.sql variable.name.table.sql constant.other.placeholder.test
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
-- <- meta.statement.grant.sql variable.name.role.sql constant.other.placeholder.test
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
-- <- meta.statement.set.sql variable.name.role.sql constant.other.placeholder.test
--^ meta.statement.set.sql
-- ^ - meta.statement

-- DESCRIBE <placeholder>; (words on several lines)
DESCRIBE
/* c */
-- <- meta.statement.describe.sql
--^^^^^ meta.statement.describe.sql
-- ^^^^ comment.block.sql
{t};
-- <- meta.statement.describe.sql variable.name.other.sql constant.other.placeholder.test
--^ meta.statement.describe.sql
-- ^ - meta.statement

-- CALL <placeholder>(1); (words on several lines)
CALL
/* c */
-- <- meta.statement.call.sql
--^^^^^ meta.statement.call.sql
-- ^^^^ comment.block.sql
{t}(1);
-- <- meta.statement.call.sql meta.function-call.identifier.sql variable.function.sql constant.other.placeholder.test - meta.group
--^ meta.statement.call.sql meta.function-call.identifier.sql - meta.group
-- ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql
--    ^ - meta.statement - meta.function-call - meta.group

-- <XQuery pattern> with placeholders and comment markers
SELECT a LIKE_REGEX '--/*({x}[{y}])', a LIKE_REGEX 'b' FLAG '{f}' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group.regexp
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                  ^^^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                       ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                           ^^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql meta.set.regexp.sql
--                                ^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql - meta.set.regexp
--                                 ^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                                  ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                                                 ^^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                                                    ^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                                                          ^^^^^ meta.statement.select.sql meta.string.sql - meta.group.regexp
--                                                               ^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                                                                      ^ - meta.statement
--                  ^^^^^^^^^^^^^^^^ - comment
--                        ^^^ constant.other.placeholder.test
--                            ^^^ constant.other.placeholder.test
--                                                           ^^^ constant.other.placeholder.test

-- FOR <loop variable> AS <output> CURSOR FOR ... : outputs as <cursor name>s
FOR r AS {c} CURSOR FOR SELECT a FROM t DO END FOR;
-- <- meta.statement.loop.for.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.loop.for.sql - meta.statement.select
--                      ^^^^^^^^^^^^^^^^ meta.statement.loop.for.sql meta.statement.select.sql
--                                      ^^ meta.statement.loop.for.sql - meta.statement.select
--                                        ^^^^^^^^^ - meta.statement
--       ^^^ entity.name.cursor.sql
--           ^^^^^^ keyword.other.noun.sql
