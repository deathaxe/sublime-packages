-- SYNTAX TEST "Packages/SQL/SQL (ANSI).sublime-syntax"

-- comment
-- <- comment.line.double-dash.sql punctuation.definition.comment.sql
-- ^^^^^^^^^ comment.line.double-dash.sql

/* block */
-- <- comment.block.sql punctuation.definition.comment.begin.sql

-- ###########################################################################
-- IDENTIFIERS
-- ###########################################################################

SELECT "Quoted Column", plain FROM "My Table";
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                           ^ - meta.statement
--     ^^^^^^^^^^^^^^^ meta.column-name.sql
--     ^ punctuation.definition.identifier.begin.sql
--                   ^ punctuation.definition.identifier.end.sql
--                      ^^^^^ meta.column-name.sql
--                                 ^^^^^^^^^^ meta.table-name.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--                    ^ punctuation.separator.sequence.sql
--                            ^^^^ keyword.other.dml.sql
--                                           ^ punctuation.terminator.statement.sql

SELECT `col` FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement
--     ^ - punctuation.definition.identifier
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--      ^^^ meta.column-name.sql
--           ^^^^ keyword.other.dml.sql
--                ^ meta.table-name.sql
--                 ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- STRINGS
-- ###########################################################################

SELECT 'it''s', 'C:\path\';
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--     ^^^^^^^ meta.string.sql string.quoted.single.sql
--        ^^ constant.character.escape.sql
--              ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                 ^^ - constant.character.escape
--                       ^ punctuation.definition.string.end.sql
--                        ^ punctuation.terminator.statement.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--            ^ punctuation.separator.sequence.sql

SELECT N'national', U&'unicode', X'0aFf', X'0g';
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                             ^ - meta.statement
--     ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--     ^^ punctuation.definition.string.begin.sql
--                  ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                  ^^^ punctuation.definition.string.begin.sql
--                               ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^^^^ - invalid
--                                        ^^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ invalid.illegal.not-a-hex-digit.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--                ^ punctuation.separator.sequence.sql
--                             ^ punctuation.separator.sequence.sql
--                                      ^ punctuation.separator.sequence.sql
--                                             ^ punctuation.terminator.statement.sql

SELECT * FROM t WHERE c = "x";
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--                        ^^^ meta.column-name.sql - string
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                           ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- NUMBERS
-- ###########################################################################

SELECT 1, 1.5, .5, 1E10, 1.5e-3, .5E+2;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                    ^ - meta.statement
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--        ^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--             ^^ meta.number.float.decimal.sql constant.numeric.value.sql
--             ^ punctuation.separator.decimal.sql
--                 ^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                       ^^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                               ^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--      ^ punctuation.separator.sequence.sql
--           ^ punctuation.separator.sequence.sql
--               ^ punctuation.separator.sequence.sql
--                     ^ punctuation.separator.sequence.sql
--                             ^ punctuation.separator.sequence.sql
--                                    ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- OPERATORS
-- ###########################################################################

SELECT a || b, a <> b, a <= b, a <=> b;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                    ^ - meta.statement
--       ^^ keyword.operator.concatenation.sql
--               ^^ keyword.operator.comparison.sql
--                       ^^ keyword.operator.comparison.sql
--                               ^^ keyword.operator.comparison.sql
--                                 ^ keyword.operator.comparison.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--          ^ meta.column-name.sql
--           ^ punctuation.separator.sequence.sql
--             ^ meta.column-name.sql
--                  ^ meta.column-name.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql
--                          ^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.column-name.sql
--                                   ^ meta.column-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- DDL
-- ###########################################################################

CREATE GLOBAL TEMPORARY TABLE tmp (
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- <- meta.statement.create.sql keyword.other.ddl.sql
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql keyword.other.ddl.sql
--                      ^^^^^ meta.statement.create.sql keyword.other.ddl.sql
--                            ^^^ entity.name.struct.table.sql
--                                ^ punctuation.section.group.begin.sql
    id integer PRIMARY KEY,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--     ^^^^^^^ storage.type.sql
--             ^^^^^^^^^^^ storage.modifier.sql
--  ^^ meta.column-name.sql variable.other.member.declaration.sql
--                        ^ punctuation.separator.sequence.sql
    name character varying(100) NOT NULL,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--       ^^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--                              ^^^ keyword.operator.logical.sql
--                                  ^^^^ constant.language.null.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                      ^ punctuation.separator.sequence.sql
    price double precision,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--        ^^^^^^^^^^^^^^^^ storage.type.sql
--  ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                        ^ punctuation.separator.sequence.sql
    created timestamp(3) with time zone,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--          ^^^^^^^^^^^^ storage.type.sql
--                       ^^^^^^^^^^^^^^ storage.modifier.sql
--  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                     ^ punctuation.separator.sequence.sql
    doc national character large object,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--  ^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                     ^ punctuation.separator.sequence.sql
    kind enum('a', 'b'),
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--       ^^^^ - storage.type
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^ punctuation.section.group.begin.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^ meta.string.sql string.quoted.single.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--               ^ punctuation.separator.sequence.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^ meta.string.sql string.quoted.single.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.separator.sequence.sql
--       ^^^^ support.type.sql
    parent integer REFERENCES tmp (id) ON DELETE SET NULL
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                 ^^^^^^^^^^ storage.modifier.sql
--                                     ^^^^^^^^^^^^^^^^^^ storage.modifier.sql
--  ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^^^^ storage.type.sql
--                            ^^^ meta.table-name.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^^ meta.column-name.sql
--                                   ^ punctuation.section.group.end.sql
);
-- <- meta.statement.create.sql
-- <- punctuation.section.group.end.sql

CREATE UNIQUE INDEX idx ON tmp (id);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                 ^ - meta.statement
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^ entity.name.struct.index.sql
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--                      ^^ keyword.other.sql
--                         ^^^ meta.table-name.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^ meta.column-name.sql
--                                ^ punctuation.section.group.end.sql
--                                 ^ punctuation.terminator.statement.sql

CREATE FULLTEXT INDEX idx ON tmp (id);
-- <- meta.statement.create.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement
--     ^^^^^^^^ - keyword.other.ddl
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--              ^^^^^ meta.column-name.sql
--                    ^^^ meta.column-name.sql
--                         ^ meta.column-name.sql
--                           ^^^ support.function.sql
--                               ^ punctuation.section.arguments.begin.sql
--                                ^^ meta.column-name.sql
--                                  ^ punctuation.section.arguments.end.sql
--                                   ^ punctuation.terminator.statement.sql
--     ^^^^^^^^ meta.column-name.sql

-- ###########################################################################
-- COMMON TABLE EXPRESSIONS
-- ###########################################################################

WITH RECURSIVE tree (id, parent) AS (
-- <- keyword.other.dml.sql
--   ^^^^^^^^^ keyword.other.dml.sql
--             ^^^^ meta.cte-table-name.sql
--                  ^^^^^^^^^^^^ meta.group
--                               ^^ keyword.operator.assignment.cte.sql
--                                  ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^^ meta.column-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^ meta.column-name.sql
--                             ^ punctuation.section.group.end.sql
    SELECT id, parent FROM nodes
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^ meta.column-name.sql
--           ^ punctuation.separator.sequence.sql
--             ^^^^^^ meta.column-name.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^^^^^ meta.table-name.sql
)
-- <- punctuation.section.group.end.sql
, other AS (SELECT 1)
-- <- - meta.statement
--^^^^^^^^^^ - meta.statement
--          ^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
-- <- punctuation.separator.sequence.cte.sql
--^^^^^ meta.cte-table-name.sql
--      ^^ keyword.operator.assignment.cte.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^ keyword.other.dml.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.section.group.end.sql
SELECT * FROM tree;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                ^ - meta.statement
-- <- keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^ meta.table-name.sql
--                ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- SET OPERATIONS
-- ###########################################################################

SELECT a FROM t UNION ALL SELECT a FROM u INTERSECT SELECT a FROM v EXCEPT DISTINCT SELECT a FROM w;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                 ^ - meta.statement
--              ^^^^^^^^^ keyword.other.dml.sql
--                                        ^^^^^^^^^ keyword.other.dml.sql
--                                                                  ^^^^^^^^^^^^^^^ keyword.other.dml.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--                        ^^^^^^ keyword.other.dml.sql
--                               ^ meta.column-name.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                                  ^^^^^^ keyword.other.dml.sql
--                                                         ^ meta.column-name.sql
--                                                           ^^^^ keyword.other.dml.sql
--                                                                ^ meta.table-name.sql
--                                                                                  ^^^^^^ keyword.other.dml.sql
--                                                                                         ^ meta.column-name.sql
--                                                                                           ^^^^ keyword.other.dml.sql
--                                                                                                ^ meta.table-name.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- WINDOW FUNCTIONS
-- ###########################################################################

