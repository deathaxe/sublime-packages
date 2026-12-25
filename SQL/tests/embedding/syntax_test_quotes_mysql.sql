-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Escaped Quotes in MySQL.sublime-syntax"

-- <character string literal> with escaped quotes
SELECT \'x y\' FROM t;
-- <- meta.statement.select.sql - meta.string
-- ^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^ meta.statement.select.sql meta.string.sql
--            ^^^^^^^ meta.statement.select.sql - meta.string
--                   ^ - meta.statement
--     ^^ punctuation.definition.string.begin.sql
--          ^^ punctuation.definition.string.end.sql
--             ^^^^ keyword.other.sql
--                   ^ punctuation.terminator.statement.sql

-- <quote symbol> with escaped quotes
SELECT \'it\'\'s\' FROM t;
-- <- meta.statement.select.sql - meta.string
-- ^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^^^^^ meta.statement.select.sql meta.string.sql
--                ^^^^^^^ meta.statement.select.sql - meta.string
--                       ^ - meta.statement
--         ^^^^ constant.character.escape.sql
--              ^^ punctuation.definition.string.end.sql
--                 ^^^^ keyword.other.sql
--                       ^ punctuation.terminator.statement.sql

-- empty string with escaped quotes
SELECT \'\' FROM t;
-- <- meta.statement.select.sql - meta.string
-- ^^^^ meta.statement.select.sql - meta.string
--     ^^^^ meta.statement.select.sql meta.string.sql
--         ^^^^^^^ meta.statement.select.sql - meta.string
--                ^ - meta.statement
--     ^^ punctuation.definition.string.begin.sql
--       ^^ punctuation.definition.string.end.sql
--          ^^^^ keyword.other.sql
--                ^ punctuation.terminator.statement.sql

-- <like predicate> with escaped quotes
SELECT a FROM t WHERE b LIKE \'x%\' AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                 ^^^^^^ meta.statement.select.sql - meta.string
--                                       ^ - meta.statement
--                              ^ constant.other.wildcard.percent.sql
--                               ^^ punctuation.definition.string.end.sql - constant.character.escape
--                                  ^^^ keyword.operator.logical.sql
--                                       ^ punctuation.terminator.statement.sql

-- <like predicate> ESCAPE with escaped quotes
SELECT a FROM t WHERE b LIKE \'x!%\' ESCAPE \'!\' AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                  ^^^^^^^^ meta.statement.select.sql - meta.string
--                                          ^^^^^ meta.statement.select.sql meta.string.escape.sql
--                                               ^^^^^^ meta.statement.select.sql - meta.string
--                                                     ^ - meta.statement
--                                ^^ punctuation.definition.string.end.sql - constant.character.escape
--                                   ^^^^^^ keyword.operator.comparison.sql
--                                            ^ constant.character.escape.sql
--                                                ^^^ keyword.operator.logical.sql
--                                                     ^ punctuation.terminator.statement.sql

-- <like predicate> with an escaped quote in the pattern, with escaped quotes
SELECT a FROM t WHERE b LIKE \'x\\\'y\' ESCAPE \'!\' AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                     ^^^^^^^^ meta.statement.select.sql - meta.string
--                                             ^^^^^ meta.statement.select.sql meta.string.escape.sql
--                                                  ^^^^^^ meta.statement.select.sql - meta.string
--                                                        ^ - meta.statement
--                              ^^^^ constant.character.escape.sql
--                                      ^^^^^^ keyword.operator.comparison.sql
--                                               ^ constant.character.escape.sql
--                                                   ^^^ keyword.operator.logical.sql
--                                                        ^ punctuation.terminator.statement.sql

-- <like predicate> with the escape character before an escaped quote, with escaped quotes
SELECT a FROM t WHERE b LIKE \'x^\\\'y\' ESCAPE \'^\' AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                      ^^^^^^^^ meta.statement.select.sql - meta.string
--                                              ^^^^^ meta.statement.select.sql meta.string.escape.sql
--                                                   ^^^^^^ meta.statement.select.sql - meta.string
--                                                         ^ - meta.statement
--                              ^^^^^ constant.character.escape.sql
--                                       ^^^^^^ keyword.operator.comparison.sql
--                                                ^ constant.character.escape.sql
--                                                    ^^^ keyword.operator.logical.sql
--                                                         ^ punctuation.terminator.statement.sql

