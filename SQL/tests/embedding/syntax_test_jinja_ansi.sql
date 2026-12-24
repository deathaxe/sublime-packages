-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in AnsiSQL.sublime-syntax"

-- output as table name
SELECT a FROM {{ t }};
-- <- meta.statement.select.sql - meta.braces
--^^^^^^^^^^^^ meta.statement.select.sql - meta.braces - meta.interpolation
--            ^^^^^^^ meta.statement.select.sql meta.interpolation.test - meta.braces
--                   ^ - meta.statement
--            ^^^^^^^ meta.table-name.sql

-- outputs in a qualified name
SELECT a FROM {{ s }}.{{ t }}_v2 WHERE 1;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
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
--^^^^^^^^^^^^ meta.statement.select.sql - meta.tag
--            ^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.table-name
--                      ^^^ meta.statement.select.sql - meta.tag
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.table-name - meta.alias
--                                    ^ - meta.statement - meta.tag
--                       ^ meta.table-name.sql

-- tags around a LIKE pattern
SELECT a FROM t WHERE b LIKE {% if x %} 'a!%' {% endif %} ESCAPE '!';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.tag
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.tag - meta.string
--                           ^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.string
--                                     ^ meta.statement.select.sql - meta.tag - meta.string
--                                      ^^^^^ meta.statement.select.sql meta.string.like.sql - meta.tag
--                                           ^ meta.statement.select.sql - meta.tag - meta.string
--                                            ^^^^^^^^^^^ meta.statement.select.sql meta.tag.test - meta.string
--                                                       ^^^^^^^^ meta.statement.select.sql - meta.tag - meta.string
--                                                               ^^^ meta.statement.select.sql meta.string.escape.sql - meta.tag
--                                                                  ^ - meta.statement
--                                      ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^ string.quoted.single.sql
--                                        ^^ string.quoted.single.sql constant.character.escape.sql
--                                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^^^^^^ keyword.operator.comparison.sql
--                                                               ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                ^ string.quoted.single.sql constant.character.escape.sql
--                                                                 ^ string.quoted.single.sql punctuation.definition.string.end.sql