SELECT SUM(x) OVER (PARTITION BY a ORDER BY b DESC NULLS LAST
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                  ^^^^^^^^^^^^ keyword.other.sql
--                                 ^^^^^^^^ keyword.other.sql
--                                            ^^^^ keyword.other.order.sql
--                                                 ^^^^^^^^^^ keyword.other.order.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--                 ^ punctuation.section.group.begin.sql
--                               ^ meta.column-name.sql
--                                          ^ meta.column-name.sql
                    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^^^^^^^^^^^^ keyword.other.sql
--                               ^^^^^^^^^ keyword.other.sql
--                                         ^^^^^^^^^ keyword.other.sql
--                                                   ^^^ keyword.operator.logical.sql
--                                                       ^^^^^^^^^^^ keyword.other.sql
                    EXCLUDE TIES) AS s,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^^^^^^^^^^^^ keyword.other.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^ keyword.operator.assignment.alias.sql
--                                   ^ meta.alias.column.sql
--                                    ^ punctuation.separator.sequence.sql
       COUNT(*) OVER w
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--              ^^^^ keyword.other.sql
--     ^^^^^ support.function.aggregate.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^ constant.other.wildcard.asterisk.sql
--            ^ punctuation.section.arguments.end.sql
--                   ^ meta.column-name.sql
FROM t
-- <- meta.statement.select.sql
--^^^^ meta.statement.select.sql
-- <- keyword.other.dml.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql
WINDOW w AS (ORDER BY a);
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                      ^ - meta.statement
-- <- keyword.other.dml.sql
--     ^ entity.name.window.sql
--       ^^ keyword.operator.assignment.sql
--          ^^^^^^^^^^^^ meta.group.sql
--           ^^^^^^^^ keyword.other.sql
--                      ^ punctuation.terminator.statement.sql
--          ^ punctuation.section.group.begin.sql
--                    ^ meta.column-name.sql
--                     ^ punctuation.section.group.end.sql

SELECT COUNT(*) FILTER (WHERE a > 1) FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                         ^ - meta.statement
--              ^^^^^^ keyword.other.dml.sql
--                     ^^^^^^^^^^^^^ meta.aggregate-filter.sql meta.group.sql
--                      ^^^^^ keyword.other.dml.sql
--                                   ^^^^ keyword.other.dml.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^ support.function.aggregate.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^ constant.other.wildcard.asterisk.sql
--            ^ punctuation.section.arguments.end.sql
--                                        ^ meta.table-name.sql
--                                         ^ punctuation.terminator.statement.sql
--                     ^ punctuation.section.group.begin.sql
--                            ^ meta.column-name.sql
--                              ^ keyword.operator.comparison.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql

SELECT filter FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
--     ^^^^^^ meta.column-name.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--            ^^^^ keyword.other.dml.sql
--                 ^ meta.table-name.sql
--                  ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- ROW LIMITING
-- ###########################################################################

SELECT a FROM t ORDER BY a NULLS FIRST OFFSET 10 ROWS FETCH FIRST 5 ROWS ONLY;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                           ^ - meta.statement
--                         ^^^^^^^^^^^ keyword.other.order.sql
--                                     ^^^^^^ keyword.other.dml.sql
--                                            ^^ constant.numeric.value.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^^^^^^^^^^^ keyword.other.dml.sql
--                                                                ^ constant.numeric.value.sql
--                                                                  ^^^^^^^^^ keyword.other.dml.sql
--                                                                           ^ punctuation.terminator.statement.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql

SELECT a FROM t FETCH NEXT ROW WITH TIES;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                      ^ - meta.statement
--              ^^^^^^^^^^ keyword.other.dml.sql
--                         ^^^^^^^^^^^^^ keyword.other.dml.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--                                      ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- EXPRESSIONS
-- ###########################################################################

SELECT CAST(a AS character varying(10)), a IS NOT DISTINCT FROM b;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                               ^ - meta.statement
--     ^^^^ meta.function-call.sql support.function.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql meta.group.sql
--            ^^ keyword.operator.assignment.sql
--               ^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--                                         ^^^^^^^^^^^^^^^^^^^^ keyword.operator.logical.sql
--                                                              ^ meta.column-name.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^ meta.column-name.sql
--                                                               ^ punctuation.terminator.statement.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.column-name.sql
--                                    ^ punctuation.section.arguments.end.sql

SELECT LOCALTIMESTAMP, CURRENT_DATE;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                 ^ - meta.statement
--     ^^^^^^^^^^^^^^ support.function.scalar.sql
--                     ^^^^^^^^^^^^ support.function.scalar.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--                   ^ punctuation.separator.sequence.sql
--                                 ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- TRANSACTIONS
-- ###########################################################################

START TRANSACTION;
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--               ^ - meta.statement
-- <- keyword.other.luw.sql
-- ^^^^^^^^^^^^^^ keyword.other.luw.sql
--               ^ punctuation.terminator.statement.sql
SAVEPOINT sp1;
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^ meta.statement.transaction.sql
--           ^ - meta.statement
-- <- keyword.other.luw.sql
--        ^^^ meta.savepoint-name.sql
--           ^ punctuation.terminator.statement.sql
ROLLBACK WORK TO SAVEPOINT sp1;
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                            ^ - meta.statement
-- <- keyword.other.luw.sql
-- ^^^^^^^^^^ keyword.other.luw.sql
--            ^^^^^^^^^^^^ keyword.other.luw.sql
--                         ^^^ meta.savepoint-name.sql
--                            ^ punctuation.terminator.statement.sql
RELEASE SAVEPOINT sp1;
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                   ^ - meta.statement
-- <- keyword.other.luw.sql
--                ^^^ meta.savepoint-name.sql
--      ^^^^^^^^^ keyword.other.luw.sql
--                   ^ punctuation.terminator.statement.sql
COMMIT WORK;
-- <- meta.statement.transaction.sql
--^^^^^^^^^ meta.statement.transaction.sql
--         ^ - meta.statement
-- <- keyword.other.luw.sql
-- ^^^^^^^^ keyword.other.luw.sql
--         ^ punctuation.terminator.statement.sql

-- leading-dot numbers must not follow identifiers
SELECT t.5, x + .5e2;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
--      ^ punctuation.accessor.dot.sql
--       ^ - constant.numeric
--              ^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--        ^ punctuation.separator.sequence.sql
--          ^ meta.column-name.sql
--            ^ keyword.operator.arithmetic.sql
--                  ^ punctuation.terminator.statement.sql
--       ^ meta.column-name.sql

-- ###########################################################################
-- SELECT statements
-- ###########################################################################

SELECT a FROM t WHERE b = 1 ORDER BY a;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                    ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^^^^^^ keyword.other.dml.sql
--                                ^^ keyword.other.dml.sql
--                                   ^ meta.column-name.sql
--                                    ^ punctuation.terminator.statement.sql

SELECT 1 UNION ALL SELECT 2 EXCEPT SELECT 3;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                         ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^^^^^^ keyword.other.dml.sql
--             ^^^ keyword.other.dml.sql
--                 ^^^^^^ keyword.other.dml.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^^^^^^ keyword.other.dml.sql
--                                 ^^^^^^ keyword.other.dml.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.terminator.statement.sql

SELECT * FROM (SELECT a FROM t) AS x;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--            ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--             ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                            ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--                             ^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                  ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                            ^ punctuation.section.group.end.sql
--                              ^^ keyword.operator.assignment.alias.sql
--                                 ^ meta.alias.table.sql
--                                  ^ punctuation.terminator.statement.sql

INSERT INTO t SELECT * FROM u;
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^ meta.statement.insert.sql
--            ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
-- <- - meta.statement.select
--^^^^^^^^^^^^ - meta.statement.select
--            ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                           ^ - meta.statement
--            ^^^^^^ keyword.other.dml.sql
--                   ^ constant.other.wildcard.asterisk.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.table-name.sql
--                           ^ punctuation.terminator.statement.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql

