-- SYNTAX TEST "Packages/SQL/AnsiSQL/tests/test_embed_sql_escapes.sublime-syntax"

-- <character string literal> with escaped quotes
SELECT \'x y\' FROM t;
-- <- meta.statement.select.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^ meta.statement.select.sql meta.string.sql
--            ^^^^^^^ meta.statement.select.sql - meta.string
--                   ^ - meta.statement
--     ^^ punctuation.definition.string.begin.sql
--          ^^ punctuation.definition.string.end.sql
--             ^^^^ keyword.other.sql
--                   ^ punctuation.terminator.statement.sql

-- <bit string literal> and <hex string literal> with escaped quotes and an invalid digit
SELECT X\'1g\', x FROM t;
-- <- meta.statement.select.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^ meta.statement.select.sql meta.string.sql
--            ^^^^^^^^^^ meta.statement.select.sql - meta.string
--                      ^ - meta.statement
--     ^ storage.type.string.sql
--         ^ invalid.illegal.not-a-hex-digit.sql
--          ^^ punctuation.definition.string.end.sql
--                ^^^^ keyword.other.sql

-- <quote symbol> with escaped quotes
SELECT \'it\'\'s\' FROM t;
-- <- meta.statement.select.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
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
--^^^^^ meta.statement.select.sql - meta.string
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
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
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
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                  ^^^^^^^^ meta.statement.select.sql - meta.string
--                                          ^^^^^ meta.statement.select.sql meta.string.escape.sql
--                                               ^^^^^^ meta.statement.select.sql - meta.string
--                                                     ^ - meta.statement
--                              ^^ string.quoted.single.sql constant.character.escape.sql
--                                ^^ punctuation.definition.string.end.sql - constant.character.escape
--                                   ^^^^^^ keyword.operator.comparison.sql
--                                            ^ constant.character.escape.sql
--                                                ^^^ keyword.operator.logical.sql
--                                                     ^ punctuation.terminator.statement.sql

-- <like predicate> with a <quote symbol> in the pattern
SELECT a FROM t WHERE b LIKE \'it\'\'s\' AND c;
-- <- meta.statement.select.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                      ^^^^^^ meta.statement.select.sql - meta.string
--                                            ^ - meta.statement
--                               ^^^^ string.quoted.single.sql constant.character.escape.sql
--                                    ^^ punctuation.definition.string.end.sql
--                                       ^^^ keyword.operator.logical.sql
--                                            ^ punctuation.terminator.statement.sql

-- <similar predicate> with an unterminated group and ESCAPE
SELECT a FROM t WHERE b SIMILAR TO \'(a!\' ESCAPE \'!\' AND c;
-- <- meta.statement.select.sql - meta.group.regexp
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group.regexp - meta.string
--                                 ^^ meta.statement.select.sql meta.string.like.sql - meta.group.regexp
--                                   ^^^ meta.statement.select.sql meta.string.like.sql meta.group.regexp.sql
--                                      ^^ meta.statement.select.sql meta.string.like.sql - meta.group
--                                        ^^^^^^^^ meta.statement.select.sql - meta.group - meta.string
--                                                ^^^^^ meta.statement.select.sql meta.string.escape.sql - meta.group
--                                                     ^^^^^^ meta.statement.select.sql - meta.group - meta.string
--                                                           ^ - meta.statement
--                                   ^ punctuation.section.group.begin.regexp.sql
--                                     ^ string.quoted.single.sql - constant.character.escape
--                                      ^^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^^^^ keyword.operator.comparison.sql
--                                                      ^^^ keyword.operator.logical.sql

-- <delimited identifier> with escaped quotes
SELECT \"a b\" FROM \"s\".\"t\";
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                             ^ - meta.statement
--     ^^ punctuation.definition.identifier.begin.sql
--          ^^ punctuation.definition.identifier.end.sql
--             ^^^^ keyword.other.sql
--                  ^^ punctuation.definition.identifier.begin.sql
--                           ^^ punctuation.definition.identifier.end.sql
--                             ^ punctuation.terminator.statement.sql

-- <doublequote symbol> with escaped quotes
SELECT \"a\"\"b\" FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                      ^ - meta.statement
--        ^^^^ constant.character.escape.sql
--             ^^ punctuation.definition.identifier.end.sql
--                ^^^^ keyword.other.sql
--                      ^ punctuation.terminator.statement.sql

-- <delimited identifier> with escaped quotes as function name
SELECT \"a\"\"b\"(1) FROM t;
-- <- meta.statement.select.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--               ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                  ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                         ^ - meta.statement
--        ^^^^ variable.function.sql constant.character.escape.sql
--             ^^ variable.function.sql punctuation.definition.identifier.end.sql
--                   ^^^^ keyword.other.sql
--                         ^ punctuation.terminator.statement.sql

-- <like predicate> ESCAPE backslash with escaped backslashes
SELECT a FROM t WHERE b LIKE \'x\\%\' ESCAPE \'\\\' AND c;
-- <- meta.statement.select.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                   ^^^^^^^^ meta.statement.select.sql - meta.string
--                                           ^^^^^^ meta.statement.select.sql meta.string.escape.sql
--                                                 ^^^^^^ meta.statement.select.sql - meta.string
--                                                       ^ - meta.statement
--                              ^^^ constant.character.escape.sql
--                                             ^^ constant.character.escape.sql
--                                                  ^^^ keyword.operator.logical.sql
--                                                       ^ punctuation.terminator.statement.sql

-- <like predicate> with the escape character '\' before a <quote symbol>, with escaped quotes
SELECT a FROM t WHERE b LIKE \'x\\\'\'y\' ESCAPE \'\\\' AND c;
-- <- meta.statement.select.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                       ^^^^^^^^ meta.statement.select.sql - meta.string
--                                               ^^^^^^ meta.statement.select.sql meta.string.escape.sql
--                                                     ^^^^^^ meta.statement.select.sql - meta.string
--                                                           ^ - meta.statement
--                              ^^ string.quoted.single.sql constant.character.escape.sql
--                                ^^^^ string.quoted.single.sql constant.character.escape.sql
--                                    ^ string.quoted.single.sql
--                                     ^^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^^^^^^ keyword.operator.comparison.sql
--                                                 ^^ string.quoted.single.sql constant.character.escape.sql
--                                                   ^^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                      ^^^ keyword.operator.logical.sql
--                                                           ^ punctuation.terminator.statement.sql

-- <Unicode character string literal> with escaped backslashes
SELECT U&\'a\\0041\\\\\' FROM t;
-- <- meta.statement.select.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.string.sql
--                      ^^^^^^^ meta.statement.select.sql - meta.string
--                             ^ - meta.statement
--          ^^^^^^ constant.character.escape.sql
--                ^^^^ constant.character.escape.sql
--                    ^^ punctuation.definition.string.end.sql
--                       ^^^^ keyword.other.sql
--                             ^ punctuation.terminator.statement.sql

-- <Unicode escape specifier> UESCAPE backslash with escaped backslashes
SELECT U&\'a\\0041\' UESCAPE \'\\\' FROM t;
-- <- meta.statement.select.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^^^^^^^ meta.statement.select.sql meta.string.sql
--                  ^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^ meta.statement.select.sql meta.string.sql
--                                 ^^^^^^^ meta.statement.select.sql - meta.string
--                                        ^ - meta.statement
--          ^^^^^^ constant.character.escape.sql
--                   ^^^^^^^ keyword.other.sql
--                               ^^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^^^^ keyword.other.sql
--                                        ^ punctuation.terminator.statement.sql
