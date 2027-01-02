-- SYNTAX TEST "Packages/SQL/AnsiSQL/tests/test_embed_sql_escapes.sublime-syntax"

-- The host writes an SQL backslash as two characters, none of which a rule may
-- take alone: the host syntax flags that as invalid.

-- <bracketed comment>
SELECT 1 /* a \\ b */;
-- <- meta.statement.select.sql - invalid
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--            ^^ comment.block
--^^^^^^^^^^^^^^^^^^^^ - invalid

-- <bracketed comment> as documentation
SELECT 1 /** a \\ b */;
-- <- meta.statement.select.sql - invalid
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                    ^ - meta.statement
--             ^^ comment.block.documentation
--^^^^^^^^^^^^^^^^^^^^^ - invalid

-- <simple comment>
SELECT 1; -- a \\ b
-- <- meta.statement.select.sql - invalid
--^^^^^^ meta.statement.select.sql
--      ^^^^^^^^^^^ - meta.statement
--             ^^ comment.line.double-dash
--^^^^^^^^^^^^^^^^^ - invalid

-- <delimited identifier>
SELECT \"a\\ b\";
-- <- meta.statement.select.sql - invalid
--^^^^^^^^^^^^^^ meta.statement.select.sql
--              ^ - meta.statement
--        ^^ variable.name.column
--^^^^^^^^^^^^^^^ - invalid

-- <binary string literal> with a backslash
SELECT X\'F\\\' FROM t;
-- <- meta.statement.select.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^^ meta.statement.select.sql meta.string.sql
--             ^^^^^^^ meta.statement.select.sql - meta.string
--                    ^ - meta.statement
--     ^ storage.type.string.sql
--         ^^ invalid.illegal.not-a-hex-digit.sql
--           ^^ punctuation.definition.string.end.sql
--              ^^^^ keyword.other.sql
--                    ^ punctuation.terminator.statement.sql

-- <character string literal>
SELECT \'a\\ b\';
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^^^ meta.statement.select.sql meta.string.sql
--              ^ - meta.statement - meta.string
--^^^^^^^^^^^^^^^ - invalid

-- <like predicate>
SELECT a LIKE \'x\\
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--            ^^^^^ meta.statement.select.sql meta.string.like.sql
--^^^^^^^^^^^^^^^^^ - invalid
y\';
-- <- meta.statement.select.sql meta.string.like.sql
--^ meta.statement.select.sql meta.string.like.sql
-- ^ - meta.statement - meta.string

-- <like predicate> with a <Unicode character string literal>
SELECT a LIKE U&\'x\\ y\';
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--            ^^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                       ^ - meta.statement - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^ - invalid

-- <similar predicate>
SELECT a SIMILAR TO \'x\\
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^^^^ meta.statement.select.sql meta.string.like.sql
--^^^^^^^^^^^^^^^^^^^^^^^ - invalid
y\';
-- <- meta.statement.select.sql meta.string.like.sql
--^ meta.statement.select.sql meta.string.like.sql
-- ^ - meta.statement - meta.string

-- <similar predicate> group
SELECT a SIMILAR TO \'(x\\
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^ meta.statement.select.sql meta.string.like.sql - meta.group.regexp
--                    ^^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ - invalid
y)\';
-- <- meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql
--^^ meta.statement.select.sql meta.string.like.sql - meta.group.regexp
--  ^ - meta.statement - meta.string

-- <similar predicate> set
SELECT a SIMILAR TO \'[x\\
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^ meta.statement.select.sql meta.string.like.sql - meta.set.regexp
--                    ^^^^ meta.statement.select.sql meta.string.like.sql meta.set.regexp.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ - invalid
y]\';
-- <- meta.statement.select.sql meta.string.like.sql meta.set.regexp.sql
--^^ meta.statement.select.sql meta.string.like.sql - meta.set.regexp
--  ^ - meta.statement - meta.string

-- <regex like predicate>
SELECT a LIKE_REGEX \'x\\
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^^^^ meta.statement.select.sql meta.string.regexp.sql
--^^^^^^^^^^^^^^^^^^^^^^^ - invalid
y\';
-- <- meta.statement.select.sql meta.string.regexp.sql
--^ meta.statement.select.sql meta.string.regexp.sql
-- ^ - meta.statement - meta.string

-- <regex like predicate> group
SELECT a LIKE_REGEX \'(x\\
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--                    ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ - invalid
y)\';
-- <- meta.statement.select.sql meta.string.regexp.sql meta.group.regexp.sql
--^^ meta.statement.select.sql meta.string.regexp.sql - meta.group.regexp
--  ^ - meta.statement - meta.string

-- <regex like predicate> set
SELECT a LIKE_REGEX \'[x\\
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^ meta.statement.select.sql meta.string.regexp.sql - meta.set.regexp
--                    ^^^^ meta.statement.select.sql meta.string.regexp.sql meta.set.regexp.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ - invalid
y]\';
-- <- meta.statement.select.sql meta.string.regexp.sql meta.set.regexp.sql
--^^ meta.statement.select.sql meta.string.regexp.sql - meta.set.regexp
--  ^ - meta.statement - meta.string

-- escaped characters within regular expressions

-- <escaped character>
SELECT a LIKE_REGEX \'x\\\\y\';
-- <- meta.statement.select.sql - meta.string - invalid
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^^^^^^^^^ meta.statement.select.sql meta.string.regexp.sql
--                            ^ - meta.statement - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - invalid