WITH c AS (SELECT 1) SELECT * FROM c;
-- <- - meta.statement.select
--^^^^^^^^^ - meta.statement.select
--         ^^^^^^^^ meta.group.sql meta.statement.select.sql
--                 ^^ - meta.statement.select
--                   ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                  ^ - meta.statement
--         ^^^^^^ keyword.other.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^^^^^^ keyword.other.dml.sql
--                          ^ constant.other.wildcard.asterisk.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql
-- <- keyword.other.dml.sql
--^^ keyword.other.dml.sql
--   ^ meta.cte-table-name.sql
--     ^^ keyword.operator.assignment.cte.sql
--        ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql

SELECT a
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
  FROM t
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ meta.table-name.sql
 WHERE x IN (SELECT y FROM u)
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--          ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--           ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                          ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^ keyword.operator.logical.sql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^ keyword.other.dml.sql
--                  ^ meta.column-name.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^ meta.table-name.sql
--                          ^ punctuation.section.group.end.sql
;
-- <- - meta.statement
-- <- punctuation.terminator.statement.sql

SELECT 1
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
CREATE TABLE x (a int);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- <- - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^ - meta.statement.select
--                    ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                    ^ punctuation.terminator.statement.sql

SELECT * FROM t FOR UPDATE NOWAIT;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                               ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                  ^^^^^^ keyword.other.dml.sql
--                         ^^^^^^ keyword.other.dml.sql
--                               ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- Nested SELECT statements
-- ###########################################################################

SELECT a, (SELECT max(b) FROM u WHERE u.id = t.id) AS m FROM t;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                               ^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                            ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.dml.sql
--                ^^^ support.function.aggregate.sql
--                   ^ punctuation.section.arguments.begin.sql
--                    ^ meta.column-name.sql
--                     ^ punctuation.section.arguments.end.sql
--                       ^^^^ keyword.other.dml.sql
--                            ^ meta.table-name.sql
--                              ^^^^^ keyword.other.dml.sql
--                                    ^ meta.column-name.sql
--                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                      ^^ meta.column-name.sql
--                                         ^ keyword.operator.comparison.sql
--                                           ^ meta.column-name.sql
--                                            ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                             ^^ meta.column-name.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^ keyword.operator.assignment.alias.sql
--                                                    ^ meta.alias.column.sql
--                                                      ^^^^ keyword.other.dml.sql
--                                                           ^ meta.table-name.sql
--                                                            ^ punctuation.terminator.statement.sql

SELECT * FROM t WHERE EXISTS (SELECT 1 FROM u WHERE u.id IN (SELECT id FROM v));
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                                           ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select meta.statement.select - meta.statement.select meta.statement.select meta.statement.select meta.statement.select
--                                                                           ^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                                                            ^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                             ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^ keyword.other.dml.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^ meta.table-name.sql
--                                            ^^^^^ keyword.other.dml.sql
--                                                  ^ meta.column-name.sql
--                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                    ^^ meta.column-name.sql
--                                                       ^^ keyword.operator.logical.sql
--                                                          ^ punctuation.section.group.begin.sql
--                                                           ^^^^^^ keyword.other.dml.sql
--                                                                  ^^ meta.column-name.sql
--                                                                     ^^^^ keyword.other.dml.sql
--                                                                          ^ meta.table-name.sql
--                                                                           ^ punctuation.section.group.end.sql
--                                                                            ^ punctuation.section.group.end.sql
--                                                                             ^ punctuation.terminator.statement.sql

SELECT * FROM (SELECT * FROM (SELECT 1 AS a) AS x) AS y;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--             ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                            ^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select meta.statement.select - meta.statement.select meta.statement.select meta.statement.select meta.statement.select
--                                         ^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                               ^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                     ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.dml.sql
--                    ^ constant.other.wildcard.asterisk.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^ keyword.other.dml.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^^ keyword.operator.assignment.alias.sql
--                                        ^ meta.alias.column.sql
--                                         ^ punctuation.section.group.end.sql
--                                           ^^ keyword.operator.assignment.alias.sql
--                                              ^ meta.alias.table.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^ keyword.operator.assignment.alias.sql
--                                                    ^ meta.alias.table.sql
--                                                     ^ punctuation.terminator.statement.sql

SELECT * FROM t JOIN (SELECT id FROM u) AS s ON s.id = t.id;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                    ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                         ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^ keyword.other.dml.sql
--                           ^^ meta.column-name.sql
--                              ^^^^ keyword.other.dml.sql
--                                   ^ meta.table-name.sql
--                                    ^ punctuation.section.group.end.sql
--                                      ^^ keyword.operator.assignment.alias.sql
--                                         ^ meta.alias.table.sql
--                                           ^^ keyword.control.conditional.sql
--                                              ^ meta.column-name.sql
--                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                ^^ meta.column-name.sql
--                                                   ^ keyword.operator.comparison.sql
--                                                     ^ meta.column-name.sql
--                                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                       ^^ meta.column-name.sql
--                                                         ^ punctuation.terminator.statement.sql

SELECT CASE WHEN a > (SELECT 1) THEN (SELECT 2) ELSE 0 END FROM t;
--     ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql
--                    ^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql meta.statement.select.sql
--                            ^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql
--                                    ^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql meta.statement.select.sql
--                                            ^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                    ^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                            ^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                    ^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                            ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                               ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^ keyword.control.conditional.case.sql
--          ^^^^ keyword.control.conditional.when.sql
--               ^ meta.column-name.sql
--                 ^ keyword.operator.comparison.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^ keyword.other.dml.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.section.group.end.sql
--                              ^^^^ keyword.control.conditional.then.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^^^ keyword.other.dml.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.section.group.end.sql
--                                              ^^^^ keyword.control.conditional.else.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                     ^^^ keyword.control.conditional.end.sql
--                                                         ^^^^ keyword.other.dml.sql
--                                                              ^ meta.table-name.sql
--                                                               ^ punctuation.terminator.statement.sql

SELECT COALESCE((SELECT a FROM u FETCH FIRST 1 ROW ONLY), 0) FROM t;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                                     ^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                 ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^ support.function.sql
--             ^ punctuation.section.arguments.begin.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^^^ keyword.other.dml.sql
--                      ^ meta.column-name.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql
--                               ^^^^^^ keyword.other.dml.sql
--                                     ^^^^^ keyword.other.dml.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^^ keyword.other.dml.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                      ^ punctuation.separator.arguments.sql
--                                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^ punctuation.section.arguments.end.sql
--                                                           ^^^^ keyword.other.dml.sql
--                                                                ^ meta.table-name.sql
--                                                                 ^ punctuation.terminator.statement.sql

SELECT * FROM t WHERE a IN (SELECT a FROM u UNION SELECT a FROM v) ORDER BY a;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                                               ^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                           ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.logical.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^^^^^ keyword.other.dml.sql
--                                 ^ meta.column-name.sql
--                                   ^^^^ keyword.other.dml.sql
--                                        ^ meta.table-name.sql
--                                          ^^^^^ keyword.other.dml.sql
--                                                ^^^^^^ keyword.other.dml.sql
--                                                       ^ meta.column-name.sql
--                                                         ^^^^ keyword.other.dml.sql
--                                                              ^ meta.table-name.sql
--                                                               ^ punctuation.section.group.end.sql
--                                                                 ^^^^^^ keyword.other.dml.sql
--                                                                       ^^ keyword.other.dml.sql
--                                                                          ^ meta.column-name.sql
--                                                                           ^ punctuation.terminator.statement.sql

SELECT * FROM (SELECT a FROM t ORDER BY a OFFSET 1 ROWS) AS x;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                                     ^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                           ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                             ^^^^^^ keyword.other.dml.sql
--                                   ^^ keyword.other.dml.sql
--                                      ^ meta.column-name.sql
--                                        ^^^^^^ keyword.other.dml.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                       ^^ keyword.operator.assignment.alias.sql
--                                                          ^ meta.alias.table.sql
--                                                           ^ punctuation.terminator.statement.sql

SELECT a
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
  FROM t
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ meta.table-name.sql
 WHERE a = (
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^ keyword.operator.comparison.sql
--         ^ punctuation.section.group.begin.sql
       SELECT max(a)
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--     ^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--     ^^^^^^ keyword.other.dml.sql
--            ^^^ support.function.aggregate.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.section.arguments.end.sql
         FROM u
-- <- meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
        WHERE b IN (SELECT b FROM v)
-- <- meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                  ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select meta.statement.select - meta.statement.select meta.statement.select meta.statement.select meta.statement.select
--                                 ^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--      ^^^^^ keyword.other.dml.sql
--            ^ meta.column-name.sql
--              ^^ keyword.operator.logical.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^^ keyword.other.dml.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.dml.sql
--                                ^ meta.table-name.sql
--                                 ^ punctuation.section.group.end.sql
       )
