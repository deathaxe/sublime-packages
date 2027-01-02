-- SYNTAX TEST "Packages/SQL/SQL.sublime-syntax"

-- the default SQL syntax is PostgreSQL
SELECT "a"::text, $1 FROM t WHERE b = $$c$$;
-- <- source.sql source.sql.psql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^ variable.name.column.sql
--        ^^ keyword.operator
--          ^^^^ storage.type.sql
--                ^^ variable.parameter
--                                    ^^^^^ string.quoted.dollar.sql
--                                         ^ punctuation.terminator.statement.sql - meta.statement

-- a number sign is an operator, not a comment
SELECT a # b FROM t;
--       ^ keyword.operator - comment
--           ^^^^ keyword.other.sql

-- the dialect of the default syntax stacks on source.sql, comments included
-- <- source.sql source.sql.psql comment
