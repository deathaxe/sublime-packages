-- SYNTAX TEST "Packages/SQL/AnsiSQL/tests/test_embed_sql_jinja.sublime-syntax"

-- output as table name
SELECT a FROM {{ t }};
-- <- meta.statement.select.sql - meta.braces
--^^^^^^^^^^^^ meta.statement.select.sql - meta.braces - meta.interpolation
--            ^^^^^^^ meta.statement.select.sql meta.interpolation.test - meta.braces
--                   ^ - meta.statement
--            ^^^^^^^ variable.name.table.sql

-- outputs in a qualified name
SELECT a FROM {{ s }}.{{ t }}_v2 WHERE 1;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--            ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                   ^ meta.statement.select.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                           ^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                      ^ - meta.statement
--            ^^^^^^^ variable.name.database.sql
--                    ^^^^^^^ variable.name.table.sql
--                           ^^^ variable.name.table.sql
--                               ^^^^^ keyword.other.sql

-- tags around a table name
SELECT a FROM {% if x %} t {% endif %};
-- <- meta.statement.select.sql - meta.tag
--^^^^^^^^^^^^ meta.statement.select.sql - meta.tag
--            ^^^^^^^^^^ meta.statement.select.sql meta.tag.test
--                      ^^^ meta.statement.select.sql - meta.tag
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.tag.test
--                                    ^ - meta.statement - meta.tag
--            ^^^^^^^^^^ - variable.name.table
--                       ^ variable.name.table.sql
--                         ^^^^^^^^^^^ - variable.name.table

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
--          ^^^^^^^ comment.block.test - variable.name.table
--                  ^^^^^^^ variable.name.table.sql

-- tag before the target of UPDATE
UPDATE {% if x %} {{ t }} SET a = 1;
-- <- meta.statement.update.sql - meta.tag
--^^^^^ meta.statement.update.sql - meta.tag - meta.interpolation
--     ^^^^^^^^^^ meta.statement.update.sql meta.tag.test - meta.interpolation
--               ^ meta.statement.update.sql - meta.tag - meta.interpolation
--                ^^^^^^^ meta.statement.update.sql meta.interpolation.test - meta.tag
--                       ^^^^^^^^^^ meta.statement.update.sql - meta.tag - meta.interpolation
--                                 ^ - meta.statement
--                ^^^^^^^ variable.name.table.sql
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
--           ^^^^^^^ entity.name.table.sql

-- output as value
SELECT {{ c }} FROM t;
-- <- meta.statement.select.sql
--^^^^^ meta.statement.select.sql - meta.interpolation
--     ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--            ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                   ^ - meta.statement
--     ^^^^^^^ - variable.name.column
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
--                                         ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                              ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                               ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test
--                                                      ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                                       ^^^^^^ meta.statement.select.sql - meta.function-call - meta.group - meta.interpolation
--                                                             ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                                    ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                                                           ^ - meta.statement
--          ^^^^^^^ variable.name.column.sql
--                 ^ punctuation.separator.sequence.sql
--                     ^^^^^^^ variable.name.column.sql
--                            ^ punctuation.separator.sequence.sql
--                                     ^ punctuation.accessor.dot.sql
--                                                      ^ punctuation.section.arguments.end.sql
--                                                             ^^^^^^^ variable.name.column.sql
--                                                                     ^^^^ keyword.other.sql

-- an output as the name of a field behind a group
SELECT (a).{{ b }} FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group - meta.interpolation
--^^^^^ meta.statement.select.sql - meta.group - meta.interpolation
--     ^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--        ^ meta.statement.select.sql - meta.group - meta.interpolation
--         ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                       ^ - meta.statement
--        ^ punctuation.accessor.dot.sql
--         ^^^^^^^ variable.name.column.sql
--                 ^^^^ keyword.other.sql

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
--            ^^^^^^^ variable.name.database.sql
--                   ^ punctuation.accessor.dot.sql
--                    ^^^^^^^ variable.name.table.sql
--                            ^^ keyword.operator.assignment.as.sql
--                               ^^^^^^^ variable.name.table.sql
--                                       ^^^^ keyword.other.sql
--                                            ^^^^^^^ variable.name.table.sql
--                                                    ^^ keyword.control.conditional.sql
--                                                                   ^^^^^ keyword.other.sql
--                                                                                        ^ punctuation.section.group.end.sql
--                                                                                                   ^^^^^^^ string.quoted.single.sql
--                                                                                                          ^ string.quoted.single.sql punctuation.definition.string.end.sql

-- a <with clause> with an output as <query name>
WITH {{ q }} AS (SELECT a FROM {{ ref('t') }}) SELECT a FROM q;
-- <- meta.statement.with.sql keyword.other.sql - meta.interpolation
--^^^ meta.statement.with.sql - meta.interpolation
--   ^^^^^^^ meta.statement.with.sql meta.interpolation.test
--          ^^^^ meta.statement.with.sql - meta.group - meta.interpolation
--              ^ meta.statement.with.sql meta.group.sql
--               ^^^^^^^^^^^^^^ meta.statement.with.sql meta.group.sql meta.statement.select.sql - meta.interpolation
--                             ^^^^^^^^^^^^^^ meta.statement.with.sql meta.group.sql meta.statement.select.sql meta.interpolation.test
--                                           ^ meta.statement.with.sql meta.group.sql - meta.interpolation
--                                            ^ meta.statement.with.sql - meta.group
--                                             ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.with
--                                                            ^ - meta.statement
--   ^^^^^^^ entity.name.cte-table.sql
--           ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^^^^^^^^^ variable.name.table.sql
--                                           ^ punctuation.section.group.end.sql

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

-- outputs as <column name>s, <length> and <data type>
CREATE TABLE {{ t }} ({{ a }} INT DEFAULT 1, {{ b }} CHAR(1) NOT NULL, c VARCHAR({{ n }}), d_{{ i }} {{ type }} NOT NULL);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                  ^ meta.statement.create.sql meta.table.sql - meta.interpolation - meta.group
--                   ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                           ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                  ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation - meta.parens
--                                                       ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql - meta.interpolation
--                                                          ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens - meta.interpolation
--                                                                              ^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql - meta.interpolation
--                                                                               ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql meta.interpolation.test
--                                                                                      ^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql - meta.interpolation
--                                                                                       ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.parens - meta.interpolation
--                                                                                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                                                  ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                                   ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                                                             ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                                                       ^ - meta.statement - meta.table - meta.group
--           ^^^^^^^ entity.name.table.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^^ entity.name.column.sql
--                            ^^^ storage.type.sql
--                                           ^^^^^^^ entity.name.column.sql
--                                                   ^^^^ storage.type.sql
--                                                                               ^^^^^^^ storage.type.sql
--                                                                                      ^ storage.type.sql punctuation.definition.parens.end.sql
--                                                                                           ^^^^^^^ entity.name.column.sql
--                                                                                                   ^^^^^^^^^^ support.type.sql
--                                                                                                              ^^^ keyword.operator.logical.sql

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
--          ^^^^^^^ variable.name.table.sql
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
--     ^^^^^^^ variable.name.table.sql
--             ^^^ keyword.other.verb.sql
--                   ^^^^^^^ variable.name.column.sql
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
--             ^^^^^^^ variable.name.database.sql
--                    ^ variable.name.database.sql punctuation.definition.identifier.end.sql
--                         ^^^^^^^ variable.name.table.sql
--                                ^ variable.name.table.sql punctuation.definition.identifier.end.sql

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
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.interpolation
--        ^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--               ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                         ^ - meta.statement
--        ^^^^^^^ variable.function.sql
--               ^ punctuation.section.arguments.begin.sql

-- a tag between routine name and arguments
CALL p {% if x %} ({{ y }});
-- <- meta.statement.call.sql keyword.other.verb.sql - meta.function-call
--^^^ meta.statement.call.sql - meta.function-call - meta.tag
--   ^^ meta.statement.call.sql meta.function-call.identifier.sql - meta.tag
--     ^^^^^^^^^^ meta.statement.call.sql meta.tag.test - meta.function-call - meta.group
--               ^ meta.statement.call.sql - meta.function-call - meta.group - meta.tag
--                ^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation - meta.tag
--                 ^^^^^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test - meta.tag
--                        ^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation - meta.tag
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
-- <- meta.statement.select.sql variable.name.table.sql meta.interpolation.test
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

