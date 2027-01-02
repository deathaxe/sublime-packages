-- SYNTAX TEST "Packages/SQL/Cassandra/tests/test_embed_sql_jinja.sublime-syntax"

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

-- outputs as names and values of a <select statement>
SELECT {{ a }} AS {{ b }} FROM {{ k }}.{{ t }} WHERE a IN ({{ ids }}) AND b = '{{ d }}' LIMIT {{ n }};
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
--^^^^^ meta.statement.select.sql - meta.interpolation
--     ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--            ^^^^ meta.statement.select.sql - meta.interpolation
--                ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                       ^^^^^^ meta.statement.select.sql - meta.interpolation
--                             ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                    ^ meta.statement.select.sql - meta.interpolation
--                                     ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                            ^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.interpolation
--                                                        ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                         ^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.interpolation.test
--                                                                  ^ meta.statement.select.sql meta.group.sql - meta.interpolation
--                                                                   ^^^^^^^^^ meta.statement.select.sql - meta.group - meta.string
--                                                                            ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                                                             ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test
--                                                                                    ^ meta.statement.select.sql meta.string.sql - meta.interpolation
--                                                                                     ^^^^^^^ meta.statement.select.sql - meta.interpolation - meta.string
--                                                                                            ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                                                                   ^ - meta.statement - meta.interpolation
--             ^^ keyword.operator.assignment.as.sql
--                ^^^^^^^ variable.name.column.sql
--                        ^^^^ keyword.other.sql
--                             ^^^^^^^ variable.name.database.sql
--                                    ^ punctuation.accessor.dot.sql
--                                     ^^^^^^^ variable.name.table.sql
--                                             ^^^^^ keyword.other.sql
--                                                                  ^ punctuation.section.group.end.sql
--                                                                             ^^^^^^^ string.quoted.single.sql
--                                                                                    ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                   ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> ORDER BY <placeholder> ANN OF <placeholder>
SELECT a FROM t ORDER BY /* c */ {{ c }} ANN OF {{ v }};
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                               ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                      ^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                              ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                     ^ - meta.statement - meta.interpolation
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^^ keyword.other.sql
--                       ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                          ^ comment.block.sql
--                            ^^ comment.block.sql punctuation.definition.comment.end.sql
--                               ^^ variable.name.column.sql punctuation.section.interpolation.begin.test
--                                  ^ variable.name.column.sql
--                                    ^^ variable.name.column.sql punctuation.section.interpolation.end.test
--                                       ^^^ keyword.other.cql
--                                           ^^ keyword.other.sql
--                                              ^^ punctuation.section.interpolation.begin.test
--                                                   ^^ punctuation.section.interpolation.end.test
--                                                     ^ punctuation.terminator.statement.sql

-- outputs as <column name>s and <cql type>
CREATE TABLE {{ t }} ({{ a }} int PRIMARY KEY, b list<{{ type }}>, c_{{ i }} text);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^ meta.statement.create.sql meta.table.sql - meta.interpolation
--           ^^^^^^^ meta.statement.create.sql meta.table.sql meta.interpolation.test
--                  ^ meta.statement.create.sql meta.table.sql - meta.group - meta.interpolation
--                   ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                    ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                              ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                   ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                                                          ^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                                                ^ - meta.statement - meta.group - meta.table
--           ^^^^^^^ entity.name.table.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^^ entity.name.column.sql
--                            ^^^ storage.type.sql
--                                                    ^^^^^^^^^^ meta.generic.cql support.type.sql
--                                                              ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                                   ^^^^^^^ entity.name.column.sql
--                                                                           ^^^^ storage.type.sql

-- outputs as columns and values of an <insert statement>
INSERT INTO {{ t }} ({{ a }}, b) VALUES ({{ x }}, '{{ y }}') USING TTL {{ ttl }};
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
--                                                          ^^^^^^^^^^^ meta.statement.insert.sql - meta.group - meta.interpolation
--                                                                     ^^^^^^^^^ meta.statement.insert.sql meta.interpolation.test
--                                                                              ^ - meta.statement - meta.interpolation
--          ^^^^^^^ variable.name.table.sql
--                  ^ punctuation.section.group.begin.sql
--                          ^ punctuation.separator.sequence.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                 ^^^^^^^ string.quoted.single.sql
--                                                        ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                              ^ punctuation.terminator.statement.sql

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

-- outputs, tags and comments in a string
SELECT a FROM t WHERE a = 'a{{ x }}b{% if y %}c{% endif %}{# d #}e';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string - meta.tag
--                        ^^ meta.statement.select.sql meta.string.sql - meta.interpolation - meta.tag
--                          ^^^^^^^ meta.statement.select.sql meta.string.sql meta.interpolation.test - meta.tag
--                                 ^ meta.statement.select.sql meta.string.sql - meta.interpolation - meta.tag
--                                  ^^^^^^^^^^ meta.statement.select.sql meta.string.sql meta.tag.test - meta.interpolation
--                                            ^ meta.statement.select.sql meta.string.sql - meta.interpolation - meta.tag
--                                             ^^^^^^^^^^^ meta.statement.select.sql meta.string.sql meta.tag.test - meta.interpolation
--                                                        ^^^^^^^^^ meta.statement.select.sql meta.string.sql - meta.interpolation - meta.tag
--                                                                 ^ - meta.statement - meta.string
--                          ^^^^^^^ string.quoted.single.sql
--                                 ^ string.quoted.single.sql
--                                  ^^^^^^^^^^ string.quoted.single.sql
--                                            ^ string.quoted.single.sql
--                                             ^^^^^^^^^^^ string.quoted.single.sql
--                                                        ^^^^^^^ string.quoted.single.sql comment.block.test
--                                                               ^ string.quoted.single.sql

