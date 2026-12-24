-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in TSQL.sublime-syntax"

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
SELECT a FROM t WHERE a LIKE '%{{ x }}!_%' ESCAPE '!' AND b LIKE '%' + '{{ y }}%';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.interpolation.test
--                                    ^^^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                        ^^^^^^^^ meta.statement.select.sql - meta.string
--                                                ^^^ meta.statement.select.sql meta.string.escape.sql
--                                                   ^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                               ^^^ meta.statement.select.sql meta.string.like.sql
--                                                                  ^^^ meta.statement.select.sql - meta.string
--                                                                     ^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                                                      ^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.interpolation.test
--                                                                             ^^ meta.statement.select.sql meta.string.like.sql - meta.interpolation
--                                                                               ^ - meta.statement - meta.string
--                             ^^^^^^^ string.quoted.single.sql
--                                    ^^ string.quoted.single.sql constant.character.escape.sql
--                                                                      ^^^^^^^ string.quoted.single.sql
--                                                                             ^ string.quoted.single.sql constant.other.wildcard.percent.sql

-- outputs in <delimited identifier>s
SELECT a FROM [{{ s }}].[t_{{ u }}];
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

-- outputs as <audit specification name> and <audit name>
CREATE SERVER AUDIT SPECIFICATION /* c */ {{ s }} FOR SERVER AUDIT /* c */ {{ a }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.interpolation
--                                        ^^^^^^^ meta.statement.create.sql meta.interpolation.test
--                                               ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.interpolation
--                                                                         ^^^^^^^ meta.statement.create.sql meta.interpolation.test
--                                                                                ^ - meta.statement - meta.interpolation
--                                        ^^^^^^^ meta.audit.sql entity.name.struct.other.sql
--                                                ^^^ meta.audit.sql keyword.other.sql
--                                                                         ^^^^^^^ meta.audit.sql meta.other-name.sql
--                                                                                ^ punctuation.terminator.statement.sql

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

-- ALTER VIEW <placeholder> AS SELECT 1;
ALTER VIEW {{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
--^^^^ meta.statement.alter.sql - meta.view - meta.interpolation
--    ^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select - meta.interpolation
--         ^^^^^^^ meta.statement.alter.sql meta.view.sql meta.interpolation.test - meta.statement.select
--                ^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select - meta.interpolation
--                    ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql - meta.interpolation
--                            ^ - meta.statement - meta.view
--         ^^^^^^^ meta.other-name.sql

-- ALTER VIEW <placeholder> AS SELECT 1; (comment before the name)
ALTER VIEW /* c */ {{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
--^^^^ meta.statement.alter.sql - meta.view - meta.interpolation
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

-- CREATE DATABASE <placeholder>;
CREATE DATABASE {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--              ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                     ^ - meta.statement - meta.schema
--              ^^^^^^^ entity.name.struct.database.sql

-- CREATE DATABASE <placeholder>; (comment before the name)
CREATE DATABASE /* c */ {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                             ^ - meta.statement - meta.schema
--              ^^^^^^^ comment.block.sql
--                      ^^^^^^^ entity.name.struct.database.sql

-- ALTER DATABASE <placeholder> SET x = 1;
ALTER DATABASE {{ t }} SET x = 1;
-- <- meta.statement.alter.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema - meta.interpolation
--    ^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--             ^^^^^^^ meta.statement.alter.sql meta.schema.sql meta.interpolation.test
--                    ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--                              ^ - meta.statement - meta.schema
--             ^^^^^^^ meta.database-name.sql

-- ALTER DATABASE <placeholder> SET x = 1; (comment before the name)
ALTER DATABASE /* c */ {{ t }} SET x = 1;
-- <- meta.statement.alter.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema - meta.interpolation
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--                     ^^^^^^^ meta.statement.alter.sql meta.schema.sql meta.interpolation.test
--                            ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--                                      ^ - meta.statement - meta.schema
--             ^^^^^^^ comment.block.sql
--                     ^^^^^^^ meta.database-name.sql

-- USE <placeholder>;
USE {{ t }};
-- <- meta.statement.use.sql
--^^ meta.statement.use.sql - meta.interpolation
--  ^^^^^^^ meta.statement.use.sql meta.interpolation.test
--         ^ - meta.statement
--  ^^^^^^^ meta.database-name.sql

-- USE <placeholder>; (comment before the name)
USE /* c */ {{ t }};
-- <- meta.statement.use.sql
--^^^^^^^^^^ meta.statement.use.sql - meta.interpolation
--          ^^^^^^^ meta.statement.use.sql meta.interpolation.test
--                 ^ - meta.statement
--  ^^^^^^^ comment.block.sql
--          ^^^^^^^ meta.database-name.sql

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

-- ALTER ROLE <placeholder> RENAME TO y;
ALTER ROLE {{ t }} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role - meta.interpolation
--    ^^^^^ meta.statement.alter.sql - meta.interpolation
--         ^^^^^^^ meta.statement.alter.sql meta.interpolation.test
--                ^ meta.statement.alter.sql - meta.interpolation
--                 ^^^^^^^^^^^^ - meta.statement - meta.role
--    ^^^^^^^^^^^^^ meta.role.sql
--         ^^^^^^^ meta.role-name.sql

-- ALTER ROLE <placeholder> RENAME TO y; (comment before the name)
ALTER ROLE /* c */ {{ t }} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role - meta.interpolation
--    ^^^^^^^^^^^^^ meta.statement.alter.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.alter.sql meta.interpolation.test
--                        ^ meta.statement.alter.sql - meta.interpolation
--                         ^^^^^^^^^^^^ - meta.statement - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^ meta.role.sql
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ meta.role-name.sql

-- ALTER SERVER AUDIT SPECIFICATION <placeholder> WITH ( STATE = OFF); (comments before names)
ALTER /* c */ SERVER /* c */ AUDIT /* c */ SPECIFICATION /* c */ {{ s }} WITH ( STATE = OFF );
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.interpolation
--                                                               ^^^^^^^ meta.statement.alter.sql meta.interpolation.test
--                                                                      ^ meta.statement.alter.sql - meta.clause.with - meta.interpolation
--                                                                       ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.clause.with.sql
--                                                                                           ^ - meta.statement - meta.clause.with
--                                                               ^^^^^^^ meta.audit.sql meta.other-name.sql
--                                                                       ^^^^ meta.audit.sql keyword.other.sql

-- CREATE WORKLOAD GROUP <placeholder> USING EXTERNAL <placeholder>; (comments before names)
CREATE /* c */ WORKLOAD /* c */ GROUP /* c */ {{ g }} /* c */ USING /* c */ EXTERNAL /* c */ {{ ep }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.interpolation
--                                            ^^^^^^^ meta.statement.create.sql meta.interpolation.test
--                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.interpolation
--                                                                                           ^^^^^^^^ meta.statement.create.sql meta.interpolation.test
--                                                                                                   ^ - meta.statement - meta.interpolation
--                                            ^^^^^^^ meta.workload-group.sql entity.name.struct.other.sql
--                                                    ^^ meta.workload-group.sql comment.block.sql punctuation.definition.comment.begin.sql
--                                                                                           ^^^^^^^^ meta.workload-group.sql meta.other-name.sql
--                                                                                                   ^ punctuation.terminator.statement.sql

-- DROP SERVER AUDIT SPECIFICATION <placeholder>; (comments before names)
DROP /* c */ SERVER /* c */ AUDIT /* c */ SPECIFICATION /* c */ {{ HIPAA_Audit_Specification }};
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql - meta.interpolation
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.interpolation.test
--                                                                                             ^ - meta.statement - meta.interpolation
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.audit.sql meta.other-name.sql
--                                                                                             ^ punctuation.terminator.statement.sql

-- ALTER PARTITION FUNCTION f () SPLIT RANGE (500); (template comment)
ALTER PARTITION FUNCTION f ({# c #}) SPLIT RANGE (500);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.group
--                         ^^^^^^^^^ meta.statement.alter.sql meta.group.sql
--                                  ^^^^^^^^^^^^^ meta.statement.alter.sql - meta.group
--                                               ^^^^^ meta.statement.alter.sql meta.group.sql
--                                                    ^ - meta.statement - meta.group
--                          ^^^^^^^ meta.partition-function.sql comment.block.test
--                                 ^ meta.partition-function.sql punctuation.section.group.end.sql

-- ALTER SERVER CONFIGURATION SET SUSPEND_FOR_SNAPSHOT_BACKUP = ON (GROUP = (a, b)); (template comment)
ALTER SERVER CONFIGURATION SET SUSPEND_FOR_SNAPSHOT_BACKUP = ON (GROUP = ({# c #} a, b));
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.group
--                                                              ^^^^^^^^^ meta.statement.alter.sql meta.group.sql
--                                                                       ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.group.sql meta.group.sql
--                                                                                     ^ meta.statement.alter.sql meta.group.sql
--                                                                                      ^ - meta.statement - meta.group
--                                                                        ^^^^^^^ meta.configuration.sql comment.block.test
--                                                                                ^ meta.configuration.sql meta.database-name.sql

-- ALTER TABLE t ADD CONNECTION (a TO b); (template comment)
ALTER TABLE t ADD CONNECTION ({# c #} a TO b);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                           ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                           ^ - meta.statement - meta.group - meta.table
--                            ^^^^^^^ comment.block.test
--                                    ^ meta.table-name.sql

-- ALTER TABLE t ENABLE TRIGGER ALL; (template comment)
ALTER TABLE t ENABLE TRIGGER {# c #} ALL;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                      ^ - meta.statement - meta.table
--                           ^^^^^^^ comment.block.test
--                                   ^^^ constant.language.sql

-- CREATE CONTRACT c (m SENT BY ANY); (template comment)
CREATE CONTRACT c ({# c #} m SENT BY ANY);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.group
--                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql
--                                       ^ - meta.statement - meta.group
--                 ^^^^^^^ meta.contract.sql comment.block.test
--                         ^ meta.contract.sql meta.other-name.sql

-- CREATE EVENT SESSION s ON SERVER ADD EVENT a.b (ACTION (c.d)); (template comment)
CREATE EVENT SESSION s ON SERVER ADD EVENT a.b (ACTION ({# c #} c.d));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.group
--                                             ^^^^^^^^ meta.statement.create.sql meta.group.sql
--                                                     ^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql meta.group.sql
--                                                                  ^ meta.statement.create.sql meta.group.sql
--                                                                   ^ - meta.statement - meta.group
--                                                      ^^^^^^^ meta.event-session.sql comment.block.test
--                                                              ^ meta.event-session.sql meta.other-name.sql

-- CREATE FULLTEXT INDEX ON t (a) KEY INDEX i ON (c, FILEGROUP g); (template comment)
CREATE FULLTEXT INDEX ON t (a) KEY INDEX i ON ({# c #} c, FILEGROUP g);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.group
--                         ^^^ meta.statement.create.sql meta.group.sql
--                            ^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.group
--                                            ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql
--                                                                    ^ - meta.statement - meta.group
--                                             ^^^^^^^ meta.index.sql comment.block.test
--                                                     ^ meta.index.sql meta.other-name.sql

-- CREATE SERVICE s ON QUEUE q (c, d); (template comment)
CREATE SERVICE s ON QUEUE q ({# c #} c, d);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.group
--                          ^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql
--                                        ^ - meta.statement - meta.group
--                           ^^^^^^^ meta.service.sql comment.block.test
--                                   ^ meta.service.sql meta.other-name.sql

-- DECLARE @a AS INT; (template comment)
DECLARE @a {# c #} AS INT;
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                       ^ - meta.statement
--         ^^^^^^^ comment.block.test
--                 ^^ keyword.operator.assignment.as.sql
--                    ^^^ storage.type.sql - meta.computed-column-definition

-- ENABLE TRIGGER a, b ON t; (template comment)
ENABLE TRIGGER {# c #} a, b ON t;
-- <- meta.statement.enable.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.enable.sql
--                              ^ - meta.statement
--             ^^^^^^^ comment.block.test
--                     ^ meta.other-name.sql

-- SELECT a FROM t WITH (INDEX = (i)); (template comment)
SELECT a FROM t WITH (INDEX = ({# c #} i));
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.clause.with
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--              ^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.group
--                   ^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql
--                            ^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.group.tsql
--                                       ^ meta.statement.select.sql meta.clause.with.sql meta.group.sql
--                                        ^ - meta.statement - meta.clause.with - meta.group
--                             ^^^^^^^ comment.block.test
--                                     ^ meta.index-name.sql

-- SELECT * FROM t WHERE MATCH(a-(b)->c); (template comment)
SELECT * FROM t WHERE MATCH(a-({# c #} b)->c);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                    ^^^^^ meta.statement.select.sql meta.function-call.sql - meta.group
--                         ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                           ^ - meta.statement - meta.function-call - meta.group
--                             ^^^^^^^ meta.graph.edge.sql comment.block.test
--                                     ^ meta.graph.edge.sql variable.other.graph.sql

-- SELECT * FROM t WHERE MATCH(SHORTEST_PATH((a<-(b)-)+c)); (template comment)
SELECT * FROM t WHERE MATCH(SHORTEST_PATH(({# c #} a<-(b)-)+c));
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                    ^^^^^ meta.statement.select.sql meta.function-call.sql - meta.group
--                         ^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                          ^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.function-call.sql
--                                       ^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.function-call.sql meta.group.sql
--                                        ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.function-call.sql meta.group.sql meta.group.sql
--                                                         ^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.function-call.sql meta.group.sql
--                                                            ^ meta.statement.select.sql meta.function-call.sql meta.group.sql
--                                                             ^ - meta.statement - meta.function-call - meta.group
--                                         ^^^^^^^ comment.block.test
--                                                 ^ variable.other.graph.sql

-- UPDATE t SET @a = 1, b = 2; (template comment)
UPDATE t SET {# c #} @a = 1, b = 2;
-- <- meta.statement.update.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                ^ - meta.statement
--           ^^^^^^^ comment.block.test
--                   ^^ variable.other.sql - meta.column-name
--                   ^ variable.other.sql punctuation.definition.variable.sql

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

-- ALTER VIEW <placeholder> AS SELECT 1; (words on several lines)
ALTER
VIEW
/* c */
-- <- meta.statement.alter.sql meta.view.sql
--^^^^^ meta.statement.alter.sql meta.view.sql
-- ^^^^ comment.block.sql
{{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql meta.interpolation.test - meta.statement.select
--^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--         ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                 ^ - meta.statement - meta.view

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

-- CREATE DATABASE <placeholder>; (words on several lines)
CREATE
DATABASE
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql meta.interpolation.test
--^^^^^ meta.statement.create.sql meta.schema.sql
--     ^ - meta.statement - meta.schema

-- ALTER DATABASE <placeholder> SET x = 1; (words on several lines)
ALTER
DATABASE
/* c */
-- <- meta.statement.alter.sql meta.schema.sql
--^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }} SET x = 1;
-- <- meta.statement.alter.sql meta.schema.sql meta.database-name.sql meta.interpolation.test
--^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--               ^ - meta.statement - meta.schema

-- USE <placeholder>; (words on several lines)
USE
/* c */
-- <- meta.statement.use.sql
--^^^^^ meta.statement.use.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.use.sql meta.database-name.sql meta.interpolation.test
--^^^^^ meta.statement.use.sql
--     ^ - meta.statement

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

-- ALTER ROLE <placeholder> RENAME TO y; (words on several lines)
ALTER
ROLE
/* c */
-- <- meta.statement.alter.sql meta.role.sql
--^^^^^ meta.statement.alter.sql meta.role.sql
-- ^^^^ comment.block.sql
{{ t }} RENAME TO y;
-- <- meta.statement.alter.sql meta.role.sql meta.role-name.sql meta.interpolation.test
--^^^^^^ meta.statement.alter.sql meta.role.sql
--      ^^^^^^^^^^^^ - meta.statement - meta.role

-- <like wildcard> with the only ] inside an interpolation
SELECT a FROM t WHERE b LIKE '[{{ a[0] }}' AND c = 1;
-- <- meta.statement.select.sql - meta.set.like
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.set.like - meta.interpolation - meta.string
--                           ^ meta.statement.select.sql meta.string.like.sql - meta.set.like - meta.interpolation
--                            ^ meta.statement.select.sql meta.string.like.sql meta.set.like.sql - meta.interpolation
--                             ^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.set.like.sql meta.interpolation.test
--                                       ^ meta.statement.select.sql meta.string.like.sql - meta.set - meta.interpolation
--                                        ^^^^^^^^^^ meta.statement.select.sql - meta.set - meta.interpolation - meta.string
--                                                  ^ - meta.statement
--                                                  ^ punctuation.terminator.statement.sql - meta.statement
--                            ^ string.quoted.single.sql keyword.control.set.begin.sql
--                             ^^ punctuation.section.interpolation.begin.test
--                                     ^^ punctuation.section.interpolation.end.test
--                                       ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^ keyword.operator.logical.sql