-- <- meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--     ^ meta.statement.select.sql - meta.statement.select meta.statement.select
--     ^ punctuation.section.group.end.sql
 ORDER BY a
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^ keyword.other.dml.sql
--     ^^ keyword.other.dml.sql
--        ^ meta.column-name.sql
;
-- <- - meta.statement
-- <- punctuation.terminator.statement.sql

WITH c AS (SELECT * FROM (SELECT 1) AS x) SELECT * FROM c WHERE a IN (SELECT a FROM c);
-- <- - meta.statement.select
--^^^^^^^^^ - meta.statement.select
--         ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                        ^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                ^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                      ^^ - meta.statement.select
--                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                    ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                                                                   ^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                                    ^ - meta.statement
--         ^^^^^^ keyword.other.dml.sql
--                ^ constant.other.wildcard.asterisk.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^^^ keyword.other.dml.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^ keyword.operator.assignment.alias.sql
--                                     ^ meta.alias.table.sql
--                                        ^^^^^^ keyword.other.dml.sql
--                                               ^ constant.other.wildcard.asterisk.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                      ^ meta.table-name.sql
--                                                        ^^^^^ keyword.other.dml.sql
--                                                              ^ meta.column-name.sql
--                                                                ^^ keyword.operator.logical.sql
--                                                                   ^ punctuation.section.group.begin.sql
--                                                                    ^^^^^^ keyword.other.dml.sql
--                                                                           ^ meta.column-name.sql
--                                                                             ^^^^ keyword.other.dml.sql
--                                                                                  ^ meta.table-name.sql
--                                                                                   ^ punctuation.section.group.end.sql
--                                                                                    ^ punctuation.terminator.statement.sql
-- <- keyword.other.dml.sql
--^^ keyword.other.dml.sql
--   ^ meta.cte-table-name.sql
--     ^^ keyword.operator.assignment.cte.sql
--        ^ punctuation.section.group.begin.sql
--                                      ^ punctuation.section.group.end.sql

INSERT INTO t SELECT * FROM u WHERE a IN (SELECT a FROM v);
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^ meta.statement.insert.sql
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                                        ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql meta.statement.select.sql
--                                                       ^ meta.statement.insert.sql meta.statement.select.sql
-- <- - meta.statement.select
--^^^^^^^^^^^^ - meta.statement.select
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                        ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                                       ^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                        ^ - meta.statement
--            ^^^^^^ keyword.other.dml.sql
--                   ^ constant.other.wildcard.asterisk.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.table-name.sql
--                            ^^^^^ keyword.other.dml.sql
--                                  ^ meta.column-name.sql
--                                    ^^ keyword.operator.logical.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^^^^^^ keyword.other.dml.sql
--                                               ^ meta.column-name.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                      ^ meta.table-name.sql
--                                                       ^ punctuation.section.group.end.sql
--                                                        ^ punctuation.terminator.statement.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql

SELECT * FROM t WHERE a > ALL (SELECT a FROM u) AND b = SOME (SELECT b FROM v);
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                             ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                            ^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                            ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select - meta.statement.select meta.statement.select meta.statement.select
--                                                                           ^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                            ^ - meta.statement
--                        ^^^ keyword.operator.logical.sql
--                                                      ^^^^ keyword.operator.logical.sql
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^^^^^ keyword.other.dml.sql
--                                    ^ meta.column-name.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                            ^ punctuation.section.group.end.sql
--                                              ^^^ keyword.operator.logical.sql
--                                                  ^ meta.column-name.sql
--                                                    ^ keyword.operator.comparison.sql
--                                                      ^^^^ keyword.operator.logical.sql
--                                                           ^ punctuation.section.group.begin.sql
--                                                            ^^^^^^ keyword.other.dml.sql
--                                                                   ^ meta.column-name.sql
--                                                                     ^^^^ keyword.other.dml.sql
--                                                                          ^ meta.table-name.sql
--                                                                           ^ punctuation.section.group.end.sql
--                                                                            ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- CREATE statements
-- ###########################################################################

CREATE TABLE t (
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
    id integer PRIMARY KEY,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^^^^^ storage.type.sql
--             ^^^^^^^ storage.modifier.sql
--                     ^^^ storage.modifier.sql
--                        ^ punctuation.separator.sequence.sql
    name varchar(10) NOT NULL DEFAULT 'x',
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^^^^ storage.type.sql
--              ^ storage.type.sql punctuation.definition.parens.begin.sql
--               ^^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ storage.type.sql punctuation.definition.parens.end.sql
--                   ^^^ keyword.operator.logical.sql
--                       ^^^^ constant.language.null.sql
--                            ^^^^^^^ storage.modifier.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.separator.sequence.sql
    CONSTRAINT fk FOREIGN KEY (id) REFERENCES u (id) ON DELETE CASCADE
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^ storage.modifier.sql
--             ^^ meta.constraint-name.sql
--                ^^^^^^^ storage.modifier.sql
--                        ^^^ storage.modifier.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^ meta.column-name.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^^^^^^^^ storage.modifier.sql
--                                            ^ meta.table-name.sql
--                                              ^ punctuation.section.group.begin.sql
--                                               ^^ meta.column-name.sql
--                                                 ^ punctuation.section.group.end.sql
--                                                   ^^ storage.modifier.sql
--                                                      ^^^^^^ storage.modifier.sql
--                                                             ^^^^^^^ storage.modifier.sql
);
-- <- meta.statement.create.sql
-- <- punctuation.section.group.end.sql

CREATE GLOBAL TEMPORARY TABLE tmp (a integer);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                           ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^ keyword.other.ddl.sql
--                      ^^^^^ keyword.other.ddl.sql
--                            ^^^ entity.name.struct.table.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^ meta.column-name.sql variable.other.member.declaration.sql
--                                   ^^^^^^^ storage.type.sql
--                                          ^ punctuation.section.group.end.sql
--                                           ^ punctuation.terminator.statement.sql

CREATE TABLE t2 AS (SELECT * FROM t) WITH NO DATA;
--                  ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                               ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^^ keyword.context.block.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^^ keyword.other.dml.sql
--                         ^ constant.other.wildcard.asterisk.sql
--                           ^^^^ keyword.other.dml.sql
--                                ^ meta.table-name.sql
--                                 ^ punctuation.section.group.end.sql
--                                   ^^^^ storage.modifier.sql
--                                        ^^ storage.modifier.sql
--                                           ^^^^ storage.modifier.sql
--                                               ^ punctuation.terminator.statement.sql

CREATE VIEW v (a, b) AS SELECT a, b FROM t WITH CASCADED CHECK OPTION;
--                      ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                   ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^ keyword.context.block.sql
--                      ^^^^^^ keyword.other.dml.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ meta.column-name.sql
--                                  ^^^^ keyword.other.dml.sql
--                                       ^ meta.table-name.sql
--                                         ^^^^ storage.modifier.sql
--                                              ^^^^^^^^ storage.modifier.sql
--                                                       ^^^^^ storage.modifier.sql
--                                                             ^^^^^^ storage.modifier.sql
--                                                                   ^ punctuation.terminator.statement.sql

CREATE VIEW w AS WITH c AS (SELECT 1 AS x) SELECT x FROM c;
--                          ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                                         ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                        ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.context.block.sql
--               ^^^^ keyword.other.dml.sql
--                    ^ meta.cte-table-name.sql
--                      ^^ keyword.operator.assignment.cte.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^^^^^ keyword.other.dml.sql
--                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^^ keyword.operator.assignment.alias.sql
--                                      ^ meta.alias.column.sql
--                                       ^ punctuation.section.group.end.sql
--                                         ^^^^^^ keyword.other.dml.sql
--                                                ^ meta.column-name.sql
--                                                  ^^^^ keyword.other.dml.sql
--                                                       ^ meta.table-name.sql
--                                                        ^ punctuation.terminator.statement.sql

CREATE UNIQUE INDEX i ON t (a, b);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                               ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^ entity.name.struct.index.sql
--                    ^^ keyword.other.sql
--                       ^ meta.table-name.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.terminator.statement.sql

