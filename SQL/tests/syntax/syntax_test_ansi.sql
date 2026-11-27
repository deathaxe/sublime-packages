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
--     ^^^^^^^^^^^^^^^ meta.column-name.sql
--     ^ punctuation.definition.identifier.begin.sql
--                   ^ punctuation.definition.identifier.end.sql
--                      ^^^^^ meta.column-name.sql
--                                 ^^^^^^^^^^ meta.table-name.sql

SELECT `col` FROM t;
--     ^ - punctuation.definition.identifier

-- ###########################################################################
-- STRINGS
-- ###########################################################################

SELECT 'it''s', 'C:\path\';
--     ^^^^^^^ meta.string.sql string.quoted.single.sql
--        ^^ constant.character.escape.sql
--              ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                 ^^ - constant.character.escape
--                       ^ punctuation.definition.string.end.sql
--                        ^ punctuation.terminator.statement.sql

SELECT N'national', U&'unicode', X'0aFf', X'0g';
--     ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--     ^^ punctuation.definition.string.begin.sql
--                  ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                  ^^^ punctuation.definition.string.begin.sql
--                               ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^^^^ - invalid
--                                        ^^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ invalid.illegal.not-a-hex-digit.sql

SELECT * FROM t WHERE c = "x";
--                        ^^^ meta.column-name.sql - string

-- ###########################################################################
-- NUMBERS
-- ###########################################################################

SELECT 1, 1.5, .5, 1E10, 1.5e-3, .5E+2;
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--        ^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--             ^^ meta.number.float.decimal.sql constant.numeric.value.sql
--             ^ punctuation.separator.decimal.sql
--                 ^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                       ^^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                               ^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql

-- ###########################################################################
-- OPERATORS
-- ###########################################################################

SELECT a || b, a <> b, a <= b, a <=> b;
--       ^^ keyword.operator.concatenation.sql
--               ^^ keyword.operator.comparison.sql
--                       ^^ keyword.operator.comparison.sql
--                               ^^ keyword.operator.comparison.sql
--                                 ^ keyword.operator.comparison.sql

-- ###########################################################################
-- DDL
-- ###########################################################################

CREATE GLOBAL TEMPORARY TABLE tmp (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql keyword.other.ddl.sql
--                      ^^^^^ meta.statement.create.sql keyword.other.ddl.sql
--                            ^^^ entity.name.struct.table.sql
    id integer PRIMARY KEY,
--     ^^^^^^^ storage.type.sql
--             ^^^^^^^^^^^ storage.modifier.sql
    name character varying(100) NOT NULL,
--       ^^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--                              ^^^ keyword.operator.logical.sql
--                                  ^^^^ constant.language.null.sql
    price double precision,
--        ^^^^^^^^^^^^^^^^ storage.type.sql
    created timestamp(3) with time zone,
--          ^^^^^^^^^^^^ storage.type.sql
--                       ^^^^^^^^^^^^^^ storage.modifier.sql
    doc national character large object,
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
    kind enum('a', 'b'),
--       ^^^^ - storage.type
    parent integer REFERENCES tmp (id) ON DELETE SET NULL
--                 ^^^^^^^^^^ storage.modifier.sql
--                                     ^^^^^^^^^^^^^^^^^^ storage.modifier.sql
);

CREATE UNIQUE INDEX idx ON tmp (id);
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^ entity.name.struct.index.sql

CREATE FULLTEXT INDEX idx ON tmp (id);
--     ^^^^^^^^ - keyword.other.ddl

-- ###########################################################################
-- COMMON TABLE EXPRESSIONS
-- ###########################################################################

WITH RECURSIVE tree (id, parent) AS (
-- <- keyword.other.dml.sql
--   ^^^^^^^^^ keyword.other.dml.sql
--             ^^^^ meta.cte-table-name.sql
--                  ^^^^^^^^^^^^ meta.group
--                               ^^ keyword.operator.assignment.cte.sql
    SELECT id, parent FROM nodes
--  ^^^^^^ keyword.other.dml.sql
)
-- <- punctuation.section.group.end.sql
, other AS (SELECT 1)
-- <- punctuation.separator.sequence.cte.sql
--^^^^^ meta.cte-table-name.sql
--      ^^ keyword.operator.assignment.cte.sql
SELECT * FROM tree;
-- <- keyword.other.dml.sql

-- ###########################################################################
-- SET OPERATIONS
-- ###########################################################################

SELECT a FROM t UNION ALL SELECT a FROM u INTERSECT SELECT a FROM v EXCEPT DISTINCT SELECT a FROM w;
--              ^^^^^^^^^ keyword.other.dml.sql
--                                        ^^^^^^^^^ keyword.other.dml.sql
--                                                                  ^^^^^^^^^^^^^^^ keyword.other.dml.sql

-- ###########################################################################
-- WINDOW FUNCTIONS
-- ###########################################################################

