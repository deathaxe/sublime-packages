-- SYNTAX TEST "Packages/SQL/SQLite.sublime-syntax"

-- ----------------------------------------------------------------------------
-- Comments
-- ----------------------------------------------------------------------------

-- -- <character> ...
-- comment
-- <- comment.line.double-dash.sql punctuation.definition.comment.sql
-- ^^^^^^^^^ comment.line.double-dash.sql

-- /* <character> ... */
    /* block */
--  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--    ^^^^^^^ comment.block.sql - punctuation
--           ^^ comment.block.sql punctuation.definition.comment.end.sql

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- <literal value> ::= <numeric literal> | <string literal> | <blob literal> | NULL
SELECT 12, 1_000, 1.5e-3, .5, 0x1F, 'it''s', x'1A', NULL, -2;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                  ^^^^^^^ meta.statement.select.sql meta.string.sql
--                                         ^^ meta.statement.select.sql - meta.string
--                                           ^^^^^ meta.statement.select.sql meta.string.sql
--                                                ^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                          ^ - meta.statement
--     ^^ constant.numeric.value.sql
--         ^^^^^ constant.numeric.value.sql
--                            ^^^^ constant.numeric
--                                     ^^ constant.character.escape.sql
--                                                  ^^^^ constant.language.null.sql

-- <literal value> ::= TRUE | FALSE | CURRENT_TIME | CURRENT_DATE | CURRENT_TIMESTAMP
SELECT TRUE, FALSE, CURRENT_TIME, CURRENT_DATE, CURRENT_TIMESTAMP;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call.identifier
--                  ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql
--                              ^^ meta.statement.select.sql - meta.function-call.identifier
--                                ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql
--                                            ^^ meta.statement.select.sql - meta.function-call.identifier
--                                              ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql
--                                                               ^ - meta.statement - meta.function-call.identifier
--     ^^^^ constant.language.boolean
--           ^^^^^ constant.language.boolean
--                  ^^^^^^^^^^^^ support.function.scalar.sql
--                                ^^^^^^^^^^^^ support.function.scalar.sql
--                                              ^^^^^^^^^^^^^^^^^ support.function.scalar.sql

-- (no keyword of SQLite: user, current_user and session_user are column names)
SELECT user, current_user, session_user FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
--     ^^^^ variable.name.column.sql
--           ^^^^^^^^^^^^ variable.name.column.sql
--                         ^^^^^^^^^^^^ variable.name.column.sql

-- <identifier> ::= " <character> ... " | ` <character> ... ` | '[' <character> ... ']'
SELECT "a b", `c``d`, [e f], g$h FROM [my table];
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                              ^ - meta.statement
--     ^ punctuation.definition.identifier.begin.sql
--      ^^^^ variable.name.column.sql
--            ^ punctuation.definition.identifier.begin.sql
--              ^^ constant.character.escape.sql
--                    ^ punctuation.definition.identifier.begin.sql
--                        ^ punctuation.definition.identifier.end.sql
--                           ^^^ variable.name.column.sql
--                                     ^^^^^^^^ variable.name.table.sql

-- <result column> ::= <expression> [ AS <column alias> ] (a string as alias)
SELECT 1 AS 'total', 2 AS [x y], 3 AS `z`;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
--       ^^ keyword.operator.assignment.as.sql
--           ^^^^^ variable.name.column.sql
--                         ^^^ variable.name.column.sql
--                                     ^ variable.name.column.sql

-- <bind parameter> ::= ? | ? <number> | : <name> | @ <name> | $ <name> | # <name>
SELECT ?, ?12, :a, @b, $c, $d::e(f), #g FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
--     ^ variable.parameter.sql
--        ^^^ variable.parameter.sql
--             ^^ variable.parameter.sql
--                 ^^ variable.parameter.sql
--                 ^ punctuation.definition.variable.sql
--                     ^^ variable.parameter.sql
--                         ^^^^^^^^ variable.parameter.sql
--                                   ^^ variable.parameter.sql

-- <binary operator> ::= '||' | '->' | '->>' | * | / | % | + | - | & | '|' | '<<' | '>>'
SELECT a || b -> '$.c' ->> 'd', e % 2, f & 1 | 2 << 3 >> 4, ~g;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--               ^^^^^ meta.statement.select.sql meta.string.sql
--                    ^^^^^ meta.statement.select.sql - meta.string
--                         ^^^ meta.statement.select.sql meta.string.sql
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                            ^ - meta.statement
--       ^^ keyword.operator.concatenation.sql
--            ^^ keyword.operator.sql
--                     ^^^ keyword.operator.sql
--                                ^ keyword.operator.arithmetic.sql
--                                       ^ keyword.operator.bitwise.sql
--                                           ^ keyword.operator.bitwise.sql
--                                               ^^ keyword.operator.bitwise.sql
--                                                    ^^ keyword.operator.bitwise.sql
--                                                          ^ keyword.operator.bitwise.sql

-- <binary operator> ::= '<' | '>' | '<=' | '>=' | = | == | '!=' | '<>' | AND | OR ; <unary operator> ::= NOT
SELECT a == b AND c != d OR NOT e <> f;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                    ^ - meta.statement
--       ^^ keyword.operator.comparison.sql
--            ^^^ keyword.operator.logical.sql
--                  ^^ keyword.operator.comparison.sql
--                       ^^ keyword.operator.logical.sql
--                          ^^^ keyword.operator.logical.sql
--                                ^^ keyword.operator.comparison.sql

-- <expression> { ISNULL | NOTNULL | NOT NULL } | <expression> IS [ NOT ] [ DISTINCT FROM ] <expression>
SELECT a ISNULL, b NOTNULL, c NOT NULL, d IS NOT DISTINCT FROM e;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                              ^ - meta.statement
--       ^^^^^^ keyword.operator.comparison.sql
--                 ^^^^^^^ keyword.operator.comparison.sql
--                                        ^^ keyword.operator.comparison.sql
--                                               ^^^^^^^^ keyword.operator.comparison.sql
--                                                        ^^^^ keyword.operator.comparison.sql

-- <expression> [ NOT ] { LIKE | GLOB | REGEXP | MATCH } <expression> [ ESCAPE <expression> ]
SELECT a LIKE 'x!%' ESCAPE '!', b NOT GLOB '*[a-z]?', c REGEXP 'd', e MATCH 'f' FROM t;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.string
--            ^^^^^ meta.statement.select.sql meta.string.like.sql
--                 ^^^^^^^^ meta.statement.select.sql - meta.string
--                         ^^^ meta.statement.select.sql meta.string.escape.sql
--                            ^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                         ^^ meta.statement.select.sql meta.string.glob.sql - meta.set.regexp
--                                           ^^^^^ meta.statement.select.sql meta.string.glob.sql meta.set.regexp.sql
--                                                ^^ meta.statement.select.sql meta.string.glob.sql - meta.set.regexp
--                                                  ^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                             ^^^ meta.statement.select.sql meta.string.sql
--                                                                ^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                          ^^^ meta.statement.select.sql meta.string.sql
--                                                                             ^^^^^^^ meta.statement.select.sql - meta.string
--                                                                                    ^ - meta.statement
--       ^^^^ keyword.operator.comparison.sql
--                  ^^^^^^ keyword.operator.comparison.sql
--                                    ^^^^ keyword.operator.comparison.sql
--                                          ^ constant.other.wildcard.asterisk.sql
--                                                ^ constant.other.wildcard.questionmark.sql
--                                                      ^^^^^^ keyword.operator.comparison.sql
--                                                                    ^^^^^ keyword.operator.comparison.sql
--                                                                              ^^^^ keyword.other.sql
--                                                                                   ^ variable.name.table.sql

-- <expression> [ NOT ] GLOB <string literal> '||' <expression>
SELECT a FROM t WHERE b GLOB 'a*' || c || '?' AND d;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^ meta.statement.select.sql meta.string.glob.sql
--                               ^^^^^^^^^ meta.statement.select.sql - meta.string
--                                        ^^^ meta.statement.select.sql meta.string.glob.sql
--                                           ^^^^^^ meta.statement.select.sql - meta.string
--                                                 ^ - meta.statement
--                             ^ constant.other.wildcard.asterisk.sql
--                                ^^ keyword.operator.concatenation.sql
--                                   ^ variable.name.column.sql
--                                     ^^ keyword.operator.concatenation.sql
--                                         ^ constant.other.wildcard.questionmark.sql
--                                            ^^^ keyword.operator.logical.sql

-- <expression> GLOB <expression> '||' <string literal> (incomplete)
SELECT a FROM t WHERE b GLOB c ||
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
    '[0-9]' ORDER BY d;
-- <- meta.statement.select.sql - meta.string
-- ^ meta.statement.select.sql - meta.string
--  ^ meta.statement.select.sql meta.string.glob.sql - meta.set.regexp
--   ^^^^^ meta.statement.select.sql meta.string.glob.sql meta.set.regexp.sql
--        ^ meta.statement.select.sql meta.string.glob.sql - meta.set.regexp
--         ^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                    ^ - meta.statement
--          ^^^^^ keyword.other.sql

-- (like, glob, regexp and match are functions before a bracket)
SELECT like(a, b), glob(c, d), replace(e, 'f', 'g');
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--         ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--               ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                 ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                     ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                           ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                             ^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                    ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string - meta.function-call.identifier
--                                        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                           ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                             ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                                ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                 ^ - meta.statement - meta.group - meta.function-call.arguments
--     ^^^^ support.function.sql
--                 ^^^^ support.function.sql
--                             ^^^^^^^ support.function.sql

-- <expression> [ NOT ] IN [ <schema name> . ] <table name>
SELECT a IN t, b NOT IN s.u, c IN (1, 2), d IN json_each(e) FROM v;
-- <- meta.statement.select.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                ^^^^^^ meta.statement.select.sql meta.group.sql
--                                      ^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.identifier
--                                             ^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                      ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                         ^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                                                ^ - meta.statement
--       ^^ keyword.operator.comparison.sql
--          ^ variable.name.table.sql
--                      ^ variable.name.database.sql
--                        ^ variable.name.table.sql
--                                             ^^^^^^^^^ support.function.sql

-- CAST ( <expression> AS <type name> )
SELECT CAST(a AS UNSIGNED BIG INT), CAST(b AS VARYING CHARACTER(9)), CAST(c AS any);
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--         ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                  ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                      ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.parens - meta.function-call.identifier
--                                                             ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.parens.sql
--                                                                ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.parens
--                                                                 ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                                                   ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                                       ^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                                                 ^ - meta.statement - meta.group - meta.function-call.arguments
--     ^^^^ support.function.sql
--               ^^^^^^^^^^^^^^^^ storage.type.sql
--                                            ^^^^^^^^^^^^^^^^^ storage.type.sql
--                                                                             ^^^ storage.type.sql

-- <function call> ::= <function name> ( [ DISTINCT ] <expression> [ <order by clause> ] ) [ <filter clause> ] [ <over clause> ]
SELECT count(DISTINCT a) FILTER (WHERE b), group_concat(c, ',' ORDER BY d) OVER w, my_fn(e) FROM t;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--          ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                      ^^^^^^^^ meta.statement.select.sql - meta.group - meta.aggregate-filter - meta.function-call.arguments
--                              ^^^^^^^^^ meta.statement.select.sql meta.aggregate-filter.sql meta.group.sql
--                                       ^^ meta.statement.select.sql - meta.aggregate-filter - meta.group - meta.function-call.identifier
--                                         ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                     ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string - meta.function-call.identifier
--                                                         ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                                            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                                        ^^^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                                                                 ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                                                      ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                                                         ^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                                                                                ^ - meta.statement
--     ^^^^^ support.function
--           ^^^^^^^^ keyword.other.sql
--                       ^^^^^^ keyword.other.sql
--                                         ^^^^^^^^^^^^ support.function
--                                                             ^^^^^ keyword.other.sql
--                                                                   ^^ keyword.other.sql
--                                                                         ^^^^ keyword.other.sql
--                                                                                 ^^^^^ variable.function.sql

-- <function call> (built-in functions of SQLite)
SELECT substr(a, 1), ifnull(b, 0), iif(c, 1, 2), json_extract(d, '$'), unixepoch(), total_changes();
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--           ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                 ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                   ^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                         ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                               ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                 ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                    ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                             ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                               ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                           ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string - meta.function-call.identifier
--                                                               ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                                                  ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                                   ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                                                     ^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                                              ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                                                ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                                                                  ^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                                                               ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                                                                 ^ - meta.statement - meta.group - meta.function-call.arguments
--     ^^^^^^ support.function.sql
--                   ^^^^^^ support.function.sql
--                                 ^^^ support.function.sql
--                                               ^^^^^^^^^^^^ support.function.sql
--                                                                     ^^^^^^^^^ support.function.sql
--                                                                                  ^^^^^^^^^^^^^ support.function.sql