CREATE SCHEMA s;
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^ meta.statement.create.sql
--             ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.other.sql
--             ^ punctuation.terminator.statement.sql

CREATE SEQUENCE seq START WITH 1 INCREMENT BY 1;
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                             ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.struct.other.sql
--                  ^^^^^ storage.modifier.sql
--                        ^^^^ storage.modifier.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^^^^^^^^^ storage.modifier.sql
--                                         ^^ storage.modifier.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.terminator.statement.sql

CREATE DOMAIN d AS integer CHECK (VALUE > 0);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                          ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.other.sql
--              ^^ keyword.context.block.sql
--                 ^^^^^^^ storage.type.sql
--                         ^^^^^ keyword.other.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^^^^^ meta.column-name.sql
--                                      ^ keyword.operator.comparison.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.section.group.end.sql
--                                          ^ punctuation.terminator.statement.sql

CREATE FUNCTION f (x integer) RETURNS integer RETURN x + 1;
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                        ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql
--                   ^^^^^^^ storage.type.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^^^^^^^ storage.type.sql
--                                            ^^^^^^ keyword.control.flow.return.sql
--                                                   ^ meta.column-name.sql
--                                                     ^ keyword.operator.arithmetic.sql
--                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                        ^ punctuation.terminator.statement.sql

CREATE PROCEDURE p ()
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN ATOMIC
-- <- meta.statement.create.sql
--^^^^^^^^^^ meta.statement.create.sql
-- <- keyword.control.flow.begin.sql
--^^^ keyword.control.flow.begin.sql
--    ^^^^^^ keyword.control.flow.begin.sql
    DELETE FROM t;
--  ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.delete.sql
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
--               ^ punctuation.terminator.statement.sql
    INSERT INTO t VALUES (1);
--  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.insert.sql
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
--                ^^^^^^ keyword.other.dml.II.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.section.group.end.sql
--                          ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql
--^ meta.statement.create.sql
-- ^ - meta.statement
-- <- keyword.control.flow.end.sql
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

CREATE ROLE r;
-- <- meta.statement.create.sql
--^^^^^^^^^^^ meta.statement.create.sql
--           ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--           ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- SQL:2016 features
-- ###########################################################################

MERGE INTO t AS tgt USING s ON tgt.id = s.id WHEN MATCHED AND s.x > 0 THEN UPDATE SET a = s.a WHEN NOT MATCHED THEN INSERT (id, a) VALUES (s.id, s.a);
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                                                                                                                   ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--           ^^ keyword.operator.assignment.alias.sql
--              ^^^ meta.alias.table.sql
--                  ^^^^^ keyword.other.dml.sql
--                        ^ meta.table-name.sql
--                          ^^ keyword.control.conditional.sql
--                             ^^^ meta.column-name.sql
--                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                 ^^ meta.column-name.sql
--                                    ^ keyword.operator.comparison.sql
--                                      ^ meta.column-name.sql
--                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                        ^^ meta.column-name.sql
--                                           ^^^^ keyword.control.conditional.sql
--                                                ^^^^^^^ keyword.control.conditional.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^ meta.column-name.sql
--                                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                              ^ meta.column-name.sql
--                                                                ^ keyword.operator.comparison.sql
--                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                    ^^^^ keyword.control.conditional.sql
--                                                                         ^^^^^^ keyword.other.dml.sql
--                                                                                ^^^ keyword.other.dml.sql
--                                                                                    ^ meta.column-name.sql
--                                                                                      ^ keyword.operator.comparison.sql
--                                                                                        ^ meta.column-name.sql
--                                                                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                          ^ meta.column-name.sql
--                                                                                            ^^^^ keyword.control.conditional.sql
--                                                                                                 ^^^ keyword.control.conditional.sql
--                                                                                                     ^^^^^^^ keyword.control.conditional.sql
--                                                                                                             ^^^^ keyword.control.conditional.sql
--                                                                                                                  ^^^^^^ keyword.other.dml.sql
--                                                                                                                         ^ punctuation.section.group.begin.sql
--                                                                                                                          ^^ meta.column-name.sql
--                                                                                                                            ^ punctuation.separator.sequence.sql
--                                                                                                                              ^ meta.column-name.sql
--                                                                                                                               ^ punctuation.section.group.end.sql
--                                                                                                                                 ^^^^^^ keyword.other.dml.II.sql
--                                                                                                                                        ^ punctuation.section.group.begin.sql
--                                                                                                                                         ^ meta.column-name.sql
--                                                                                                                                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                           ^^ meta.column-name.sql
--                                                                                                                                             ^ punctuation.separator.sequence.sql
--                                                                                                                                               ^ meta.column-name.sql
--                                                                                                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                                 ^ meta.column-name.sql
--                                                                                                                                                  ^ punctuation.section.group.end.sql
--                                                                                                                                                   ^ punctuation.terminator.statement.sql

CALL p(1, 'x');
-- <- meta.statement.call.sql
--^^^^^^^^^^^^ meta.statement.call.sql
--            ^ - meta.statement
-- <- keyword.other.sql
--^^ keyword.other.sql
--   ^ support.function.sql
--    ^ punctuation.section.arguments.begin.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.separator.arguments.sql
--        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--         ^ meta.string.sql string.quoted.single.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--           ^ punctuation.section.arguments.end.sql
--            ^ punctuation.terminator.statement.sql

OPEN c;
-- <- meta.statement.cursor.sql
--^^^^ meta.statement.cursor.sql
--    ^ - meta.statement
-- <- keyword.other.sql
--^^ keyword.other.sql
--   ^ meta.cursor-name.sql
--    ^ punctuation.terminator.statement.sql

FETCH NEXT FROM c INTO v1, v2;
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                           ^ - meta.statement
-- <- keyword.other.sql
--^^^ keyword.other.sql
--    ^^^^ keyword.other.sql
--         ^^^^ keyword.other.sql
--              ^ meta.cursor-name.sql
--                ^^^^ keyword.other.sql
--                     ^^ variable.other.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^ variable.other.sql
--                           ^ punctuation.terminator.statement.sql

CLOSE c;
-- <- meta.statement.cursor.sql
--^^^^^ meta.statement.cursor.sql
--     ^ - meta.statement
-- <- keyword.other.sql
--^^^ keyword.other.sql
--    ^ meta.cursor-name.sql
--     ^ punctuation.terminator.statement.sql

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE, READ ONLY;
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                                     ^ - meta.statement
-- <- keyword.other.dml.sql
--^ keyword.other.dml.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
--                        ^^^^^ keyword.other.luw.sql
--                              ^^^^^^^^^^^^ constant.language.transaction.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^^^^ constant.language.transaction.sql
--                                                 ^^^^ constant.language.transaction.sql
--                                                     ^ punctuation.terminator.statement.sql

SET SCHEMA 'app';
-- <- meta.statement.set.sql
--^^^^^^^^ meta.statement.set.sql
--         ^^^^^^ - meta.statement
-- <- keyword.other.dml.sql
--^ keyword.other.dml.sql
--  ^^^^^^ keyword.other.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^^^ meta.string.sql string.quoted.single.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--              ^ punctuation.terminator.statement.sql

SET ROLE r;
-- <- meta.statement.set.sql
--^^^^^^^^ meta.statement.set.sql
--        ^ - meta.statement
-- <- keyword.other.dml.sql
--^ keyword.other.dml.sql
--  ^^^^ keyword.other.sql
--        ^ punctuation.terminator.statement.sql
--       ^ meta.username.sql

SET SESSION AUTHORIZATION 'u';
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                        ^^^^ - meta.statement
-- <- keyword.other.dml.sql
--^ keyword.other.dml.sql
--  ^^^^^^^ keyword.other.sql
--          ^^^^^^^^^^^^^ keyword.other.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                         ^ meta.string.sql string.quoted.single.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^ punctuation.terminator.statement.sql

SET TIME ZONE LOCAL;
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                 ^ - meta.statement
-- <- keyword.other.dml.sql
--^ keyword.other.dml.sql
--  ^^^^ keyword.other.sql
--       ^^^^ keyword.other.sql
--            ^^^^^ constant.language.sql
--                 ^ punctuation.terminator.statement.sql

DROP TABLE t CASCADE;
-- <- meta.statement.drop.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                  ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^ keyword.other.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.table-name.sql
--           ^^^^^^^ keyword.other.ddl.sql
--                  ^ punctuation.terminator.statement.sql