-- outputs in quoted names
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

-- an output on several lines
SELECT a FROM {{ ref(
  't'
) }} WHERE b = 1;
-- <- meta.statement.select.sql variable.name.table.sql meta.interpolation.test
--^^ meta.statement.select.sql meta.interpolation.test
--  ^^^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--              ^ - meta.statement
--   ^^^^^ keyword.other.sql

-- outputs in comments
/* a {{ x }} b */ SELECT a FROM t; -- c {{ y }} d
-- <- comment.block.sql punctuation.definition.comment.begin.sql - meta.statement - meta.interpolation
--^^^ - meta.statement - meta.interpolation
--   ^^^^^^^ meta.interpolation.test - meta.statement
--          ^^^^^^ - meta.statement - meta.interpolation
--                ^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^^^^^^^ - meta.statement - meta.interpolation
--                                      ^^^^^^^ meta.interpolation.test - meta.statement
--                                             ^^ - meta.statement - meta.interpolation
--   ^^^^^^^ comment.block.sql
--           ^ comment.block.sql
--                                      ^^^^^^^ comment.line.double-dash.sql
--                                              ^ comment.line.double-dash.sql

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

-- CREATE KEYSPACE <placeholder>;
CREATE KEYSPACE {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--              ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                     ^ - meta.statement - meta.schema
--              ^^^^^^^ entity.name.database.sql

-- CREATE KEYSPACE <placeholder>; (comment before the name)
CREATE KEYSPACE /* c */ {{ t }};
-- <- meta.statement.create.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema - meta.interpolation
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.interpolation
--                      ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--                             ^ - meta.statement - meta.schema
--              ^^^^^^^ comment.block.sql
--                      ^^^^^^^ entity.name.database.sql

-- USE <placeholder>;
USE {{ t }};
-- <- meta.statement.use.sql
--^^ meta.statement.use.sql - meta.interpolation
--  ^^^^^^^ meta.statement.use.sql meta.interpolation.test
--         ^ - meta.statement
--  ^^^^^^^ variable.name.database.sql

-- USE <placeholder>; (comment before the name)
USE /* c */ {{ t }};
-- <- meta.statement.use.sql
--^^^^^^^^^^ meta.statement.use.sql - meta.interpolation
--          ^^^^^^^ meta.statement.use.sql meta.interpolation.test
--                 ^ - meta.statement
--  ^^^^^^^ comment.block.sql
--          ^^^^^^^ variable.name.database.sql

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

-- ALTER TABLE t RENAME <placeholder>; (comments before names)
ALTER TABLE t RENAME /* c */ {{ a }};
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.interpolation
--                           ^^^^^^^ meta.statement.alter.sql meta.table.sql meta.interpolation.test
--                                  ^ - meta.statement - meta.interpolation - meta.table
--                           ^^^^^^^ variable.name.column.sql
--                                  ^ punctuation.terminator.statement.sql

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

-- CREATE KEYSPACE <placeholder>; (words on several lines)
CREATE
KEYSPACE
/* c */
-- <- meta.statement.create.sql meta.schema.sql
--^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.create.sql meta.schema.sql entity.name.database.sql meta.interpolation.test
--^^^^^ meta.statement.create.sql meta.schema.sql meta.interpolation.test
--     ^ - meta.statement - meta.schema - meta.interpolation

-- USE <placeholder>; (words on several lines)
USE
/* c */
-- <- meta.statement.use.sql
--^^^^^ meta.statement.use.sql
-- ^^^^ comment.block.sql
{{ t }};
-- <- meta.statement.use.sql variable.name.database.sql meta.interpolation.test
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

-- outputs as columns of an index
CREATE INDEX i ON t (/* c */ {{b}});
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                  ^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                           ^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.interpolation.test
--                                ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                                 ^ - meta.statement - meta.index - meta.group
--                           ^^^^^ variable.name.column.sql

-- outputs as columns of a partition key
CREATE TABLE t (a int, b int, PRIMARY KEY ((/* c */ {{a}}, b)));
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                        ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.interpolation
--                                                  ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql meta.interpolation.test
--                                                       ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.interpolation
--                                                            ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                                             ^ - meta.statement - meta.table - meta.group
--                                                  ^^^^^ variable.name.column.sql

-- outputs as <keyspace name>s of DESCRIBE
DESCRIBE KEYSPACE /* c */ {{k}};
-- <- meta.statement.describe.sql - meta.interpolation
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql - meta.interpolation
--                        ^^^^^ meta.statement.describe.sql meta.interpolation.test
--                             ^ - meta.statement - meta.interpolation
--                        ^^^^^ variable.name.database.sql

-- comments in the column lists of an index and a partition key
CREATE INDEX i ON t (b, /* c */ {{d}});
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                  ^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                              ^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.interpolation.test
--                                   ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.interpolation
--                                    ^ - meta.statement - meta.index - meta.group
--                      ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                              ^^^^^ variable.name.column.sql

-- comments behind a column of a partition key
CREATE TABLE t (a int, PRIMARY KEY ((a, /* c */ {{b}})));
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                 ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.interpolation
--                                              ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql meta.interpolation.test
--                                                   ^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.interpolation
--                                                     ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                                      ^ - meta.statement - meta.table - meta.group
--                                      ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                              ^^^^^ variable.name.column.sql
