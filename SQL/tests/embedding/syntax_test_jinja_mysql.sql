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
--            ^^^^^^^ meta.database-name.sql
--                    ^^^^^^^ meta.table-name.sql
--                           ^^^ meta.table-name.sql
--                               ^^^^^ keyword.other.sql

-- tags around a table name
SELECT a FROM {% if x %} t {% endif %};
-- <- meta.statement.select.sql - meta.tag
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.tag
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
-- ^^ meta.statement.with.sql - meta.interpolation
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

-- outputs as <column name>s, <length> and <data type>
CREATE TABLE {{ t }} ({{ a }} INT DEFAULT 1, {{ b }} CHAR(1) NOT NULL, c VARCHAR({{ n }}), d_{{ i }} {{ type }} NOT NULL);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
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
--             ^^^^^^^ meta.database-name.sql
--                    ^ meta.database-name.sql punctuation.definition.identifier.end.sql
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
-- ^^ meta.statement.call.sql - meta.function-call - meta.tag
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

-- outputs in <alter table statement>s
ALTER TABLE {{ t }} ADD COLUMN {{ a }} INTEGER;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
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

-- outputs in <hexadecimal literal>s and <bit value literal>s
SELECT X'{{ x }}', B'{{ y }}', "{{ z }}";
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
-- ^^^^ meta.statement.select.sql - meta.string
--     ^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--       ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--              ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--               ^^ meta.statement.select.sql - meta.string
--                 ^^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                          ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                           ^^ meta.statement.select.sql - meta.string
--                             ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                                     ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                      ^ - meta.statement - meta.string
--       ^^^^^^^ string.quoted.single.sql
--              ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^^^^^^ string.quoted.single.sql
--                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                              ^^^^^^^ string.quoted.double.sql
--                                     ^ string.quoted.double.sql punctuation.definition.string.end.sql

-- outputs as <user variable>s
SET @{{ a }} = {{ x }}, @b_{{ i }} := @{{ c }};
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
-- ^^ meta.statement.set.sql - meta.interpolation
--   ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--          ^^^ meta.statement.set.sql - meta.interpolation
--             ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                    ^^^^^ meta.statement.set.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                                ^^^^^ meta.statement.set.sql - meta.interpolation
--                                     ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                                            ^ - meta.statement - meta.interpolation
--   ^^^^^^^ variable.other.sql
--           ^ keyword.operator.assignment.sql
--                    ^ punctuation.separator.sequence.sql
--                         ^^^^^^^ variable.other.sql
--                                 ^^ keyword.operator.assignment.sql
--                                     ^^^^^^^ variable.other.sql
--                                            ^ punctuation.terminator.statement.sql

-- outputs in names of <system variable>s
SET SESSION v_{{ x }} = {{ y }};
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--            ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                   ^^^ meta.statement.set.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                             ^ - meta.statement - meta.interpolation
--            ^^^^^^^ variable.other.sql
--                    ^ keyword.operator.assignment.sql
--                             ^ punctuation.terminator.statement.sql