DROP VIEW v RESTRICT;
-- <- meta.statement.drop.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                  ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^ keyword.other.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^ meta.other-name.sql
--          ^^^^^^^^ keyword.other.ddl.sql
--                  ^ punctuation.terminator.statement.sql

ALTER TABLE t ALTER COLUMN a SET DEFAULT 0;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                        ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^^^^ keyword.other.ddl.sql
--                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^ punctuation.terminator.statement.sql

ALTER TABLE t ALTER COLUMN a DROP DEFAULT;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                       ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^^^^^ keyword.other.ddl.sql
--                                       ^ punctuation.terminator.statement.sql

ALTER TABLE t ALTER COLUMN a SET DATA TYPE bigint;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                               ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^ keyword.other.ddl.sql
--                                    ^^^^ keyword.other.ddl.sql
--                                         ^^^^^^ storage.type.sql
--                                               ^ punctuation.terminator.statement.sql

ALTER TABLE t DROP CONSTRAINT c CASCADE;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                     ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^ keyword.other.ddl.sql
--                            ^ meta.constraint-name.sql
--                              ^^^^^^^ keyword.other.ddl.sql
--                                     ^ punctuation.terminator.statement.sql

ALTER SEQUENCE s RESTART WITH 10;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                            ^^^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^^^^ storage.modifier.sql
--                       ^^^^ storage.modifier.sql
--                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql

SELECT * FROM a NATURAL JOIN b JOIN c USING (id) FULL OUTER JOIN d ON d.x = a.x CROSS JOIN e;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                          ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^ keyword.other.dml.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                             ^^^^ keyword.other.dml.sql
--                                  ^ meta.table-name.sql
--                                    ^^^^^ keyword.other.dml.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^^ meta.column-name.sql
--                                             ^ punctuation.section.group.end.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^^^^^ keyword.other.dml.sql
--                                                          ^^^^ keyword.other.dml.sql
--                                                               ^ meta.table-name.sql
--                                                                 ^^ keyword.control.conditional.sql
--                                                                    ^ meta.column-name.sql
--                                                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                      ^ meta.column-name.sql
--                                                                        ^ keyword.operator.comparison.sql
--                                                                          ^ meta.column-name.sql
--                                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                            ^ meta.column-name.sql
--                                                                              ^^^^^ keyword.other.dml.sql
--                                                                                    ^^^^ keyword.other.dml.sql
--                                                                                         ^ meta.table-name.sql
--                                                                                          ^ punctuation.terminator.statement.sql

SELECT * FROM t, LATERAL (SELECT * FROM u WHERE u.id = t.id) AS l;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                         ^^^^^^ meta.statement.select.sql
--                                                               ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^^^^^^^ keyword.other.dml.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^^^ keyword.other.dml.sql
--                               ^ constant.other.wildcard.asterisk.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                        ^^^^^ keyword.other.dml.sql
--                                              ^ meta.column-name.sql
--                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                ^^ meta.column-name.sql
--                                                   ^ keyword.operator.comparison.sql
--                                                     ^ meta.column-name.sql
--                                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                       ^^ meta.column-name.sql
--                                                         ^ punctuation.section.group.end.sql
--                                                           ^^ keyword.operator.assignment.alias.sql
--                                                              ^ meta.alias.table.sql
--                                                               ^ punctuation.terminator.statement.sql

SELECT * FROM t TABLESAMPLE BERNOULLI (10) REPEATABLE (1);
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                       ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^^^^^ keyword.other.dml.sql
--                          ^^^^^^^^^ support.constant.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                       ^ punctuation.section.group.end.sql
--                                         ^^^^^^^^^^ keyword.other.dml.sql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.terminator.statement.sql

SELECT * FROM UNNEST(ARRAY[1, 2]) WITH ORDINALITY AS x (v, n);
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                           ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^ meta.table-valued-function-name.sql
--                  ^ punctuation.section.arguments.begin.sql
--                   ^^^^^ keyword.declaration.sql
--                        ^ punctuation.section.brackets.begin.sql
--                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.section.brackets.end.sql
--                              ^ punctuation.section.arguments.end.sql
--                                ^^^^ keyword.other.dml.sql
--                                     ^^^^^^^^^^ keyword.other.dml.sql
--                                                ^^ keyword.operator.assignment.alias.sql
--                                                   ^ meta.alias.table.sql
--                                                     ^ punctuation.section.group.begin.sql
--                                                      ^ meta.column-name.sql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^ meta.column-name.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.terminator.statement.sql

SELECT a, b, SUM(c) FROM t GROUP BY GROUPING SETS ((a), (b), ()), ROLLUP (a, b), CUBE (a);
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                       ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^ meta.column-name.sql
--         ^ punctuation.separator.sequence.sql
--           ^^^ support.function.aggregate.sql
--              ^ punctuation.section.arguments.begin.sql
--               ^ meta.column-name.sql
--                ^ punctuation.section.arguments.end.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ meta.table-name.sql
--                         ^^^^^ keyword.other.dml.sql
--                               ^^ keyword.other.dml.sql
--                                  ^^^^^^^^ keyword.other.dml.sql
--                                           ^^^^ keyword.other.dml.sql
--                                                ^ punctuation.section.group.begin.sql
--                                                 ^ punctuation.section.group.begin.sql
--                                                  ^ meta.column-name.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^ punctuation.section.group.begin.sql
--                                                       ^ meta.column-name.sql
--                                                        ^ punctuation.section.group.end.sql
--                                                         ^ punctuation.separator.sequence.sql
--                                                           ^ punctuation.section.group.begin.sql
--                                                            ^ punctuation.section.group.end.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                              ^ punctuation.separator.sequence.sql
--                                                                ^^^^^^ keyword.other.dml.sql
--                                                                       ^ punctuation.section.group.begin.sql
--                                                                        ^ meta.column-name.sql
--                                                                         ^ punctuation.separator.sequence.sql
--                                                                           ^ meta.column-name.sql
--                                                                            ^ punctuation.section.group.end.sql
--                                                                             ^ punctuation.separator.sequence.sql
--                                                                               ^^^^ keyword.other.dml.sql
--                                                                                    ^ punctuation.section.group.begin.sql
--                                                                                     ^ meta.column-name.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.terminator.statement.sql

SELECT DATE '2024-01-01', TIME '12:00:00', TIMESTAMP '2024-01-01 12:00:00', INTERVAL '1' DAY, INTERVAL '1:30' HOUR TO MINUTE;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                          ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^ storage.type.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--           ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^^ storage.type.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^^ storage.type.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                               ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                        ^ punctuation.separator.sequence.sql
--                                                                          ^^^^^^^^ storage.type.sql
--                                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                    ^ meta.string.sql string.quoted.single.sql
--                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                       ^^^ keyword.other.unit.sql
--                                                                                          ^ punctuation.separator.sequence.sql
--                                                                                            ^^^^^^^^ storage.type.sql
--                                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                      ^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                            ^^^^ keyword.other.unit.sql
--                                                                                                                 ^^ keyword.other.unit.sql
--                                                                                                                    ^^^^^^ keyword.other.unit.sql
--                                                                                                                          ^ punctuation.terminator.statement.sql

SELECT EXTRACT(YEAR FROM d), POSITION('a' IN s), SUBSTRING(s FROM 2 FOR 3), TRIM(LEADING ' ' FROM s), OVERLAY(s PLACING 'x' FROM 1 FOR 2);
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                                       ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^^^^ keyword.other.unit.sql
--                  ^^^^ keyword.other.sql
--                       ^ meta.column-name.sql
--                        ^ punctuation.section.arguments.end.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^^^^^^ support.function.sql
--                                   ^ punctuation.section.arguments.begin.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^^ keyword.other.sql
--                                           ^ meta.column-name.sql
--                                            ^ punctuation.section.arguments.end.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^^^^ support.function.sql
--                                                        ^ punctuation.section.arguments.begin.sql
--                                                         ^ meta.column-name.sql
--                                                           ^^^^ keyword.other.sql
--                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^^^ keyword.other.sql
--                                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                       ^ punctuation.section.arguments.end.sql
--                                                                        ^ punctuation.separator.sequence.sql
--                                                                          ^^^^ support.function.sql
--                                                                              ^ punctuation.section.arguments.begin.sql
--                                                                               ^^^^^^^ keyword.other.sql
--                                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                           ^^^^ keyword.other.sql
--                                                                                                ^ meta.column-name.sql
--                                                                                                 ^ punctuation.section.arguments.end.sql
--                                                                                                  ^ punctuation.separator.sequence.sql
--                                                                                                    ^^^^^^^ support.function.sql
--                                                                                                           ^ punctuation.section.arguments.begin.sql
--                                                                                                            ^ meta.column-name.sql
--                                                                                                              ^^^^^^^ keyword.other.sql
--                                                                                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                       ^ meta.string.sql string.quoted.single.sql
--                                                                                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                          ^^^^ keyword.other.sql
--                                                                                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                 ^^^ keyword.other.sql
--                                                                                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                      ^ punctuation.section.arguments.end.sql
--                                                                                                                                       ^ punctuation.terminator.statement.sql

SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY x), LISTAGG(n, ',') WITHIN GROUP (ORDER BY n) FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                     ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^^^^^^^^ support.function.sql
--                    ^ punctuation.section.arguments.begin.sql
--                     ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                      ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                       ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.section.arguments.end.sql
--                          ^^^^^^ keyword.other.sql
--                                 ^^^^^ keyword.other.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^^^^^ keyword.other.dml.sql
--                                              ^^ keyword.other.dml.sql
--                                                 ^ meta.column-name.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^^^^^^^ support.function.sql
--                                                            ^ punctuation.section.arguments.begin.sql
--                                                             ^ meta.column-name.sql
--                                                              ^ punctuation.separator.arguments.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                 ^ meta.string.sql string.quoted.single.sql
--                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                   ^ punctuation.section.arguments.end.sql
--                                                                     ^^^^^^ keyword.other.sql
--                                                                            ^^^^^ keyword.other.sql
--                                                                                  ^ punctuation.section.group.begin.sql
--                                                                                   ^^^^^ keyword.other.dml.sql
--                                                                                         ^^ keyword.other.dml.sql
--                                                                                            ^ meta.column-name.sql
--                                                                                             ^ punctuation.section.group.end.sql
--                                                                                               ^^^^ keyword.other.dml.sql
--                                                                                                    ^ meta.table-name.sql
--                                                                                                     ^ punctuation.terminator.statement.sql

SELECT * FROM t WHERE a BETWEEN SYMMETRIC 1 AND 5 AND b IS NOT TRUE AND c IS UNKNOWN AND (d1, d2) OVERLAPS (e1, e2);
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                 ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.logical.sql
--                              ^^^^^^^^^ keyword.operator.logical.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^ keyword.operator.logical.sql
--                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^^^ keyword.operator.logical.sql
--                                                    ^ meta.column-name.sql
--                                                      ^^ keyword.operator.logical.sql
--                                                         ^^^ keyword.operator.logical.sql
--                                                             ^^^^ constant.language.boolean.true.sql
--                                                                  ^^^ keyword.operator.logical.sql
--                                                                      ^ meta.column-name.sql
--                                                                        ^^ keyword.operator.logical.sql
--                                                                           ^^^^^^^ constant.language.boolean.unknown.sql
--                                                                                   ^^^ keyword.operator.logical.sql
--                                                                                       ^ punctuation.section.group.begin.sql
--                                                                                        ^^ meta.column-name.sql
--                                                                                          ^ punctuation.separator.sequence.sql
--                                                                                            ^^ meta.column-name.sql
--                                                                                              ^ punctuation.section.group.end.sql
--                                                                                                ^^^^^^^^ keyword.operator.logical.sql
--                                                                                                         ^ punctuation.section.group.begin.sql
--                                                                                                          ^^ meta.column-name.sql
--                                                                                                            ^ punctuation.separator.sequence.sql
--                                                                                                              ^^ meta.column-name.sql
--                                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                                 ^ punctuation.terminator.statement.sql

SELECT * FROM t WHERE UNIQUE (SELECT a FROM u) AND s LIKE_REGEX '^a';
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                            ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                           ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                  ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^ keyword.other.dml.sql
--                                   ^ meta.column-name.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^ meta.table-name.sql
--                                           ^ punctuation.section.group.end.sql
--                                             ^^^ keyword.operator.logical.sql
--                                                 ^ meta.column-name.sql
--                                                   ^^^^^^^^^^ keyword.operator.comparison.sql
--                                                              ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                               ^^ meta.string.like.sql string.quoted.single.sql
--                                                                 ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                  ^ punctuation.terminator.statement.sql

SELECT ARRAY[1, 2], ROW(1, 'a'), MULTISET[1, 2], CARDINALITY(arr), arr[1] FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                              ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^ keyword.declaration.sql
--          ^ punctuation.section.brackets.begin.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.separator.sequence.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.section.brackets.end.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^ support.function.sql
--                     ^ punctuation.section.arguments.begin.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.separator.arguments.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.section.arguments.end.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^^^^^ keyword.declaration.sql
--                                       ^ punctuation.section.brackets.begin.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.section.brackets.end.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^^^^^^ support.function.sql
--                                                          ^ punctuation.section.arguments.begin.sql
--                                                           ^^^ meta.column-name.sql
--                                                              ^ punctuation.section.arguments.end.sql
--                                                               ^ punctuation.separator.sequence.sql
--                                                                 ^^^ meta.column-name.sql
--                                                                    ^ punctuation.section.brackets.begin.sql
--                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                      ^ punctuation.section.brackets.end.sql
--                                                                        ^^^^ keyword.other.dml.sql
--                                                                             ^ meta.table-name.sql
--                                                                              ^ punctuation.terminator.statement.sql

SELECT CURRENT_USER, SESSION_USER, CURRENT_ROLE, CURRENT_SCHEMA, CURRENT_DATE, LOCALTIMESTAMP;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                           ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^^^^^ support.function.user.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^^^^^^^^^^^ support.function.user.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^^^^^^^^^^^^ support.function.user.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                             ^ punctuation.separator.sequence.sql
--                                                               ^^^^^^^^^^^^ support.function.scalar.sql
--                                                                           ^ punctuation.separator.sequence.sql
--                                                                             ^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                                                           ^ punctuation.terminator.statement.sql

SELECT NULLIF(a, b), COALESCE(a, b), _utf8'x' FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^ support.function.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ meta.column-name.sql
--             ^ punctuation.separator.arguments.sql
--               ^ meta.column-name.sql
--                ^ punctuation.section.arguments.end.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^^^^^^^ support.function.sql
--                           ^ punctuation.section.arguments.begin.sql
--                            ^ meta.column-name.sql
--                             ^ punctuation.separator.arguments.sql
--                               ^ meta.column-name.sql
--                                ^ punctuation.section.arguments.end.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^ meta.string.sql string.quoted.single.sql storage.modifier.charset.sql
--                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                         ^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^^^^ keyword.other.dml.sql
--                                                 ^ meta.table-name.sql
--                                                  ^ punctuation.terminator.statement.sql

WITH RECURSIVE r (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM r) SEARCH DEPTH FIRST BY n SET ord CYCLE n SET is_cycle USING path SELECT * FROM r;
-- <- - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement
--                                                                                                                               ^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                                              ^ - meta.statement
-- <- keyword.other.dml.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ keyword.other.dml.sql
--             ^ meta.cte-table-name.sql
--               ^ punctuation.section.group.begin.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^ keyword.operator.assignment.cte.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^^^^ keyword.other.dml.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^^^ keyword.other.dml.sql
--                                      ^^^ keyword.other.dml.sql
--                                          ^^^^^^ keyword.other.dml.sql
--                                                 ^ meta.column-name.sql
--                                                   ^ keyword.operator.arithmetic.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                       ^^^^ keyword.other.dml.sql
--                                                            ^ meta.table-name.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                               ^^^^^^ keyword.other.dml.sql
--                                                                      ^^^^^ keyword.other.dml.sql
--                                                                            ^^^^^ keyword.other.dml.sql
--                                                                                  ^^ keyword.other.dml.sql
--                                                                                     ^ meta.column-name.sql
--                                                                                       ^^^ keyword.other.dml.sql
--                                                                                           ^^^ meta.column-name.sql
--                                                                                               ^^^^^ keyword.other.dml.sql
--                                                                                                     ^ meta.column-name.sql
--                                                                                                       ^^^ keyword.other.dml.sql
--                                                                                                           ^^^^^^^^ meta.column-name.sql
--                                                                                                                    ^^^^^ keyword.other.dml.sql
--                                                                                                                          ^^^^ meta.column-name.sql
--                                                                                                                               ^^^^^^ keyword.other.dml.sql
--                                                                                                                                      ^ constant.other.wildcard.asterisk.sql
--                                                                                                                                        ^^^^ keyword.other.dml.sql
--                                                                                                                                             ^ meta.table-name.sql
--                                                                                                                                              ^ punctuation.terminator.statement.sql

