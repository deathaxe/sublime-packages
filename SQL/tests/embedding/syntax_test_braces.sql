-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Placeholders in MySQL with doubled braces.sublime-syntax"

-- doubled braces are SQL braces
SELECT a FROM {{ OJ b LEFT JOIN c ON 1 }} WHERE 1;
-- <- meta.statement.select.sql - meta.braces
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.braces.mysql
--                                       ^^^^^^^^ meta.statement.select.sql - meta.braces
--                                               ^ - meta.statement
--            ^^ punctuation.section.braces.begin.sql
--                                     ^^ punctuation.section.braces.end.sql
--                                        ^^^^^ keyword.other.sql

-- single braces stay a placeholder
SELECT a FROM {t};
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^ meta.statement.select.sql
--               ^ - meta.statement
--            ^^^ meta.table-name.sql constant.other.placeholder.test

-- an unclosed expression ends before the doubled closing brace
SELECT a FROM {{ OJ b JOIN c ON x IN (1) AND }} WHERE 1;
-- <- meta.statement.select.sql - meta.braces
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--            ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.braces.mysql - meta.group
--                                   ^^^ meta.statement.select.sql meta.braces.mysql meta.group.sql
--                                      ^^^^^^^ meta.statement.select.sql meta.braces.mysql - meta.group
--                                             ^^^^^^^^ meta.statement.select.sql - meta.braces
--                                                     ^ - meta.statement
--                                           ^^ punctuation.section.braces.end.sql
