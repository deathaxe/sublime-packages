-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in PostgreSQL.sublime-syntax"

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
--            ^^^^^^^ meta.database-name.sql
--                    ^^^^^^^ meta.table-name.sql
--                           ^^^ meta.table-name.sql
--                               ^^^^^ keyword.other.sql

-- tags around a table name
SELECT a FROM {% if x %} t {% endif %};
-- <- meta.statement.select.sql - meta.tag
--^^^^^^^^^^^^ meta.statement.select.sql - meta.tag
--            ^^^^^^^^^^ meta.statement.select.sql meta.tag.test
--                      ^^^ meta.statement.select.sql - meta.tag
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.tag.test
--                                    ^ - meta.statement - meta.tag
--            ^^^^^^^^^^ - meta.table-name
--                       ^ meta.table-name.sql
--                         ^^^^^^^^^^^ - meta.table-name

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
--                                         ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                              ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                               ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test
--                                                      ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                                       ^^^^^^ meta.statement.select.sql - meta.function-call - meta.group - meta.interpolation
--                                                             ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                                    ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                                                           ^ - meta.statement
--          ^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
--                     ^^^^^^^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                                     ^ punctuation.accessor.dot.sql
--                                                      ^ punctuation.section.arguments.end.sql
--                                                             ^^^^^^^ meta.column-name.sql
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
--            ^^^^^^^ meta.database-name.sql
--                   ^ punctuation.accessor.dot.sql
--                    ^^^^^^^ meta.table-name.sql
--                            ^^ keyword.operator.assignment.as.sql
--                               ^^^^^^^ meta.table-name.sql
--                                       ^^^^ keyword.other.sql
--                                            ^^^^^^^ meta.table-name.sql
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
--   ^^^^^^^ meta.cte-table-name.sql
--           ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^^^^^^^^^ meta.table-name.sql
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
--           ^^^^^^^ entity.name.struct.table.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                            ^^^ storage.type.sql
--                                           ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                   ^^^^ storage.type.sql
--                                                                               ^^^^^^^ storage.type.sql
--                                                                                      ^ storage.type.sql punctuation.definition.parens.end.sql
--                                                                                           ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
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

-- outputs and tags in array literals of LIKE patterns
SELECT a FROM t WHERE a LIKE ANY ('{b%,{{ x }}_,{% if y %}c%,{% endif %}"{{ z }}%"}') AND d LIKE ANY ('{{ u }}');
-- <- meta.statement.select.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                               ^ meta.statement.select.sql meta.group.sql - meta.string
--                                ^^^^^ meta.statement.select.sql meta.group.sql meta.string.like.sql - meta.interpolation - meta.tag
--                                     ^^^^^^^ meta.statement.select.sql meta.group.sql meta.string.like.sql meta.interpolation.test
--                                            ^^ meta.statement.select.sql meta.group.sql meta.string.like.sql - meta.interpolation - meta.tag
--                                              ^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.string.like.sql meta.tag.test
--                                                        ^^^ meta.statement.select.sql meta.group.sql meta.string.like.sql - meta.tag
--                                                           ^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.string.like.sql meta.tag.test
--                                                                      ^ meta.statement.select.sql meta.group.sql meta.string.like.sql - meta.tag - meta.interpolation
--                                                                       ^^^^^^^ meta.statement.select.sql meta.group.sql meta.string.like.sql meta.interpolation.test
--                                                                              ^^^^ meta.statement.select.sql meta.group.sql meta.string.like.sql - meta.interpolation
--                                                                                  ^ meta.statement.select.sql meta.group.sql - meta.string
--                                                                                   ^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                                                   ^ meta.statement.select.sql meta.group.sql - meta.string
--                                                                                                    ^ meta.statement.select.sql meta.group.sql meta.string.sql - meta.interpolation
--                                                                                                     ^^^^^^^ meta.statement.select.sql meta.group.sql meta.string.sql meta.interpolation.test
--                                                                                                            ^ meta.statement.select.sql meta.group.sql meta.string.sql - meta.interpolation
--                                                                                                             ^ meta.statement.select.sql meta.group.sql - meta.string
--                                                                                                              ^ - meta.statement - meta.group
--                                            ^ constant.other.wildcard.underscore.sql

-- outputs in <delimited identifier>s
SELECT a FROM "{{ s }}"."t_{{ u }}";
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--             ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                    ^^^^^ meta.statement.select.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                ^ meta.statement.select.sql - meta.interpolation
--                                 ^ - meta.statement
--             ^^^^^^^ meta.database-name.sql
--                    ^ meta.database-name.sql punctuation.definition.identifier.end.sql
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
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.interpolation
--        ^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--               ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                         ^ - meta.statement
--        ^^^^^^^ support.function.sql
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
--          ^^^^^^^ meta.table-name.sql
--                  ^^^ keyword.other.verb.sql
--                             ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                     ^^^^^^^ storage.type.sql