-- CASE [ <expression> ] { WHEN <expression> THEN <expression> } ... [ ELSE <expression> ] END
SELECT CASE a WHEN 1 THEN 2 ELSE 3 END, EXISTS (SELECT 1);
-- <- meta.statement.select.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                             ^ meta.statement.select.sql meta.group.sql
--                                              ^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                      ^ meta.statement.select.sql meta.group.sql
--                                                       ^ - meta.statement - meta.group
--     ^^^^ keyword.control.conditional.case.sql
--            ^^^^ keyword.control.conditional.when.sql
--                   ^^^^ keyword.control.conditional.then.sql
--                          ^^^^ keyword.control.conditional.else.sql
--                                 ^^^ keyword.control.conditional.end.sql
--                                      ^^^^^^ support.function.sql

-- <raise function> ::= RAISE ( IGNORE ) | RAISE ( { ROLLBACK | ABORT | FAIL } , <expression> )
SELECT RAISE(IGNORE), raise(ROLLBACK, 'a'), RAISE(ABORT, 'b'), RAISE(FAIL, 'c');
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--          ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                  ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                    ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string - meta.function-call.identifier
--                                    ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                       ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                        ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                          ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                               ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string - meta.function-call.identifier
--                                                       ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                                          ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                           ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                                             ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                                  ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string - meta.function-call.identifier
--                                                                         ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                                                            ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                                             ^ - meta.statement - meta.group - meta.function-call.arguments
--     ^^^^^ support.function.sql
--           ^^^^^^ storage.modifier.sqlite
--                          ^^^^^^^^ storage.modifier.sqlite
--                                                ^^^^^ storage.modifier.sqlite
--                                                                   ^^^^ storage.modifier.sqlite

-- <identifier> (words of other dialects' statements are names)
SELECT grant, merge, truncate, revoke, fetch, only, lateral FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                ^ - meta.statement
--     ^^^^^ variable.name.column.sql
--            ^^^^^ variable.name.column.sql
--                   ^^^^^^^^ variable.name.column.sql
--                             ^^^^^^ variable.name.column.sql
--                                     ^^^^^ variable.name.column.sql
--                                            ^^^^ variable.name.column.sql
--                                                  ^^^^^^^ variable.name.column.sql

-- <expression> [ NOT ] BETWEEN <expression> AND <expression> ; <literal> ::= X'...' | 1e3
SELECT a NOT BETWEEN 1E3 AND X'0F';
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^ meta.statement.select.sql meta.string.sql
--                                ^ - meta.statement - meta.string
--       ^^^ keyword.operator.logical.sql
--           ^^^^^^^ keyword.operator.comparison.sql
--                   ^^^ constant.numeric
--                       ^^^ keyword.operator.comparison.sql

-- <function call> ::= <function name> ( ... ) WITHIN GROUP ( ORDER BY <expression> )
SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY a), max(b) OVER (ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING) FROM t;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                    ^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                         ^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                       ^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                   ^^ meta.statement.select.sql - meta.group - meta.function-call.identifier
--                                                     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                           ^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                                           ^^^^^^^ meta.statement.select.sql - meta.group
--                                                                                                                  ^ - meta.statement
--                          ^^^^^^ keyword.other.sql
--                                 ^^^^^ keyword.other.sql
--                                                                                                 ^^^^^^^^^ keyword.other.sql

-- RAISE ( IGNORE )
SELECT RAISE (IGNORE), RAISE(x) FROM t;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--           ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                   ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                     ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                          ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                             ^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                    ^ - meta.statement
--           ^ punctuation.section.arguments.begin.sql
--            ^^^^^^ storage.modifier.sqlite
--                           ^ variable.name.column.sql
--                              ^^^^ keyword.other.sql

-- <expression> IN /*c*/ <table name>
SELECT a IN /*c*/ t FROM u;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--          ^^^^^ comment.block.sql
--                ^ variable.name.table.sql

-- <expression> GLOB /*c*/ <string literal>
SELECT b GLOB /*c*/ 'x''?' FROM u;
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^^^^^ meta.statement.select.sql meta.string.glob.sql
--                        ^^^^^^^ meta.statement.select.sql - meta.string
--                               ^ - meta.statement
--            ^^^^^ comment.block.sql
--                    ^^ constant.character.escape.sql
--                      ^ constant.other.wildcard.questionmark.sql

-- parameters ( @<name> | $<name> ) followed by comments
SELECT @a--c
-- <- meta.statement.select.sql
-- ^^^^^^^^^ meta.statement.select.sql
--     ^ punctuation.definition.variable.sql
--       ^^^ comment.line - variable
    , $b::c(1)/*d*/ FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--            ^^^^^ comment.block.sql - variable

-- $<name> [ ( <suffix> ) ] (followed by an alias or a comment)
SELECT $a(1)b, $e--c
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^ punctuation.definition.variable.sql
--          ^ - variable.parameter
FROM t;
-- <- meta.statement.select.sql
-- ^^^ meta.statement.select.sql
--    ^ - meta.statement

-- <aggregate function> (one of each line of the list)
SELECT avg(a), median(a), total(a) FROM t;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--           ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--             ^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                   ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                      ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                        ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                             ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                ^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                       ^ - meta.statement
--     ^^^ support.function.aggregate.sql
--             ^^^^^^ support.function.aggregate.sql
--                        ^^^^^ support.function.aggregate.sql

-- <scalar function> (one of each line of the list)
SELECT abs(a), ceiling(a), cume_dist(), ltrim(a), pi(), sqlite_version(), version FROM t;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--           ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--             ^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                    ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                       ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                         ^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                  ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                    ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                      ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                           ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                              ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                                ^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                  ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                    ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                                      ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                                    ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                                      ^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                                                                      ^ - meta.statement
--     ^^^ support.function.sql
--             ^^^^^^^ support.function.sql
--                         ^^^^^^^^^ support.function.sql
--                                      ^^^^^ support.function.sql
--                                                ^^ support.function.sql
--                                                      ^^^^^^^^^^^^^^ support.function.sql
--                                                                        ^^^^^^^ variable.name.column.sql

-- sqlite_<function> (names of the list spread over lines)
SELECT sqlite_compileoption_get(1), sqlite_source_id() FROM t;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                             ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                  ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                  ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                    ^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                                           ^ - meta.statement
--     ^^^^^^^^^^^^^^^^^^^^^^^^ support.function.sql
--                                  ^^^^^^^^^^^^^^^^ support.function.sql

-- <qualified name> ::= "name" | `name` | [name]
SELECT "s".a, `t`.b, [u].c FROM `v`.[w];
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                     ^ - meta.statement
--      ^ variable.name
--             ^ variable.name
--                    ^ variable.name
--                               ^ variable.name.database.sql
--                                   ^ variable.name.table.sql

-- reserved words are no names (one of each line of the list)
SELECT add, collate, distinct, having, nothing, returning, unique FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                      ^ - meta.statement
--     ^^^ - variable
--          ^^^^^^^ - variable
--                   ^^^^^^^^ - variable
--                             ^^^^^^ - variable
--                                     ^^^^^^^ - variable
--                                              ^^^^^^^^^ - variable
--                                                         ^^^^^^ - variable

