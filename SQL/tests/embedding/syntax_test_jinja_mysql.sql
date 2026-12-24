-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in MySQL.sublime-syntax"

-- output as table name
SELECT a FROM {{ t }};
-- <- meta.statement.select.sql - meta.braces
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.braces - meta.interpolation
--            ^^^^^^^ meta.statement.select.sql meta.interpolation.test - meta.braces
--                   ^ - meta.statement
--            ^^^^^^^ meta.table-name.sql

-- outputs in a qualified name
SELECT a FROM {{ s }}.{{ t }}_v2 WHERE 1;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--            ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                   ^ meta.statement.select.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                           ^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                      ^ - meta.statement
--            ^^^^^^^ meta.table-name.sql
--                    ^^^^^^^ meta.table-name.sql
--                           ^^^ meta.table-name.sql
--                               ^^^^^ keyword.other.sql

-- tags around a table name
SELECT a FROM {% if x %} t {% endif %};
-- <- meta.statement.select.sql - meta.tag
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.tag
--            ^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.table-name
--                      ^^^ meta.statement.select.sql - meta.tag
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.table-name - meta.alias
--                                    ^ - meta.statement - meta.tag
--                       ^ meta.table-name.sql

-- template comment before a table name
DELETE FROM {# c #} {{ t }};
-- <- meta.statement.delete.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.delete.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.delete.sql meta.interpolation.test
--                         ^ - meta.statement
--          ^^^^^^^ comment.block.test - meta.table-name
--                  ^^^^^^^ meta.table-name.sql

-- tag before the target of UPDATE
UPDATE {% if x %} {{ t }} SET a = 1;
-- <- meta.statement.update.sql - meta.tag
-- ^^^^ meta.statement.update.sql - meta.tag - meta.interpolation
--     ^^^^^^^^^^ meta.statement.update.sql meta.tag.test - meta.interpolation
--               ^ meta.statement.update.sql - meta.tag - meta.interpolation
--                ^^^^^^^ meta.statement.update.sql meta.interpolation.test - meta.tag
--                       ^^^^^^^^^^ meta.statement.update.sql - meta.tag - meta.interpolation
--                                 ^ - meta.statement
--                ^^^^^^^ meta.table-name.sql
--                        ^^^ keyword.other.verb.sql

-- output as creation name
CREATE TABLE {{ t }} (a int);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table - meta.interpolation
--     ^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test - meta.group
--                  ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                          ^ - meta.statement - meta.table - meta.group
--           ^^^^^^^ entity.name.struct.table.sql

-- output as value
SELECT {{ c }} FROM t;
-- <- meta.statement.select.sql
-- ^^^^ meta.statement.select.sql - meta.interpolation
--     ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--            ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                   ^ - meta.statement
--     ^^^^^^^ - meta.column-name
--             ^^^^ keyword.other.sql

-- tags between statements and clauses
SELECT a {% if x %} FROM t {% endif %} WHERE 1;
-- <- meta.statement.select.sql - meta.tag
-- ^^^^^^ meta.statement.select.sql - meta.tag
--       ^^^^^^^^^^ meta.statement.select.sql meta.tag.test
--                 ^^^^^^^^ meta.statement.select.sql - meta.tag
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.tag.test
--                                    ^^^^^^^^ meta.statement.select.sql - meta.tag
--                                            ^ - meta.statement
--                  ^^^^ keyword.other.sql
--                                     ^^^^^ keyword.other.sql

-- outputs as column names and aliases of a <select list>
SELECT a AS {{ b }}, t.{{ c }}, {{ t }}.a, count({{ a }}) AS n_{{ c }} FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--          ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                 ^^^^ meta.statement.select.sql - meta.interpolation
--                     ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                            ^^ meta.statement.select.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                     ^^^^ meta.statement.select.sql - meta.function-call - meta.interpolation
--                                         ^^^^^ meta.statement.select.sql meta.function-call.sql - meta.group
--                                              ^ meta.statement.select.sql meta.function-call.sql meta.group.sql - meta.interpolation
--                                               ^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.interpolation.test
--                                                      ^ meta.statement.select.sql meta.function-call.sql meta.group.sql - meta.interpolation
--                                                       ^^^^^^ meta.statement.select.sql - meta.function-call - meta.group - meta.interpolation
--                                                             ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                                    ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                                                           ^ - meta.statement
--          ^^^^^^^ meta.alias.column.sql
--                 ^ punctuation.separator.sequence.sql
--                     ^^^^^^^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                      ^ punctuation.section.arguments.end.sql
--                                                             ^^^^^^^ meta.alias.column.sql
--                                                                     ^^^^ keyword.other.sql

-- outputs as joined tables and values of a <search condition>
SELECT a FROM {{ s }}.{{ t }} AS {{ u }} JOIN {{ v }} ON a = {{ x }} WHERE a IN ({{ ids }}) AND b = '{{ d }}';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--            ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                   ^ meta.statement.select.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                           ^^^^ meta.statement.select.sql - meta.interpolation
--                               ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                      ^^^^^^ meta.statement.select.sql - meta.interpolation
--                                            ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                   ^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                                           ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                                  ^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.interpolation
--                                                                              ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                                               ^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                                                                        ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                                                         ^^^^^^^^^ meta.statement.select.sql - meta.group - meta.string
--                                                                                                  ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                                                                                   ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                                                                                                          ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                                                                                           ^ - meta.statement - meta.string
--            ^^^^^^^ meta.table-name.sql
--                   ^ meta.table-name.sql punctuation.accessor.dot.sql
--                    ^^^^^^^ meta.table-name.sql
--                            ^^ keyword.operator.assignment.as.sql
--                               ^^^^^^^ meta.alias.table.sql
--                                       ^^^^ keyword.other.sql
--                                            ^^^^^^^ meta.table-name.sql
--                                                    ^^ keyword.control.conditional.sql
--                                                                   ^^^^^ keyword.other.sql
--                                                                                        ^ punctuation.section.group.end.sql
--                                                                                                   ^^^^^^^ string.quoted.single.sql
--                                                                                                          ^ string.quoted.single.sql punctuation.definition.string.end.sql

-- a <select list> built by a loop
SELECT {% for c in cols %}{{ c }}{% if not loop.last %}, {% endif %}{% endfor %} FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^ meta.statement.select.sql - meta.interpolation - meta.tag
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.interpolation
--                        ^^^^^^^ meta.statement.select.sql meta.interpolation.test - meta.tag
--                               ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.interpolation
--                                                     ^^ meta.statement.select.sql - meta.interpolation - meta.tag
--                                                       ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.interpolation
--                                                                              ^^^^^^^ meta.statement.select.sql - meta.interpolation - meta.tag
--                                                                                     ^ - meta.statement
--                                                     ^ punctuation.separator.sequence.sql
--                                                                               ^^^^ keyword.other.sql

-- outputs as columns and values of an <insert statement>
INSERT INTO {{ t }} ({{ a }}, b) VALUES ({{ x }}, '{{ y }}');
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^ meta.statement.insert.sql - meta.interpolation
--          ^^^^^^^ meta.statement.insert.sql meta.interpolation.test
--                 ^ meta.statement.insert.sql - meta.group - meta.interpolation
--                  ^ meta.statement.insert.sql meta.group.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.insert.sql meta.group.sql meta.interpolation.test
--                          ^^^^ meta.statement.insert.sql meta.group.sql - meta.interpolation
--                              ^^^^^^^^ meta.statement.insert.sql - meta.group
--                                      ^ meta.statement.insert.sql meta.group.sql - meta.interpolation
--                                       ^^^^^^^ meta.statement.insert.sql meta.group.sql meta.interpolation.test
--                                              ^^ meta.statement.insert.sql meta.group.sql - meta.interpolation - meta.string
--                                                ^ meta.statement.insert.sql meta.group.sql meta.string.sql - meta.interpolation
--                                                 ^^^^^^^ meta.statement.insert.sql meta.group.sql meta.string.sql meta.interpolation.test
--                                                        ^ meta.statement.insert.sql meta.group.sql meta.string.sql - meta.interpolation
--                                                         ^ meta.statement.insert.sql meta.group.sql - meta.string
--                                                          ^ - meta.statement - meta.group
--          ^^^^^^^ meta.table-name.sql
--                  ^ punctuation.section.group.begin.sql
--                          ^ punctuation.separator.sequence.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                 ^^^^^^^ string.quoted.single.sql
--                                                        ^ string.quoted.single.sql punctuation.definition.string.end.sql

-- outputs as targets and values of an <update statement>
UPDATE {{ t }} SET b_{{ i }} = {{ x }} WHERE a = {{ y }};
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^ meta.statement.update.sql - meta.interpolation
--     ^^^^^^^ meta.statement.update.sql meta.interpolation.test
--            ^^^^^^^ meta.statement.update.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.update.sql meta.interpolation.test
--                          ^^^ meta.statement.update.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.update.sql meta.interpolation.test
--                                    ^^^^^^^^^^^ meta.statement.update.sql - meta.interpolation
--                                               ^^^^^^^ meta.statement.update.sql meta.interpolation.test
--                                                      ^ - meta.statement - meta.interpolation
--     ^^^^^^^ meta.table-name.sql
--             ^^^ keyword.other.verb.sql
--                   ^^^^^^^ meta.column-name.sql
--                           ^ keyword.operator.assignment.sql
--                                     ^^^^^ keyword.other.sql
--                                                      ^ punctuation.terminator.statement.sql

-- outputs, tags and comments in a string
SELECT 'a{{ x }}b{% if y %}c{% endif %}{# d #}e';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
-- ^^^^ meta.statement.select.sql - meta.string - meta.tag
--     ^^ meta.statement.select.sql meta.string.sql - meta.interpolation - meta.tag
--       ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test - meta.tag
--              ^ meta.statement.select.sql meta.string.sql - meta.interpolation - meta.tag
--               ^^^^^^^^^^ meta.statement.select.sql meta.string.sql meta.tag.test - meta.interpolation
--                         ^ meta.statement.select.sql meta.string.sql - meta.interpolation - meta.tag
--                          ^^^^^^^^^^^ meta.statement.select.sql meta.string.sql meta.tag.test - meta.interpolation
--                                     ^^^^^^^^^ meta.statement.select.sql meta.string.sql - meta.interpolation - meta.tag
--                                              ^ - meta.statement - meta.string
--       ^^^^^^^ string.quoted.single.sql
--              ^ string.quoted.single.sql
--               ^^^^^^^^^^ string.quoted.single.sql
--                         ^ string.quoted.single.sql
--                          ^^^^^^^^^^^ string.quoted.single.sql
--                                     ^^^^^^^ string.quoted.single.sql comment.block.test
--                                            ^ string.quoted.single.sql

-- outputs in <delimited identifier>s
SELECT a FROM `{{ s }}`.`t_{{ u }}`;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--             ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                    ^^^^^ meta.statement.select.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                ^ meta.statement.select.sql - meta.interpolation
--                                 ^ - meta.statement
--             ^^^^^^^ meta.table-name.sql
--                    ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                         ^^^^^^^ meta.table-name.sql
--                                ^ meta.table-name.sql punctuation.definition.identifier.end.sql

-- whitespace control, quotes in tags and outputs
SELECT a {%- if x == "it's" -%} , {{- y['c'] -}} {%- endif -%} FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^ meta.statement.select.sql - meta.interpolation - meta.tag
--       ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.interpolation
--                             ^^^ meta.statement.select.sql - meta.interpolation - meta.tag
--                                ^^^^^^^^^^^^^^ meta.statement.select.sql meta.interpolation.test - meta.tag
--                                              ^ meta.statement.select.sql - meta.interpolation - meta.tag
--                                               ^^^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.interpolation
--                                                            ^^^^^^^ meta.statement.select.sql - meta.interpolation - meta.tag
--                                                                   ^ - meta.statement
--                              ^ punctuation.separator.sequence.sql
--                                                             ^^^^ keyword.other.sql

-- an output as function name
SELECT fn_{{ x }}(a) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
-- ^^^^ meta.statement.select.sql - meta.function-call
--     ^^^ meta.statement.select.sql meta.function-call.sql - meta.interpolation
--        ^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.interpolation.test - meta.group
--               ^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                         ^ - meta.statement
--        ^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql

-- a tag between routine name and arguments
CALL p {% if x %} ({{ y }});
-- <- meta.statement.call.sql keyword.other.verb.sql - meta.function-call
-- ^^ meta.statement.call.sql - meta.function-call - meta.tag
--   ^^ meta.statement.call.sql meta.function-call.sql - meta.tag
--     ^^^^^^^^^^ meta.statement.call.sql meta.tag.test - meta.function-call - meta.group
--               ^ meta.statement.call.sql - meta.function-call - meta.group - meta.tag
--                ^ meta.statement.call.sql meta.function-call.sql meta.group.sql - meta.interpolation - meta.tag
--                 ^^^^^^^ meta.statement.call.sql meta.function-call.sql meta.group.sql meta.interpolation.test - meta.tag
--                        ^ meta.statement.call.sql meta.function-call.sql meta.group.sql - meta.interpolation - meta.tag
--                         ^ - meta.statement - meta.function-call - meta.group
--                ^ punctuation.section.arguments.begin.sql
--                        ^ punctuation.section.arguments.end.sql

-- an output as condition, one as clause
SELECT a FROM t WHERE {{ x }} AND b {{ y }} ORDER BY a;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                           ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                  ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                         ^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                                    ^ - meta.statement
--                            ^^^ keyword.operator.logical.sql
--                                          ^^^^^ keyword.other.sql

-- an output on several lines
SELECT a FROM {{ ref(
  't'
) }} WHERE b;
-- <- meta.statement.select.sql meta.table-name.sql meta.interpolation.test
-- ^ meta.statement.select.sql meta.interpolation.test
--  ^^^^^^^^ meta.statement.select.sql - meta.interpolation
--          ^ - meta.statement
--   ^^^^^ keyword.other.sql

-- outputs in comments
/* a {{ x }} b */ SELECT a; -- c {{ y }} d
-- <- comment.block.sql punctuation.definition.comment.begin.sql - meta.statement - meta.interpolation
-- ^^ - meta.statement - meta.interpolation
--   ^^^^^^^ meta.interpolation.test - meta.statement
--          ^^^^^^ - meta.statement - meta.interpolation
--                ^^^^^^^^ meta.statement.select.sql
--                        ^^^^^^^ - meta.statement - meta.interpolation
--                               ^^^^^^^ meta.interpolation.test - meta.statement
--                                      ^^ - meta.statement - meta.interpolation
--   ^^^^^^^ comment.block.sql
--           ^ comment.block.sql
--                               ^^^^^^^ comment.line.double-dash.sql
--                                       ^ comment.line.double-dash.sql

-- ALTER TABLE t DROP COLUMN <placeholder>;
ALTER TABLE t DROP COLUMN {{ a }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                        ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                               ^ - meta.statement - meta.interpolation - meta.table
--                        ^^^^^^^ meta.column-name.sql
--                               ^ punctuation.terminator.statement.sql

-- outputs in the <pattern> of a <like predicate>
SELECT a FROM t WHERE a LIKE '%{{ x }}\_%' AND b LIKE '%{{ y }}!%' ESCAPE '!';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.interpolation.test
--                                    ^^^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                        ^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                    ^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                                      ^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.interpolation.test
--                                                             ^^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                                                ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                        ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                                           ^ - meta.statement - meta.string
--                             ^^^^^^^ string.quoted.single.sql
--                                    ^^ string.quoted.single.sql constant.character.escape.sql
--                                                      ^^^^^^^ string.quoted.single.sql
--                                                             ^^ string.quoted.single.sql constant.character.escape.sql

-- output as <row count>
SELECT a FROM t LIMIT {{ n }};
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                           ^ - meta.statement - meta.interpolation
--                           ^ punctuation.terminator.statement.sql

-- outputs in CHANGE and RENAME
ALTER TABLE t CHANGE /* c */ COLUMN {{ a }} {{ b }} INT;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                  ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                         ^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                 ^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                     ^ - meta.statement - meta.table
--                                  ^^^^^^^ meta.column-name.sql
--                                          ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                  ^^^ storage.type.sql

-- ALTER TABLE t RENAME COLUMN <placeholder> TO <placeholder>; (comments before names)
ALTER TABLE t RENAME /* c */ COLUMN {{ a }} TO {{ b }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                  ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                         ^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                             ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                    ^ - meta.statement - meta.interpolation - meta.table
--                                  ^^^^^^^ meta.column-name.sql
--                                          ^^ keyword.other.sql
--                                             ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                    ^ punctuation.terminator.statement.sql

-- output as file name
SELECT a INTO /* c */ OUTFILE '{{ f }}' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                            ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                                    ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                     ^^^^^^^ meta.statement.select.sql - meta.string
--                                            ^ - meta.statement
--                             ^^^^^^^ meta.filepath.mysql string.quoted.single.sql
--                                    ^ meta.filepath.mysql string.quoted.single.sql punctuation.definition.string.end.sql

-- <character set name> of SET NAMES
SET NAMES /* c */ DEFAULT;
-- <- meta.statement.set.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement

-- DROP VIEW <placeholder>;
DROP VIEW {{ t }};
-- <- meta.statement.drop.sql - meta.view
-- ^^ meta.statement.drop.sql - meta.view - meta.interpolation
--   ^^^^^ meta.statement.drop.sql meta.view.sql - meta.interpolation
--        ^^^^^^^ meta.statement.drop.sql meta.view.sql meta.interpolation.test
--               ^ - meta.statement - meta.view
--        ^^^^^^^ meta.other-name.sql

-- DROP VIEW <placeholder>; (comment before the name)
DROP VIEW /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.view
-- ^^ meta.statement.drop.sql - meta.view - meta.interpolation
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql - meta.interpolation
--                ^^^^^^^ meta.statement.drop.sql meta.view.sql meta.interpolation.test
--                       ^ - meta.statement - meta.view
--        ^^^^^^^ comment.block.sql
--                ^^^^^^^ meta.other-name.sql

-- DROP TRIGGER <placeholder>;
DROP TRIGGER {{ t }};
-- <- meta.statement.drop.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger - meta.interpolation
--   ^^^^^^^^ meta.statement.drop.sql meta.trigger.sql - meta.interpolation
--           ^^^^^^^ meta.statement.drop.sql meta.trigger.sql meta.interpolation.test
--                  ^ - meta.statement - meta.trigger
--           ^^^^^^^ meta.other-name.sql

-- DROP TRIGGER <placeholder>; (comment before the name)
DROP TRIGGER /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger - meta.interpolation
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.drop.sql meta.trigger.sql meta.interpolation.test
--                          ^ - meta.statement - meta.trigger
--           ^^^^^^^ comment.block.sql
--                   ^^^^^^^ meta.other-name.sql

-- DROP SEQUENCE <placeholder>;
DROP SEQUENCE {{ t }};
-- <- meta.statement.drop.sql - meta.sequence
-- ^^ meta.statement.drop.sql - meta.sequence - meta.interpolation
--   ^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql - meta.interpolation
--            ^^^^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--                   ^ - meta.statement - meta.sequence
--            ^^^^^^^ meta.other-name.sql

-- DROP SEQUENCE <placeholder>; (comment before the name)
DROP SEQUENCE /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.sequence
-- ^^ meta.statement.drop.sql - meta.sequence - meta.interpolation
--   ^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--                           ^ - meta.statement - meta.sequence
--            ^^^^^^^ comment.block.sql
--                    ^^^^^^^ meta.other-name.sql

-- ALTER VIEW <placeholder> AS SELECT 1;
ALTER VIEW {{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
-- ^^^ meta.statement.alter.sql - meta.view - meta.interpolation
--    ^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select - meta.interpolation
--         ^^^^^^^ meta.statement.alter.sql meta.view.sql meta.interpolation.test - meta.statement.select
--                ^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select - meta.interpolation
--                    ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql - meta.interpolation
--                            ^ - meta.statement - meta.view
--         ^^^^^^^ meta.other-name.sql

-- ALTER VIEW <placeholder> AS SELECT 1; (comment before the name)
ALTER VIEW /* c */ {{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
-- ^^^ meta.statement.alter.sql - meta.view - meta.interpolation
--    ^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select - meta.interpolation
--                 ^^^^^^^ meta.statement.alter.sql meta.view.sql meta.interpolation.test - meta.statement.select
--                        ^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select - meta.interpolation
--                            ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql - meta.interpolation
--                                    ^ - meta.statement - meta.view
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ meta.other-name.sql

-- CREATE SCHEMA <placeholder>;
CREATE SCHEMA {{ t }};
-- <- meta.statement.create.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--            ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                   ^ - meta.statement - meta.schema
--            ^^^^^^^ entity.name.struct.database.sql

-- CREATE SCHEMA <placeholder>; (comment before the name)
CREATE SCHEMA /* c */ {{ t }};
-- <- meta.statement.create.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                           ^ - meta.statement - meta.schema
--            ^^^^^^^ comment.block.sql
--                    ^^^^^^^ entity.name.struct.database.sql

-- CREATE DATABASE <placeholder>;
CREATE DATABASE {{ t }};
-- <- meta.statement.create.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--              ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                     ^ - meta.statement - meta.schema
--              ^^^^^^^ entity.name.struct.database.sql

-- CREATE DATABASE <placeholder>; (comment before the name)
CREATE DATABASE /* c */ {{ t }};
-- <- meta.statement.create.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                             ^ - meta.statement - meta.schema
--              ^^^^^^^ comment.block.sql
--                      ^^^^^^^ entity.name.struct.database.sql

-- ALTER DATABASE <placeholder> SET x = 1;
ALTER DATABASE {{ t }} SET x = 1;
-- <- meta.statement.alter.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema - meta.interpolation
--    ^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--             ^^^^^^^ meta.statement.alter.sql meta.schema.sql meta.interpolation.test
--                    ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--                              ^ - meta.statement - meta.schema
--             ^^^^^^^ meta.database-name.sql

-- ALTER DATABASE <placeholder> SET x = 1; (comment before the name)
ALTER DATABASE /* c */ {{ t }} SET x = 1;
-- <- meta.statement.alter.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema - meta.interpolation
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--                     ^^^^^^^ meta.statement.alter.sql meta.schema.sql meta.interpolation.test
--                            ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--                                      ^ - meta.statement - meta.schema
--             ^^^^^^^ comment.block.sql
--                     ^^^^^^^ meta.database-name.sql

-- USE <placeholder>;
USE {{ t }};
-- <- meta.statement.use.sql
-- ^ meta.statement.use.sql - meta.interpolation
--  ^^^^^^^ meta.statement.use.sql meta.interpolation.test
--         ^ - meta.statement
--  ^^^^^^^ meta.database-name.sql

-- USE <placeholder>; (comment before the name)
USE /* c */ {{ t }};
-- <- meta.statement.use.sql
-- ^^^^^^^^^ meta.statement.use.sql - meta.interpolation
--          ^^^^^^^ meta.statement.use.sql meta.interpolation.test
--                 ^ - meta.statement
--  ^^^^^^^ comment.block.sql
--          ^^^^^^^ meta.database-name.sql

-- CREATE INDEX <placeholder> ON t (a);
CREATE INDEX {{ t }} ON t (a);
-- <- meta.statement.create.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index - meta.interpolation
--     ^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test - meta.group
--                  ^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--                        ^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                           ^ - meta.statement - meta.index - meta.group
--           ^^^^^^^ entity.name.struct.index.sql

-- CREATE INDEX <placeholder> ON t (a); (comment before the name)
CREATE INDEX /* c */ {{ t }} ON t (a);
-- <- meta.statement.create.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index - meta.interpolation
--     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--                   ^^^^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test - meta.group
--                          ^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--                                ^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                                   ^ - meta.statement - meta.index - meta.group
--           ^^^^^^^ comment.block.sql
--                   ^^^^^^^ entity.name.struct.index.sql

-- DROP INDEX <placeholder>;
DROP INDEX {{ t }};
-- <- meta.statement.drop.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index - meta.interpolation
--   ^^^^^^ meta.statement.drop.sql meta.index.sql - meta.interpolation
--         ^^^^^^^ meta.statement.drop.sql meta.index.sql meta.interpolation.test
--                ^ - meta.statement - meta.index
--         ^^^^^^^ meta.index-name.sql

-- DROP INDEX <placeholder>; (comment before the name)
DROP INDEX /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index - meta.interpolation
--   ^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.drop.sql meta.index.sql meta.interpolation.test
--                        ^ - meta.statement - meta.index
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ meta.index-name.sql

-- GRANT SELECT ON <placeholder> TO u;
GRANT SELECT ON {{ t }} TO u;
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--              ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                     ^^^^^ meta.statement.grant.sql - meta.interpolation
--                          ^ - meta.statement
--              ^^^^^^^ meta.table-name.sql

-- GRANT SELECT ON <placeholder> TO u; (comment before the name)
GRANT SELECT ON /* c */ {{ t }} TO u;
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                             ^^^^^ meta.statement.grant.sql - meta.interpolation
--                                  ^ - meta.statement
--              ^^^^^^^ comment.block.sql
--                      ^^^^^^^ meta.table-name.sql

-- GRANT SELECT ON t TO <placeholder>;
GRANT SELECT ON t TO {{ t }};
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                          ^ - meta.statement
--                   ^^^^^^^ meta.role-name.sql

-- GRANT SELECT ON t TO <placeholder>; (comment before the name)
GRANT SELECT ON t TO /* c */ {{ t }};
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                                  ^ - meta.statement
--                   ^^^^^^^ comment.block.sql
--                           ^^^^^^^ meta.role-name.sql

-- SET ROLE <placeholder>;
SET ROLE {{ t }};
-- <- meta.statement.set.sql
-- ^^^^^^ meta.statement.set.sql - meta.interpolation
--       ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--              ^ - meta.statement
--       ^^^^^^^ meta.role-name.sql

-- SET ROLE <placeholder>; (comment before the name)
SET ROLE /* c */ {{ t }};
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--               ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                      ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^^^^^ meta.role-name.sql

-- DESCRIBE <placeholder>;
DESCRIBE {{ t }};
-- <- meta.statement.explain.sql
-- ^^^^^^ meta.statement.explain.sql - meta.interpolation
--       ^^^^^^^ meta.statement.explain.sql meta.interpolation.test
--              ^ - meta.statement
--       ^^^^^^^ meta.table-name.sql

-- DESCRIBE <placeholder>; (comment before the name)
DESCRIBE /* c */ {{ t }};
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.interpolation
--               ^^^^^^^ meta.statement.explain.sql meta.interpolation.test
--                      ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^^^^^ meta.table-name.sql

-- LOCK TABLE <placeholder>;
LOCK TABLE {{ t }};
-- <- meta.statement.lock.sql
-- ^^^^^^^^ meta.statement.lock.sql - meta.interpolation
--         ^^^^^^^ meta.statement.lock.sql meta.interpolation.test
--                ^ - meta.statement
--         ^^^^^^^ meta.table-name.sql

-- LOCK TABLE <placeholder>; (comment before the name)
LOCK TABLE /* c */ {{ t }};
-- <- meta.statement.lock.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.lock.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.lock.sql meta.interpolation.test
--                        ^ - meta.statement
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ meta.table-name.sql

-- CALL <placeholder>(1);
CALL {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
-- ^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--   ^^^^^^^ meta.statement.call.sql meta.function-call.sql meta.interpolation.test - meta.group
--          ^^^ meta.statement.call.sql meta.function-call.sql meta.group.sql - meta.interpolation
--             ^ - meta.statement - meta.function-call - meta.group
--   ^^^^^^^ support.function.sql

-- CALL <placeholder>(1); (comment before the name)
CALL /* c */ {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
-- ^^^^^^^^^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--           ^^^^^^^ meta.statement.call.sql meta.function-call.sql meta.interpolation.test - meta.group
--                  ^^^ meta.statement.call.sql meta.function-call.sql meta.group.sql - meta.interpolation
--                     ^ - meta.statement - meta.function-call - meta.group
--           ^^^^^^^ support.function.sql
--   ^^^^^^^ comment.block.sql

-- ALTER EVENT <placeholder> RENAME TO <placeholder>; (comments before names)
ALTER /* c */ EVENT /* c */ {{ e }} /* c */ RENAME /* c */ TO /* c */ {{ e2 }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.interpolation
--                                                                    ^^^^^^^^ meta.statement.alter.sql meta.interpolation.test
--                                                                            ^ - meta.statement - meta.interpolation
--                          ^^^^^^^ meta.event.sql meta.event-name.sql
--                                  ^^ meta.event.sql comment.block.sql punctuation.definition.comment.begin.sql
--                                                                    ^^^^^^^^ meta.event.sql meta.event-name.sql
--                                                                            ^ punctuation.terminator.statement.sql

-- ALTER TABLE <placeholder> ADD FOREIGN (a); (comments before names)
ALTER /* c */ TABLE /* c */ {{ t }} ADD FOREIGN (a);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^^^^^^^^^ meta.statement.alter.sql - meta.table
--            ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group - meta.interpolation
--                                              ^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                                 ^ - meta.statement - meta.group - meta.table
--                          ^^^^^^^ meta.table-name.sql
--                                  ^^^ keyword.other.verb.sql

-- ALTER TABLE <placeholder> CHECK PARTITION ALL; (comments before names)
ALTER /* c */ TABLE /* c */ {{ t }} CHECK PARTITION ALL;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^^^^^^^^^ meta.statement.alter.sql - meta.table
--            ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                     ^ - meta.statement - meta.table
--                          ^^^^^^^ meta.table-name.sql
--                                  ^^^^^ keyword.other.verb.sql

-- CREATE LIBRARY <placeholder> LANGUAGE JAVASCRIPT AS $$ export const a = 1 $$; (comments before names)
CREATE /* c */ LIBRARY /* c */ {{ lib1 }} LANGUAGE JAVASCRIPT AS $$ export const a = 1 $$;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.block - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.block - meta.interpolation
--                             ^^^^^^^^^^ meta.statement.create.sql meta.interpolation.test - meta.block
--                                       ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.block - meta.interpolation
--                                                               ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.block.mysql
--                                                                                       ^ - meta.statement - meta.block
--                             ^^^^^^^^^^ meta.library.sql entity.name.struct.other.sql
--                                        ^^^^^^^^ meta.library.sql variable.parameter.sql

-- CREATE PROCEDURE <placeholder>(IN a INT) LANGUAGE JAVASCRIPT AS "console.log(""a"")"; (comments before names)
CREATE /* c */ PROCEDURE /* c */ {{ p }}(IN a INT) LANGUAGE JAVASCRIPT AS "console.log(""a"")";
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function - meta.block
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.function - meta.block
--             ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.interpolation
--                               ^^^^^^^ meta.statement.create.sql meta.function.identifier.sql meta.interpolation.test - meta.block - meta.function.parameters - meta.group
--                                      ^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.block - meta.function.identifier - meta.interpolation
--                                                ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters - meta.group
--                                                                        ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.mysql
--                                                                                            ^ - meta.statement - meta.block - meta.function.body
--                               ^^^^^^^ entity.name.function.sql
--                                      ^ punctuation.section.group.begin.sql

-- ALTER TABLE t CHECK PARTITION ALL; (template comment)
ALTER TABLE t CHECK PARTITION {# c #} ALL;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                       ^ - meta.statement - meta.table
--                            ^^^^^^^ comment.block.test
--                                    ^^^ constant.language.sql

-- ALTER TABLE t MODIFY COLUMN a INT; (template comment)
ALTER TABLE t MODIFY {# c #} COLUMN a INT;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                       ^ - meta.statement - meta.table
--                   ^^^^^^^ comment.block.test
--                           ^^^^^^ keyword.other.noun.sql

-- CACHE INDEX t PARTITION (ALL) IN k; (template comment)
CACHE INDEX t PARTITION ({# c #} ALL) IN k;
-- <- meta.statement.cache.sql keyword.other.verb.sql - meta.group.partitions
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.cache.sql - meta.group.partitions
--                      ^^^^^^^^^^^^^ meta.statement.cache.sql meta.group.partitions.sql
--                                   ^^^^^ meta.statement.cache.sql - meta.group.partitions
--                                        ^ - meta.statement
--                       ^^^^^^^ comment.block.test
--                               ^^^ keyword.other.sql

-- CREATE LIBRARY l LANGUAGE JAVASCRIPT AS 'a'; (template comment)
CREATE LIBRARY l LANGUAGE {# c #} JAVASCRIPT AS 'a';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.block
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.block
--                                              ^^^ meta.statement.create.sql meta.block.mysql
--                                                 ^ - meta.statement - meta.block
--                        ^^^^^^^ meta.library.sql comment.block.test
--                                ^^^^^^^^^^ meta.library.sql constant.other.sql

-- CREATE PROCEDURE p () LANGUAGE JAVASCRIPT AS 'a'; (template comment)
CREATE PROCEDURE p () LANGUAGE {# c #} JAVASCRIPT AS 'a';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function - meta.block
-- ^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.block
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters - meta.group
--                                                   ^^^ meta.statement.create.sql meta.function.body.sql meta.block.mysql
--                                                      ^ - meta.statement - meta.block - meta.function.body
--                             ^^^^^^^ comment.block.test
--                                     ^^^^^^^^^^ constant.other.sql

-- CREATE TABLE t (a INT) UNION=(t1, t2); (template comment)
CREATE TABLE t (a INT) UNION=({# c #} t1, t2);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                           ^ - meta.statement - meta.table
--                            ^^^^^^^ meta.sequence.tables.sql comment.block.test
--                                    ^^ meta.sequence.tables.sql meta.table-name.sql

-- FLUSH TABLES; (template comment)
FLUSH TABLES {# c #};
-- <- meta.statement.flush.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.flush.sql
--                  ^ - meta.statement
--           ^^^^^^^ comment.block.test
--                  ^ punctuation.terminator.statement.sql

-- SELECT a INTO OUTFILE 'a' FROM t; (template comment)
SELECT a INTO {# c #} OUTFILE 'a' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                            ^^^ meta.statement.select.sql meta.string.sql
--                               ^^^^^^^ meta.statement.select.sql - meta.string
--                                      ^ - meta.statement
--            ^^^^^^^ comment.block.test
--                    ^^^^^^^ keyword.other.sql

-- SELECT * FROM t USE INDEX (i, j); (template comment)
SELECT * FROM t USE INDEX ({# c #} i, j);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                        ^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                      ^ - meta.statement - meta.group
--                         ^^^^^^^ comment.block.test
--                                 ^ meta.index-name.sql

-- SET CHARACTER SET DEFAULT; (template comment)
SET CHARACTER SET {# c #} DEFAULT;
-- <- meta.statement.set.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                               ^ - meta.statement
--                ^^^^^^^ comment.block.test
--                        ^^^^^^^ constant.language.default.sql

-- SET @@global. a = 1; (template comment)
SET @@global. {# c #} a = 1;
-- <- meta.statement.set.sql keyword.other.verb.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                         ^ - meta.statement
--            ^^^^^^^ comment.block.test
--                    ^ variable.other.member.sql

-- DROP VIEW <placeholder>; (words on several lines)
DROP
VIEW
/* c */
-- <- meta.statement.drop.sql meta.view.sql
-- ^^^^ meta.statement.drop.sql meta.view.sql comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.view.sql meta.other-name.sql meta.interpolation.test
-- ^^^^ meta.statement.drop.sql meta.view.sql
--     ^ - meta.statement - meta.view

-- DROP TRIGGER <placeholder>; (words on several lines)
DROP
TRIGGER
/* c */
-- <- meta.statement.drop.sql meta.trigger.sql
-- ^^^^ meta.statement.drop.sql meta.trigger.sql comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.trigger.sql meta.other-name.sql meta.interpolation.test
-- ^^^^ meta.statement.drop.sql meta.trigger.sql
--     ^ - meta.statement - meta.trigger

-- DROP SEQUENCE <placeholder>; (words on several lines)
DROP
SEQUENCE
/* c */
-- <- meta.statement.drop.sql meta.sequence.sql
-- ^^^^ meta.statement.drop.sql meta.sequence.sql comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.sequence.sql meta.other-name.sql meta.interpolation.test
-- ^^^^ meta.statement.drop.sql meta.sequence.sql
--     ^ - meta.statement - meta.sequence

-- ALTER VIEW <placeholder> AS SELECT 1; (words on several lines)
ALTER
VIEW
/* c */
-- <- meta.statement.alter.sql meta.view.sql
-- ^^^^ meta.statement.alter.sql meta.view.sql comment.block.sql
{{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql meta.interpolation.test
-- ^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--         ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                 ^ - meta.statement - meta.view

-- CREATE SCHEMA <placeholder>; (words on several lines)
CREATE
SCHEMA
/* c */
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^ meta.statement.create.sql meta.schema.sql comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql meta.interpolation.test
-- ^^^^ meta.statement.create.sql meta.schema.sql
--     ^ - meta.statement - meta.schema

-- CREATE DATABASE <placeholder>; (words on several lines)
CREATE
DATABASE
/* c */
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^ meta.statement.create.sql meta.schema.sql comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql meta.interpolation.test
-- ^^^^ meta.statement.create.sql meta.schema.sql
--     ^ - meta.statement - meta.schema

-- ALTER DATABASE <placeholder> SET x = 1; (words on several lines)
ALTER
DATABASE
/* c */
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^ meta.statement.alter.sql meta.schema.sql comment.block.sql
{{ t }} SET x = 1;
-- <- meta.statement.alter.sql meta.schema.sql meta.database-name.sql meta.interpolation.test
-- ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--               ^ - meta.statement - meta.schema

-- USE <placeholder>; (words on several lines)
USE
/* c */
-- <- meta.statement.use.sql
-- ^^^^ meta.statement.use.sql comment.block.sql
{{ t }};
-- <- meta.statement.use.sql meta.database-name.sql meta.interpolation.test
-- ^^^^ meta.statement.use.sql
--     ^ - meta.statement

-- CREATE INDEX <placeholder> ON t (a); (words on several lines)
CREATE
INDEX
/* c */
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^ meta.statement.create.sql meta.index.sql comment.block.sql
{{ t }} ON t (a);
-- <- meta.statement.create.sql meta.index.sql entity.name.struct.index.sql meta.interpolation.test
-- ^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--           ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--              ^ - meta.statement - meta.index - meta.group

-- DROP INDEX <placeholder>; (words on several lines)
DROP
INDEX
/* c */
-- <- meta.statement.drop.sql meta.index.sql
-- ^^^^ meta.statement.drop.sql meta.index.sql comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.index.sql meta.index-name.sql meta.interpolation.test
-- ^^^^ meta.statement.drop.sql meta.index.sql
--     ^ - meta.statement - meta.index

-- GRANT SELECT ON <placeholder> TO u; (words on several lines)
GRANT
SELECT
ON
/* c */
-- <- meta.statement.grant.sql
-- ^^^^ meta.statement.grant.sql comment.block.sql
{{ t }} TO u;
-- <- meta.statement.grant.sql meta.table-name.sql meta.interpolation.test
-- ^^^^^^^^^ meta.statement.grant.sql
--          ^ - meta.statement

-- GRANT SELECT ON t TO <placeholder>; (words on several lines)
GRANT
SELECT
ON
t
TO
/* c */
-- <- meta.statement.grant.sql
-- ^^^^ meta.statement.grant.sql comment.block.sql
{{ t }};
-- <- meta.statement.grant.sql meta.role-name.sql meta.interpolation.test
-- ^^^^ meta.statement.grant.sql
--     ^ - meta.statement

-- SET ROLE <placeholder>; (words on several lines)
SET
ROLE
/* c */
-- <- meta.statement.set.sql
-- ^^^^ meta.statement.set.sql comment.block.sql
{{ t }};
-- <- meta.statement.set.sql meta.role-name.sql meta.interpolation.test
-- ^^^^ meta.statement.set.sql
--     ^ - meta.statement

-- DESCRIBE <placeholder>; (words on several lines)
DESCRIBE
/* c */
-- <- meta.statement.explain.sql
-- ^^^^ meta.statement.explain.sql comment.block.sql
{{ t }};
-- <- meta.statement.explain.sql meta.table-name.sql meta.interpolation.test
-- ^^^^ meta.statement.explain.sql
--     ^ - meta.statement

-- LOCK TABLE <placeholder>; (words on several lines)
LOCK
TABLE
/* c */
-- <- meta.statement.lock.sql
-- ^^^^ meta.statement.lock.sql comment.block.sql
{{ t }};
-- <- meta.statement.lock.sql meta.table-name.sql meta.interpolation.test
-- ^^^^ meta.statement.lock.sql
--     ^ - meta.statement

-- CALL <placeholder>(1); (words on several lines)
CALL
/* c */
-- <- meta.statement.call.sql
-- ^^^^ meta.statement.call.sql comment.block.sql
{{ t }}(1);
-- <- meta.statement.call.sql meta.function-call.sql support.function.sql meta.interpolation.test
-- ^^^^ meta.statement.call.sql meta.function-call.sql - meta.group
--     ^^^ meta.statement.call.sql meta.function-call.sql meta.group.sql
--        ^ - meta.statement - meta.function-call - meta.group
