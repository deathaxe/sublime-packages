-- SYNTAX TEST "Packages/SQL/SQLite/tests/test_embed_sql_placeholders.sublime-syntax"

-- placeholders as names of SQLite statements
REPLACE INTO {t} ({c}) VALUES (%s);
-- <- meta.statement.replace.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.replace.sql - meta.group
--               ^^^^^ meta.statement.replace.sql meta.group.sql
--                    ^^^^^^^^ meta.statement.replace.sql - meta.group
--                            ^^^^ meta.statement.replace.sql meta.group.sql
--                                ^ - meta.statement - meta.group
--           ^^^ variable.name.table.sql constant.other.placeholder
--                ^^^ constant.other.placeholder
--                             ^^ constant.other.placeholder

-- placeholders in ATTACH and VACUUM
ATTACH {path} AS {schema};
-- <- meta.statement.attach.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.attach.sql
--                       ^ - meta.statement
--               ^^^^^^^^ entity.name.database.sql constant.other.placeholder

-- VACUUM <schema> INTO <placeholder>
VACUUM {s} INTO {path};
-- <- meta.statement.vacuum.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.vacuum.sql
--                    ^ - meta.statement
--     ^^^ variable.name.database.sql constant.other.placeholder
--              ^^^^^^ constant.other.placeholder

-- placeholder within a GLOB pattern
SELECT a FROM t WHERE b GLOB '{p}*';
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^ meta.statement.select.sql meta.string.glob.sql
--                                 ^ - meta.statement - meta.string
--                            ^^^ constant.other.placeholder
--                               ^ constant.other.wildcard.asterisk.sql

-- placeholders in parameter names
SELECT @{a}, #p_{b}, $v_{c}::ns(1), $%s_x FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                              ^ - meta.statement
--     ^ variable.parameter.sql punctuation.definition.variable.sql
--      ^^^ variable.parameter.sql constant.other.placeholder
--           ^^^^^^ variable.parameter.sql
--                   ^^^^^^^^^^^^^ variable.parameter.sql
--                                   ^^^^ variable.parameter.sql
--                                        ^^^^ keyword.other.sql