-- [name] (comment characters within brackets)
SELECT [a--b], [c/*d] FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^ - meta.statement
--      ^^^^ variable.name.column.sql
--                    ^^^^ keyword.other.sql

-- [name] . <column name>
SELECT [u].c FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement
--      ^ variable.name.table.sql

-- reserved words are no names
SELECT deferrable, foreign, index, transaction, using, values FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                  ^ - meta.statement
--     ^^^^^^^^^^ - variable
--                 ^^^^^^^ - variable
--                          ^^^^^ - variable
--                                 ^^^^^^^^^^^ - variable

-- $<name> (followed by a comment)
SELECT $e/*c*/ FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--       ^^^^^ comment.block.sql - variable

-- reserved words are no names (clause words)
SELECT a, using, values FROM t;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                            ^ - meta.statement
--        ^^^^^ - variable
--               ^^^^^^ - variable

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLE [ <schema name> . ] <table name> RENAME TO <new table name>
ALTER TABLE s.t RENAME TO u;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                         ^ - meta.statement - meta.table
-- ^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.database.sql
--            ^ variable.name.table.sql
--              ^^^^^^ keyword.other.verb.sql
--                     ^^ keyword.other.sql
--                        ^ variable.name.other.sql
--                         ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> RENAME [ COLUMN ] <column name> TO <new column name>
ALTER TABLE t RENAME COLUMN a TO b; ALTER TABLE t RENAME c TO d;
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                ^^ - meta.statement - meta.table
--                                  ^^^^^^ meta.statement.alter.sql - meta.table
--                                        ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                             ^ - meta.statement - meta.table
--                   ^^^^^^ keyword.other.noun.sql
--                          ^ variable.name.column.sql
--                            ^^ keyword.other.sql
--                               ^ variable.name.column.sql
--                                                       ^ variable.name.column.sql
--                                                            ^ variable.name.column.sql

-- ALTER TABLE <table name> ADD [ COLUMN ] <column definition>
ALTER TABLE t ADD COLUMN a VARCHAR(10) NOT NULL DEFAULT 'x';
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.parens
--                                ^^^^ meta.statement.alter.sql meta.table.sql meta.parens.sql
--                                    ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.parens - meta.string
--                                                      ^^^ meta.statement.alter.sql meta.table.sql meta.string.sql
--                                                         ^ - meta.statement - meta.table - meta.string
--            ^^^ keyword.other.verb.sql
--                ^^^^^^ keyword.other.noun.sql
--                       ^ entity.name.column.sql
--                         ^^^^^^^ storage.type.sql
--                                     ^^^ keyword.operator.logical.sql
--                                         ^^^^ constant.language.null.sql
--                                              ^^^^^^^ keyword.other.sql

-- ALTER TABLE <table name> DROP [ COLUMN ] <column name>
ALTER TABLE t DROP COLUMN a; ALTER TABLE t DROP b;
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                         ^^ - meta.statement - meta.table
--                           ^^^^^^ meta.statement.alter.sql - meta.table
--                                 ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                               ^ - meta.statement - meta.table
--            ^^^^ keyword.other.verb.sql
--                        ^ variable.name.column.sql
--                                              ^ variable.name.column.sql

-- ALTER TABLE <table name> ADD [ CONSTRAINT <constraint name> ] CHECK ( <expression> ) [ <conflict clause> ]
ALTER TABLE t ADD CONSTRAINT c CHECK (a > 0) ON CONFLICT ABORT;
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                                   ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                          ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                                                            ^ - meta.statement - meta.table
--                ^^^^^^^^^^ keyword.other.noun.sql
--                           ^ entity.name.constraint.sql
--                             ^^^^^ keyword.other.verb.sql
--                                           ^^ keyword.other.sql
--                                              ^^^^^^^^ keyword.other.sql
--                                                       ^^^^^ storage.modifier.sqlite

-- ALTER TABLE <table name> DROP CONSTRAINT <constraint name>
ALTER TABLE t DROP CONSTRAINT c;
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                             ^ - meta.statement - meta.table
--                 ^^^^^^^^^^ keyword.other.noun.sql
--                            ^ variable.name.constraint.sql

-- ALTER TABLE <table name> ALTER [ COLUMN ] <column name> { DROP NOT NULL | SET NOT NULL [ <conflict clause> ] }
ALTER TABLE t ALTER COLUMN a SET NOT NULL ON CONFLICT FAIL; ALTER TABLE t ALTER b DROP NOT NULL;
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                        ^^ - meta.statement - meta.table
--                                                          ^^^^^^ meta.statement.alter.sql - meta.table
--                                                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                                                             ^ - meta.statement - meta.table
--            ^^^^^ keyword.other.verb.sql
--                         ^ variable.name.column.sql
--                           ^^^ keyword.other.verb.sql
--                                                    ^^^^ storage.modifier.sqlite
--                                                                              ^ variable.name.column.sql
--                                                                                ^^^^ keyword.other.verb.sql

-- (incomplete statement)
ALTER TABLE t ADD COLUMN
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.alter
-- ^^^^^ meta.statement.select.sql - meta.statement.alter
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql
--     ^ constant.numeric.value.sql
ALTER TABLE t RENAME
-- <- meta.statement.alter.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
; SELECT 1;
-- <- - meta.statement
-- ^^^^^^^ meta.statement.select.sql
--        ^ - meta.statement
-- ^^^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- ANALYZE statements
-- ----------------------------------------------------------------------------

-- ANALYZE [ <schema name> | [ <schema name> . ] <table or index name> ]
ANALYZE; ANALYZE main; ANALYZE main.t;
-- <- meta.statement.analyze.sql keyword.other.verb.sql
-- ^^^^ meta.statement.analyze.sql
--     ^^ - meta.statement
--       ^^^^^^^^^^^^ meta.statement.analyze.sql
--                   ^^ - meta.statement
--                     ^^^^^^^^^^^^^^ meta.statement.analyze.sql
--                                   ^ - meta.statement
-- ^^^^ keyword.other.verb.sql
--               ^^^^ variable.name.other.sql
--                             ^^^^ variable.name.database.sql
--                                  ^ variable.name.other.sql

-- (incomplete statement)
ANALYZE main.
-- <- meta.statement.analyze.sql
-- ^^^^^^^^^^ meta.statement.analyze.sql
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.sql
-- ^^^^^^^^^^ meta.statement.delete.sql
--           ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- <statement> ; (comments next to the statement)
ANALYZE main /*c*/ ;
-- <- meta.statement.analyze.sql
-- ^^^^^^^^^^ meta.statement.analyze.sql
--           ^^^^^^^ - meta.statement
--           ^^^^^ comment.block.sql

-- comments adjacent to a name
ANALYZE main/*c*/
-- <- meta.statement.analyze.sql
-- ^^^^^^^^^ meta.statement.analyze.sql
--          ^^^^^ - meta.statement
--          ^^^^^ comment.block.sql
;

-- ----------------------------------------------------------------------------
-- ATTACH statements
-- ----------------------------------------------------------------------------

-- ATTACH [ DATABASE ] <expression> AS <schema name> [ KEY <expression> ]
ATTACH DATABASE 'x.db' AS aux KEY 'secret';
-- <- meta.statement.attach.sql keyword.other.verb.sql - meta.string
-- ^^^^^^^^^^^^^ meta.statement.attach.sql - meta.string
--              ^^^^^^ meta.statement.attach.sql meta.string.sql
--                    ^^^^^^^^^^^^ meta.statement.attach.sql - meta.string
--                                ^^^^^^^^ meta.statement.attach.sql meta.string.sql
--                                        ^ - meta.statement - meta.string
-- ^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--                     ^^ keyword.operator.assignment.as.sql
--                        ^^^ entity.name.database.sql
--                            ^^^ keyword.other.sql

-- ATTACH <expression> AS <schema name>
ATTACH ':mem' || 'ory:' AS m;
-- <- meta.statement.attach.sql - meta.string
-- ^^^^ meta.statement.attach.sql - meta.string
--     ^^^^^^ meta.statement.attach.sql meta.string.sql
--           ^^^^ meta.statement.attach.sql - meta.string
--               ^^^^^^ meta.statement.attach.sql meta.string.sql
--                     ^^^^^ meta.statement.attach.sql - meta.string
--                          ^ - meta.statement
--            ^^ keyword.operator.concatenation.sql
--                         ^ entity.name.database.sql

-- (incomplete statement)
ATTACH DATABASE x AS
-- <- meta.statement.attach.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.attach.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql
-- ^^^^^ meta.statement.select.sql
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- comments adjacent to a name
ATTACH 'x' AS aux/*c*/
-- <- meta.statement.attach.sql - meta.string
-- ^^^^ meta.statement.attach.sql - meta.string
--     ^^^ meta.statement.attach.sql meta.string.sql
--        ^^^^^^^^^^^^ meta.statement.attach.sql - meta.string
--               ^^^^^ comment.block.sql
;

-- ----------------------------------------------------------------------------
-- BEGIN statements
-- ----------------------------------------------------------------------------

-- BEGIN [ DEFERRED | IMMEDIATE | EXCLUSIVE ] [ TRANSACTION [ <transaction name> ] ]
BEGIN; BEGIN DEFERRED; BEGIN IMMEDIATE TRANSACTION; BEGIN EXCLUSIVE TRANSACTION tx;
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
-- ^^ meta.block.sql - meta.statement
--   ^^ - meta.statement - meta.block
--     ^^^^^^ meta.block.sql - meta.statement
--           ^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--                   ^^ - meta.statement - meta.block
--                     ^^^^^^ meta.block.sql - meta.statement
--                           ^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--                                                ^^ - meta.statement - meta.block
--                                                  ^^^^^^ meta.block.sql - meta.statement
--                                                        ^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--                                                                                ^ - meta.statement - meta.block
-- ^^ keyword.other.verb.sql
--           ^^^^^^^^ storage.modifier.sql
--                           ^^^^^^^^^ storage.modifier.sql
--                                     ^^^^^^^^^^^ keyword.other.noun.sql
--                                                        ^^^^^^^^^ storage.modifier.sqlite
--                                                                              ^^ variable.name.transaction.sql

-- (incomplete statement)
BEGIN IMMEDIATE
-- <- meta.block.sql - meta.statement
-- ^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
UPDATE t SET a = 1;
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.statement.transaction
-- ^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.statement.transaction
--                ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- BEGIN TRANSACTION
BEGIN TRANSACTION;
-- <- meta.block.sql - meta.statement
-- ^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--               ^ - meta.statement - meta.block
--    ^^^^^^^^^^^ keyword.other.noun.sql

-- ----------------------------------------------------------------------------
-- COMMIT statements
-- ----------------------------------------------------------------------------

-- { COMMIT | END } [ TRANSACTION [ <transaction name> ] ]
COMMIT; COMMIT TRANSACTION tx; END; END TRANSACTION;
-- <- meta.block.sql meta.statement.commit.sql keyword.other.verb.sql
-- ^^^ meta.block.sql meta.statement.commit.sql
--    ^^ - meta.statement - meta.block
--      ^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                           ^^ - meta.statement - meta.block
--                             ^^^ meta.block.sql meta.statement.commit.sql
--                                ^^ - meta.statement - meta.block
--                                  ^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                                                 ^ - meta.statement - meta.block
-- ^^^ keyword.other.verb.sql
--             ^^^^^^^^^^^ keyword.other.noun.sql
--                         ^^ variable.name.transaction.sql
--                             ^^^ keyword.other.verb.sql
--                                      ^^^^^^^^^^^ keyword.other.noun.sql

-- (incomplete statement)
COMMIT TRANSACTION
-- <- meta.block.sql meta.statement.commit.sql
-- ^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.sql
-- ^^^^^^^^^^ meta.statement.delete.sql
--           ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- COMMIT TRANSACTION <transaction name> (with comments)
COMMIT TRANSACTION /*c*/ tx/*d*/
-- <- meta.block.sql meta.statement.commit.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                 ^^^^^ comment.block.sql
--                       ^^ variable.name.transaction.sql
--                         ^^^^^ comment.block.sql - variable
;

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

-- CREATE [ UNIQUE ] INDEX [ IF NOT EXISTS ] [ <schema name> . ] <index name> ON <table name> ( <indexed column> [ , ... ] ) [ WHERE <expression> ]
CREATE UNIQUE INDEX IF NOT EXISTS s.i ON t (a COLLATE nocase DESC, lower(b)) WHERE a > 0;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
-- ^^^^^^^^^^^ meta.statement.create.sql - meta.index
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                                         ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call.identifier
--                                                                 ^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.identifier.sql - meta.function-call.arguments
--                                                                      ^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                                         ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call.arguments
--                                                                          ^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                                                                                      ^ - meta.statement - meta.index
-- ^^^ keyword.other.verb.sql
--     ^^^^^^ storage.modifier.sql
--            ^^^^^ keyword.other.noun.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^ keyword.operator.logical.sql
--                         ^^^^^^ support.function.sql
--                                ^ variable.name.database.sql
--                                  ^ entity.name.index.sql
--                                    ^^ keyword.other.sql
--                                       ^ variable.name.table.sql
--                                          ^ variable.name.column.sql
--                                            ^^^^^^^ keyword.other.sql
--                                                    ^^^^^^ constant.other.sql
--                                                           ^^^^ keyword.other.sql
--                                                                 ^^^^^ support.function
--                                                                           ^^^^^ keyword.other.sql

-- <indexed column> ::= <expression> [ COLLATE <collation name> ] [ ASC | DESC ]
CREATE INDEX i ON t (a ASC, b COLLATE rtrim ASC);
-- <- meta.statement.create.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                                              ^ - meta.statement - meta.index - meta.group
--                     ^^^ keyword.other.sql
--                                    ^^^^^ constant.other.sql
--                                          ^^^ keyword.other.sql

-- (incomplete statement)
CREATE UNIQUE INDEX i ON
-- <- meta.statement.create.sql - meta.index
-- ^^^^^^^^^^^ meta.statement.create.sql - meta.index
--            ^^^^^^^^^^ meta.statement.create.sql meta.index.sql
DROP INDEX i;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^ meta.statement.drop.sql meta.index.sql
--          ^ - meta.statement - meta.index
-- ^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE [ TEMP | TEMPORARY ] TABLE [ IF NOT EXISTS ] [ <schema name> . ] <table name> ( <column definition> [ , ... ] ) [ <table options> ]
CREATE TEMP TABLE IF NOT EXISTS s.t (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT) WITHOUT ROWID, STRICT;
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^ meta.statement.create.sql - meta.table
--          ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                   ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                                                                         ^ - meta.statement - meta.table
--     ^^^^ storage.modifier.sql
--          ^^^^^ keyword.other.noun.sql
--                              ^ variable.name.database.sql
--                                ^ entity.name.table.sql
--                                   ^^ entity.name.column.sql
--                                      ^^^^^^^ storage.type.sql
--                                              ^^^^^^^ keyword.other.sql
--                                                      ^^^ keyword.other.sql
--                                                          ^^^^^^^^^^^^^ storage.modifier.sqlite
--                                                                         ^^^^ entity.name.column.sql
--                                                                              ^^^^ storage.type.sql
--                                                                                    ^^^^^^^ keyword.other.sql
--                                                                                            ^^^^^ storage.modifier.sqlite
--                                                                                                   ^^^^^^ storage.modifier.sqlite

-- <column definition> ::= <column name> [ <type name> ] [ <column constraint> ] ... (without types)
CREATE TABLE t (a, b PRIMARY KEY DESC ON CONFLICT REPLACE, c GENERATED ALWAYS AS (a || b) STORED, d AS (1) VIRTUAL);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                               ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                       ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                     ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                                        ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                                 ^ - meta.statement - meta.table - meta.group
--              ^ entity.name.column.sql
--                 ^ entity.name.column.sql
--                               ^^^^ keyword.other.sql
--                                                ^^^^^^^ storage.modifier.sqlite
--                                                         ^ entity.name.column.sql
--                                                           ^^^^^^^^^ storage.modifier.sql
--                                                                     ^^^^^^ storage.modifier.sql
--                                                                            ^^ keyword.operator.assignment.as.sql
--                                                                                        ^^^^^^ storage.modifier.sql
--                                                                                                ^ entity.name.column.sql
--                                                                                                  ^^ keyword.operator.assignment.as.sql
--                                                                                                         ^^^^^^^ storage.modifier.sql

-- <column constraint> ::= NOT NULL [ <conflict clause> ] | NULL | UNIQUE | CHECK ( <expression> ) | DEFAULT <constant value> | COLLATE <collation name>
CREATE TABLE t (a int NOT NULL ON CONFLICT IGNORE, b NULL, c UNIQUE ON CONFLICT ROLLBACK, d CHECK (d > 0), e DEFAULT -1, f DEFAULT abc, g COLLATE nocase);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                                                                       ^ - meta.statement - meta.table - meta.group
--                                         ^^^^^^ storage.modifier.sqlite
--                                                 ^ entity.name.column.sql
--                                                   ^^^^ constant.language.null.sql
--                                                                              ^^^^^^^^ storage.modifier.sqlite
--                                                                                          ^^^^^ keyword.other.verb.sql
--                                                                                                         ^ entity.name.column.sql
--                                                                                                                    ^ constant.numeric.value.sql
--                                                                                                                       ^ entity.name.column.sql
--                                                                                                                                        ^^^^^^^ keyword.other.sql
--                                                                                                                                                ^^^^^^ constant.other.sql

-- <type name> ::= <name> ... [ ( <signed number> [ , <signed number> ] ) ]
CREATE TABLE t (a UNSIGNED BIG INT, b VARYING CHARACTER(255), c DOUBLE PRECISION, d my own type(1, 2) NOT NULL, e NVARCHAR(100), f ANY);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens
--                                                     ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql
--                                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens - meta.group meta.group
--                                                                                             ^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                                   ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens - meta.group meta.group
--                                                                                                                        ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql
--                                                                                                                             ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens
--                                                                                                                                     ^ - meta.statement - meta.table - meta.group
--                ^^^^^^^^^^^^^^^^ storage.type.sql
--                                    ^^^^^^^^^^^^^^^^^ storage.type.sql
--                                                              ^^^^^^^^^^^^^^^^ storage.type.sql
--                                                                                  ^^ support.type.sql
--                                                                                     ^^^ support.type.sql
--                                                                                         ^^^^ support.type.sql
--                                                                                                    ^^^ keyword.operator.logical.sql
--                                                                                                                ^^^^^^^^ storage.type.sql
--                                                                                                                                 ^^^ storage.type.sql

-- <foreign key clause> ::= REFERENCES <foreign table name> [ ( <column name> [ , ... ] ) ] [ <foreign key action> ] ... [ [ NOT ] DEFERRABLE [ INITIALLY { DEFERRED | IMMEDIATE } ] ]
CREATE TABLE t (a REFERENCES p(id) ON DELETE CASCADE ON INSERT SET NULL ON UPDATE NO ACTION MATCH full NOT DEFERRABLE INITIALLY DEFERRED);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                            ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                                                       ^ - meta.statement - meta.table - meta.group
--                ^^^^^^^^^^ keyword.other.sql
--                           ^ variable.name.table.sql
--                             ^^ variable.name.column.sql
--                                    ^^^^^^ keyword.other.verb.sql
--                                           ^^^^^^^ keyword.other.sql
--                                                      ^^^^^^ keyword.other.verb.sql
--                                                                 ^^^^ constant.language.null.sql
--                                                                         ^^^^^^ keyword.other.verb.sql
--                                                                                   ^^^^^^ keyword.other.sql
--                                                                                          ^^^^^ keyword.other.sql
--                                                                                                         ^^^^^^^^^^ storage.modifier.sql
--                                                                                                                              ^^^^^^^^ storage.modifier.sql

-- <table constraint> ::= PRIMARY KEY ( <indexed column> [ , ... ] [ AUTOINCREMENT ] ) [ <conflict clause> ] | UNIQUE ( <indexed column> [ , ... ] ) [ <conflict clause> ]
CREATE TABLE t (a, b, CONSTRAINT pk PRIMARY KEY (a AUTOINCREMENT) ON CONFLICT REPLACE, UNIQUE (b DESC) ON CONFLICT ABORT);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                              ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                            ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                                    ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                                       ^ - meta.statement - meta.table - meta.group
--                    ^^^^^^^^^^ keyword.other.sql
--                               ^^ entity.name.constraint.sql
--                                  ^^^^^^^ keyword.other.sql
--                                          ^^^ keyword.other.sql
--                                                 ^^^^^^^^^^^^^ storage.modifier.sqlite
--                                                                            ^^^^^^^ storage.modifier.sqlite
--                                                                                     ^^^^^^ keyword.other.sql
--                                                                                               ^^^^ keyword.other.sql
--                                                                                                                 ^^^^^ storage.modifier.sqlite

-- <table constraint> ::= CHECK ( <expression> ) [ <conflict clause> ] | FOREIGN KEY ( <column name> [ , ... ] ) <foreign key clause>
CREATE TABLE t (a, CHECK (a) ON CONFLICT FAIL, FOREIGN KEY (a) REFERENCES p);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                       ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                         ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                            ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                          ^ - meta.statement - meta.table - meta.group
--                 ^^^^^ keyword.other.verb.sql
--                                       ^^^^ storage.modifier.sqlite
--                                             ^^^^^^^ keyword.other.sql
--                                                     ^^^ keyword.other.sql
--                                                                        ^ variable.name.table.sql

-- CREATE TABLE <table name> AS <select statement>
CREATE TABLE t AS SELECT 1;
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                        ^ - meta.statement - meta.table
--             ^^ keyword.operator.assignment.as.sql
--                ^^^^^^ keyword.other.verb.sql

-- CREATE TEMPORARY TABLE; <foreign key action> ::= SET DEFAULT | RESTRICT ; [ NOT ] DEFERRABLE INITIALLY IMMEDIATE
CREATE TEMPORARY TABLE t (a REFERENCES p ON DELETE SET DEFAULT ON UPDATE RESTRICT DEFERRABLE INITIALLY IMMEDIATE);
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--               ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                                               ^ - meta.statement - meta.table - meta.group
--     ^^^^^^^^^ storage.modifier.sql
--                                                 ^^^ keyword.other.verb.sql
--                                                     ^^^^^^^ constant.language.default.sql
--                                                                       ^^^^^^^^ keyword.other.sql
--                                                                                                     ^^^^^^^^^ storage.modifier.sql

-- (incomplete statement)
CREATE TABLE t (a TEXT,
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
DROP TABLE t;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^ meta.statement.drop.sql meta.table.sql
--          ^ - meta.statement - meta.table
-- ^ keyword.other.verb.sql

-- PRIMARY KEY ASC
CREATE TABLE t (a INTEGER PRIMARY KEY ASC);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                        ^ - meta.statement - meta.table - meta.group
--                                    ^^^ keyword.other.sql

-- <column name> [ <type name> ] AS ( <expression> )
CREATE TABLE t (a, c AS (a * 2));
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                      ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                             ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                              ^ - meta.statement - meta.table - meta.group
--                   ^^ keyword.operator.assignment.as.sql
--                      ^ punctuation.section.group.begin.sql
--                         ^ keyword.operator.arithmetic.sql

-- REFERENCES <foreign table> MATCH <name>
CREATE TABLE t (a REFERENCES p MATCH FULL ON INSERT SET NULL);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.statement.set
--                                                           ^ - meta.statement - meta.table - meta.group
--                             ^^^^^ keyword.other.sql
--                                   ^^^^ storage.modifier.sql
--                                           ^^^^^^ keyword.other.verb.sql
--                                                  ^^^ keyword.other.verb.sql
--                                                      ^^^^ constant.language.null.sql

-- <conflict clause> ::= ON CONFLICT <conflict resolution> ... MATCH <name>
CREATE TABLE t (a REFERENCES p ON DELETE CASCADE MATCH full, b TEXT GENERATED ALWAYS AS (a) VIRTUAL);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                      ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                         ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                  ^ - meta.statement - meta.table - meta.group
--                                               ^^^^^ keyword.other.sql
--                                                     ^^^^ storage.modifier.sql
--                                                                  ^^^^^^^^^ storage.modifier.sql

-- <column name> AS ( <expression> ) [ VIRTUAL | STORED ]
CREATE TABLE t (a, c AS (a * 2) VIRTUAL, d INT AS (b) STORED);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                      ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                   ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                           ^ - meta.statement - meta.table - meta.group
--                   ^^ keyword.operator.assignment.as.sql
--                              ^^^^^^^ storage.modifier.sql
--                                                    ^^^^^^ storage.modifier.sql

-- WITHOUT (incomplete)
CREATE TABLE t (a) WITHOUT, STRICT;
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                ^ - meta.statement - meta.table
--                          ^^^^^^ storage.modifier.sqlite

-- <column name> [ <type name> ] [ <column constraint> ... ] (words ending a type)
CREATE TABLE t (a int PRIMARY KEY, b text UNIQUE, c int REFERENCES p, d text COLLATE nocase, e int CHECK (e), f int CONSTRAINT g NOT NULL, h int NULL, i int DEFAULT 1);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                       ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                                                                                                                     ^ - meta.statement - meta.table - meta.group
--                    ^^^^^^^ keyword.other.sql
--                                        ^^^^^^ keyword.other.sql
--                                                      ^^^^^^^^^^ keyword.other.sql

-- ----------------------------------------------------------------------------
-- CREATE TRIGGER statements
-- ----------------------------------------------------------------------------

-- CREATE [ TEMP | TEMPORARY ] TRIGGER [ IF NOT EXISTS ] [ <schema name> . ] <trigger name> [ BEFORE | AFTER | INSTEAD OF ] { DELETE | INSERT | UPDATE [ OF <column name> [ , ... ] ] } ON <table name> [ FOR EACH ROW ] [ WHEN <expression> ] BEGIN <trigger statement> ; ... END
CREATE TEMP TRIGGER IF NOT EXISTS s.tr AFTER UPDATE OF a, b ON t FOR EACH ROW WHEN new.a > old.a BEGIN
-- <- meta.statement.create.sql - meta.trigger
-- ^^^^^^^^^ meta.statement.create.sql - meta.trigger
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.block
--                                                                                               ^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql
--     ^^^^ storage.modifier.sql
--          ^^^^^^^ keyword.other.noun.sql
--                                  ^^ entity.name.other.sql
--                                     ^^^^^ keyword.other.sql
--                                           ^^^^^^ keyword.other.verb.sql
--                                                  ^^ keyword.other.sql
--                                                     ^ variable.name.column.sql
--                                                          ^^ keyword.other.sql
--                                                             ^ variable.name.table.sql
--                                                               ^^^ keyword.other.sql
--                                                                   ^^^^ storage.modifier.sql
--                                                                        ^^^ storage.modifier.sql
--                                                                            ^^^^ keyword.control.conditional.when.sql
--                                                                                 ^^^ variable.language.transition.sql
--                                                                                         ^^^ variable.language.transition.sql
--                                                                                               ^^^^^ keyword.other.verb.begin.sql
  UPDATE OR IGNORE u SET x = new.a WHERE y = old.a;
-- <- meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.update
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.update.sql
--                                                ^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.update
-- ^^^^^ keyword.other.verb.sql
--       ^^ keyword.other.sql
--          ^^^^^^ storage.modifier.sqlite
--                 ^ variable.name.table.sql
--                           ^^^ variable.language.transition.sql
  SELECT RAISE(ABORT, 'no') WHERE 1;
-- <- meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
-- ^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql - meta.function-call.identifier
--       ^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--            ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string - meta.function-call.identifier
--                    ^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                        ^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                         ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                 ^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
-- ^^^^^ keyword.other.verb.sql
--       ^^^^^ support.function.sql
--             ^^^^^ storage.modifier.sqlite
END;
-- <- meta.statement.create.sql meta.trigger.sql meta.block.sql keyword.other.verb.end.sql
-- ^ - meta.statement - meta.trigger - meta.block
-- ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> DELETE ON <table name> BEGIN <trigger statement> ; END (without trigger time)
CREATE TRIGGER tr DELETE ON t BEGIN DELETE FROM u; END;
-- <- meta.statement.create.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.block
--                            ^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.delete
--                                  ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.delete.sql
--                                               ^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.delete
--                                                    ^ - meta.statement - meta.trigger - meta.block
--                ^^^^^^ keyword.other.verb.sql
--                       ^^ keyword.other.sql
--                          ^ variable.name.table.sql
--                            ^^^^^ keyword.other.verb.begin.sql
--                                  ^^^^^^ keyword.other.verb.sql
--                                                 ^^^ keyword.other.verb.end.sql

-- CREATE TRIGGER <trigger name> INSTEAD OF INSERT ON <view name> WHEN ( <expression> ) AND <expression> BEGIN ... END
CREATE TRIGGER tr INSTEAD OF INSERT ON v WHEN (new.a) AND new.b BEGIN SELECT 1; END;
-- <- meta.statement.create.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.group
--                                            ^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.group.sql
--                                                   ^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.group - meta.block
--                                                              ^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
--                                                                    ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql
--                                                                            ^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
--                                                                                 ^ - meta.statement - meta.trigger - meta.block
--                ^^^^^^^ keyword.other.sql
--                        ^^ keyword.other.sql
--                           ^^^^^^ keyword.other.verb.sql
--                                       ^^^^ keyword.control.conditional.when.sql
--                                                    ^^^ keyword.operator.logical.sql
--                                                            ^ variable.name.column.sql
--                                                              ^^^^^ keyword.other.verb.begin.sql

-- CREATE TEMPORARY TRIGGER <trigger name> BEFORE UPDATE ON <table name> BEGIN ... END
CREATE TEMPORARY TRIGGER tr BEFORE UPDATE ON t BEGIN SELECT 1; END;
-- <- meta.statement.create.sql - meta.trigger
-- ^^^^^^^^^^^^^^ meta.statement.create.sql - meta.trigger
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.block
--                                             ^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
--                                                   ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql
--                                                           ^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
--                                                                ^ - meta.statement - meta.trigger - meta.block
--     ^^^^^^^^^ storage.modifier.sql
--                          ^^^^^^ keyword.other.sql
--                                 ^^^^^^ keyword.other.verb.sql

-- (incomplete statement)
CREATE TRIGGER tr AFTER
-- <- meta.statement.create.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
;

-- WHEN <expression> (names spelled like statements)
CREATE TRIGGER tr DELETE ON t WHEN vacuum > 0 AND release BEGIN SELECT 1; END;
-- <- meta.statement.create.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.block
--                                                        ^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
--                                                              ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql
--                                                                      ^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
--                                                                           ^ - meta.statement - meta.trigger - meta.block
--                                 ^^^^^^ variable.name.column.sql
--                                                ^^^^^^^ variable.name.column.sql
--                                                        ^^^^^ keyword.other.verb.begin.sql

-- WHEN <expression> (incomplete)
CREATE TRIGGER tr DELETE ON t WHEN a
-- <- meta.statement.create.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
;
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.trigger
-- ^^^^^ meta.statement.select.sql - meta.trigger
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- CREATE VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE [ TEMP | TEMPORARY ] VIEW [ IF NOT EXISTS ] [ <schema name> . ] <view name> [ ( <column name> [ , ... ] ) ] AS <select statement>
CREATE TEMPORARY VIEW IF NOT EXISTS s.v (a, b) AS SELECT 1, 2;
-- <- meta.statement.create.sql - meta.view
-- ^^^^^^^^^^^^^^ meta.statement.create.sql - meta.view
--               ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.group
--                                      ^^^^^^ meta.statement.create.sql meta.view.sql meta.group.sql
--                                            ^^^^ meta.statement.create.sql meta.view.sql - meta.group - meta.statement.select
--                                                ^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                           ^ - meta.statement - meta.view
--     ^^^^^^^^^ storage.modifier.sql
--               ^^^^ keyword.other.noun.sql
--                                    ^ entity.name.other.sql
--                                             ^^ keyword.operator.assignment.as.sql
--                                                ^^^^^^ keyword.other.verb.sql

-- CREATE TEMP VIEW <view name> AS <select statement>
CREATE TEMP VIEW v AS SELECT 1;
-- <- meta.statement.create.sql - meta.view
-- ^^^^^^^^^ meta.statement.create.sql - meta.view
--          ^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                    ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                            ^ - meta.statement - meta.view
--     ^^^^ storage.modifier.sql
--          ^^^^ keyword.other.noun.sql

-- (incomplete statement)
CREATE VIEW v AS
-- <- meta.statement.create.sql - meta.view
-- ^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^ meta.statement.create.sql meta.view.sql
; SELECT 1;
-- <- - meta.statement
-- ^^^^^^^ meta.statement.select.sql - meta.statement.create
--        ^ - meta.statement
-- ^^^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- CREATE VIRTUAL TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE VIRTUAL TABLE [ IF NOT EXISTS ] [ <schema name> . ] <table name> USING <module name> [ ( <module argument> [ , ... ] ) ]
CREATE VIRTUAL TABLE IF NOT EXISTS s.f USING fts5(title, body UNINDEXED, content='t', tokenize = 'porter ascii');
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.string
--                                                                               ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.string.sql
--                                                                                  ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.string
--                                                                                               ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.string.sql
--                                                                                                             ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.string
--                                                                                                              ^ - meta.statement - meta.table - meta.group
--     ^^^^^^^ keyword.other.noun.sql
--             ^^^^^ keyword.other.noun.sql
--                                   ^ entity.name.table.sql
--                                     ^^^^^ keyword.other.sql
--                                           ^^^^ variable.name.other.sql
--                                                ^^^^^ entity.name.column.sql
--                                                       ^^^^ entity.name.column.sql
--                                                            ^^^^^^^^^ storage.modifier.sqlite
--                                                                       ^^^^^^^ variable.parameter.sql
--                                                                              ^ keyword.operator.assignment.sql
--                                                                                    ^^^^^^^^ variable.parameter.sql

-- CREATE VIRTUAL TABLE <table name> USING <module name> ( <module argument> [ , ... ] ) (R*Tree columns)
CREATE VIRTUAL TABLE r USING rtree(id, minX, +aux TEXT);
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                     ^ - meta.statement - meta.table - meta.group
--                           ^^^^^ variable.name.other.sql
--                                 ^^ entity.name.column.sql
--                                     ^^^^ entity.name.column.sql
--                                            ^^^ entity.name.column.sql
--                                                ^^^^ storage.type.sql

-- (incomplete statement)
CREATE VIRTUAL TABLE t USING
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
; SELECT 1;
-- <- - meta.statement
-- ^^^^^^^ meta.statement.select.sql - meta.statement.create
--        ^ - meta.statement
-- ^^^^^ keyword.other.verb.sql

-- CREATE VIRTUAL (incomplete)
CREATE VIRTUAL
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^ meta.statement.create.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.create
-- ^^^^^ meta.statement.select.sql - meta.statement.create
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- CREATE VIRTUAL TABLE <table name> (incomplete)
CREATE VIRTUAL TABLE t;
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^ meta.statement.create.sql meta.table.sql
--                    ^ - meta.statement - meta.table
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.create
-- ^^^^^ meta.statement.select.sql - meta.statement.create
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- <module name> ( )
CREATE VIRTUAL TABLE e USING fts5();
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                               ^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                 ^ - meta.statement - meta.table - meta.group
--                               ^ punctuation.section.group.begin.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.create
-- ^^^^^ meta.statement.select.sql - meta.statement.create
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- <module argument> ::= <string literal> | <name> = <value>
CREATE VIRTUAL TABLE v USING fts5vocab('ft', 'row', detail = none);
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                    ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.string
--                                     ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.string.sql
--                                         ^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.string
--                                           ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.string.sql
--                                                ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.string
--                                                                ^ - meta.statement - meta.table - meta.group
--                                         ^ punctuation.separator.sequence.sql
--                                                           ^^^^ constant.other.sql

-- <module argument> ::= <column name> [ UNINDEXED ] | + <column name> <type name> (with comments)
CREATE VIRTUAL TABLE v USING rtree(
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                ^ meta.statement.create.sql meta.table.sql meta.group.sql
    -- a column
--  ^^ comment.line
    id, /*l*/ +name VARCHAR(10), body UNINDEXED, b);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens
--                         ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql
--                             ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens
--                                                 ^ - meta.statement - meta.table - meta.group
--  ^^ entity.name.column.sql
--      ^^^^^ comment.block.sql
--            ^ storage.modifier.sqlite
--             ^^^^ entity.name.column.sql
--                  ^^^^^^^ storage.type.sql
--                               ^^^^ entity.name.column.sql
--                                    ^^^^^^^^^ storage.modifier.sqlite
--                                               ^ entity.name.column.sql

-- <module argument> ::= + <column name> <type name> (user defined types)
CREATE VIRTUAL TABLE r USING rtree(id, +geo geopolygon);
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                     ^ - meta.statement - meta.table - meta.group
--                                          ^^^^^^^^^^ support.type.sql

-- ----------------------------------------------------------------------------
-- DELETE statements
-- ----------------------------------------------------------------------------

-- DELETE FROM [ <schema name> . ] <table name> [ AS <alias> ] [ INDEXED BY <index name> | NOT INDEXED ] [ WHERE <expression> ] [ <returning clause> ]
DELETE FROM s.t AS x INDEXED BY i WHERE a RETURNING *, a AS b;
-- <- meta.statement.delete.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                           ^ - meta.statement
-- ^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.database.sql
--            ^ variable.name.table.sql
--                 ^ variable.name.table.sql
--                   ^^^^^^^ keyword.other.sql
--                           ^^ keyword.other.sql
--                              ^ variable.name.index.sql
--                                ^^^^^ keyword.other.sql
--                                        ^^^^^^^^^ keyword.other.sql
--                                                  ^ constant.other.wildcard.asterisk.sql
--                                                          ^ variable.name.column.sql
DELETE FROM t NOT INDEXED WHERE a ORDER BY b LIMIT 1 OFFSET 2;
-- <- meta.statement.delete.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                           ^ - meta.statement
--            ^^^ keyword.operator.logical.sql
--                ^^^^^^^ keyword.other.sql
--                                ^^^^^ keyword.other.sql
--                                      ^^ keyword.other.sql
--                                           ^^^^^ keyword.other.sql
--                                                   ^^^^^^ keyword.other.sql

-- (incomplete statement)
DELETE FROM t INDEXED BY
-- <- meta.statement.delete.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.delete
-- ^^^^^ meta.statement.select.sql - meta.statement.delete
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- DETACH statements
-- ----------------------------------------------------------------------------

-- DETACH [ DATABASE ] <schema name>
DETACH DATABASE aux; DETACH m;
-- <- meta.statement.detach.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.detach.sql
--                 ^^ - meta.statement
--                   ^^^^^^^^ meta.statement.detach.sql
--                           ^ - meta.statement
-- ^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--              ^^^ variable.name.database.sql
--                          ^ variable.name.database.sql

-- (incomplete statement)
DETACH DATABASE
-- <- meta.statement.detach.sql
-- ^^^^^^^^^^^^ meta.statement.detach.sql
ATTACH 'x' AS y;
-- <- meta.statement.detach.sql - meta.string
-- ^^^^ meta.statement.detach.sql - meta.string
--     ^^^ meta.string.sql - meta.statement
--        ^^^^^^ - meta.statement - meta.string

-- comments adjacent to a name
DETACH aux/*c*/
-- <- meta.statement.detach.sql
-- ^^^^^^^ meta.statement.detach.sql
--        ^^^^^ - meta.statement
--        ^^^^^ comment.block.sql
;

-- ----------------------------------------------------------------------------
-- DROP INDEX statements
-- ----------------------------------------------------------------------------

-- DROP INDEX [ IF EXISTS ] [ <schema name> . ] <index name>
DROP INDEX IF EXISTS s.i;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                      ^ - meta.statement - meta.index
-- ^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--         ^^ keyword.control.conditional.if.sql
--                   ^ variable.name.database.sql
--                     ^ variable.name.index.sql

-- (incomplete statement)
DROP INDEX IF
-- <- meta.statement.drop.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^ meta.statement.drop.sql meta.index.sql
; SELECT 1;
-- <- - meta.statement
-- ^^^^^^^ meta.statement.select.sql - meta.statement.drop
--        ^ - meta.statement
-- ^^^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

-- DROP TABLE [ IF EXISTS ] [ <schema name> . ] <table name>
DROP TABLE IF EXISTS s.t;
-- <- meta.statement.drop.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                      ^ - meta.statement - meta.table
--   ^^^^^ keyword.other.noun.sql
--                     ^ variable.name.table.sql

-- (incomplete statement)
DROP TABLE
-- <- meta.statement.drop.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^ meta.statement.drop.sql meta.table.sql
DROP TABLE t;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^ meta.statement.drop.sql meta.table.sql
--          ^ - meta.statement - meta.table
-- ^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- DROP TRIGGER statements
-- ----------------------------------------------------------------------------

-- DROP TRIGGER [ IF EXISTS ] [ <schema name> . ] <trigger name>
DROP TRIGGER IF EXISTS s.tr;
-- <- meta.statement.drop.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                         ^ - meta.statement - meta.trigger
--   ^^^^^^^ keyword.other.noun.sql
--                       ^^ variable.name.other.sql

-- (incomplete statement)
DROP TRIGGER main.
-- <- meta.statement.drop.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
; SELECT 1;
-- <- - meta.statement
-- ^^^^^^^ meta.statement.select.sql - meta.statement.drop
--        ^ - meta.statement
-- ^^^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- DROP VIEW statements
-- ----------------------------------------------------------------------------

-- DROP VIEW [ IF EXISTS ] [ <schema name> . ] <view name>
DROP VIEW v;
-- <- meta.statement.drop.sql - meta.view
-- ^^ meta.statement.drop.sql - meta.view
--   ^^^^^^ meta.statement.drop.sql meta.view.sql
--         ^ - meta.statement - meta.view
--   ^^^^ keyword.other.noun.sql
--        ^ variable.name.other.sql

-- DROP VIEW IF EXISTS <view name>
DROP VIEW IF EXISTS v;
-- <- meta.statement.drop.sql - meta.view
-- ^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--                   ^ - meta.statement - meta.view
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ support.function.sql
--                  ^ variable.name.other.sql

-- ----------------------------------------------------------------------------
-- EXPLAIN statements
-- ----------------------------------------------------------------------------

-- EXPLAIN [ QUERY PLAN ] <sql statement>
EXPLAIN SELECT 1; EXPLAIN QUERY PLAN DELETE FROM t;
-- <- meta.statement.explain.sql keyword.other.verb.sql - meta.statement.select
-- ^^^^^ meta.statement.explain.sql - meta.statement.select
--      ^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--              ^^ - meta.statement
--                ^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.delete
--                                   ^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.delete.sql
--                                                ^ - meta.statement
-- ^^^^ keyword.other.verb.sql
--      ^^^^^^ keyword.other.verb.sql
--                        ^^^^^ keyword.other.sql
--                              ^^^^ keyword.other.sql
--                                   ^^^^^^ keyword.other.verb.sql
--                                               ^ variable.name.table.sql

-- (incomplete statement)
EXPLAIN QUERY
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^ meta.statement.explain.sql
SELECT 1;
-- <- meta.statement.explain.sql meta.statement.select.sql keyword.other.verb.sql
-- ^^^^^ meta.statement.explain.sql meta.statement.select.sql
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

-- INSERT [ OR { ABORT | FAIL | IGNORE | REPLACE | ROLLBACK } ] INTO [ <schema name> . ] <table name> [ AS <alias> ] [ ( <column name> [ , ... ] ) ] { VALUES ... | <select> | DEFAULT VALUES } [ <returning clause> ]
INSERT OR IGNORE INTO s.t AS x (a, b) VALUES (1, 2), (3, 4) RETURNING a;
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                             ^^^^^^ meta.statement.insert.sql meta.group.sql
--                                   ^^^^^^^^ meta.statement.insert.sql - meta.group
--                                           ^^^^^^ meta.statement.insert.sql meta.group.sql
--                                                 ^^ meta.statement.insert.sql - meta.group
--                                                   ^^^^^^ meta.statement.insert.sql meta.group.sql
--                                                         ^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                                                                     ^ - meta.statement
-- ^^^ keyword.other.verb.sql
--     ^^ keyword.other.sql
--        ^^^^^^ storage.modifier.sqlite
--               ^^^^ keyword.other.sql
--                    ^ variable.name.database.sql
--                      ^ variable.name.table.sql
--                        ^^ keyword.operator.assignment.as.sql
--                           ^ variable.name.table.sql
--                              ^ variable.name.column.sql
--                                    ^^^^^^ keyword.other.sql
--                                                          ^^^^^^^^^ keyword.other.sql
INSERT OR ROLLBACK INTO t DEFAULT VALUES;
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                      ^ - meta.statement
--        ^^^^^^^^ storage.modifier.sqlite
--                        ^^^^^^^ keyword.other.sql
--                                ^^^^^^ keyword.other.sql

-- <upsert clause> ::= ON CONFLICT [ ( <indexed column> [ , ... ] ) [ WHERE <expression> ] ] DO { NOTHING | UPDATE SET <assignment> [ , ... ] [ WHERE <expression> ] }
INSERT INTO t (a) SELECT a FROM u WHERE true ON CONFLICT (a COLLATE nocase, b DESC) WHERE c DO UPDATE SET a = excluded.a, (b, d) = (1, 2) WHERE e ON CONFLICT DO NOTHING RETURNING *;
-- <- meta.statement.insert.sql - meta.group
-- ^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--            ^^^ meta.statement.insert.sql meta.group.sql
--               ^ meta.statement.insert.sql - meta.group - meta.statement.select
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                                           ^^^^^^^^^^^^ meta.statement.insert.sql - meta.group - meta.statement.select
--                                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql
--                                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                                                                                                                        ^^^^^^ meta.statement.insert.sql meta.group.sql
--                                                                                                                              ^^^ meta.statement.insert.sql - meta.group
--                                                                                                                                 ^^^^^^ meta.statement.insert.sql meta.group.sql
--                                                                                                                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                                                                                                                                                                                  ^ - meta.statement
--                ^^^^^^ keyword.other.verb.sql
--                                           ^^ keyword.other.sql
--                                              ^^^^^^^^ keyword.other.sql
--                                                        ^ variable.name.column.sql
--                                                                  ^^^^^^ constant.other.sql
--                                                                                          ^^ keyword.other.sql
--                                                                                             ^^^^^^ keyword.other.verb.sql
--                                                                                                    ^^^ keyword.other.verb.sql
--                                                                                                                                                               ^^^^^^^ keyword.other.sql
--                                                                                                                                                                       ^^^^^^^^^ keyword.other.sql

-- (incomplete statement)
INSERT OR IGNORE INTO
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.sql - meta.statement.insert
-- ^^^^^^^^^^ meta.statement.delete.sql - meta.statement.insert
--           ^ - meta.statement
-- ^^^ keyword.other.verb.sql
INSERT INTO t VALUES (1) ON CONFLICT DO
-- <- meta.statement.insert.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                   ^^^ meta.statement.insert.sql meta.group.sql
--                      ^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.insert
-- ^^^^^ meta.statement.select.sql - meta.statement.insert
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- INSERT OR (incomplete)
INSERT OR INTO t VALUES (1);
-- <- meta.statement.insert.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                      ^^^ meta.statement.insert.sql meta.group.sql
--                         ^ - meta.statement - meta.group
--        ^^^^ keyword.other.sql
--             ^ variable.name.table.sql

-- ----------------------------------------------------------------------------
-- PRAGMA statements
-- ----------------------------------------------------------------------------

-- PRAGMA [ <schema name> . ] <pragma name> [ = <pragma value> | ( <pragma value> ) ]
PRAGMA foreign_keys = ON; PRAGMA main.journal_mode=WAL; PRAGMA cache_size(-2000);
-- <- meta.statement.pragma.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                      ^^ - meta.statement
--                        ^^^^^^^ meta.statement.pragma.sql
--                               ^^^^^ - meta.statement
--                                    ^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                    ^^ - meta.statement
--                                                      ^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--                                                                       ^^^^^^^ meta.statement.pragma.sql meta.group.sql
--                                                                              ^ - meta.statement - meta.group
-- ^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^^ variable.parameter.sql
--                  ^ keyword.operator.assignment.sql
--                    ^^ constant.language.boolean
--                               ^^^^ variable.name.database.sql
--                                    ^^^^^^^^^^^^ variable.parameter.sql
--                                                 ^^^ constant.other.sql
--                                                             ^^^^^^^^^^ variable.parameter.sql
--                                                                         ^^^^ constant.numeric.value.sql

-- (pragmas taking a table or index name)
PRAGMA table_info(t); PRAGMA s.index_info('i'); PRAGMA foreign_key_check = t;
-- <- meta.statement.pragma.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--               ^^^ meta.statement.pragma.sql meta.group.sql
--                  ^^ - meta.statement - meta.group
--                    ^^^^^^^ meta.statement.pragma.sql
--                           ^^ - meta.statement
--                             ^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--                                       ^ meta.statement.pragma.sql meta.group.sql - meta.string
--                                        ^^^ meta.statement.pragma.sql meta.group.sql meta.string.sql
--                                           ^ meta.statement.pragma.sql meta.group.sql - meta.string
--                                            ^^ - meta.statement - meta.group
--                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                                          ^ - meta.statement
--     ^^^^^^^^^^ variable.parameter.sql
--                ^ variable.name.table.sql
--                                                                         ^ variable.name.table.sql

-- <pragma value> ::= <signed number> | <name> | <string literal>
PRAGMA encoding = 'UTF-8'; PRAGMA synchronous = full; PRAGMA writable_schema=RESET;
-- <- meta.statement.pragma.sql - meta.string
-- ^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.string
--                ^^^^^^^ meta.statement.pragma.sql meta.string.sql
--                       ^^ - meta.statement - meta.string
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                  ^^ - meta.statement
--                                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                                                ^ - meta.statement
--                                              ^^^^ constant.other.sql
--                                                                           ^^^^^ constant.other.sql

-- <pragma value> ::= <name> (reserved words are values)
PRAGMA journal_mode = DELETE; PRAGMA temp_store = DEFAULT;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                          ^^ - meta.statement
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                       ^ - meta.statement
--                    ^^^^^^ constant.other.sql
--                                                ^^^^^^^ constant.other.sql

-- (incomplete statement)
PRAGMA cache_size =
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.pragma
-- ^^^^^ meta.statement.select.sql - meta.statement.pragma
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql
PRAGMA table_info(
-- <- meta.statement.pragma.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--               ^ meta.statement.pragma.sql meta.group.sql
; SELECT 1;
-- <- - meta.statement
-- ^^^^^^^ meta.statement.select.sql - meta.statement.pragma
--        ^ - meta.statement
-- ^^^^^ keyword.other.verb.sql

-- PRAGMA <pragma name> (with comments and quoted schema name)
PRAGMA /*c*/ "main".page_size /*d*/ ;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^ meta.statement.pragma.sql
--           ^^^^^^^ - meta.statement
--                  ^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                  ^ - meta.statement
--     ^^^^^ comment.block.sql
--            ^^^^ variable.name.database.sql
--                  ^^^^^^^^^ variable.parameter.sql

-- PRAGMA (incomplete)
PRAGMA
-- <- meta.statement.pragma.sql
-- ^^^ meta.statement.pragma.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.pragma
-- ^^^^^ meta.statement.select.sql - meta.statement.pragma
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- PRAGMA (no statement of this)
PRAGMA (1);
-- <- meta.statement.pragma.sql - meta.group
-- ^^^^ meta.statement.pragma.sql - meta.group
--     ^^^ meta.group.sql - meta.statement
--        ^ - meta.statement - meta.group

-- PRAGMA index_info { = <index name> | ( <index name> ) }
PRAGMA index_info = i; PRAGMA index_xinfo(s.i); PRAGMA index_info(/*c*/ 'i');
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                   ^^ - meta.statement
--                     ^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--                                       ^^^^^ meta.statement.pragma.sql meta.group.sql
--                                            ^^ - meta.statement - meta.group
--                                              ^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--                                                               ^^^^^^^ meta.statement.pragma.sql meta.group.sql - meta.string
--                                                                      ^^^ meta.statement.pragma.sql meta.group.sql meta.string.sql
--                                                                         ^ meta.statement.pragma.sql meta.group.sql - meta.string
--                                                                          ^ - meta.statement - meta.group
--     ^^^^^^^^^^ variable.parameter.sql
--                ^ keyword.operator.assignment.sql
--                  ^ variable.name
--                            ^^^^^^^^^^^ variable.parameter.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^ variable.name.database.sql
--                                                                ^^^^^ comment.block.sql

-- PRAGMA index_info (incomplete)
PRAGMA index_info; SELECT 1; PRAGMA index_info(); SELECT 2;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql
--               ^^ - meta.statement
--                 ^^^^^^^^ meta.statement.select.sql - meta.statement.pragma
--                         ^^ - meta.statement
--                           ^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--                                            ^^ meta.statement.pragma.sql meta.group.sql
--                                              ^^ - meta.statement - meta.group
--                                                ^^^^^^^^ meta.statement.select.sql - meta.statement.pragma
--                                                        ^ - meta.statement
--                 ^^^^^^ keyword.other.verb.sql
--                                                ^^^^^^ keyword.other.verb.sql

-- PRAGMA table_info { = <table name> | ( <table name> ) }
PRAGMA table_info = t; PRAGMA table_info(/*c*/ "u"); PRAGMA quick_check(10);
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                   ^^ - meta.statement
--                     ^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--                                      ^^^^^^^^^^^ meta.statement.pragma.sql meta.group.sql
--                                                 ^^ - meta.statement - meta.group
--                                                   ^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--                                                                     ^^^^ meta.statement.pragma.sql meta.group.sql
--                                                                         ^ - meta.statement - meta.group
--                ^ keyword.operator.assignment.sql
--                  ^ variable.name.table.sql
--                                      ^ punctuation.section.group.begin.sql
--                                       ^^^^^ comment.block.sql
--                                              ^ variable.name.table.sql
--                                                                      ^^ constant.numeric

-- PRAGMA table_info (incomplete)
PRAGMA table_info; SELECT 1;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql
--               ^^ - meta.statement
--                 ^^^^^^^^ meta.statement.select.sql - meta.statement.pragma
--                         ^ - meta.statement
--                 ^^^^^^ keyword.other.verb.sql

-- PRAGMA <pragma name> ( <pragma value> )
PRAGMA cache_size(full); PRAGMA a(1 + 2); PRAGMA user_version; SELECT 1;
-- <- meta.statement.pragma.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--               ^^^^^^ meta.statement.pragma.sql meta.group.sql
--                     ^^ - meta.statement - meta.group
--                       ^^^^^^^^ meta.statement.pragma.sql - meta.group
--                               ^^^^^^^ meta.statement.pragma.sql meta.group.sql
--                                      ^^ - meta.statement - meta.group
--                                        ^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                           ^^ - meta.statement
--                                                             ^^^^^^^^ meta.statement.select.sql - meta.statement.pragma
--                                                                     ^ - meta.statement
--               ^ punctuation.section.group.begin.sql
--                ^^^^ constant.other.sql
--                                  ^ keyword.operator.arithmetic.sql
--                                                             ^^^^^^ keyword.other.verb.sql

-- PRAGMA <pragma name> = <signed number> (with comments)
PRAGMA cache_size = /*c*/ -2000;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                             ^ - meta.statement
--                  ^^^^^ comment.block.sql
--                        ^ keyword.operator.arithmetic.sql
--                         ^^^^ constant.numeric

-- PRAGMA <pragma name> = <pragma value> (unterminated)
PRAGMA foreign_keys = ON
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.sql - meta.statement.pragma
-- ^^^^^^^^^^ meta.statement.delete.sql - meta.statement.pragma
--           ^ - meta.statement
-- ^^^ keyword.other.verb.sql
PRAGMA journal_mode = wal
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.sql - meta.statement.pragma
-- ^^^^^^^^^^ meta.statement.delete.sql - meta.statement.pragma
--           ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- PRAGMA <pragma name> ( <pragma value> (incomplete)
PRAGMA cache_size(1
-- <- meta.statement.pragma.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--               ^^ meta.statement.pragma.sql meta.group.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
-- ^^^^^ meta.statement.select.sql - meta.group
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- PRAGMA index_info | table_info = <string literal> | <numeric literal>
PRAGMA index_info = 'i'; PRAGMA table_info = 't'; PRAGMA quick_check = 5;
-- <- meta.statement.pragma.sql - meta.string
-- ^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.string
--                  ^^^ meta.statement.pragma.sql meta.string.sql
--                     ^^ - meta.statement - meta.string
--                       ^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.string
--                                           ^^^ meta.statement.pragma.sql meta.string.sql
--                                              ^^ - meta.statement - meta.string
--                                                ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                                      ^ - meta.statement
--                                                                     ^ constant.numeric

-- PRAGMA <pragma name> = <pragma value> (comments before the value)
PRAGMA journal_mode = /*c*/ wal; PRAGMA index_info = /*d*/ i;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                             ^^ - meta.statement
--                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                          ^ - meta.statement
--                    ^^^^^ comment.block.sql
--                          ^^^ constant.other.sql
--                                                         ^ variable.name

-- comments adjacent to a pragma name or value
PRAGMA user_version/*c*/
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                 ^^^^^ comment.block.sql - variable
;
PRAGMA journal_mode = DELETE/*c*/
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                          ^^^^^ - meta.statement
--                          ^^^^^ comment.block.sql
;
PRAGMA user_version ;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                  ^ - meta.statement
--     ^^^^^^^^^^^^ variable.parameter.sql

-- PRAGMA <pragma name> = <pragma value> (up to the terminator)
PRAGMA foreign_keys = ON ;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                       ^ - meta.statement
--                    ^^ constant.language.boolean.true.sql

-- PRAGMA <pragma name> = (incomplete, before a statement)
PRAGMA user_version =
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
ROLLBACK;
-- <- meta.block.sql meta.statement.rollback.sql keyword.other.verb.sql - meta.statement.pragma
-- ^^^^^ meta.block.sql meta.statement.rollback.sql - meta.statement.pragma
--      ^ - meta.statement - meta.block
-- ^^^^^ keyword.other.verb.sql
PRAGMA user_version =
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
COMMIT;
-- <- meta.block.sql meta.statement.commit.sql keyword.other.verb.sql - meta.statement.pragma
-- ^^^ meta.block.sql meta.statement.commit.sql - meta.statement.pragma
--    ^ - meta.statement - meta.block
-- ^^^ keyword.other.verb.sql

-- <pragma value> ::= <identifier> (words of other statements)
PRAGMA journal_mode = DELETE; PRAGMA journal_mode = TRUNCATE; PRAGMA synchronous = FULL;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                          ^^ - meta.statement
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                          ^^ - meta.statement
--                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                                                     ^ - meta.statement
--                    ^^^^^^ constant.other.sql
--                                                  ^^^^^^^^ constant.other.sql
--                                                                                 ^^^^ constant.other.sql

-- PRAGMA <pragma name> = DELETE (unterminated)
PRAGMA journal_mode = DELETE
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.sql - meta.statement.pragma
-- ^^^^^^^^^^ meta.statement.delete.sql - meta.statement.pragma
--           ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- <pragma value> ::= ON | OFF | YES | NO | TRUE | FALSE
PRAGMA a = on; PRAGMA a = OFF; PRAGMA a = yes; PRAGMA a(no); PRAGMA a = true; PRAGMA a = false;
-- <- meta.statement.pragma.sql
-- ^^^^^^^^^^ meta.statement.pragma.sql
--           ^^ - meta.statement
--             ^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                           ^^ - meta.statement
--                             ^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                           ^^ - meta.statement
--                                             ^^^^^^^^ meta.statement.pragma.sql - meta.group
--                                                     ^^^^ meta.statement.pragma.sql meta.group.sql
--                                                         ^^ - meta.statement - meta.group
--                                                           ^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                                          ^^ - meta.statement
--                                                                            ^^^^^^^^^^^^^^^^ meta.statement.pragma.sql
--                                                                                            ^ - meta.statement
--         ^^ constant.language.boolean.true.sql
--                        ^^^ constant.language.boolean.false.sql
--                                        ^^^ constant.language.boolean.true.sql
--                                                      ^^ constant.language.boolean.false.sql
--                                                                      ^^^^ constant.language.boolean.true.sql
--                                                                                       ^^^^^ constant.language.boolean.false.sql

-- ----------------------------------------------------------------------------
-- REINDEX statements
-- ----------------------------------------------------------------------------

-- REINDEX [ <collation name> | [ <schema name> . ] <table or index name> ]
REINDEX; REINDEX nocase; REINDEX main.t;
-- <- meta.statement.reindex.sql keyword.other.verb.sql
-- ^^^^ meta.statement.reindex.sql
--     ^^ - meta.statement
--       ^^^^^^^^^^^^^^ meta.statement.reindex.sql
--                     ^^ - meta.statement
--                       ^^^^^^^^^^^^^^ meta.statement.reindex.sql
--                                     ^ - meta.statement
-- ^^^^ keyword.other.verb.sql
--               ^^^^^^ variable.name.other.sql
--                               ^^^^ variable.name.database.sql
--                                    ^ variable.name.other.sql

-- REINDEX <name> (up to the terminator)
REINDEX nocase ;
-- <- meta.statement.reindex.sql
-- ^^^^^^^^^^^^ meta.statement.reindex.sql
--             ^ - meta.statement
--      ^^^^^^ variable.name

-- comments adjacent to a name
REINDEX nocase/*c*/
-- <- meta.statement.reindex.sql
-- ^^^^^^^^^^^ meta.statement.reindex.sql
--            ^^^^^ - meta.statement
--            ^^^^^ comment.block.sql
;

-- ----------------------------------------------------------------------------
-- RELEASE SAVEPOINT statements
-- ----------------------------------------------------------------------------

-- RELEASE [ SAVEPOINT ] <savepoint name>
RELEASE SAVEPOINT s; RELEASE s;
-- <- meta.statement.release.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.release.sql
--                 ^^ - meta.statement
--                   ^^^^^^^^^ meta.statement.release.sql
--                            ^ - meta.statement
-- ^^^^ keyword.other.verb.sql
--      ^^^^^^^^^ keyword.other.noun.sql
--                ^ variable.name.savepoint.sql
--                           ^ variable.name.savepoint.sql

-- (incomplete statement)
RELEASE SAVEPOINT
-- <- meta.statement.release.sql
-- ^^^^^^^^^^^^^^ meta.statement.release.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql
-- ^^^^^ meta.statement.select.sql
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- REPLACE statements
-- ----------------------------------------------------------------------------

-- REPLACE INTO <table name> [ ( <column name> [ , ... ] ) ] { VALUES ... | <select> | DEFAULT VALUES }
REPLACE INTO t (a) VALUES (1);
-- <- meta.statement.replace.sql keyword.other.verb.sql - meta.group
-- ^^^^^^^^^^^^ meta.statement.replace.sql - meta.group
--             ^^^ meta.statement.replace.sql meta.group.sql
--                ^^^^^^^^ meta.statement.replace.sql - meta.group
--                        ^^^ meta.statement.replace.sql meta.group.sql
--                           ^ - meta.statement - meta.group
-- ^^^^ keyword.other.verb.sql
--      ^^^^ keyword.other.sql
--           ^ variable.name.table.sql
--                 ^^^^^^ keyword.other.sql

-- REPLACE INTO <table name> ( <column name> ) (up to the terminator)
REPLACE INTO t (a) VALUES (1) ;
-- <- meta.statement.replace.sql - meta.group
-- ^^^^^^^^^^^^ meta.statement.replace.sql - meta.group
--             ^^^ meta.statement.replace.sql meta.group.sql
--                ^^^^^^^^ meta.statement.replace.sql - meta.group
--                        ^^^ meta.statement.replace.sql meta.group.sql
--                           ^ meta.statement.replace.sql - meta.group
--                            ^ - meta.statement
--              ^ variable.name.column.sql

-- REPLACE INTO <table name> AS <alias> ( <column name> )
REPLACE INTO t AS x (a) VALUES (1);
-- <- meta.statement.replace.sql - meta.group
-- ^^^^^^^^^^^^^^^^^ meta.statement.replace.sql - meta.group
--                  ^^^ meta.statement.replace.sql meta.group.sql
--                     ^^^^^^^^ meta.statement.replace.sql - meta.group
--                             ^^^ meta.statement.replace.sql meta.group.sql
--                                ^ - meta.statement - meta.group
--             ^^ keyword.operator.assignment.as.sql
--                ^ variable.name.table.sql
--                   ^ variable.name.column.sql

-- ----------------------------------------------------------------------------
-- ROLLBACK statements
-- ----------------------------------------------------------------------------

-- ROLLBACK [ TRANSACTION [ <transaction name> ] ] [ TO [ SAVEPOINT ] <savepoint name> ]
ROLLBACK; ROLLBACK TRANSACTION tx; ROLLBACK TO s; ROLLBACK TRANSACTION TO SAVEPOINT s;
-- <- meta.block.sql meta.statement.rollback.sql keyword.other.verb.sql
-- ^^^^^ meta.block.sql meta.statement.rollback.sql
--      ^^ - meta.statement - meta.block
--        ^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.rollback.sql
--                               ^^ - meta.statement - meta.block
--                                 ^^^^^^^^^^^^^ meta.block.sql meta.statement.rollback.sql
--                                              ^^ - meta.statement - meta.block
--                                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.rollback.sql
--                                                                                   ^ - meta.statement - meta.block
-- ^^^^^ keyword.other.verb.sql
--                             ^^ variable.name.transaction.sql
--                                          ^^ keyword.other.sql
--                                             ^ variable.name.savepoint.sql
--                                                                        ^^^^^^^^^ keyword.other.noun.sql

-- (incomplete statement)
ROLLBACK TO
-- <- meta.block.sql meta.statement.rollback.sql
-- ^^^^^^^^ meta.block.sql meta.statement.rollback.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql
-- ^^^^^ meta.statement.select.sql
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- SAVEPOINT statements
-- ----------------------------------------------------------------------------

-- SAVEPOINT <savepoint name>
SAVEPOINT s;
-- <- meta.statement.savepoint.sql keyword.other.verb.sql
-- ^^^^^^^^ meta.statement.savepoint.sql
--         ^ - meta.statement
-- ^^^^^^ keyword.other.verb.sql
--        ^ entity.name.savepoint.sql

-- (incomplete statement)
SAVEPOINT
-- <- meta.statement.savepoint.sql
-- ^^^^^^ meta.statement.savepoint.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql
-- ^^^^^ meta.statement.select.sql
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

-- <from clause> with joins, subqueries, table functions and INDEXED BY
SELECT * FROM t INDEXED BY i NATURAL LEFT OUTER JOIN u NOT INDEXED ON a CROSS JOIN json_each(b) AS j FULL JOIN v USING (c) RIGHT JOIN (SELECT 1) w;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call.identifier
--                                                                                 ^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                                                          ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                                                             ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                                                                                                     ^^^ meta.statement.select.sql meta.group.sql
--                                                                                                                        ^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                                                                                    ^ meta.statement.select.sql meta.group.sql
--                                                                                                                                     ^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                                                                                                             ^ meta.statement.select.sql meta.group.sql
--                                                                                                                                              ^^ meta.statement.select.sql - meta.group
--                                                                                                                                                ^ - meta.statement
--              ^^^^^^^ keyword.other.sql
--                         ^ variable.name.index.sql
--                           ^^^^^^^ keyword.other.sql
--                                              ^^^^ keyword.other.sql
--                                                   ^ variable.name.table.sql
--                                                     ^^^ keyword.operator.logical.sql
--                                                         ^^^^^^^ keyword.other.sql
--                                                                 ^^ keyword.control.conditional.sql
--                                                                      ^^^^^ keyword.other.sql
--                                                                            ^^^^ keyword.other.sql
--                                                                                 ^^^^^^^^^ support.function.sql
--                                                                                                 ^ variable.name.table.sql
--                                                                                                   ^^^^ keyword.other.sql
--                                                                                                        ^^^^ keyword.other.sql
--                                                                                                               ^^^^^ keyword.other.sql
--                                                                                                                         ^^^^^ keyword.other.sql
--                                                                                                                               ^^^^ keyword.other.sql
--                                                                                                                                               ^ variable.name.table.sql

-- <select statement> with GROUP BY, HAVING, WINDOW, ORDER BY and LIMIT <expression>, <expression>
SELECT a, count(*) FROM t GROUP BY a HAVING count(*) > 1 ORDER BY a DESC NULLS LAST LIMIT 10, 20;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^^^^ meta.statement.select.sql - meta.function-call.identifier
--        ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--             ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                          ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                               ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                                                                              ^ - meta.statement
--                        ^^^^^ keyword.other.sql
--                              ^^ keyword.other.sql
--                                   ^^^^^^ keyword.other.sql
--                                                                       ^^^^^ keyword.other.sql
--                                                                             ^^^^ keyword.other.sql
--                                                                                  ^^^^^ keyword.other.sql
--                                                                                            ^^ constant.numeric.value.sql

-- <window definition> and <frame spec>
SELECT sum(a) OVER (w ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW EXCLUDE TIES) FROM t WINDOW w AS (PARTITION BY b ORDER BY c GROUPS 1 PRECEDING EXCLUDE NO OTHERS);
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--           ^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                  ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                                                                                                      ^ - meta.statement - meta.group
--            ^^^^ keyword.other.sql
--                    ^^^^ keyword.other.sql
--                                 ^^^^^^^^^ keyword.other.sql
--                                           ^^^^^^^^^ keyword.other.sql
--                                                         ^^^^^^^ keyword.other.sql
--                                                                 ^^^ keyword.other.sql
--                                                                     ^^^^^^^ keyword.other.sql
--                                                                             ^^^^ keyword.other.sql
--                                                                                          ^^^^^^ keyword.other.sql
--                                                                                                       ^^^^^^^^^ keyword.other.sql
--                                                                                                                 ^^ keyword.other.sql
--                                                                                                                                 ^^^^^^ keyword.other.sql
--                                                                                                                                                               ^^^^^^ keyword.other.sql

-- <compound operator> ::= UNION [ ALL ] | INTERSECT | EXCEPT ; VALUES ( <expression> [ , ... ] ) [ , ... ]
SELECT 1 UNION ALL SELECT 2 INTERSECT SELECT 3 EXCEPT VALUES (4), (5);
-- <- meta.statement.select.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                           ^^^ meta.statement.select.sql meta.group.sql
--                                                              ^^ meta.statement.select.sql - meta.group
--                                                                ^^^ meta.statement.select.sql meta.group.sql
--                                                                   ^ - meta.statement - meta.group
--       ^^^^^ keyword.other.sql
--             ^^^ keyword.other.sql
--                          ^^^^^^^^^ keyword.other.sql
--                                             ^^^^^^ keyword.other.sql
--                                                    ^^^^^^ keyword.other.verb.sql

-- SELECT [ DISTINCT | ALL ] ; <table or subquery> ::= <table name> [ AS ] <alias> ; <join operator> ::= INNER JOIN
SELECT ALL a FROM t AS x INNER JOIN u AS y ON 1;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                             ^ - meta.statement
--     ^^^ keyword.other.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^ variable.name.table.sql
--                       ^^^^^ keyword.other.sql
--                             ^^^^ keyword.other.sql
--                                       ^ variable.name.table.sql

-- <ordering term> ::= <expression> [ COLLATE <collation name> ] [ ASC | DESC ] [ NULLS { FIRST | LAST } ]
SELECT DISTINCT a FROM t ORDER BY a COLLATE nocase ASC NULLS FIRST;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                ^ - meta.statement
--     ^^^^^^^^ keyword.other.sql
--                                  ^^^^^^^ keyword.other.sql
--                                                 ^^^ keyword.other.sql
--                                                     ^^^^^ keyword.other.sql
--                                                           ^^^^^ keyword.other.sql

-- <frame spec> ::= { RANGE | ROWS | GROUPS } BETWEEN <frame start> AND <frame end>
SELECT sum(a) OVER (ORDER BY b RANGE BETWEEN CURRENT ROW AND 1 FOLLOWING EXCLUDE CURRENT ROW), count(*) OVER (GROUPS BETWEEN 1 PRECEDING AND UNBOUNDED FOLLOWING EXCLUDE GROUP) FROM t;
-- <- meta.statement.select.sql - meta.function-call.identifier
-- ^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--           ^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                           ^^ meta.statement.select.sql - meta.group - meta.function-call.identifier
--                                                                                             ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                                                                                  ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                                                                                     ^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                                                                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                                                                                                             ^^^^^^^ meta.statement.select.sql - meta.group
--                                                                                                                                                                                    ^ - meta.statement
--                             ^^^^^ keyword.other.sql
--                                           ^^^^^^^ keyword.other.sql
--                                                   ^^^ keyword.other.sql
--                                                             ^^^^^^^^^ keyword.other.sql
--                                                                       ^^^^^^^ keyword.other.sql
--                                                                                                            ^^^^^^ keyword.other.sql
--                                                                                                                             ^^^^^^^^^ keyword.other.sql
--                                                                                                                                           ^^^^^^^^^ keyword.other.sql
--                                                                                                                                                                       ^^^^^ keyword.other.sql

-- (incomplete statement)
SELECT a FROM t WHERE a IN
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql
-- ^^^^^ meta.statement.select.sql
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- <join clause>
SELECT 1 FROM a NATURAL LEFT OUTER JOIN b CROSS JOIN c INNER JOIN d USING (id);
-- <- meta.statement.select.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                        ^^^^ meta.statement.select.sql meta.group.sql
--                                                                            ^ - meta.statement - meta.group
--              ^^^^^^^ keyword.other.sql
--                                      ^ variable.name.table.sql
--                                                   ^ variable.name.table.sql
--                                                                ^ variable.name.table.sql

-- <qualified table name> INDEXED | NOT (incomplete)
SELECT 1 FROM t INDEXED ORDER BY a; SELECT 1 FROM t NOT WHERE b;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                ^^ - meta.statement
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                             ^ - meta.statement
--                      ^^^^^ keyword.other.sql
--                                                      ^^^^^ keyword.other.sql

-- <select statement> (clauses ending a table name without alias)
SELECT * FROM a EXCEPT SELECT * FROM b INTERSECT SELECT * FROM c UNION SELECT * FROM d ORDER BY 1 LIMIT 1 OFFSET 2;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                ^ - meta.statement
--              ^^^^^^ keyword
--                                     ^^^^^^^^^ keyword
--                                                               ^^^^^ keyword
--                                                                                     ^^^^^ keyword
--                                                                                                ^^^^^ keyword
--                                                                                                        ^^^^^^ keyword

-- <select statement> (words following a table name, no alias)
SELECT * FROM a INDEXED BY i; SELECT * FROM a NATURAL JOIN b; SELECT * FROM c JOIN d USING (e);
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^^ - meta.statement
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                          ^^ - meta.statement
--                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                                         ^^^ meta.statement.select.sql meta.group.sql
--                                                                                            ^ - meta.statement - meta.group
--              ^^^^^^^ keyword.other.sql
--                                            ^^^^^^^ keyword.other.sql
--                                                                                   ^^^^^ keyword.other.sql

-- FROM <table name> , ... (bare aliases spelled like words of other dialects)
SELECT * FROM a, b fetch, (SELECT 2) fetch;
-- <- meta.statement.select.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                        ^ meta.statement.select.sql meta.group.sql
--                         ^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                 ^ meta.statement.select.sql meta.group.sql
--                                  ^^^^^^ meta.statement.select.sql - meta.group
--                                        ^ - meta.statement
--               ^ variable.name.table.sql
--                 ^^^^^ variable.name.table.sql
--                                   ^^^^^ variable.name.table.sql

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

-- UPDATE [ OR <conflict resolution> ] [ <schema name> . ] <table name> [ AS <alias> ] [ INDEXED BY <index name> | NOT INDEXED ] SET <assignment> [ , ... ] [ FROM <from clause> ] [ WHERE <expression> ] [ <returning clause> ]
UPDATE OR FAIL s.t AS x NOT INDEXED SET a = 1, (b, c) = (2, 3) FROM u WHERE d RETURNING a;
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.group
--                                             ^^^^^^ meta.statement.update.sql meta.group.sql
--                                                   ^^^ meta.statement.update.sql - meta.group
--                                                      ^^^^^^ meta.statement.update.sql meta.group.sql
--                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.group
--                                                                                       ^ - meta.statement
-- ^^^ keyword.other.verb.sql
--     ^^ keyword.other.sql
--        ^^^^ storage.modifier.sqlite
--             ^ variable.name.database.sql
--               ^ variable.name.table.sql
--                    ^ variable.name.table.sql
--                          ^^^^^^^ keyword.other.sql
--                                  ^^^ keyword.other.verb.sql
--                                                             ^^^^ keyword.other.sql
--                                                                  ^ variable.name.table.sql
--                                                                            ^^^^^^^^^ keyword.other.sql
UPDATE t INDEXED BY i SET a = a + 1;
-- <- meta.statement.update.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                 ^ - meta.statement
--     ^ variable.name.table.sql
--       ^^^^^^^ keyword.other.sql
--                  ^ variable.name.index.sql

-- (incomplete statement)
UPDATE t SET
-- <- meta.statement.update.sql
-- ^^^^^^^^^ meta.statement.update.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.update
-- ^^^^^ meta.statement.select.sql - meta.statement.update
--      ^ - meta.statement
-- ^^^ keyword.other.verb.sql

-- UPDATE <qualified table name> SET ... FROM <join clause>
UPDATE t SET a = 1 FROM u LEFT JOIN v ON u.a = v.a;
-- <- meta.statement.update.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                                ^ - meta.statement
--                      ^ variable.name.table.sql
--                                  ^ variable.name.table.sql
--                                    ^^ keyword.control.conditional.sql

-- ----------------------------------------------------------------------------
-- VACUUM statements
-- ----------------------------------------------------------------------------

-- VACUUM [ <schema name> ] [ INTO <filename> ]
VACUUM; VACUUM main INTO 'backup.db'; VACUUM INTO :file;
-- <- meta.statement.vacuum.sql keyword.other.verb.sql
-- ^^^ meta.statement.vacuum.sql
--    ^^ - meta.statement
--      ^^^^^^^^^^^^^^^^^ meta.statement.vacuum.sql - meta.string
--                       ^^^^^^^^^^^ meta.statement.vacuum.sql meta.string.sql
--                                  ^^ - meta.statement - meta.string
--                                    ^^^^^^^^^^^^^^^^^ meta.statement.vacuum.sql
--                                                     ^ - meta.statement
-- ^^^ keyword.other.verb.sql
--             ^^^^ variable.name.database.sql
--                  ^^^^ keyword.other.sql
--                                                ^^^^^ variable.parameter.sql

-- (incomplete statement)
VACUUM main INTO
-- <- meta.statement.vacuum.sql
-- ^^^^^^^^^^^^^ meta.statement.vacuum.sql
; SELECT 1;
-- <- - meta.statement
-- ^^^^^^^ meta.statement.select.sql - meta.statement.vacuum
--        ^ - meta.statement
-- ^^^^^ keyword.other.verb.sql

-- VACUUM <schema name> INTO <filename> (with comments)
VACUUM /*c*/ main INTO 'f' ;
-- <- meta.statement.vacuum.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.vacuum.sql - meta.string
--                     ^^^ meta.statement.vacuum.sql meta.string.sql
--                        ^ meta.statement.vacuum.sql - meta.string
--                         ^ - meta.statement
--     ^^^^^ comment.block.sql
--           ^^^^ variable.name.database.sql
--                ^^^^ keyword.other.sql

-- comments adjacent to a name
VACUUM main/*c*/
-- <- meta.statement.vacuum.sql
-- ^^^^^^^^^^^^^ meta.statement.vacuum.sql
--         ^^^^^ comment.block.sql
;

-- ----------------------------------------------------------------------------
-- WITH statements
-- ----------------------------------------------------------------------------

-- WITH [ RECURSIVE ] <cte name> [ ( <column name> [ , ... ] ) ] AS [ NOT ] MATERIALIZED ( <select statement> ) [ , ... ] <statement>
WITH RECURSIVE c (x) AS MATERIALIZED (SELECT 1), d AS NOT MATERIALIZED (VALUES (2)) SELECT x FROM c;
-- <- meta.statement.with.sql keyword.other.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.with.sql - meta.group
--               ^^^ meta.statement.with.sql meta.group.sql
--                  ^^^^^^^^^^^^^^^^^ meta.statement.with.sql - meta.group
--                                   ^ meta.statement.with.sql meta.group.sql - meta.statement.select
--                                    ^^^^^^^^ meta.statement.with.sql meta.group.sql meta.statement.select.sql
--                                            ^ meta.statement.with.sql meta.group.sql - meta.statement.select
--                                             ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql - meta.group
--                                                                     ^^^^^^^^ meta.statement.with.sql meta.group.sql - meta.group meta.group
--                                                                             ^^^ meta.statement.with.sql meta.group.sql meta.group.sql
--                                                                                ^ meta.statement.with.sql meta.group.sql - meta.group meta.group
--                                                                                 ^ meta.statement.with.sql - meta.group - meta.statement.select
--                                                                                  ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.with
--                                                                                                 ^ - meta.statement
-- ^ keyword.other.sql
--   ^^^^^^^^^ storage.modifier.sql
--                      ^^^^^^^^^^^^ storage.modifier.sql
--                                                    ^^^ keyword.operator.logical.sql
--                                                        ^^^^^^^^^^^^ storage.modifier.sql
--                                                                                  ^^^^^^ keyword.other.verb.sql
WITH c AS (SELECT 1) REPLACE INTO t SELECT * FROM c;
-- <- meta.statement.with.sql - meta.group
-- ^^^^^^^ meta.statement.with.sql - meta.group
--        ^ meta.statement.with.sql meta.group.sql - meta.statement.select
--         ^^^^^^^^ meta.statement.with.sql meta.group.sql meta.statement.select.sql
--                 ^ meta.statement.with.sql meta.group.sql - meta.statement.select
--                  ^ meta.statement.with.sql - meta.group - meta.statement.replace
--                   ^^^^^^^^^^^^^^^ meta.statement.replace.sql - meta.statement.with - meta.statement.select
--                                  ^^^^^^^^^^^^^^^ meta.statement.replace.sql meta.statement.select.sql
--                                                 ^ - meta.statement
--                   ^^^^^^^ keyword.other.verb.sql
--                           ^^^^ keyword.other.sql

-- (incomplete statement)
WITH c AS (
-- <- meta.statement.with.sql - meta.group
-- ^^^^^^^ meta.statement.with.sql - meta.group
--        ^ meta.statement.with.sql meta.group.sql
DROP TABLE t;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^ meta.statement.drop.sql meta.table.sql
--          ^ - meta.statement - meta.table
-- ^ keyword.other.verb.sql
