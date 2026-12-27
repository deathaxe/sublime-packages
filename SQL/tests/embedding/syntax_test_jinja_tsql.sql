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
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table - meta.parens
--^^^^^ meta.statement.create.sql - meta.table - meta.parens
--     ^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation - meta.parens
--           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test - meta.parens
--                  ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation - meta.parens
--                   ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation - meta.parens
--                    ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test - meta.parens
--                           ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation - meta.parens
--                                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test - meta.parens
--                                                  ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation - meta.parens
--                                                       ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql - meta.interpolation
--                                                          ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation - meta.parens
--                                                                              ^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql - meta.interpolation
--                                                                               ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql meta.interpolation.test
--                                                                                      ^ meta.statement.create.sql meta.table.sql meta.group.sql meta.parens.sql - meta.interpolation
--                                                                                       ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation - meta.parens
--                                                                                           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test - meta.parens
--                                                                                                  ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation - meta.parens
--                                                                                                   ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test - meta.parens
--                                                                                                             ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation - meta.parens
--                                                                                                                       ^ - meta.statement - meta.group - meta.table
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
ALTER TABLE {{ t }} ADD {{ a }} INTEGER;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                 ^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                             ^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                     ^ - meta.statement - meta.table
--          ^^^^^^^ meta.table-name.sql
--                  ^^^ keyword.other.verb.sql
--                      ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                              ^^^^^^^ storage.type.sql