-- <like predicate> with a double quoted string <pattern>, with escaped quotes
SELECT a FROM t WHERE b LIKE \"x_\" ESCAPE \"!\" AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                 ^^^^^^^^ meta.statement.select.sql - meta.string
--                                         ^^^^^ meta.statement.select.sql meta.string.escape.sql
--                                              ^^^^^^ meta.statement.select.sql - meta.string
--                                                    ^ - meta.statement
--                           ^^ string.quoted.double.sql punctuation.definition.string.begin.sql
--                              ^ string.quoted.double.sql constant.other.wildcard.underscore.sql
--                               ^^ string.quoted.double.sql punctuation.definition.string.end.sql
--                                         ^^ string.quoted.double.sql punctuation.definition.string.begin.sql
--                                           ^ string.quoted.double.sql constant.character.escape.sql
--                                            ^^ string.quoted.double.sql punctuation.definition.string.end.sql
--                                               ^^^ keyword.operator.logical.sql
--                                                    ^ punctuation.terminator.statement.sql

-- <like predicate> with a <quote symbol> in the pattern
SELECT a FROM t WHERE b LIKE \'it\'\'s\' AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                      ^^^^^^ meta.statement.select.sql - meta.string
--                                            ^ - meta.statement
--                               ^^^^ string.quoted.single.sql constant.character.escape.sql
--                                    ^^ punctuation.definition.string.end.sql
--                                       ^^^ keyword.operator.logical.sql
--                                            ^ punctuation.terminator.statement.sql

-- <double quoted string> with escaped quotes
SELECT \"a b\", \"s\"\"t\" FROM `t`;
-- <- meta.statement.select.sql - meta.string
-- ^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^ meta.statement.select.sql meta.string.sql
--            ^^ meta.statement.select.sql - meta.string
--              ^^^^^^^^^^ meta.statement.select.sql meta.string.sql
--                        ^^^^^^^^^ meta.statement.select.sql - meta.string
--                                 ^ - meta.statement
--     ^^ punctuation.definition.string.begin.sql
--          ^^ punctuation.definition.string.end.sql
--                 ^^^^ constant.character.escape.sql
--                         ^^^^ keyword.other.sql
--                                 ^ punctuation.terminator.statement.sql

-- <like predicate> ESCAPE backslash with escaped backslashes
SELECT a FROM t WHERE b LIKE \'x\\%\' ESCAPE \'\\\\\' AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                   ^^^^^^^^ meta.statement.select.sql - meta.string
--                                           ^^^^^^^^ meta.statement.select.sql meta.string.escape.sql
--                                                   ^^^^^^ meta.statement.select.sql - meta.string
--                                                         ^ - meta.statement
--                              ^^^ constant.character.escape.sql
--                                             ^^^^ constant.character.escape.sql
--                                                    ^^^ keyword.operator.logical.sql
--                                                         ^ punctuation.terminator.statement.sql

-- <like predicate> default escape with escaped backslashes
SELECT a FROM t WHERE b LIKE \'x\\_\' AND c;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                   ^^^^^^ meta.statement.select.sql - meta.string
--                                         ^ - meta.statement
--                              ^^^ constant.character.escape.sql
--                                    ^^^ keyword.operator.logical.sql
--                                         ^ punctuation.terminator.statement.sql

-- <escape sequence> with escaped backslashes
SELECT \'a\\n b\\\'c\\\\\' FROM t;
-- <- meta.statement.select.sql - meta.string
-- ^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.string.sql
--                        ^^^^^^^ meta.statement.select.sql - meta.string
--                               ^ - meta.statement
--        ^^^ constant.character.escape.sql
--             ^^^^ constant.character.escape.sql
--                  ^^^^ constant.character.escape.sql
--                      ^^ punctuation.definition.string.end.sql
--                         ^^^^ keyword.other.sql
--                               ^ punctuation.terminator.statement.sql

-- <double quoted string> <escape sequence> with escaped backslashes
SELECT \"a\\\"b\\\\\" FROM t;
-- <- meta.statement.select.sql - meta.string
-- ^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^^^^^^^^ meta.statement.select.sql meta.string.sql
--                   ^^^^^^^ meta.statement.select.sql - meta.string
--                          ^ - meta.statement
--        ^^^^ constant.character.escape.sql
--             ^^^^ constant.character.escape.sql
--                 ^^ punctuation.definition.string.end.sql
--                    ^^^^ keyword.other.sql
--                          ^ punctuation.terminator.statement.sql