-- template comment before a table name
DELETE FROM {# c #} {{ t }};
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.delete.sql meta.interpolation.test
--                         ^ - meta.statement
--          ^^^^^^^ comment.block.test - meta.table-name
--                  ^^^^^^^ meta.table-name.sql

-- tag before the target of UPDATE
UPDATE {% if x %} {{ t }} SET a = 1;
-- <- meta.statement.update.sql - meta.tag
--^^^^^ meta.statement.update.sql - meta.tag - meta.interpolation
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
--^^^^^ meta.statement.create.sql - meta.table - meta.interpolation
--     ^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test - meta.group
--                  ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                          ^ - meta.statement - meta.table - meta.group
--           ^^^^^^^ entity.name.struct.table.sql

-- output as value
SELECT {{ c }} FROM t;
-- <- meta.statement.select.sql
--^^^^^ meta.statement.select.sql - meta.interpolation
--     ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--            ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                   ^ - meta.statement
--     ^^^^^^^ - meta.column-name
--             ^^^^ keyword.other.sql

-- tags between statements and clauses
SELECT a {% if x %} FROM t {% endif %} WHERE 1;
-- <- meta.statement.select.sql - meta.tag
--^^^^^^^ meta.statement.select.sql - meta.tag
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
--^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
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
--^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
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
--^^^^^ meta.statement.select.sql - meta.interpolation - meta.tag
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
--^^^^^^^^^^ meta.statement.insert.sql - meta.interpolation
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
--^^^^^ meta.statement.update.sql - meta.interpolation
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
--^^^^^ meta.statement.select.sql - meta.string - meta.tag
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

-- outputs in the <character pattern> of a <like predicate>
SELECT a FROM t WHERE a LIKE '%{{ x }}!_%' ESCAPE '!' AND b LIKE '%' || '{{ y }}%';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.interpolation.test
--                                    ^^^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                        ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                   ^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                               ^^^ meta.statement.select.sql meta.string.like.sql
--                                                                  ^^^^ meta.statement.select.sql - meta.string
--                                                                      ^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                                                       ^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.interpolation.test
--                                                                              ^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                                                                ^ - meta.statement - meta.string
--                             ^^^^^^^ string.quoted.single.sql
--                                    ^^ string.quoted.single.sql constant.character.escape.sql
--                                                                       ^^^^^^^ string.quoted.single.sql
--                                                                              ^ string.quoted.single.sql constant.other.wildcard.percent.sql

-- outputs in <delimited identifier>s
SELECT a FROM "{{ s }}"."t_{{ u }}";
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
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
--^^^^^^^ meta.statement.select.sql - meta.interpolation - meta.tag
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
--^^^^^ meta.statement.select.sql - meta.function-call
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
--^^^ meta.statement.call.sql - meta.function-call - meta.tag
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
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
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
--^^ meta.statement.select.sql meta.interpolation.test
--  ^^^^^^^^ meta.statement.select.sql - meta.interpolation
--          ^ - meta.statement
--   ^^^^^ keyword.other.sql

-- outputs in comments
/* a {{ x }} b */ SELECT a; -- c {{ y }} d
-- <- comment.block.sql punctuation.definition.comment.begin.sql - meta.statement - meta.interpolation
--^^^ - meta.statement - meta.interpolation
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

-- outputs in assigned names
CREATE PROCEDURE p () BEGIN ATOMIC SET v_{{ x }} = {{ y }}; END;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters - meta.group
--                    ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--                                 ^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql - meta.interpolation
--                                       ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql meta.interpolation.test
--                                              ^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql - meta.interpolation
--                                                 ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql meta.interpolation.test
--                                                        ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set - meta.interpolation
--                                                             ^ - meta.statement - meta.block - meta.function.body
--                                       ^^^^^^^ variable.other.sql
--                                               ^ keyword.operator.assignment.sql
--                                                        ^ punctuation.terminator.statement.sql

-- outputs in a <set clause list>
UPDATE t SET /* c */ ({{ a }}, b) = ({{ x }}, 2);
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.group
--                   ^ meta.statement.update.sql meta.group.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.update.sql meta.group.sql meta.interpolation.test
--                           ^^^^ meta.statement.update.sql meta.group.sql - meta.interpolation
--                               ^^^ meta.statement.update.sql - meta.group
--                                  ^ meta.statement.update.sql meta.group.sql - meta.interpolation
--                                   ^^^^^^^ meta.statement.update.sql meta.group.sql meta.interpolation.test
--                                          ^^^^ meta.statement.update.sql meta.group.sql - meta.interpolation
--                                              ^ - meta.statement - meta.group
--                           ^ punctuation.separator.sequence.sql
--                                          ^ punctuation.separator.sequence.sql

-- DROP VIEW <placeholder>;
DROP VIEW {{ t }};
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view - meta.interpolation
--   ^^^^^ meta.statement.drop.sql meta.view.sql - meta.interpolation
--        ^^^^^^^ meta.statement.drop.sql meta.view.sql meta.interpolation.test
--               ^ - meta.statement - meta.view
--        ^^^^^^^ meta.other-name.sql

-- DROP VIEW <placeholder>; (comment before the name)
DROP VIEW /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view - meta.interpolation
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql - meta.interpolation
--                ^^^^^^^ meta.statement.drop.sql meta.view.sql meta.interpolation.test
--                       ^ - meta.statement - meta.view
--        ^^^^^^^ comment.block.sql
--                ^^^^^^^ meta.other-name.sql

-- DROP TRIGGER <placeholder>;
DROP TRIGGER {{ t }};
-- <- meta.statement.drop.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger - meta.interpolation
--   ^^^^^^^^ meta.statement.drop.sql meta.trigger.sql - meta.interpolation
--           ^^^^^^^ meta.statement.drop.sql meta.trigger.sql meta.interpolation.test
--                  ^ - meta.statement - meta.trigger
--           ^^^^^^^ meta.other-name.sql

-- DROP TRIGGER <placeholder>; (comment before the name)
DROP TRIGGER /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger - meta.interpolation
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.drop.sql meta.trigger.sql meta.interpolation.test
--                          ^ - meta.statement - meta.trigger
--           ^^^^^^^ comment.block.sql
--                   ^^^^^^^ meta.other-name.sql

-- DROP TYPE <placeholder>;
DROP TYPE {{ t }};
-- <- meta.statement.drop.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type - meta.interpolation
--   ^^^^^ meta.statement.drop.sql meta.type.sql - meta.interpolation
--        ^^^^^^^ meta.statement.drop.sql meta.type.sql meta.interpolation.test
--               ^ - meta.statement - meta.type
--        ^^^^^^^ meta.other-name.sql

-- DROP TYPE <placeholder>; (comment before the name)
DROP TYPE /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type - meta.interpolation
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.type.sql - meta.interpolation
--                ^^^^^^^ meta.statement.drop.sql meta.type.sql meta.interpolation.test
--                       ^ - meta.statement - meta.type
--        ^^^^^^^ comment.block.sql
--                ^^^^^^^ meta.other-name.sql

-- DROP SEQUENCE <placeholder>;
DROP SEQUENCE {{ t }};
-- <- meta.statement.drop.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence - meta.interpolation
--   ^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql - meta.interpolation
--            ^^^^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--                   ^ - meta.statement - meta.sequence
--            ^^^^^^^ meta.other-name.sql

-- DROP SEQUENCE <placeholder>; (comment before the name)
DROP SEQUENCE /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence - meta.interpolation
--   ^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--                           ^ - meta.statement - meta.sequence
--            ^^^^^^^ comment.block.sql
--                    ^^^^^^^ meta.other-name.sql

-- CREATE SCHEMA <placeholder>;
CREATE SCHEMA {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--            ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                   ^ - meta.statement - meta.schema
--            ^^^^^^^ entity.name.struct.database.sql

-- CREATE SCHEMA <placeholder>; (comment before the name)
CREATE SCHEMA /* c */ {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                           ^ - meta.statement - meta.schema
--            ^^^^^^^ comment.block.sql
--                    ^^^^^^^ entity.name.struct.database.sql

-- CREATE INDEX <placeholder> ON t (a);
CREATE INDEX {{ t }} ON t (a);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index - meta.interpolation
--     ^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test - meta.group
--                  ^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--                        ^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                           ^ - meta.statement - meta.index - meta.group
--           ^^^^^^^ entity.name.struct.index.sql

-- CREATE INDEX <placeholder> ON t (a); (comment before the name)
CREATE INDEX /* c */ {{ t }} ON t (a);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index - meta.interpolation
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
--^^^ meta.statement.drop.sql - meta.index - meta.interpolation
--   ^^^^^^ meta.statement.drop.sql meta.index.sql - meta.interpolation
--         ^^^^^^^ meta.statement.drop.sql meta.index.sql meta.interpolation.test
--                ^ - meta.statement - meta.index
--         ^^^^^^^ meta.index-name.sql

-- DROP INDEX <placeholder>; (comment before the name)
DROP INDEX /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index - meta.interpolation
--   ^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.drop.sql meta.index.sql meta.interpolation.test
--                        ^ - meta.statement - meta.index
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ meta.index-name.sql

-- GRANT SELECT ON <placeholder> TO u;
GRANT SELECT ON {{ t }} TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--              ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                     ^^^^^ meta.statement.grant.sql - meta.interpolation
--                          ^ - meta.statement
--              ^^^^^^^ meta.table-name.sql

-- GRANT SELECT ON <placeholder> TO u; (comment before the name)
GRANT SELECT ON /* c */ {{ t }} TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                             ^^^^^ meta.statement.grant.sql - meta.interpolation
--                                  ^ - meta.statement
--              ^^^^^^^ comment.block.sql
--                      ^^^^^^^ meta.table-name.sql

-- GRANT SELECT ON t TO <placeholder>;
GRANT SELECT ON t TO {{ t }};
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                          ^ - meta.statement
--                   ^^^^^^^ meta.role-name.sql

-- GRANT SELECT ON t TO <placeholder>; (comment before the name)
GRANT SELECT ON t TO /* c */ {{ t }};
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                                  ^ - meta.statement
--                   ^^^^^^^ comment.block.sql
--                           ^^^^^^^ meta.role-name.sql

-- SET ROLE <placeholder>;
SET ROLE {{ t }};
-- <- meta.statement.set.sql
--^^^^^^^ meta.statement.set.sql - meta.interpolation
--       ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--              ^ - meta.statement
--       ^^^^^^^ meta.role-name.sql

-- SET ROLE <placeholder>; (comment before the name)
SET ROLE /* c */ {{ t }};
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--               ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                      ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^^^^^ meta.role-name.sql

-- DESCRIBE <placeholder>;
DESCRIBE {{ t }};
-- <- meta.statement.describe.sql
--^^^^^^^ meta.statement.describe.sql - meta.interpolation
--       ^^^^^^^ meta.statement.describe.sql meta.interpolation.test
--              ^ - meta.statement
--       ^^^^^^^ meta.other-name.sql

-- DESCRIBE <placeholder>; (comment before the name)
DESCRIBE /* c */ {{ t }};
-- <- meta.statement.describe.sql
--^^^^^^^^^^^^^^^ meta.statement.describe.sql - meta.interpolation
--               ^^^^^^^ meta.statement.describe.sql meta.interpolation.test
--                      ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^^^^^ meta.other-name.sql

-- CALL <placeholder>(1);
CALL {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--   ^^^^^^^ meta.statement.call.sql meta.function-call.sql meta.interpolation.test - meta.group
--          ^^^ meta.statement.call.sql meta.function-call.sql meta.group.sql - meta.interpolation
--             ^ - meta.statement - meta.function-call - meta.group
--   ^^^^^^^ support.function.sql

-- CALL <placeholder>(1); (comment before the name)
CALL /* c */ {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^^^^^^^^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--           ^^^^^^^ meta.statement.call.sql meta.function-call.sql meta.interpolation.test - meta.group
--                  ^^^ meta.statement.call.sql meta.function-call.sql meta.group.sql - meta.interpolation
--                     ^ - meta.statement - meta.function-call - meta.group
--           ^^^^^^^ support.function.sql
--   ^^^^^^^ comment.block.sql

-- ALTER TABLE <placeholder> ADD CHECK (a > 0); (comments before names)
ALTER /* c */ TABLE /* c */ {{ t }} ADD CHECK (a > 0);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^^^^^^^^^ meta.statement.alter.sql - meta.table
--            ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                 ^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group - meta.interpolation
--                                            ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                                   ^ - meta.statement - meta.group - meta.table
--                          ^^^^^^^ meta.table-name.sql
--                                  ^^^ keyword.other.verb.sql

-- ALTER TABLE <placeholder> ALTER CONSTRAINT <placeholder> ENFORCED; (comments before names)
ALTER /* c */ TABLE /* c */ {{ t }} /* c */ ALTER /* c */ CONSTRAINT /* c */ {{ c }} ENFORCED;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^^^^^^^^^ meta.statement.alter.sql - meta.table
--            ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                           ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                  ^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                           ^ - meta.statement - meta.table
--                          ^^^^^^^ meta.table-name.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                           ^^^^^^^ meta.constraint-name.sql
--                                                                                   ^^^^^^^^ storage.modifier.sql

-- MERGE INTO <placeholder> USING <placeholder> ON a = b WHEN NOT MATCHED BY; (comments before names)
MERGE /* c */ INTO /* c */ {{ t }} /* c */ USING /* c */ {{ s }} ON a = b WHEN NOT MATCHED BY;
-- <- meta.statement.merge.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.merge.sql meta.interpolation.test
--                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--                                                       ^^^^^^^ meta.statement.merge.sql meta.interpolation.test
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--                                                                                           ^ - meta.statement
--                         ^^^^^^^ meta.table-name.sql
--                                 ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                       ^^^^^^^ meta.table-name.sql
--                                                               ^^ keyword.control.conditional.sql

-- RELEASE SAVEPOINT <placeholder>; (comments before names)
RELEASE /* c */ SAVEPOINT /* c */ {{ sp1 }};
-- <- meta.statement.transaction.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql - meta.interpolation
--                                ^^^^^^^^^ meta.statement.transaction.sql meta.interpolation.test
--                                         ^ - meta.statement - meta.interpolation
--                                ^^^^^^^^^ meta.savepoint-name.sql
--                                         ^ punctuation.terminator.statement.sql

-- TRUNCATE TABLE <placeholder>; (comments before names)
TRUNCATE /* c */ TABLE /* c */ {{ t }};
-- <- meta.statement.truncate.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.truncate.sql meta.interpolation.test
--                                    ^ - meta.statement - meta.interpolation
--                             ^^^^^^^ meta.table-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- ALTER TABLE t ADD CHECK (a > 0); (template comment)
ALTER TABLE t ADD {# c #} CHECK (a > 0);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                              ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                     ^ - meta.statement - meta.group - meta.table
--                ^^^^^^^ comment.block.test
--                        ^^^^^ keyword.other.verb.sql

-- CREATE PROCEDURE p (OUT a INTEGER) SET a = 1; (template comment)
CREATE PROCEDURE p ({# c #} OUT a INTEGER) SET a = 1;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                                        ^ meta.statement.create.sql meta.function.sql - meta.statement.set - meta.function.body - meta.function.parameters - meta.group
--                                         ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.set.sql
--                                                  ^ - meta.statement - meta.function.body
--                  ^^^^^^^ comment.block.test
--                          ^^^ storage.modifier.sql

-- CREATE PROPERTY GRAPH g EDGE TABLES (e SOURCE KEY REFERENCES a DESTINATION b); (template comment)
CREATE PROPERTY GRAPH g EDGE TABLES (e SOURCE {# c #} KEY REFERENCES a DESTINATION b);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.group
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql
--                                                                                   ^ - meta.statement - meta.group
--                                            ^^^^^^^ meta.graph.sql comment.block.test
--                                                    ^^^ meta.graph.sql keyword.other.sql

-- CREATE TRIGGER tr AFTER DELETE ON t REFERENCING OLD TABLE o FOR EACH STATEMENT DELETE FROM u; (template comment)
CREATE TRIGGER tr AFTER DELETE ON t REFERENCING OLD {# c #} TABLE o FOR EACH STATEMENT DELETE FROM u;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.statement.delete
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.delete
--                                                                                     ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.delete.sql
--                                                                                                  ^ - meta.statement
--                                                  ^^^^^^^ meta.trigger.sql comment.block.test
--                                                          ^^^^^ meta.trigger.sql keyword.other.noun.sql

-- FETCH c INTO v; (template comment)
FETCH c INTO v {# c #};
-- <- meta.statement.cursor.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                    ^ - meta.statement
--             ^^^^^^^ comment.block.test
--                    ^ punctuation.terminator.statement.sql

-- GET DIAGNOSTICS :a = ALL STATEMENT; (template comment)
GET DIAGNOSTICS {# c #} :a = ALL STATEMENT;
-- <- meta.statement.get.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.get.sql
--                                        ^ - meta.statement
--              ^^^^^^^ comment.block.test
--                      ^ variable.parameter.sql punctuation.definition.variable.sql

-- SELECT * FROM GRAPH_TABLE (g MATCH (a)-[e]->(b) COLUMNS (a.id)) AS h; (template comment)
SELECT * FROM GRAPH_TABLE (g MATCH (a)-[{# c #} e]->(b) COLUMNS (a.id)) AS h;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.group
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                              ^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql
--                                                                    ^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                                     ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                          ^ - meta.statement
--                                      ^^^^^^^ meta.graph.edge.sql comment.block.test
--                                              ^ meta.graph.edge.sql variable.other.graph.sql

-- SELECT * FROM GRAPH_TABLE (g MATCH (a IS b) COLUMNS (a.id)) AS h; (template comment)
SELECT * FROM GRAPH_TABLE (g MATCH ({# c #} a IS b) COLUMNS (a.id)) AS h;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.group
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                          ^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql
--                                                                ^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                                 ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                      ^ - meta.statement
--                                  ^^^^^^^ meta.graph.vertex.sql comment.block.test
--                                          ^ meta.graph.vertex.sql variable.other.graph.sql

-- SELECT * FROM GRAPH_TABLE (g MATCH ANY 2 (a)-[e]->{2}(b) ONE ROW PER STEP (a, e, b) COLUMNS (a.id)) AS h; (template comment)
SELECT * FROM GRAPH_TABLE (g MATCH ANY 2 (a)-[e]->{2}(b) ONE ROW PER STEP ({# c #} a, e, b) COLUMNS (a.id)) AS h;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.group
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                                        ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql
--                                                                                         ^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                                                                  ^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql
--                                                                                                        ^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                                                                         ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                                              ^ - meta.statement
--                                                                         ^^^^^^^ comment.block.test
--                                                                                 ^ variable.other.graph.sql

-- SELECT * FROM JSON_TABLE(d, '$' COLUMNS (NESTED PATH '$.a' COLUMNS (a INT))) AS j; (template comment)
SELECT * FROM JSON_TABLE(d, '$' COLUMNS ({# c #} NESTED PATH '$.a' COLUMNS (a INT))) AS j;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.group
--                      ^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql - meta.string
--                          ^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.string.sql
--                             ^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql - meta.string
--                                      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql - meta.string
--                                                           ^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql meta.string.sql
--                                                                ^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql - meta.string
--                                                                         ^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql meta.group.sql
--                                                                                ^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql
--                                                                                 ^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                                                  ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                       ^ - meta.statement
--                                       ^^^^^^^ comment.block.test
--                                               ^^^^^^ keyword.other.sql

-- SELECT * FROM JSON_TABLE(d, '$' AS p COLUMNS (a INT) PLAN (p, q)) AS j; (template comment)
SELECT * FROM JSON_TABLE(d, '$' AS p COLUMNS (a INT) PLAN ({# c #} p, q)) AS j;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.group
--                      ^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql - meta.string
--                          ^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.string.sql
--                             ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql - meta.string
--                                           ^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql
--                                                  ^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                        ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql
--                                                                      ^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                                       ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                            ^ - meta.statement
--                                                         ^^^^^^^ comment.block.test
--                                                                 ^ meta.other-name.sql

-- SELECT * FROM t MATCH_RECOGNIZE (PATTERN (a) DEFINE a AS b > 1); (template comment)
SELECT * FROM t MATCH_RECOGNIZE (PATTERN ({# c #} a) DEFINE a AS b > 1);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group.match-recognize
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group.match-recognize
--                              ^^^^^^^^^ meta.statement.select.sql meta.group.match-recognize.sql - meta.group.row-pattern
--                                       ^^^^^^^^^^^ meta.statement.select.sql meta.group.match-recognize.sql meta.group.row-pattern.sql
--                                                  ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.match-recognize.sql - meta.group.row-pattern
--                                                                     ^ - meta.statement - meta.group.match-recognize
--                                        ^^^^^^^ comment.block.test
--                                                ^ variable.other.pattern.sql

-- SELECT * FROM t WHERE p IS OF (ONLY s.u, v); (template comment)
SELECT * FROM t WHERE p IS OF ({# c #} ONLY s.u, v);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                            ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                 ^ - meta.statement - meta.group
--                             ^^^^^^^ comment.block.test
--                                     ^^^^ storage.modifier.sql

-- SET (a, b) = (1, 2); (template comment)
SET ({# c #} a, b) = (1, 2);
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.group
--^^ meta.statement.set.sql - meta.group
--  ^^^^^^^^^^^^^^ meta.statement.set.sql meta.group.sql
--                ^^^ meta.statement.set.sql - meta.group
--                   ^^^^^^ meta.statement.set.sql meta.group.sql
--                         ^ - meta.statement - meta.group
--   ^^^^^^^ comment.block.test
--           ^ variable.other.sql

-- SET CONSTRAINTS ALL DEFERRED; (template comment)
SET CONSTRAINTS {# c #} ALL DEFERRED;
-- <- meta.statement.set.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                  ^ - meta.statement
--              ^^^^^^^ comment.block.test
--                      ^^^ constant.language.sql

-- SET DESCRIPTOR d COUNT = 2; (template comment)
SET DESCRIPTOR d {# c #} COUNT = 2;
-- <- meta.statement.set.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                ^ - meta.statement
--               ^^^^^^^ comment.block.test
--                       ^^^^^ variable.language.descriptor.sql

-- DROP VIEW <placeholder>; (words on several lines)
DROP
VIEW
/* c */
-- <- meta.statement.drop.sql meta.view.sql
--^^^^^ meta.statement.drop.sql meta.view.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.view.sql meta.other-name.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.view.sql
--     ^ - meta.statement - meta.view

-- DROP TRIGGER <placeholder>; (words on several lines)
DROP
TRIGGER
/* c */
-- <- meta.statement.drop.sql meta.trigger.sql
--^^^^^ meta.statement.drop.sql meta.trigger.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.trigger.sql meta.other-name.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.trigger.sql
--     ^ - meta.statement - meta.trigger

-- DROP TYPE <placeholder>; (words on several lines)
DROP
TYPE
/* c */
-- <- meta.statement.drop.sql meta.type.sql
--^^^^^ meta.statement.drop.sql meta.type.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.type.sql meta.other-name.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.type.sql
--     ^ - meta.statement - meta.type

-- DROP SEQUENCE <placeholder>; (words on several lines)
DROP
SEQUENCE
/* c */
-- <- meta.statement.drop.sql meta.sequence.sql
--^^^^^ meta.statement.drop.sql meta.sequence.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.sequence.sql meta.other-name.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.sequence.sql
--     ^ - meta.statement - meta.sequence

-- CREATE SCHEMA <placeholder>; (words on several lines)
CREATE
SCHEMA
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql meta.interpolation.test
--^^^^^ meta.statement.create.sql meta.schema.sql
--     ^ - meta.statement - meta.schema

-- CREATE INDEX <placeholder> ON t (a); (words on several lines)
CREATE
INDEX
/* c */
-- <- meta.statement.create.sql meta.index.sql
--^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^^ comment.block.sql
{{ t }} ON t (a);
-- <- meta.statement.create.sql meta.index.sql entity.name.struct.index.sql meta.interpolation.test - meta.group
--^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--           ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--              ^ - meta.statement - meta.index - meta.group

-- DROP INDEX <placeholder>; (words on several lines)
DROP
INDEX
/* c */
-- <- meta.statement.drop.sql meta.index.sql
--^^^^^ meta.statement.drop.sql meta.index.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.index.sql meta.index-name.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.index.sql
--     ^ - meta.statement - meta.index

-- GRANT SELECT ON <placeholder> TO u; (words on several lines)
GRANT
SELECT
ON
/* c */
-- <- meta.statement.grant.sql
--^^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{{ t }} TO u;
-- <- meta.statement.grant.sql meta.table-name.sql meta.interpolation.test
--^^^^^^^^^^ meta.statement.grant.sql
--          ^ - meta.statement

-- GRANT SELECT ON t TO <placeholder>; (words on several lines)
GRANT
SELECT
ON
t
TO
/* c */
-- <- meta.statement.grant.sql
--^^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.grant.sql meta.role-name.sql meta.interpolation.test
--^^^^^ meta.statement.grant.sql
--     ^ - meta.statement

-- SET ROLE <placeholder>; (words on several lines)
SET
ROLE
/* c */
-- <- meta.statement.set.sql
--^^^^^ meta.statement.set.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.set.sql meta.role-name.sql meta.interpolation.test
--^^^^^ meta.statement.set.sql
--     ^ - meta.statement

-- DESCRIBE <placeholder>; (words on several lines)
DESCRIBE
/* c */
-- <- meta.statement.describe.sql
--^^^^^ meta.statement.describe.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.describe.sql meta.other-name.sql meta.interpolation.test
--^^^^^ meta.statement.describe.sql
--     ^ - meta.statement

-- CALL <placeholder>(1); (words on several lines)
CALL
/* c */
-- <- meta.statement.call.sql
--^^^^^ meta.statement.call.sql
-- ^^^^ comment.block.sql
{{ t }}(1);
-- <- meta.statement.call.sql meta.function-call.sql support.function.sql meta.interpolation.test - meta.group
--^^^^^ meta.statement.call.sql meta.function-call.sql - meta.group
--     ^^^ meta.statement.call.sql meta.function-call.sql meta.group.sql
--        ^ - meta.statement - meta.function-call - meta.group