-- ALTER TABLE t DROP COLUMN <placeholder>;
ALTER TABLE t DROP COLUMN {{ a }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                        ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                               ^ - meta.statement - meta.interpolation - meta.table
--                        ^^^^^^^ meta.column-name.sql
--                               ^ punctuation.terminator.statement.sql

-- outputs in <bit-string constant>s and <dollar-quoted string constant>s
SELECT X'{{ x }}', B'{{ y }}', E'{{ z }}\n', $$a {{ x }} b$$;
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
--                             ^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                               ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                                      ^^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                         ^^ meta.statement.select.sql - meta.string
--                                           ^^^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                               ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                                                      ^^^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                                          ^ - meta.statement - meta.string
--       ^^^^^^^ string.quoted.single.sql
--              ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^^^^^^ string.quoted.single.sql
--                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^^^^^^^ string.quoted.single.sql
--                                      ^^ string.quoted.single.sql constant.character.escape.sql
--                                               ^^^^^^^ string.quoted.dollar.sql
--                                                       ^ string.quoted.dollar.sql

-- output as <type name> of a cast
SELECT a::{{ type }}, b::VARCHAR({{ n }}) FROM t LIMIT {{ m }};
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^ meta.statement.select.sql - meta.interpolation
--        ^^^^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                  ^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation - meta.parens
--                              ^ meta.statement.select.sql meta.parens.sql - meta.interpolation
--                               ^^^^^^^ meta.statement.select.sql meta.parens.sql meta.interpolation.test
--                                      ^ meta.statement.select.sql meta.parens.sql - meta.interpolation
--                                       ^^^^^^^^^^^^^^ meta.statement.select.sql - meta.parens - meta.interpolation
--                                                     ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                            ^ - meta.statement - meta.interpolation
--        ^^^^^^^^^^ support.type.sql
--                  ^ punctuation.separator.sequence.sql
--                               ^^^^^^^ storage.type.sql
--                                      ^ storage.type.sql punctuation.definition.parens.end.sql
--                                                            ^ punctuation.terminator.statement.sql

-- outputs as <configuration parameter>s
SET {{ a }} TO b;
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
--^^ meta.statement.set.sql - meta.interpolation
--  ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--         ^^^^^ meta.statement.set.sql - meta.interpolation
--              ^ - meta.statement
--  ^^^^^^^ variable.other.sql
--          ^^ keyword.operator.assignment.sql

-- SET v_<placeholder> = 'a';
SET v_{{ x }} = 'a';
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
--^^^^ meta.statement.set.sql - meta.interpolation
--    ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--           ^^^ meta.statement.set.sql - meta.interpolation - meta.string
--              ^^^ meta.statement.set.sql meta.string.sql
--                 ^ - meta.statement - meta.string
--    ^^^^^^^ variable.other.sql
--            ^ keyword.operator.assignment.sql

-- ALTER DATABASE d SET <placeholder> TO 'b';
ALTER DATABASE d SET {{ a }} TO 'b';
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.schema - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.schema - meta.interpolation
--    ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.alter.sql meta.schema.sql meta.interpolation.test
--                          ^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation - meta.string
--                              ^^^ meta.statement.alter.sql meta.schema.sql meta.string.sql
--                                 ^ - meta.statement - meta.schema - meta.string
--                   ^^^^^^^ variable.other.sql
--                           ^^ keyword.operator.assignment.sql

-- output as <returns data type>
CREATE FUNCTION {{ f }} ({{ a }} INTEGER) RETURNS {{ type }} LANGUAGE sql AS 'SELECT 1';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.interpolation
--              ^^^^^^^ meta.statement.create.sql meta.function.identifier.sql meta.interpolation.test
--                     ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group - meta.interpolation
--                      ^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                       ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql meta.interpolation.test
--                              ^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                                       ^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.function.return-value - meta.group
--                                        ^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql - meta.interpolation
--                                                ^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql meta.interpolation.test
--                                                          ^ meta.statement.create.sql meta.function.return-value.sql - meta.interpolation
--                                                           ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.function.return-value - meta.string
--                                                                           ^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.string.sql
--                                                                                     ^ - meta.statement - meta.function.body - meta.string
--              ^^^^^^^ entity.name.function.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^^^^^ variable.parameter.sql
--                               ^^^^^^^ storage.type.sql
--                                                ^^^^^^^^^^ support.type.sql
--                                                           ^^^^^^^^ variable.parameter.sql

-- output as commented table
COMMENT ON CONSTRAINT c ON {{ t }} IS 'a';
-- <- meta.statement.comment.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.comment.sql meta.interpolation.test
--                                ^^^^ meta.statement.comment.sql - meta.interpolation - meta.string
--                                    ^^^ meta.statement.comment.sql meta.string.sql
--                                       ^ - meta.statement - meta.string
--                         ^^^^^^^ meta.table-name.sql
--                                 ^^ keyword.operator.assignment.is.sql

-- outputs in RENAME
ALTER TABLE t RENAME /* c */ COLUMN {{ a }} TO {{ b }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                  ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                         ^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                             ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                    ^ - meta.statement - meta.interpolation - meta.table
--                                  ^^^^^^^ meta.column-name.sql
--                                          ^^ keyword.other.sql
--                                             ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                    ^ punctuation.terminator.statement.sql

-- output as <user name>
SET SESSION AUTHORIZATION {{ u }};
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--                        ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                               ^ - meta.statement - meta.interpolation
--                        ^^^^^^^ meta.role-name.sql
--                               ^ punctuation.terminator.statement.sql

-- outputs as <label name>s
DO $$ << /* c */ {{ a }} >> BEGIN EXIT /* c */ {{ a }} WHEN b; END $$;
-- <- meta.statement.do.sql keyword.other.verb.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql - meta.interpolation
--               ^^^^^^^ meta.statement.do.sql meta.block.psql meta.interpolation.test
--                      ^^^^ meta.statement.do.sql meta.block.psql - meta.interpolation
--                          ^^^^^^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql - meta.interpolation
--                                             ^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql meta.interpolation.test
--                                                    ^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql - meta.interpolation
--                                                                ^^^ meta.statement.do.sql meta.block.psql
--                                                                   ^ - meta.statement - meta.block
--               ^^^^^^^ entity.name.label.sql
--                       ^^ entity.name.label.sql punctuation.definition.label.end.psql
--                                             ^^^^^^^ meta.label-name.sql
--                                                     ^^^^ keyword.control.conditional.when.sql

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
--    ^^^^^ meta.statement.alter.sql meta.view.sql - meta.interpolation
--         ^^^^^^^ meta.statement.alter.sql meta.view.sql meta.interpolation.test
--                ^ meta.statement.alter.sql meta.view.sql - meta.interpolation
--                 ^^^ - meta.statement - meta.view
--                    ^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                            ^ - meta.statement
--         ^^^^^^^ meta.other-name.sql

-- ALTER VIEW <placeholder> AS SELECT 1; (comment before the name)
ALTER VIEW /* c */ {{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql - meta.view
--^^^^ meta.statement.alter.sql - meta.view - meta.interpolation
--    ^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.alter.sql meta.view.sql meta.interpolation.test
--                        ^ meta.statement.alter.sql meta.view.sql - meta.interpolation
--                         ^^^ - meta.statement - meta.view
--                            ^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                    ^ - meta.statement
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

-- ALTER ROLE <placeholder> RENAME TO y;
ALTER ROLE {{ t }} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.role - meta.interpolation
--    ^^^^^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--         ^^^^^^^ meta.statement.alter.sql meta.role.sql meta.interpolation.test
--                ^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--                            ^ - meta.statement - meta.role
--         ^^^^^^^ meta.role-name.sql

-- ALTER ROLE <placeholder> RENAME TO y; (comment before the name)
ALTER ROLE /* c */ {{ t }} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.role - meta.interpolation
--    ^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.alter.sql meta.role.sql meta.interpolation.test
--                        ^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--                                    ^ - meta.statement - meta.role
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ meta.role-name.sql

-- LOCK TABLE <placeholder>;
LOCK TABLE {{ t }};
-- <- meta.statement.lock.sql
--^^^^^^^^^ meta.statement.lock.sql - meta.interpolation
--         ^^^^^^^ meta.statement.lock.sql meta.interpolation.test
--                ^ - meta.statement
--         ^^^^^^^ meta.table-name.sql

-- LOCK TABLE <placeholder>; (comment before the name)
LOCK TABLE /* c */ {{ t }};
-- <- meta.statement.lock.sql
--^^^^^^^^^^^^^^^^^ meta.statement.lock.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.lock.sql meta.interpolation.test
--                        ^ - meta.statement
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ meta.table-name.sql

-- CALL <placeholder>(1);
CALL {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--   ^^^^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--          ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--             ^ - meta.statement - meta.function-call - meta.group
--   ^^^^^^^ support.function.sql

-- CALL <placeholder>(1); (comment before the name)
CALL /* c */ {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^^^^^^^^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--           ^^^^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--                  ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                     ^ - meta.statement - meta.function-call - meta.group
--           ^^^^^^^ support.function.sql
--   ^^^^^^^ comment.block.sql

-- ALTER DATABASE d RESET <placeholder>; (comments before names)
ALTER DATABASE d RESET /* c */ {{ work_mem }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.schema - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.schema - meta.interpolation
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--                             ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql meta.interpolation.test
--                                           ^ - meta.statement - meta.schema - meta.interpolation
--                             ^^^^^^^^^^^^^^ variable.other.sql
--                                           ^ punctuation.terminator.statement.sql

-- ALTER INDEX <placeholder> SET TABLESPACE ts; (comments before names)
ALTER INDEX /* c */ {{ i }} SET TABLESPACE ts;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.index - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.index - meta.interpolation
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.index.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.alter.sql meta.index.sql meta.interpolation.test
--                         ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.index.sql - meta.interpolation
--                                           ^ - meta.statement - meta.index
--                  ^^^^^^^ meta.index-name.sql
--                          ^^^ keyword.other.verb.sql

-- ALTER PUBLICATION p DROP TABLE <placeholder>; (comments before names)
ALTER PUBLICATION p DROP TABLE /* c */ {{ t }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.publication - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.publication - meta.interpolation
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.publication.sql - meta.interpolation
--                                     ^^^^^^^ meta.statement.alter.sql meta.publication.sql meta.interpolation.test
--                                            ^ - meta.statement - meta.publication - meta.interpolation
--                                     ^^^^^^^ meta.table-name.sql
--                                            ^ punctuation.terminator.statement.sql

-- ALTER SUBSCRIPTION s SKIP (<placeholder> = '0/0'); (comments before names)
ALTER SUBSCRIPTION s SKIP (/* c */ {{ lsn }} = '0/0');
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.subscription - meta.group
--^^^^ meta.statement.alter.sql - meta.subscription - meta.group
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.subscription.sql - meta.group
--                        ^^^^^^^^^ meta.statement.alter.sql meta.subscription.sql meta.group.sql - meta.interpolation
--                                 ^^^^^^^^^ meta.statement.alter.sql meta.subscription.sql meta.group.sql meta.interpolation.test
--                                          ^^^ meta.statement.alter.sql meta.subscription.sql meta.group.sql - meta.interpolation - meta.string
--                                             ^^^^^ meta.statement.alter.sql meta.subscription.sql meta.group.sql meta.string.sql
--                                                  ^ meta.statement.alter.sql meta.subscription.sql meta.group.sql - meta.string
--                                                   ^ - meta.statement - meta.subscription - meta.group
--                                 ^^^^^^^^^ variable.parameter.sql
--                                           ^ keyword.operator.assignment.sql

-- ALTER TABLE t ALTER a SET COMPRESSION <placeholder>; (comments before names)
ALTER TABLE t ALTER a SET COMPRESSION /* c */ {{ lz4 }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                            ^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                     ^ - meta.statement - meta.interpolation - meta.table
--                                            ^^^^^^^^^ constant.other.sql
--                                                     ^ punctuation.terminator.statement.sql

-- ALTER TABLE t ENABLE REPLICA TRIGGER <placeholder>, DISABLE RULE r; (comments before names)
ALTER TABLE t ENABLE REPLICA TRIGGER /* c */ {{ tr }}, DISABLE RULE r;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                           ^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                   ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                   ^ - meta.statement - meta.table
--                                           ^^^^^^^^ meta.other-name.sql
--                                                   ^ punctuation.separator.sequence.sql

-- ALTER TABLE t RENAME <placeholder> TO b; (comments before names)
ALTER TABLE t RENAME /* c */ {{ a }} TO b;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                  ^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                       ^ - meta.statement - meta.table
--                           ^^^^^^^ meta.column-name.sql
--                                   ^^ keyword.other.sql

-- ALTER TABLE t SET ACCESS METHOD <placeholder>, SET ACCESS METHOD DEFAULT; (comments before names)
ALTER TABLE t SET ACCESS METHOD /* c */ {{ heap }}, SET ACCESS METHOD DEFAULT;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                      ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                           ^ - meta.statement - meta.table
--                                      ^^^^^^^^^^ meta.other-name.sql
--                                                ^ punctuation.separator.sequence.sql

-- ALTER TEXT SEARCH DICTIONARY d (<placeholder> = newrussian); (comments before names)
ALTER TEXT SEARCH DICTIONARY d (/* c */ {{ StopWords }} = newrussian);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.text-search - meta.group
--^^^^ meta.statement.alter.sql - meta.text-search - meta.group
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.text-search.sql - meta.group
--                             ^^^^^^^^^ meta.statement.alter.sql meta.text-search.sql meta.group.sql - meta.interpolation
--                                      ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.text-search.sql meta.group.sql meta.interpolation.test
--                                                     ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.text-search.sql meta.group.sql - meta.interpolation
--                                                                   ^ - meta.statement - meta.text-search - meta.group
--                                      ^^^^^^^^^^^^^^^ variable.parameter.sql
--                                                      ^ keyword.operator.assignment.sql

-- CLUSTER (VERBOSE) <placeholder> USING <placeholder>; (comments before names)
CLUSTER (VERBOSE) /* c */ {{ t }} /* c */ USING /* c */ {{ i }};
-- <- meta.statement.maintenance.sql keyword.other.verb.sql - meta.group
--^^^^^^ meta.statement.maintenance.sql - meta.group
--      ^^^^^^^^^ meta.statement.maintenance.sql meta.group.sql
--               ^^^^^^^^^ meta.statement.maintenance.sql - meta.group - meta.interpolation
--                        ^^^^^^^ meta.statement.maintenance.sql meta.interpolation.test
--                               ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.maintenance.sql - meta.interpolation
--                                                      ^^^^^^^ meta.statement.maintenance.sql meta.interpolation.test
--                                                             ^ - meta.statement - meta.interpolation
--                        ^^^^^^^ meta.table-name.sql
--                                ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                      ^^^^^^^ meta.index-name.sql
--                                                             ^ punctuation.terminator.statement.sql

-- CLUSTER VERBOSE <placeholder>; (comments before names)
CLUSTER /* c */ VERBOSE /* c */ {{ t }};
-- <- meta.statement.maintenance.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.maintenance.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.maintenance.sql meta.interpolation.test
--                                     ^ - meta.statement - meta.interpolation
--                              ^^^^^^^ meta.table-name.sql
--                                     ^ punctuation.terminator.statement.sql

-- CREATE DATABASE mydb OWNER <placeholder> TEMPLATE template0; (comments before names)
CREATE DATABASE mydb OWNER /* c */ {{ bob }} TEMPLATE template0;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.schema - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                                 ^^^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                                          ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                                                             ^ - meta.statement - meta.schema
--                                 ^^^^^^^^^ meta.role-name.sql
--                                           ^^^^^^^^ variable.parameter.sql

-- CREATE MATERIALIZED VIEW mv USING heap TABLESPACE <placeholder> AS SELECT 1; (comments before names)
CREATE MATERIALIZED VIEW mv USING heap TABLESPACE /* c */ {{ fast }} AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.view - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.view - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.interpolation
--                                                        ^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.interpolation.test
--                                                                  ^^^^ meta.statement.create.sql meta.view.sql - meta.interpolation - meta.statement.select
--                                                                      ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                                              ^ - meta.statement - meta.view
--                                                        ^^^^^^^^^^ meta.other-name.sql
--                                                                   ^^ keyword.operator.assignment.as.sql

-- CREATE PUBLICATION p FOR ALL SEQUENCES, ALL TABLES EXCEPT (TABLE <placeholder>, departments); (comments before names)
CREATE PUBLICATION p FOR ALL SEQUENCES, ALL TABLES EXCEPT (TABLE /* c */ {{ users }}, departments);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.publication - meta.group
--^^^^^ meta.statement.create.sql - meta.publication - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.publication.sql - meta.group
--                                                        ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.publication.sql meta.group.sql - meta.interpolation
--                                                                       ^^^^^^^^^^^ meta.statement.create.sql meta.publication.sql meta.group.sql meta.interpolation.test
--                                                                                  ^^^^^^^^^^^^^^ meta.statement.create.sql meta.publication.sql meta.group.sql - meta.interpolation
--                                                                                                ^ - meta.statement - meta.publication - meta.group
--                                                                       ^^^^^^^^^^^ meta.table-name.sql
--                                                                                  ^ punctuation.separator.sequence.sql

-- CREATE PUBLICATION p FOR TABLES IN SCHEMA <placeholder>; (comments before names)
CREATE PUBLICATION p FOR TABLES IN SCHEMA /* c */ {{ s }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.publication - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.publication - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.publication.sql - meta.interpolation
--                                                ^^^^^^^ meta.statement.create.sql meta.publication.sql meta.interpolation.test
--                                                       ^ - meta.statement - meta.publication - meta.interpolation
--                                                ^^^^^^^ meta.database-name.sql
--                                                       ^ punctuation.terminator.statement.sql

-- CREATE TEMPORARY SEQUENCE IF NOT EXISTS s OWNED BY <placeholder>.a; (comments before names)
CREATE TEMPORARY SEQUENCE IF NOT EXISTS s OWNED BY /* c */ {{ t }}.a;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.sequence - meta.interpolation
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.sequence - meta.interpolation
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql - meta.interpolation
--                                                         ^^^^^^^ meta.statement.create.sql meta.sequence.sql meta.interpolation.test
--                                                                ^^ meta.statement.create.sql meta.sequence.sql - meta.interpolation
--                                                                  ^ - meta.statement - meta.sequence
--                                                         ^^^^^^^ meta.table-name.sql
--                                                                ^ punctuation.accessor.dot.sql

-- REINDEX (VERBOSE) TABLE CONCURRENTLY <placeholder>; (comments before names)
REINDEX (VERBOSE) /* c */ TABLE /* c */ CONCURRENTLY /* c */ {{ t }};
-- <- meta.statement.maintenance.sql keyword.other.verb.sql - meta.group
--^^^^^^ meta.statement.maintenance.sql - meta.group
--      ^^^^^^^^^ meta.statement.maintenance.sql meta.group.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.maintenance.sql - meta.group - meta.interpolation
--                                                           ^^^^^^^ meta.statement.maintenance.sql meta.interpolation.test
--                                                                  ^ - meta.statement - meta.interpolation
--                                                           ^^^^^^^ meta.table-name.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- REINDEX INDEX <placeholder>; (comments before names)
REINDEX /* c */ INDEX /* c */ {{ i }};
-- <- meta.statement.maintenance.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.maintenance.sql - meta.interpolation
--                            ^^^^^^^ meta.statement.maintenance.sql meta.interpolation.test
--                                   ^ - meta.statement - meta.interpolation
--                            ^^^^^^^ meta.index-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- RESET <placeholder>; (comments before names)
RESET /* c */ {{ search_path }};
-- <- meta.statement.show.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^ meta.statement.show.sql - meta.interpolation
--            ^^^^^^^^^^^^^^^^^ meta.statement.show.sql meta.interpolation.test
--                             ^ - meta.statement - meta.interpolation
--            ^^^^^^^^^^^^^^^^^ variable.other.sql
--                             ^ punctuation.terminator.statement.sql

-- TRUNCATE TABLE ONLY <placeholder>, <placeholder> * CONTINUE IDENTITY RESTRICT; (comments before names)
TRUNCATE /* c */ TABLE /* c */ ONLY /* c */ {{ t }}, /* c */ {{ u }} * CONTINUE IDENTITY RESTRICT;
-- <- meta.statement.truncate.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql - meta.interpolation
--                                          ^^^^^^^ meta.statement.truncate.sql meta.interpolation.test
--                                                 ^^^^^^^^^^ meta.statement.truncate.sql - meta.interpolation
--                                                           ^^^^^^^ meta.statement.truncate.sql meta.interpolation.test
--                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql - meta.interpolation
--                                                                                               ^ - meta.statement
--                                          ^^^^^^^ meta.table-name.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                           ^^^^^^^ meta.table-name.sql
--                                                                   ^ constant.other.wildcard.asterisk.sql

-- ALTER OPERATOR - (NONE, int) SET SCHEMA s; (template comment)
ALTER OPERATOR - ({# c #} NONE, int) SET SCHEMA s;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.operator - meta.group
--^^^^ meta.statement.alter.sql - meta.operator - meta.group
--    ^^^^^^^^^^^ meta.statement.alter.sql meta.operator.sql - meta.group
--               ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.operator.sql meta.group.sql
--                                  ^^^^^^^^^^^^^ meta.statement.alter.sql meta.operator.sql - meta.group
--                                               ^ - meta.statement - meta.operator
--                ^^^^^^^ comment.block.test
--                        ^^^^ constant.language.null.sql

-- ALTER TABLE t RENAME TO u; (template comment)
ALTER TABLE t RENAME {# c #} TO u;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                               ^ - meta.statement - meta.table
--                   ^^^^^^^ comment.block.test
--                           ^^ keyword.other.sql

-- CREATE AGGREGATE a (int) ("sfunc" = f, STYPE = int); (template comment)
CREATE AGGREGATE a (int) ({# c #} "sfunc" = f, STYPE = int);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                      ^ meta.statement.create.sql - meta.function - meta.group
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql - meta.function
--                                                         ^ - meta.statement - meta.group
--                        ^^^^^^^ comment.block.test
--                                ^ variable.parameter.sql punctuation.definition.identifier.begin.sql

-- CREATE PUBLICATION p FOR ALL TABLES EXCEPT (TABLE t, u); (template comment)
CREATE PUBLICATION p FOR ALL TABLES EXCEPT ({# c #} TABLE t, u);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.publication - meta.group
--^^^^^ meta.statement.create.sql - meta.publication - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.publication.sql - meta.group
--                                         ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.publication.sql meta.group.sql
--                                                             ^ - meta.statement - meta.publication - meta.group
--                                          ^^^^^^^ comment.block.test
--                                                  ^^^^^ keyword.other.noun.sql

-- DROP FUNCTION f (VARIADIC INT[]); (template comment)
DROP FUNCTION f ({# c #} VARIADIC INT[]);
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--            ^ meta.statement.drop.sql meta.function.identifier.sql
--             ^ meta.statement.drop.sql meta.function.sql - meta.group - meta.function.identifier - meta.function.parameters
--              ^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.brackets
--                                   ^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql meta.brackets.sql
--                                     ^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.brackets
--                                      ^ - meta.statement - meta.group - meta.function.parameters
--               ^^^^^^^ comment.block.test
--                       ^^^^^^^^ storage.modifier.sql

-- REINDEX INDEX i; (template comment)
REINDEX INDEX i {# c #};
-- <- meta.statement.maintenance.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.maintenance.sql
--                     ^ - meta.statement
--              ^^^^^^^ comment.block.test
--                     ^ punctuation.terminator.statement.sql

-- REINDEX (VERBOSE) TABLE CONCURRENTLY t; (template comment)
REINDEX (VERBOSE) TABLE {# c #} CONCURRENTLY t;
-- <- meta.statement.maintenance.sql keyword.other.verb.sql - meta.group
--^^^^^^ meta.statement.maintenance.sql - meta.group
--      ^^^^^^^^^ meta.statement.maintenance.sql meta.group.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.maintenance.sql - meta.group
--                                            ^ - meta.statement
--                      ^^^^^^^ comment.block.test
--                              ^^^^^^^^^^^^ storage.modifier.psql

-- DROP VIEW <placeholder>; (words on several lines)
DROP
VIEW
/* c */
-- <- meta.statement.drop.sql meta.view.sql
--^^^^^ meta.statement.drop.sql meta.view.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.view.sql meta.other-name.sql meta.interpolation.test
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
-- <- meta.statement.drop.sql meta.trigger.sql meta.other-name.sql meta.interpolation.test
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
-- <- meta.statement.drop.sql meta.type.sql meta.other-name.sql meta.interpolation.test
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
-- <- meta.statement.drop.sql meta.sequence.sql meta.other-name.sql meta.interpolation.test
--^^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--     ^ - meta.statement - meta.sequence - meta.interpolation

-- ALTER VIEW <placeholder> AS SELECT 1; (words on several lines)
ALTER
VIEW
/* c */
-- <- meta.statement.alter.sql meta.view.sql
--^^^^^ meta.statement.alter.sql meta.view.sql
-- ^^^^ comment.block.sql
{{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql meta.interpolation.test
--^^^^^ meta.statement.alter.sql meta.view.sql meta.interpolation.test
--     ^ meta.statement.alter.sql meta.view.sql - meta.interpolation
--      ^^^ - meta.statement - meta.view
--         ^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement

-- CREATE SCHEMA <placeholder>; (words on several lines)
CREATE
SCHEMA
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql meta.interpolation.test
--^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--     ^ - meta.statement - meta.schema - meta.interpolation

-- CREATE DATABASE <placeholder>; (words on several lines)
CREATE
DATABASE
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql meta.interpolation.test
--^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--     ^ - meta.statement - meta.schema - meta.interpolation

-- ALTER DATABASE <placeholder> SET x = 1; (words on several lines)
ALTER
DATABASE
/* c */
-- <- meta.statement.alter.sql meta.schema.sql
--^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }} SET x = 1;
-- <- meta.statement.alter.sql meta.schema.sql meta.database-name.sql meta.interpolation.test
--^^^^^ meta.statement.alter.sql meta.schema.sql meta.interpolation.test
--     ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--               ^ - meta.statement - meta.schema

-- CREATE INDEX <placeholder> ON t (a); (words on several lines)
CREATE
INDEX
/* c */
-- <- meta.statement.create.sql meta.index.sql
--^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^^ comment.block.sql
{{ t }} ON t (a);
-- <- meta.statement.create.sql meta.index.sql entity.name.struct.index.sql meta.interpolation.test - meta.group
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
-- <- meta.statement.drop.sql meta.index.sql meta.index-name.sql meta.interpolation.test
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
-- <- meta.statement.grant.sql meta.table-name.sql meta.interpolation.test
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
-- <- meta.statement.grant.sql meta.role-name.sql meta.interpolation.test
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
-- <- meta.statement.set.sql meta.role-name.sql meta.interpolation.test
--^^^^^ meta.statement.set.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- ALTER ROLE <placeholder> RENAME TO y; (words on several lines)
ALTER
ROLE
/* c */
-- <- meta.statement.alter.sql meta.role.sql
--^^^^^ meta.statement.alter.sql meta.role.sql
-- ^^^^ comment.block.sql
{{ t }} RENAME TO y;
-- <- meta.statement.alter.sql meta.role.sql meta.role-name.sql meta.interpolation.test
--^^^^^ meta.statement.alter.sql meta.role.sql meta.interpolation.test
--     ^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--                 ^ - meta.statement - meta.role

-- LOCK TABLE <placeholder>; (words on several lines)
LOCK
TABLE
/* c */
-- <- meta.statement.lock.sql
--^^^^^ meta.statement.lock.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.lock.sql meta.table-name.sql meta.interpolation.test
--^^^^^ meta.statement.lock.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- CALL <placeholder>(1); (words on several lines)
CALL
/* c */
-- <- meta.statement.call.sql
--^^^^^ meta.statement.call.sql
-- ^^^^ comment.block.sql
{{ t }}(1);
-- <- meta.statement.call.sql meta.function-call.identifier.sql support.function.sql meta.interpolation.test - meta.group
--^^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--     ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--        ^ - meta.statement - meta.function-call - meta.group

-- outputs as names of labelled objects
SECURITY LABEL FOR {{ p }} ON TABLE {{ t }} IS NULL;
-- <- meta.statement.security-label.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^ meta.statement.security-label.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.security-label.sql meta.interpolation.test
--                        ^^^^^^^^^^ meta.statement.security-label.sql - meta.interpolation
--                                  ^^^^^^^ meta.statement.security-label.sql meta.interpolation.test
--                                         ^^^^^^^^ meta.statement.security-label.sql - meta.interpolation
--                                                 ^ - meta.statement
--                 ^^^^^^^ meta.other-name.sql
--                                  ^^^^^^^ meta.table-name.sql
--                                          ^^ keyword.operator.assignment.is.sql

-- (outputs as names of attributes)
ALTER TYPE t RENAME {{ a }} TO {{ b }};
-- <- meta.statement.alter.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.alter.sql meta.type.sql meta.interpolation.test
--                         ^^^^ meta.statement.alter.sql meta.type.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.alter.sql meta.type.sql meta.interpolation.test
--                                    ^ - meta.statement - meta.type - meta.interpolation
--           ^^^^^^ keyword.other.verb.sql
--                  ^^^^^^^ meta.column-name.sql
--                          ^^ keyword.other.sql
--                             ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
ALTER TYPE t ALTER ATTRIBUTE {{ a }} TYPE {{ b }};
-- <- meta.statement.alter.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.alter.sql meta.type.sql meta.interpolation.test
--                                  ^^^^^^ meta.statement.alter.sql meta.type.sql - meta.interpolation
--                                        ^^^^^^^ meta.statement.alter.sql meta.type.sql meta.interpolation.test
--                                               ^ - meta.statement - meta.type - meta.interpolation
--           ^^^^^ keyword.other.verb.sql
--                 ^^^^^^^^^ keyword.other.noun.sql
--                           ^^^^^^^ meta.column-name.sql
--                                   ^^^^ keyword.other.sql
--                                        ^^^^^^^ support.type.sql

-- (outputs as values of database options)
CREATE DATABASE {{ d }} ENCODING /* c */ u{{ e }}/* c */ LOCALE_PROVIDER {{ p }} TEMPLATE = {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--              ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                                        ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                                               ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                                                                       ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                                                                              ^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                                                                                          ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                                                                                                 ^ - meta.statement - meta.schema - meta.interpolation
--              ^^^^^^^ entity.name.struct.database.sql
--                               ^^^^^^^ comment.block.sql
--                                       ^ constant.other.sql
--                                        ^^^^^^^ constant.other.sql
--                                               ^^^^^^^ comment.block.sql - constant
--                                                                       ^^^^^^^ constant.other.sql
--                                                                                          ^^^^^^^ meta.database-name.sql

-- (outputs as index, tablespace, column and constraint names of table constraints)
ALTER TABLE {{ t }} ADD PRIMARY KEY USING INDEX /* c */ u{{ e }}/* c */, ADD CONSTRAINT {{ c }} NOT NULL {{ d }};
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                       ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                      ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                             ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                                       ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                                              ^ - meta.statement - meta.table - meta.interpolation
--          ^^^^^^^ meta.table-name.sql
--                                              ^^^^^^^ comment.block.sql
--                                                      ^ meta.index-name.sql
--                                                       ^^^^^^^ meta.index-name.sql
--                                                              ^^^^^^^ comment.block.sql - meta.index-name
--                                                                                      ^^^^^^^ meta.constraint-name.sql
--                                                                                                       ^^^^^^^ meta.column-name.sql
ALTER TABLE {{ t }} ADD PRIMARY KEY USING INDEX {{ i }};
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                              ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                     ^ - meta.statement - meta.table - meta.interpolation
--                                              ^^^^^^^ meta.index-name.sql

-- (outputs as names of prepared statements, parent and partitioned tables)
CREATE TABLE {{ t }} AS EXECUTE u{{ q }}/* c */(1)/* c */ WITH DATA;
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                  ^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation - meta.statement.execute
--                      ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.execute.sql - meta.interpolation
--                               ^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.execute.sql meta.interpolation.test
--                                      ^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.execute.sql - meta.interpolation - meta.group
--                                             ^^^ meta.statement.create.sql meta.table.sql meta.statement.execute.sql meta.group.sql
--                                                ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.statement.execute
--                                                                 ^ - meta.statement - meta.table
--           ^^^^^^^ entity.name.struct.table.sql
--                              ^ meta.other-name.sql
--                               ^^^^^^^ meta.other-name.sql
--                                      ^^^^^^^ comment.block.sql - meta.other-name
--                                                ^^^^^^^ comment.block.sql
CREATE TABLE {{ t }} () INHERITS ({{ p }}, u{{ q }});
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                  ^ meta.statement.create.sql meta.table.sql - meta.interpolation - meta.group
--                   ^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                     ^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                               ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                       ^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                          ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                 ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                  ^ - meta.statement - meta.table - meta.group
--                                ^^^^^^^ meta.table-name.sql
--                                         ^ meta.table-name.sql
--                                          ^^^^^^^ meta.table-name.sql
CREATE TABLE {{ t }} PARTITION OF {{ p }} ({{ c }} WITH OPTIONS NOT NULL) DEFAULT;
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                  ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                                ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                       ^ meta.statement.create.sql meta.table.sql - meta.interpolation - meta.group
--                                        ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                         ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                       ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                                               ^ - meta.statement - meta.table
--                                ^^^^^^^ meta.table-name.sql
--                                         ^^^^^^^ meta.column-name.sql

-- CREATE AGGREGATE <aggregate name> ( <data type> , <user-defined type name> ) (interpolated type names)
CREATE AGGREGATE a ({{ t }}, u{{ e }}/* c */) (sfunc = f);
-- <- meta.statement.create.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.group - meta.function.identifier - meta.function.parameters
--                 ^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql meta.interpolation.test
--                         ^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                            ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql meta.interpolation.test
--                                   ^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                                           ^ meta.statement.create.sql - meta.group - meta.function.parameters
--                                            ^^^^^^^^^^^ meta.statement.create.sql meta.group.sql
--                                                       ^ - meta.statement - meta.group
--                  ^^ support.type.sql
--                           ^ support.type.sql
--                            ^^ support.type.sql
--                                   ^^ comment.block.sql - support
--                                             ^^^^^ variable.parameter.sql

-- CREATE USER MAPPING FOR <role name> SERVER <server name> (interpolated role name)
CREATE USER MAPPING FOR {{ u }} SERVER s;
-- <- meta.statement.create.sql - meta.user-mapping
--^^^^^ meta.statement.create.sql - meta.user-mapping
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user-mapping.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.create.sql meta.user-mapping.sql meta.interpolation.test
--                             ^^^^^^^^^ meta.statement.create.sql meta.user-mapping.sql - meta.interpolation
--                                      ^ - meta.statement - meta.user-mapping
--                      ^^ meta.role-name.sql
--                              ^^^^^^ keyword.other.noun.sql - meta.role-name
--                                     ^ meta.other-name.sql

-- SELECT <select list> INTO TEMP <table name> (interpolated table name)
SELECT a INTO TEMP {{ t }} FROM u;
-- <- meta.statement.select.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                        ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                               ^ - meta.statement
--            ^^^^ storage.modifier.sql
--                 ^^ meta.table-name.sql
--                         ^^^^ keyword.other.sql

-- SELECT <select list> INTO <variable name> , ... (interpolated variable names)
SELECT a INTO {{ x }}, u{{ e }}/* c */ FROM t;
-- <- meta.statement.select.sql - meta.interpolation
--^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--            ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                   ^^^ meta.statement.select.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                             ^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                           ^ - meta.statement
--            ^^ variable.other.sql
--                     ^ variable.other.sql
--                      ^^ variable.other.sql
--                             ^^ comment.block.sql - variable
--                                     ^^^^ keyword.other.sql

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
--                     ^^ meta.table-name.sql punctuation.section.interpolation.begin.test
--                        ^ meta.table-name.sql
--                          ^^ meta.table-name.sql punctuation.section.interpolation.end.test
--                             ^^^^ keyword.other.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                     ^ comment.block.sql
--                                       ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                          ^^ meta.table-name.sql punctuation.section.interpolation.begin.test
--                                             ^ meta.table-name.sql
--                                               ^^ meta.table-name.sql punctuation.section.interpolation.end.test
--                                                  ^^ keyword.control.conditional.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM <function call> AS ( <column name> <data type> , ... ) (interpolated names)
SELECT * FROM f() AS ({{ a }} int, b{{ e }}/* c */ {{ t }}) WHERE c;
-- <- meta.statement.select.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--             ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--               ^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                   ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                           ^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                  ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                         ^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                 ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                                        ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                         ^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                 ^ - meta.statement
--                    ^^ meta.column-name.sql
--                            ^^^ storage.type.sql
--                                 ^ meta.column-name.sql
--                                  ^^ meta.column-name.sql
--                                         ^^ comment.block.sql - meta.column-name
--                                                 ^^ support.type.sql
--                                                          ^^^^^ keyword.other.sql

-- SELECT * FROM ROWS FROM ( <function call> , ... ) (interpolated function names)
SELECT * FROM ROWS FROM ({{ f }}(1), g{{ e }}(2)) x;
-- <- meta.statement.select.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                      ^ meta.statement.select.sql meta.group.sql - meta.function-call - meta.interpolation
--                       ^^^^^^^ meta.statement.select.sql meta.group.sql meta.function-call.identifier.sql meta.interpolation.test
--                              ^^^ meta.statement.select.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                 ^^ meta.statement.select.sql meta.group.sql - meta.function-call
--                                   ^ meta.statement.select.sql meta.group.sql meta.function-call.identifier.sql - meta.interpolation
--                                    ^^^^^^^ meta.statement.select.sql meta.group.sql meta.function-call.identifier.sql meta.interpolation.test
--                                           ^^^ meta.statement.select.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                              ^ meta.statement.select.sql meta.group.sql - meta.function-call
--                                               ^^ meta.statement.select.sql - meta.group
--                                                 ^ - meta.statement
--                       ^^ support.function.sql
--                                   ^ support.function.sql
--                                    ^^ support.function.sql
--                                                ^ meta.table-name.sql

-- <xmltable column list> ::= <column name> <data type> [ , ... ]
SELECT * FROM XMLTABLE('/a' PASSING d COLUMNS /* d */ {{ a }} int, /* c */ {{ b }} text) AS x;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--            ^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                    ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                     ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation - meta.string
--                                                    ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test
--                                                           ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                                                         ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test
--                                                                                ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                                                                      ^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^^^^^^^^ support.function.psql
--                    ^ punctuation.section.arguments.begin.sql
--                     ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ string.quoted.single.sql
--                       ^ string.quoted.single.sql
--                        ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^^^^^^^ keyword.other.sql
--                                  ^ meta.column-name.sql
--                                    ^^^^^^^ keyword.other.sql
--                                            ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                               ^ comment.block.sql
--                                                 ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                                    ^^ meta.column-name.sql variable.other.member.declaration.sql punctuation.section.interpolation.begin.test
--                                                       ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                         ^^ meta.column-name.sql variable.other.member.declaration.sql punctuation.section.interpolation.end.test
--                                                            ^^^ storage.type.sql
--                                                               ^ punctuation.separator.sequence.sql
--                                                                 ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                    ^ comment.block.sql
--                                                                      ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                                                         ^^ meta.column-name.sql variable.other.member.declaration.sql punctuation.section.interpolation.begin.test
--                                                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                              ^^ meta.column-name.sql variable.other.member.declaration.sql punctuation.section.interpolation.end.test
--                                                                                 ^^^^ storage.type.sql
--                                                                                     ^ punctuation.section.arguments.end.sql
--                                                                                       ^^ keyword.operator.assignment.as.sql
--                                                                                          ^ meta.table-name.sql
--                                                                                           ^ punctuation.terminator.statement.sql

-- <insert statement> AS <table alias> ... RETURNING WITH ( OLD AS <table alias> ) (interpolated names)
INSERT INTO t AS {{ x }} (a) VALUES (1) RETURNING WITH (OLD AS {{ o }}) a;
-- <- meta.statement.insert.sql - meta.interpolation
--^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.interpolation
--               ^^^^^^^ meta.statement.insert.sql meta.interpolation.test
--                      ^ meta.statement.insert.sql - meta.interpolation - meta.group
--                       ^^^ meta.statement.insert.sql meta.group.sql
--                          ^^^^^^^^ meta.statement.insert.sql - meta.group
--                                  ^^^ meta.statement.insert.sql meta.group.sql
--                                     ^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                                                     ^^^^^^^^ meta.statement.insert.sql meta.group.sql - meta.interpolation
--                                                             ^^^^^^^ meta.statement.insert.sql meta.group.sql meta.interpolation.test
--                                                                    ^ meta.statement.insert.sql meta.group.sql - meta.interpolation
--                                                                     ^^ meta.statement.insert.sql - meta.group
--                                                                       ^ - meta.statement
--               ^^ meta.table-name.sql
--                       ^ punctuation.section.group.begin.sql
--                                                             ^^ meta.table-name.sql

-- MERGE INTO ONLY <table name> ... (interpolated table name)
MERGE INTO ONLY {{ t }} USING u ON a = b WHEN MATCHED THEN DO NOTHING;
-- <- meta.statement.merge.sql - meta.interpolation
--^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--              ^^^^^^^ meta.statement.merge.sql meta.interpolation.test
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--                                                                   ^ - meta.statement
--         ^^^^ storage.modifier.sql
--              ^^ meta.table-name.sql
--                      ^^^^^ keyword.other.sql

-- TABLE <table name> (interpolated names)
TABLE {{ t }} ORDER BY a;
-- <- meta.statement.table.sql keyword.other.verb.sql - meta.interpolation
--^^^^ meta.statement.table.sql - meta.interpolation
--    ^^^^^^^ meta.statement.table.sql meta.interpolation.test
--           ^^^^^^^^^^^ meta.statement.table.sql - meta.interpolation
--                      ^ - meta.statement
--    ^^ meta.table-name.sql
--            ^^^^^ keyword.other.sql

-- SELECT XMLELEMENT ( NAME <element name> ) (interpolated names)
SELECT XMLELEMENT(NAME {{ n }}, a), XMLPI(NAME p{{ e }}/* c */);
-- <- meta.statement.select.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--               ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                     ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test
--                            ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                ^^ meta.statement.select.sql - meta.function-call - meta.group
--                                  ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                       ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                              ^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test
--                                                     ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                                             ^ - meta.statement - meta.function-call - meta.group
--                     ^^ meta.other-name.sql
--                                             ^ meta.other-name.sql
--                                              ^^ meta.other-name.sql
--                                                     ^^ comment.block.sql - meta.other-name

-- PREPARE <statement name> AS <statement> (interpolated name)
PREPARE {{ p }} AS SELECT 1;
-- <- meta.statement.prepare.sql - meta.interpolation
--^^^^^^ meta.statement.prepare.sql - meta.interpolation
--      ^^^^^^^ meta.statement.prepare.sql meta.interpolation.test
--             ^^^^ meta.statement.prepare.sql - meta.interpolation - meta.statement.select
--                 ^^^^^^^^ meta.statement.prepare.sql meta.statement.select.sql
--                         ^ - meta.statement
--      ^^ meta.other-name.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^ keyword.other.verb.sql

-- IMPORT FOREIGN SCHEMA <schema name> LIMIT TO ( <table name> ) FROM SERVER <server name> INTO <schema name> (interpolated names)
IMPORT FOREIGN SCHEMA {{ s }} LIMIT TO ({{ t }}) FROM SERVER {{ v }} INTO {{ x }};
-- <- meta.statement.import.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^ meta.statement.import.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.import.sql meta.interpolation.test
--                           ^^^^^^^^^^ meta.statement.import.sql - meta.interpolation - meta.group
--                                     ^ meta.statement.import.sql meta.group.sql - meta.interpolation
--                                      ^^^^^^^ meta.statement.import.sql meta.group.sql meta.interpolation.test
--                                             ^ meta.statement.import.sql meta.group.sql - meta.interpolation
--                                              ^^^^^^^^^^^^^ meta.statement.import.sql - meta.group - meta.interpolation
--                                                           ^^^^^^^ meta.statement.import.sql meta.interpolation.test
--                                                                  ^^^^^^ meta.statement.import.sql - meta.interpolation
--                                                                        ^^^^^^^ meta.statement.import.sql meta.interpolation.test
--                                                                               ^ - meta.statement - meta.interpolation
--                    ^^ meta.database-name.sql
--                                      ^^ meta.table-name.sql
--                                                           ^^ meta.other-name.sql
--                                                                        ^^ meta.database-name.sql

-- REASSIGN OWNED BY <role name> TO <role name> (interpolated names)
REASSIGN OWNED BY {{ a }} TO {{ b }};
-- <- meta.statement.reassign.sql - meta.interpolation
--^^^^^^^^^^^^^^^^ meta.statement.reassign.sql - meta.interpolation
--                ^^^^^^^ meta.statement.reassign.sql meta.interpolation.test
--                       ^^^^ meta.statement.reassign.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.reassign.sql meta.interpolation.test
--                                  ^ - meta.statement - meta.interpolation
--                ^^ meta.role-name.sql
--                           ^^ meta.role-name.sql

-- COPY <table name> TO STDOUT FORCE QUOTE <column name> , ... (interpolated names)
COPY {{ t }} TO STDOUT CSV FORCE QUOTE {{ a }}, {{ b }};
-- <- meta.statement.copy.sql - meta.interpolation
--^^^ meta.statement.copy.sql - meta.interpolation
--   ^^^^^^^ meta.statement.copy.sql meta.interpolation.test
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.copy.sql - meta.interpolation
--                                     ^^^^^^^ meta.statement.copy.sql meta.interpolation.test
--                                            ^^ meta.statement.copy.sql - meta.interpolation
--                                              ^^^^^^^ meta.statement.copy.sql meta.interpolation.test
--                                                     ^ - meta.statement - meta.interpolation
--   ^^ meta.table-name.sql
--                                     ^^ meta.column-name.sql
--                                              ^^ meta.column-name.sql

-- DECLARE <cursor name> CURSOR ( <parameter name> <data type> , ... ) FOR <query expression> (interpolated names)
DO $$ DECLARE {{ c }} CURSOR ({{ k }} integer, {{ v }} {{ t }}) FOR SELECT 1; BEGIN NULL; END $$;
-- <- meta.statement.do.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^ meta.statement.do.sql meta.block.psql - meta.statement.declare
--    ^^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql - meta.interpolation
--            ^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.interpolation.test
--                   ^^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql - meta.interpolation - meta.group
--                           ^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.group.sql - meta.interpolation
--                            ^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.group.sql meta.interpolation.test
--                                   ^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.group.sql - meta.interpolation
--                                             ^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.group.sql meta.interpolation.test
--                                                    ^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.group.sql - meta.interpolation
--                                                     ^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.group.sql meta.interpolation.test
--                                                            ^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.group.sql - meta.interpolation
--                                                             ^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql - meta.group - meta.statement.select
--                                                                  ^^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.statement.select.sql
--                                                                          ^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql - meta.statement.select
--                                                                            ^^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql - meta.statement.declare
--                                                                                           ^^^ meta.statement.do.sql meta.block.psql
--                                                                                              ^ - meta.statement - meta.block
--            ^^ variable.other.sql
--                            ^^ variable.parameter.sql
--                                             ^^ variable.parameter.sql
--                                                     ^^ support.type.sql
--                                                              ^^^ keyword.other.sql

-- DECLARE <variable name> ALIAS FOR <variable name> (interpolated names)
DO $$ DECLARE {{ a }} ALIAS FOR {{ b }}; BEGIN NULL; END; $$;
-- <- meta.statement.do.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^ meta.statement.do.sql meta.block.psql - meta.statement.declare
--    ^^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql - meta.interpolation
--            ^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.interpolation.test
--                   ^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql meta.interpolation.test
--                                     ^^ meta.statement.do.sql meta.block.psql meta.statement.declare.sql - meta.interpolation
--                                       ^^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql - meta.statement.declare
--                                                      ^^^^ meta.statement.do.sql meta.block.psql
--                                                          ^ - meta.statement - meta.block
--            ^^ variable.other.sql
--                              ^^ variable.other.sql

-- outputs in a composite target of an <update statement>
UPDATE t SET c_{{ i }}.f = 1;
-- <- meta.statement.update.sql - meta.interpolation
--^^^^^^^^^^^^^ meta.statement.update.sql - meta.interpolation
--             ^^^^^^^ meta.statement.update.sql meta.interpolation.test
--                    ^^^^^^ meta.statement.update.sql - meta.interpolation
--                          ^ - meta.statement
--           ^^^^^^^^^ meta.column-name.sql - meta.table-name
--                     ^ meta.column-name.sql
--                          ^ punctuation.terminator.statement.sql

-- comments and outputs behind a name in << <label name> >>
DO $$ << a {{x}} /* c */ >> BEGIN END; $$;
-- <- meta.statement.do.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^^^^^^ meta.statement.do.sql meta.block.psql - meta.interpolation
--         ^^^^^ meta.statement.do.sql meta.block.psql meta.interpolation.test
--              ^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql - meta.interpolation
--                          ^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql
--                                   ^^^^ meta.statement.do.sql meta.block.psql
--                                       ^ - meta.statement - meta.block
--         ^^^^^ entity.name.label.sql
--                       ^^ entity.name.label.sql punctuation.definition.label.end.psql

-- an output beginning a <label name>
DO $$ <<{{a}}_b>> BEGIN END; $$;
-- <- meta.statement.do.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^^^ meta.statement.do.sql meta.block.psql - meta.interpolation
--      ^^^^^ meta.statement.do.sql meta.block.psql meta.interpolation.test
--           ^^^^^ meta.statement.do.sql meta.block.psql - meta.interpolation
--                ^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql
--                         ^^^^ meta.statement.do.sql meta.block.psql
--                             ^ - meta.statement - meta.block
--      ^^^^^ entity.name.label.sql
--           ^^ entity.name.label.sql
--             ^^ entity.name.label.sql punctuation.definition.label.end.psql

-- END <output> : outputs as <ending label>s
DO $$ BEGIN NULL; END {{l}}; $$;
-- <- meta.statement.do.sql - meta.block
--^ meta.statement.do.sql - meta.block
-- ^^^ meta.statement.do.sql meta.block.psql
--    ^^^^^^^^^^^^^^^ meta.statement.do.sql meta.block.psql meta.block.sql
--                   ^ meta.statement.do.sql meta.block.psql - meta.interpolation
--                    ^^^^^ meta.statement.do.sql meta.block.psql meta.interpolation.test
--                         ^^^^ meta.statement.do.sql meta.block.psql - meta.interpolation
--                             ^ - meta.statement - meta.block
--                    ^^^^^ meta.label-name.sql
