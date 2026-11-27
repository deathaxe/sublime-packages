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

SELECT 1 UNION ALL SELECT 2 EXCEPT SELECT 3;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                         ^ - meta.statement

SELECT * FROM (SELECT a FROM t) AS x;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--            ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--             ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                            ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--                             ^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                  ^ - meta.statement

INSERT INTO t SELECT * FROM u;
-- <- - meta.statement.select
--^^^^^^^^^^^^ - meta.statement.select
--            ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                           ^ - meta.statement

WITH c AS (SELECT 1) SELECT * FROM c;
-- <- - meta.statement.select
--^^^^^^^^^ - meta.statement.select
--         ^^^^^^^^ meta.group.sql meta.statement.select.sql
--                 ^^ - meta.statement.select
--                   ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                  ^ - meta.statement

SELECT a
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
  FROM t
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
 WHERE x IN (SELECT y FROM u)
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--          ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--           ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                          ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
;
-- <- - meta.statement

SELECT 1
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
CREATE TABLE x (a int);
-- <- - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^ - meta.statement.select
--                    ^ - meta.statement

SELECT * FROM t FOR UPDATE NOWAIT;
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                               ^ - meta.statement

