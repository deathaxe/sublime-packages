-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in PostgreSQL.sublime-syntax"

-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in MySQL.sublime-syntax"
-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in PostgreSQL.sublime-syntax"
-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in TSQL.sublime-syntax"
-- SYNTAX TEST "Packages/SQL/tests/embedding/Test Jinja in Cassandra.sublime-syntax"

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
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role - meta.interpolation
--    ^^^^^ meta.statement.alter.sql - meta.interpolation
--         ^^^^^^^ meta.statement.alter.sql meta.interpolation.test
--                ^^^^^^^^^^^^ meta.statement.alter.sql - meta.interpolation
--                            ^ - meta.statement - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^ meta.role.sql
--         ^^^^^^^ meta.role-name.sql

-- ALTER ROLE <placeholder> RENAME TO y; (comment before the name)
ALTER ROLE /* c */ {{ t }} RENAME TO y;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role - meta.interpolation
--    ^^^^^^^^^^^^^ meta.statement.alter.sql - meta.interpolation
--                 ^^^^^^^ meta.statement.alter.sql meta.interpolation.test
--                        ^^^^^^^^^^^^ meta.statement.alter.sql - meta.interpolation
--                                    ^ - meta.statement - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.role.sql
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
-- <- meta.statement.alter.sql meta.view.sql meta.other-name.sql meta.interpolation.test
--^^^^^^ meta.statement.alter.sql meta.view.sql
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

-- ALTER ROLE <placeholder> RENAME TO y; (words on several lines)
ALTER
ROLE
/* c */
-- <- meta.statement.alter.sql meta.role.sql
--^^^^^ meta.statement.alter.sql meta.role.sql
-- ^^^^ comment.block.sql
{{ t }} RENAME TO y;
-- <- meta.statement.alter.sql meta.role.sql meta.role-name.sql meta.interpolation.test
--^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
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
--^^^^^ meta.statement.lock.sql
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
