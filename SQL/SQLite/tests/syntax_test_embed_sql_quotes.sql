-- SYNTAX TEST "Packages/SQL/SQLite/tests/test_embed_sql_escapes.sublime-syntax"

-- <expression> GLOB <pattern> with escaped quotes
SELECT a FROM t WHERE b GLOB \'x*[a-z]?\' AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^ meta.statement.select.sql meta.string.glob.sql - meta.set.regexp
--                               ^^^^^ meta.statement.select.sql meta.string.glob.sql meta.set.regexp.sql
--                                    ^^^ meta.statement.select.sql meta.string.glob.sql - meta.set.regexp
--                                       ^^^^^^ meta.statement.select.sql - meta.string
--                                             ^ - meta.statement
--                           ^^ punctuation.definition.string.begin.sql
--                              ^ constant.other.wildcard.asterisk.sql
--                                    ^ constant.other.wildcard.questionmark.sql
--                                     ^^ punctuation.definition.string.end.sql
--                                        ^^^ keyword.operator.logical.sql

-- PRAGMA <pragma name> ( <string literal> ) with escaped quotes
PRAGMA table_info(\'t\');
-- <- meta.statement.pragma.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--               ^ meta.statement.pragma.sql meta.group.sql - meta.string
--                ^^^^^ meta.statement.pragma.sql meta.group.sql meta.string.sql
--                     ^ meta.statement.pragma.sql meta.group.sql - meta.string
--                      ^ - meta.statement - meta.group
--                ^^ punctuation.definition.string.begin.sql
--                   ^^ punctuation.definition.string.end.sql

-- ATTACH <string literal> AS <schema name> with escaped quotes
ATTACH \'x.db\' AS x;
-- <- meta.statement.attach.sql - meta.string
-- ^^^^ meta.statement.attach.sql - meta.string
--     ^^^^^^^^ meta.statement.attach.sql meta.string.sql
--             ^^^^^ meta.statement.attach.sql - meta.string
--                  ^ - meta.statement
--           ^^ punctuation.definition.string.end.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^ entity.name.database.sql