-- output as <engine name> and <character set name>
CREATE TABLE t (a INT) ENGINE = {{ engine }} DEFAULT CHARSET = {{ charset }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                    ^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                              ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                          ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                                                             ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                                                          ^ - meta.statement - meta.interpolation - meta.table
--                              ^^^^^^^^^^^^ constant.other.sql
--                                           ^^^^^^^ variable.parameter.sql
--                                                             ^^^^^^^^^^^^^ constant.other.sql
--                                                                          ^ punctuation.terminator.statement.sql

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

-- ALTER TABLE t RENAME <placeholder>;
ALTER TABLE t RENAME {{ u }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                          ^ - meta.statement - meta.interpolation - meta.table
--                   ^^^^^^^ meta.table-name.sql
--                          ^ punctuation.terminator.statement.sql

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

-- ALTER TABLE t TABLESPACE = <placeholder>; (comments before names)
ALTER TABLE t TABLESPACE /* c */ = {{ s }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                 ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                        ^ - meta.statement - meta.interpolation - meta.table
--                                 ^^^^^^^ meta.other-name.sql
--                                        ^ punctuation.terminator.statement.sql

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

-- output as <language name>
CREATE LIBRARY l LANGUAGE /* c */ {{ language }} AS X'0061';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.library - meta.interpolation
-- ^^^^ meta.statement.create.sql - meta.library - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql - meta.interpolation
--                                ^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql meta.interpolation.test
--                                              ^^^^ meta.statement.create.sql meta.library.sql - meta.interpolation - meta.string
--                                                  ^^^^^^^ meta.statement.create.sql meta.library.sql meta.string.sql
--                                                         ^ - meta.statement - meta.library - meta.string
--                                ^^^^^^^^^^^^^^ constant.other.sql
--                                               ^^ keyword.operator.assignment.as.sql

-- CREATE PROCEDURE p () LANGUAGE <placeholder> BEGIN END; (comments before names)
CREATE PROCEDURE p () LANGUAGE /* c */ {{ language }} BEGIN END;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function - meta.block
-- ^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.block
--                   ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.parameters - meta.group - meta.interpolation
--                                     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql meta.interpolation.test - meta.block
--                                                   ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.interpolation
--                                                    ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                             ^ - meta.statement - meta.block - meta.function.body
--                                     ^^^^^^^^^^^^^^ constant.other.sql
--                                                    ^^^^^ keyword.other.verb.begin.sql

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
--   ^^^^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--          ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--             ^ - meta.statement - meta.function-call - meta.group
--   ^^^^^^^ support.function.sql

-- CALL <placeholder>(1); (comment before the name)
CALL /* c */ {{ t }}(1);
-- <- meta.statement.call.sql - meta.function-call
-- ^^^^^^^^^^ meta.statement.call.sql - meta.function-call - meta.interpolation
--           ^^^^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--                  ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                     ^ - meta.statement - meta.function-call - meta.group
--           ^^^^^^^ support.function.sql
--   ^^^^^^^ comment.block.sql

-- ALTER EVENT <placeholder> RENAME TO <placeholder>; (comments before names)
ALTER /* c */ EVENT /* c */ {{ e }} /* c */ RENAME /* c */ TO /* c */ {{ e2 }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.event - meta.interpolation
-- ^^^^^^^^^^^ meta.statement.alter.sql - meta.event - meta.interpolation
--            ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.event.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql - meta.interpolation
--                                                                    ^^^^^^^^ meta.statement.alter.sql meta.event.sql meta.interpolation.test
--                                                                            ^ - meta.statement - meta.event - meta.interpolation
--                          ^^^^^^^ meta.event-name.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                    ^^^^^^^^ meta.event-name.sql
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

-- ALTER TABLE <placeholder> DROP PARTITION <placeholder>, <placeholder>; (comments before names)
ALTER /* c */ TABLE /* c */ {{ t }} /* c */ DROP /* c */ PARTITION /* c */ {{ p1 }}, /* c */ {{ p2 }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^^^^^^^^^ meta.statement.alter.sql - meta.table
--            ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                         ^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                 ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                           ^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                                   ^ - meta.statement - meta.interpolation - meta.table
--                          ^^^^^^^ meta.table-name.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                         ^^^^^^^^ meta.partition-name.sql
--                                                                                 ^ punctuation.separator.sequence.sql
--                                                                                           ^^^^^^^^ meta.partition-name.sql
--                                                                                                   ^ punctuation.terminator.statement.sql

-- ALTER TABLE <placeholder> SECONDARY_LOAD PARTITION (<placeholder>, <placeholder>) GUIDED OFF, ALGORITHM = INPLACE; (comments before names)
ALTER /* c */ TABLE /* c */ {{ t }} /* c */ SECONDARY_LOAD /* c */ PARTITION ({{ p0 }}, /* c */ {{ p1 }}) GUIDED OFF, ALGORITHM = INPLACE;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^^^^^^^^^ meta.statement.alter.sql - meta.table
--            ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group.partitions - meta.interpolation
--                                                                           ^ meta.statement.alter.sql meta.table.sql meta.group.partitions.sql - meta.interpolation
--                                                                            ^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.partitions.sql meta.interpolation.test
--                                                                                    ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.partitions.sql - meta.interpolation
--                                                                                              ^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.partitions.sql meta.interpolation.test
--                                                                                                      ^ meta.statement.alter.sql meta.table.sql meta.group.partitions.sql - meta.interpolation
--                                                                                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group.partitions
--                                                                                                                                       ^ - meta.statement - meta.table
--                          ^^^^^^^ meta.table-name.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                            ^^^^^^^^ meta.partition-name.sql
--                                                                                    ^ punctuation.separator.sequence.sql
--                                                                                              ^^^^^^^^ meta.partition-name.sql
--                                                                                                      ^ punctuation.section.group.end.sql

-- ALTER PROCEDURE p USING (lib1, <placeholder>.lib2 AS a); (comments before names)
ALTER PROCEDURE p USING (lib1, /* c */ {{ db }}.lib2 AS a);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.function
-- ^^^ meta.statement.alter.sql - meta.function
--    ^^^^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.alter.sql meta.function.identifier.sql
--               ^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.function.identifier - meta.group
--                      ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql - meta.interpolation
--                                     ^^^^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql meta.interpolation.test
--                                             ^^^^^^^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql - meta.interpolation
--                                                        ^ - meta.statement - meta.function - meta.group
--                                     ^^^^^^^^ meta.database-name.sql
--                                             ^ punctuation.accessor.dot.sql

-- ALTER TABLE <placeholder> ALTER COLUMN <placeholder> SET DEFAULT 1, ADD <placeholder> INT; (comments before names)
ALTER TABLE /* c */ {{ t }} ALTER COLUMN /* c */ {{ c }} SET DEFAULT 1, ADD /* c */ {{ d }} INT;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                         ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                               ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                  ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                         ^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                             ^ - meta.statement - meta.table
--                  ^^^^^^^ meta.table-name.sql
--                          ^^^^^ keyword.other.verb.sql
--                                               ^^^^^^^ meta.column-name.sql
--                                                       ^^^ keyword.other.verb.sql
--                                                                                  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                          ^^^ storage.type.sql

-- ALTER TABLE t ADD FULLTEXT f (a), ADD UNIQUE u (a), ADD SPATIAL <placeholder> (a); (comments before names)
ALTER TABLE t ADD FULLTEXT f (a), ADD UNIQUE u (a), ADD SPATIAL /* c */ {{ s }} (a);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                           ^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                              ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                                             ^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                                ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group - meta.interpolation
--                                                                      ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                             ^ meta.statement.alter.sql meta.table.sql - meta.group - meta.interpolation
--                                                                              ^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                                                                 ^ - meta.statement - meta.group - meta.table
--                                                                      ^^^^^^^ meta.index-name.sql
--                                                                              ^ punctuation.section.group.begin.sql

-- ALTER TABLE t DROP COLUMN comment, DROP <placeholder>; (comments before names)
ALTER TABLE t DROP COLUMN comment, DROP /* c */ {{ engine }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                              ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                          ^ - meta.statement - meta.interpolation - meta.table
--                                              ^^^^^^^^^^^^ meta.column-name.sql
--                                                          ^ punctuation.terminator.statement.sql

-- ALTER TABLE t MODIFY <placeholder> int STORAGE MEMORY, ADD d int AUTO_INCREMENT COLUMN_FORMAT DYNAMIC; (comments before names)
ALTER TABLE t MODIFY /* c */ {{ c }} int STORAGE MEMORY, ADD d int AUTO_INCREMENT COLUMN_FORMAT DYNAMIC;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                                     ^ - meta.statement - meta.table
--                           ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                   ^^^ storage.type.sql

-- CACHE INDEX pt PARTITION (<placeholder>, p1) IN kc; (comments before names)
CACHE INDEX pt PARTITION (/* c */ {{ p0 }}, p1) IN kc;
-- <- meta.statement.cache.sql keyword.other.verb.sql - meta.group.partitions
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cache.sql - meta.group.partitions
--                       ^^^^^^^^^ meta.statement.cache.sql meta.group.partitions.sql - meta.interpolation
--                                ^^^^^^^^ meta.statement.cache.sql meta.group.partitions.sql meta.interpolation.test
--                                        ^^^^^ meta.statement.cache.sql meta.group.partitions.sql - meta.interpolation
--                                             ^^^^^^ meta.statement.cache.sql - meta.group.partitions
--                                                   ^ - meta.statement
--                                ^^^^^^^^ meta.partition-name.sql
--                                        ^ punctuation.separator.sequence.sql

-- CREATE LIBRARY <placeholder> LANGUAGE JAVASCRIPT AS $$ export const a = 1 $$; (comments before names)
CREATE /* c */ LIBRARY /* c */ {{ lib1 }} LANGUAGE JAVASCRIPT AS $$ export const a = 1 $$;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.library - meta.block - meta.interpolation
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.library - meta.block - meta.interpolation
--             ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql - meta.interpolation - meta.block
--                             ^^^^^^^^^^ meta.statement.create.sql meta.library.sql meta.interpolation.test - meta.block
--                                       ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql - meta.interpolation - meta.block
--                                                               ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql meta.block.mysql
--                                                                                       ^ - meta.statement - meta.library - meta.block
--                             ^^^^^^^^^^ entity.name.struct.other.sql
--                                        ^^^^^^^^ variable.parameter.sql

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

-- CREATE TABLE <placeholder> (INDEX <placeholder> (a), <placeholder> int, KEY (a)); (comments before names)
CREATE /* c */ TABLE /* c */ {{ t }} (INDEX /* c */ {{ ix }} (a), /* c */ {{ a }} int, KEY (a));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                  ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                                   ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                  ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                          ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                           ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                              ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                        ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                               ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                         ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                            ^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                             ^ - meta.statement - meta.group - meta.table
--                           ^^^^^^^ entity.name.struct.table.sql
--                                   ^ punctuation.section.group.begin.sql
--                                                  ^^^^^^^^ meta.index-name.sql
--                                                           ^ punctuation.section.group.begin.sql
--                                                                        ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                ^^^ storage.type.sql

-- CREATE TABLE <placeholder> (UNIQUE KEY (a, JOIN), <placeholder> INT); (comments before names)
CREATE /* c */ TABLE /* c */ {{ t }} (UNIQUE /* c */ KEY (a, /* c */ JOIN), /* c */ {{ c }} INT);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                  ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                                   ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                       ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                        ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                  ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                                         ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                              ^ - meta.statement - meta.group - meta.table
--                           ^^^^^^^ entity.name.struct.table.sql
--                                   ^ punctuation.section.group.begin.sql
--                                                                                  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                          ^^^ storage.type.sql

-- CREATE MASKING POLICY p (<placeholder>) CASE WHEN CURRENT_USER_IN('u1'@'%', u2@localhost) THEN x ELSE 'x' END; (comments before names)
CREATE MASKING POLICY p (/* c */ {{ x }}) CASE WHEN CURRENT_USER_IN('u1'@'%', u2@localhost) THEN x ELSE 'x' END;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.policy - meta.function - meta.group
-- ^^^^ meta.statement.create.sql - meta.policy - meta.function - meta.group
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql - meta.group - meta.function
--                      ^^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                               ^^^^^^^ meta.statement.create.sql meta.policy.sql meta.function.parameters.sql meta.group.sql meta.interpolation.test
--                                      ^ meta.statement.create.sql meta.policy.sql meta.function.parameters.sql meta.group.sql - meta.interpolation
--                                       ^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql - meta.group - meta.function-call - meta.function
--                                                  ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.function-call.identifier.sql - meta.group - meta.function
--                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.function-call.arguments.sql meta.group.sql - meta.function
--                                                                                         ^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql - meta.function-call - meta.group - meta.string - meta.function
--                                                                                                      ^^^ meta.statement.create.sql meta.policy.sql meta.string.sql - meta.function
--                                                                                                         ^^^^ meta.statement.create.sql meta.policy.sql - meta.string - meta.function
--                                                                                                             ^ - meta.statement - meta.policy
--                               ^^^^^^^ variable.parameter.sql
--                                      ^ punctuation.section.group.end.sql

-- CREATE MASKING POLICY p (x) CASE WHEN CURRENT_USER_IN('u1'@'%', <placeholder>@localhost) THEN x ELSE 'x' END; (comments before names)
CREATE MASKING POLICY p (x) CASE WHEN CURRENT_USER_IN('u1'@'%', /* c */ {{ u2 }}@localhost) THEN x ELSE 'x' END;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.policy - meta.function - meta.group
-- ^^^^ meta.statement.create.sql - meta.policy - meta.function - meta.group
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql - meta.group - meta.function
--                      ^^^ meta.statement.create.sql meta.policy.sql meta.function.parameters.sql meta.group.sql
--                         ^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql - meta.group - meta.function-call - meta.function
--                                    ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.function-call.identifier.sql - meta.group - meta.function
--                                                   ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation - meta.function
--                                                                      ^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test - meta.function
--                                                                              ^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation - meta.function
--                                                                                         ^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql - meta.function-call - meta.group - meta.string - meta.function
--                                                                                                      ^^^ meta.statement.create.sql meta.policy.sql meta.string.sql - meta.function
--                                                                                                         ^^^^ meta.statement.create.sql meta.policy.sql - meta.string - meta.function
--                                                                                                             ^ - meta.statement - meta.policy
--                                                                      ^^^^^^^^ meta.role-name.sql
--                                                                              ^ meta.role-name.sql punctuation.accessor.at.sql

-- CREATE TABLE <placeholder> (<placeholder> int) TABLESPACE <placeholder> STORAGE ENGINE = <placeholder>; (comments before names)
CREATE TABLE /* c */ {{ t }} (/* c */ {{ a }} int) TABLESPACE /* c */ {{ ts }} STORAGE ENGINE = /* c */ {{ InnoDB }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                          ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                           ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                    ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                           ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                                                                    ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--                                                                                                      ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                                                                                                  ^ - meta.statement - meta.interpolation - meta.table
--                   ^^^^^^^ entity.name.struct.table.sql
--                           ^ punctuation.section.group.begin.sql
--                                    ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                            ^^^ storage.type.sql
--                                                                    ^^^^^^^^ meta.other-name.sql
--                                                                             ^^^^^^^ variable.parameter.sql
--                                                                                                      ^^^^^^^^^^^^ constant.other.sql
--                                                                                                                  ^ punctuation.terminator.statement.sql

-- CREATE TABLE t (a INT, FOREIGN KEY <placeholder> (a) REFERENCES u (b), FOREIGN KEY (a) REFERENCES v (b)); (comments before names)
CREATE TABLE t (a INT, FOREIGN KEY /* c */ {{ fk }} (a) REFERENCES u (b), FOREIGN KEY (a) REFERENCES v (b));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                         ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                 ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                  ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                   ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                      ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                    ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                       ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                                     ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                                        ^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                                         ^ - meta.statement - meta.group - meta.table
--                                         ^^^^^^^^ meta.index-name.sql
--                                                  ^ punctuation.section.group.begin.sql

-- CREATE TABLE t (a int) CHARSET = latin1 COLLATE <placeholder>; (comments before names)
CREATE TABLE t (a int) CHARSET = latin1 COLLATE /* c */ {{ latin1_bin }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                                                      ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                                                      ^ - meta.statement - meta.interpolation - meta.table
--                                                      ^^^^^^^^^^^^^^^^ constant.other.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- CREATE TABLE t (a int) ENGINE=MERGE UNION=(<placeholder>,t2) INSERT_METHOD=LAST; (comments before names)
CREATE TABLE t (a int) ENGINE=MERGE UNION=(/* c */ {{ t1 }},t2) INSERT_METHOD=LAST;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                    ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.sequence.tables - meta.interpolation
--                                        ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.sequence.tables.sql - meta.interpolation - meta.group
--                                                 ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.sequence.tables.sql meta.interpolation.test
--                                                         ^^^^ meta.statement.create.sql meta.table.sql meta.sequence.tables.sql - meta.interpolation
--                                                             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.sequence.tables - meta.interpolation
--                                                                                ^ - meta.statement - meta.table
--                                                 ^^^^^^^^ meta.table-name.sql
--                                                         ^ punctuation.separator.sequence.sql

-- CREATE TABLE t (a int) PARTITION BY HASH(a) (PARTITION <placeholder> ENGINE=MERGE); (comments before names)
CREATE TABLE t (a int) PARTITION BY HASH(a) (PARTITION /* c */ {{ p0 }} ENGINE=MERGE);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                    ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                      ^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                         ^ meta.statement.create.sql meta.table.sql - meta.group
--                                          ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql - meta.interpolation
--                                                             ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql meta.interpolation.test
--                                                                     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql - meta.interpolation
--                                                                                   ^ - meta.statement - meta.group.partitions - meta.table
--                                                             ^^^^^^^^ entity.name.struct.partition.sql
--                                                                      ^^^^^^ variable.parameter.sql

-- CREATE TABLE t (a int) SECONDARY_ENGINE = <placeholder>; (comments before names)
CREATE TABLE t (a int) SECONDARY_ENGINE = /* c */ {{ rapid }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                                                ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                                                           ^ - meta.statement - meta.interpolation - meta.table
--                                                ^^^^^^^^^^^ constant.other.sql
--                                                           ^ punctuation.terminator.statement.sql

-- CREATE TABLESPACE ts USE LOGFILE GROUP <placeholder> EXTENT_SIZE 1M INITIAL_SIZE 256m MAX_SIZE = 1G; (comments before names)
CREATE TABLESPACE ts USE LOGFILE GROUP /* c */ {{ lg }} EXTENT_SIZE 1M INITIAL_SIZE 256m MAX_SIZE = 1G;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.tablespace - meta.interpolation
-- ^^^^ meta.statement.create.sql - meta.tablespace - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.tablespace.sql - meta.interpolation
--                                             ^^^^^^^^ meta.statement.create.sql meta.tablespace.sql meta.interpolation.test
--                                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.tablespace.sql - meta.interpolation
--                                                                                                    ^ - meta.statement - meta.tablespace
--                                             ^^^^^^^^ meta.other-name.sql
--                                                      ^^^^^^^^^^^ variable.parameter.sql

-- DECLARE EXIT HANDLER FOR <placeholder>; (comments before names)
DECLARE EXIT HANDLER FOR /* c */ {{ dup }};
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.interpolation
--                               ^^^^^^^^^ meta.statement.declare.sql meta.interpolation.test
--                                        ^ - meta.statement - meta.interpolation
--                               ^^^^^^^^^ variable.other.sql
--                                        ^ punctuation.terminator.statement.sql

-- DECLARE LOCAL TEMPORARY TABLE <placeholder> ( a INTEGER); (comments before names)
DECLARE LOCAL TEMPORARY TABLE /* c */ {{ tmp }} ( a INTEGER ) ;
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.interpolation
--                                    ^^^^^^^^^ meta.statement.declare.sql meta.interpolation.test
--                                             ^ meta.statement.declare.sql - meta.group - meta.interpolation
--                                              ^^^^^^^^^^^^^ meta.statement.declare.sql meta.group.sql
--                                                           ^ meta.statement.declare.sql - meta.group
--                                                            ^ - meta.statement
--                                    ^^^^^^^^^ support.type.sql
--                                              ^ punctuation.section.group.begin.sql

-- DESC City <placeholder>; (comments before names)
DESC City /* c */ {{ Name }} ;
-- <- meta.statement.explain.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.interpolation
--                ^^^^^^^^^^ meta.statement.explain.sql meta.interpolation.test
--                          ^ meta.statement.explain.sql - meta.interpolation
--                           ^ - meta.statement
--                ^^^^^^^^^^ meta.column-name.sql
--                           ^ punctuation.terminator.statement.sql

-- FLUSH TABLE <placeholder> FOR EXPORT; (comments before names)
FLUSH TABLE /* c */ {{ t1 }} FOR EXPORT;
-- <- meta.statement.flush.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^ meta.statement.flush.sql - meta.interpolation
--                  ^^^^^^^^ meta.statement.flush.sql meta.interpolation.test
--                          ^^^^^^^^^^^ meta.statement.flush.sql - meta.interpolation
--                                     ^ - meta.statement
--                  ^^^^^^^^ meta.table-name.sql
--                           ^^^ keyword.other.sql

-- HANDLER h READ <placeholder>; (comments before names)
HANDLER h READ /* c */ {{ idx }};
-- <- meta.statement.handler.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.handler.sql - meta.interpolation
--                     ^^^^^^^^^ meta.statement.handler.sql meta.interpolation.test
--                              ^ - meta.statement - meta.interpolation
--                     ^^^^^^^^^ meta.index-name.sql
--                              ^ punctuation.terminator.statement.sql

-- REPLACE LOW_PRIORITY INTO t SET <placeholder> = 1; (comments before names)
REPLACE LOW_PRIORITY INTO t SET /* c */ {{ a }} = 1;
-- <- meta.statement.replace.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.replace.sql - meta.interpolation
--                                      ^^^^^^^ meta.statement.replace.sql meta.interpolation.test
--                                             ^^^^ meta.statement.replace.sql - meta.interpolation
--                                                 ^ - meta.statement
--                                      ^^^^^^^ meta.column-name.sql
--                                              ^ keyword.operator.assignment.sql

-- ROLLBACK TO <placeholder>; (comments before names)
ROLLBACK TO /* c */ {{ sp1 }};
-- <- meta.block.sql meta.statement.rollback.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.rollback.sql - meta.interpolation
--                  ^^^^^^^^^ meta.block.sql meta.statement.rollback.sql meta.interpolation.test
--                           ^ - meta.statement - meta.interpolation
--                  ^^^^^^^^^ meta.savepoint-name.sql
--                           ^ punctuation.terminator.statement.sql

-- SELECT * FROM (<placeholder>, t2); (comments before names)
SELECT * FROM (/* c */ {{ t1 }}, t2);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.group
--            ^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                     ^^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                             ^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                  ^ - meta.statement - meta.group
--                     ^^^^^^^^ meta.table-name.sql
--                             ^ punctuation.separator.sequence.sql

-- SELECT a FROM t USE INDEX (<placeholder>); (comments before names)
SELECT a FROM t USE INDEX (/* c */ {{ i }});
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                        ^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                 ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                        ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                         ^ - meta.statement - meta.group
--                                 ^^^^^^^ meta.index-name.sql
--                                        ^ punctuation.section.group.end.sql

-- SELECT a INTO <placeholder>, y FROM t; (comments before names)
SELECT a INTO /* c */ {{ x }}, y FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                           ^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                     ^ - meta.statement
--                    ^^^^^^^ variable.other.sql
--                           ^ punctuation.separator.sequence.sql

-- SET DEFAULT ROLE <placeholder>, r2 TO u; (comments before names)
SET DEFAULT ROLE /* c */ {{ r1 }}, r2 TO u;
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--                       ^^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                               ^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--                                        ^ - meta.statement
--                       ^^^^^^^^ meta.role-name.sql
--                               ^ punctuation.separator.sequence.sql

-- SET NAMES <placeholder> COLLATE utf8mb4_bin; (comments before names)
SET NAMES /* c */ {{ utf8mb4 }} COLLATE utf8mb4_bin;
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--                ^^^^^^^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                             ^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--                                                 ^ - meta.statement
--                ^^^^^^^^^^^^^ constant.other.sql
--                              ^^^^^^^ keyword.other.sql

-- SHOW OPEN TABLES FROM <placeholder>; (comments before names)
SHOW OPEN TABLES FROM /* c */ {{ db }};
-- <- meta.statement.show.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql - meta.interpolation
--                            ^^^^^^^^ meta.statement.show.sql meta.interpolation.test
--                                    ^ - meta.statement - meta.interpolation
--                            ^^^^^^^^ meta.database-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- SHOW REPLICA STATUS FOR CHANNEL <placeholder>; (comments before names)
SHOW REPLICA STATUS FOR CHANNEL /* c */ {{ c }};
-- <- meta.statement.show.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql - meta.interpolation
--                                      ^^^^^^^ meta.statement.show.sql meta.interpolation.test
--                                             ^ - meta.statement - meta.interpolation
--                                      ^^^^^^^ meta.other-name.sql
--                                             ^ punctuation.terminator.statement.sql

-- TRUNCATE <placeholder>; (comments before names)
TRUNCATE /* c */ {{ t1 }};
-- <- meta.statement.truncate.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^^^^^ meta.statement.truncate.sql - meta.interpolation
--               ^^^^^^^^ meta.statement.truncate.sql meta.interpolation.test
--                       ^ - meta.statement - meta.interpolation
--               ^^^^^^^^ meta.table-name.sql
--                       ^ punctuation.terminator.statement.sql

-- ALTER TABLE t CHANGE <placeholder> <placeholder> INT;
ALTER TABLE t CHANGE {{ a }} {{ b }} INT;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                   ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                          ^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                  ^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                      ^ - meta.statement - meta.table
--                   ^^^^^^^ meta.column-name.sql
--                           ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                   ^^^ storage.type.sql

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
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.library - meta.block
-- ^^^^ meta.statement.create.sql - meta.library - meta.block
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql - meta.block
--                                              ^^^ meta.statement.create.sql meta.library.sql meta.block.mysql
--                                                 ^ - meta.statement - meta.library - meta.block
--                        ^^^^^^^ comment.block.test
--                                ^^^^^^^^^^ constant.other.sql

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
--                    ^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.sequence.tables
--                           ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.sequence.tables.sql - meta.group
--                                           ^ - meta.statement - meta.table - meta.sequence.tables
--                            ^^^^^^^ comment.block.test
--                                    ^^ meta.table-name.sql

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

-- SET SESSION <placeholder> = 1, b = 2;
SET SESSION {{ a }} = 1, b = 2;
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--          ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                 ^^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--                            ^ - meta.statement
--          ^^^^^^^ variable.other.sql
--                  ^ keyword.operator.assignment.sql

-- SET @@global.<placeholder> = 1;
SET @@global.{{ a }} = 1;
-- <- meta.statement.set.sql keyword.other.verb.sql - meta.interpolation
-- ^^^^^^^^^^ meta.statement.set.sql - meta.interpolation
--           ^^^^^^^ meta.statement.set.sql meta.interpolation.test
--                  ^^^^ meta.statement.set.sql - meta.interpolation
--                      ^ - meta.statement
--           ^^^^^^^ variable.other.member.sql
--                   ^ keyword.operator.assignment.sql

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
-- ^^^^ meta.statement.drop.sql meta.view.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.view.sql meta.other-name.sql meta.interpolation.test
-- ^^^^ meta.statement.drop.sql meta.view.sql meta.interpolation.test
--     ^ - meta.statement - meta.view - meta.interpolation

-- DROP TRIGGER <placeholder>; (words on several lines)
DROP
TRIGGER
/* c */
-- <- meta.statement.drop.sql meta.trigger.sql
-- ^^^^ meta.statement.drop.sql meta.trigger.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.trigger.sql meta.other-name.sql meta.interpolation.test
-- ^^^^ meta.statement.drop.sql meta.trigger.sql meta.interpolation.test
--     ^ - meta.statement - meta.trigger - meta.interpolation

-- DROP SEQUENCE <placeholder>; (words on several lines)
DROP
SEQUENCE
/* c */
-- <- meta.statement.drop.sql meta.sequence.sql
-- ^^^^ meta.statement.drop.sql meta.sequence.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.sequence.sql meta.other-name.sql meta.interpolation.test
-- ^^^^ meta.statement.drop.sql meta.sequence.sql meta.interpolation.test
--     ^ - meta.statement - meta.sequence - meta.interpolation

-- ALTER VIEW <placeholder> AS SELECT 1; (words on several lines)
ALTER
VIEW
/* c */
-- <- meta.statement.alter.sql meta.view.sql
-- ^^^^ meta.statement.alter.sql meta.view.sql
-- ^^^^ comment.block.sql
{{ t }} AS SELECT 1;
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql meta.interpolation.test
-- ^^^^ meta.statement.alter.sql meta.view.sql meta.interpolation.test - meta.statement.select
--     ^^^^ meta.statement.alter.sql meta.view.sql - meta.interpolation - meta.statement.select
--         ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                 ^ - meta.statement - meta.view

-- CREATE SCHEMA <placeholder>; (words on several lines)
CREATE
SCHEMA
/* c */
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql meta.interpolation.test
-- ^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--     ^ - meta.statement - meta.schema - meta.interpolation

-- CREATE DATABASE <placeholder>; (words on several lines)
CREATE
DATABASE
/* c */
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.struct.database.sql meta.interpolation.test
-- ^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--     ^ - meta.statement - meta.schema - meta.interpolation

-- ALTER DATABASE <placeholder> SET x = 1; (words on several lines)
ALTER
DATABASE
/* c */
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }} SET x = 1;
-- <- meta.statement.alter.sql meta.schema.sql meta.database-name.sql meta.interpolation.test
-- ^^^^ meta.statement.alter.sql meta.schema.sql meta.interpolation.test
--     ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.interpolation
--               ^ - meta.statement - meta.schema

-- USE <placeholder>; (words on several lines)
USE
/* c */
-- <- meta.statement.use.sql
-- ^^^^ meta.statement.use.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.use.sql meta.database-name.sql meta.interpolation.test
-- ^^^^ meta.statement.use.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- CREATE INDEX <placeholder> ON t (a); (words on several lines)
CREATE
INDEX
/* c */
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^ meta.statement.create.sql meta.index.sql
-- ^^^^ comment.block.sql
{{ t }} ON t (a);
-- <- meta.statement.create.sql meta.index.sql entity.name.struct.index.sql meta.interpolation.test
-- ^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test - meta.group
--     ^^^^^^ meta.statement.create.sql meta.index.sql - meta.interpolation - meta.group
--           ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--              ^ - meta.statement - meta.index - meta.group

-- DROP INDEX <placeholder>; (words on several lines)
DROP
INDEX
/* c */
-- <- meta.statement.drop.sql meta.index.sql
-- ^^^^ meta.statement.drop.sql meta.index.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.drop.sql meta.index.sql meta.index-name.sql meta.interpolation.test
-- ^^^^ meta.statement.drop.sql meta.index.sql meta.interpolation.test
--     ^ - meta.statement - meta.index - meta.interpolation

-- GRANT SELECT ON <placeholder> TO u; (words on several lines)
GRANT
SELECT
ON
/* c */
-- <- meta.statement.grant.sql
-- ^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{{ t }} TO u;
-- <- meta.statement.grant.sql meta.table-name.sql meta.interpolation.test
-- ^^^^ meta.statement.grant.sql meta.interpolation.test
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
-- ^^^^ meta.statement.grant.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.grant.sql meta.role-name.sql meta.interpolation.test
-- ^^^^ meta.statement.grant.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- SET ROLE <placeholder>; (words on several lines)
SET
ROLE
/* c */
-- <- meta.statement.set.sql
-- ^^^^ meta.statement.set.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.set.sql meta.role-name.sql meta.interpolation.test
-- ^^^^ meta.statement.set.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- DESCRIBE <placeholder>; (words on several lines)
DESCRIBE
/* c */
-- <- meta.statement.explain.sql
-- ^^^^ meta.statement.explain.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.explain.sql meta.table-name.sql meta.interpolation.test
-- ^^^^ meta.statement.explain.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- LOCK TABLE <placeholder>; (words on several lines)
LOCK
TABLE
/* c */
-- <- meta.statement.lock.sql
-- ^^^^ meta.statement.lock.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.lock.sql meta.table-name.sql meta.interpolation.test
-- ^^^^ meta.statement.lock.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

-- CALL <placeholder>(1); (words on several lines)
CALL
/* c */
-- <- meta.statement.call.sql
-- ^^^^ meta.statement.call.sql
-- ^^^^ comment.block.sql
{{ t }}(1);
-- <- meta.statement.call.sql meta.function-call.identifier.sql support.function.sql meta.interpolation.test
-- ^^^^ meta.statement.call.sql meta.function-call.identifier.sql meta.interpolation.test - meta.group
--     ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--        ^ - meta.statement - meta.function-call - meta.group

-- CALL ... : outputs as aliases of a library in <routine> USING
ALTER PROCEDURE p USING (lib1 AS /* c */ {{a}});
-- <- meta.statement.alter.sql - meta.function
-- ^^^ meta.statement.alter.sql - meta.function
--    ^^^^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.alter.sql meta.function.identifier.sql
--               ^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.group - meta.function.identifier
--                      ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql - meta.interpolation
--                                       ^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql meta.interpolation.test
--                                            ^ meta.statement.alter.sql meta.function.sql meta.group.sql - meta.interpolation
--                                             ^ - meta.statement - meta.function - meta.group
--                                       ^^^^^ meta.other-name.sql

-- END LOOP <output> : outputs as <ending label>s
CREATE PROCEDURE p() BEGIN LOOP SET x = 1; END LOOP {{l}}; END;
-- <- meta.statement.create.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.group - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.function.identifier
--                  ^ meta.statement.create.sql meta.function.sql - meta.group - meta.block - meta.function.parameters - meta.function.body
--                   ^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.loop
--                         ^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.loop.sql
--                             ^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.loop - meta.statement.set
--                              ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                                       ^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.interpolation - meta.statement.set
--                                                  ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.interpolation.test
--                                                       ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.interpolation
--                                                            ^ - meta.statement - meta.block - meta.function.body
--                                                  ^^^^^ meta.label-name.sql

-- outputs as library aliases without AS
ALTER PROCEDURE p USING (lib1 {{a}});
-- <- meta.statement.alter.sql - meta.function
-- ^^^ meta.statement.alter.sql - meta.function
--    ^^^^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.alter.sql meta.function.identifier.sql
--               ^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.group - meta.function.identifier
--                      ^^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql - meta.interpolation
--                            ^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql meta.interpolation.test
--                                 ^ meta.statement.alter.sql meta.function.sql meta.group.sql - meta.interpolation
--                                  ^ - meta.statement - meta.function - meta.group
--                            ^^^^^ meta.other-name.sql

-- a comment in front of AS <table alias> of a library
ALTER PROCEDURE p USING (lib1 /* c */ AS {{a}});
-- <- meta.statement.alter.sql - meta.function
-- ^^^ meta.statement.alter.sql - meta.function
--    ^^^^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.alter.sql meta.function.identifier.sql
--               ^^^^^^^ meta.statement.alter.sql meta.function.sql - meta.group - meta.function.identifier
--                      ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql - meta.interpolation
--                                       ^^^^^ meta.statement.alter.sql meta.function.sql meta.group.sql meta.interpolation.test
--                                            ^ meta.statement.alter.sql meta.function.sql meta.group.sql - meta.interpolation
--                                             ^ - meta.statement - meta.function - meta.group
--                            ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                    ^^ keyword.operator.assignment.as.sql
--                                       ^^^^^ meta.other-name.sql