-- ALTER TABLE t DROP COLUMN <placeholder>;
ALTER TABLE t DROP COLUMN {{ a }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                        ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                               ^ - meta.statement - meta.interpolation - meta.table
--                        ^^^^^^^ meta.column-name.sql
--                               ^ punctuation.terminator.statement.sql

-- <alter column clause> ::= ALTER COLUMN <column name> <data type>
ALTER TABLE t ALTER COLUMN {{ a }} /* c */ {{ type }} NULL;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                ^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                         ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                   ^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                        ^ - meta.statement - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.verb.sql
--                  ^^^^^^ keyword.other.noun.sql
--                         ^^ meta.column-name.sql punctuation.section.interpolation.begin.test
--                            ^ meta.column-name.sql
--                              ^^ meta.column-name.sql punctuation.section.interpolation.end.test
--                                 ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                    ^ comment.block.sql
--                                      ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                         ^^ support.type.sql punctuation.section.interpolation.begin.test
--                                            ^^^^ support.type.sql
--                                                 ^^ support.type.sql punctuation.section.interpolation.end.test
--                                                    ^^^^ constant.language.null.sql
--                                                        ^ punctuation.terminator.statement.sql

-- <xml type> ::= XML [ ( [ CONTENT | DOCUMENT ] <schema collection name> ) ]
DECLARE @x xml (/* c */ {{ c }});
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.parens
--^^^^^^^^^^^^^ meta.statement.declare.sql - meta.parens
--             ^^^^^^^^^ meta.statement.declare.sql meta.parens.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.declare.sql meta.parens.sql meta.interpolation.test
--                             ^ meta.statement.declare.sql meta.parens.sql - meta.interpolation
--                              ^ - meta.statement - meta.parens
--^^^^^ keyword.declaration.sql
--      ^ variable.other.declaration.sql punctuation.definition.variable.tsql
--       ^ variable.other.declaration.sql
--         ^^^ storage.type.sql
--             ^ punctuation.definition.parens.begin.sql
--              ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                 ^ comment.block.sql
--                   ^^ comment.block.sql punctuation.definition.comment.end.sql
--                      ^^ meta.other-name.sql punctuation.section.interpolation.begin.test
--                         ^ meta.other-name.sql
--                           ^^ meta.other-name.sql punctuation.section.interpolation.end.test
--                             ^ punctuation.definition.parens.end.sql
--                              ^ punctuation.terminator.statement.sql

-- <default constraint> ::= DEFAULT <expression> FOR <column name>
ALTER TABLE t ADD DEFAULT 0 FOR /* c */ {{ a }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                      ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                             ^ - meta.statement - meta.interpolation - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.verb.sql
--                ^^^^^^^ keyword.other.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^^^ keyword.other.sql
--                              ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                 ^ comment.block.sql
--                                   ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                      ^^ meta.column-name.sql punctuation.section.interpolation.begin.test
--                                         ^ meta.column-name.sql
--                                           ^^ meta.column-name.sql punctuation.section.interpolation.end.test
--                                             ^ punctuation.terminator.statement.sql

-- <check action> ::= { CHECK | NOCHECK } CONSTRAINT { ALL | <constraint name> [ , ... ] }
ALTER TABLE t NOCHECK CONSTRAINT /* c */ {{ a }}, /* c */ {{ b }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                       ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                              ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                        ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                               ^ - meta.statement - meta.interpolation - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ meta.table-name.sql
--            ^^^^^^^ keyword.other.verb.sql
--                    ^^^^^^^^^^ keyword.other.noun.sql
--                               ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                  ^ comment.block.sql
--                                    ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                       ^^ meta.constraint-name.sql punctuation.section.interpolation.begin.test
--                                          ^ meta.constraint-name.sql
--                                            ^^ meta.constraint-name.sql punctuation.section.interpolation.end.test
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                   ^ comment.block.sql
--                                                     ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                                        ^^ meta.constraint-name.sql punctuation.section.interpolation.begin.test
--                                                           ^ meta.constraint-name.sql
--                                                             ^^ meta.constraint-name.sql punctuation.section.interpolation.end.test
--                                                               ^ punctuation.terminator.statement.sql

-- <alter index clause> ::= ALTER INDEX <index name> REBUILD, <table index> ::= INDEX <index name> ...
ALTER TABLE t ALTER INDEX /* c */ {{ i }} REBUILD;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                       ^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                               ^ - meta.statement - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.verb.sql
--                  ^^^^^ keyword.other.noun.sql
--                        ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                           ^ comment.block.sql
--                             ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                ^^ meta.index-name.sql punctuation.section.interpolation.begin.test
--                                   ^ meta.index-name.sql
--                                     ^^ meta.index-name.sql punctuation.section.interpolation.end.test
--                                        ^^^^^^^ keyword.other.verb.sql
--                                               ^ punctuation.terminator.statement.sql
ALTER TABLE t ADD INDEX /* c */ {{ i }} (/* c */ {{ a }});
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                     ^ meta.statement.alter.sql meta.table.sql - meta.group - meta.interpolation
--                                      ^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.interpolation
--                                               ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                      ^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                       ^ - meta.statement - meta.group - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.verb.sql
--                ^^^^^ keyword.other.noun.sql
--                      ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                         ^ comment.block.sql
--                           ^^ comment.block.sql punctuation.definition.comment.end.sql
--                              ^^ meta.index-name.sql punctuation.section.interpolation.begin.test
--                                 ^ meta.index-name.sql
--                                   ^^ meta.index-name.sql punctuation.section.interpolation.end.test
--                                      ^ punctuation.section.group.begin.sql
--                                       ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                          ^ comment.block.sql
--                                            ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                               ^^ punctuation.section.interpolation.begin.test
--                                                    ^^ punctuation.section.interpolation.end.test
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.terminator.statement.sql

-- ALTER TABLE t DROP <placeholder> , <placeholder>, COLUMN <placeholder> , <placeholder> , INDEX <placeholder> , <placeholder> ; (comments before names)
ALTER TABLE t DROP /* c */ {{ a }}, /* c */ {{ b }}, COLUMN {{ c }}, /* c */ {{ d }}, INDEX {{ e }}, /* c */ {{ f }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                 ^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                 ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                           ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                  ^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                          ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                                 ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                                                                                           ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                                                                                                  ^ - meta.statement - meta.interpolation - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.verb.sql
--                 ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                    ^ comment.block.sql
--                      ^^ comment.block.sql punctuation.definition.comment.end.sql
--                         ^^ meta.constraint-name.sql punctuation.section.interpolation.begin.test
--                            ^ meta.constraint-name.sql
--                              ^^ meta.constraint-name.sql punctuation.section.interpolation.end.test
--                                ^ punctuation.separator.sequence.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                     ^ comment.block.sql
--                                       ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                          ^^ meta.constraint-name.sql punctuation.section.interpolation.begin.test
--                                             ^ meta.constraint-name.sql
--                                               ^^ meta.constraint-name.sql punctuation.section.interpolation.end.test
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^^^^^^ keyword.other.noun.sql
--                                                          ^^ meta.column-name.sql punctuation.section.interpolation.begin.test
--                                                             ^ meta.column-name.sql
--                                                               ^^ meta.column-name.sql punctuation.section.interpolation.end.test
--                                                                 ^ punctuation.separator.sequence.sql
--                                                                   ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                      ^ comment.block.sql
--                                                                        ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                                                           ^^ meta.column-name.sql punctuation.section.interpolation.begin.test
--                                                                              ^ meta.column-name.sql
--                                                                                ^^ meta.column-name.sql punctuation.section.interpolation.end.test
--                                                                                  ^ punctuation.separator.sequence.sql
--                                                                                    ^^^^^ keyword.other.noun.sql
--                                                                                          ^^ meta.index-name.sql punctuation.section.interpolation.begin.test
--                                                                                             ^ meta.index-name.sql
--                                                                                               ^^ meta.index-name.sql punctuation.section.interpolation.end.test
--                                                                                                 ^ punctuation.separator.sequence.sql
--                                                                                                   ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                                                      ^ comment.block.sql
--                                                                                                        ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                                                                                           ^^ meta.index-name.sql punctuation.section.interpolation.begin.test
--                                                                                                              ^ meta.index-name.sql
--                                                                                                                ^^ meta.index-name.sql punctuation.section.interpolation.end.test
--                                                                                                                  ^ punctuation.terminator.statement.sql

-- outputs as <local variable>s, <data type> and value
DECLARE @{{ a }} {{ type }} = {{ x }}, @b_{{ i }} VARCHAR({{ n }});
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.interpolation - meta.parens
--^^^^^^^ meta.statement.declare.sql - meta.interpolation - meta.parens
--       ^^^^^^^ meta.statement.declare.sql meta.interpolation.test - meta.parens
--              ^ meta.statement.declare.sql - meta.interpolation - meta.parens
--               ^^^^^^^^^^ meta.statement.declare.sql meta.interpolation.test - meta.parens
--                         ^^^ meta.statement.declare.sql - meta.interpolation - meta.parens
--                            ^^^^^^^ meta.statement.declare.sql meta.interpolation.test - meta.parens
--                                   ^^^^^ meta.statement.declare.sql - meta.interpolation - meta.parens
--                                        ^^^^^^^ meta.statement.declare.sql meta.interpolation.test - meta.parens
--                                               ^^^^^^^^ meta.statement.declare.sql - meta.interpolation - meta.parens
--                                                       ^ meta.statement.declare.sql meta.parens.sql - meta.interpolation
--                                                        ^^^^^^^ meta.statement.declare.sql meta.parens.sql meta.interpolation.test
--                                                               ^ meta.statement.declare.sql meta.parens.sql - meta.interpolation
--                                                                ^ - meta.statement
--       ^^^^^^^ variable.other.declaration.sql
--               ^^^^^^^^^^ support.type.sql
--                          ^ keyword.operator.assignment.sql
--                                   ^ punctuation.separator.sequence.tsql
--                                        ^^^^^^^ variable.other.declaration.sql
--                                                ^^^^^^^ storage.type.sql
--                                                        ^^^^^^^ storage.type.sql
--                                                               ^ storage.type.sql punctuation.definition.parens.end.sql

-- SELECT TOP (<placeholder>) a FROM t WHERE a = @<placeholder>;
SELECT TOP ({{ n }}) a FROM t WHERE a = @{{ b }};
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^ meta.statement.select.sql - meta.group
--         ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--          ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                 ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                  ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.interpolation
--                                       ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                              ^ - meta.statement - meta.interpolation
--                 ^ punctuation.section.group.end.sql
--                                       ^^^^^^^ variable.other.sql
--                                              ^ punctuation.terminator.statement.sql

-- output as <cursor name>
DECLARE {{ c }} CURSOR FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.interpolation
--^^^^^^ meta.statement.declare.sql - meta.interpolation
--      ^^^^^^^ meta.statement.declare.sql meta.interpolation.test
--             ^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select - meta.interpolation
--                         ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                        ^ - meta.statement
--      ^^^^^^^ meta.cursor-name.sql
--              ^^^^^^ keyword.other.noun.sql

-- output as <transaction name>
BEGIN TRANSACTION {{ t }} WITH MARK 'a';
-- <- meta.block.sql keyword.other.verb.sql - meta.statement - meta.interpolation
--^^^^ meta.block.sql - meta.statement - meta.interpolation
--    ^^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql - meta.interpolation
--                ^^^^^^^ meta.block.sql meta.statement.transaction.sql meta.interpolation.test
--                       ^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql - meta.interpolation - meta.string
--                                  ^^^ meta.block.sql meta.statement.transaction.sql meta.string.sql
--                                     ^ - meta.statement - meta.block - meta.string
--                ^^^^^^^ meta.transaction-name.tsql
--                        ^^^^ keyword.other.sql

-- output as <module name>
EXEC /* c */ @a = {{ p }} @b = {{ x }};
-- <- meta.statement.execute.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^ meta.statement.execute.sql - meta.interpolation
--                ^^^^^^^ meta.statement.execute.sql meta.interpolation.test
--                       ^^^^^^ meta.statement.execute.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.execute.sql meta.interpolation.test
--                                    ^ - meta.statement - meta.interpolation
--                ^^^^^^^ meta.procedure-name.sql
--                        ^ variable.other.sql punctuation.definition.variable.sql
--                                    ^ punctuation.terminator.statement.sql

-- output as <index name>
SELECT a FROM t WITH (INDEX = /* c */ ({{ i }}));
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                   ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                    ^ meta.statement.select.sql meta.group.sql meta.group.sql - meta.interpolation
--                                     ^^^^^^^ meta.statement.select.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                            ^ meta.statement.select.sql meta.group.sql meta.group.sql - meta.interpolation
--                                             ^ meta.statement.select.sql meta.group.sql
--                                              ^ - meta.statement - meta.group
--                                     ^^^^^^^ meta.index-name.sql
--                                            ^ punctuation.section.group.end.sql

-- output as <event action name>
ALTER EVENT SESSION s ON SERVER ADD EVENT a.b (ACTION (/* c */ {{ a }}.c));
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.event-session - meta.group
--^^^^ meta.statement.alter.sql - meta.event-session - meta.group
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event-session.sql - meta.group
--                                            ^^^^^^^^ meta.statement.alter.sql meta.event-session.sql meta.group.sql - meta.group meta.group
--                                                    ^^^^^^^^^ meta.statement.alter.sql meta.event-session.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                             ^^^^^^^ meta.statement.alter.sql meta.event-session.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                                    ^^^ meta.statement.alter.sql meta.event-session.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                       ^ meta.statement.alter.sql meta.event-session.sql meta.group.sql - meta.group meta.group
--                                                                        ^ - meta.statement - meta.event-session - meta.group
--                                                             ^^^^^^^ variable.namespace.sql
--                                                                    ^ punctuation.accessor.dot.sql

-- outputs as <audit specification name> and <audit name>
CREATE SERVER AUDIT SPECIFICATION /* c */ {{ s }} FOR SERVER AUDIT /* c */ {{ a }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.audit - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.audit - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.audit.sql - meta.interpolation
--                                        ^^^^^^^ meta.statement.create.sql meta.audit.sql meta.interpolation.test
--                                               ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.audit.sql - meta.interpolation
--                                                                         ^^^^^^^ meta.statement.create.sql meta.audit.sql meta.interpolation.test
--                                                                                ^ - meta.statement - meta.audit - meta.interpolation
--                                        ^^^^^^^ entity.name.struct.other.sql
--                                                ^^^ keyword.other.sql
--                                                                         ^^^^^^^ meta.other-name.sql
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
-- <- meta.statement.alter.sql - meta.role - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.role - meta.interpolation
--    ^^^^^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--         ^^^^^^^ meta.statement.alter.sql meta.role.sql meta.interpolation.test
--                ^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--                 ^^^^^^^^^^^^ - meta.statement - meta.role
--         ^^^^^^^ meta.role-name.sql

-- ALTER ROLE <placeholder> RENAME TO y; (comment before the name)
ALTER ROLE /* c */ {{ t }} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.role - meta.interpolation
--    ^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.alter.sql meta.role.sql meta.interpolation.test
--                        ^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--                         ^^^^^^^^^^^^ - meta.statement - meta.role
--         ^^^^^^^ comment.block.sql
--                 ^^^^^^^ meta.role-name.sql

-- ALTER SERVER AUDIT SPECIFICATION <placeholder> WITH ( STATE = OFF); (comments before names)
ALTER /* c */ SERVER /* c */ AUDIT /* c */ SPECIFICATION /* c */ {{ s }} WITH ( STATE = OFF );
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.audit - meta.interpolation
--^^^^^^^^^^^^ meta.statement.alter.sql - meta.audit - meta.interpolation
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.audit.sql - meta.interpolation
--                                                               ^^^^^^^ meta.statement.alter.sql meta.audit.sql meta.interpolation.test
--                                                                      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.audit.sql - meta.interpolation
--                                                                                           ^ - meta.statement - meta.audit
--                                                               ^^^^^^^ meta.other-name.sql
--                                                                       ^^^^ keyword.other.sql

-- ALTER PARTITION SCHEME ps NEXT USED <placeholder>; (comments before names)
ALTER PARTITION SCHEME ps NEXT USED /* c */ {{ fg3 }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.partition-scheme - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.partition-scheme - meta.interpolation
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.partition-scheme.sql - meta.interpolation
--                                          ^^^^^^^^^ meta.statement.alter.sql meta.partition-scheme.sql meta.interpolation.test
--                                                   ^ - meta.statement - meta.partition-scheme - meta.interpolation
--                                          ^^^^^^^^^ meta.filegroup-name.tsql
--                                                   ^ punctuation.terminator.statement.sql

-- ALTER RESOURCE GOVERNOR WITH (CLASSIFIER_FUNCTION = <placeholder>.rg_classifier); (comments before names)
ALTER RESOURCE GOVERNOR WITH (CLASSIFIER_FUNCTION = /* c */ {{ dbo }}.rg_classifier);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.resource-governor
--^^^^ meta.statement.alter.sql - meta.resource-governor
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.resource-governor.sql - meta.group
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.resource-governor.sql meta.group.sql - meta.interpolation
--                                                          ^^^^^^^^^ meta.statement.alter.sql meta.resource-governor.sql meta.group.sql meta.interpolation.test
--                                                                   ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.resource-governor.sql meta.group.sql - meta.interpolation
--                                                                                  ^ - meta.statement - meta.resource-governor - meta.group
--                                                          ^^^^^^^^^ meta.database-name.sql
--                                                                   ^ punctuation.accessor.dot.sql

-- ALTER SERVER AUDIT <placeholder> TO SECURITY_LOG; (comments before names)
ALTER SERVER AUDIT /* c */ {{ HIPAA_Audit }} TO SECURITY_LOG;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.audit - meta.interpolation
--^^^^ meta.statement.alter.sql - meta.audit - meta.interpolation
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.audit.sql - meta.interpolation
--                         ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.audit.sql meta.interpolation.test
--                                          ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.audit.sql - meta.interpolation
--                                                          ^ - meta.statement - meta.audit
--                         ^^^^^^^^^^^^^^^^^ meta.other-name.sql
--                                           ^^ keyword.other.sql

-- ALTER SERVER CONFIGURATION SET SUSPEND_FOR_SNAPSHOT_BACKUP = ON (GROUP = (<placeholder>, [db2]), MODE = COPY_ONLY); (comments before names)
ALTER SERVER CONFIGURATION SET SUSPEND_FOR_SNAPSHOT_BACKUP = ON (GROUP = (/* c */ {{ db1 }}, [db2]), MODE = COPY_ONLY);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.configuration - meta.group
--^^^^ meta.statement.alter.sql - meta.configuration - meta.group
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.configuration.sql - meta.group
--                                                              ^^^^^^^^^ meta.statement.alter.sql meta.configuration.sql meta.group.sql - meta.group meta.group
--                                                                       ^^^^^^^^^ meta.statement.alter.sql meta.configuration.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                                ^^^^^^^^^ meta.statement.alter.sql meta.configuration.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                                                         ^^^^^^^^ meta.statement.alter.sql meta.configuration.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                                                 ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.configuration.sql meta.group.sql - meta.group meta.group
--                                                                                                                    ^ - meta.statement - meta.configuration - meta.group
--                                                                                ^^^^^^^^^ meta.database-name.sql
--                                                                                         ^ punctuation.separator.sequence.sql

-- ALTER TABLE e ADD CONNECTION (<placeholder> TO order); (comments before names)
ALTER TABLE e ADD CONNECTION (/* c */ {{ a }} TO order);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                           ^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.interpolation
--                                    ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                           ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                     ^ - meta.statement - meta.group - meta.table
--                                    ^^^^^^^ meta.table-name.sql
--                                            ^^ keyword.other.sql

-- ALTER TABLE t DISABLE TRIGGER a, <placeholder>; (comments before names)
ALTER TABLE t DISABLE TRIGGER a, /* c */ {{ b }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                       ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                              ^ - meta.statement - meta.interpolation - meta.table
--                                       ^^^^^^^ meta.other-name.sql
--                                              ^ punctuation.terminator.statement.sql

-- ALTER TABLE t SWITCH TO <placeholder>.u; (comments before names)
ALTER TABLE t SWITCH TO /* c */ {{ dbo }}.u;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                              ^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                       ^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                                         ^ - meta.statement - meta.table
--                              ^^^^^^^^^ meta.database-name.sql
--                                       ^ punctuation.accessor.dot.sql

-- BEGIN DIALOG @h FROM SERVICE <placeholder> TO SERVICE 't'; (comments before names)
BEGIN DIALOG @h FROM SERVICE /* c */ {{ s }} TO SERVICE 't';
-- <- meta.block.sql keyword.other.verb.sql - meta.statement - meta.interpolation
--^^^^ meta.block.sql - meta.statement - meta.interpolation
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.conversation.sql - meta.interpolation
--                                   ^^^^^^^ meta.block.sql meta.statement.conversation.sql meta.interpolation.test
--                                          ^^^^^^^^^^^^ meta.block.sql meta.statement.conversation.sql - meta.interpolation - meta.string
--                                                      ^^^ meta.block.sql meta.statement.conversation.sql meta.string.sql
--                                                         ^ - meta.statement - meta.block - meta.string
--                                   ^^^^^^^ meta.other-name.sql
--                                           ^^ keyword.other.sql

-- BEGIN TRANSACTION <placeholder> WITH MARK 'd'; (comments before names)
BEGIN TRANSACTION /* c */ {{ t }} WITH MARK 'd';
-- <- meta.block.sql keyword.other.verb.sql - meta.statement - meta.interpolation
--^^^^ meta.block.sql - meta.statement - meta.interpolation
--    ^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql - meta.interpolation
--                        ^^^^^^^ meta.block.sql meta.statement.transaction.sql meta.interpolation.test
--                               ^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql - meta.interpolation - meta.string
--                                          ^^^ meta.block.sql meta.statement.transaction.sql meta.string.sql
--                                             ^ - meta.statement - meta.block - meta.string
--                        ^^^^^^^ meta.transaction-name.tsql
--                                ^^^^ keyword.other.sql

-- CREATE FULLTEXT INDEX ON <placeholder> (<placeholder>) KEY INDEX <placeholder> ON (<placeholder>, JOIN); (comments before names)
CREATE /* c */ FULLTEXT /* c */ INDEX /* c */ ON /* c */ {{ t }} ({{ c }}) /* c */ KEY /* c */ INDEX /* c */ {{ i }} /* c */ ON ({{ cat }}, JOIN);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index - meta.interpolation
--^^^^^^^^^^^^^ meta.statement.create.sql - meta.index - meta.interpolation
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.interpolation
--                                                       ^^^^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test
--                                                              ^ meta.statement.create.sql meta.index.sql - meta.interpolation - meta.group
--                                                               ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                                                                ^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.interpolation.test
--                                                                       ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                                                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--                                                                                                           ^^^^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test
--                                                                                                                  ^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.interpolation - meta.group
--                                                                                                                              ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                                                                                                                               ^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.interpolation.test
--                                                                                                                                        ^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                                                                                                                                               ^ - meta.statement - meta.index - meta.group
--                                                       ^^^^^^^ meta.table-name.sql
--                                                               ^ punctuation.section.group.begin.sql
--                                                                ^^^^^^^ meta.column-name.sql
--                                                                       ^ punctuation.section.group.end.sql
--                                                                                                           ^^^^^^^ meta.index-name.sql
--                                                                                                                   ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                                                                               ^^^^^^^^^ meta.other-name.sql
--                                                                                                                                        ^ punctuation.separator.sequence.sql

-- CREATE SERVICE <placeholder> ON QUEUE <placeholder> (<placeholder>, JOIN); (comments before names)
CREATE /* c */ SERVICE /* c */ {{ s }} /* c */ ON /* c */ QUEUE /* c */ {{ q }} ({{ c }}, JOIN);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.service - meta.interpolation
--^^^^^^^^^^^^^ meta.statement.create.sql - meta.service - meta.interpolation
--             ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.service.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.create.sql meta.service.sql meta.interpolation.test
--                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.service.sql - meta.interpolation
--                                                                      ^^^^^^^ meta.statement.create.sql meta.service.sql meta.interpolation.test
--                                                                             ^ meta.statement.create.sql meta.service.sql - meta.interpolation - meta.group
--                                                                              ^ meta.statement.create.sql meta.service.sql meta.group.sql - meta.interpolation
--                                                                               ^^^^^^^ meta.statement.create.sql meta.service.sql meta.group.sql meta.interpolation.test
--                                                                                      ^^^^^^^ meta.statement.create.sql meta.service.sql meta.group.sql - meta.interpolation
--                                                                                             ^ - meta.statement - meta.service - meta.group
--                             ^^^^^^^ entity.name.struct.other.sql
--                                     ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                      ^^^^^^^ meta.other-name.sql
--                                                                              ^ punctuation.section.group.begin.sql
--                                                                               ^^^^^^^ meta.other-name.sql
--                                                                                      ^ punctuation.separator.sequence.sql

-- CREATE WORKLOAD GROUP <placeholder> USING EXTERNAL <placeholder>; (comments before names)
CREATE /* c */ WORKLOAD /* c */ GROUP /* c */ {{ g }} /* c */ USING /* c */ EXTERNAL /* c */ {{ ep }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.workload-group - meta.interpolation
--^^^^^^^^^^^^^ meta.statement.create.sql - meta.workload-group - meta.interpolation
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.workload-group.sql - meta.interpolation
--                                            ^^^^^^^ meta.statement.create.sql meta.workload-group.sql meta.interpolation.test
--                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.workload-group.sql - meta.interpolation
--                                                                                           ^^^^^^^^ meta.statement.create.sql meta.workload-group.sql meta.interpolation.test
--                                                                                                   ^ - meta.statement - meta.workload-group - meta.interpolation
--                                            ^^^^^^^ entity.name.struct.other.sql
--                                                    ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                                                           ^^^^^^^^ meta.other-name.sql
--                                                                                                   ^ punctuation.terminator.statement.sql

-- CREATE CONTRACT c (<placeholder> SENT BY INITIATOR); (comments before names)
CREATE CONTRACT c (/* c */ {{ m }} SENT BY INITIATOR);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.contract - meta.group
--^^^^^ meta.statement.create.sql - meta.contract - meta.group
--     ^^^^^^^^^^^ meta.statement.create.sql meta.contract.sql - meta.group
--                ^^^^^^^^^ meta.statement.create.sql meta.contract.sql meta.group.sql - meta.interpolation
--                         ^^^^^^^ meta.statement.create.sql meta.contract.sql meta.group.sql meta.interpolation.test
--                                ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.contract.sql meta.group.sql - meta.interpolation
--                                                   ^ - meta.statement - meta.contract - meta.group
--                         ^^^^^^^ meta.other-name.sql
--                                 ^^^^ keyword.other.sql

-- CREATE FULLTEXT INDEX ON t (a) KEY INDEX pk ON <placeholder> WITH CHANGE_TRACKING AUTO; (comments before names)
CREATE FULLTEXT INDEX ON t (a) KEY INDEX pk ON /* c */ {{ cat }} WITH CHANGE_TRACKING AUTO;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index - meta.group
--^^^^^ meta.statement.create.sql - meta.index - meta.group
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                         ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.interpolation
--                                                     ^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.interpolation.test
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.interpolation
--                                                                                        ^ - meta.statement - meta.index
--                                                     ^^^^^^^^^ meta.other-name.sql
--                                                               ^^^^ keyword.other.sql

-- CREATE FULLTEXT STOPLIST sl FROM <placeholder>.src AUTHORIZATION dbo; (comments before names)
CREATE FULLTEXT STOPLIST sl FROM /* c */ {{ db }}.src AUTHORIZATION dbo;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.fulltext-stoplist - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.fulltext-stoplist - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.fulltext-stoplist.sql - meta.interpolation
--                                       ^^^^^^^^ meta.statement.create.sql meta.fulltext-stoplist.sql meta.interpolation.test
--                                               ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.fulltext-stoplist.sql - meta.interpolation
--                                                                     ^ - meta.statement - meta.fulltext-stoplist
--                                       ^^^^^^^^ meta.database-name.sql
--                                               ^ punctuation.accessor.dot.sql

-- CREATE PARTITION SCHEME ps AS PARTITION pf TO ([PRIMARY], <placeholder>); (comments before names)
CREATE PARTITION SCHEME ps AS PARTITION pf TO ([PRIMARY], /* c */ {{ fg2 }});
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.partition-scheme - meta.group
--^^^^^ meta.statement.create.sql - meta.partition-scheme - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.partition-scheme.sql - meta.group
--                                            ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.partition-scheme.sql meta.group.sql - meta.interpolation
--                                                                ^^^^^^^^^ meta.statement.create.sql meta.partition-scheme.sql meta.group.sql meta.interpolation.test
--                                                                         ^ meta.statement.create.sql meta.partition-scheme.sql meta.group.sql - meta.interpolation
--                                                                          ^ - meta.statement - meta.partition-scheme - meta.group
--                                                                ^^^^^^^^^ meta.filegroup-name.tsql
--                                                                         ^ punctuation.section.group.end.sql

-- CREATE SERVER AUDIT <placeholder> TO EXTERNAL_MONITOR; (comments before names)
CREATE SERVER AUDIT /* c */ {{ a5 }} TO EXTERNAL_MONITOR;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.audit - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.audit - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.audit.sql - meta.interpolation
--                          ^^^^^^^^ meta.statement.create.sql meta.audit.sql meta.interpolation.test
--                                  ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.audit.sql - meta.interpolation
--                                                      ^ - meta.statement - meta.audit
--                          ^^^^^^^^ entity.name.struct.other.sql
--                                   ^^ keyword.other.sql

-- CREATE TABLE t (a INT PRIMARY KEY ON <placeholder>, CONSTRAINT c UNIQUE (a) ON ps(a), INDEX i (a) FILESTREAM_ON fs, b INT); (comments before names)
CREATE TABLE t (a INT PRIMARY KEY ON /* c */ {{ fg }}, CONSTRAINT c UNIQUE (a) ON ps(a), INDEX i (a) FILESTREAM_ON fs, b INT);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                           ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                   ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                         ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                            ^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                  ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                     ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                               ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql
--                                                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                                                           ^ - meta.statement - meta.group - meta.table
--                                           ^^^^^^^^ meta.filegroup-name.tsql
--                                                   ^ punctuation.separator.sequence.sql

-- CREATE WORKLOAD GROUP <placeholder> ENABLE TRIGGER <placeholder> ON <placeholder>; (comments before names)
CREATE WORKLOAD GROUP /* c */ {{ c }} ENABLE TRIGGER /* c */ {{ x }} ON /* c */ {{ y }};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.workload-group - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.workload-group - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.workload-group.sql - meta.interpolation
--                            ^^^^^^^ meta.statement.create.sql meta.workload-group.sql meta.interpolation.test
--                                   ^ meta.statement.create.sql meta.workload-group.sql - meta.interpolation - meta.statement.enable
--                                    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.enable.sql - meta.workload-group - meta.interpolation - meta.statement.create
--                                                           ^^^^^^^ meta.statement.enable.sql meta.interpolation.test
--                                                                  ^^^^^^^^^^^^ meta.statement.enable.sql - meta.interpolation
--                                                                              ^^^^^^^ meta.statement.enable.sql meta.interpolation.test
--                                                                                     ^ - meta.statement - meta.interpolation
--                            ^^^^^^^ entity.name.struct.other.sql
--                                    ^^^^^^ keyword.other.verb.sql
--                                                           ^^^^^^^ meta.other-name.sql
--                                                                   ^^ keyword.other.sql
--                                                                              ^^^^^^^ meta.table-name.sql
--                                                                                     ^ punctuation.terminator.statement.sql

-- CREATE WORKLOAD GROUP g USING <placeholder>, EXTERNAL ep; (comments before names)
CREATE WORKLOAD GROUP g USING /* c */ {{ p }}, EXTERNAL ep;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.workload-group - meta.interpolation
--^^^^^ meta.statement.create.sql - meta.workload-group - meta.interpolation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.workload-group.sql - meta.interpolation
--                                    ^^^^^^^ meta.statement.create.sql meta.workload-group.sql meta.interpolation.test
--                                           ^^^^^^^^^^^^^ meta.statement.create.sql meta.workload-group.sql - meta.interpolation
--                                                        ^ - meta.statement - meta.workload-group
--                                    ^^^^^^^ meta.other-name.sql
--                                           ^ punctuation.separator.sequence.sql

-- DECLARE @<placeholder> AS INT;
DECLARE @{{ a }} AS INT;
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.interpolation
--^^^^^^^ meta.statement.declare.sql - meta.interpolation
--       ^^^^^^^ meta.statement.declare.sql meta.interpolation.test
--              ^^^^^^^ meta.statement.declare.sql - meta.interpolation
--                     ^ - meta.statement
--       ^^^^^^^ variable.other.declaration.sql
--               ^^ keyword.operator.assignment.as.sql

-- DROP SERVER AUDIT SPECIFICATION <placeholder>; (comments before names)
DROP /* c */ SERVER /* c */ AUDIT /* c */ SPECIFICATION /* c */ {{ HIPAA_Audit_Specification }};
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.audit - meta.interpolation
--^^^^^^^^^^^ meta.statement.drop.sql - meta.audit - meta.interpolation
--           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.audit.sql - meta.interpolation
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.audit.sql meta.interpolation.test
--                                                                                             ^ - meta.statement - meta.audit - meta.interpolation
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.other-name.sql
--                                                                                             ^ punctuation.terminator.statement.sql

-- DROP PROCEDURE p1, <placeholder>.p2; (comments before names)
DROP PROCEDURE p1, /* c */ {{ s }}.p2;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--             ^^ meta.statement.drop.sql meta.function.identifier.sql
--               ^^^^^^^^^^ meta.statement.drop.sql - meta.function - meta.interpolation
--                         ^^^^^^^ meta.statement.drop.sql meta.function.identifier.sql meta.interpolation.test
--                                ^^^ meta.statement.drop.sql meta.function.identifier.sql - meta.interpolation
--                                   ^ - meta.statement - meta.function.identifier
--                         ^^^^^^^ meta.database-name.sql
--                                ^ punctuation.accessor.dot.sql

-- DROP SERVER AUDIT <placeholder>; (comments before names)
DROP SERVER AUDIT /* c */ {{ HIPAA_Audit }};
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.audit - meta.interpolation
--^^^ meta.statement.drop.sql - meta.audit - meta.interpolation
--   ^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.audit.sql - meta.interpolation
--                        ^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.audit.sql meta.interpolation.test
--                                         ^ - meta.statement - meta.audit - meta.interpolation
--                        ^^^^^^^^^^^^^^^^^ meta.other-name.sql
--                                         ^ punctuation.terminator.statement.sql

-- FETCH <placeholder> INTO @@ROWCOUNT x; (comments before names)
FETCH /* c */ {{ c }} INTO @@ROWCOUNT x;
-- <- meta.statement.cursor.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^ meta.statement.cursor.sql - meta.interpolation
--            ^^^^^^^ meta.statement.cursor.sql meta.interpolation.test
--                   ^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql - meta.interpolation
--                                    ^^ - meta.statement
--            ^^^^^^^ meta.cursor-name.sql
--                    ^^^^ keyword.other.sql

-- MERGE <placeholder> USING u ON t.a = u.a WHEN MATCHED THEN DELETE; (comments before names)
MERGE /* c */ {{ t }} USING u ON t.a = u.a WHEN MATCHED THEN DELETE;
-- <- meta.statement.merge.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--            ^^^^^^^ meta.statement.merge.sql meta.interpolation.test
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.interpolation
--                                                                 ^ - meta.statement
--            ^^^^^^^ meta.table-name.sql
--                    ^^^^^ keyword.other.sql

-- SELECT * FROM <placeholder> WHERE MATCH(SHORTEST_PATH((<placeholder><-(<placeholder>)-)+<placeholder>)); (comments before names)
SELECT * FROM /* c */ {{ p }} WHERE MATCH(SHORTEST_PATH((/* c */ {{ p2 }}<-(/* c */ {{ fo }})-)+/* c */ {{ p1 }}));
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                           ^^^^^^^ meta.statement.select.sql - meta.interpolation - meta.function-call
--                                  ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                       ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                        ^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.identifier.sql
--                                                     ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                                      ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                               ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.interpolation.test - meta.graph.edge
--                                                                       ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.graph.edge.sql - meta.interpolation
--                                                                                  ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.graph.edge.sql meta.interpolation.test
--                                                                                          ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.graph.edge.sql - meta.interpolation
--                                                                                            ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.graph.edge - meta.interpolation
--                                                                                             ^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                                                                                      ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.interpolation.test
--                                                                                                              ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql - meta.interpolation
--                                                                                                               ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                                                                                ^ - meta.statement - meta.function-call - meta.group
--                    ^^^^^^^ meta.table-name.sql
--                            ^^^^^ keyword.other.sql
--                                                               ^^^^^^^^ variable.other.graph.sql
--                                                                       ^^ keyword.operator.edge.sql
--                                                                                  ^^^^^^^^ variable.other.graph.sql
--                                                                                          ^ punctuation.section.group.end.sql
--                                                                                                      ^^^^^^^^ variable.other.graph.sql
--                                                                                                              ^ punctuation.section.arguments.end.sql

-- SELECT * FROM (<placeholder> JOIN <placeholder> ON 1); (comments before names)
SELECT * FROM (/* c */ {{ t }} JOIN /* c */ {{ u }} ON 1 = 1);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--            ^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                     ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                            ^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                          ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                                 ^^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                           ^ - meta.statement - meta.group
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
--                                                       ^ keyword.operator.comparison.sql
--                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.terminator.statement.sql

-- SELECT a FROM t WITH (NOLOCK, INDEX = (<placeholder>)); (comments before names)
SELECT a FROM t WITH (NOLOCK, INDEX = (/* c */ {{ i }}));
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                   ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                    ^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.group.sql - meta.interpolation
--                                             ^^^^^^^ meta.statement.select.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                    ^ meta.statement.select.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                     ^ meta.statement.select.sql meta.group.sql
--                                                      ^ - meta.statement - meta.group
--                                             ^^^^^^^ meta.index-name.sql
--                                                    ^ punctuation.section.group.end.sql

-- UPDATE STATISTICS dbo.t <placeholder> WITH FULLSCAN, NORECOMPUTE; (comments before names)
UPDATE STATISTICS dbo.t /* c */ {{ ix }} WITH FULLSCAN, NORECOMPUTE;
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.interpolation
--                              ^^^^^^^^ meta.statement.update.sql meta.interpolation.test
--                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.interpolation
--                                                                 ^ - meta.statement
--                              ^^^^^^^^ meta.index-name.sql
--                                       ^^^^ keyword.other.sql

-- ALTER PARTITION FUNCTION f () SPLIT RANGE (500); (template comment)
ALTER PARTITION FUNCTION f ({# c #}) SPLIT RANGE (500);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.partition-function - meta.group
--^^^^ meta.statement.alter.sql - meta.partition-function - meta.group
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.partition-function.sql - meta.group
--                         ^^^^^^^^^ meta.statement.alter.sql meta.partition-function.sql meta.group.sql
--                                  ^^^^^^^^^^^^^ meta.statement.alter.sql meta.partition-function.sql - meta.group
--                                               ^^^^^ meta.statement.alter.sql meta.partition-function.sql meta.group.sql
--                                                    ^ - meta.statement - meta.partition-function - meta.group
--                          ^^^^^^^ comment.block.test
--                                 ^ punctuation.section.group.end.sql

-- ALTER SERVER CONFIGURATION SET SUSPEND_FOR_SNAPSHOT_BACKUP = ON (GROUP = (a, b)); (template comment)
ALTER SERVER CONFIGURATION SET SUSPEND_FOR_SNAPSHOT_BACKUP = ON (GROUP = ({# c #} a, b));
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.configuration - meta.group
--^^^^ meta.statement.alter.sql - meta.configuration - meta.group
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.configuration.sql - meta.group
--                                                              ^^^^^^^^^ meta.statement.alter.sql meta.configuration.sql meta.group.sql - meta.group meta.group
--                                                                       ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.configuration.sql meta.group.sql meta.group.sql
--                                                                                     ^ meta.statement.alter.sql meta.configuration.sql meta.group.sql - meta.group meta.group
--                                                                                      ^ - meta.statement - meta.configuration - meta.group
--                                                                        ^^^^^^^ comment.block.test
--                                                                                ^ meta.database-name.sql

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
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.contract - meta.group
--^^^^^ meta.statement.create.sql - meta.contract - meta.group
--     ^^^^^^^^^^^ meta.statement.create.sql meta.contract.sql - meta.group
--                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.contract.sql meta.group.sql
--                                       ^ - meta.statement - meta.contract - meta.group
--                 ^^^^^^^ comment.block.test
--                         ^ meta.other-name.sql

-- CREATE EVENT SESSION s ON SERVER ADD EVENT a.b (ACTION (c.d)); (template comment)
CREATE EVENT SESSION s ON SERVER ADD EVENT a.b (ACTION ({# c #} c.d));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.event-session - meta.group
--^^^^^ meta.statement.create.sql - meta.event-session - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event-session.sql - meta.group
--                                             ^^^^^^^^ meta.statement.create.sql meta.event-session.sql meta.group.sql - meta.group meta.group
--                                                     ^^^^^^^^^^^^^ meta.statement.create.sql meta.event-session.sql meta.group.sql meta.group.sql
--                                                                  ^ meta.statement.create.sql meta.event-session.sql meta.group.sql - meta.group meta.group
--                                                                   ^ - meta.statement - meta.event-session - meta.group
--                                                      ^^^^^^^ comment.block.test
--                                                              ^ variable.namespace.sql

-- CREATE FULLTEXT INDEX ON t (a) KEY INDEX i ON (c, FILEGROUP g); (template comment)
CREATE FULLTEXT INDEX ON t (a) KEY INDEX i ON ({# c #} c, FILEGROUP g);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index - meta.group
--^^^^^ meta.statement.create.sql - meta.index - meta.group
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                         ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                            ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                                            ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                                                                    ^ - meta.statement - meta.index - meta.group
--                                             ^^^^^^^ comment.block.test
--                                                     ^ meta.other-name.sql

-- CREATE SERVICE s ON QUEUE q (c, d); (template comment)
CREATE SERVICE s ON QUEUE q ({# c #} c, d);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.service - meta.group
--^^^^^ meta.statement.create.sql - meta.service - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.service.sql - meta.group
--                          ^^^^^^^^^^^^^^ meta.statement.create.sql meta.service.sql meta.group.sql
--                                        ^ - meta.statement - meta.service - meta.group
--                           ^^^^^^^ comment.block.test
--                                   ^ meta.other-name.sql

-- DECLARE @a AS INT; (template comment)
DECLARE @a {# c #} AS INT;
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.computed-column-definition
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.computed-column-definition
--                       ^ - meta.statement
--         ^^^^^^^ comment.block.test
--                 ^^ keyword.operator.assignment.as.sql
--                    ^^^ storage.type.sql

-- ENABLE TRIGGER a, b ON t; (template comment)
ENABLE TRIGGER {# c #} a, b ON t;
-- <- meta.statement.enable.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.enable.sql
--                              ^ - meta.statement
--             ^^^^^^^ comment.block.test
--                     ^ meta.other-name.sql

-- SELECT a FROM t WITH (INDEX = <placeholder>);
SELECT a FROM t WITH (INDEX = {{ i }});
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                   ^^^^^^^^^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                            ^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                   ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                    ^ - meta.statement - meta.group
--                            ^^^^^^^ meta.index-name.sql
--                                   ^ punctuation.section.group.end.sql

-- SELECT a FROM t WITH (INDEX = (i)); (template comment)
SELECT a FROM t WITH (INDEX = ({# c #} i));
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                   ^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                            ^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.group.sql
--                                       ^ meta.statement.select.sql meta.group.sql
--                                        ^ - meta.statement - meta.group
--                             ^^^^^^^ comment.block.test
--                                     ^ meta.index-name.sql

-- SELECT * FROM t WHERE MATCH(a-(b)->c); (template comment)
SELECT * FROM t WHERE MATCH(a-({# c #} b)->c);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                    ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                         ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.edge
--                           ^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.graph.edge.sql
--                                         ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.graph.edge
--                                           ^ - meta.statement - meta.function-call - meta.group
--                             ^^^^^^^ comment.block.test
--                                     ^ variable.other.graph.sql

-- SELECT * FROM t WHERE MATCH(SHORTEST_PATH((a<-(b)-)+c)); (template comment)
SELECT * FROM t WHERE MATCH(SHORTEST_PATH(({# c #} a<-(b)-)+c));
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                    ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                         ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                          ^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.identifier.sql
--                                       ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                        ^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.graph.edge
--                                                  ^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql meta.graph.edge.sql
--                                                        ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql - meta.graph.edge
--                                                         ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                                            ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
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
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql meta.interpolation.test - meta.statement.select
--^^^^^ meta.statement.alter.sql meta.view.sql meta.interpolation.test - meta.statement.select
--     ^^^^ meta.statement.alter.sql meta.view.sql - meta.interpolation - meta.statement.select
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

-- USE <placeholder>; (words on several lines)
USE
/* c */
-- <- meta.statement.use.sql
--^^^^^ meta.statement.use.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.use.sql meta.database-name.sql meta.interpolation.test
--^^^^^ meta.statement.use.sql meta.interpolation.test
--     ^ - meta.statement - meta.interpolation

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
--     ^ meta.statement.alter.sql meta.role.sql - meta.interpolation
--      ^^^^^^^^^^^^ - meta.statement - meta.role

-- <like wildcard> with the only ] inside an interpolation
SELECT a FROM t WHERE b LIKE '[{{ a[0] }}' AND c = 1;
-- <- meta.statement.select.sql - meta.string - meta.set.like - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string - meta.set.like - meta.interpolation
--                           ^ meta.statement.select.sql meta.string.like.sql - meta.set.like - meta.interpolation
--                            ^ meta.statement.select.sql meta.string.like.sql meta.set.like.sql - meta.interpolation
--                             ^^^^^^^^^^ meta.statement.select.sql meta.string.like.sql meta.set.like.sql meta.interpolation.test
--                                       ^ meta.statement.select.sql meta.string.like.sql - meta.interpolation - meta.set
--                                        ^^^^^^^^^^ meta.statement.select.sql - meta.string - meta.set - meta.interpolation
--                                                  ^ - meta.statement
--                            ^ string.quoted.single.sql keyword.control.set.begin.sql
--                             ^^ punctuation.section.interpolation.begin.test
--                                     ^^ punctuation.section.interpolation.end.test
--                                       ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^ keyword.operator.logical.sql
--                                                  ^ punctuation.terminator.statement.sql

-- outputs in <predicate source declaration>s of an <event session>
CREATE EVENT SESSION s ON SERVER ADD EVENT a.b (WHERE sql{{ i }}.x = 1 AND y_{{ i }} = 2);
-- <- meta.statement.create.sql - meta.event-session
--^^^^^ meta.statement.create.sql - meta.event-session
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event-session.sql - meta.group
--                                             ^^^^^^^^^^ meta.statement.create.sql meta.event-session.sql meta.group.sql - meta.interpolation
--                                                       ^^^^^^^ meta.statement.create.sql meta.event-session.sql meta.group.sql meta.interpolation.test
--                                                              ^^^^^^^^^^^^^ meta.statement.create.sql meta.event-session.sql meta.group.sql - meta.interpolation
--                                                                           ^^^^^^^ meta.statement.create.sql meta.event-session.sql meta.group.sql meta.interpolation.test
--                                                                                  ^^^^^ meta.statement.create.sql meta.event-session.sql meta.group.sql - meta.interpolation
--                                                                                       ^ - meta.statement - meta.event-session - meta.group
--                                                    ^^^^^^^^^^ variable.namespace.sql
--                                                               ^ meta.other-name.sql - meta.column-name
--                                                                         ^^^^^^^^^ meta.column-name.sql - meta.other-name
--                                                                                       ^ punctuation.terminator.statement.sql

-- outputs as <partition column name>s
ALTER TABLE t DROP CONSTRAINT c WITH (MOVE TO ps (/* c */ {{col}}));
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                                   ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                               ^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                        ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                               ^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                ^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                 ^ - meta.statement - meta.table - meta.group
--                                                        ^^^^^^^ meta.column-name.sql

-- outputs as XML namespace prefixes
WITH XMLNAMESPACES ('u' AS /* c */ {{n}}) SELECT 1;
-- <- meta.statement.with.sql - meta.group
--^^^^^^^^^^^^^^^^^ meta.statement.with.sql - meta.group
--                 ^ meta.statement.with.sql meta.group.sql - meta.string
--                  ^^^ meta.statement.with.sql meta.group.sql meta.string.sql
--                     ^^^^^^^^^^^^ meta.statement.with.sql meta.group.sql - meta.string - meta.interpolation
--                                 ^^^^^ meta.statement.with.sql meta.group.sql meta.interpolation.test
--                                      ^ meta.statement.with.sql meta.group.sql - meta.interpolation
--                                       ^ meta.statement.with.sql - meta.group - meta.statement.select
--                                        ^^^^^^^^ meta.statement.select.sql - meta.statement.with
--                                                ^ - meta.statement
--                                 ^^^^^ entity.name.namespace.tsql

-- outputs as DBCC commands
DBCC /* c */ {{cmd}} (t);
-- <- meta.statement.dbcc.sql - meta.interpolation - meta.function-call.identifier
--^^^^^^^^^^^ meta.statement.dbcc.sql - meta.interpolation - meta.function-call.identifier
--           ^^^^^^^ meta.statement.dbcc.sql meta.function-call.identifier.sql meta.interpolation.test
--                  ^ meta.statement.dbcc.sql meta.function-call.identifier.sql - meta.interpolation - meta.group - meta.function-call.arguments
--                   ^^^ meta.statement.dbcc.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                      ^ - meta.statement - meta.group - meta.function-call.arguments
--           ^^^^^^^ support.function.dbcc.tsql
--                   ^ punctuation.section.arguments.begin.sql

-- comments between <partition column name>s
ALTER TABLE t DROP CONSTRAINT c WITH (MOVE TO ps (a, /* c */ {{b}}));
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                                   ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                               ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                           ^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.group.sql meta.interpolation.test
--                                                                ^ meta.statement.alter.sql meta.table.sql meta.group.sql meta.group.sql - meta.interpolation
--                                                                 ^ meta.statement.alter.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                                  ^ - meta.statement - meta.table - meta.group
--                                                   ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                           ^^^^^ meta.column-name.sql

-- outputs as names in <broker priority> criteria
CREATE BROKER PRIORITY p FOR CONVERSATION SET (CONTRACT_NAME = {{c}});
-- <- meta.statement.create.sql - meta.broker-priority
--^^^^^ meta.statement.create.sql - meta.broker-priority
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.broker-priority.sql - meta.group
--                                            ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.broker-priority.sql meta.group.sql - meta.interpolation
--                                                             ^^^^^ meta.statement.create.sql meta.broker-priority.sql meta.group.sql meta.interpolation.test
--                                                                  ^ meta.statement.create.sql meta.broker-priority.sql meta.group.sql - meta.interpolation
--                                                                   ^ - meta.statement - meta.broker-priority - meta.group
--                                                             ^^^^^ meta.other-name.sql