-- outputs in <alter table statement>s
ALTER TABLE {{ t }} ADD COLUMN {{ a }} INTEGER;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                 ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                    ^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                            ^ - meta.statement - meta.table
--          ^^^^^^^ variable.name.table.sql
--                  ^^^ keyword.other.verb.sql
--                             ^^^^^^^ entity.name.column.sql
--                                     ^^^^^^^ storage.type.sql

-- ALTER TABLE t DROP COLUMN <placeholder>;
ALTER TABLE t DROP COLUMN {{ a }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                        ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                               ^ - meta.statement - meta.interpolation - meta.table
--                        ^^^^^^^ variable.name.column.sql
--                               ^ punctuation.terminator.statement.sql

-- outputs in strings of digits
SELECT X'{{ x }}', N'{{ y }}', U&'{{ z }}';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
--     ^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--       ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--              ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--               ^^ meta.statement.select.sql - meta.string
--                 ^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                          ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                           ^^ meta.statement.select.sql - meta.string
--                             ^^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                                       ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                        ^ - meta.statement - meta.string
--       ^^^^^^^ string.quoted.single.sql
--              ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^^^^^^ string.quoted.single.sql
--                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^^^^^ string.quoted.single.sql
--                                       ^ string.quoted.single.sql punctuation.definition.string.end.sql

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

-- output as <returns data type>
CREATE FUNCTION {{ f }} (/* c */ IN /* c */ {{ a }} INTEGER) RETURNS /* c */ {{ type }} LANGUAGE SQL RETURN 1;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.interpolation
--              ^^^^^^^ meta.statement.create.sql meta.function.identifier.sql meta.interpolation.test
--                     ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group - meta.interpolation
--                      ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                                          ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql meta.interpolation.test
--                                                 ^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                                                          ^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.function.return-value - meta.group
--                                                           ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql - meta.interpolation
--                                                                           ^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql meta.interpolation.test
--                                                                                     ^ meta.statement.create.sql meta.function.return-value.sql - meta.interpolation
--                                                                                      ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.function.return-value
--                                                                                                   ^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--                                                                                                           ^ - meta.statement - meta.function.body
--              ^^^^^^^ entity.name.function.sql
--                      ^ punctuation.section.group.begin.sql
--                                          ^^^^^^^ variable.parameter.sql
--                                                  ^^^^^^^ storage.type.sql
--                                                                           ^^^^^^^^^^ support.type.sql
--                                                                                      ^^^^^^^^ keyword.other.sql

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

-- outputs as <data type>s of a <data type list>
DROP FUNCTION f ({{ a }}, {{ b }}) CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--            ^ meta.statement.drop.sql meta.function.identifier.sql
--             ^ meta.statement.drop.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--              ^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--               ^^^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql meta.interpolation.test
--                      ^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                        ^^^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql meta.interpolation.test
--                               ^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                                ^^^^^^^^ meta.statement.drop.sql - meta.function - meta.group
--                                        ^ - meta.statement
--               ^^^^^^^ support.type.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^^^^^ support.type.sql
--                               ^ punctuation.section.group.end.sql

-- output as <data type> of a <JSON table regular column definition>
SELECT * FROM JSON_TABLE(d, '$' COLUMNS (/* c */ NESTED PATH '$' COLUMNS ({{ a }} {{ type }} PATH '$.a'))) AS j;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                      ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                          ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                             ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.string
--                                                           ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.string.sql
--                                                              ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.string
--                                                                       ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                        ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                                               ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                                ^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                                                          ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.group.sql - meta.interpolation - meta.string
--                                                                                                ^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.group.sql meta.string.sql
--                                                                                                     ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.group.sql - meta.string
--                                                                                                      ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                                                       ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                                                                        ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                                             ^ - meta.statement
--                                                                        ^^^^^^^ entity.name.column.sql
--                                                                                ^^^^^^^^^^ support.type.sql
--                                                                                           ^^^^ keyword.other.sql

-- outputs as variable, cursor and condition names
CREATE PROCEDURE p () BEGIN DECLARE {{ v }} INTEGER; DECLARE {{ c }} CURSOR FOR SELECT a FROM t; END;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters - meta.group
--                    ^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare
--                          ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql - meta.interpolation
--                                  ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.interpolation.test
--                                         ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql - meta.interpolation
--                                                 ^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare
--                                                   ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql - meta.interpolation
--                                                           ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.interpolation.test
--                                                                  ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql - meta.statement.select - meta.interpolation
--                                                                              ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.statement.select.sql
--                                                                                             ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare - meta.statement.select
--                                                                                                  ^ - meta.statement - meta.block - meta.function.body
--                                  ^^^^^^^ variable.other.sql
--                                          ^^^^^^^ storage.type.sql
--                                                           ^^^^^^^ entity.name.cursor.sql
--                                                                   ^^^^^^ keyword.other.noun.sql

-- CREATE PROCEDURE p () BEGIN DECLARE EXIT HANDLER FOR <placeholder> SET a = 1; SIGNAL <placeholder>; LEAVE <placeholder>; END; (comments before names)
CREATE PROCEDURE p () BEGIN DECLARE /* c */ EXIT HANDLER FOR /* c */ {{ c }} SET a = 1; SIGNAL /* c */ {{ c }}; LEAVE {{ l }}; END;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters - meta.group
--                    ^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql - meta.interpolation
--                                                                   ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.interpolation.test
--                                                                          ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql - meta.statement.set - meta.interpolation
--                                                                           ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.statement.set.sql
--                                                                                    ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare - meta.statement.set - meta.interpolation
--                                                                                                     ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.interpolation.test
--                                                                                                            ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.interpolation
--                                                                                                                    ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.interpolation.test
--                                                                                                                           ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.interpolation
--                                                                                                                                ^ - meta.statement - meta.block - meta.function.body
--                                                                   ^^^^^^^ variable.other.sql
--                                                                           ^^^ keyword.other.verb.sql
--                                                                                                     ^^^^^^^ variable.other.sql
--                                                                                                            ^ punctuation.terminator.statement.sql
--                                                                                                                    ^^^^^^^ variable.name.label.sql
--                                                                                                                           ^ punctuation.terminator.statement.sql

-- output as <sample method>
SELECT * FROM t TABLESAMPLE /* c */ {{ method }} (5);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                  ^^^^^^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                              ^ meta.statement.select.sql - meta.group - meta.interpolation
--                                               ^^^ meta.statement.select.sql meta.group.sql
--                                                  ^ - meta.statement - meta.group
--                                  ^^^^^^^^^^^^ constant.other.sql
--                                               ^ punctuation.section.group.begin.sql

-- output as graph <element variable>
SELECT * FROM GRAPH_TABLE (g MATCH (a) ONE ROW PER VERTEX (/* c */ {{ v }}) COLUMNS (a.id)) AS h;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                        ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex
--                                 ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql
--                                    ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex - meta.group meta.group
--                                                        ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                 ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                                        ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                         ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group meta.group
--                                                                                  ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                                        ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group meta.group
--                                                                                         ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                              ^ - meta.statement
--                                                                 ^^^^^^^ variable.other.graph.sql
--                                                                        ^ punctuation.section.group.end.sql

-- outputs as <descriptor name> and <indicator variable>
EXECUTE s INTO DESCRIPTOR /* c */ {{ d }} USING a INDICATOR /* c */ {{ b }};
-- <- meta.statement.execute.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql - meta.interpolation
--                                ^^^^^^^ meta.statement.execute.sql meta.interpolation.test
--                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql - meta.interpolation
--                                                                  ^^^^^^^ meta.statement.execute.sql meta.interpolation.test
--                                                                         ^ - meta.statement - meta.interpolation
--                                ^^^^^^^ variable.name.other.sql
--                                        ^^^^^ keyword.other.sql
--                                                                  ^^^^^^^ variable.name.other.sql
--                                                                         ^ punctuation.terminator.statement.sql

-- DROP VIEW <placeholder>;
DROP VIEW {{ t }};
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view - meta.interpolation
--   ^^^^^ meta.statement.drop.sql meta.view.sql - meta.interpolation
--        ^^^^^^^ meta.statement.drop.sql meta.view.sql meta.interpolation.test
--               ^ - meta.statement - meta.view
--        ^^^^^^^ variable.name.other.sql

-- DROP VIEW <placeholder>; (comment before the name)
DROP VIEW /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view - meta.interpolation
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql - meta.interpolation
--                ^^^^^^^ meta.statement.drop.sql meta.view.sql meta.interpolation.test
--                       ^ - meta.statement - meta.view
--        ^^^^^^^ comment.block.sql
--                ^^^^^^^ variable.name.other.sql

-- DROP TRIGGER <placeholder>;
DROP TRIGGER {{ t }};
-- <- meta.statement.drop.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger - meta.interpolation
--   ^^^^^^^^ meta.statement.drop.sql meta.trigger.sql - meta.interpolation
--           ^^^^^^^ meta.statement.drop.sql meta.trigger.sql meta.interpolation.test
--                  ^ - meta.statement - meta.trigger
--           ^^^^^^^ variable.name.other.sql

-- DROP TRIGGER <placeholder>; (comment before the name)
DROP TRIGGER /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger - meta.interpolation
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.drop.sql meta.trigger.sql meta.interpolation.test
--                          ^ - meta.statement - meta.trigger
--           ^^^^^^^ comment.block.sql
--                   ^^^^^^^ variable.name.other.sql

-- DROP TYPE <placeholder>;
DROP TYPE {{ t }};
-- <- meta.statement.drop.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type - meta.interpolation
--   ^^^^^ meta.statement.drop.sql meta.type.sql - meta.interpolation
--        ^^^^^^^ meta.statement.drop.sql meta.type.sql meta.interpolation.test
--               ^ - meta.statement - meta.type
--        ^^^^^^^ variable.name.other.sql

-- DROP TYPE <placeholder>; (comment before the name)
DROP TYPE /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type - meta.interpolation
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.type.sql - meta.interpolation
--                ^^^^^^^ meta.statement.drop.sql meta.type.sql meta.interpolation.test
--                       ^ - meta.statement - meta.type
--        ^^^^^^^ comment.block.sql
--                ^^^^^^^ variable.name.other.sql

-- DROP SEQUENCE <placeholder>;
DROP SEQUENCE {{ t }};
-- <- meta.statement.drop.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence - meta.interpolation
--   ^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql - meta.interpolation
--            ^^^^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--                   ^ - meta.statement - meta.sequence
--            ^^^^^^^ variable.name.other.sql

-- DROP SEQUENCE <placeholder>; (comment before the name)
DROP SEQUENCE /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence - meta.interpolation
--   ^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--                           ^ - meta.statement - meta.sequence
--            ^^^^^^^ comment.block.sql
--                    ^^^^^^^ variable.name.other.sql

-- CREATE SCHEMA <placeholder>;
CREATE SCHEMA {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--            ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                   ^ - meta.statement - meta.schema
--            ^^^^^^^ entity.name.database.sql

-- CREATE SCHEMA <placeholder>; (comment before the name)
CREATE SCHEMA /* c */ {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                           ^ - meta.statement - meta.schema
--            ^^^^^^^ comment.block.sql
--                    ^^^^^^^ entity.name.database.sql

-- CREATE INDEX <placeholder> ON t (a);
CREATE INDEX {{ t }} ON t (a);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index - meta.interpolation
--     ^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test - meta.group
--                  ^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--                        ^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                           ^ - meta.statement - meta.index - meta.group
--           ^^^^^^^ entity.name.index.sql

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
--                   ^^^^^^^ entity.name.index.sql

-- DROP INDEX <placeholder>;
DROP INDEX {{ t }};
-- <- meta.statement.drop.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index - meta.interpolation
--   ^^^^^^ meta.statement.drop.sql meta.index.sql - meta.interpolation
--         ^^^^^^^ meta.statement.drop.sql meta.index.sql meta.interpolation.test
--                ^ - meta.statement - meta.index
--         ^^^^^^^ variable.name.index.sql

-- DROP INDEX <placeholder>; (comment before the name)
DROP INDEX /* c */ {{ t }};
-- <- meta.statement.drop.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index - meta.interpolation
--   ^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.drop.sql meta.index.sql meta.interpolation.test
--                        ^ - meta.statement - meta.index
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ variable.name.index.sql

-- GRANT SELECT ON <placeholder> TO u;
GRANT SELECT ON {{ t }} TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--              ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                     ^^^^^ meta.statement.grant.sql - meta.interpolation
--                          ^ - meta.statement
--              ^^^^^^^ variable.name.table.sql

-- GRANT SELECT ON <placeholder> TO u; (comment before the name)
GRANT SELECT ON /* c */ {{ t }} TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                             ^^^^^ meta.statement.grant.sql - meta.interpolation
--                                  ^ - meta.statement
--              ^^^^^^^ comment.block.sql
--                      ^^^^^^^ variable.name.table.sql

-- GRANT SELECT ON t TO <placeholder>;
GRANT SELECT ON t TO {{ t }};
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                          ^ - meta.statement
--                   ^^^^^^^ variable.name.role.sql

-- GRANT SELECT ON t TO <placeholder>; (comment before the name)
GRANT SELECT ON t TO /* c */ {{ t }};
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.grant.sql meta.interpolation.test
--                                  ^ - meta.statement
--                   ^^^^^^^ comment.block.sql
--                           ^^^^^^^ variable.name.role.sql

-- SET ROLE <placeholder>;
SET ROLE {{ t }};
-- <- meta.statement.set.sql
--^^^^^^^ meta.statement.set.sql - meta.interpolation
--       ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--              ^ - meta.statement
--       ^^^^^^^ variable.name.role.sql

-- SET ROLE <placeholder>; (comment before the name)
SET ROLE /* c */ {{ t }};
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--               ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                      ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^^^^^ variable.name.role.sql

-- DESCRIBE <placeholder>;
DESCRIBE {{ t }};
-- <- meta.statement.describe.sql
--^^^^^^^ meta.statement.describe.sql - meta.interpolation
--       ^^^^^^^ meta.statement.describe.sql meta.interpolation.test
--              ^ - meta.statement
--       ^^^^^^^ variable.name.other.sql

-- DESCRIBE <placeholder>; (comment before the name)
DESCRIBE /* c */ {{ t }};
-- <- meta.statement.describe.sql
--^^^^^^^^^^^^^^^ meta.statement.describe.sql - meta.interpolation
--               ^^^^^^^ meta.statement.describe.sql meta.interpolation.test
--                      ^ - meta.statement
--       ^^^^^^^ comment.block.sql
--               ^^^^^^^ variable.name.other.sql

-- CALL <placeholder>(1);
CALL {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--   ^^^^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--          ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--             ^ - meta.statement - meta.function-call - meta.group
--   ^^^^^^^ variable.function.sql

-- CALL <placeholder>(1); (comment before the name)
CALL /* c */ {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^^^^^^^^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--           ^^^^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--                  ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                     ^ - meta.statement - meta.function-call - meta.group
--           ^^^^^^^ variable.function.sql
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
--                          ^^^^^^^ variable.name.table.sql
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
--                          ^^^^^^^ variable.name.table.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                           ^^^^^^^ variable.name.constraint.sql
--                                                                                   ^^^^^^^^ storage.modifier.sql

-- ALTER TABLE <placeholder> DROP COLUMN <placeholder> RESTRICT; (comments before names)
ALTER /* c */ TABLE /* c */ {{ t }} /* c */ DROP /* c */ COLUMN /* c */ {{ c }} RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^^^^^^^^^ meta.statement.alter.sql - meta.table
--            ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                      ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                             ^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                      ^ - meta.statement - meta.table
--                          ^^^^^^^ variable.name.table.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                      ^^^^^^^ variable.name.column.sql
--                                                                              ^^^^^^^^ keyword.other.sql

-- ALTER TABLE t ALTER <placeholder> SET NOT NULL; (comments before names)
ALTER TABLE t ALTER /* c */ {{ a }} SET NOT NULL;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                              ^ - meta.statement - meta.table
--                          ^^^^^^^ variable.name.column.sql
--                                  ^^^ keyword.other.verb.sql

-- CREATE TABLE <placeholder> (<placeholder> INTEGER NOT NULL CONSTRAINT <placeholder> UNIQUE); (comments before names)
CREATE /* c */ TABLE /* c */ {{ t }} ({{ a }} /* c */ INTEGER /* c */ NOT /* c */ NULL /* c */ CONSTRAINT /* c */ {{ u1 }} UNIQUE);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                  ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                                   ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                    ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                                                ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                                                                        ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                                                                ^ - meta.statement - meta.group - meta.table
--                           ^^^^^^^ entity.name.table.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^^^^ entity.name.column.sql
--                                            ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                                                                ^^^^^^^^ entity.name.constraint.sql
--                                                                                                                         ^^^^^^ keyword.other.sql

-- CREATE TABLE <placeholder> OF <placeholder> (<placeholder> WITH OPTIONS, CONSTRAINT <placeholder> CHECK (a > 0)); (comments before names)
CREATE /* c */ TABLE /* c */ {{ t }} /* c */ OF /* c */ {{ u }} ({{ a }} /* c */ WITH /* c */ OPTIONS, /* c */ CONSTRAINT /* c */ {{ c }} CHECK (a > 0));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                  ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                                                      ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                                             ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                                                              ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                               ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                                                                ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                                                                                       ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                                                                              ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                                                                                     ^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                                                                                      ^ - meta.statement - meta.group - meta.table
--                           ^^^^^^^ entity.name.table.sql
--                                   ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                      ^^^^^^^ support.type.sql
--                                                              ^ punctuation.section.group.begin.sql
--                                                               ^^^^^^^ variable.name.column.sql
--                                                                       ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                                                                                ^^^^^^^ entity.name.constraint.sql
--                                                                                                                                        ^^^^^ keyword.other.verb.sql

-- CREATE CAST (<placeholder> AS <placeholder>) WITH FUNCTION <placeholder> (<placeholder>) AS ASSIGNMENT; (comments before names)
CREATE CAST (/* c */ {{ t1 }} AS /* c */ {{ t2 }}) WITH FUNCTION /* c */ {{ f }} (/* c */ {{ t1 }}) AS ASSIGNMENT;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.cast - meta.group
--^^^^^ meta.statement.create.sql - meta.cast - meta.group
--     ^^^^^ meta.statement.create.sql meta.cast.sql - meta.group
--          ^^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.group.sql - meta.interpolation
--                   ^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.group.sql meta.interpolation.test
--                           ^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.group.sql - meta.interpolation
--                                       ^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.group.sql meta.interpolation.test
--                                               ^ meta.statement.create.sql meta.cast.sql meta.group.sql - meta.interpolation
--                                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql - meta.group - meta.interpolation
--                                                                       ^^^^^^^ meta.statement.create.sql meta.cast.sql meta.interpolation.test
--                                                                              ^ meta.statement.create.sql meta.cast.sql - meta.interpolation - meta.group
--                                                                               ^^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.group.sql - meta.interpolation
--                                                                                        ^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.group.sql meta.interpolation.test
--                                                                                                ^ meta.statement.create.sql meta.cast.sql meta.group.sql - meta.interpolation
--                                                                                                 ^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql - meta.group
--                                                                                                               ^ - meta.statement - meta.cast
--                   ^^^^^^^^ support.type.sql
--                            ^^ keyword.operator.assignment.as.sql
--                                       ^^^^^^^^ support.type.sql
--                                               ^ punctuation.section.group.end.sql
--                                                                       ^^^^^^^ variable.name.procedure.sql
--                                                                               ^ punctuation.section.group.begin.sql
--                                                                                        ^^^^^^^^ support.type.sql
--                                                                                                ^ punctuation.section.group.end.sql

-- CREATE FUNCTION f () RETURNS TABLE ( <placeholder> INT) RETURN TABLE ( SELECT 1); (comments before names)
CREATE FUNCTION f ( ) RETURNS TABLE ( /* c */ {{ a }} INT ) RETURN TABLE ( SELECT 1 ) ;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                ^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                   ^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.function.return-value - meta.group
--                    ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql - meta.group
--                                  ^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql meta.group.sql - meta.interpolation
--                                            ^^^^^^^ meta.statement.create.sql meta.function.return-value.sql meta.group.sql meta.interpolation.test
--                                                   ^^^^^^ meta.statement.create.sql meta.function.return-value.sql meta.group.sql - meta.interpolation
--                                                         ^ meta.statement.create.sql meta.function.return-value.sql - meta.function.body - meta.group
--                                                          ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql - meta.function.return-value - meta.group
--                                                                       ^^ meta.statement.create.sql meta.function.body.sql meta.group.sql - meta.statement.select
--                                                                         ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.group.sql meta.statement.select.sql
--                                                                                  ^ meta.statement.create.sql meta.function.body.sql meta.group.sql - meta.statement.select
--                                                                                   ^ meta.statement.create.sql meta.function.body.sql - meta.group
--                                                                                    ^ - meta.statement - meta.function.body
--                                            ^^^^^^^ entity.name.column.sql
--                                                    ^^^ storage.type.sql

-- CREATE PROCEDURE p () LANGUAGE <placeholder> EXTERNAL NAME p_impl; (comments before names)
CREATE PROCEDURE p ( ) LANGUAGE /* c */ {{ C }} EXTERNAL NAME p_impl ;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                    ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group - meta.interpolation
--                                      ^^^^^^^ meta.statement.create.sql meta.function.sql meta.interpolation.test
--                                             ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.interpolation
--                                                                   ^ - meta.statement - meta.function
--                                      ^^^^^^^ constant.other.sql
--                                              ^^^^^^^^ keyword.other.sql

-- CREATE PROCEDURE p (OUT <placeholder> INTEGER) SET a = 1; (comments before names)
CREATE PROCEDURE p (OUT /* c */ {{ a }} INTEGER) SET a = 1;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql meta.interpolation.test
--                                     ^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                                              ^ meta.statement.create.sql meta.function.sql - meta.statement.set - meta.function.body - meta.function.parameters - meta.group
--                                               ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.set.sql
--                                                        ^ - meta.statement - meta.function.body
--                              ^^^^^^^ variable.parameter.sql
--                                      ^^^^^^^ storage.type.sql

-- CREATE PROPERTY GRAPH <placeholder> VERTEX TABLES (<placeholder> KEY LABEL <placeholder>); (comments before names)
CREATE PROPERTY GRAPH /* c */ {{ g }} VERTEX TABLES (/* c */ {{ a }} KEY LABEL /* c */ {{ l }});
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.graph - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.graph - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql - meta.interpolation
--                            ^^^^^^^ meta.statement.create.sql meta.graph.sql meta.interpolation.test
--                                   ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql - meta.interpolation - meta.group
--                                                  ^^^^^^^^^ meta.statement.create.sql meta.graph.sql meta.group.sql - meta.interpolation
--                                                           ^^^^^^^ meta.statement.create.sql meta.graph.sql meta.group.sql meta.interpolation.test
--                                                                  ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql meta.group.sql - meta.interpolation
--                                                                                     ^^^^^^^ meta.statement.create.sql meta.graph.sql meta.group.sql meta.interpolation.test
--                                                                                            ^ meta.statement.create.sql meta.graph.sql meta.group.sql - meta.interpolation
--                                                                                             ^ - meta.statement - meta.graph - meta.group
--                            ^^^^^^^ entity.name.other.sql
--                                    ^^^^^^ keyword.other.noun.sql
--                                                           ^^^^^^^ variable.name.table.sql
--                                                                   ^^^ keyword.other.sql
--                                                                                     ^^^^^^^ entity.name.label.sql
--                                                                                            ^ punctuation.section.group.end.sql

-- CREATE PROPERTY GRAPH g EDGE TABLES (e SOURCE KEY REFERENCES a DESTINATION <placeholder>); (comments before names)
CREATE PROPERTY GRAPH g EDGE TABLES (e SOURCE KEY REFERENCES a DESTINATION /* c */ {{ b }});
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.graph - meta.group
--^^^^^ meta.statement.create.sql - meta.graph - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql - meta.group
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql meta.group.sql - meta.interpolation
--                                                                                 ^^^^^^^ meta.statement.create.sql meta.graph.sql meta.group.sql meta.interpolation.test
--                                                                                        ^ meta.statement.create.sql meta.graph.sql meta.group.sql - meta.interpolation
--                                                                                         ^ - meta.statement - meta.graph - meta.group
--                                                                                 ^^^^^^^ variable.name.table.sql
--                                                                                        ^ punctuation.section.group.end.sql

-- CREATE TABLE t (s DATE, e DATE, PERIOD FOR <placeholder> (s, e)); (comments before names)
CREATE TABLE t (s DATE, e DATE, PERIOD FOR /* c */ {{ p }} (s, e));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                 ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                        ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                         ^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                               ^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                ^ - meta.statement - meta.group - meta.table
--                                                 ^^^^^^^ entity.name.period.sql
--                                                         ^ punctuation.section.group.begin.sql

-- CREATE TABLE t OF u (<placeholder> WITH OPTIONS, CONSTRAINT c CHECK (a > 0)); (comments before names)
CREATE TABLE t OF u (/* c */ {{ a }} WITH OPTIONS, CONSTRAINT c CHECK (a > 0));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                  ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                    ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                           ^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                            ^ - meta.statement - meta.group - meta.table
--                           ^^^^^^^ variable.name.column.sql
--                                   ^^^^ keyword.other.sql

-- CREATE TRANSLATION t FOR a TO b FROM <placeholder>; (comments before names)
CREATE TRANSLATION t FOR a TO b FROM /* c */ {{ f }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.translation - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.translation - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.translation.sql - meta.interpolation
--                                           ^^^^^^^ meta.statement.create.sql meta.translation.sql meta.interpolation.test
--                                                  ^ - meta.statement - meta.translation - meta.interpolation
--                                           ^^^^^^^ variable.name.other.sql
--                                                  ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER tr BEFORE DELETE ON t REFERENCING OLD <placeholder> FOR EACH ROW WHEN (o.a > 0) SET o.a = 0; (comments before names)
CREATE TRIGGER tr BEFORE DELETE ON t REFERENCING OLD /* c */ {{ o }} FOR EACH ROW WHEN (o.a > 0) SET o.a = 0;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.trigger - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.trigger - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.interpolation
--                                                           ^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.interpolation.test
--                                                                  ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.interpolation - meta.group
--                                                                                     ^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.group.sql
--                                                                                              ^ meta.statement.create.sql meta.trigger.sql - meta.group - meta.statement.set
--                                                                                               ^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.set.sql
--                                                                                                          ^ - meta.statement - meta.trigger
--                                                           ^^^^^^^ variable.other.sql
--                                                                   ^^^ keyword.other.sql

-- DEALLOCATE PREPARE <placeholder>; (comments before names)
DEALLOCATE PREPARE /* c */ {{ s }} ;
-- <- meta.statement.deallocate.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.deallocate.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.deallocate.sql meta.interpolation.test
--                                ^ meta.statement.deallocate.sql - meta.interpolation
--                                 ^ - meta.statement
--                         ^^^^^^^ variable.name.other.sql
--                                 ^ punctuation.terminator.statement.sql

-- DECLARE LOCAL TEMPORARY TABLE <placeholder> ( <placeholder> INTEGER) ON COMMIT PRESERVE ROWS; (comments before names)
DECLARE /* c */ LOCAL /* c */ TEMPORARY /* c */ TABLE /* c */ {{ tmp }} ( /* c */ {{ a }} INTEGER ) ON COMMIT PRESERVE ROWS ;
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.table
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.table
--                                              ^^^^^^^^^^^^^^ meta.statement.declare.sql meta.table.sql - meta.interpolation
--                                                            ^^^^^^^^^ meta.statement.declare.sql meta.table.sql meta.interpolation.test
--                                                                     ^ meta.statement.declare.sql meta.table.sql - meta.group - meta.interpolation
--                                                                      ^^^^^^^^^^ meta.statement.declare.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                ^^^^^^^ meta.statement.declare.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                                       ^^^^^^^^^^ meta.statement.declare.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.table.sql - meta.group
--                                                                                                                          ^ - meta.statement - meta.table
--                                                            ^^^^^^^^^ entity.name.table.sql
--                                                                      ^ punctuation.section.group.begin.sql
--                                                                                ^^^^^^^ entity.name.column.sql
--                                                                                        ^^^^^^^ storage.type.sql

-- DECLARE <placeholder> ASENSITIVE CURSOR FOR SELECT a FROM <placeholder>; (comments before names)
DECLARE /* c */ {{ c }} /* c */ ASENSITIVE /* c */ CURSOR /* c */ FOR /* c */ SELECT /* c */ a /* c */ FROM /* c */ {{ t }};
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.interpolation
--^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.interpolation
--              ^^^^^^^ meta.statement.declare.sql meta.interpolation.test
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select - meta.interpolation
--                                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql - meta.interpolation
--                                                                                                                  ^^^^^^^ meta.statement.declare.sql meta.statement.select.sql meta.interpolation.test
--                                                                                                                         ^ - meta.statement - meta.interpolation
--              ^^^^^^^ variable.other.sql
--                      ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                                                                  ^^^^^^^ variable.name.table.sql
--                                                                                                                         ^ punctuation.terminator.statement.sql

-- DISCONNECT <placeholder>; (comments before names)
DISCONNECT /* c */ {{ c1 }} ;
-- <- meta.statement.disconnect.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^ meta.statement.disconnect.sql - meta.interpolation
--                 ^^^^^^^^ meta.statement.disconnect.sql meta.interpolation.test
--                         ^ meta.statement.disconnect.sql - meta.interpolation
--                          ^ - meta.statement
--                 ^^^^^^^^ variable.name.other.sql
--                          ^ punctuation.terminator.statement.sql

-- DROP TRANSFORMS <placeholder> FOR t1 RESTRICT; (comments before names)
DROP TRANSFORMS /* c */ {{ g }} FOR t1 RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.transform - meta.interpolation
--^^^ meta.statement.drop.sql - meta.transform - meta.interpolation
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.transform.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.drop.sql meta.transform.sql meta.interpolation.test
--                             ^^^^^^^^ meta.statement.drop.sql meta.transform.sql - meta.interpolation
--                                     ^^^^^^^^ meta.statement.drop.sql - meta.transform - meta.interpolation
--                                             ^ - meta.statement
--                      ^^^^^^^ variable.name.group.sql
--                              ^^^ keyword.other.sql

-- EXECUTE <placeholder> USING CURRENT_TRANSFORM_GROUP_FOR_TYPE <placeholder>.b, c; (comments before names)
EXECUTE /* c */ {{ s }} USING CURRENT_TRANSFORM_GROUP_FOR_TYPE /* c */ {{ a }}.b, c;
-- <- meta.statement.execute.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^ meta.statement.execute.sql - meta.interpolation
--              ^^^^^^^ meta.statement.execute.sql meta.interpolation.test
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql - meta.interpolation
--                                                                     ^^^^^^^ meta.statement.execute.sql meta.interpolation.test
--                                                                            ^^^^^ meta.statement.execute.sql - meta.interpolation
--                                                                                 ^ - meta.statement
--              ^^^^^^^ variable.name.other.sql
--                      ^^^^^ keyword.other.sql
--                                                                     ^^^^^^^ variable.name.database.sql
--                                                                            ^ punctuation.accessor.dot.sql

-- FETCH FROM <placeholder> INTO <placeholder>; (comments before names)
FETCH /* c */ FROM /* c */ {{ c }} /* c */ INTO /* c */ {{ v }};
-- <- meta.statement.cursor.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.cursor.sql meta.interpolation.test
--                                ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql - meta.interpolation
--                                                      ^^^^^^^ meta.statement.cursor.sql meta.interpolation.test
--                                                             ^ - meta.statement - meta.interpolation
--                         ^^^^^^^ variable.name.cursor.sql
--                                 ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                      ^^^^^^^ variable.other.sql
--                                                             ^ punctuation.terminator.statement.sql

-- FETCH <placeholder> INTO <placeholder>; (comments before names)
FETCH /* c */ {{ c }} INTO /* c */ {{ v }};
-- <- meta.statement.cursor.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^ meta.statement.cursor.sql - meta.interpolation
--            ^^^^^^^ meta.statement.cursor.sql meta.interpolation.test
--                   ^^^^^^^^^^^^^^ meta.statement.cursor.sql - meta.interpolation
--                                 ^^^^^^^ meta.statement.cursor.sql meta.interpolation.test
--                                        ^ - meta.statement - meta.interpolation
--            ^^^^^^^ variable.name.cursor.sql
--                    ^^^^ keyword.other.sql
--                                 ^^^^^^^ variable.other.sql
--                                        ^ punctuation.terminator.statement.sql

-- GET DESCRIPTOR <placeholder> VALUE 1 <placeholder> = TYPE; (comments before names)
GET DESCRIPTOR /* c */ {{ d }} VALUE 1 /* c */ {{ t }} = TYPE;
-- <- meta.statement.get.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.get.sql - meta.interpolation
--                     ^^^^^^^ meta.statement.get.sql meta.interpolation.test
--                            ^^^^^^^^^^^^^^^^^ meta.statement.get.sql - meta.interpolation
--                                             ^^^^^^^ meta.statement.get.sql meta.interpolation.test
--                                                    ^^^^^^^ meta.statement.get.sql - meta.interpolation
--                                                           ^ - meta.statement
--                     ^^^^^^^ variable.name.other.sql
--                             ^^^^^ keyword.other.noun.sql
--                                             ^^^^^^^ variable.other.sql
--                                                     ^ keyword.operator.assignment.sql

-- GET DIAGNOSTICS :<placeholder> = ALL STATEMENT; (comments before names)
GET DIAGNOSTICS :/* c */ {{ a }} = ALL STATEMENT ;
-- <- meta.statement.get.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.get.sql - meta.interpolation
--                       ^^^^^^^ meta.statement.get.sql meta.interpolation.test
--                              ^^^^^^^^^^^^^^^^^ meta.statement.get.sql - meta.interpolation
--                                               ^ - meta.statement
--                       ^^^^^^^ variable.other.sql
--                               ^ keyword.operator.assignment.sql

-- MERGE INTO <placeholder> USING <placeholder> ON a = b WHEN NOT MATCHED BY; (comments before names)
MERGE /* c */ INTO /* c */ {{ t }} /* c */ USING /* c */ {{ s }} ON a = b WHEN NOT MATCHED BY;
-- <- meta.statement.merge.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.merge.sql meta.interpolation.test
--                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--                                                       ^^^^^^^ meta.statement.merge.sql meta.interpolation.test
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--                                                                                           ^ - meta.statement
--                         ^^^^^^^ variable.name.table.sql
--                                 ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                       ^^^^^^^ variable.name.table.sql
--                                                               ^^ keyword.control.conditional.sql

-- RELEASE SAVEPOINT <placeholder>; (comments before names)
RELEASE /* c */ SAVEPOINT /* c */ {{ sp1 }};
-- <- meta.statement.release.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.release.sql - meta.interpolation
--                                ^^^^^^^^^ meta.statement.release.sql meta.interpolation.test
--                                         ^ - meta.statement - meta.interpolation
--                                ^^^^^^^^^ variable.name.savepoint.sql
--                                         ^ punctuation.terminator.statement.sql

-- SELECT * FROM JSON_TABLE(j, '$' AS p COLUMNS (<placeholder> INT) PLAN (<placeholder>, JOIN)) AS jt; (comments before names)
SELECT * /* c */ FROM /* c */ JSON_TABLE(j, '$' /* c */ AS /* c */ p /* c */ COLUMNS ({{ a }} /* c */ INT) /* c */ PLAN ({{ p }}, JOIN)) AS jt;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                            ^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                      ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                          ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                                                                   ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                                    ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                                                           ^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                                                        ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                                                                                      ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                                                                       ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                                                                                              ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                                                                                     ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                                                                                                      ^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                                                                            ^ - meta.statement
--                                                                                    ^^^^^^^ entity.name.column.sql
--                                                                                            ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                                                                       ^^^^^^^ variable.name.other.sql
--                                                                                                                              ^ punctuation.separator.sequence.sql

-- SELECT * FROM GRAPH_TABLE (g MATCH (<placeholder> IS "Person") COLUMNS (a.id)); (comments before names)
SELECT * FROM GRAPH_TABLE (g MATCH (/* c */ {{ a }} IS "Person") COLUMNS (a.id));
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                        ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex - meta.interpolation
--                                 ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql - meta.interpolation
--                                          ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql meta.interpolation.test
--                                                 ^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql - meta.interpolation
--                                                              ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex - meta.group meta.group - meta.interpolation
--                                                                       ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                             ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group meta.group
--                                                                              ^ - meta.statement - meta.function-call - meta.group
--                                          ^^^^^^^ variable.other.graph.sql
--                                                  ^^ keyword.operator.comparison.sql

-- SELECT * FROM GRAPH_TABLE (g MATCH ALL SHORTEST (a)-[<placeholder>]->+(b) COLUMNS (a.id)) AS gt; (comments before names)
SELECT * FROM GRAPH_TABLE (g MATCH ALL SHORTEST (a)-[/* c */ {{ e }}]->+(b) COLUMNS (a.id)) AS gt;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                        ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex - meta.interpolation
--                                              ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql - meta.graph.edge - meta.interpolation
--                                                 ^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.edge.sql - meta.interpolation - meta.graph.vertex
--                                                           ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.edge.sql meta.interpolation.test
--                                                                  ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.edge.sql - meta.interpolation
--                                                                     ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.edge - meta.graph.vertex - meta.interpolation
--                                                                      ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql - meta.interpolation
--                                                                         ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex - meta.group meta.group - meta.interpolation
--                                                                                  ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                                        ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group meta.group
--                                                                                         ^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                               ^ - meta.statement
--                                                           ^^^^^^^ variable.other.graph.sql
--                                                                  ^ punctuation.section.brackets.end.sql

-- SELECT * FROM (<placeholder> JOIN <placeholder> ON 1); (comments before names)
SELECT * FROM (/* c */ {{ t }} JOIN /* c */ {{ u }} ON 1);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--            ^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                     ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                            ^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                          ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                                 ^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                       ^ - meta.statement - meta.group
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ punctuation.section.group.begin.sql
--             ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                ^ comment.block.sql
--                  ^^ comment.block.sql punctuation.definition.comment.end.sql
--                     ^^ variable.name.table.sql punctuation.section.interpolation.begin.test
--                        ^ variable.name.table.sql
--                          ^^ variable.name.table.sql punctuation.section.interpolation.end.test
--                             ^^^^ keyword.other.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                     ^ comment.block.sql
--                                       ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                          ^^ variable.name.table.sql punctuation.section.interpolation.begin.test
--                                             ^ variable.name.table.sql
--                                               ^^ variable.name.table.sql punctuation.section.interpolation.end.test
--                                                  ^^ keyword.control.conditional.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM t MATCH_RECOGNIZE (PATTERN (<placeholder>) SUBSET where = (a) DEFINE where AS b > 1); (comments before names)
SELECT * FROM t MATCH_RECOGNIZE (PATTERN (/* c */ {{ a }}) SUBSET where = (a) DEFINE where AS b > 1);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group.match-recognize
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group.match-recognize
--                              ^^^^^^^^^ meta.statement.select.sql meta.group.match-recognize.sql - meta.group.row-pattern
--                                       ^^^^^^^^^ meta.statement.select.sql meta.group.match-recognize.sql meta.group.row-pattern.sql - meta.interpolation
--                                                ^^^^^^^ meta.statement.select.sql meta.group.match-recognize.sql meta.group.row-pattern.sql meta.interpolation.test
--                                                       ^ meta.statement.select.sql meta.group.match-recognize.sql meta.group.row-pattern.sql - meta.interpolation
--                                                        ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.match-recognize.sql - meta.group.row-pattern
--                                                                        ^^^ meta.statement.select.sql meta.group.match-recognize.sql meta.group.sql
--                                                                           ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.match-recognize.sql
--                                                                                                  ^ - meta.statement - meta.group.match-recognize
--                                                ^^^^^^^ variable.other.pattern.sql
--                                                       ^ punctuation.section.group.end.sql

-- SELECT * FROM t WHERE p IS OF ( ONLY s.person , emp) AND p IS NOT OF ( <placeholder>); (comments before names)
SELECT * FROM t WHERE p IS OF ( ONLY s.person , emp ) AND p IS NOT OF ( /* c */ {{ person }} ) ;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                            ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                   ^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                    ^^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                                              ^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                                                                          ^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                                                            ^ meta.statement.select.sql - meta.group
--                                                                                             ^ - meta.statement
--                                                                              ^^^^^^^^^^^^ support.type.sql
--                                                                                           ^ punctuation.section.group.end.sql

-- SELECT SUM(x) OVER (w1 ORDER BY b) FROM t WINDOW <placeholder> AS (PARTITION BY a); (comments before names)
SELECT SUM(x) OVER (w1 ORDER BY b) FROM t WINDOW /* c */ {{ w1 }} AS (PARTITION BY a);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--           ^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                 ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.interpolation
--                                                       ^^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                               ^^^^ meta.statement.select.sql - meta.group - meta.interpolation
--                                                                   ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                   ^ - meta.statement - meta.group
--                                                       ^^^^^^^^ entity.name.window.sql
--                                                                ^^ keyword.operator.assignment.as.sql

-- SET (<placeholder>, JOIN) = (1, 2);
SET ({{ a }}, JOIN) = (1, 2);
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.group
--^^ meta.statement.set.sql - meta.group
--  ^ meta.statement.set.sql meta.group.sql - meta.interpolation
--   ^^^^^^^ meta.statement.set.sql meta.group.sql meta.interpolation.test
--          ^^^^^^^ meta.statement.set.sql meta.group.sql - meta.interpolation
--                 ^^^ meta.statement.set.sql - meta.group
--                    ^^^^^^ meta.statement.set.sql meta.group.sql
--                          ^ - meta.statement - meta.group
--   ^^^^^^^ variable.other.sql
--          ^ punctuation.separator.sequence.sql

-- SET CONSTRAINTS <placeholder>, JOIN DEFERRED; (comments before names)
SET /* c */ CONSTRAINTS /* c */ {{ c }}, JOIN DEFERRED;
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                                     ^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--                                                    ^ - meta.statement
--                              ^^^^^^^ variable.name.constraint.sql
--                                     ^ punctuation.separator.sequence.sql

-- TRUNCATE TABLE <placeholder>; (comments before names)
TRUNCATE /* c */ TABLE /* c */ {{ t }};
-- <- meta.statement.truncate.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.truncate.sql meta.interpolation.test
--                                    ^ - meta.statement - meta.interpolation
--                             ^^^^^^^ variable.name.table.sql
--                                    ^ punctuation.terminator.statement.sql

-- UPDATE t SET <placeholder> = 1; (comments before names)
UPDATE t SET /* c */ {{ a }} = 1;
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.update.sql meta.interpolation.test
--                          ^^^^ meta.statement.update.sql - meta.interpolation
--                              ^ - meta.statement
--                   ^^^^^^^ variable.name.column.sql
--                           ^ keyword.operator.assignment.sql

-- WITH <placeholder>; (comments before names)
WITH /* c */ {{ c }};
-- <- meta.statement.with.sql keyword.other.sql - meta.interpolation
--^^^^^^^^^^^ meta.statement.with.sql - meta.interpolation
--           ^^^^^^^ meta.statement.with.sql meta.interpolation.test
--                  ^ - meta.statement - meta.interpolation
--           ^^^^^^^ entity.name.cte-table.sql
--                  ^ punctuation.terminator.statement.sql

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
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.graph - meta.group
--^^^^^ meta.statement.create.sql - meta.graph - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql - meta.group
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql meta.group.sql
--                                                                                   ^ - meta.statement - meta.graph - meta.group
--                                            ^^^^^^^ comment.block.test
--                                                    ^^^ keyword.other.sql

-- CREATE TRIGGER tr AFTER DELETE ON t REFERENCING OLD TABLE o FOR EACH STATEMENT DELETE FROM u; (template comment)
CREATE TRIGGER tr AFTER DELETE ON t REFERENCING OLD {# c #} TABLE o FOR EACH STATEMENT DELETE FROM u;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.trigger - meta.statement.delete
--^^^^^ meta.statement.create.sql - meta.trigger - meta.statement.delete
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.delete
--                                                                                     ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                                                  ^ - meta.statement - meta.trigger
--                                                  ^^^^^^^ comment.block.test
--                                                          ^^^^^ keyword.other.noun.sql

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
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                        ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex
--                                 ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql - meta.graph.edge
--                                    ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.edge.sql - meta.graph.vertex
--                                                  ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql - meta.graph.edge
--                                                     ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex - meta.group meta.group
--                                                              ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                    ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group meta.group
--                                                                     ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                          ^ - meta.statement
--                                      ^^^^^^^ comment.block.test
--                                              ^ variable.other.graph.sql

-- SELECT * FROM GRAPH_TABLE (g MATCH (a IS b) COLUMNS (a.id)) AS h; (template comment)
SELECT * FROM GRAPH_TABLE (g MATCH ({# c #} a IS b) COLUMNS (a.id)) AS h;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                        ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex
--                                 ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql
--                                                 ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex - meta.group meta.group
--                                                          ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group meta.group
--                                                                 ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                      ^ - meta.statement
--                                  ^^^^^^^ comment.block.test
--                                          ^ variable.other.graph.sql

-- SELECT * FROM GRAPH_TABLE (g MATCH ANY 2 (a)-[e]->{2}(b) ONE ROW PER STEP (a, e, b) COLUMNS (a.id)) AS h; (template comment)
SELECT * FROM GRAPH_TABLE (g MATCH ANY 2 (a)-[e]->{2}(b) ONE ROW PER STEP ({# c #} a, e, b) COLUMNS (a.id)) AS h;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                        ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex
--                                       ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql - meta.graph.edge
--                                          ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.edge.sql - meta.graph.vertex
--                                                ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.edge - meta.graph.vertex
--                                                   ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.vertex.sql
--                                                      ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.vertex - meta.group meta.group
--                                                                        ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                                         ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group meta.group
--                                                                                                  ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                                                        ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.group meta.group
--                                                                                                         ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                                              ^ - meta.statement
--                                                                         ^^^^^^^ comment.block.test
--                                                                                 ^ variable.other.graph.sql

-- SELECT * FROM JSON_TABLE(d, '$' COLUMNS (NESTED PATH '$.a' COLUMNS (a INT))) AS j; (template comment)
SELECT * FROM JSON_TABLE(d, '$' COLUMNS ({# c #} NESTED PATH '$.a' COLUMNS (a INT))) AS j;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                      ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                          ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                             ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.string
--                                                           ^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.string.sql
--                                                                ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.string
--                                                                         ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.group.sql
--                                                                                ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                                 ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                                                  ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                       ^ - meta.statement
--                                       ^^^^^^^ comment.block.test
--                                               ^^^^^^ keyword.other.sql

-- SELECT * FROM JSON_TABLE(d, '$' AS p COLUMNS (a INT) PLAN (p, q)) AS j; (template comment)
SELECT * FROM JSON_TABLE(d, '$' AS p COLUMNS (a INT) PLAN ({# c #} p, q)) AS j;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                      ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                          ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                             ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                           ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                  ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                        ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                                                                      ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                                       ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                            ^ - meta.statement
--                                                         ^^^^^^^ comment.block.test
--                                                                 ^ variable.name.other.sql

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
-- <- meta.statement.drop.sql meta.view.sql variable.name.other.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.view.sql meta.interpolation.test
--     ^ - meta.statement - meta.view - meta.interpolation

-- DROP TRIGGER <placeholder>; (words on several lines)
DROP
TRIGGER
/* c */
-- <- meta.statement.drop.sql meta.trigger.sql
--^^^^^ meta.statement.drop.sql meta.trigger.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.trigger.sql variable.name.other.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.trigger.sql meta.interpolation.test
--     ^ - meta.statement - meta.trigger - meta.interpolation

-- DROP TYPE <placeholder>; (words on several lines)
DROP
TYPE
/* c */
-- <- meta.statement.drop.sql meta.type.sql
--^^^^^ meta.statement.drop.sql meta.type.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.type.sql variable.name.other.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.type.sql meta.interpolation.test
--     ^ - meta.statement - meta.type - meta.interpolation

-- DROP SEQUENCE <placeholder>; (words on several lines)
DROP
SEQUENCE
/* c */
-- <- meta.statement.drop.sql meta.sequence.sql
--^^^^^ meta.statement.drop.sql meta.sequence.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.sequence.sql variable.name.other.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--     ^ - meta.statement - meta.sequence - meta.interpolation

-- CREATE SCHEMA <placeholder>; (words on several lines)
CREATE
SCHEMA
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.database.sql meta.interpolation.test
--^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--     ^ - meta.statement - meta.schema - meta.interpolation

-- CREATE INDEX <placeholder> ON t (a); (words on several lines)
CREATE
INDEX
/* c */
-- <- meta.statement.create.sql meta.index.sql
--^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^^ comment.block.sql
{{ t }} ON t (a);
-- <- meta.statement.create.sql meta.index.sql entity.name.index.sql meta.interpolation.test - meta.group
--^^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test - meta.group
--     ^^^^^^ meta.statement.create.sql meta.index.sql - meta.interpolation - meta.group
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
-- <- meta.statement.drop.sql meta.index.sql variable.name.index.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.index.sql meta.interpolation.test
--     ^ - meta.statement - meta.index - meta.interpolation

-- GRANT SELECT ON <placeholder> TO u; (words on several lines)
GRANT
SELECT
ON
/* c */
-- <- meta.statement.grant.sql
--^^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{{ t }} TO u;
-- <- meta.statement.grant.sql variable.name.table.sql meta.interpolation.test
--^^^^^ meta.statement.grant.sql meta.interpolation.test
--     ^^^^^ meta.statement.grant.sql - meta.interpolation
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
-- <- meta.statement.grant.sql variable.name.role.sql meta.interpolation.test
--^^^^^ meta.statement.grant.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- SET ROLE <placeholder>; (words on several lines)
SET
ROLE
/* c */
-- <- meta.statement.set.sql
--^^^^^ meta.statement.set.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.set.sql variable.name.role.sql meta.interpolation.test
--^^^^^ meta.statement.set.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- DESCRIBE <placeholder>; (words on several lines)
DESCRIBE
/* c */
-- <- meta.statement.describe.sql
--^^^^^ meta.statement.describe.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.describe.sql variable.name.other.sql meta.interpolation.test
--^^^^^ meta.statement.describe.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- CALL <placeholder>(1); (words on several lines)
CALL
/* c */
-- <- meta.statement.call.sql
--^^^^^ meta.statement.call.sql
-- ^^^^ comment.block.sql
{{ t }}(1);
-- <- meta.statement.call.sql meta.function-call.identifier.sql variable.function.sql meta.interpolation.test - meta.group
--^^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--     ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--        ^ - meta.statement - meta.function-call - meta.group

-- FOR <loop variable> AS <output> CURSOR FOR ... : outputs as <cursor name>s
FOR r AS /* c */ {{c}} CURSOR FOR SELECT a FROM t DO END FOR;
-- <- meta.statement.loop.for.sql - meta.interpolation
--^^^^^^^^^^^^^^^ meta.statement.loop.for.sql - meta.interpolation
--               ^^^^^ meta.statement.loop.for.sql meta.interpolation.test
--                    ^^^^^^^^^^^^ meta.statement.loop.for.sql - meta.interpolation - meta.statement.select
--                                ^^^^^^^^^^^^^^^^ meta.statement.loop.for.sql meta.statement.select.sql
--                                                ^^ meta.statement.loop.for.sql - meta.statement.select
--                                                  ^^^^^^^^^ - meta.statement
--               ^^^^^ entity.name.cursor.sql
--                     ^^^^^^ keyword.other.noun.sql

-- END WHILE <output> : outputs as <ending label>s
BEGIN WHILE 1 = 1 DO SET x = 1; END WHILE /* c */ {{l}}; END;
-- <- meta.block.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^^^^ meta.block.sql meta.statement.loop.while.sql
--                  ^ meta.block.sql - meta.statement
--                   ^^^^^^^^^ meta.block.sql meta.statement.set.sql
--                            ^^^^^^^^^^^^^^^^^^^^ meta.block.sql - meta.statement - meta.interpolation
--                                                ^^^^^ meta.block.sql meta.interpolation.test - meta.statement
--                                                     ^^^^^ meta.block.sql - meta.statement - meta.interpolation
--                                                          ^ - meta.statement - meta.block
--                                                ^^^^^ variable.name.label.sql

-- FOR <loop variable> AS <comment> <query> DO : no cursor name
FOR r AS /* c */ SELECT a FROM t DO END FOR;
-- <- meta.statement.loop.for.sql - meta.statement.select
--^^^^^^^^^^^^^^^ meta.statement.loop.for.sql - meta.statement.select
--               ^^^^^^^^^^^^^^^^ meta.statement.loop.for.sql meta.statement.select.sql
--                               ^^ meta.statement.loop.for.sql - meta.statement.select
--                                 ^^^^^^^^^ - meta.statement
--       ^^ comment.block.sql punctuation.definition.comment.begin.sql
--               ^^^^^^ keyword.other.verb.sql

-- ALTER TABLE t DROP PERIOD FOR <placeholder>; (comments before names)
ALTER TABLE t DROP PERIOD FOR /* c */ {{ p }};
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                    ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                           ^ - meta.statement - meta.table - meta.interpolation
--                                    ^^^^^^^ variable.name.other.sql

-- ALTER PROPERTY GRAPH g ALTER VERTEX TABLE v DROP LABEL <placeholder>; (comment before the name)
ALTER PROPERTY GRAPH g ALTER VERTEX TABLE v DROP LABEL /* c */ {{ l }};
-- <- meta.statement.alter.sql - meta.graph
--^^^^ meta.statement.alter.sql - meta.graph
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql - meta.interpolation
--                                                             ^^^^^^^ meta.statement.alter.sql meta.graph.sql meta.interpolation.test
--                                                                    ^ - meta.statement - meta.graph - meta.interpolation
--                                                             ^^^^^^^ variable.name.label.sql

-- SAVEPOINT <placeholder> <output>; (comment before the name, output behind it)
SAVEPOINT /* c */ {{ sp }} {{ x }};
-- <- meta.statement.savepoint.sql - meta.interpolation
--^^^^^^^^^^^^^^^^ meta.statement.savepoint.sql - meta.interpolation
--                ^^^^^^^^ meta.statement.savepoint.sql meta.interpolation.test
--                        ^ meta.statement.savepoint.sql - meta.interpolation
--                         ^^^^^^^ meta.interpolation.test - meta.statement
--                                ^ - meta.statement - meta.interpolation
--                ^^^^^^^^ entity.name.savepoint.sql
--                         ^^^^^^^ - entity.name

-- ALTER TABLE t ADD CONSTRAINT <placeholder> <output> UNIQUE ( a ); (comment before the name)
ALTER TABLE t ADD CONSTRAINT /* c */ {{ co }} {{ x }} UNIQUE (a);
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                   ^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                           ^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                            ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                   ^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation - meta.group
--                                                           ^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                                              ^ - meta.statement - meta.table - meta.group
--                                   ^^^^^^^^ entity.name.constraint.sql
--                                            ^^^^^^^ - entity.name

-- FOR r AS <placeholder> <output> CURSOR FOR <query> DO END FOR; (comment before the name)
FOR r AS /* c */ {{ cu }} {{ x }} CURSOR FOR SELECT a FROM t DO END FOR;
-- <- meta.statement.loop.for.sql - meta.interpolation
--^^^^^^^^^^^^^^^ meta.statement.loop.for.sql - meta.interpolation
--               ^^^^^^^^ meta.statement.loop.for.sql meta.interpolation.test
--                       ^ meta.statement.loop.for.sql - meta.interpolation
--                        ^^^^^^^ meta.statement.loop.for.sql meta.interpolation.test
--                               ^ meta.statement.loop.for.sql - meta.interpolation
--                                ^^^^^^^ - meta.statement
--                                       ^^^^ meta.statement.loop.for.sql - meta.statement.select
--                                           ^^^^^^^^^^^^^^^^ meta.statement.loop.for.sql meta.statement.select.sql
--                                                           ^^ meta.statement.loop.for.sql - meta.statement.select
--                                                             ^^^^^^^^^ - meta.statement
--               ^^^^^^^^ entity.name.cursor.sql
--                        ^^^^^^^ - entity.name
