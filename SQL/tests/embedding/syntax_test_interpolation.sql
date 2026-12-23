-- SYNTAX TEST "Packages/SQL/tests/embedding/SQL (interpolation test).sublime-syntax"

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
-- ^^^^ meta.statement.delete.sql comment.block.sql
FROM
-- <- meta.statement.delete.sql keyword.other.sql
-- ^ meta.statement.delete.sql
/* d */
-- <- meta.statement.delete.sql
-- ^^^^ meta.statement.delete.sql comment.block.sql
{t};
-- <- meta.statement.delete.sql meta.table-name.sql constant.other.placeholder.test
-- ^ - meta.statement

-- comments on their own lines of UPDATE
UPDATE
/* c */
-- <- meta.statement.update.sql
-- ^^^^ meta.statement.update.sql comment.block.sql
{t} SET a = 1;
-- <- meta.statement.update.sql meta.table-name.sql constant.other.placeholder.test
-- ^^^^^^^^^^ meta.statement.update.sql
--           ^ - meta.statement

-- comments on their own lines around IF EXISTS
DROP TABLE
/* c */
-- <- meta.statement.drop.sql meta.table.sql
-- ^^^^ meta.statement.drop.sql meta.table.sql comment.block.sql
IF EXISTS
-- <- meta.statement.drop.sql meta.table.sql keyword.control.conditional.if.sql
-- ^^^^^^ meta.statement.drop.sql meta.table.sql
/* d */
-- <- meta.statement.drop.sql meta.table.sql
-- ^^^^ meta.statement.drop.sql meta.table.sql comment.block.sql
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
