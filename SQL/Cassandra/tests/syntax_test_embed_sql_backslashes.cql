-- SYNTAX TEST "Packages/SQL/Cassandra/tests/test_embed_sql_escapes.sublime-syntax"

-- The host writes an SQL backslash as two characters, none of which a rule may
-- take alone: the host syntax flags that as invalid.

-- <character string literal>
SELECT \'a\\ b\' FROM t;
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^^^ meta.statement.select.sql meta.string.sql
--              ^^^^^^^ meta.statement.select.sql - meta.string
--                     ^ - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^ - invalid
