-- SYNTAX TEST "Packages/SQL/SQLite/tests/test_embed_sql_escapes.sublime-syntax"

-- The host writes an SQL backslash as two characters, none of which a rule may
-- take alone: the host syntax flags that as invalid.

-- GLOB pattern
SELECT a GLOB \'x\\ y\';
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--            ^^^^^^^^^ meta.statement.select.sql meta.string.glob.sql
--                     ^ - meta.statement - meta.string
--^^^^^^^^^^^^^^^^^^^^^^ - invalid