CREATE TABLE p (a integer, b integer ARRAY[10], c ROW (x integer, y integer), d INTERVAL DAY TO SECOND, e TIME WITH TIME ZONE);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                                                                            ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                           ^^^^^^^ storage.type.sql
--                                   ^^^^^ storage.type.sql
--                                        ^ punctuation.section.brackets.begin.sql
--                                         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^ punctuation.section.brackets.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                ^^^ storage.type.sql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                       ^^^^^^^ storage.type.sql
--                                                              ^ punctuation.separator.sequence.sql
--                                                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                  ^^^^^^^ storage.type.sql
--                                                                         ^ punctuation.section.group.end.sql
--                                                                          ^ punctuation.separator.sequence.sql
--                                                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                              ^^^^^^^^ storage.type.sql
--                                                                                       ^^^ storage.modifier.sql
--                                                                                           ^^ storage.modifier.sql
--                                                                                              ^^^^^^ storage.modifier.sql
--                                                                                                    ^ punctuation.separator.sequence.sql
--                                                                                                      ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                                        ^^^^ storage.type.sql
--                                                                                                             ^^^^ storage.modifier.sql
--                                                                                                                  ^^^^ storage.modifier.sql
--                                                                                                                       ^^^^ storage.modifier.sql
--                                                                                                                           ^ punctuation.section.group.end.sql
--                                                                                                                            ^ punctuation.terminator.statement.sql

CREATE TABLE h (a int, s TIMESTAMP GENERATED ALWAYS AS ROW START, e TIMESTAMP GENERATED ALWAYS AS ROW END, PERIOD FOR SYSTEM_TIME (s, e)) WITH SYSTEM VERSIONING;
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                                                                                                              ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                       ^^^^^^^^^ storage.type.sql
--                                 ^^^^^^^^^ storage.modifier.sql
--                                           ^^^^^^ storage.modifier.sql
--                                                  ^^ storage.modifier.sql
--                                                     ^^^ storage.modifier.sql
--                                                         ^^^^^ storage.modifier.sql
--                                                              ^ punctuation.separator.sequence.sql
--                                                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                  ^^^^^^^^^ storage.type.sql
--                                                                            ^^^^^^^^^ storage.modifier.sql
--                                                                                      ^^^^^^ storage.modifier.sql
--                                                                                             ^^ storage.modifier.sql
--                                                                                                ^^^ storage.modifier.sql
--                                                                                                    ^^^ storage.modifier.sql
--                                                                                                       ^ punctuation.separator.sequence.sql
--                                                                                                         ^^^^^^ storage.modifier.sql
--                                                                                                                ^^^ storage.modifier.sql
--                                                                                                                    ^^^^^^^^^^^ entity.name.period.sql
--                                                                                                                                ^ punctuation.section.group.begin.sql
--                                                                                                                                 ^ meta.column-name.sql
--                                                                                                                                  ^ punctuation.separator.sequence.sql
--                                                                                                                                    ^ meta.column-name.sql
--                                                                                                                                     ^ punctuation.section.group.end.sql
--                                                                                                                                      ^ punctuation.section.group.end.sql
--                                                                                                                                        ^^^^ storage.modifier.sql
--                                                                                                                                             ^^^^^^ storage.modifier.sql
--                                                                                                                                                    ^^^^^^^^^^ storage.modifier.sql
--                                                                                                                                                              ^ punctuation.terminator.statement.sql

SELECT * FROM h FOR SYSTEM_TIME AS OF TIMESTAMP '2024-01-01';
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                          ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^^ keyword.other.dml.sql
--                              ^^ keyword.operator.logical.sql
--                                 ^^ keyword.operator.logical.sql
--                                    ^^^^^^^^^ storage.type.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                               ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                          ^ punctuation.terminator.statement.sql

CREATE ASSERTION a CHECK (NOT EXISTS (SELECT * FROM t));
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                    ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                                                   ^^ meta.statement.create.sql
--                                                     ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.struct.other.sql
--                 ^^^^^ keyword.other.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^^^ keyword.operator.logical.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^^^ keyword.other.dml.sql
--                                           ^ constant.other.wildcard.asterisk.sql
--                                             ^^^^ keyword.other.dml.sql
--                                                  ^ meta.table-name.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                     ^ punctuation.terminator.statement.sql

GRANT r TO u WITH ADMIN OPTION;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                            ^ - meta.statement
-- <- keyword.other.authorization.sql
--^^^ keyword.other.authorization.sql
--    ^ meta.other-name.sql
--      ^^ keyword.context.sql
--           ^^^^ keyword.other.sql
--                ^^^^^ keyword.other.sql
--                      ^^^^^^ keyword.other.sql
--                            ^ punctuation.terminator.statement.sql
--         ^ meta.username.sql

GRANT SELECT, UPDATE (a) ON TABLE t TO PUBLIC;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                           ^ - meta.statement
-- <- keyword.other.authorization.sql
--^^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--          ^ punctuation.separator.sequence.sql
--            ^^^^^^ constant.language.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^ meta.column-name.sql
--                     ^ punctuation.section.group.end.sql
--                       ^^ keyword.other.sql
--                          ^^^^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^ keyword.context.sql
--                                     ^^^^^^ constant.language.public.sql
--                                           ^ punctuation.terminator.statement.sql

REVOKE GRANT OPTION FOR SELECT ON t FROM u CASCADE;
-- <- meta.statement.revoke.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                                ^ - meta.statement
-- <- keyword.other.ddl.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.sql
--           ^^^^^^ keyword.other.sql
--                  ^^^ keyword.other.sql
--                      ^^^^^^ constant.language.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^^ keyword.context.sql
--                                         ^^^^^^^ keyword.other.sql
--                                                ^ punctuation.terminator.statement.sql
--                                       ^ meta.username.sql

COMMIT AND NO CHAIN;
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                 ^ - meta.statement
-- <- keyword.other.luw.sql
--^^^^ keyword.other.luw.sql
--     ^^^ keyword.other.luw.sql
--         ^^ keyword.other.luw.sql
--            ^^^^^ keyword.other.luw.sql
--                 ^ punctuation.terminator.statement.sql

-- ###########################################################################
-- Inherited ANSI SQL features
-- ###########################################################################

SELECT ARRAY_AGG(x ORDER BY y DESC NULLS LAST), EXTRACT(TIMEZONE_HOUR FROM ts), CAST(a AS INTERVAL YEAR TO MONTH) FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                      ^ - meta.statement
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^^ support.function.sql
--              ^ punctuation.section.arguments.begin.sql
--               ^ meta.column-name.sql
--                 ^^^^^ keyword.other.dml.sql
--                       ^^ keyword.other.dml.sql
--                          ^ meta.column-name.sql
--                            ^^^^ keyword.other.order.sql
--                                 ^^^^^ keyword.other.order.sql
--                                       ^^^^ keyword.other.order.sql
--                                           ^ punctuation.section.arguments.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^^^^^ support.function.sql
--                                                     ^ punctuation.section.arguments.begin.sql
--                                                      ^^^^^^^^^^^^^ keyword.other.unit.sql
--                                                                    ^^^^ keyword.other.sql
--                                                                         ^^ meta.column-name.sql
--                                                                           ^ punctuation.section.arguments.end.sql
--                                                                            ^ punctuation.separator.sequence.sql
--                                                                              ^^^^ support.function.sql
--                                                                                  ^ punctuation.section.arguments.begin.sql
--                                                                                   ^ meta.column-name.sql
--                                                                                     ^^ keyword.operator.assignment.sql
--                                                                                        ^^^^^^^^ storage.type.sql
--                                                                                                 ^^^^ storage.modifier.sql
--                                                                                                      ^^ storage.modifier.sql
--                                                                                                         ^^^^^ storage.modifier.sql
--                                                                                                              ^ punctuation.section.arguments.end.sql
--                                                                                                                ^^^^ keyword.other.dml.sql
--                                                                                                                     ^ meta.table-name.sql
--                                                                                                                      ^ punctuation.terminator.statement.sql
