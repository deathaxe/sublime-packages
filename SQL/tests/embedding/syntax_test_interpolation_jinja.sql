-- SYNTAX TEST "Packages/SQL/tests/embedding/SQL (interpolation jinja test).sublime-syntax"

-- output as table name
SELECT a FROM {{ t }};
-- <- meta.statement.select.sql - meta.braces
-- ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--                   ^ - meta.statement
--            ^^^^^^^ meta.table-name.sql meta.interpolation.test

-- outputs in a qualified name
SELECT a FROM {{ s }}.{{ t }}_v2 WHERE 1;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                      ^ - meta.statement
--            ^^^^^^^ meta.table-name.sql meta.interpolation.test
--                    ^^^^^^^ meta.table-name.sql meta.interpolation.test
--                           ^^^ meta.table-name.sql
--                               ^^^^^ keyword.other.sql

-- tags around a table name
SELECT a FROM {% if x %} t {% endif %};
-- <- meta.statement.select.sql - meta.tag
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.tag
--            ^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.table-name
--                      ^^^ meta.statement.select.sql - meta.tag
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.table-name - meta.alias
--                                    ^ - meta.statement - meta.tag
--                       ^ meta.table-name.sql

-- template comment before a table name
DELETE FROM {# c #} {{ t }};
-- <- meta.statement.delete.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                         ^ - meta.statement
--          ^^^^^^^ comment.block.test - meta.table-name
--                  ^^^^^^^ meta.table-name.sql meta.interpolation.test

-- tag before the target of UPDATE
UPDATE {% if x %} {{ t }} SET a = 1;
-- <- meta.statement.update.sql - meta.tag
-- ^^^^ meta.statement.update.sql - meta.tag
--     ^^^^^^^^^^ meta.statement.update.sql meta.tag.test
--               ^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.tag
--                                 ^ - meta.statement
--                ^^^^^^^ meta.table-name.sql meta.interpolation.test
--                        ^^^ keyword.other.verb.sql

-- output as creation name
CREATE TABLE {{ t }} (a int);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                          ^ - meta.statement - meta.table - meta.group
--           ^^^^^^^ entity.name.struct.table.sql meta.interpolation.test

-- output as value
SELECT {{ c }} FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--     ^^^^^^^ meta.interpolation.test - meta.column-name
--             ^^^^ keyword.other.sql

-- tags between statements and clauses
SELECT a {% if x %} FROM t {% endif %} WHERE 1;
-- <- meta.statement.select.sql - meta.tag
-- ^^^^^^ meta.statement.select.sql - meta.tag
--       ^^^^^^^^^^ meta.statement.select.sql meta.tag.test
--                 ^^^^^^^^ meta.statement.select.sql - meta.tag
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.tag.test
--                                    ^^^^^^^^ meta.statement.select.sql - meta.tag
--                                            ^ - meta.statement
--                  ^^^^ keyword.other.sql
--                                     ^^^^^ keyword.other.sql