SELECT SUM(x) OVER (PARTITION BY a ORDER BY b DESC NULLS LAST
--            ^^^^ keyword.other.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                  ^^^^^^^^^^^^ keyword.other.sql
--                                 ^^^^^^^^ keyword.other.sql
--                                            ^^^^ keyword.other.order.sql
--                                                 ^^^^^^^^^^ keyword.other.order.sql
                    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
--                  ^^^^^^^^^^^^ keyword.other.sql
--                               ^^^^^^^^^ keyword.other.sql
--                                         ^^^^^^^^^ keyword.other.sql
--                                                   ^^^ keyword.operator.logical.sql
--                                                       ^^^^^^^^^^^ keyword.other.sql
                    EXCLUDE TIES) AS s,
--                  ^^^^^^^^^^^^ keyword.other.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^ keyword.operator.assignment.alias.sql
       COUNT(*) OVER w
--              ^^^^ keyword.other.sql
FROM t
WINDOW w AS (ORDER BY a);
-- <- keyword.other.dml.sql
--     ^ entity.name.window.sql
--       ^^ keyword.operator.assignment.sql
--          ^^^^^^^^^^^^ meta.group.sql
--           ^^^^^^^^ keyword.other.sql

SELECT COUNT(*) FILTER (WHERE a > 1) FROM t;
--              ^^^^^^ keyword.other.dml.sql
--                     ^^^^^^^^^^^^^ meta.aggregate-filter.sql meta.group.sql
--                      ^^^^^ keyword.other.dml.sql
--                                   ^^^^ keyword.other.dml.sql

SELECT filter FROM t;
--     ^^^^^^ meta.column-name.sql

-- ###########################################################################
-- ROW LIMITING
-- ###########################################################################

SELECT a FROM t ORDER BY a NULLS FIRST OFFSET 10 ROWS FETCH FIRST 5 ROWS ONLY;
--                         ^^^^^^^^^^^ keyword.other.order.sql
--                                     ^^^^^^ keyword.other.dml.sql
--                                            ^^ constant.numeric.value.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^^^^^^^^^^^ keyword.other.dml.sql
--                                                                ^ constant.numeric.value.sql
--                                                                  ^^^^^^^^^ keyword.other.dml.sql
--                                                                           ^ punctuation.terminator.statement.sql

SELECT a FROM t FETCH NEXT ROW WITH TIES;
--              ^^^^^^^^^^ keyword.other.dml.sql
--                         ^^^^^^^^^^^^^ keyword.other.dml.sql

-- ###########################################################################
-- EXPRESSIONS
-- ###########################################################################

SELECT CAST(a AS character varying(10)), a IS NOT DISTINCT FROM b;
--     ^^^^ meta.function-call.sql support.function.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql meta.group.sql
--            ^^ keyword.operator.assignment.sql
--               ^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--                                         ^^^^^^^^^^^^^^^^^^^^ keyword.operator.logical.sql
--                                                              ^ meta.column-name.sql

SELECT LOCALTIMESTAMP, CURRENT_DATE;
--     ^^^^^^^^^^^^^^ support.function.scalar.sql
--                     ^^^^^^^^^^^^ support.function.scalar.sql

-- ###########################################################################
-- TRANSACTIONS
-- ###########################################################################

START TRANSACTION;
-- <- keyword.other.luw.sql
-- ^^^^^^^^^^^^^^ keyword.other.luw.sql
SAVEPOINT sp1;
-- <- keyword.other.luw.sql
--        ^^^ meta.savepoint-name.sql
ROLLBACK WORK TO SAVEPOINT sp1;
-- <- keyword.other.luw.sql
-- ^^^^^^^^^^ keyword.other.luw.sql
--            ^^^^^^^^^^^^ keyword.other.luw.sql
--                         ^^^ meta.savepoint-name.sql
RELEASE SAVEPOINT sp1;
-- <- keyword.other.luw.sql
--                ^^^ meta.savepoint-name.sql
COMMIT WORK;
-- <- keyword.other.luw.sql
-- ^^^^^^^^ keyword.other.luw.sql

-- leading-dot numbers must not follow identifiers
SELECT t.5, x + .5e2;
--      ^ punctuation.accessor.dot.sql
--       ^ - constant.numeric
--              ^^^^ meta.number.float.decimal.sql constant.numeric.value.sql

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
-- <- - meta.statement.select
--^^^^^^^^^^^^ - meta.statement.select
--            ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                           ^ - meta.statement
--            ^^^^^^ keyword.other.dml.sql
--                   ^ constant.other.wildcard.asterisk.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.table-name.sql
--                           ^ punctuation.terminator.statement.sql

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

SELECT 1
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
-- <- keyword.other.dml.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
CREATE TABLE x (a int);
-- <- - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^ - meta.statement.select
--                    ^ - meta.statement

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

INSERT INTO t SELECT * FROM u WHERE a IN (SELECT a FROM v);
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
--               ^ punctuation.terminator.statement.sql
    INSERT INTO t VALUES (1);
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

