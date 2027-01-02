-- SYNTAX TEST "Packages/SQL/Basic/tests/test_embed_default_sql.sublime-syntax"

-- an embedding host gets the dialect of the default syntax, too
<sql>SELECT a</sql>
--   ^^^^^^ source.sql.psql meta.statement.select.sql
--           ^^^^^^ - source.sql.psql
