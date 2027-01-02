-- SYNTAX TEST "Packages/SQL/Cassandra.sublime-syntax"

-- ----------------------------------------------------------------------------
-- ADD IDENTITY statements
-- ----------------------------------------------------------------------------

-- ADD IDENTITY <identity> TO ROLE <role name>
ADD IDENTITY 'spiffe://a' TO ROLE r;
-- <- meta.statement.add.sql keyword.other.verb.sql - meta.identity
--^^ meta.statement.add.sql - meta.identity
--  ^^^^^^^^^ meta.statement.add.sql meta.identity.sql - meta.string
--           ^^^^^^^^^^^^ meta.statement.add.sql meta.identity.sql meta.string.sql
--                       ^^^^^^^^^^ meta.statement.add.sql meta.identity.sql - meta.string
--                                 ^ - meta.statement - meta.identity
--  ^^^^^^^^ keyword.other.noun.sql
--                        ^^ keyword.other.sql
--                           ^^^^ keyword.other.noun.sql
--                                ^ variable.name.role.sql
--                                 ^ punctuation.terminator.statement.sql

-- ADD IDENTITY IF NOT EXISTS <identity> TO ROLE <role name>
ADD IDENTITY IF NOT EXISTS i TO ROLE 'r' ;
-- <- meta.statement.add.sql - meta.identity
--^^ meta.statement.add.sql - meta.identity
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.add.sql meta.identity.sql
--                                      ^ meta.statement.add.sql - meta.identity
--                                       ^ - meta.statement
--           ^^ keyword.control.conditional.if.sql
--                         ^ variable.name.other.sql
--                           ^^ keyword.other.sql
--                                       ^ punctuation.terminator.statement.sql

-- ADD IDENTITY <identity> TO ROLE
ADD IDENTITY 'a' TO ROLE;
-- <- meta.statement.add.sql - meta.identity
--^^ meta.statement.add.sql - meta.identity
--  ^^^^^^^^^ meta.statement.add.sql meta.identity.sql - meta.string
--           ^^^ meta.statement.add.sql meta.identity.sql meta.string.sql
--              ^^^^^^^^ meta.statement.add.sql meta.identity.sql - meta.string
--                      ^ - meta.statement - meta.identity
--                  ^^^^ keyword.other.noun.sql
--                      ^ punctuation.terminator.statement.sql

-- ADD IDENTITY <identity> TO
ADD IDENTITY 'a' TO;
-- <- meta.statement.add.sql - meta.identity
--^^ meta.statement.add.sql - meta.identity
--  ^^^^^^^^^ meta.statement.add.sql meta.identity.sql - meta.string
--           ^^^ meta.statement.add.sql meta.identity.sql meta.string.sql
--              ^^^ meta.statement.add.sql meta.identity.sql - meta.string
--                 ^ - meta.statement - meta.identity
--               ^^ keyword.other.sql

-- ADD IDENTITY
ADD
-- <- meta.statement.add.sql
--^ meta.statement.add.sql
IDENTITY;
-- <- meta.statement.add.sql meta.identity.sql keyword.other.noun.sql
--^^^^^^ meta.statement.add.sql meta.identity.sql
--      ^ - meta.statement - meta.identity

-- ADD IDENTITY <identity> TO ROLE <role name> <comment>
ADD IDENTITY 'a' TO ROLE r/* c */;
-- <- meta.statement.add.sql - meta.identity
--^^ meta.statement.add.sql - meta.identity
--  ^^^^^^^^^ meta.statement.add.sql meta.identity.sql - meta.string
--           ^^^ meta.statement.add.sql meta.identity.sql meta.string.sql
--              ^^^^^^^^^^ meta.statement.add.sql meta.identity.sql - meta.string
--                        ^^^^^^^^ - meta.statement - meta.identity
--                        ^^ comment.block.sql punctuation.definition.comment.begin.sql

-- ADD (incomplete)
ADD
-- <- meta.statement.add.sql
--^ meta.statement.add.sql
SELECT * FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.add
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.add
--             ^ - meta.statement

-- ----------------------------------------------------------------------------
-- COMMENT statements
-- ----------------------------------------------------------------------------

-- COMMENT ON KEYSPACE <keyspace name> IS <string literal>
COMMENT ON KEYSPACE ks IS 'text';
-- <- meta.statement.comment.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql - meta.string
--                        ^^^^^^ meta.statement.comment.sql meta.string.sql
--                              ^ - meta.statement - meta.string
--      ^^ keyword.other.sql
--         ^^^^^^^^ keyword.other.noun.sql
--                  ^^ variable.name.database.sql
--                     ^^ keyword.operator.assignment.is.sql
--                              ^ punctuation.terminator.statement.sql

-- COMMENT ON TABLE <table name> IS NULL
COMMENT ON TABLE ks.t IS NULL;
-- <- meta.statement.comment.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql
--                           ^ - meta.statement
--         ^^^^^ keyword.other.noun.sql
--               ^^ variable.name.database.sql
--                  ^ variable.name.table.sql
--                       ^^^^ constant.language.null.sql

-- COMMENT ON COLUMNFAMILY <table name> IS <string literal>
COMMENT ON COLUMNFAMILY t IS 'text';
-- <- meta.statement.comment.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql - meta.string
--                           ^^^^^^ meta.statement.comment.sql meta.string.sql
--                                 ^ - meta.statement - meta.string
--         ^^^^^^^^^^^^ keyword.other.noun.sql
--                      ^ variable.name.table.sql

-- COMMENT ON COLUMN <table name> . <column name> IS <string literal>
COMMENT ON COLUMN ks.t.c IS 'text';
-- <- meta.statement.comment.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql - meta.string
--                          ^^^^^^ meta.statement.comment.sql meta.string.sql
--                                ^ - meta.statement - meta.string
--         ^^^^^^ keyword.other.noun.sql
--                   ^ variable.name.table.sql
--                     ^ variable.name.column.sql

-- COMMENT ON TYPE <udt name> IS <string literal>
COMMENT ON TYPE ks.ty IS 'text';
-- <- meta.statement.comment.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql - meta.string
--                       ^^^^^^ meta.statement.comment.sql meta.string.sql
--                             ^ - meta.statement - meta.string
--         ^^^^ keyword.other.noun.sql
--              ^^ variable.name.database.sql
--                 ^^ variable.name.other.sql

-- COMMENT ON FIELD <udt name> . <field name> IS <string literal>
COMMENT ON FIELD ty.f IS 'text';
-- <- meta.statement.comment.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql - meta.string
--                       ^^^^^^ meta.statement.comment.sql meta.string.sql
--                             ^ - meta.statement - meta.string
--         ^^^^^ keyword.other.noun.sql
--                  ^ variable.name.column.sql

-- COMMENT ON KEYSPACE <keyspace name> IS
COMMENT ON KEYSPACE ks IS;
-- <- meta.statement.comment.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql
--                       ^ - meta.statement
--                     ^^ keyword.operator.assignment.is.sql

-- COMMENT ON KEYSPACE
COMMENT ON KEYSPACE;
-- <- meta.statement.comment.sql
--^^^^^^^^^^^^^^^^^ meta.statement.comment.sql
--                 ^ - meta.statement
--         ^^^^^^^^ keyword.other.noun.sql
--                 ^ punctuation.terminator.statement.sql

-- COMMENT ON
COMMENT ON;
-- <- meta.statement.comment.sql keyword.other.verb.sql
--^^^^^^^^ meta.statement.comment.sql
--        ^ - meta.statement
--      ^^ keyword.other.sql
--        ^ punctuation.terminator.statement.sql

-- COMMENT ON FIELD <udt name> . <field name> IS NULL
COMMENT ON FIELD ks.ty.f IS NULL;
-- <- meta.statement.comment.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.comment.sql
--                              ^ - meta.statement
--               ^^ variable.name.database.sql
--                     ^ variable.name.column.sql
--                       ^^ keyword.operator.assignment.is.sql
--                          ^^^^ constant.language.null.sql
--                              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- Comments
-- ----------------------------------------------------------------------------

-- <documentation comment> ::= /** [ <text> ] */ , lines may begin with *
/**
-- <- comment.block.documentation.sql punctuation.definition.comment.begin.sql - meta.statement
--^ - meta.statement
--^ comment.block.documentation.sql punctuation.definition.comment.begin.sql
  * Selects all rows.
--^^^^^^^^^^^^^^^^^^^ - meta.statement
--^ comment.block.documentation.sql punctuation.definition.comment.sql
--  ^^^^^^^ comment.block.documentation.sql
--          ^^^ comment.block.documentation.sql
--              ^^^^^ comment.block.documentation.sql
  */
--^^ - meta.statement
--^^ comment.block.documentation.sql punctuation.definition.comment.end.sql

-- merge conflict markers between statements
<<<<<<< HEAD
-- <- meta.block.conflict.begin.diff punctuation.section.block.begin.diff - meta.statement
--^^^^^^^^^^ meta.block.conflict.begin.diff - meta.statement
--^^^^^ punctuation.section.block.begin.diff
--      ^^^^ entity.name.section.diff
SELECT a FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--             ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--             ^ punctuation.terminator.statement.sql
=======
-- <- meta.block.conflict.separator.diff punctuation.section.block.diff - meta.statement
--^^^^^ meta.block.conflict.separator.diff - meta.statement
--^^^^^ punctuation.section.block.diff
SELECT b FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--             ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--             ^ punctuation.terminator.statement.sql
>>>>>>> branch
-- <- meta.block.conflict.end.diff punctuation.section.block.end.diff - meta.statement
--^^^^^^^^^^^^ meta.block.conflict.end.diff - meta.statement
--^^^^^ punctuation.section.block.end.diff
--      ^^^^^^ entity.name.section.diff

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- <constant> ::= <string> | $$ <string> $$ | <integer> | <float> | <hex> | NaN | Infinity
SELECT 'it''s', $$a'b$$, 0x1A2F, 1.5e-3, -5, NaN, Infinity FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^ meta.statement.select.sql - meta.string
--     ^^^^^^^ meta.statement.select.sql meta.string.sql
--            ^^ meta.statement.select.sql - meta.string
--              ^^^^^^^ meta.statement.select.sql meta.string.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                               ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--      ^^ string.quoted.single.sql
--        ^^ string.quoted.single.sql constant.character.escape.sql
--          ^ string.quoted.single.sql
--           ^ string.quoted.single.sql punctuation.definition.string.end.sql
--            ^ punctuation.separator.sequence.sql
--              ^^ string.quoted.dollar.sql punctuation.definition.string.begin.sql
--                ^^^ string.quoted.dollar.sql
--                   ^^ string.quoted.dollar.sql punctuation.definition.string.end.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^ meta.number.integer.hexadecimal.sql constant.numeric.base.sql
--                         ^^^^ meta.number.integer.hexadecimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                 ^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^ keyword.operator.arithmetic.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^ constant.language.nan.cql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^^^^^^ constant.language.infinity.cql
--                                                         ^^^^ keyword.other.sql
--                                                              ^ variable.name.table.sql
--                                                               ^ punctuation.terminator.statement.sql

-- <routine invocation>: meta.function-call covers the name, not its qualifiers (FROM clauses)
SELECT * FROM d . s . f (1);
-- <- meta.statement.select.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                    ^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                      ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                         ^ - meta.statement - meta.group - meta.function-call.arguments
--            ^ variable.namespace.sql - variable.function
--              ^ punctuation.accessor.dot.sql
--                ^ variable.namespace.sql - variable.function
--                  ^ punctuation.accessor.dot.sql
--                    ^ variable.function.sql - support.function

-- <call statement>: meta.function-call covers the name of the routine only
CALL d.s.p(1);
-- <- meta.statement.call.sql - meta.function-call
--^^^^^^^ meta.statement.call.sql - meta.function-call
--       ^ meta.statement.call.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--        ^^^ meta.statement.call.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--           ^ - meta.statement - meta.group - meta.function-call.arguments
--   ^ variable.namespace.sql - variable.function
--    ^ punctuation.accessor.dot.sql
--     ^ variable.namespace.sql - variable.function
--      ^ punctuation.accessor.dot.sql
--       ^ variable.function.sql - support.function

-- <direct invocation> ::= <expression> . <method name> [ <SQL argument list> ]
SELECT (x).m(1), f(1) . g(2) FROM t;
-- <- meta.statement.select.sql - meta.group - meta.function-call
--^^^^^ meta.statement.select.sql - meta.group - meta.function-call
--     ^^^ meta.statement.select.sql meta.group.sql - meta.function-call
--        ^ meta.statement.select.sql - meta.group - meta.function-call
--         ^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--          ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--             ^^ meta.statement.select.sql - meta.group - meta.function-call
--               ^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                   ^^^ meta.statement.select.sql - meta.group - meta.function-call
--                      ^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                       ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                          ^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call
--                                 ^ - meta.statement
--        ^ punctuation.accessor.dot.sql
--         ^ variable.function.sql
--                    ^ punctuation.accessor.dot.sql
--                      ^ variable.function.sql

-- <direct invocation>: a method is no built-in type or function of the same name
SELECT (x).char(1) * 2 FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--     ^^^ meta.statement.select.sql meta.group.sql - meta.function-call
--        ^ meta.statement.select.sql - meta.function-call - meta.group
--         ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--             ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                ^^^^^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                           ^ - meta.statement
--         ^^^^ variable.function.sql - storage
--                 ^ keyword.operator.arithmetic.sql - constant

-- <field reference>: a reserved word behind a dot is no method name
SELECT t. FROM (a), (b). FROM (c);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--             ^^^ meta.statement.select.sql meta.group.sql - meta.function-call
--                ^^ meta.statement.select.sql - meta.function-call - meta.group
--                  ^^^ meta.statement.select.sql meta.group.sql - meta.function-call
--                     ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                            ^^^ meta.statement.select.sql meta.group.sql - meta.function-call
--                               ^ - meta.statement
--        ^^^^ keyword.other.sql - support.function
--                       ^^^^ keyword.other.sql - support.function

-- ----------------------------------------------------------------------------
-- ALLOCATE statements
-- ----------------------------------------------------------------------------

-- ALLOCATE <descriptor name> (ISO SQL only)
ALLOCATE DESCRIPTOR d ;
-- <- - keyword.other.verb - meta.statement.allocate

-- GET <descriptor name> (ISO SQL only)
GET DESCRIPTOR d ;
-- <- - keyword.other.verb - meta.statement.get

-- ----------------------------------------------------------------------------
-- ALTER DOMAIN statements
-- ----------------------------------------------------------------------------

-- ALTER DOMAIN <domain name> DROP DEFAULT (no Cassandra statement)
ALTER DOMAIN d DROP DEFAULT;
-- <- meta.statement.alter.sql
--^^^^ meta.statement.alter.sql
--    ^^^^^^^^^ - meta.statement
--             ^^^^^ meta.statement.drop.sql
--                  ^^^^^^^^ - meta.statement
--    ^^^^^^ - keyword.other

-- ----------------------------------------------------------------------------
-- ALTER FUNCTION statements
-- ----------------------------------------------------------------------------

-- ALTER FUNCTION <function name> RETURNS NULL ON NULL INPUT (no Cassandra statement)
ALTER FUNCTION f RETURNS NULL ON NULL INPUT;
-- <- meta.statement.alter.sql
--^^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement - meta.function
--    ^^^^^^^^ - keyword.other
--             ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- ALTER INDEX statements
-- ----------------------------------------------------------------------------

-- ALTER INDEX <index name> RENAME TO <new name> (no Cassandra statement)
ALTER INDEX i RENAME TO j;
-- <- meta.statement.alter.sql
--^^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^^^^^^ - meta.statement - meta.index
--    ^^^^^ keyword.other.sql
--          ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- ALTER KEYSPACE statements
-- ----------------------------------------------------------------------------

-- ALTER KEYSPACE IF EXISTS <keyspace name> WITH <option> AND <option>
ALTER KEYSPACE IF EXISTS k WITH replication = {'class': 'SimpleStrategy'} AND durable_writes = true;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.schema - meta.string
--^^^^ meta.statement.alter.sql - meta.schema - meta.string
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.string - meta.braces
--                                            ^ meta.statement.alter.sql meta.schema.sql meta.braces.cql - meta.string
--                                             ^^^^^^^ meta.statement.alter.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                    ^^ meta.statement.alter.sql meta.schema.sql meta.braces.cql - meta.string
--                                                      ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                                      ^ meta.statement.alter.sql meta.schema.sql meta.braces.cql - meta.string
--                                                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql - meta.braces - meta.string
--                                                                                                 ^ - meta.statement - meta.schema
--^^^ keyword.other.verb.sql
--    ^^^^^^^^ keyword.other.noun.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^^^^ support.function.sql
--                       ^ variable.name.database.sql
--                         ^^^^ keyword.other.sql
--                              ^^^^^^^^^^^ variable.parameter.sql
--                                          ^ keyword.operator.assignment.sql
--                                            ^ punctuation.section.braces.begin.sql
--                                             ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^^^^^ string.quoted.single.sql
--                                                   ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ punctuation.separator.key-value.sql
--                                                      ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                       ^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                                     ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                      ^ punctuation.section.braces.end.sql
--                                                                        ^^^ keyword.operator.logical.sql
--                                                                            ^^^^^^^^^^^^^^ variable.parameter.sql
--                                                                                           ^ keyword.operator.assignment.sql
--                                                                                             ^^^^ constant.language.boolean.true.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- ALTER KEYSPACE <keyspace name> WITH <identifier> = <identifier> AND <identifier> = <constant> AND <identifier> = <identifier>
ALTER KEYSPACE k WITH a = b AND c = true AND d = /* c */ e/**/ AND f = a1c395ee-b41f-11e5-9f22-ba0be0483c18;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                                                                                         ^ - meta.statement - meta.schema
--^^^ keyword.other.verb.sql
--    ^^^^^^^^ keyword.other.noun.sql
--             ^ variable.name.database.sql
--               ^^^^ keyword.other.sql
--                    ^ variable.parameter.sql
--                      ^ keyword.operator.assignment.sql
--                        ^ constant.other.sql
--                          ^^^ keyword.operator.logical.sql
--                              ^ variable.parameter.sql
--                                ^ keyword.operator.assignment.sql
--                                  ^^^^ constant.language.boolean.true.sql
--                                       ^^^ keyword.operator.logical.sql
--                                           ^ variable.parameter.sql
--                                             ^ keyword.operator.assignment.sql
--                                               ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                                  ^ comment.block.sql
--                                                    ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                                       ^ constant.other.sql
--                                                        ^^ comment.block.sql punctuation.definition.comment.begin.sql - constant.other
--                                                          ^^ comment.block.sql punctuation.definition.comment.end.sql - constant.other
--                                                             ^^^ keyword.operator.logical.sql
--                                                                 ^ variable.parameter.sql
--                                                                   ^ keyword.operator.assignment.sql
--                                                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid.cql
--                                                                                                         ^ punctuation.terminator.statement.sql

-- ALTER KEYSPACE <keyspace name> WITH <identifier> = AND <identifier> = (unterminated)
ALTER KEYSPACE k WITH a = AND b =;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                               ^ - meta.statement - meta.schema
--^^^ keyword.other.verb.sql
--    ^^^^^^^^ keyword.other.noun.sql
--             ^ variable.name.database.sql
--               ^^^^ keyword.other.sql
--                    ^ variable.parameter.sql
--                      ^ keyword.operator.assignment.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^ variable.parameter.sql
--                              ^ keyword.operator.assignment.sql
--                               ^ punctuation.terminator.statement.sql

-- ALTER KEYSPACE <keyspace name> WITH <option>
ALTER KEYSPACE k
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--^^^ keyword.other.verb.sql
--    ^^^^^^^^ keyword.other.noun.sql
--             ^ variable.name.database.sql
WITH
-- <- meta.statement.alter.sql meta.schema.sql keyword.other.sql
--^^ meta.statement.alter.sql meta.schema.sql
--^^ keyword.other.sql
durable_writes = false;
-- <- meta.statement.alter.sql meta.schema.sql variable.parameter.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                    ^ - meta.statement
--^^^^^^^^^^^^ variable.parameter.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^ constant.language.boolean.false.sql
--                    ^ punctuation.terminator.statement.sql

-- ALTER KEYSPACE <keyspace name> WITH
ALTER KEYSPACE k WITH;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                   ^ - meta.statement - meta.schema
--^^^ keyword.other.verb.sql
--    ^^^^^^^^ keyword.other.noun.sql
--             ^ variable.name.database.sql
--               ^^^^ keyword.other.sql
--                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER MATERIALIZED VIEW statements
-- ----------------------------------------------------------------------------

-- ALTER MATERIALIZED VIEW <view name> WITH <table options>
ALTER MATERIALIZED VIEW mv WITH comment = 'x';
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.view
--^^^^ meta.statement.alter.sql - meta.view - meta.string
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.string
--                                        ^^^ meta.statement.alter.sql meta.view.sql meta.string.sql
--                                           ^ - meta.statement - meta.view
--^^^ keyword.other.verb.sql
--    ^^^^^^^^^^^^ keyword.other.noun.sql
--                 ^^^^ keyword.other.noun.sql
--                      ^^ variable.name.other.sql
--                         ^^^^ keyword.other.sql
--                              ^^^^^^^ variable.parameter.sql
--                                      ^ keyword.operator.assignment.sql
--                                        ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                         ^ string.quoted.single.sql
--                                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^ punctuation.terminator.statement.sql

-- ALTER MATERIALIZED (incomplete)
ALTER MATERIALIZED;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.view
--^^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql
--                ^ - meta.statement - meta.view
--    ^^^^^^^^^^^^ keyword.other.noun.sql
--                ^ punctuation.terminator.statement.sql

-- ALTER MATERIALIZED VIEW <name> (one word per line)
ALTER
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.view
--^^^ meta.statement.alter.sql - meta.view
MATERIALIZED
-- <- meta.statement.alter.sql meta.view.sql keyword.other.noun.sql
--^^^^^^^^^^ meta.statement.alter.sql meta.view.sql
VIEW
-- <- meta.statement.alter.sql meta.view.sql keyword.other.noun.sql
--^^ meta.statement.alter.sql meta.view.sql
x;
-- <- meta.statement.alter.sql meta.view.sql

-- ALTER MATERIALIZED VIEW IF EXISTS <view name> WITH <table options>
ALTER MATERIALIZED VIEW IF EXISTS mv WITH comment = 'x';
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.view - meta.string
--^^^^ meta.statement.alter.sql - meta.view - meta.string
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.string
--                                                  ^^^ meta.statement.alter.sql meta.view.sql meta.string.sql
--                                                     ^ - meta.statement - meta.view - meta.string
--^^^ keyword.other.verb.sql
--    ^^^^^^^^^^^^ keyword.other.noun.sql
--                 ^^^^ keyword.other.noun.sql
--                      ^^ keyword.control.conditional.if.sql
--                         ^^^^^^ support.function.sql
--                                ^^ variable.name.other.sql
--                                   ^^^^ keyword.other.sql
--                                        ^^^^^^^ variable.parameter.sql
--                                                ^ keyword.operator.assignment.sql
--                                                  ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                   ^ string.quoted.single.sql
--                                                    ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- ALTER PROPERTY GRAPH <property graph name> ADD VERTEX TABLES ( <table name> ) (no Cassandra statement)
ALTER PROPERTY GRAPH g ADD VERTEX TABLES (t);
-- <- meta.statement.alter.sql keyword.other.verb.sql
--^^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement - meta.function-call - meta.graph
--                                ^^^^^^^ meta.function-call.identifier.sql - meta.statement - meta.group
--                                       ^^^ meta.function-call.arguments.sql meta.group.sql - meta.statement
--                                          ^ - meta.statement - meta.function-call - meta.group
--             ^^^^^ - keyword.other
--                   ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- ALTER ROLE statements
-- ----------------------------------------------------------------------------

-- ALTER ROLE <role name> WITH PASSWORD = <string> AND SUPERUSER = <boolean>
ALTER ROLE r WITH PASSWORD = 'y' AND SUPERUSER = false;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.role - meta.string
--^^^^ meta.statement.alter.sql - meta.role - meta.string
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.string
--                           ^^^ meta.statement.alter.sql meta.role.sql meta.string.sql
--                              ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.string
--                                                    ^ - meta.statement - meta.role
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^ variable.name.role.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^ variable.parameter.sql
--                         ^ keyword.operator.assignment.sql
--                           ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^ string.quoted.single.sql
--                             ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^^^ keyword.operator.logical.sql
--                                   ^^^^^^^^^ variable.parameter.sql
--                                             ^ keyword.operator.assignment.sql
--                                               ^^^^^ constant.language.boolean.false.sql
--                                                    ^ punctuation.terminator.statement.sql

-- ALTER ROLE <role name> WITH ACCESS FROM ALL CIDRS AND LOGIN = <boolean>
ALTER ROLE r WITH ACCESS FROM ALL CIDRS AND LOGIN = true;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                                      ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^ variable.name.role.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^ keyword.other.sql
--                       ^^^^ keyword.other.sql
--                            ^^^ storage.modifier.cql
--                                ^^^^^ variable.parameter.sql
--                                      ^^^ keyword.operator.logical.sql
--                                          ^^^^^ variable.parameter.sql
--                                                ^ keyword.operator.assignment.sql
--                                                  ^^^^ constant.language.boolean.true.sql
--                                                      ^ punctuation.terminator.statement.sql

-- ALTER ROLE <role name> WITH
ALTER ROLE r WITH;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--               ^ - meta.statement - meta.role
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^ variable.name.role.sql
--           ^^^^ keyword.other.sql
--               ^ punctuation.terminator.statement.sql

-- ALTER ROLE IF EXISTS <role name> WITH <role options>
ALTER ROLE IF EXISTS r WITH LOGIN = true;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                      ^ - meta.statement - meta.role
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ support.function.sql
--                   ^ variable.name.role.sql
--                     ^^^^ keyword.other.sql
--                          ^^^^^ variable.parameter.sql
--                                ^ keyword.operator.assignment.sql
--                                  ^^^^ constant.language.boolean.true.sql
--                                      ^ punctuation.terminator.statement.sql

-- ALTER ROLE <role name> WITH GENERATED PASSWORD
ALTER ROLE r WITH GENERATED PASSWORD;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                  ^ - meta.statement - meta.role
--                ^^^^^^^^^ storage.modifier.cql
--                          ^^^^^^^^ storage.modifier.cql
--                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER SEQUENCE statements
-- ----------------------------------------------------------------------------

-- ALTER SEQUENCE <sequence name> RESTART (no Cassandra statement)
ALTER SEQUENCE s RESTART;
-- <- meta.statement.alter.sql
--^^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^^^^^ - meta.statement
--    ^^^^^^^^ - keyword.other

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLE <table name> ADD <column name> <cql type>
ALTER TABLE someentity_by_somefield add usefulfield text;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                      ^ - meta.statement
-- ^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^ variable.name.table
--                                  ^^^ keyword.other.verb.sql
--                                      ^^^^^^^^^^^ entity.name.column.sql
--                                                  ^^^^ storage.type
--                                                      ^ punctuation.terminator.statement

-- ALTER TABLE <table name> ADD <column name> <cql type>
ALTER TABLE someentity_by_somefield
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^ variable.name.table.sql
    add usefulfield text;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                      ^ - meta.statement
--  ^^^ keyword.other.verb.sql
--      ^^^^^^^^^^^ entity.name.column.sql
--                  ^^^^ storage.type
--                      ^ punctuation.terminator.statement

-- ALTER TABLE <table name> DROP <column name>
ALTER TABLE someentity_by_somefield
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^ variable.name.table.sql
    DROP unnecessaryfield;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                       ^ - meta.statement
--  ^^^^ keyword.other.verb.sql
--       ^^^^^^^^^^^^^^^^ variable.name.column
--                       ^ punctuation.terminator.statement

-- ALTER TABLE <table name> ADD ( <column definition> [ , ... ] )
ALTER TABLE t ADD (a int, b text);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                               ^ - meta.statement - meta.table - meta.group
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^ keyword.other.verb.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.name.column.sql
--                   ^^^ storage.type.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^ variable.name.column.sql
--                          ^^^^ storage.type.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.terminator.statement.sql

-- ALTER TABLE IF EXISTS <table name> DROP ( <column name> [ , ... ] )
ALTER TABLE IF EXISTS t DROP (a, b);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                           ^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                 ^ - meta.statement - meta.table - meta.group
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^^^^ support.function.sql
--                    ^ variable.name.table.sql
--                      ^^^^ keyword.other.verb.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^ variable.name.column.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ variable.name.column.sql
--                                ^ punctuation.section.group.end.sql
--                                 ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> RENAME <column name> TO <column name> AND <column name> TO <column name>
ALTER TABLE t RENAME a TO b AND c TO d;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                    ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^^^^ keyword.other.verb.sql
--                   ^ variable.name.column.sql
--                     ^^ keyword.other.sql
--                        ^ variable.name.column.sql
--                          ^^^ keyword.operator.logical.sql
--                              ^ variable.name.column.sql
--                                ^^ keyword.other.sql
--                                   ^ variable.name.column.sql
--                                    ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> RENAME (incomplete)
ALTER TABLE t RENAME;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                  ^ - meta.statement - meta.table
--            ^^^^^^ keyword.other.verb.sql
--                  ^ punctuation.terminator.statement.sql
SELECT;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^ meta.statement.select.sql
--    ^ - meta.statement

-- ALTER TABLE <table name> RENAME <column name> (incomplete)
ALTER TABLE t RENAME a;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                    ^ - meta.statement - meta.table
--            ^^^^^^ keyword.other.verb.sql
--                   ^ variable.name.column.sql
--                    ^ punctuation.terminator.statement.sql
SELECT;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^ meta.statement.select.sql
--    ^ - meta.statement

-- ALTER TABLE <table name> WITH <option> AND <option>
ALTER TABLE t WITH comment = 'x' AND gc_grace_seconds = 0;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table - meta.string
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.string
--                           ^^^ meta.statement.alter.sql meta.table.sql meta.string.sql
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.string
--                                                       ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^^ variable.parameter.sql
--                         ^ keyword.operator.assignment.sql
--                           ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^ string.quoted.single.sql
--                             ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^^^ keyword.operator.logical.sql
--                                   ^^^^^^^^^^^^^^^^ variable.parameter.sql
--                                                    ^ keyword.operator.assignment.sql
--                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                       ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD IF NOT EXISTS <column name> <cql type>
ALTER TABLE t ADD IF NOT EXISTS c int;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                   ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^ keyword.other.verb.sql
--                ^^ keyword.control.conditional.if.sql
--                   ^^^ keyword.operator.logical.sql
--                       ^^^^^^ support.function.sql
--                              ^ entity.name.column.sql
--                                ^^^ storage.type.sql
--                                   ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD IF NOT EXISTS <column name> <cql type> STATIC
ALTER TABLE t ADD IF NOT EXISTS c frozen<list<text>> static;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                         ^ - meta.statement - meta.table
--                ^^ keyword.control.conditional.if.sql
--                   ^^^ keyword.operator.logical.sql
--                       ^^^^^^ support.function.sql
--                              ^ entity.name.column.sql
--                                ^^^^^^ storage.type.cql
--                                      ^^^^^^^^^^^^ meta.generic.cql
--                                       ^^^^ storage.type.cql
--                                            ^^^^ storage.type.sql
--                                                   ^^^^^^ storage.modifier.cql
--                                                         ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD IF NOT EXISTS <column name> <cql type> STATIC , <column name> <cql type> MASKED WITH <function call> , <column name> <cql type> ;
ALTER TABLE t ADD IF NOT EXISTS a int STATIC, b uuid MASKED WITH mask_inner(1, 2), c frozen<list<int>>;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.function-call
--                                                               ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.function-call.identifier.sql - meta.group
--                                                                         ^^^^^^ meta.statement.alter.sql meta.table.sql meta.function-call.arguments.sql meta.group.sql
--                                                                               ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.function-call - meta.group
--                                                                                                    ^ - meta.statement - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^ keyword.other.verb.sql
--                ^^ keyword.control.conditional.if.sql
--                   ^^^ keyword.operator.logical.sql
--                       ^^^^^^ support.function.sql
--                              ^ entity.name.column.sql
--                                ^^^ storage.type.sql
--                                    ^^^^^^ storage.modifier.cql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ entity.name.column.sql
--                                              ^^^^ storage.type.sql
--                                                   ^^^^^^ storage.modifier.cql
--                                                          ^^^^ keyword.other.sql
--                                                               ^^^^^^^^^^ support.function.sql
--                                                                         ^ punctuation.section.arguments.begin.sql
--                                                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                           ^ punctuation.separator.arguments.sql
--                                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                              ^ punctuation.section.arguments.end.sql
--                                                                               ^ punctuation.separator.sequence.sql
--                                                                                 ^ entity.name.column.sql
--                                                                                   ^^^^^^ storage.type.cql
--                                                                                         ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                                                                          ^^^^ meta.generic.cql storage.type.cql
--                                                                                              ^ meta.generic.cql meta.generic.cql punctuation.definition.generic.begin.cql
--                                                                                               ^^^ meta.generic.cql meta.generic.cql storage.type.sql
--                                                                                                  ^ meta.generic.cql meta.generic.cql punctuation.definition.generic.end.cql
--                                                                                                   ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                                                                    ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP IF EXISTS <column name>
ALTER TABLE t DROP IF EXISTS c;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                            ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^^ keyword.other.verb.sql
--                 ^^ keyword.control.conditional.if.sql
--                    ^^^^^^ support.function.sql
--                           ^ variable.name.column.sql
--                            ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP IF EXISTS <column name>, named like a type
ALTER TABLE t DROP IF EXISTS timestamp;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                    ^ - meta.statement - meta.table
--                 ^^ keyword.control.conditional.if.sql
--                    ^^^^^^ support.function.sql
--                           ^^^^^^^^^ variable.name.column.sql - storage
--                                    ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD <column name> <data type> MASKED WITH DEFAULT ;
ALTER TABLE t ADD v text MASKED WITH DEFAULT;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                          ^ - meta.statement - meta.table
--            ^^^ keyword.other.verb.sql
--                ^ entity.name.column.sql
--                  ^^^^ storage.type.sql
--                       ^^^^^^ storage.modifier.cql - variable.name.column
--                              ^^^^ keyword.other.sql
--                                   ^^^^^^^ constant.language.default.sql
--                                          ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER <column name> MASKED WITH <function name> ( ) ;
ALTER TABLE t ALTER v MASKED WITH mask_default();
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.function-call
--                                ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.function-call.identifier.sql - meta.group
--                                            ^^ meta.statement.alter.sql meta.table.sql meta.function-call.arguments.sql meta.group.sql
--                                              ^ - meta.statement - meta.table - meta.function-call - meta.group
--            ^^^^^ keyword.other.verb.sql
--                  ^ variable.name.column.sql
--                    ^^^^^^ storage.modifier.cql
--                           ^^^^ keyword.other.sql
--                                            ^ punctuation.section.arguments.begin.sql
--                                             ^ punctuation.section.arguments.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER <column name> DROP MASKED ;
ALTER TABLE t ALTER v DROP MASKED;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                               ^ - meta.statement - meta.table
--            ^^^^^ keyword.other.verb.sql
--                  ^ variable.name.column.sql
--                    ^^^^ keyword.other.verb.sql
--                         ^^^^^^ storage.modifier.cql
--                               ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER IF EXISTS <column name> DROP MASKED
ALTER TABLE t ALTER IF EXISTS v DROP MASKED;
-- <- meta.statement.alter.sql keyword.other.verb.sql
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                         ^ - meta.statement
--            ^^^^^ keyword.other.verb.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^^^^ support.function.sql
--                            ^ variable.name.column.sql
--                              ^^^^ keyword.other.verb.sql

-- ALTER TABLE <table name> ALTER [ IF EXISTS ] <column name> CHECK <column constraint> [ AND <column constraint> ... ]
ALTER TABLE t ALTER IF EXISTS v CHECK v >= 500 AND v < 900;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                        ^ - meta.statement - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^^^ keyword.other.verb.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^^^^ support.function.sql
--                            ^ variable.name.column.sql
--                              ^^^^^ keyword.other.verb.sql
--                                    ^ variable.name.column.sql
--                                      ^^ keyword.operator.comparison.sql
--                                         ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^ keyword.operator.logical.sql
--                                                 ^ variable.name.column.sql
--                                                   ^ keyword.operator.comparison.sql
--                                                     ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER <column name> DROP CHECK ;
ALTER TABLE t ALTER v DROP CHECK;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                              ^ - meta.statement - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^^^ keyword.other.verb.sql
--                  ^ variable.name.column.sql
--                    ^^^^ keyword.other.verb.sql
--                         ^^^^^ keyword.other.verb.sql
--                              ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD <column name> <cql type> CHECK <column constraint> , <column name> <cql type>
ALTER TABLE t ADD x int CHECK x > 0, y int;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                        ^ - meta.statement - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^ keyword.other.verb.sql
--                ^ entity.name.column.sql
--                  ^^^ storage.type.sql
--                      ^^^^^ keyword.other.verb.sql
--                            ^ variable.name.column.sql - variable.other
--                              ^ keyword.operator.comparison.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^ entity.name.column.sql
--                                     ^^^ storage.type.sql
--                                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name>
ALTER TABLE t;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^ meta.statement.alter.sql meta.table.sql
--           ^ - meta.statement - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--           ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP IF EXISTS ( <column name> , <column name> )
ALTER TABLE t DROP IF EXISTS (a, b);
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                           ^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                                 ^ - meta.statement - meta.group - meta.table
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.noun.sql
--          ^ variable.name.table.sql
--            ^^^^ keyword.other.verb.sql
--                 ^^ keyword.control.conditional.if.sql
--                    ^^^^^^ support.function.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^ variable.name.column.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ variable.name.column.sql
--                                ^ punctuation.section.group.end.sql
--                                 ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER <column name> TYPE <cql type>
ALTER TABLE t ALTER c TYPE int;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                            ^ - meta.statement - meta.table
--            ^^^^^ keyword.other.verb.sql
--                  ^ variable.name.column.sql
--                    ^^^^ keyword.other.sql
--                         ^^^ storage.type.sql
--                            ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER <column name> TYPE
ALTER TABLE t ALTER c TYPE;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                        ^ - meta.statement - meta.table
--                    ^^^^ keyword.other.sql
--                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP COMPACT STORAGE
ALTER TABLE t DROP COMPACT STORAGE;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                ^ - meta.statement - meta.table
--            ^^^^ keyword.other.verb.sql
--                 ^^^^^^^ storage.modifier.cql
--                         ^^^^^^^ storage.modifier.cql
--                                ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP COMPACT STORAGE
ALTER TABLE t DROP COMPACT
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                 ^^^^^^^ storage.modifier.cql
STORAGE;
-- <- meta.statement.alter.sql meta.table.sql storage.modifier.cql
--^^^^^ meta.statement.alter.sql meta.table.sql
--     ^ - meta.statement - meta.table

-- ALTER TABLE <table name> DROP <column name>
ALTER TABLE t DROP compact;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                        ^ - meta.statement - meta.table
--                 ^^^^^^^ variable.name.column.sql - storage
--                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP <column name> USING TIMESTAMP <integer>
ALTER TABLE t DROP c USING TIMESTAMP 1;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                    ^ - meta.statement - meta.table
--                   ^^^^^ keyword.other.sql
--                         ^^^^^^^^^ variable.parameter.sql
--                                    ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP ( <column name> , <column name> ) USING
--   TIMESTAMP
ALTER TABLE t DROP (a, b) USING TIMESTAMP;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                 ^^^^^^ meta.statement.alter.sql meta.table.sql meta.group.sql
--                       ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.group
--                                       ^ - meta.statement - meta.table
--                              ^^^^^^^^^ variable.parameter.sql
--                                       ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP <column name> USING
ALTER TABLE t DROP c USING;
-- <- meta.statement.alter.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                        ^ - meta.statement - meta.table
--                   ^^^^^ keyword.other.sql
--                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER TRANSFORM statements
-- ----------------------------------------------------------------------------

-- ALTER TRANSFORM FOR <type name> <group name> ( DROP ( <transform kind> ) ) (no Cassandra statement)
ALTER TRANSFORM FOR t g (DROP (TO SQL));
-- <- meta.statement.alter.sql keyword.other.verb.sql
--^^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^^ - meta.statement - meta.function-call - meta.transform
--                    ^^ meta.function-call.identifier.sql - meta.statement - meta.group
--                      ^ meta.function-call.arguments.sql meta.group.sql - meta.statement
--                       ^^^^^ meta.function-call.arguments.sql meta.group.sql meta.function-call.identifier.sql - meta.statement
--                            ^^^^^^^^ meta.function-call.arguments.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql - meta.statement
--                                    ^ meta.function-call.arguments.sql meta.group.sql - meta.statement
--                                     ^ - meta.statement - meta.function-call - meta.group
--    ^^^^^^^^^ - keyword.other
--                  ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- ALTER TRIGGER statements
-- ----------------------------------------------------------------------------

-- ALTER TRIGGER <trigger name> (no Cassandra statement)
ALTER TRIGGER x;
-- <- meta.statement.alter.sql
--^^^^ meta.statement.alter.sql
--    ^^^^^^^^^^ - meta.statement
--    ^^^^^^^ - keyword.other
--            ^ - variable.name.other - entity.name

-- ----------------------------------------------------------------------------
-- ALTER TYPE statements
-- ----------------------------------------------------------------------------

-- ALTER TYPE <udt name> ADD <field definition>
ALTER TYPE ty ADD c int;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                     ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^^ variable.name.other.sql
--            ^^^ keyword.other.verb.sql
--                ^ entity.name.column.sql
--                  ^^^ storage.type.sql
--                     ^ punctuation.terminator.statement.sql

-- ALTER TYPE IF EXISTS <udt name> ADD IF NOT EXISTS <field definition>
ALTER TYPE IF EXISTS ty ADD IF NOT EXISTS c frozen<list<text>>;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                                                            ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ support.function.sql
--                   ^^ variable.name.other.sql
--                      ^^^ keyword.other.verb.sql
--                          ^^ keyword.control.conditional.if.sql
--                             ^^^ keyword.operator.logical.sql
--                                 ^^^^^^ support.function.sql
--                                        ^ entity.name.column.sql
--                                          ^^^^^^ storage.type.cql
--                                                ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                                 ^^^^ meta.generic.cql storage.type.cql
--                                                     ^ meta.generic.cql meta.generic.cql punctuation.definition.generic.begin.cql
--                                                      ^^^^ meta.generic.cql meta.generic.cql storage.type.sql
--                                                          ^ meta.generic.cql meta.generic.cql punctuation.definition.generic.end.cql
--                                                           ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                            ^ punctuation.terminator.statement.sql

-- ALTER TYPE <udt name> RENAME IF EXISTS <identifier> TO <identifier> AND <identifier> TO <identifier>
ALTER TYPE ty RENAME IF EXISTS a TO b AND c TO d;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                                              ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^^ variable.name.other.sql
--            ^^^^^^ keyword.other.verb.sql
--                   ^^ keyword.control.conditional.if.sql
--                      ^^^^^^ support.function.sql
--                             ^ variable.name.column.sql
--                               ^^ keyword.other.sql
--                                  ^ variable.name.column.sql
--                                    ^^^ keyword.operator.logical.sql
--                                        ^ variable.name.column.sql
--                                          ^^ keyword.other.sql
--                                             ^ variable.name.column.sql
--                                              ^ punctuation.terminator.statement.sql

-- ALTER TYPE
ALTER TYPE;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^ meta.statement.alter.sql meta.type.sql
--        ^ - meta.statement - meta.type
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--        ^ punctuation.terminator.statement.sql

-- ALTER TYPE <udt name> ADD
ALTER TYPE ty ADD;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--               ^ - meta.statement - meta.type
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^^ variable.name.other.sql
--            ^^^ keyword.other.verb.sql
--               ^ punctuation.terminator.statement.sql

-- ALTER TYPE <udt name> RENAME <identifier> TO
ALTER TYPE ty RENAME a TO;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                       ^ - meta.statement - meta.type
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^^ variable.name.other.sql
--            ^^^^^^ keyword.other.verb.sql
--                   ^ variable.name.column.sql
--                     ^^ keyword.other.sql
--                       ^ punctuation.terminator.statement.sql

-- ALTER TYPE <udt name> ALTER <field name> TYPE <cql type>
ALTER TYPE ty ALTER c TYPE text;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                             ^ - meta.statement - meta.type
--            ^^^^^ keyword.other.verb.sql
--                  ^ variable.name.column.sql
--                    ^^^^ keyword.other.sql
--                         ^^^^ storage.type.sql
--                             ^ punctuation.terminator.statement.sql

-- ALTER TYPE <udt name> ALTER <field name> TYPE
ALTER TYPE ty ALTER c TYPE;
-- <- meta.statement.alter.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                        ^ - meta.statement - meta.type
--                    ^^^^ keyword.other.sql
--                        ^ punctuation.terminator.statement.sql

-- ALTER TYPE <udt name> ALTER
ALTER TYPE ty ALTER;
-- <- meta.statement.alter.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                 ^ - meta.statement - meta.type
--            ^^^^^ keyword.other.verb.sql
--                 ^ punctuation.terminator.statement.sql

-- ALTER TYPE <udt name>
ALTER TYPE ty
-- <- meta.statement.alter.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^ meta.statement.alter.sql meta.type.sql
ALTER TABLE t DROP c;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.table - meta.type
--^^^^ meta.statement.alter.sql - meta.table - meta.type
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.type
--                  ^ - meta.statement - meta.table

-- ----------------------------------------------------------------------------
-- ALTER USER statements
-- ----------------------------------------------------------------------------

-- ALTER USER <role name> WITH PASSWORD <string> SUPERUSER
ALTER USER u WITH PASSWORD 'x' SUPERUSER;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.role - meta.string
--^^^^ meta.statement.alter.sql - meta.role - meta.string
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.string
--                         ^^^ meta.statement.alter.sql meta.role.sql meta.string.sql
--                            ^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.string
--                                      ^ - meta.statement - meta.role
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^ variable.name.role.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^ variable.parameter.sql
--                         ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^ string.quoted.single.sql
--                           ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^^^^^^^^^ storage.modifier.cql
--                                      ^ punctuation.terminator.statement.sql

-- ALTER USER IF EXISTS <role name> NOSUPERUSER
ALTER USER IF EXISTS u NOSUPERUSER;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ support.function.sql
--                   ^ variable.name.role.sql
--                     ^^^^^^^^^^^ storage.modifier.cql
--                                ^ punctuation.terminator.statement.sql

-- ALTER USER <role name> WITH HASHED PASSWORD <string> SUPERUSER (quoted name)
ALTER USER 'u' WITH HASHED PASSWORD 'x' SUPERUSER;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.string
--                                  ^^^ meta.statement.alter.sql meta.role.sql meta.string.sql
--                                     ^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.string
--                                               ^ - meta.statement - meta.role
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^ variable.name.role.sql punctuation.definition.identifier.begin.sql
--          ^ variable.name.role.sql
--           ^ variable.name.role.sql punctuation.definition.identifier.end.sql
--             ^^^^ keyword.other.sql
--                  ^^^^^^ storage.modifier.cql
--                         ^^^^^^^^ variable.parameter.sql
--                                  ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^ string.quoted.single.sql
--                                    ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                      ^^^^^^^^^ storage.modifier.cql
--                                               ^ punctuation.terminator.statement.sql

-- ALTER USER <role name> WITH
ALTER USER u WITH;
-- <- meta.statement.alter.sql keyword.other.verb.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--               ^ - meta.statement - meta.role
--^^^ keyword.other.verb.sql
--    ^^^^ keyword.other.noun.sql
--         ^ variable.name.role.sql
--           ^^^^ keyword.other.sql
--               ^ punctuation.terminator.statement.sql

-- ALTER USER <role name> WITH GENERATED
ALTER USER u WITH GENERATED;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                         ^ - meta.statement - meta.role
--                ^^^^^^^^^ storage.modifier.cql
--                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- BATCH statements
-- ----------------------------------------------------------------------------

-- BEGIN BATCH <modification statement> ; <modification statement> ; APPLY BATCH
BEGIN BATCH
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^ meta.block.sql meta.statement.batch.sql
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.cql
  INSERT INTO t (a, b) VALUES (1, 2);
-- <- meta.block.sql meta.statement.batch.sql - meta.statement.insert
--^^^^^^^^^^^^^^ meta.block.sql meta.statement.insert.sql - meta.group - meta.statement.batch
--              ^^^^^^ meta.block.sql meta.statement.insert.sql meta.group.sql
--                    ^^^^^^^^ meta.block.sql meta.statement.insert.sql - meta.group
--                            ^^^^^^ meta.block.sql meta.statement.insert.sql meta.group.sql
--                                  ^ meta.block.sql - meta.statement - meta.group
--^^^^^^ keyword.other.verb.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ variable.name.column.sql
--                ^ punctuation.separator.sequence.sql
--                  ^ variable.name.column.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^ keyword.other.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql
  UPDATE t SET b = 3 WHERE a = 1;
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.update.sql
--                              ^ meta.block.sql - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^ variable.name.table.sql
--         ^^^ keyword.other.verb.sql
--             ^ variable.name.column.sql
--               ^ keyword.operator.assignment.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^^^^^ keyword.other.sql
--                         ^ variable.name.column.sql
--                           ^ keyword.operator.comparison.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql
APPLY BATCH;
-- <- meta.block.sql meta.statement.apply.sql keyword.other.sql
--^^^^^^^^^ meta.block.sql meta.statement.apply.sql
--         ^ - meta.statement
--^^^ keyword.other.sql
--    ^^^^^ keyword.other.cql
--         ^ punctuation.terminator.statement.sql

-- BEGIN UNLOGGED BATCH USING TIMESTAMP <integer> <modification statement> ; APPLY BATCH
BEGIN UNLOGGED BATCH USING TIMESTAMP 1 INSERT INTO t (a) VALUES (1); APPLY BATCH;
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.batch.sql - meta.statement.insert
--                                     ^^^^^^^^^^^^^^ meta.block.sql meta.statement.insert.sql - meta.group
--                                                   ^^^ meta.block.sql meta.statement.insert.sql meta.group.sql
--                                                      ^^^^^^^^ meta.block.sql meta.statement.insert.sql - meta.group
--                                                              ^^^ meta.block.sql meta.statement.insert.sql meta.group.sql
--                                                                 ^^ meta.block.sql - meta.group - meta.statement
--                                                                   ^^^^^^^^^^^ meta.block.sql meta.statement.apply.sql - meta.group
--                                                                              ^ - meta.statement - meta.block
--^^^ keyword.other.verb.sql
--    ^^^^^^^^ storage.modifier.cql
--             ^^^^^ keyword.other.cql
--                   ^^^^^ keyword.other.sql
--                         ^^^^^^^^^ variable.parameter.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^^^^^^ keyword.other.verb.sql
--                                            ^^^^ keyword.other.sql
--                                                 ^ variable.name.table.sql
--                                                   ^ punctuation.section.group.begin.sql
--                                                    ^ variable.name.column.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                       ^^^^^^ keyword.other.sql
--                                                              ^ punctuation.section.group.begin.sql
--                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                ^ punctuation.section.group.end.sql
--                                                                 ^ punctuation.terminator.statement.sql
--                                                                   ^^^^^ keyword.other.sql
--                                                                         ^^^^^ keyword.other.cql
--                                                                              ^ punctuation.terminator.statement.sql

-- BEGIN COUNTER BATCH <modification statement> APPLY BATCH
BEGIN COUNTER BATCH UPDATE t SET c = c + 1 WHERE a = 1 APPLY BATCH;
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^^^^ meta.block.sql meta.statement.batch.sql - meta.statement.update
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.update.sql
--                                                     ^^^^^^^^^^^ meta.block.sql meta.statement.apply.sql - meta.statement.update
--                                                                ^ - meta.statement - meta.block
--^^^ keyword.other.verb.sql
--    ^^^^^^^ storage.modifier.cql
--            ^^^^^ keyword.other.cql
--                  ^^^^^^ keyword.other.verb.sql
--                         ^ variable.name.table.sql
--                           ^^^ keyword.other.verb.sql
--                               ^ variable.name.column.sql
--                                 ^ keyword.operator.assignment.sql
--                                   ^ variable.name.column.sql
--                                     ^ keyword.operator.arithmetic.sql
--                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^^^^^ keyword.other.sql
--                                               ^ variable.name.column.sql
--                                                 ^ keyword.operator.comparison.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                     ^^^^^ keyword.other.sql
--                                                           ^^^^^ keyword.other.cql
--                                                                ^ punctuation.terminator.statement.sql

-- BEGIN BATCH <modification statement> APPLY BATCH ;
BEGIN BATCH DELETE FROM t WHERE a = 1 APPLY BATCH ;
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^ meta.block.sql meta.statement.batch.sql - meta.statement.delete
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.delete.sql
--                                    ^^^^^^^^^^^^ meta.block.sql meta.statement.apply.sql - meta.statement.delete
--                                                ^ - meta.statement - meta.block
--          ^^^^^^ keyword.other.verb.sql
--                                    ^^^^^ keyword.other.sql
--                                          ^^^^^ keyword.other.cql
--                                                ^ punctuation.terminator.statement.sql

-- BEGIN UNLOGGED BATCH <modification statement> ; APPLY BATCH
BEGIN UNLOGGED
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^ meta.block.sql meta.statement.batch.sql
--^^^ keyword.other.verb.sql
--    ^^^^^^^^ storage.modifier.cql
BATCH
-- <- meta.statement.batch.sql keyword.other.cql
--^^^ meta.statement.batch.sql
--^^^ keyword.other.cql
  DELETE FROM t WHERE a = 1;
-- <- meta.block.sql meta.statement.batch.sql - meta.statement.delete
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.delete.sql - meta.statement.batch
--                         ^ meta.block.sql - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.terminator.statement.sql
APPLY
-- <- meta.block.sql meta.statement.apply.sql keyword.other.sql
--^^^ meta.block.sql meta.statement.apply.sql
--^^^ keyword.other.sql
BATCH;
-- <- meta.block.sql meta.statement.apply.sql keyword.other.cql
--^^^ meta.block.sql meta.statement.apply.sql
--   ^ - meta.statement
--^^^ keyword.other.cql
--   ^ punctuation.terminator.statement.sql

-- BEGIN BATCH <modification statement> ; APPLY (incomplete, ends the batch statement)
BEGIN BATCH INSERT INTO t (a) VALUES (1); APPLY;
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^ meta.block.sql meta.statement.batch.sql - meta.statement.insert
--          ^^^^^^^^^^^^^^ meta.block.sql meta.statement.insert.sql - meta.group
--                        ^^^ meta.block.sql meta.statement.insert.sql meta.group.sql
--                           ^^^^^^^^ meta.block.sql meta.statement.insert.sql - meta.group
--                                   ^^^ meta.block.sql meta.statement.insert.sql meta.group.sql
--                                      ^^ meta.block.sql - meta.group - meta.statement
--                                        ^^^^^ meta.block.sql meta.statement.apply.sql - meta.group
--                                             ^ - meta.statement - meta.block
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.cql
--          ^^^^^^ keyword.other.verb.sql
--                 ^^^^ keyword.other.sql
--                      ^ variable.name.table.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^ variable.name.column.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^^ keyword.other.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.section.group.end.sql
--                                      ^ punctuation.terminator.statement.sql
--                                        ^^^^^ keyword.other.sql
--                                             ^ punctuation.terminator.statement.sql

-- BEGIN BATCH <incomplete statement> APPLY BATCH
BEGIN BATCH a APPLY BATCH; SELECT 1;
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^ meta.block.sql meta.statement.batch.sql
--          ^^ meta.block.sql - meta.statement
--            ^^^^^^^^^^^ meta.block.sql meta.statement.apply.sql
--                       ^^ - meta.statement
--                         ^^^^^^^^ meta.statement.select.sql
--                                 ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^ keyword.other.cql
--          ^ variable.name.column.sql
--            ^^^^^ keyword.other.sql
--                  ^^^^^ keyword.other.cql
--                       ^ punctuation.terminator.statement.sql
--                         ^^^^^^ keyword.other.verb.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql

-- <batch statement> : BEGIN BATCH, the modification statements and APPLY BATCH are
-- statements of their own
BEGIN BATCH USING TIMESTAMP 1
-- <- meta.block.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.batch.sql
  DELETE FROM t WHERE k = 1;
-- <- meta.block.sql meta.statement.batch.sql - meta.statement.delete
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.delete.sql - meta.statement.batch
--                         ^ meta.block.sql - meta.statement
APPLY BATCH ;
-- <- meta.block.sql meta.statement.apply.sql
--^^^^^^^^^^ meta.block.sql meta.statement.apply.sql
--          ^ - meta.statement - meta.block

-- <transaction statement> : BEGIN TRANSACTION, the statements and COMMIT TRANSACTION are
-- statements of their own
BEGIN TRANSACTION
-- <- meta.block.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
  SELECT * FROM t WHERE k = 1;
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.select.sql - meta.statement.transaction
--                           ^ meta.block.sql - meta.statement
COMMIT TRANSACTION ;
-- <- meta.block.sql meta.statement.commit.sql
--^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                 ^ - meta.statement - meta.block

-- <batch statement> : a comment behind APPLY BATCH is not part of the statement
BEGIN BATCH APPLY BATCH /* c */ ;
-- <- meta.block.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^ meta.block.sql meta.statement.batch.sql - meta.statement.apply
--          ^^^^^^^^^^^^ meta.block.sql meta.statement.apply.sql - meta.statement.batch
--                      ^^^^^^^^^ - meta.statement - meta.block

-- ----------------------------------------------------------------------------
-- BEGIN statements
-- ----------------------------------------------------------------------------

-- BEGIN TRANSACTION [ <let statement> ; ... ] [ <select statement> ; ] [ <conditional statement> ]
--   [ <modification statement> ; ... ] COMMIT TRANSACTION
BEGIN TRANSACTION
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--^^^ keyword.other.verb.sql
--    ^^^^^^^^^^^ keyword.other.noun.sql
  LET row1 = (SELECT balance, status FROM accounts WHERE id = ?);
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^ meta.block.sql meta.statement.declare.sql - meta.group
--           ^ meta.block.sql meta.statement.declare.sql meta.group.sql - meta.statement.select
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.declare.sql meta.group.sql meta.statement.select.sql
--                                                             ^ meta.block.sql meta.statement.declare.sql meta.group.sql - meta.statement.select
--                                                              ^ meta.block.sql - meta.group - meta.statement
--^^^ keyword.declaration.sql
--    ^^^^ variable.other.sql
--         ^ keyword.operator.assignment.sql
--           ^ punctuation.section.group.begin.sql
--            ^^^^^^ keyword.other.verb.sql
--                   ^^^^^^^ variable.name.column.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^^ variable.name.column.sql
--                                   ^^^^ keyword.other.sql
--                                        ^^^^^^^^ variable.name.table.sql
--                                                 ^^^^^ keyword.other.sql
--                                                       ^^ variable.name.column.sql
--                                                          ^ keyword.operator.comparison.sql
--                                                            ^ variable.parameter.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                              ^ punctuation.terminator.statement.sql
  SELECT row1.balance, row1.status;
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.select.sql - meta.statement.declare
--                                ^ meta.block.sql - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^ variable.name.table.sql
--           ^ punctuation.accessor.dot.sql
--            ^^^^^^^ variable.name.column.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^ variable.name.table.sql
--                         ^ punctuation.accessor.dot.sql
--                          ^^^^^^ variable.name.column.sql
--                                ^ punctuation.terminator.statement.sql
  IF row1.balance >= 100 AND row1.status IS NOT NULL THEN
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.conditional.if.sql
--^^ keyword.control.conditional.if.sql
--   ^^^^ variable.name.table.sql
--       ^ punctuation.accessor.dot.sql
--        ^^^^^^^ variable.name.column.sql
--                ^^ keyword.operator.comparison.sql
--                   ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^^^ keyword.operator.logical.sql
--                           ^^^^ variable.name.table.sql
--                               ^ punctuation.accessor.dot.sql
--                                ^^^^^^ variable.name.column.sql
--                                       ^^ keyword.operator.comparison.sql
--                                          ^^^ keyword.operator.logical.sql
--                                              ^^^^ constant.language.null.sql
--                                                   ^^^^ keyword.control.conditional.then.sql
    UPDATE accounts SET balance = balance - 100 WHERE id = ?;
-- <- meta.block.sql - meta.statement
--^^ meta.block.sql - meta.statement
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.update.sql
--                                                          ^ meta.block.sql - meta.statement
--  ^^^^^^ keyword.other.verb.sql
--         ^^^^^^^^ variable.name.table.sql
--                  ^^^ keyword.other.verb.sql
--                      ^^^^^^^ variable.name.column.sql
--                              ^ keyword.operator.assignment.sql
--                                ^^^^^^^ variable.name.column.sql
--                                        ^ keyword.operator.arithmetic.sql
--                                          ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^^^^^ keyword.other.sql
--                                                    ^^ variable.name.column.sql
--                                                       ^ keyword.operator.comparison.sql
--                                                         ^ variable.parameter.sql
--                                                          ^ punctuation.terminator.statement.sql
  ELSE IF row1.balance < 0 THEN
-- <- meta.block.sql - meta.statement
--^^^^ meta.block.sql meta.statement.conditional.else.sql
--    ^ meta.block.sql - meta.statement
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.conditional.if.sql
--^^^^ keyword.control.conditional.else.sql
--     ^^ keyword.control.conditional.if.sql
--        ^^^^ variable.name.table.sql
--            ^ punctuation.accessor.dot.sql
--             ^^^^^^^ variable.name.column.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^^^^ keyword.control.conditional.then.sql
    DELETE FROM accounts WHERE id = ?;
-- <- meta.block.sql - meta.statement
--^^ meta.block.sql - meta.statement
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.delete.sql
--                                   ^ meta.block.sql - meta.statement
--  ^^^^^^ keyword.other.verb.sql
--         ^^^^ keyword.other.sql
--              ^^^^^^^^ variable.name.table.sql
--                       ^^^^^ keyword.other.sql
--                             ^^ variable.name.column.sql
--                                ^ keyword.operator.comparison.sql
--                                  ^ variable.parameter.sql
--                                   ^ punctuation.terminator.statement.sql
  ELSE
-- <- meta.block.sql - meta.statement
--^^^^ meta.block.sql meta.statement.conditional.else.sql
--^^^^ keyword.control.conditional.else.sql
    INSERT INTO accounts (id) VALUES (?);
-- <- meta.block.sql - meta.statement
--^^ meta.block.sql - meta.statement
--  ^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.insert.sql - meta.group
--                       ^^^^ meta.block.sql meta.statement.insert.sql meta.group.sql
--                           ^^^^^^^^ meta.block.sql meta.statement.insert.sql - meta.group
--                                   ^^^ meta.block.sql meta.statement.insert.sql meta.group.sql
--                                      ^ meta.block.sql - meta.group - meta.statement
--  ^^^^^^ keyword.other.verb.sql
--         ^^^^ keyword.other.sql
--              ^^^^^^^^ variable.name.table.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^ variable.name.column.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^^ keyword.other.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^ variable.parameter.sql
--                                     ^ punctuation.section.group.end.sql
--                                      ^ punctuation.terminator.statement.sql
  END IF
-- <- meta.block.sql - meta.statement
--^^^^^^ meta.block.sql - meta.statement
--^^^ keyword.control.conditional.endif.sql
--    ^^ keyword.control.conditional.endif.sql
  UPDATE accounts SET balance = 0 WHERE id = ?;
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.update.sql
--                                            ^ meta.block.sql - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^^^ variable.name.table.sql
--                ^^^ keyword.other.verb.sql
--                    ^^^^^^^ variable.name.column.sql
--                            ^ keyword.operator.assignment.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^^^ keyword.other.sql
--                                      ^^ variable.name.column.sql
--                                         ^ keyword.operator.comparison.sql
--                                           ^ variable.parameter.sql
--                                            ^ punctuation.terminator.statement.sql
COMMIT TRANSACTION;
-- <- meta.block.sql meta.statement.commit.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^ keyword.other.noun.sql
--                ^ punctuation.terminator.statement.sql

-- the statement behind the transaction
SELECT * FROM accounts;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.transaction
--                    ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^^^^^^^^ variable.name.table.sql
--                    ^ punctuation.terminator.statement.sql

-- BEGIN TRANSACTION ... COMMIT TRANSACTION (split over lines)
BEGIN
-- <- meta.block.sql keyword.other.verb.begin.sql - meta.statement
--^^^ meta.block.sql - meta.statement
--^^^ keyword.other.verb.begin.sql
TRANSACTION
-- <- meta.statement.transaction.sql keyword.other.noun.sql
--^^^^^^^^^ meta.statement.transaction.sql - meta.statement.batch
--^^^^^^^^^ keyword.other.noun.sql
  SELECT * FROM t WHERE k = 1;
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.select.sql - meta.statement.batch
--                           ^ meta.block.sql - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^ constant.other.wildcard.asterisk.sql
--         ^^^^ keyword.other.sql
--              ^ variable.name.table.sql
--                ^^^^^ keyword.other.sql
--                      ^ variable.name.column.sql
--                        ^ keyword.operator.comparison.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.terminator.statement.sql
COMMIT
-- <- meta.block.sql meta.statement.commit.sql keyword.other.verb.sql
--^^^^ meta.block.sql meta.statement.commit.sql
--^^^^ keyword.other.verb.sql
TRANSACTION;
-- <- meta.block.sql meta.statement.commit.sql keyword.other.noun.sql
--^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--         ^ - meta.statement
--^^^^^^^^^ keyword.other.noun.sql
--         ^ punctuation.terminator.statement.sql

-- BEGIN TRANSACTION ... COMMIT (incomplete, ends the transaction statement)
BEGIN TRANSACTION
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--^^^ keyword.other.verb.sql
--    ^^^^^^^^^^^ keyword.other.noun.sql
  UPDATE t SET v = 1 WHERE k = 1;
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.update.sql
--                              ^ meta.block.sql - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^ variable.name.table.sql
--         ^^^ keyword.other.verb.sql
--             ^ variable.name.column.sql
--               ^ keyword.operator.assignment.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^^^^^ keyword.other.sql
--                         ^ variable.name.column.sql
--                           ^ keyword.operator.comparison.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql
COMMIT;
-- <- meta.block.sql meta.statement.commit.sql keyword.other.verb.sql
--^^^^ meta.block.sql meta.statement.commit.sql
--    ^ - meta.statement
--^^^^ keyword.other.verb.sql
--    ^ punctuation.terminator.statement.sql
SELECT * FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.transaction
--             ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--             ^ punctuation.terminator.statement.sql

-- COMMIT TRANSACTION without terminator ends the statement
BEGIN TRANSACTION
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--^^^ keyword.other.verb.sql
--    ^^^^^^^^^^^ keyword.other.noun.sql
  UPDATE t SET v = 1 WHERE k = 1;
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.update.sql
--                              ^ meta.block.sql - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^ variable.name.table.sql
--         ^^^ keyword.other.verb.sql
--             ^ variable.name.column.sql
--               ^ keyword.operator.assignment.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^^^^^ keyword.other.sql
--                         ^ variable.name.column.sql
--                           ^ keyword.operator.comparison.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql
COMMIT TRANSACTION
-- <- meta.block.sql meta.statement.commit.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^ keyword.other.noun.sql
SELECT * FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--             ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--             ^ punctuation.terminator.statement.sql

-- BEGIN UNLOGGED BATCH <modification statement> ; APPLY BATCH (split over lines)
BEGIN
-- <- meta.block.sql keyword.other.verb.begin.sql - meta.statement
--^^^ meta.block.sql - meta.statement
--^^^ keyword.other.verb.begin.sql
UNLOGGED BATCH
-- <- meta.block.sql meta.statement.batch.sql storage.modifier.cql
--^^^^^^^^^^^^ meta.block.sql meta.statement.batch.sql
--^^^^^^ storage.modifier.cql
--       ^^^^^ keyword.other.cql
  DELETE FROM t WHERE k = 1;
-- <- meta.block.sql meta.statement.batch.sql - meta.statement.delete
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.delete.sql
--                         ^ meta.block.sql - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.terminator.statement.sql
APPLY BATCH;
-- <- meta.block.sql meta.statement.apply.sql keyword.other.sql
--^^^^^^^^^ meta.block.sql meta.statement.apply.sql
--         ^ - meta.statement - meta.block
--^^^ keyword.other.sql
--    ^^^^^ keyword.other.cql
--         ^ punctuation.terminator.statement.sql

-- <begin transaction statement> COMMIT TRANSACTION followed by a comment
BEGIN TRANSACTION COMMIT TRANSACTION/* c */ ;
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--                ^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                                  ^^^^^^^^^ - meta.statement - meta.block
--^^^ keyword.other.verb.sql
--    ^^^^^^^^^^^ keyword.other.noun.sql
--                ^^^^^^ keyword.other.verb.sql
--                       ^^^^^^^^^^^ keyword.other.noun.sql
--                                  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                                     ^ comment.block.sql
--                                       ^^ comment.block.sql punctuation.definition.comment.end.sql
--                                          ^ punctuation.terminator.statement.sql

-- <begin transaction statement> followed by a comment
BEGIN TRANSACTION /* c */
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
--                ^^^^^^^ meta.block.sql - meta.statement
COMMIT TRANSACTION;
-- <- meta.block.sql meta.statement.commit.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                ^ - meta.statement - meta.block

-- BEGIN TRANSACTION <select statement> COMMIT TRANSACTION (COMMIT ends the unterminated statement)
BEGIN TRANSACTION
-- <- meta.block.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql
  SELECT a FROM t
-- <- meta.block.sql - meta.statement
--^^^^^^^^^^^^^^^ meta.block.sql meta.statement.select.sql
COMMIT TRANSACTION;
-- <- meta.block.sql meta.statement.commit.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                ^ - meta.statement - meta.block
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^ keyword.other.noun.sql

-- BEGIN TRANSACTION LET <identifier> = ( SELECT * FROM <table name> WHERE
--   <where clause> LIMIT <integer> ) ; COMMIT TRANSACTION
BEGIN TRANSACTION LET x = (SELECT * FROM t WHERE k = 1 LIMIT 1); COMMIT TRANSACTION;
-- <- meta.block.sql keyword.other.verb.sql - meta.statement
--^^^^ meta.block.sql - meta.statement
--    ^^^^^^^^^^^^ meta.block.sql meta.statement.transaction.sql - meta.statement.declare
--                ^^^^^^^^ meta.block.sql meta.statement.declare.sql - meta.statement.transaction - meta.group
--                        ^ meta.block.sql meta.statement.declare.sql meta.group.sql - meta.statement.select
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.declare.sql meta.group.sql meta.statement.select.sql
--                                                            ^ meta.block.sql meta.statement.declare.sql meta.group.sql - meta.statement.select
--                                                             ^^ meta.block.sql - meta.statement - meta.group
--                                                               ^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql
--                                                                                 ^ - meta.statement - meta.block
--^^^ keyword.other.verb.sql
--    ^^^^^^^^^^^ keyword.other.noun.sql
--                ^^^ keyword.declaration.sql
--                    ^ variable.other.sql
--                      ^ keyword.operator.assignment.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^ keyword.other.verb.sql
--                                ^ constant.other.wildcard.asterisk.sql
--                                  ^^^^ keyword.other.sql
--                                       ^ variable.name.table.sql
--                                         ^^^^^ keyword.other.sql
--                                               ^ variable.name.column.sql
--                                                 ^ keyword.operator.comparison.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                     ^^^^^ keyword.other.sql
--                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                            ^ punctuation.section.group.end.sql
--                                                             ^ punctuation.terminator.statement.sql
--                                                               ^^^^^^ keyword.other.verb.sql
--                                                                      ^^^^^^^^^^^ keyword.other.noun.sql
--                                                                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CONNECT statements
-- ----------------------------------------------------------------------------

-- CONNECT TO <SQL-server name> (ISO SQL only)
CONNECT TO 'srv' ;
-- <- - meta.statement - meta.string - keyword.other.verb
--^^^^^^^^^ - meta.statement - meta.string
--         ^^^^^ meta.string.sql - meta.statement
--              ^^ - meta.statement - meta.string

-- ----------------------------------------------------------------------------
-- COPY statements
-- ----------------------------------------------------------------------------

-- no CQL statement, but a command of cqlsh: COPY <table name> TO <file name>
COPY t TO 'f.csv';
-- <- - meta.statement - meta.string - keyword
--^^^^^^^^ - meta.statement - meta.string
--        ^^^^^^^ meta.string.sql - meta.statement
--               ^ - meta.statement - meta.string
--^^ - keyword

-- ----------------------------------------------------------------------------
-- CREATE AGGREGATE statements
-- ----------------------------------------------------------------------------

-- CREATE AGGREGATE <function name> ( <arguments signature> ) SFUNC <function name>
--   STYPE <cql type>
CREATE AGGREGATE a (int) SFUNC s STYPE int;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group
--                 ^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                      ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group
--                                        ^ - meta.statement - meta.function
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^ keyword.other.noun.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ storage.type.sql
--                     ^ punctuation.section.group.end.sql
--                       ^^^^^ keyword.other.cql
--                             ^ variable.name.procedure.sql
--                               ^^^^^ keyword.other.cql
--                                     ^^^ storage.type.sql
--                                        ^ punctuation.terminator.statement.sql

-- CREATE AGGREGATE <function name> ( <data type> ) SFUNC <function name> STYPE <data type>
CREATE AGGREGATE a (set<int>) SFUNC s STYPE set<int>;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                           ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group
--                                                  ^ - meta.statement - meta.function
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^ keyword.other.noun.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ storage.type.cql
--                     ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                      ^^^ meta.generic.cql storage.type.sql
--                         ^ meta.generic.cql punctuation.definition.generic.end.cql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^ keyword.other.cql
--                                  ^ variable.name.procedure.sql
--                                    ^^^^^ keyword.other.cql
--                                          ^^^ storage.type.cql
--                                             ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                              ^^^ meta.generic.cql storage.type.sql
--                                                 ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                  ^ punctuation.terminator.statement.sql

-- CREATE AGGREGATE <function name> ( LIST < <data type> ) (missing >)
CREATE AGGREGATE a (list<int) SFUNC s STYPE int;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                           ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group
--                                             ^ - meta.statement - meta.function
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^ keyword.other.noun.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^ storage.type.cql
--                      ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                       ^^^ meta.generic.cql storage.type.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^ keyword.other.cql
--                                  ^ variable.name.procedure.sql
--                                    ^^^^^ keyword.other.cql
--                                          ^^^ storage.type.sql
--                                             ^ punctuation.terminator.statement.sql

-- CREATE OR REPLACE AGGREGATE IF NOT EXISTS <function name> ( <arguments signature> )
--   SFUNC <function name> STYPE <cql type> FINALFUNC <function name> INITCOND <term>
CREATE OR REPLACE AGGREGATE IF NOT EXISTS ks.average (int)
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function
--                ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                        ^^^^^^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                                                  ^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group
--                                                   ^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^ keyword.other.sql
--        ^^^^^^^ keyword.other.verb.sql
--                ^^^^^^^^^ keyword.other.noun.sql
--                          ^^ keyword.control.conditional.if.sql
--                             ^^^ keyword.operator.logical.sql
--                                 ^^^^^^ support.function.sql
--                                        ^^ variable.name.database.sql
--                                          ^ punctuation.accessor.dot.sql
--                                           ^^^^^^^ entity.name.function.sql
--                                                   ^ punctuation.section.group.begin.sql
--                                                    ^^^ storage.type.sql
--                                                       ^ punctuation.section.group.end.sql
    SFUNC avg_state STYPE tuple<int, bigint> FINALFUNC avg_final INITCOND (0, 0);
-- <- meta.statement.create.sql meta.function.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.group
--                                                                        ^^^^^^ meta.statement.create.sql meta.function.sql meta.group.sql
--                                                                              ^ - meta.statement - meta.function - meta.group
--  ^^^^^ keyword.other.cql
--        ^^^^^^^^^ variable.name.procedure.sql
--                  ^^^^^ keyword.other.cql
--                        ^^^^^ storage.type.cql
--                             ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                              ^^^ meta.generic.cql storage.type.sql
--                                 ^ meta.generic.cql punctuation.separator.sequence.cql
--                                   ^^^^^^ meta.generic.cql storage.type.sql
--                                         ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                           ^^^^^^^^^ keyword.other.cql
--                                                     ^^^^^^^^^ variable.name.procedure.sql
--                                                               ^^^^^^^^ keyword.other.cql
--                                                                        ^ punctuation.section.group.begin.sql
--                                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                          ^ punctuation.separator.sequence.sql
--                                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                             ^ punctuation.section.group.end.sql
--                                                                              ^ punctuation.terminator.statement.sql

-- CREATE AGGREGATE <function name> ( <arguments signature> ) SFUNC
CREATE AGGREGATE a (int) SFUNC;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                 ^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                      ^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group
--                            ^ - meta.statement - meta.function
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^ keyword.other.noun.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ storage.type.sql
--                     ^ punctuation.section.group.end.sql
--                       ^^^^^ keyword.other.cql
--                            ^ punctuation.terminator.statement.sql

-- CREATE AGGREGATE <function name> ( <data type> ) SFUNC <function name> STYPE <data type> (a comment behind the name)
CREATE AGGREGATE a /* c */ (int) SFUNC f STYPE int;
-- <- meta.statement.create.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.group - meta.function.identifier - meta.function.parameters
--                         ^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                              ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.group - meta.function.parameters
--                                                ^ - meta.statement - meta.function

-- ----------------------------------------------------------------------------
-- CREATE CAST statements
-- ----------------------------------------------------------------------------

-- CREATE CAST ( <source data type> AS <target data type> ) WITH FUNCTION <function name> ( <data type> ) (no Cassandra statement)
CREATE CAST (int AS text) WITH FUNCTION f (int);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.create.sql - meta.function-call
--     ^^^^^ meta.function-call.identifier.sql - meta.statement - meta.group - meta.cast
--          ^^^^^^^^^^^^^ meta.function-call.arguments.sql meta.group.sql - meta.statement
--                       ^ - meta.statement - meta.function-call - meta.group
--                        ^^^^^^^^^^^^^^ meta.statement.with.sql - meta.function-call
--                                      ^^ meta.statement.with.sql meta.function-call.identifier.sql - meta.group
--                                        ^^^^^ meta.statement.with.sql meta.function-call.arguments.sql meta.group.sql
--                                             ^ - meta.statement - meta.function-call - meta.group
--     ^^^^ - keyword.other

-- ----------------------------------------------------------------------------
-- CREATE CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- CREATE CHARACTER SET <character set name> (no Cassandra statement)
CREATE CHARACTER SET x;
-- <- meta.statement.create.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^ - meta.statement - meta.character-set
--               ^^^^^ meta.statement.set.sql - meta.statement.create - meta.character-set
--                    ^^ - meta.statement - meta.character-set

-- ----------------------------------------------------------------------------
-- CREATE COLLATION statements
-- ----------------------------------------------------------------------------

-- CREATE COLLATION <collation name> FROM <existing collation name> (no Cassandra statement)
CREATE COLLATION c FROM "C";
-- <- meta.statement.create.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^^^^^^ - meta.statement - meta.collation
--     ^^^^^^^^^ - keyword.other
--               ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- CREATE DOMAIN statements
-- ----------------------------------------------------------------------------

-- CREATE DOMAIN <domain name> AS <data type> (no Cassandra statement)
CREATE DOMAIN d AS int;
-- <- meta.statement.create.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^ - meta.statement
--     ^^^^^^ - keyword.other
--            ^ - entity.name

-- ----------------------------------------------------------------------------
-- CREATE FUNCTION statements
-- ----------------------------------------------------------------------------

-- CREATE FUNCTION <function name> ( <arguments declaration> ) CALLED ON NULL INPUT
--   RETURNS <cql type> LANGUAGE <identifier> AS <string>
CREATE FUNCTION f (a int) CALLED ON NULL INPUT RETURNS int LANGUAGE java AS 'return a;';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function - meta.string
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.string
--              ^ meta.statement.create.sql meta.function.identifier.sql - meta.string
--               ^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group - meta.string
--                ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql - meta.string
--                       ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group - meta.string
--                                             ^^^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql - meta.string
--                                                         ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.string
--                                                                          ^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.string.sql
--                                                                                     ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql
--                   ^^^ storage.type.sql
--                      ^ punctuation.section.group.end.sql
--                        ^^^^^^ storage.modifier.sql
--                               ^^ keyword.other.sql
--                                  ^^^^ constant.language.null.sql
--                                       ^^^^^ storage.modifier.sql
--                                             ^^^^^^^ keyword.other.sql
--                                                     ^^^ storage.type.sql
--                                                         ^^^^^^^^ keyword.other.sql
--                                                                  ^^^^ constant.other.sql
--                                                                       ^^ keyword.operator.assignment.as.sql
--                                                                          ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                           ^^^^^^ string.quoted.single.sql
--                                                                                  ^^ string.quoted.single.sql
--                                                                                    ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                     ^ punctuation.terminator.statement.sql

-- CREATE OR REPLACE FUNCTION IF NOT EXISTS <function name> ( <arguments declaration> )
--   RETURNS NULL ON NULL INPUT RETURNS <cql type> LANGUAGE <identifier> AS $$ <string> $$
CREATE OR REPLACE FUNCTION IF NOT EXISTS ks.f (a int, b text)
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function
--                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                       ^^^^ meta.statement.create.sql meta.function.identifier.sql
--                                           ^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.group
--                                            ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^ keyword.other.sql
--        ^^^^^^^ keyword.other.verb.sql
--                ^^^^^^^^ keyword.other.noun.sql
--                         ^^ keyword.control.conditional.if.sql
--                            ^^^ keyword.operator.logical.sql
--                                ^^^^^^ support.function.sql
--                                       ^^ variable.name.database.sql
--                                         ^ punctuation.accessor.dot.sql
--                                          ^ entity.name.function.sql
--                                            ^ punctuation.section.group.begin.sql
--                                             ^ variable.parameter.sql
--                                               ^^^ storage.type.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^ variable.parameter.sql
--                                                      ^^^^ storage.type.sql
--                                                          ^ punctuation.section.group.end.sql
    RETURNS NULL ON NULL INPUT RETURNS text LANGUAGE java AS $$ return b; $$;
-- <- meta.statement.create.sql meta.function.sql
--^^ meta.statement.create.sql meta.function.sql - meta.string
--  ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql - meta.string
--               ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.string
--                             ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql - meta.string
--                                          ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.string
--                                                           ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.string.sql
--                                                                          ^ - meta.statement - meta.function.body
--  ^^^^^^^ keyword.other.sql
--          ^^^^ constant.language.null.sql
--               ^^ keyword.other.sql
--                  ^^^^ constant.language.null.sql
--                       ^^^^^ storage.modifier.sql
--                             ^^^^^^^ keyword.other.sql
--                                     ^^^^ storage.type.sql
--                                          ^^^^^^^^ keyword.other.sql
--                                                   ^^^^ constant.other.sql
--                                                        ^^ keyword.operator.assignment.as.sql
--                                                           ^^ string.quoted.dollar.sql punctuation.definition.string.begin.sql
--                                                              ^^^^^^ string.quoted.dollar.sql
--                                                                     ^^ string.quoted.dollar.sql
--                                                                        ^^ string.quoted.dollar.sql punctuation.definition.string.end.sql
--                                                                          ^ punctuation.terminator.statement.sql

-- <string> ::= $$ <characters> $$ (no tagged dollar quotes)
SELECT $x$ a $x$ FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^ - string
--      ^ variable.name.column.sql
--         ^ variable.name.column.sql
--            ^ variable.name.column.sql
--               ^^^^ keyword.other.sql
--                    ^ variable.name.table.sql
--                     ^ punctuation.terminator.statement.sql

-- CREATE METHOD <method name> ( ) FOR <type name> (ISO SQL only)
CREATE METHOD m ( ) FOR p ;
-- <- meta.statement.create.sql keyword.other.verb.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^ - meta.statement - meta.function-call - meta.function
--            ^^ meta.function-call.identifier.sql - meta.statement - meta.group
--              ^^^ meta.function-call.arguments.sql meta.group.sql - meta.statement
--                 ^^^^^^^^ - meta.statement - meta.function-call - meta.group
--     ^^^^^^ - keyword.other

-- CREATE FUNCTION <function name> ( <arguments declaration> ) RETURNS
CREATE FUNCTION f (a int) RETURNS;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                       ^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.function.return-value - meta.group
--                        ^^^^^^^ meta.statement.create.sql meta.function.return-value.sql
--                               ^ - meta.statement - meta.function.return-value
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql
--                   ^^^ storage.type.sql
--                      ^ punctuation.section.group.end.sql
--                        ^^^^^^^ keyword.other.sql
--                               ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <function name> () CALLED ON NULL INPUT RETURNS <cql type>
--   LANGUAGE
CREATE FUNCTION f () CALLED ON NULL INPUT RETURNS int LANGUAGE;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                ^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters - meta.function.return-value - meta.group
--                                        ^^^^^^^^^^^^ meta.statement.create.sql meta.function.return-value.sql
--                                                    ^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.return-value
--                                                            ^ - meta.statement - meta.function
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^ storage.modifier.sql
--                          ^^ keyword.other.sql
--                             ^^^^ constant.language.null.sql
--                                  ^^^^^ storage.modifier.sql
--                                        ^^^^^^^ keyword.other.sql
--                                                ^^^ storage.type.sql
--                                                    ^^^^^^^^ keyword.other.sql
--                                                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

-- CREATE INDEX <index name> ON <table name> ( <index identifier> )
CREATE INDEX user_state
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other
--           ^^^^^^^^^^ entity.name.index.sql
   ON myschema.users (state);
-- <- meta.statement.create.sql meta.index.sql - meta.group
--^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                   ^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                          ^ - meta.statement - meta.index - meta.group
-- ^^ keyword.other
--    ^^^^^^^^ variable.name.database.sql
--            ^ punctuation.accessor.dot.sql
--             ^^^^^ variable.name.table
--                   ^ punctuation.section.group.begin
--                    ^^^^^ variable.name.column
--                         ^ punctuation.section.group.end
--                          ^ punctuation.terminator.statement

-- CREATE INDEX ON <table name> ( <index identifier> )
CREATE INDEX ON myschema.users (zip);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                             ^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                                  ^ - meta.statement - meta.index - meta.group
-- ^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other
--           ^^ keyword.other
--              ^^^^^^^^ variable.name.database.sql
--                      ^ punctuation.accessor.dot.sql
--                       ^^^^^ variable.name.table
--                             ^ punctuation.section.group.begin
--                              ^^^ variable.name.column
--                                 ^ punctuation.section.group.end
--                                  ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( KEYS ( <column name> ) )
CREATE INDEX todo_dates ON users (KEYS(todo));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                               ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call
--                                ^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.identifier.sql
--                                    ^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                          ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call
--                                           ^ - meta.statement - meta.group - meta.index
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^^^^^^^^^ entity.name.index.sql
--                      ^^ keyword.other.sql
--                               ^ punctuation.section.group.begin
--                                ^^^^ support.function.scalar
--                                    ^ punctuation.section.arguments.begin
--                                     ^^^^ variable.name.column
--                                         ^ punctuation.section.arguments.end
--                                          ^ punctuation.section.group.end
--                                           ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( ENTRIES ( <column name> ) )
CREATE INDEX entries_idx ON race (ENTRIES(race_wins));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                               ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call
--                                ^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.identifier.sql
--                                       ^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                                  ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call
--                                                   ^ - meta.statement - meta.group - meta.index
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^^^^^^^^^^ entity.name.index.sql
--                       ^^ keyword.other.sql
--                               ^ punctuation.section.group.begin
--                                ^^^^^^^ support.function.scalar
--                                       ^ punctuation.section.arguments.begin
--                                        ^^^^^^^^^ variable.name.column
--                                                 ^ punctuation.section.arguments.end
--                                                  ^ punctuation.section.group.end
--                                                   ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( FULL ( <column name> ) )
CREATE INDEX rnumbers_idx ON cycling.race_starts (FULL(rnumbers));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                                               ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call
--                                                ^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.identifier.sql
--                                                    ^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                                              ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call
--                                                               ^ - meta.statement - meta.group - meta.index
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^^^^^^^^^^^ entity.name.index.sql
--                        ^^ keyword.other.sql
--                                               ^ punctuation.section.group.begin
--                                                ^^^^ support.function.scalar
--                                                    ^ punctuation.section.arguments.begin
--                                                     ^^^^^^^^ variable.name.column
--                                                             ^ punctuation.section.arguments.end
--                                                              ^ punctuation.section.group.end
--                                                               ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( <quoted column name> )
CREATE INDEX i ON t ("c");
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                  ^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                       ^ - meta.statement - meta.group - meta.index
--                   ^^^ variable.name.column.sql
--                   ^ punctuation.definition.identifier.begin.sql
--                     ^ punctuation.definition.identifier.end.sql

-- CREATE INDEX <index name> ON <table name> ( <reserved word> ) (a reserved word stays a keyword)
CREATE INDEX i ON t (INTO);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                  ^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                        ^ - meta.statement - meta.group - meta.index
--                   ^^^^ keyword.other.sql - variable.name.column

-- CREATE INDEX <index name> ON <table name> ( <column name> )
CREATE INDEX i ON t (b);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                  ^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                     ^ - meta.statement - meta.index - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.index.sql
--             ^^ keyword.other.sql
--                ^ variable.name.table.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^ variable.name.column.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.terminator.statement.sql

-- CREATE INDEX IF NOT EXISTS <index name> ON <table name> ( <index identifier> )
--   USING <index type>
CREATE INDEX IF NOT EXISTS i ON t (b) USING 'sai';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.string
--                                ^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.string
--                                   ^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.string
--                                          ^^^^^ meta.statement.create.sql meta.index.sql meta.string.sql - meta.group
--                                               ^ - meta.statement - meta.index
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ support.function.sql
--                         ^ entity.name.index.sql
--                           ^^ keyword.other.sql
--                              ^ variable.name.table.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^ variable.name.column.sql
--                                  ^ punctuation.section.group.end.sql
--                                          ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                           ^^^ string.quoted.single.sql
--                                              ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                               ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( <index identifier> ) USING <index type>
--   WITH OPTIONS = <map literal>
CREATE INDEX i ON ks.t (b) USING 'sai' WITH OPTIONS = {'case_sensitive': 'false'};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index - meta.string
--^^^^^ meta.statement.create.sql - meta.index - meta.string
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.string
--                     ^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.string
--                        ^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.string
--                               ^^^^^ meta.statement.create.sql meta.index.sql meta.string.sql - meta.group
--                                    ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.string - meta.group - meta.braces
--                                                    ^ meta.statement.create.sql meta.index.sql meta.braces.cql - meta.string
--                                                     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.braces.cql meta.string.sql
--                                                                     ^^ meta.statement.create.sql meta.index.sql meta.braces.cql - meta.string
--                                                                       ^^^^^^^ meta.statement.create.sql meta.index.sql meta.braces.cql meta.string.sql
--                                                                              ^ meta.statement.create.sql meta.index.sql meta.braces.cql - meta.string
--                                                                               ^ - meta.statement - meta.index - meta.braces
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.index.sql
--             ^^ keyword.other.sql
--                ^^ variable.name.database.sql
--                  ^ punctuation.accessor.dot.sql
--                   ^ variable.name.table.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^ variable.name.column.sql
--                       ^ punctuation.section.group.end.sql
--                         ^^^^^ keyword.other.sql
--                               ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^^^ string.quoted.single.sql
--                                   ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^^^^ keyword.other.sql
--                                          ^^^^^^^ variable.parameter.sql
--                                                  ^ keyword.operator.assignment.sql
--                                                    ^ punctuation.section.braces.begin.sql
--                                                     ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                      ^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                                    ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                     ^ punctuation.separator.key-value.sql
--                                                                       ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                        ^^^^^ string.quoted.single.sql
--                                                                             ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                              ^ punctuation.section.braces.end.sql
--                                                                               ^ punctuation.terminator.statement.sql

-- CREATE CUSTOM INDEX IF NOT EXISTS <index name> ON <table name> ( <index identifier> )
--   USING <index type> WITH OPTIONS = <map literal>
CREATE CUSTOM INDEX IF NOT EXISTS i ON t (b) USING 'StorageAttachedIndex' WITH OPTIONS = {'case_sensitive': 'false'};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.string
--                                       ^^^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.string
--                                          ^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.string
--                                                 ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.string.sql - meta.group
--                                                                       ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group - meta.string - meta.braces
--                                                                                       ^ meta.statement.create.sql meta.index.sql meta.braces.cql - meta.string
--                                                                                        ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.braces.cql meta.string.sql
--                                                                                                        ^^ meta.statement.create.sql meta.index.sql meta.braces.cql - meta.string
--                                                                                                          ^^^^^^^ meta.statement.create.sql meta.index.sql meta.braces.cql meta.string.sql
--                                                                                                                 ^ meta.statement.create.sql meta.index.sql meta.braces.cql - meta.string
--                                                                                                                  ^ - meta.statement - meta.index - meta.braces
--^^^^ keyword.other.verb.sql
--     ^^^^^^ keyword.other.noun.sql
--            ^^^^^ keyword.other.noun.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^ keyword.operator.logical.sql
--                         ^^^^^^ support.function.sql
--                                ^ entity.name.index.sql
--                                  ^^ keyword.other.sql
--                                     ^ variable.name.table.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^ variable.name.column.sql
--                                         ^ punctuation.section.group.end.sql
--                                           ^^^^^ keyword.other.sql
--                                                 ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                  ^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                                      ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                        ^^^^ keyword.other.sql
--                                                                             ^^^^^^^ variable.parameter.sql
--                                                                                     ^ keyword.operator.assignment.sql
--                                                                                       ^ punctuation.section.braces.begin.sql
--                                                                                        ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                         ^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                                                                       ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                        ^ punctuation.separator.key-value.sql
--                                                                                                          ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                           ^^^^^ string.quoted.single.sql
--                                                                                                                ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                 ^ punctuation.section.braces.end.sql
--                                                                                                                  ^ punctuation.terminator.statement.sql

-- CREATE INDEX ON <table name> ( VALUES ( <column name> ) )
CREATE INDEX ON t (VALUES(m));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call
--                 ^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.identifier.sql
--                       ^^^ meta.statement.create.sql meta.index.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                          ^ meta.statement.create.sql meta.index.sql meta.group.sql - meta.function-call
--                           ^ - meta.statement - meta.group - meta.index
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^ keyword.other.sql
--              ^ variable.name.table.sql
--                ^ punctuation.section.group.begin.sql
--                 ^^^^^^ support.function.scalar.cql
--                       ^ punctuation.section.arguments.begin.sql
--                        ^ variable.name.column.sql
--                         ^ punctuation.section.arguments.end.sql
--                          ^ punctuation.section.group.end.sql
--                           ^ punctuation.terminator.statement.sql

-- CREATE CUSTOM (incomplete)
CREATE CUSTOM;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^ meta.statement.create.sql meta.index.sql
--           ^ - meta.statement - meta.index
--     ^^^^^^ keyword.other.noun.sql
--           ^ punctuation.terminator.statement.sql

-- CREATE CUSTOM INDEX <name> (one word per line)
CREATE
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.index
--^^^^ meta.statement.create.sql - meta.index
CUSTOM
-- <- meta.statement.create.sql meta.index.sql keyword.other.noun.sql
--^^^^ meta.statement.create.sql meta.index.sql
INDEX
-- <- meta.statement.create.sql meta.index.sql keyword.other.noun.sql
--^^^ meta.statement.create.sql meta.index.sql
x;
-- <- meta.statement.create.sql meta.index.sql

-- CREATE INDEX ON <table name> ( <index identifier> ) (reserved words are no column names)
CREATE INDEX i ON t (allow);
-- <- meta.statement.create.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.group
--                  ^^^^^^^ meta.statement.create.sql meta.index.sql meta.group.sql
--                         ^ - meta.statement - meta.index - meta.group
--                   ^^^^^ keyword.other.sql

-- ----------------------------------------------------------------------------
-- CREATE KEYSPACE statements
-- ----------------------------------------------------------------------------

-- CREATE KEYSPACE <keyspace name> WITH <identifier> = <map literal>
CREATE KEYSPACE killrvideo WITH replication = {'class':'SimpleStrategy', 'replication_factor' : 1};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.braces
--                                            ^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                             ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                    ^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                                     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                                     ^^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                                                       ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                                                           ^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                                                                                ^ - meta.statement - meta.schema - meta.braces
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other
--              ^^^^^^^^^^ entity.name.database
--                         ^^^^ keyword.other
--                              ^^^^^^^^^^^ variable.parameter.sql
--                                          ^ keyword.operator
--                                            ^ punctuation.section.braces.begin
--                                             ^^^^^^^ string.quoted.single
--                                                    ^ punctuation.separator.key-value
--                                                     ^^^^^^^^^^^^^^^^ string.quoted.single
--                                                                     ^ punctuation.separator.sequence
--                                                                       ^^^^^^^^^^^^^^^^^^^^ string.quoted.single
--                                                                                            ^ punctuation.separator.key-value
--                                                                                              ^ meta.number.integer.decimal constant.numeric.value
--                                                                                               ^ punctuation.section.braces.end
--                                                                                                ^ punctuation.terminator.statement

-- CREATE KEYSPACE <keyspace name> WITH <identifier> = <map literal>
CREATE KEYSPACE k WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.schema - meta.string
--^^^^^ meta.statement.create.sql - meta.schema - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.string - meta.braces
--                                   ^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                    ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                           ^^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                             ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                             ^^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                                               ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                                                   ^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                                                                       ^ - meta.statement - meta.schema - meta.braces
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--              ^ entity.name.database.sql
--                ^^^^ keyword.other.sql
--                     ^^^^^^^^^^^ variable.parameter.sql
--                                 ^ keyword.operator.assignment.sql
--                                   ^ punctuation.section.braces.begin.sql
--                                    ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^^^^^ string.quoted.single.sql
--                                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^ punctuation.separator.key-value.sql
--                                             ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                            ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                             ^ punctuation.separator.sequence.sql
--                                                               ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                ^^^^^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                                                  ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                   ^ punctuation.separator.key-value.sql
--                                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                      ^ punctuation.section.braces.end.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- CREATE KEYSPACE IF NOT EXISTS <keyspace name> WITH <option> AND <option>
CREATE KEYSPACE IF NOT EXISTS k
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--              ^^ keyword.control.conditional.if.sql
--                 ^^^ keyword.operator.logical.sql
--                     ^^^^^^ support.function.sql
--                            ^ entity.name.database.sql
    WITH replication = {'class': 'NetworkTopologyStrategy', 'dc1': 3} AND durable_writes = false;
-- <- meta.statement.create.sql meta.schema.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.string - meta.braces
--                     ^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                      ^^^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                             ^^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                               ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                        ^^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                                          ^^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql meta.string.sql
--                                                               ^^^^ meta.statement.create.sql meta.schema.sql meta.braces.cql - meta.string
--                                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql - meta.braces - meta.string
--                                                                                              ^ - meta.statement - meta.schema
--  ^^^^ keyword.other.sql
--       ^^^^^^^^^^^ variable.parameter.sql
--                   ^ keyword.operator.assignment.sql
--                     ^ punctuation.section.braces.begin.sql
--                      ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^^^^^ string.quoted.single.sql
--                            ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.separator.key-value.sql
--                               ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                       ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^ punctuation.separator.sequence.sql
--                                                          ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                           ^^^ string.quoted.single.sql
--                                                              ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                               ^ punctuation.separator.key-value.sql
--                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^ punctuation.section.braces.end.sql
--                                                                    ^^^ keyword.operator.logical.sql
--                                                                        ^^^^^^^^^^^^^^ variable.parameter.sql
--                                                                                       ^ keyword.operator.assignment.sql
--                                                                                         ^^^^^ constant.language.boolean.false.sql
--                                                                                              ^ punctuation.terminator.statement.sql

-- CREATE KEYSPACE
CREATE KEYSPACE;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^ meta.statement.create.sql meta.schema.sql
--             ^ - meta.statement - meta.schema
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--             ^ punctuation.terminator.statement.sql

-- CREATE KEYSPACE <keyspace name> WITH
CREATE KEYSPACE k WITH;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                    ^ - meta.statement - meta.schema
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.noun.sql
--              ^ entity.name.database.sql
--                ^^^^ keyword.other.sql
--                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE MATERIALIZED VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE MATERIALIZED VIEW IF NOT EXISTS <view name> AS <select statement>
--   PRIMARY KEY ( <primary key> ) WITH <identifier> = <constant>
CREATE MATERIALIZED VIEW IF NOT EXISTS foo_by_bar AS
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^^ keyword.other.noun.sql
--                  ^^^^ keyword.other.noun.sql
--                       ^^ keyword.control.conditional.if
--                          ^^^ keyword.operator.logical
--                              ^^^^^^ support.function
--                                     ^^^^^^^^^^ entity.name.other
--                                                ^^ keyword.operator.assignment.as.sql
    SELECT *
-- <- meta.statement.create.sql meta.view.sql
--^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--  ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.sql
--         ^ constant.other.wildcard.asterisk
    FROM foo
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
--^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--  ^^^^ keyword.other.sql
--       ^^^ variable.name.table.sql
    WHERE bar IS NOT NULL
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--  ^^^^^ keyword.other.sql
--        ^^^ variable.name.column.sql
--            ^^ keyword.operator.comparison.sql
--               ^^^ keyword.operator.logical.sql
--                   ^^^^ constant.language.null.sql
    PRIMARY KEY (foo_id, bar_id)
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
--^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--  ^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select - meta.group.partition-key
--              ^^^^^^^ meta.statement.create.sql meta.view.sql meta.group.partition-key.cql - meta.statement.select
--                     ^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.group.sql - meta.group.partition-key - meta.statement.select
--  ^^^^^^^ keyword.other.sql
--          ^^^ keyword.other.sql
--              ^ punctuation.section.group.begin.cql
--               ^^^^^^ variable.name.column.sql
--                     ^ punctuation.separator.sequence.cql
--                       ^^^^^^ variable.name.column.sql
--                             ^ punctuation.section.group.end.sql
    WITH comment = 'allow querying by relationship more easily';
-- <- meta.statement.create.sql meta.view.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.string
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.string.sql
--                                                             ^ - meta.statement - meta.view - meta.string
--  ^^^^ keyword.other
--       ^^^^^^^ variable.parameter.sql
--               ^ keyword.operator
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single
--                                                             ^ punctuation.terminator.statement

-- CREATE MATERIALIZED VIEW <view name> AS <select statement> PRIMARY KEY ( <primary key> )
CREATE MATERIALIZED VIEW mv AS SELECT * FROM t WHERE a IS NOT NULL AND b IS NOT NULL PRIMARY KEY (b, a);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.statement.select - meta.view
--^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                                                   ^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select - meta.group.partition-key
--                                                                                               ^^ meta.statement.create.sql meta.view.sql meta.group.partition-key.cql - meta.statement.select
--                                                                                                 ^^^^ meta.statement.create.sql meta.view.sql meta.group.sql - meta.statement.select - meta.group.partition-key
--                                                                                                     ^ - meta.statement - meta.view - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^^ keyword.other.noun.sql
--                  ^^^^ keyword.other.noun.sql
--                       ^^ entity.name.other.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^ keyword.other.verb.sql
--                                    ^ constant.other.wildcard.asterisk.sql
--                                      ^^^^ keyword.other.sql
--                                           ^ variable.name.table.sql
--                                             ^^^^^ keyword.other.sql
--                                                   ^ variable.name.column.sql
--                                                     ^^ keyword.operator.comparison.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^^^^ constant.language.null.sql
--                                                                 ^^^ keyword.operator.logical.sql
--                                                                     ^ variable.name.column.sql
--                                                                       ^^ keyword.operator.comparison.sql
--                                                                          ^^^ keyword.operator.logical.sql
--                                                                              ^^^^ constant.language.null.sql
--                                                                                   ^^^^^^^ keyword.other.sql
--                                                                                           ^^^ keyword.other.sql
--                                                                                               ^ punctuation.section.group.begin.cql
--                                                                                                ^ variable.name.column.sql
--                                                                                                 ^ punctuation.separator.sequence.cql
--                                                                                                   ^ variable.name.column.sql
--                                                                                                    ^ punctuation.section.group.end.sql
--                                                                                                     ^ punctuation.terminator.statement.sql

-- CREATE MATERIALIZED VIEW <view name> AS SELECT <column name> FROM <table name> PRIMARY KEY ( <column name> ) WITH COMPACT STORAGE
CREATE MATERIALIZED VIEW mv AS SELECT a FROM t PRIMARY KEY (a) WITH COMPACT STORAGE;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.view - meta.statement.select
--^^^^^ meta.statement.create.sql - meta.view - meta.statement.select
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                             ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                             ^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select - meta.group.partition-key
--                                                         ^^^ meta.statement.create.sql meta.view.sql meta.group.partition-key.cql
--                                                            ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.group.partition-key
--                                                                                 ^ - meta.statement - meta.view
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^^ keyword.other.noun.sql
--                  ^^^^ keyword.other.noun.sql
--                       ^^ entity.name.other.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^ keyword.other.verb.sql
--                                    ^ variable.name.column.sql
--                                      ^^^^ keyword.other.sql
--                                           ^ variable.name.table.sql
--                                             ^^^^^^^ keyword.other.sql
--                                                     ^^^ keyword.other.sql
--                                                         ^ punctuation.section.group.begin.cql
--                                                          ^ variable.name.column.sql
--                                                           ^ punctuation.section.group.end.cql
--                                                             ^^^^ keyword.other.sql
--                                                                  ^^^^^^^ storage.modifier.cql
--                                                                          ^^^^^^^ storage.modifier.cql
--                                                                                 ^ punctuation.terminator.statement.sql

-- CREATE MATERIALIZED VIEW <view name> AS <select statement> PRIMARY KEY ( <primary key> )
--   WITH CLUSTERING ORDER BY ( <column name> DESC ) AND <option>
CREATE MATERIALIZED VIEW mv AS SELECT a, b FROM t WHERE a IS NOT NULL AND b IS NOT NULL PRIMARY KEY (b, a)
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.statement.select - meta.view
--^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                                                      ^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select - meta.group.partition-key
--                                                                                                  ^^ meta.statement.create.sql meta.view.sql meta.group.partition-key.cql - meta.statement.select
--                                                                                                    ^^^^ meta.statement.create.sql meta.view.sql meta.group.sql - meta.statement.select - meta.group.partition-key
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^^ keyword.other.noun.sql
--                  ^^^^ keyword.other.noun.sql
--                       ^^ entity.name.other.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^ keyword.other.verb.sql
--                                    ^ variable.name.column.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^ variable.name.column.sql
--                                         ^^^^ keyword.other.sql
--                                              ^ variable.name.table.sql
--                                                ^^^^^ keyword.other.sql
--                                                      ^ variable.name.column.sql
--                                                        ^^ keyword.operator.comparison.sql
--                                                           ^^^ keyword.operator.logical.sql
--                                                               ^^^^ constant.language.null.sql
--                                                                    ^^^ keyword.operator.logical.sql
--                                                                        ^ variable.name.column.sql
--                                                                          ^^ keyword.operator.comparison.sql
--                                                                             ^^^ keyword.operator.logical.sql
--                                                                                 ^^^^ constant.language.null.sql
--                                                                                      ^^^^^^^ keyword.other.sql
--                                                                                              ^^^ keyword.other.sql
--                                                                                                  ^ punctuation.section.group.begin.cql
--                                                                                                   ^ variable.name.column.sql
--                                                                                                    ^ punctuation.separator.sequence.cql
--                                                                                                      ^ variable.name.column.sql
--                                                                                                       ^ punctuation.section.group.end.sql
    WITH CLUSTERING ORDER BY (a DESC) AND comment = 'x';
-- <- meta.statement.create.sql meta.view.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.string - meta.group
--                           ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.group.sql - meta.string
--                                   ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.group - meta.string
--                                                  ^^^ meta.statement.create.sql meta.view.sql meta.string.sql
--                                                     ^ - meta.statement - meta.view - meta.string
--  ^^^^ keyword.other.sql
--       ^^^^^^^^^^ storage.modifier.cql
--                  ^^^^^ keyword.other.sql
--                        ^^ keyword.other.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^ variable.name.column.sql
--                              ^^^^ keyword.other.sql
--                                  ^ punctuation.section.group.end.sql
--                                    ^^^ keyword.operator.logical.sql
--                                        ^^^^^^^ variable.parameter.sql
--                                                ^ keyword.operator.assignment.sql
--                                                  ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                   ^ string.quoted.single.sql
--                                                    ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.terminator.statement.sql

-- CREATE MATERIALIZED VIEW <view name> AS <select statement> PRIMARY KEY ( <primary key> )
CREATE MATERIALIZED VIEW mv AS SELECT a FROM t WHERE a IS NOT NULL PRIMARY
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.view - meta.statement.select
--^^^^^ meta.statement.create.sql - meta.view - meta.statement.select
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                                 ^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^^^^ keyword.other.noun.sql
--                  ^^^^ keyword.other.noun.sql
--                       ^^ entity.name.other.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^ keyword.other.verb.sql
--                                    ^ variable.name.column.sql
--                                      ^^^^ keyword.other.sql
--                                           ^ variable.name.table.sql
--                                             ^^^^^ keyword.other.sql
--                                                   ^ variable.name.column.sql
--                                                     ^^ keyword.operator.comparison.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^^^^ constant.language.null.sql
--                                                                 ^^^^^^^ keyword.other.sql
  KEY (a);
-- <- meta.statement.create.sql meta.view.sql - meta.group.partition-key
--^^^^ meta.statement.create.sql meta.view.sql - meta.group.partition-key
--    ^^^ meta.statement.create.sql meta.view.sql meta.group.partition-key.cql
--       ^ - meta.statement - meta.view - meta.group.partition-key
--^^^ keyword.other.sql
--    ^ punctuation.section.group.begin.cql
--     ^ variable.name.column.sql
--      ^ punctuation.section.group.end.cql
--       ^ punctuation.terminator.statement.sql

-- CREATE MATERIALIZED (incomplete)
CREATE MATERIALIZED;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--                 ^ - meta.statement - meta.view
--     ^^^^^^^^^^^^ keyword.other.noun.sql
--                 ^ punctuation.terminator.statement.sql

-- CREATE MATERIALIZED VIEW <name> (one word per line)
CREATE
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.view
--^^^^ meta.statement.create.sql - meta.view
MATERIALIZED
-- <- meta.statement.create.sql meta.view.sql keyword.other.noun.sql
--^^^^^^^^^^ meta.statement.create.sql meta.view.sql
VIEW
-- <- meta.statement.create.sql meta.view.sql keyword.other.noun.sql
--^^ meta.statement.create.sql meta.view.sql
x;
-- <- meta.statement.create.sql meta.view.sql

-- CREATE MATERIALIZED VIEW <view name> AS <query> (reserved keywords are no view names)
CREATE MATERIALIZED VIEW schema AS SELECT * FROM t;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                                 ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                ^ - meta.statement - meta.view
--                       ^^^^^^ keyword.other.sql

-- ----------------------------------------------------------------------------
-- CREATE ORDERING statements
-- ----------------------------------------------------------------------------

-- CREATE ORDERING FOR <user-defined type name> EQUALS ONLY BY STATE (ISO SQL only)
CREATE ORDERING FOR t EQUALS ONLY BY STATE ;
-- <- meta.statement.create.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement - meta.ordering
--     ^^^^^^^^ - keyword.other

-- ----------------------------------------------------------------------------
-- CREATE PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- CREATE PROPERTY GRAPH <property graph name> VERTEX TABLES ( <table name> ) (no Cassandra statement)
CREATE PROPERTY GRAPH g VERTEX TABLES (t);
-- <- meta.statement.create.sql keyword.other.verb.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement - meta.function-call - meta.graph
--                             ^^^^^^^ meta.function-call.identifier.sql - meta.statement - meta.group
--                                    ^^^ meta.function-call.arguments.sql meta.group.sql - meta.statement
--                                       ^ - meta.statement - meta.function-call - meta.group
--              ^^^^^ - keyword.other
--                    ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- CREATE ROLE statements
-- ----------------------------------------------------------------------------

-- CREATE ROLE <role name>
CREATE ROLE r;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^ meta.statement.create.sql meta.role.sql
--           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--           ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> (quoted)
CREATE ROLE 'r';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^ meta.statement.create.sql meta.role.sql
--             ^ - meta.statement - meta.role
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql punctuation.definition.identifier.begin.sql
--           ^ entity.name.role.sql
--            ^ entity.name.role.sql punctuation.definition.identifier.end.sql
--             ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> WITH PASSWORD = <string> AND LOGIN = <boolean>
CREATE ROLE r WITH PASSWORD = 'x' AND LOGIN = true;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role - meta.string
--^^^^^ meta.statement.create.sql - meta.role - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.string
--                            ^^^ meta.statement.create.sql meta.role.sql meta.string.sql
--                               ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.string
--                                                ^ - meta.statement - meta.role
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^^^ variable.parameter.sql
--                          ^ keyword.operator.assignment.sql
--                            ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ string.quoted.single.sql
--                              ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^^^^^ variable.parameter.sql
--                                          ^ keyword.operator.assignment.sql
--                                            ^^^^ constant.language.boolean.true.sql
--                                                ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> WITH LOGIN = <identifier> AND SUPERUSER = <constant>
CREATE ROLE r WITH LOGIN = yes AND SUPERUSER = 1;
-- <- meta.statement.create.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                              ^ - meta.statement - meta.role
--                 ^^^^^ variable.parameter.sql
--                       ^ keyword.operator.assignment.sql
--                         ^^^ constant.other.sql
--                                 ^^^^^^^^^ variable.parameter.sql
--                                           ^ keyword.operator.assignment.sql

-- CREATE ROLE IF NOT EXISTS <role name> WITH SUPERUSER = <boolean> AND OPTIONS = <map literal>
CREATE ROLE IF NOT EXISTS r WITH SUPERUSER = true AND OPTIONS = {'k': 'v'};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role - meta.string
--^^^^^ meta.statement.create.sql - meta.role - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.string - meta.braces
--                                                              ^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                                               ^^^ meta.statement.create.sql meta.role.sql meta.braces.cql meta.string.sql
--                                                                  ^^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                                                    ^^^ meta.statement.create.sql meta.role.sql meta.braces.cql meta.string.sql
--                                                                       ^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                                                        ^ - meta.statement - meta.role - meta.braces
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ support.function.sql
--                        ^ entity.name.role.sql
--                          ^^^^ keyword.other.sql
--                               ^^^^^^^^^ variable.parameter.sql
--                                         ^ keyword.operator.assignment.sql
--                                           ^^^^ constant.language.boolean.true.sql
--                                                ^^^ keyword.operator.logical.sql
--                                                    ^^^^^^^ variable.parameter.sql
--                                                            ^ keyword.operator.assignment.sql
--                                                              ^ punctuation.section.braces.begin.sql
--                                                               ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                ^ string.quoted.single.sql
--                                                                 ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                  ^ punctuation.separator.key-value.sql
--                                                                    ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                     ^ string.quoted.single.sql
--                                                                      ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                       ^ punctuation.section.braces.end.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> WITH HASHED PASSWORD = <string> AND ACCESS TO DATACENTERS <set literal>
CREATE ROLE r WITH HASHED PASSWORD = 'h' AND ACCESS TO DATACENTERS {'dc1', 'dc2'};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role - meta.string
--^^^^^ meta.statement.create.sql - meta.role - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.string
--                                   ^^^ meta.statement.create.sql meta.role.sql meta.string.sql
--                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.string - meta.braces
--                                                                 ^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                                                  ^^^^^ meta.statement.create.sql meta.role.sql meta.braces.cql meta.string.sql
--                                                                       ^^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                                                         ^^^^^ meta.statement.create.sql meta.role.sql meta.braces.cql meta.string.sql
--                                                                              ^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                                                               ^ - meta.statement - meta.role - meta.braces
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^ storage.modifier.cql
--                        ^^^^^^^^ variable.parameter.sql
--                                 ^ keyword.operator.assignment.sql
--                                   ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                    ^ string.quoted.single.sql
--                                     ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^^^ keyword.operator.logical.sql
--                                           ^^^^^^ keyword.other.sql
--                                                  ^^ keyword.other.sql
--                                                     ^^^^^^^^^^^ variable.parameter.sql
--                                                                 ^ punctuation.section.braces.begin.sql
--                                                                  ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                   ^^^ string.quoted.single.sql
--                                                                      ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                       ^ punctuation.separator.sequence.sql
--                                                                         ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                          ^^^ string.quoted.single.sql
--                                                                             ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                              ^ punctuation.section.braces.end.sql
--                                                                               ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> WITH ACCESS TO ALL DATACENTERS AND LOGIN = <boolean>
CREATE ROLE r WITH ACCESS
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^ keyword.other.sql
  TO ALL
-- <- meta.statement.create.sql meta.role.sql
--^^^^^^ meta.statement.create.sql meta.role.sql
--^^ keyword.other.sql
--   ^^^ storage.modifier.cql
  DATACENTERS AND LOGIN
-- <- meta.statement.create.sql meta.role.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--^^^^^^^^^^^ variable.parameter.sql
--            ^^^ keyword.operator.logical.sql
--                ^^^^^ variable.parameter.sql
  = true;
-- <- meta.statement.create.sql meta.role.sql
--^^^^^^ meta.statement.create.sql meta.role.sql
--      ^ - meta.statement
--^ keyword.operator.assignment.sql
--  ^^^^ constant.language.boolean.true.sql
--      ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> WITH
CREATE ROLE r WITH;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                ^ - meta.statement - meta.role
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.sql
--                ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> WITH ACCESS TO DATACENTERS <set literal> AND ACCESS
--   FROM CIDRS <set literal>
CREATE ROLE r WITH ACCESS TO DATACENTERS {'dc1'} AND ACCESS FROM CIDRS {'c1'};
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role - meta.braces
--^^^^^ meta.statement.create.sql - meta.role - meta.braces
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.braces
--                                       ^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                        ^^^^^ meta.statement.create.sql meta.role.sql meta.braces.cql meta.string.sql
--                                             ^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                              ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.braces
--                                                                     ^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                                                      ^^^^ meta.statement.create.sql meta.role.sql meta.braces.cql meta.string.sql
--                                                                          ^ meta.statement.create.sql meta.role.sql meta.braces.cql - meta.string
--                                                                           ^ - meta.statement - meta.role - meta.braces
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^ keyword.other.sql
--                        ^^ keyword.other.sql
--                           ^^^^^^^^^^^ variable.parameter.sql
--                                       ^ punctuation.section.braces.begin.sql
--                                        ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                         ^^^ string.quoted.single.sql
--                                            ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                             ^ punctuation.section.braces.end.sql
--                                               ^^^ keyword.operator.logical.sql
--                                                   ^^^^^^ keyword.other.sql
--                                                          ^^^^ keyword.other.sql
--                                                               ^^^^^ variable.parameter.sql
--                                                                     ^ punctuation.section.braces.begin.sql
--                                                                      ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                       ^^ string.quoted.single.sql
--                                                                         ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                          ^ punctuation.section.braces.end.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- CREATE GENERATED ROLE
CREATE GENERATED ROLE;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.role
--               ^^^^ meta.statement.create.sql meta.role.sql
--                   ^ - meta.statement - meta.role
--     ^^^^^^^^^ storage.modifier.cql
--               ^^^^ keyword.other.noun.sql
--                   ^ punctuation.terminator.statement.sql

-- CREATE GENERATED ROLE IF NOT EXISTS WITH <role option> AND GENERATED PASSWORD
CREATE GENERATED ROLE IF NOT EXISTS WITH LOGIN = true AND GENERATED PASSWORD;
-- <- meta.statement.create.sql - meta.role
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.role
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                                                          ^ - meta.statement - meta.role
--     ^^^^^^^^^ storage.modifier.cql
--                                  ^^^^ keyword.other.sql - variable.name.role
--                                       ^^^^^ variable.parameter.sql
--                                                        ^^^^^^^^^ storage.modifier.cql
--                                                                  ^^^^^^^^ storage.modifier.cql
--                                                                          ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> WITH GENERATED PASSWORD
CREATE ROLE r WITH GENERATED
-- <- meta.statement.create.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                 ^^^^^^^^^ storage.modifier.cql
PASSWORD AND LOGIN = true;
-- <- meta.statement.create.sql meta.role.sql storage.modifier.cql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                       ^ - meta.statement - meta.role
--       ^^^ keyword.operator.logical.sql
--           ^^^^^ variable.parameter.sql

-- CREATE ROLE <role name> WITH GENERATED
CREATE ROLE r WITH GENERATED;
-- <- meta.statement.create.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                          ^ - meta.statement - meta.role
--                 ^^^^^^^^^ storage.modifier.cql
--                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE SEQUENCE statements
-- ----------------------------------------------------------------------------

-- CREATE SEQUENCE <sequence name> (no Cassandra statement)
CREATE SEQUENCE s;
-- <- meta.statement.create.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^ - meta.statement
--     ^^^^^^^^ - keyword.other
--              ^ - entity.name

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE TABLE IF NOT EXISTS <table name> ( <column definition> [ , ... ]
--   , PRIMARY KEY ( <partition key> ) )
CREATE TABLE IF NOT EXISTS userpermissions_by_userid (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                   ^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                    ^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if
--              ^^^ keyword.operator.logical
--                  ^^^^^^ support.function
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^ entity.name.table.sql
--                                                   ^ punctuation.section.group.begin
    userid uuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--              ^ meta.statement.create meta.table.sql meta.group
--  ^^^^^^ entity.name.column.sql
--         ^^^^ storage.type
--             ^ punctuation.separator.sequence
    permissions frozen<set<text>>,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                ^ meta.statement.create meta.table.sql meta.group
--  ^^^^^^^^^^^ entity.name.column.sql
--              ^^^^^^ storage.type - meta.generic
--                    ^^^^ meta.generic.cql - meta.generic meta.generic
--                    ^ punctuation.definition.generic.begin
--                     ^^^ storage.type
--                        ^^^^^^ meta.generic.cql meta.generic.cql - meta.generic meta.generic meta.generic
--                        ^ punctuation.definition.generic.begin
--                         ^^^^ storage.type
--                             ^^ punctuation.definition.generic.end
--                              ^ meta.generic.cql - meta.generic meta.generic
--                               ^ punctuation.separator.sequence - meta.generic
   storage tuple<map<text, set<my_type>>>,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
-- ^^^^^^^ entity.name.column.sql
--         ^^^^^ storage.type.cql - meta.generic
--              ^^^^ meta.generic.cql - meta.generic meta.generic
--              ^ punctuation.definition.generic.begin.cql
--               ^^^ storage.type.cql
--                  ^^^^^^^^^^ meta.generic.cql meta.generic.cql - meta.generic meta.generic meta.generic
--                  ^ punctuation.definition.generic.begin.cql
--                   ^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.cql
--                         ^^^ storage.type.cql
--                            ^^^^^^^^^ meta.generic.cql meta.generic.cql meta.generic.cql
--                            ^ punctuation.definition.generic.begin.cql
--                             ^^^^^^^ support.type.sql
--                                    ^^^ punctuation.definition.generic.end.cql
--                                     ^ meta.generic.cql meta.generic.cql - meta.generic meta.generic meta.generic
--                                      ^ meta.generic.cql - meta.generic meta.generic
--                                       ^ punctuation.separator.sequence.sql - meta.generic
    PRIMARY KEY(userid)
-- <- meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--             ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql
--  ^^^^^^^ keyword.other.sql
--          ^^^ keyword.other.sql
--             ^ punctuation.section.group.begin.cql
--              ^^^^^^ variable.name.column.sql
--                    ^ punctuation.section.group.end.cql
);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql punctuation.section.group.end

-- CREATE TABLE IF NOT EXISTS <table name> ( <column definition> [ , ... ]
--   , PRIMARY KEY ( <partition key> , <clustering columns> ) )
CREATE TABLE IF NOT EXISTS test_by_userid_otherid (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                ^ meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ support.function.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^ entity.name.table.sql
--                                                ^ punctuation.section.group.begin.sql
    userid uuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^ entity.name.column.sql
--         ^^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    other_id uuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^^^ entity.name.column.sql
--           ^^^^ storage.type.sql
--               ^ punctuation.separator.sequence.sql
    test text,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^ entity.name.column.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
    PRIMARY KEY(userid, other_id)
-- <- meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--             ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.group.sql meta.group.sql
--                    ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key
--  ^^^^^^^ keyword.other.sql
--          ^^^ keyword.other.sql
--             ^ punctuation.section.group.begin.cql
--              ^^^^^^ variable.name.column.sql
--                    ^ punctuation.separator.sequence.cql
--                      ^^^^^^^^ variable.name.column.sql
--                              ^ punctuation.section.group.end.sql
);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql punctuation.section.group.end

-- CREATE TABLE IF NOT EXISTS <table name> ( <column definition> [ , ... ]
--   , PRIMARY KEY ( ( <column name> ) , <clustering columns> ) )
CREATE TABLE IF NOT EXISTS test_by_userid_otherid (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                ^ meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ support.function.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^ entity.name.table.sql
--                                                ^ punctuation.section.group.begin.sql
    userid uuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^ entity.name.column.sql
--         ^^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    other_id uuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^^^ entity.name.column.sql
--           ^^^^ storage.type.sql
--               ^ punctuation.separator.sequence.sql
    test text,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^ entity.name.column.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
    PRIMARY KEY ((userid), other_id)
-- <- meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--              ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.group.sql meta.group.sql
--                       ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key
--  ^^^^^^^ keyword.other.sql
--          ^^^ keyword.other.sql
--              ^ punctuation.section.group.begin.cql
--               ^ punctuation.section.group.begin.sql
--                ^^^^^^ variable.name.column.sql
--                      ^ punctuation.section.group.end.sql
--                       ^ punctuation.separator.sequence.cql
--                         ^^^^^^^^ variable.name.column.sql
--                                 ^ punctuation.section.group.end.sql
);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql punctuation.section.group.end

-- CREATE TABLE IF NOT EXISTS <table name> ( <column definition> [ , ... ]
--   , PRIMARY KEY ( ( <column name> , <column name> ) , <clustering columns> ) )
CREATE TABLE IF NOT EXISTS test_by_userid_otherid (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                ^ meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ support.function.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^ entity.name.table.sql
--                                                ^ punctuation.section.group.begin.sql
    userid uuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^ entity.name.column.sql
--         ^^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    other_id timeuuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^^^ entity.name.column.sql
--           ^^^^^^^^ storage.type
--                   ^ punctuation.separator.sequence
    test int,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^ entity.name.column.sql
--       ^^^ storage.type.sql
--          ^ punctuation.separator.sequence.sql
    PRIMARY KEY ((userid, other_id), test)
-- <- meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--              ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.group.sql meta.group.sql
--                                 ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key
--  ^^^^^^^ keyword.other.sql
--          ^^^ keyword.other.sql
--              ^ punctuation.section.group.begin.cql
--               ^ punctuation.section.group.begin.sql
--                ^^^^^^ variable.name.column.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^^^^^^ variable.name.column.sql
--                                ^ punctuation.section.group.end.sql
--                                 ^ punctuation.separator.sequence.cql
--                                   ^^^^ variable.name.column.sql
--                                       ^ punctuation.section.group.end.sql
);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql punctuation.section.group.end

-- CREATE TABLE <table name> ( ... , PRIMARY KEY ( <reserved word> ) ) (a reserved word stays a keyword)
CREATE TABLE t (a int, PRIMARY KEY (INTO));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                 ^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql
--                                       ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                        ^ - meta.statement - meta.group - meta.table
--                                  ^^^^ keyword.other.sql - variable.name.column

-- CREATE TABLE <table name> ( ... , PRIMARY KEY ( ( <column name> , <reserved word> ) , <column name> ) ) (a reserved word stays a keyword)
CREATE TABLE t (a int, PRIMARY KEY ((a, INTO), b));
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                 ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql
--                                           ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key
--                                               ^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                ^ - meta.statement - meta.group - meta.table
--                                   ^ variable.name.column.sql
--                                      ^^^^ keyword.other.sql - variable.name.column

-- CREATE TABLE IF NOT EXISTS <table name> ( <column name> <cql type> PRIMARY KEY
--   , <column definition> )
CREATE TABLE IF NOT EXISTS date_by_userid (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                        ^ meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ support.function.sql
--                         ^^^^^^^^^^^^^^ entity.name.table.sql
--                                        ^ punctuation.section.group.begin.sql
    userid uuid PRIMARY KEY,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                          ^ meta.statement.create meta.table.sql meta.group
--  ^^^^^^ entity.name.column.sql
--         ^^^^ storage.type
--              ^^^^^^^ keyword.other.sql
--                      ^^^ keyword.other.sql
--                         ^ punctuation.separator.sequence
    "date" timestamp
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^ entity.name.column.sql
--         ^^^^^^^^^ storage.type
);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql punctuation.section.group.end.sql

-- CREATE TABLE IF NOT EXISTS <table name> ( <column definition> [ , ... ]
--   PRIMARY KEY ( <partition key> , <clustering columns> ) )
--   WITH CLUSTERING ORDER BY ( <column name> DESC , <column name> ASC )
CREATE TABLE IF NOT EXISTS someentity_by_somefield (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                 ^ meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ support.function.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^^ entity.name.table.sql
--                                                 ^ punctuation.section.group.begin.sql
    entityid uuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^^^ entity.name.column.sql
--           ^^^^ storage.type.sql
--               ^ punctuation.separator.sequence.sql
    datecreated timestamp,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^^^^^^ entity.name.column.sql
--              ^^^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
    somefield int,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^^^^ entity.name.column.sql
--            ^^^ storage.type.sql
--               ^ punctuation.separator.sequence.sql
    anotherfield text
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^^^^^^^^^^^^ entity.name.column.sql
--               ^^^^ storage.type.sql
PRIMARY KEY (entityid, datecreated, somefield)
-- <- meta.statement.create.sql meta.table.sql meta.group.sql keyword.other.sql - meta.group.partition-key
--^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--          ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.group.sql meta.group.sql
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key
--^^^^^ keyword.other.sql
--      ^^^ keyword.other.sql
--          ^ punctuation.section.group.begin.cql
--           ^^^^^^^^ variable.name.column.sql
--                   ^ punctuation.separator.sequence.cql
--                     ^^^^^^^^^^^ variable.name.column.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^^^^^^^^^ variable.name.column.sql
--                                           ^ punctuation.section.group.end.sql
) WITH CLUSTERING ORDER BY (datecreated DESC, somefield ASC);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql punctuation.section.group.end.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                          ^ - meta.statement - meta.table - meta.group
-- ^^^ keyword.other
--     ^^^^^^^^^^ storage.modifier.cql
--                ^^^^^ keyword.other.sql
--                      ^^ keyword.other.sql
--                         ^ punctuation.section.group.begin
--                          ^^^^^^^^^^^ variable.name.column
--                                      ^^^^ keyword.other
--                                          ^ punctuation.separator.sequence
--                                            ^^^^^^^^^ variable.name.column
--                                                      ^^^ keyword.other
--                                                         ^ punctuation.section.group.end
--                                                          ^ punctuation.terminator.statement

-- CREATE TABLE <table name> ( <column definition> [ , ... ] , PRIMARY KEY ( <partition key> ) )
-- https://docs.datastax.com/en/cql-oss/3.x/cql/cql_reference/cqlCreateIndex.html
CREATE TABLE myschema.users (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                          ^ meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^^^^^^^^ variable.name.database.sql
--                   ^ punctuation.accessor.dot.sql
--                    ^^^^^ entity.name.table.sql
--                          ^ punctuation.section.group.begin.sql
   userID uuid,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
-- ^^^^^^ entity.name.column.sql
--        ^^^^ storage.type.sql
--            ^ punctuation.separator.sequence.sql
   fname text,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
-- ^^^^^ entity.name.column.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
   lname text,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
-- ^^^^^ entity.name.column.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
   email text,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
-- ^^^^^ entity.name.column.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
   address text,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
-- ^^^^^^^ entity.name.column.sql
--         ^^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
   zip int,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
-- ^^^ entity.name.column.sql
--     ^^^ storage.type.sql
--        ^ punctuation.separator.sequence.sql
   state text,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
-- ^^^^^ entity.name.column.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
   PRIMARY KEY (userID)
-- <- meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--             ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql
-- ^^^^^^^ keyword.other.sql
--         ^^^ keyword.other.sql
--             ^ punctuation.section.group.begin.cql
--              ^^^^^^ variable.name.column.sql
--                    ^ punctuation.section.group.end.cql
 );
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^ - meta.statement - meta.table - meta.group
--^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> [ , ... ]
--   , PRIMARY KEY ( ( <column name> ) , <clustering columns> ) )
--   WITH CLUSTERING ORDER BY ( <column name> DESC )
CREATE TABLE t (a int, b text, PRIMARY KEY ((a), b)) WITH CLUSTERING ORDER BY (b DESC);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                         ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.group.sql meta.group.sql
--                                             ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key
--                                                 ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                                            ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                    ^ - meta.statement - meta.table - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ entity.name.column.sql
--                       ^^^^ storage.type.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^^^^ keyword.other.sql
--                                     ^^^ keyword.other.sql
--                                         ^ punctuation.section.group.begin.cql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^ variable.name.column.sql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.separator.sequence.cql
--                                               ^ variable.name.column.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.section.group.end.sql
--                                                   ^^^^ keyword.other.sql
--                                                        ^^^^^^^^^^ storage.modifier.cql
--                                                                   ^^^^^ keyword.other.sql
--                                                                         ^^ keyword.other.sql
--                                                                            ^ punctuation.section.group.begin.sql
--                                                                             ^ variable.name.column.sql
--                                                                               ^^^^ keyword.other.sql
--                                                                                   ^ punctuation.section.group.end.sql
--                                                                                    ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <cql type> PRIMARY KEY )
CREATE TABLE t (a int PRIMARY KEY);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                ^ - meta.statement - meta.table - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^ keyword.other.sql
--                            ^^^ keyword.other.sql
--                               ^ punctuation.section.group.end.sql
--                                ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> ) WITH <option> AND <option>
CREATE TABLE t (a int PRIMARY KEY) WITH comment = 'x' AND gc_grace_seconds = 0;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table - meta.string
--^^^^^ meta.statement.create.sql - meta.table - meta.string
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.string
--             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.string
--                                ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.string
--                                                ^^^ meta.statement.create.sql meta.table.sql meta.string.sql
--                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.string
--                                                                            ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^ keyword.other.sql
--                            ^^^ keyword.other.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^^ keyword.other.sql
--                                      ^^^^^^^ variable.parameter.sql
--                                              ^ keyword.operator.assignment.sql
--                                                ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                 ^ string.quoted.single.sql
--                                                  ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^^^ keyword.operator.logical.sql
--                                                        ^^^^^^^^^^^^^^^^ variable.parameter.sql
--                                                                         ^ keyword.operator.assignment.sql
--                                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                            ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <native type> PRIMARY KEY
--   , <column name> <native type> [ , ... ] )
CREATE TABLE t (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^ meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
    a ascii PRIMARY KEY,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^ storage.type.sql
--          ^^^^^^^ keyword.other.sql
--                  ^^^ keyword.other.sql
--                     ^ punctuation.separator.sequence.sql
    b bigint,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^^ storage.type.sql
--          ^ punctuation.separator.sequence.sql
    c date,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^ storage.type.sql
--        ^ punctuation.separator.sequence.sql
    d decimal,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
    e double,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^^ storage.type.sql
--          ^ punctuation.separator.sequence.sql
    f duration,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^^^^ storage.type.sql
--            ^ punctuation.separator.sequence.sql
    g float,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^ storage.type.sql
--         ^ punctuation.separator.sequence.sql
    h smallint,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^^^^ storage.type.sql
--            ^ punctuation.separator.sequence.sql
    i time,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^ storage.type.sql
--        ^ punctuation.separator.sequence.sql
    j tinyint,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
    k varchar,
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--  ^ entity.name.column.sql
--    ^^^^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
    l varint);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--           ^ - meta.statement - meta.table - meta.group
--  ^ entity.name.column.sql
--    ^^^^^^ storage.type.sql
--          ^ punctuation.section.group.end.sql
--           ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <cql type> PRIMARY KEY , <column name> <cql type> STATIC ,
--   <column name> VECTOR < <cql type> , <integer> > )
CREATE TABLE t (a int PRIMARY KEY, b text STATIC, v vector<float, 3>);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                   ^ - meta.statement - meta.table - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^ keyword.other.sql
--                            ^^^ keyword.other.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^ entity.name.column.sql
--                                   ^^^^ storage.type.sql
--                                        ^^^^^^ storage.modifier.cql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^ entity.name.column.sql
--                                                  ^^^^^^ storage.type.cql
--                                                        ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                                         ^^^^^ meta.generic.cql storage.type.sql
--                                                              ^ meta.generic.cql punctuation.separator.sequence.cql
--                                                                ^ meta.generic.cql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                                  ^ punctuation.section.group.end.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> , ... , PRIMARY KEY ( <primary key> ) )
--   WITH COMPACT STORAGE AND <option>
CREATE TABLE t (a int, b int, PRIMARY KEY (a, b)) WITH COMPACT STORAGE AND comment = 'x';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table - meta.string
--^^^^^ meta.statement.create.sql - meta.table - meta.string
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.string
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key - meta.string
--                                        ^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.group.sql meta.group.sql - meta.string
--                                          ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key - meta.string
--                                              ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group - meta.string
--                                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group - meta.string
--                                                                                   ^^^ meta.statement.create.sql meta.table.sql meta.string.sql
--                                                                                      ^ - meta.statement - meta.table - meta.string
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ entity.name.column.sql
--                       ^^^ storage.type.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^^^ keyword.other.sql
--                                    ^^^ keyword.other.sql
--                                        ^ punctuation.section.group.begin.cql
--                                         ^ variable.name.column.sql
--                                          ^ punctuation.separator.sequence.cql
--                                            ^ variable.name.column.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.section.group.end.sql
--                                                ^^^^ keyword.other.sql
--                                                     ^^^^^^^ storage.modifier.cql
--                                                             ^^^^^^^ storage.modifier.cql
--                                                                     ^^^ keyword.operator.logical.sql
--                                                                         ^^^^^^^ variable.parameter.sql
--                                                                                 ^ keyword.operator.assignment.sql
--                                                                                   ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                    ^ string.quoted.single.sql
--                                                                                     ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                      ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> , PRIMARY KEY ( <primary key> ) )
--   WITH COMPACT STORAGE
CREATE TABLE t (a int, PRIMARY
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^ keyword.other.sql
  KEY (a)) WITH COMPACT
-- <- meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--    ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql
--       ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--        ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--^^^ keyword.other.sql
--    ^ punctuation.section.group.begin.cql
--     ^ variable.name.column.sql
--      ^ punctuation.section.group.end.cql
--       ^ punctuation.section.group.end.sql
--         ^^^^ keyword.other.sql
--              ^^^^^^^ storage.modifier.cql
  STORAGE;
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^ meta.statement.create.sql meta.table.sql
--       ^ - meta.statement - meta.table
--^^^^^^^ storage.modifier.cql
--       ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> PRIMARY KEY ,
--   <column name> <data type> STATIC MASKED WITH <function name> ( <term> , <term> ) ,
--   <column name> <data type> MASKED WITH DEFAULT ) ;
CREATE TABLE t (k int PRIMARY KEY, v text STATIC MASKED WITH mask_inner(1, null),
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.function-call
--                                                           ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.function-call.identifier.sql
--                                                                     ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                                                              ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.function-call
--                                 ^ entity.name.column.sql
--                                   ^^^^ storage.type.sql
--                                        ^^^^^^ storage.modifier.cql
--                                               ^^^^^^ storage.modifier.cql - variable.name.column
--                                                      ^^^^ keyword.other.sql - support
--                                                           ^^^^^^^^^^ - variable.name.column
--                                                                         ^^^^ constant.language.null.sql
--                                                                              ^ punctuation.separator.sequence.sql
  w date MASKED WITH DEFAULT);
-- <- meta.statement.create.sql meta.table.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                           ^ - meta.statement - meta.table - meta.group
--^ entity.name.column.sql
--  ^^^^ storage.type.sql
--       ^^^^^^ storage.modifier.cql - variable.name.column
--              ^^^^ keyword.other.sql - support
--                   ^^^^^^^ constant.language.default.sql
--                          ^ punctuation.section.group.end.sql
--                           ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <user-defined type name> , ... ) (delimited type names)
CREATE TABLE t (a "T" PRIMARY KEY, b ks."T");
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                          ^ - meta.statement - meta.table - meta.group
--                ^^^ support.type.sql - variable.name.column
--                ^ punctuation.definition.identifier.begin.sql
--                  ^ punctuation.definition.identifier.end.sql
--                    ^^^^^^^ keyword.other.sql - support
--                                   ^^ variable.name.database.sql - variable.name.column
--                                     ^ punctuation.accessor.dot.sql - variable.name.column
--                                     ^ punctuation.accessor.dot.sql
--                                      ^^^ support.type.sql - variable.name.column

-- CREATE TABLE <table name> ( <column name> <cql type> [ STATIC ] CHECK <column constraint> [ AND <column constraint> ... ] [ PRIMARY KEY ] , ... )
CREATE TABLE t (a int CHECK a > 0 AND a <= 100 PRIMARY KEY, b text CHECK NOT NULL AND LENGTH() < 256, c int STATIC);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.function-call
--                                                                                    ^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.function-call.identifier.sql
--                                                                                          ^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                                                                            ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.function-call
--                                                                                                                 ^ - meta.statement - meta.group - meta.table
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                    ^^^^^ keyword.other.verb.sql
--                          ^ variable.name.column.sql - variable.other
--                            ^ keyword.operator.comparison.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^ variable.name.column.sql - variable.other
--                                      ^^ keyword.operator.comparison.sql
--                                         ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^^^^^ keyword.other.sql
--                                                     ^^^ keyword.other.sql
--                                                        ^ punctuation.separator.sequence.sql
--                                                          ^ entity.name.column.sql
--                                                            ^^^^ storage.type.sql
--                                                                 ^^^^^ keyword.other.verb.sql
--                                                                       ^^^ keyword.operator.logical.sql
--                                                                           ^^^^ constant.language.null.sql
--                                                                                ^^^ keyword.operator.logical.sql
--                                                                                    ^^^^^^ support.function.sql
--                                                                                          ^ punctuation.section.arguments.begin.sql
--                                                                                           ^ punctuation.section.arguments.end.sql
--                                                                                             ^ keyword.operator.comparison.sql
--                                                                                               ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                  ^ punctuation.separator.sequence.sql
--                                                                                                    ^ entity.name.column.sql
--                                                                                                      ^^^ storage.type.sql
--                                                                                                          ^^^^^^ storage.modifier.cql
--                                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                                 ^ punctuation.terminator.statement.sql

-- <column constraint> ::= <function name> ( ) | <column name> <operator> <term> , the column declaration ends at ','
CREATE TABLE t (c text NOT NULL CHECK JSON(), d date CHECK d >= '1900-01-01' AND REGEXP() != 'x', e int);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.function-call
--                                    ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.function-call.identifier.sql
--                                        ^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                          ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.function-call - meta.string
--                                                              ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.string.sql
--                                                                          ^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.function-call - meta.string
--                                                                               ^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.function-call.identifier.sql
--                                                                                     ^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.function-call.arguments.sql meta.group.sql
--                                                                                       ^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.function-call - meta.string
--                                                                                           ^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.string.sql
--                                                                                              ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.string
--                                                                                                      ^ - meta.statement - meta.group - meta.table
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^^ storage.type.sql
--                     ^^^ keyword.operator.logical.sql
--                         ^^^^ constant.language.null.sql
--                              ^^^^^ keyword.other.verb.sql
--                                    ^^^^ support.function.sql
--                                        ^ punctuation.section.arguments.begin.sql
--                                         ^ punctuation.section.arguments.end.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ entity.name.column.sql
--                                              ^^^^ storage.type.sql
--                                                   ^^^^^ keyword.other.verb.sql
--                                                         ^ variable.name.column.sql - variable.other
--                                                           ^^ keyword.operator.comparison.sql
--                                                              ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                               ^^^^^^^^^^ string.quoted.single.sql
--                                                                         ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                           ^^^ keyword.operator.logical.sql
--                                                                               ^^^^^^ support.function.sql
--                                                                                     ^ punctuation.section.arguments.begin.sql
--                                                                                      ^ punctuation.section.arguments.end.sql
--                                                                                        ^^ keyword.operator.comparison.sql
--                                                                                           ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                            ^ string.quoted.single.sql
--                                                                                             ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                              ^ punctuation.separator.sequence.sql
--                                                                                                ^ entity.name.column.sql
--                                                                                                  ^^^ storage.type.sql
--                                                                                                     ^ punctuation.section.group.end.sql
--                                                                                                      ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> , ... ) (reserved words are no column names)
CREATE TABLE t (schema int, token int);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                    ^ - meta.statement - meta.table - meta.group
--              ^^^^^^ keyword.other.sql - variable.name.column
--                     ^^^ storage.type.sql
--                          ^^^^^ keyword.other.sql - variable.name.column
--                                ^^^ storage.type.sql

-- CREATE TABLE ... <unique constraint definition> | <referential constraint definition> (reserved words are no column names)
CREATE TABLE t (a int, PRIMARY KEY ((allow, allow), allow));
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                 ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql - meta.group.sql meta.group.sql
--                                                ^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key
--                                                        ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group meta.group
--                                                         ^ - meta.statement - meta.table - meta.group
--                                   ^^^^^ keyword.other.sql
--                                          ^^^^^ keyword.other.sql
--                                                  ^^^^^ keyword.other.sql

-- CREATE TABLE ... PRIMARY KEY ( <column name> ) (reserved words are no column names)
CREATE TABLE t (a int, PRIMARY KEY (allow));
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                 ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql
--                                        ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                         ^ - meta.statement - meta.table - meta.group
--                                  ^^^^^ keyword.other.sql

-- CREATE TABLE <table name> ( <column definition> ) WITH
CREATE TABLE t (a int PRIMARY KEY) WITH;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                ^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                     ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^ keyword.other.sql
--                            ^^^ keyword.other.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^^ keyword.other.sql
--                                     ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( ... ) WITH CLUSTERING ORDER BY ( <column name>
--   ASC , <column name> DESC )
CREATE TABLE t (k int, a int, b int, PRIMARY KEY (k, a, b)) WITH CLUSTERING ORDER BY (a ASC, b DESC);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.group.partition-key
--                                               ^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.partition-key.cql
--                                                 ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.group.sql - meta.group.partition-key
--                                                        ^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                                                   ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql
--                                                                                                  ^ - meta.statement - meta.group - meta.table
--^^^^ keyword.other.verb.sql
--     ^^^^^ keyword.other.noun.sql
--           ^ entity.name.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ entity.name.column.sql
--                       ^^^ storage.type.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^ entity.name.column.sql
--                              ^^^ storage.type.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^^ keyword.other.sql
--                                           ^^^ keyword.other.sql
--                                               ^ punctuation.section.group.begin.cql
--                                                ^ variable.name.column.sql
--                                                 ^ punctuation.separator.sequence.cql
--                                                   ^ variable.name.column.sql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^ variable.name.column.sql
--                                                       ^ punctuation.section.group.end.sql
--                                                        ^ punctuation.section.group.end.sql
--                                                          ^^^^ keyword.other.sql
--                                                               ^^^^^^^^^^ storage.modifier.cql
--                                                                          ^^^^^ keyword.other.sql
--                                                                                ^^ keyword.other.sql
--                                                                                   ^ punctuation.section.group.begin.sql
--                                                                                    ^ variable.name.column.sql
--                                                                                      ^^^ keyword.other.sql
--                                                                                         ^ punctuation.separator.sequence.sql
--                                                                                           ^ variable.name.column.sql
--                                                                                             ^^^^ keyword.other.sql
--                                                                                                 ^ punctuation.section.group.end.sql
--                                                                                                  ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> LIKE <table name>
CREATE TABLE a LIKE b;
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                   ^ - meta.statement - meta.table
--             ^^^^ keyword.other.sql
--                  ^ variable.name.table.sql
--                   ^ punctuation.terminator.statement.sql

-- CREATE TABLE IF NOT EXISTS <table name> LIKE <table name>
--   WITH INDEXES AND COMMENTS AND SECURITY LABELS AND <option>
CREATE TABLE IF NOT EXISTS k.a LIKE k.b WITH INDEXES AND COMMENTS AND SECURITY LABELS AND comment = 'x';
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.string
--                                                                                                  ^^^ meta.statement.create.sql meta.table.sql meta.string.sql
--                                                                                                     ^ - meta.statement - meta.table - meta.string
--                             ^^^^ keyword.other.sql
--                                  ^ variable.name.database.sql
--                                    ^ variable.name.table.sql
--                                      ^^^^ keyword.other.sql
--                                           ^^^^^^^ keyword.other.sql
--                                                   ^^^ keyword.operator.logical.sql
--                                                       ^^^^^^^^ keyword.other.sql
--                                                                    ^^^^^^^^ keyword.other.sql
--                                                                             ^^^^^^ keyword.other.sql
--                                                                                        ^^^^^^^ variable.parameter.sql
--                                                                                                ^ keyword.operator.assignment.sql
--                                                                                                     ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> LIKE
CREATE TABLE a LIKE;
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                 ^ - meta.statement - meta.table
--             ^^^^ keyword.other.sql
--                 ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> LIKE <table name> WITH
CREATE TABLE a LIKE b WITH;
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                        ^ - meta.statement - meta.table
--                    ^^^^ keyword.other.sql
--                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TRANSFORM statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSFORM FOR <type name> <group name> ( <to sql> ) (no Cassandra statement)
CREATE TRANSFORM FOR t g (TO SQL WITH FUNCTION f);
-- <- meta.statement.create.sql keyword.other.verb.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^ - meta.statement - meta.function-call - meta.transform
--                     ^^ meta.function-call.identifier.sql - meta.statement - meta.group
--                       ^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.arguments.sql meta.group.sql - meta.statement
--                                               ^ - meta.statement - meta.function-call - meta.group
--     ^^^^^^^^^ - keyword.other
--                   ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- CREATE TRANSLATION statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSLATION <transliteration name> (no Cassandra statement)
CREATE TRANSLATION x;
-- <- meta.statement.create.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^ - meta.statement
--     ^^^^^^^^^^^ - keyword.other
--                 ^ - variable.name.other - entity.name

-- ----------------------------------------------------------------------------
-- CREATE TRIGGER statements
-- ----------------------------------------------------------------------------

-- CREATE TRIGGER IF NOT EXISTS <trigger name> ON <table name> USING <string>
CREATE TRIGGER IF NOT EXISTS tr ON t USING 'org.apache.cassandra.Trigger';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.string
--                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.string.sql
--                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^ keyword.other.noun.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^ support.function.sql
--                           ^^ entity.name.other.sql
--                              ^^ keyword.other.sql
--                                 ^ variable.name.table.sql
--                                   ^^^^^ keyword.other.sql
--                                         ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                                      ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                       ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> ON <keyspace name> . <table name> USING <string>
CREATE TRIGGER tr ON ks.t USING 'org.apache.cassandra.triggers.AuditTrigger';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.string
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.string.sql
--                                                                          ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^ keyword.other.noun.sql
--             ^^ entity.name.other.sql
--                ^^ keyword.other.sql
--                   ^^ variable.name.database.sql
--                     ^ punctuation.accessor.dot.sql
--                      ^ variable.name.table.sql
--                        ^^^^^ keyword.other.sql
--                              ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                                         ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                          ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <quoted name> ON <table name> USING <string>
CREATE TRIGGER "Tr" ON t USING 'c';
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.string
--                             ^^^ meta.statement.create.sql meta.trigger.sql meta.string.sql
--                                ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^ keyword.other.noun.sql
--             ^ entity.name.other.sql punctuation.definition.identifier.begin.sql
--              ^^ entity.name.other.sql
--                ^ entity.name.other.sql punctuation.definition.identifier.end.sql
--                  ^^ keyword.other.sql
--                     ^ variable.name.table.sql
--                       ^^^^^ keyword.other.sql
--                             ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^ string.quoted.single.sql
--                               ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> ON <table name> USING
CREATE TRIGGER x ON t USING;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                         ^ - meta.statement - meta.trigger
--^^^^ keyword.other.verb.sql
--     ^^^^^^^ keyword.other.noun.sql
--             ^ entity.name.other.sql
--               ^^ keyword.other.sql
--                  ^ variable.name.table.sql
--                    ^^^^^ keyword.other.sql
--                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TYPE statements
-- ----------------------------------------------------------------------------

-- CREATE TYPE <udt name> ( <field definition> [ , <field definition> ... ] )
CREATE TYPE user_defined_type (
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql - meta.group
--                            ^ meta.statement.create.sql meta.type.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other
--          ^^^^^^^^^^^^^^^^^ entity.name.type
--                            ^ punctuation.section.group.begin
    type1 timestamp,
-- <- meta.statement.create.sql meta.type.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--  ^^^^^ entity.name.column
--        ^^^^^^^^^ storage.type
--                 ^ punctuation.separator.sequence
    type2 text,
-- <- meta.statement.create.sql meta.type.sql meta.group.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--  ^^^^^ entity.name.column.sql
--        ^^^^ storage.type.sql
--            ^ punctuation.separator.sequence.sql
    type3 counter,
-- <- meta.statement.create.sql meta.type.sql meta.group.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--  ^^^^^ entity.name.column.sql
--        ^^^^^^^ storage.type
--               ^ punctuation.separator.sequence.sql
    type4 boolean,
-- <- meta.statement.create.sql meta.type.sql meta.group.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--  ^^^^^ entity.name.column.sql
--        ^^^^^^^ storage.type
--               ^ punctuation.separator.sequence.sql
    type5 blob,
-- <- meta.statement.create.sql meta.type.sql meta.group.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--  ^^^^^ entity.name.column.sql
--        ^^^^ storage.type
--            ^ punctuation.separator.sequence.sql
    type6 inet);
-- <- meta.statement.create.sql meta.type.sql meta.group.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--             ^ - meta.statement - meta.type - meta.group
--  ^^^^^ entity.name.column.sql
--        ^^^^ storage.type
--            ^ punctuation.section.group.end.sql
--             ^ punctuation.terminator.statement.sql

-- CREATE TYPE <udt name> ( <field definition> [ , <field definition> ... ] )
CREATE TYPE ty (a int, b text);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^ meta.statement.create.sql meta.type.sql - meta.group
--             ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--                            ^ - meta.statement - meta.type - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^^ entity.name.type.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ entity.name.column.sql
--                       ^^^^ storage.type.sql
--                           ^ punctuation.section.group.end.sql
--                            ^ punctuation.terminator.statement.sql

-- CREATE TYPE IF NOT EXISTS <udt name> ( <field definition> ,
--   <identifier> FROZEN < LIST < <cql type> > > )
CREATE TYPE IF NOT EXISTS ks.ty (a int, b frozen<list<text>>);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql - meta.group
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--                                                           ^ - meta.statement - meta.type - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ support.function.sql
--                        ^^ variable.name.database.sql
--                          ^ punctuation.accessor.dot.sql
--                           ^^ entity.name.type.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^ entity.name.column.sql
--                                 ^^^ storage.type.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^ entity.name.column.sql
--                                        ^^^^^^ storage.type.cql
--                                              ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                               ^^^^ meta.generic.cql storage.type.cql
--                                                   ^ meta.generic.cql meta.generic.cql punctuation.definition.generic.begin.cql
--                                                    ^^^^ meta.generic.cql meta.generic.cql storage.type.sql
--                                                        ^ meta.generic.cql meta.generic.cql punctuation.definition.generic.end.cql
--                                                         ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.terminator.statement.sql

-- CREATE TYPE <udt name> ( <identifier>
CREATE TYPE ty (a);
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.type - meta.group
--^^^^^ meta.statement.create.sql - meta.type - meta.group
--     ^^^^^^^^ meta.statement.create.sql meta.type.sql - meta.group
--             ^^^ meta.statement.create.sql meta.type.sql meta.group.sql
--                ^ - meta.statement - meta.type - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^^ entity.name.type.sql
--             ^ punctuation.section.group.begin.sql
--              ^ entity.name.column.sql
--               ^ punctuation.section.group.end.sql
--                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE USER statements
-- ----------------------------------------------------------------------------

-- CREATE USER <role name>
CREATE USER u;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^ meta.statement.create.sql meta.role.sql
--           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--           ^ punctuation.terminator.statement.sql

-- CREATE USER IF NOT EXISTS <role name> WITH PASSWORD <string> SUPERUSER
CREATE USER IF NOT EXISTS u WITH PASSWORD 'x' SUPERUSER;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role - meta.string
--^^^^^ meta.statement.create.sql - meta.role - meta.string
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.string
--                                        ^^^ meta.statement.create.sql meta.role.sql meta.string.sql
--                                           ^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.string
--                                                     ^ - meta.statement - meta.role
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ support.function.sql
--                        ^ entity.name.role.sql
--                          ^^^^ keyword.other.sql
--                               ^^^^^^^^ variable.parameter.sql
--                                        ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                         ^ string.quoted.single.sql
--                                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^^^^^^^^^ storage.modifier.cql
--                                                     ^ punctuation.terminator.statement.sql

-- CREATE USER <role name> WITH HASHED PASSWORD <string> NOSUPERUSER
CREATE USER u WITH HASHED
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^ storage.modifier.cql
  PASSWORD 'p'
-- <- meta.statement.create.sql meta.role.sql - meta.string
--^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.string
--         ^^^ meta.statement.create.sql meta.role.sql meta.string.sql
--^^^^^^^^ variable.parameter.sql
--         ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^ string.quoted.single.sql
--           ^ string.quoted.single.sql punctuation.definition.string.end.sql
  NOSUPERUSER;
-- <- meta.statement.create.sql meta.role.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--           ^ - meta.statement
--^^^^^^^^^^^ storage.modifier.cql
--           ^ punctuation.terminator.statement.sql

-- CREATE USER <role name> WITH PASSWORD
CREATE USER u WITH PASSWORD;
-- <- meta.statement.create.sql keyword.other.verb.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                         ^ - meta.statement - meta.role
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.noun.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^^^ variable.parameter.sql
--                         ^ punctuation.terminator.statement.sql

-- CREATE USER <role name> WITH GENERATED PASSWORD SUPERUSER
CREATE USER u WITH GENERATED PASSWORD SUPERUSER;
-- <- meta.statement.create.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                             ^ - meta.statement - meta.role
--                 ^^^^^^^^^ storage.modifier.cql
--                           ^^^^^^^^ storage.modifier.cql
--                                    ^^^^^^^^^ storage.modifier.cql
--                                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DELETE statements
-- ----------------------------------------------------------------------------

-- DELETE FROM <table name> WHERE <where clause>
DELETE FROM t WHERE a = 1;
-- <- meta.statement.delete.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                       ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^^^^^ keyword.other.sql
--                  ^ variable.name.column.sql
--                    ^ keyword.operator.comparison.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- DELETE <simple selection> , <simple selection> FROM <table name>
--   USING TIMESTAMP <integer> WHERE <where clause> IF EXISTS
DELETE b, m['k'] FROM t USING TIMESTAMP 123 WHERE a = 1 IF EXISTS;
-- <- meta.statement.delete.sql keyword.other.verb.sql - meta.brackets - meta.string
--^^^^^^^^^ meta.statement.delete.sql - meta.brackets - meta.string
--         ^ meta.statement.delete.sql meta.brackets.cql - meta.string
--          ^^^ meta.statement.delete.sql meta.brackets.cql meta.string.sql
--             ^ meta.statement.delete.sql meta.brackets.cql - meta.string
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql - meta.brackets - meta.string
--                                                               ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--      ^ punctuation.separator.sequence.sql
--        ^ variable.name.column.sql
--         ^ punctuation.section.brackets.begin.sql
--          ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--           ^ string.quoted.single.sql
--            ^ string.quoted.single.sql punctuation.definition.string.end.sql
--             ^ punctuation.section.brackets.end.sql
--               ^^^^ keyword.other.sql
--                    ^ variable.name.table.sql
--                      ^^^^^ keyword.other.sql
--                            ^^^^^^^^^ variable.parameter.sql
--                                      ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^^^ keyword.other.sql
--                                                ^ variable.name.column.sql
--                                                  ^ keyword.operator.comparison.sql
--                                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^^ keyword.control.conditional.if.sql
--                                                         ^^^^^^ support.function.sql
--                                                               ^ punctuation.terminator.statement.sql

-- DELETE <selection> <reserved word> FROM <table name> WHERE ... (a reserved word stays a keyword)
DELETE a INTO FROM t WHERE k = 1;
-- <- meta.statement.delete.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                              ^ - meta.statement
--       ^^^^ keyword.other.sql - variable.name.column

-- DELETE FROM <table name> WHERE <where clause> IF <condition> AND <condition>
DELETE FROM t WHERE a = 1 IF b = 2 AND c > 3;
-- <- meta.statement.delete.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                          ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^^^^^ keyword.other.sql
--                  ^ variable.name.column.sql
--                    ^ keyword.operator.comparison.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^^ keyword.control.conditional.if.sql
--                           ^ variable.name.column.sql
--                             ^ keyword.operator.comparison.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^ variable.name.column.sql
--                                       ^ keyword.operator.comparison.sql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.terminator.statement.sql

-- DELETE FROM <table name> WHERE <where clause>
DELETE
-- <- meta.statement.delete.sql keyword.other.verb.sql
--^^^^ meta.statement.delete.sql
--^^^^ keyword.other.verb.sql
FROM t WHERE a = 1;
-- <- meta.statement.delete.sql keyword.other.sql
--^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                ^ - meta.statement
--^^ keyword.other.sql
--   ^ variable.name.table.sql
--     ^^^^^ keyword.other.sql
--           ^ variable.name.column.sql
--             ^ keyword.operator.comparison.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.terminator.statement.sql

-- DELETE <simple selection> (FROM missing, ends at the terminator)
DELETE c;
-- <- meta.statement.delete.sql keyword.other.verb.sql
--^^^^^^ meta.statement.delete.sql
--      ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--      ^ punctuation.terminator.statement.sql

-- DELETE <simple selection> (FROM missing, ends at the next statement)
DELETE c
-- <- meta.statement.delete.sql keyword.other.verb.sql
--^^^^^^ meta.statement.delete.sql
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
SELECT a FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.delete
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.delete
--             ^ - meta.statement
--^^^^ keyword.other.verb.sql
--             ^ punctuation.terminator.statement.sql

-- DELETE <quoted column name> FROM <table name> WHERE <where clause>
DELETE "Col" FROM t WHERE k = 1;
-- <- meta.statement.delete.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                             ^ - meta.statement
--     ^ variable.name.column.sql punctuation.definition.identifier.begin.sql
--      ^^^ variable.name.column.sql
--         ^ variable.name.column.sql punctuation.definition.identifier.end.sql
--           ^^^^ keyword.other.sql
--                ^ variable.name.table.sql

-- DELETE <reserved word> ... (invalid: PRIMARY ends the statement)
DELETE PRIMARY KEY (b);
-- <- meta.statement.delete.sql - meta.group
--^^^^^^^^^^^^^^^^^ meta.statement.delete.sql - meta.group
--                 ^^^ meta.statement.delete.sql meta.group.sql
--                    ^ - meta.statement - meta.group
--     ^^^^^^^ keyword.other.sql
--             ^^^ - support.function

-- ----------------------------------------------------------------------------
-- DESCRIBE statements
-- ----------------------------------------------------------------------------

-- DESCRIBE KEYSPACE <keyspace name>
DESCRIBE KEYSPACE ks;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                  ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^^^ keyword.other.noun.sql
--                ^^ variable.name.database.sql
--                  ^ punctuation.terminator.statement.sql

-- DESC ONLY KEYSPACE <keyspace name> WITH INTERNALS
DESC ONLY KEYSPACE "Ks" WITH INTERNALS;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                    ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^ storage.modifier.cql
--        ^^^^^^^^ keyword.other.noun.sql
--                 ^ variable.name.database.sql punctuation.definition.identifier.begin.sql
--                  ^^ variable.name.database.sql
--                    ^ variable.name.database.sql punctuation.definition.identifier.end.sql
--                      ^^^^ keyword.other.sql
--                           ^^^^^^^^^ storage.modifier.cql
--                                    ^ punctuation.terminator.statement.sql

-- DESCRIBE KEYSPACE WITH INTERNALS
DESCRIBE KEYSPACE WITH INTERNALS;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                              ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^^^ keyword.other.noun.sql
--                ^^^^ keyword.other.sql
--                     ^^^^^^^^^ storage.modifier.cql
--                              ^ punctuation.terminator.statement.sql

-- DESCRIBE [ FULL ] SCHEMA | DESCRIBE CLUSTER | DESCRIBE KEYSPACES
DESCRIBE SCHEMA; DESCRIBE FULL SCHEMA; DESCRIBE CLUSTER; DESCRIBE KEYSPACES;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.describe.sql
--             ^^ - meta.statement
--               ^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                   ^^ - meta.statement
--                                     ^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                                     ^^ - meta.statement
--                                                       ^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                                                         ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^ keyword.other.noun.sql
--             ^ punctuation.terminator.statement.sql
--               ^^^^^^^^ keyword.other.verb.sql
--                        ^^^^ storage.modifier.cql
--                             ^^^^^^ keyword.other.noun.sql
--                                   ^ punctuation.terminator.statement.sql
--                                     ^^^^^^^^ keyword.other.verb.sql
--                                              ^^^^^^^ keyword.other.noun.sql
--                                                     ^ punctuation.terminator.statement.sql
--                                                       ^^^^^^^^ keyword.other.verb.sql
--                                                                ^^^^^^^^^ keyword.other.noun.sql
--                                                                         ^ punctuation.terminator.statement.sql

-- DESCRIBE TABLES | DESCRIBE TYPES | DESCRIBE FUNCTIONS | DESCRIBE AGGREGATES
DESCRIBE TABLES; DESCRIBE TYPES; DESCRIBE FUNCTIONS; DESCRIBE AGGREGATES;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.describe.sql
--             ^^ - meta.statement
--               ^^^^^^^^^^^^^^ meta.statement.describe.sql
--                             ^^ - meta.statement
--                               ^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                                 ^^ - meta.statement
--                                                   ^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                                                      ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^ keyword.other.noun.sql
--             ^ punctuation.terminator.statement.sql
--               ^^^^^^^^ keyword.other.verb.sql
--                        ^^^^^ keyword.other.noun.sql
--                             ^ punctuation.terminator.statement.sql
--                               ^^^^^^^^ keyword.other.verb.sql
--                                        ^^^^^^^^^ keyword.other.noun.sql
--                                                 ^ punctuation.terminator.statement.sql
--                                                   ^^^^^^^^ keyword.other.verb.sql
--                                                            ^^^^^^^^^^ keyword.other.noun.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- DESCRIBE { TABLE | COLUMNFAMILY } <table name> | DESCRIBE INDEX <index name>
DESCRIBE TABLE ks.t; DESCRIBE COLUMNFAMILY t; DESCRIBE INDEX i;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                 ^^ - meta.statement
--                   ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                          ^^ - meta.statement
--                                            ^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                                            ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^ keyword.other.noun.sql
--             ^^ variable.name.database.sql
--               ^ punctuation.accessor.dot.sql
--                ^ variable.name.table.sql
--                 ^ punctuation.terminator.statement.sql
--                   ^^^^^^^^ keyword.other.verb.sql
--                            ^^^^^^^^^^^^ keyword.other.noun.sql
--                                         ^ variable.name.table.sql
--                                          ^ punctuation.terminator.statement.sql
--                                            ^^^^^^^^ keyword.other.verb.sql
--                                                     ^^^^^ keyword.other.noun.sql
--                                                           ^ variable.name.index.sql
--                                                            ^ punctuation.terminator.statement.sql

-- DESCRIBE MATERIALIZED VIEW <view name> | DESCRIBE TYPE <type name>
DESCRIBE MATERIALIZED VIEW ks.v; DESCRIBE TYPE ks.ty;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                             ^^ - meta.statement
--                               ^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                                  ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^^^^^^^ keyword.other.noun.sql
--                    ^^^^ keyword.other.noun.sql
--                         ^^ variable.name.database.sql
--                           ^ punctuation.accessor.dot.sql
--                            ^ variable.name.other.sql
--                             ^ punctuation.terminator.statement.sql
--                               ^^^^^^^^ keyword.other.verb.sql
--                                        ^^^^ keyword.other.noun.sql
--                                             ^^ variable.name.database.sql
--                                               ^ punctuation.accessor.dot.sql
--                                                ^^ variable.name.other.sql
--                                                  ^ punctuation.terminator.statement.sql

-- DESCRIBE FUNCTION <function name> | DESCRIBE AGGREGATE <aggregate name>
DESCRIBE FUNCTION ks.f; DESCRIBE AGGREGATE a;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                    ^^ - meta.statement
--                      ^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                                          ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^^^ keyword.other.noun.sql
--                ^^ variable.name.database.sql
--                  ^ punctuation.accessor.dot.sql
--                   ^ variable.name.procedure.sql
--                    ^ punctuation.terminator.statement.sql
--                      ^^^^^^^^ keyword.other.verb.sql
--                               ^^^^^^^^^ keyword.other.noun.sql
--                                         ^ variable.name.procedure.sql
--                                          ^ punctuation.terminator.statement.sql

-- DESCRIBE <name>
DESCRIBE ks.t WITH INTERNALS;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                          ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^ variable.name.database.sql
--         ^ punctuation.accessor.dot.sql
--          ^ variable.name.other.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^^^^ storage.modifier.cql
--                          ^ punctuation.terminator.statement.sql

-- DESCRIBE <described object> split over lines
DESCRIBE
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^ meta.statement.describe.sql
--^^^^^^ keyword.other.verb.sql
    MATERIALIZED
-- <- meta.statement.describe.sql
--^^^^^^^^^^^^^^ meta.statement.describe.sql
--  ^^^^^^^^^^^^ keyword.other.noun.sql
    VIEW ks.v
-- <- meta.statement.describe.sql
--^^^^^^^^^^^ meta.statement.describe.sql
--  ^^^^ keyword.other.noun.sql
--       ^^ variable.name.database.sql
--         ^ punctuation.accessor.dot.sql
--          ^ variable.name.other.sql
    WITH
-- <- meta.statement.describe.sql
--^^^^^^ meta.statement.describe.sql
--  ^^^^ keyword.other.sql
    INTERNALS;
-- <- meta.statement.describe.sql
--^^^^^^^^^^^ meta.statement.describe.sql
--           ^ - meta.statement
--  ^^^^^^^^^ storage.modifier.cql
--           ^ punctuation.terminator.statement.sql

-- DESCRIBE MATERIALIZED (incomplete)
DESCRIBE MATERIALIZED;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                   ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^^^^^^^ keyword.other.noun.sql
--                   ^ punctuation.terminator.statement.sql

-- DESCRIBE <name> WITH (incomplete)
DESCRIBE t WITH;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.describe.sql
--             ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^ variable.name.other.sql
--         ^^^^ keyword.other.sql
--             ^ punctuation.terminator.statement.sql

-- DESCRIBE (incomplete)
DESCRIBE;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^ meta.statement.describe.sql
--      ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--      ^ punctuation.terminator.statement.sql

-- <select statement> <describe statement> (unterminated)
SELECT * FROM t DESCRIBE TABLES;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.statement.describe
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.describe
--              ^^^^^^^^^^^^^^^ meta.statement.describe.sql - meta.statement.select
--                             ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^^^^ keyword.other.verb.sql
--                       ^^^^^^ keyword.other.noun.sql
--                             ^ punctuation.terminator.statement.sql

-- <describe statement> <list statement> (unterminated)
DESCRIBE KEYSPACES LIST ROLES;
-- <- meta.statement.describe.sql keyword.other.verb.sql - meta.statement.list
--^^^^^^^^^^^^^^^^^ meta.statement.describe.sql - meta.statement.list
--                 ^^^^^^^^^^ meta.statement.list.sql - meta.statement.describe
--                           ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^^^^^ keyword.other.noun.sql
--                 ^^^^ keyword.other.verb.sql
--                      ^^^^^ keyword.other.noun.sql
--                           ^ punctuation.terminator.statement.sql

-- <describe statement> /* comment */ ;
DESCRIBE t WITH INTERNALS/* c */;
-- <- meta.statement.describe.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                       ^^^^^^^^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^ variable.name.other.sql
--         ^^^^ keyword.other.sql
--              ^^^^^^^^^ storage.modifier.cql
--                       ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                          ^ comment.block.sql
--                            ^^ comment.block.sql punctuation.definition.comment.end.sql
--                              ^ punctuation.terminator.statement.sql

-- <ordering clause> <describe statement> (DESC ending an ordering clause is no statement)
a DESC, b DESC; DESCRIBE TABLES;
-- <- variable.name.column.sql - meta.statement
--^^^^^^^^^^^^^^ - meta.statement
--              ^^^^^^^^^^^^^^^ meta.statement.describe.sql
--                             ^ - meta.statement
--^^^^ keyword.other.sql - keyword.other.verb
--    ^ punctuation.separator.sequence.sql
--      ^ variable.name.column.sql
--        ^^^^ keyword.other.sql - keyword.other.verb
--            ^ punctuation.terminator.statement.sql
--              ^^^^^^^^ keyword.other.verb.sql
--                       ^^^^^^ keyword.other.noun.sql
--                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP AGGREGATE statements
-- ----------------------------------------------------------------------------

-- DROP AGGREGATE IF EXISTS <function name>
DROP AGGREGATE IF EXISTS ks.average;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                       ^^^^^^^^^^ meta.statement.drop.sql meta.function.identifier.sql
--                                 ^ - meta.statement - meta.function.identifier
--^^ keyword.other.verb.sql
--   ^^^^^^^^^ keyword.other.noun.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^^^^ support.function.sql
--                       ^^ variable.name.database.sql
--                         ^ punctuation.accessor.dot.sql
--                          ^^^^^^^ variable.name.procedure.sql
--                                 ^ punctuation.terminator.statement.sql

-- DROP AGGREGATE IF EXISTS <function name> ( <arguments signature> )
DROP AGGREGATE IF EXISTS ks.average (int);
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                       ^^^^^^^^^^ meta.statement.drop.sql meta.function.identifier.sql
--                                 ^ meta.statement.drop.sql meta.function.sql - meta.function.parameters - meta.group
--                                  ^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql
--                                       ^ - meta.statement - meta.function.parameters - meta.group
--^^ keyword.other.verb.sql
--   ^^^^^^^^^ keyword.other.noun.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^^^^ support.function.sql
--                       ^^ variable.name.database.sql
--                         ^ punctuation.accessor.dot.sql
--                          ^^^^^^^ variable.name.procedure.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^^ storage.type.sql
--                                      ^ punctuation.section.group.end.sql
--                                       ^ punctuation.terminator.statement.sql

-- DROP AGGREGATE
DROP AGGREGATE;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--            ^ - meta.statement - meta.function
--^^ keyword.other.verb.sql
--   ^^^^^^^^^ keyword.other.noun.sql
--            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP CAST statements
-- ----------------------------------------------------------------------------

-- DROP CAST ( <source data type> AS <target data type> ) (no Cassandra statement)
DROP CAST (int AS text);
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function-call
--^^^ meta.statement.drop.sql - meta.function-call
--   ^^^^^ meta.function-call.identifier.sql - meta.statement - meta.group - meta.cast
--        ^^^^^^^^^^^^^ meta.function-call.arguments.sql meta.group.sql - meta.statement
--                     ^ - meta.statement - meta.function-call - meta.group
--   ^^^^ - keyword.other

-- ----------------------------------------------------------------------------
-- DROP CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- DROP CHARACTER SET <character set name> (no Cassandra statement)
DROP CHARACTER SET x;
-- <- meta.statement.drop.sql
--^^^ meta.statement.drop.sql
--   ^^^^^^^^^^ - meta.statement - meta.character-set
--             ^^^^^ meta.statement.set.sql - meta.character-set
--                  ^ - meta.statement

-- ----------------------------------------------------------------------------
-- DROP COLLATION statements
-- ----------------------------------------------------------------------------

-- DROP COLLATION <collation name> (no Cassandra statement)
DROP COLLATION c;
-- <- meta.statement.drop.sql
--^^^ meta.statement.drop.sql
--   ^^^^^^^^^^^^ - meta.statement - meta.collation
--   ^^^^^^^^^ - keyword.other
--             ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- DROP DOMAIN statements
-- ----------------------------------------------------------------------------

-- DROP DOMAIN <domain name> (no Cassandra statement)
DROP DOMAIN d;
-- <- meta.statement.drop.sql
--^^^ meta.statement.drop.sql
--   ^^^^^^^^^ - meta.statement - meta.domain
--   ^^^^^^ - keyword.other

-- ----------------------------------------------------------------------------
-- DROP FUNCTION statements
-- ----------------------------------------------------------------------------

-- DROP FUNCTION <function name> ( <arguments signature> )
DROP FUNCTION f (int, text);
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--            ^ meta.statement.drop.sql meta.function.identifier.sql
--             ^ meta.statement.drop.sql meta.function.sql - meta.function.parameters - meta.group
--              ^^^^^^^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql
--                         ^ - meta.statement - meta.function.parameters - meta.group
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^ variable.name.procedure.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^ storage.type.sql
--                  ^ punctuation.separator.sequence.sql
--                    ^^^^ storage.type.sql
--                        ^ punctuation.section.group.end.sql
--                         ^ punctuation.terminator.statement.sql

-- DROP FUNCTION <function name> ( <data type> [ , ... ] )
DROP FUNCTION f(set<int>, map<text, frozen<set<text>>>, SET <int>);
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--            ^ meta.statement.drop.sql meta.function.identifier.sql - meta.function.parameters - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.function.identifier
--                                                                ^ - meta.statement - meta.function.parameters - meta.group
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^ variable.name.procedure.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^ storage.type.cql
--                 ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                  ^^^ meta.generic.cql storage.type.sql
--                     ^ meta.generic.cql punctuation.definition.generic.end.cql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^ storage.type.cql
--                           ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                            ^^^^ meta.generic.cql storage.type.sql
--                                ^ meta.generic.cql punctuation.separator.sequence.cql
--                                  ^^^^^^ meta.generic.cql storage.type.cql
--                                        ^ meta.generic.cql meta.generic.cql punctuation.definition.generic.begin.cql
--                                         ^^^ meta.generic.cql meta.generic.cql storage.type.cql
--                                            ^ meta.generic.cql meta.generic.cql meta.generic.cql punctuation.definition.generic.begin.cql
--                                             ^^^^ meta.generic.cql meta.generic.cql meta.generic.cql storage.type.sql
--                                                 ^ meta.generic.cql meta.generic.cql meta.generic.cql punctuation.definition.generic.end.cql
--                                                  ^ meta.generic.cql meta.generic.cql punctuation.definition.generic.end.cql
--                                                   ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^^^ storage.type.cql
--                                                          ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                                           ^^^ meta.generic.cql storage.type.sql
--                                                              ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                               ^ punctuation.section.group.end.sql
--                                                                ^ punctuation.terminator.statement.sql

-- DROP FUNCTION <function name> ( MAP < <data type> (unterminated, followed by a statement)
DROP FUNCTION f(map<text
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--            ^ meta.statement.drop.sql meta.function.identifier.sql - meta.function.parameters - meta.group
--             ^^^^^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.function.identifier
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^ variable.name.procedure.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^ storage.type.cql
--                 ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                  ^^^^ meta.generic.cql storage.type.sql
DROP INDEX i;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^ meta.statement.drop.sql meta.index.sql
--          ^ - meta.statement - meta.index
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--         ^ variable.name.index.sql
--          ^ punctuation.terminator.statement.sql

-- DROP FUNCTION <function name> ( MAP < <data type> , (unterminated)
DROP FUNCTION f(map<text,;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--            ^ meta.statement.drop.sql meta.function.identifier.sql - meta.function.parameters - meta.group
--             ^^^^^^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.function.identifier
--                       ^ - meta.statement - meta.function.parameters - meta.group
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^ variable.name.procedure.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^ storage.type.cql
--                 ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                  ^^^^ meta.generic.cql storage.type.sql
--                      ^ meta.generic.cql punctuation.separator.sequence.cql
--                       ^ punctuation.terminator.statement.sql

-- DROP FUNCTION <function name> ( SET < (unterminated)
DROP FUNCTION f(set<;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--            ^ meta.statement.drop.sql meta.function.identifier.sql - meta.function.parameters - meta.group
--             ^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql - meta.function.identifier
--                  ^ - meta.statement - meta.function.parameters - meta.group
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^ variable.name.procedure.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^ storage.type.cql
--                 ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                  ^ punctuation.terminator.statement.sql

-- DROP FUNCTION <function name> ( <arguments signature> )
DROP FUNCTION f
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--            ^ meta.statement.drop.sql meta.function.identifier.sql
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^ variable.name.procedure.sql
  (int);
-- <- meta.statement.drop.sql - meta.function - meta.group
--^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql
--     ^ - meta.statement - meta.function.parameters - meta.group
--^ punctuation.section.group.begin.sql
-- ^^^ storage.type.sql
--    ^ punctuation.section.group.end.sql
--     ^ punctuation.terminator.statement.sql

-- DROP FUNCTION IF EXISTS
DROP FUNCTION IF EXISTS;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                     ^ - meta.statement - meta.function
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ support.function.sql
--                     ^ punctuation.terminator.statement.sql

-- DROP FUNCTION IF EXISTS <function name> ( <arguments signature> )
DROP FUNCTION IF EXISTS ks.f (int);
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.identifier
--                      ^^^^ meta.statement.drop.sql meta.function.identifier.sql
--                          ^ meta.statement.drop.sql meta.function.sql - meta.function.identifier - meta.function.parameters - meta.group
--                           ^^^^^ meta.statement.drop.sql meta.function.parameters.sql meta.group.sql
--                                ^ - meta.statement - meta.function.parameters - meta.group
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ support.function.sql
--                      ^^ variable.name.database.sql
--                        ^ punctuation.accessor.dot.sql
--                         ^ variable.name.procedure.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^ storage.type.sql
--                               ^ punctuation.section.group.end.sql
--                                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP IDENTITY statements
-- ----------------------------------------------------------------------------

-- DROP IDENTITY <identity>
DROP IDENTITY 'spiffe://a';
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.identity
--^^^ meta.statement.drop.sql - meta.identity
--   ^^^^^^^^^ meta.statement.drop.sql meta.identity.sql - meta.string
--            ^^^^^^^^^^^^ meta.statement.drop.sql meta.identity.sql meta.string.sql
--                        ^ - meta.statement - meta.identity - meta.string
--   ^^^^^^^^ keyword.other.noun.sql
--                        ^ punctuation.terminator.statement.sql

-- DROP IDENTITY IF EXISTS <identity>
DROP IDENTITY IF EXISTS i;
-- <- meta.statement.drop.sql - meta.identity
--^^^ meta.statement.drop.sql - meta.identity
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.identity.sql
--                       ^ - meta.statement - meta.identity
--            ^^ keyword.control.conditional.if.sql
--                      ^ variable.name.other.sql

-- DROP IDENTITY
DROP IDENTITY;
-- <- meta.statement.drop.sql - meta.identity
--^^^ meta.statement.drop.sql - meta.identity
--   ^^^^^^^^ meta.statement.drop.sql meta.identity.sql
--           ^ - meta.statement - meta.identity
--   ^^^^^^^^ keyword.other.noun.sql
--           ^ punctuation.terminator.statement.sql

-- DROP IDENTITY <identity> (space before the terminator)
DROP IDENTITY 'a' ;
-- <- meta.statement.drop.sql - meta.identity
--^^^ meta.statement.drop.sql - meta.identity
--   ^^^^^^^^^ meta.statement.drop.sql meta.identity.sql - meta.string - meta.statement.add
--            ^^^ meta.statement.drop.sql meta.identity.sql meta.string.sql - meta.statement.add
--               ^ meta.statement.drop.sql meta.identity.sql - meta.string
--                ^ - meta.statement - meta.identity

-- ----------------------------------------------------------------------------
-- DROP INDEX statements
-- ----------------------------------------------------------------------------

-- DROP INDEX IF EXISTS <index name>
DROP INDEX IF EXISTS ks.i;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                       ^ - meta.statement - meta.index
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ support.function.sql
--                   ^^ variable.name.database.sql
--                     ^ punctuation.accessor.dot.sql
--                      ^ variable.name.index.sql
--                       ^ punctuation.terminator.statement.sql

-- DROP INDEX
DROP INDEX;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^ meta.statement.drop.sql meta.index.sql
--        ^ - meta.statement - meta.index
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP KEYSPACE statements
-- ----------------------------------------------------------------------------

-- DROP KEYSPACE <keyspace name>
DROP KEYSPACE k;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.schema
--^^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--             ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^ variable.name.database.sql
--             ^ punctuation.terminator.statement.sql

-- DROP KEYSPACE IF EXISTS <keyspace name>
DROP KEYSPACE IF EXISTS k;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.schema
--^^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--                       ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ support.function.sql
--                      ^ variable.name.database.sql
--                       ^ punctuation.terminator.statement.sql

-- DROP KEYSPACE
DROP KEYSPACE;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.schema
--^^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--           ^ - meta.statement - meta.schema
--^^ keyword.other.verb.sql
--   ^^^^^^^^ keyword.other.noun.sql
--           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP MATERIALIZED VIEW statements
-- ----------------------------------------------------------------------------

-- DROP MATERIALIZED VIEW IF EXISTS <view name>
DROP MATERIALIZED VIEW IF EXISTS mv;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--                                 ^ - meta.statement - meta.view
--^^ keyword.other.verb.sql
--   ^^^^^^^^^^^^ keyword.other.noun.sql
--                ^^^^ keyword.other.noun.sql
--                     ^^ keyword.control.conditional.if.sql
--                        ^^^^^^ support.function.sql
--                               ^^ variable.name.other.sql
--                                 ^ punctuation.terminator.statement.sql

-- DROP MATERIALIZED VIEW IF EXISTS <view name>
DROP
    MATERIALIZED
-- <- meta.statement.drop.sql - meta.view
--^^ meta.statement.drop.sql - meta.view
--  ^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--  ^^^^^^^^^^^^ keyword.other.noun.sql
    VIEW
-- <- meta.statement.drop.sql meta.view.sql
--^^^^^^^ meta.statement.drop.sql meta.view.sql
--  ^^^^ keyword.other.noun.sql
    IF
-- <- meta.statement.drop.sql meta.view.sql
--^^^^^ meta.statement.drop.sql meta.view.sql
--  ^^ keyword.control.conditional.if.sql
    EXISTS
-- <- meta.statement.drop.sql meta.view.sql
--^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--  ^^^^^^ support.function.sql
    foo;
-- <- meta.statement.drop.sql meta.view.sql
--^^^^^ meta.statement.drop.sql meta.view.sql
--     ^ - meta.statement - meta.view
--  ^^^ variable.name.other.sql
--     ^ punctuation.terminator.statement.sql

-- DROP MATERIALIZED (incomplete)
DROP MATERIALIZED;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--               ^ - meta.statement - meta.view
--   ^^^^^^^^^^^^ keyword.other.noun.sql
--               ^ punctuation.terminator.statement.sql

-- DROP MATERIALIZED VIEW <name> (one word per line)
DROP
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.view
--^^ meta.statement.drop.sql - meta.view
MATERIALIZED
-- <- meta.statement.drop.sql meta.view.sql keyword.other.noun.sql
--^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
VIEW
-- <- meta.statement.drop.sql meta.view.sql keyword.other.noun.sql
--^^ meta.statement.drop.sql meta.view.sql
x;
-- <- meta.statement.drop.sql meta.view.sql

-- ----------------------------------------------------------------------------
-- DROP ORDERING statements
-- ----------------------------------------------------------------------------

-- DROP ORDERING FOR <user-defined type name> RESTRICT (ISO SQL only)
DROP ORDERING FOR t RESTRICT ;
-- <- meta.statement.drop.sql
--^^^ meta.statement.drop.sql
--   ^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement - meta.ordering

-- ----------------------------------------------------------------------------
-- DROP PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- DROP PROPERTY GRAPH <property graph name> (no Cassandra statement)
DROP PROPERTY GRAPH g;
-- <- meta.statement.drop.sql
--^^^ meta.statement.drop.sql
--   ^^^^^^^^^^^^^^^^^ - meta.statement - meta.graph
--            ^^^^^ - keyword.other
--                  ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- DROP ROLE statements
-- ----------------------------------------------------------------------------

-- DROP ROLE <role name>
DROP ROLE r;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^ meta.statement.drop.sql meta.role.sql
--         ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^ keyword.other.noun.sql
--        ^ variable.name.role.sql
--         ^ punctuation.terminator.statement.sql

-- DROP ROLE IF EXISTS <role name>
DROP ROLE IF EXISTS r;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--                   ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^ keyword.other.noun.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ support.function.sql
--                  ^ variable.name.role.sql
--                   ^ punctuation.terminator.statement.sql

-- DROP ROLE
DROP ROLE;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^ meta.statement.drop.sql meta.role.sql
--       ^ - meta.statement - meta.role
--^^ keyword.other.verb.sql
--   ^^^^ keyword.other.noun.sql
--       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP SEQUENCE statements
-- ----------------------------------------------------------------------------

-- DROP SEQUENCE <sequence name> (no Cassandra statement)
DROP SEQUENCE s;
-- <- meta.statement.drop.sql
--^^^ meta.statement.drop.sql
--   ^^^^^^^^^^^ - meta.statement - meta.sequence
--   ^^^^^^^^ - keyword.other

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

-- DROP TABLE <table name>
DROP TABLE t;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^ meta.statement.drop.sql meta.table.sql
--          ^ - meta.statement - meta.table
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--         ^ variable.name.table.sql
--          ^ punctuation.terminator.statement.sql

-- DROP TABLE IF EXISTS <table name>
DROP TABLE IF EXISTS userpermissions_by_userid;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                                            ^ - meta.statement
-- ^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--         ^^ keyword.control.conditional.if
--            ^^^^^^ support.function
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^ variable.name.table
--                                            ^ punctuation.terminator.statement

-- DROP TABLE
DROP TABLE;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^ meta.statement.drop.sql meta.table.sql
--        ^ - meta.statement - meta.table
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TRANSFORM statements
-- ----------------------------------------------------------------------------

-- DROP TRANSFORM ALL FOR <type name> (no Cassandra statement)
DROP TRANSFORM ALL FOR t;
-- <- meta.statement.drop.sql
--^^^ meta.statement.drop.sql
--   ^^^^^^^^^^^^^^^^^^^^ - meta.statement - meta.transform
--   ^^^^^^^^^ - keyword.other
--                     ^ - entity.name - variable.name.other

-- ----------------------------------------------------------------------------
-- DROP TRANSLATION statements
-- ----------------------------------------------------------------------------

-- DROP TRANSLATION <transliteration name> (no Cassandra statement)
DROP TRANSLATION x;
-- <- meta.statement.drop.sql
--^^^ meta.statement.drop.sql
--   ^^^^^^^^^^^^^^ - meta.statement
--   ^^^^^^^^^^^ - keyword.other
--               ^ - variable.name.other - entity.name

-- ----------------------------------------------------------------------------
-- DROP TRIGGER statements
-- ----------------------------------------------------------------------------

-- DROP TRIGGER IF EXISTS <trigger name> ON <table name>
DROP TRIGGER IF EXISTS tr ON t;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                            ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ support.function.sql
--                     ^^ variable.name.other.sql
--                        ^^ keyword.other.sql
--                           ^ variable.name.table.sql
--                            ^ punctuation.terminator.statement.sql

-- DROP TRIGGER <trigger name> ON <keyspace name> . <table name>
DROP TRIGGER tr ON ks.t;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                     ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^^^ keyword.other.noun.sql
--           ^^ variable.name.other.sql
--              ^^ keyword.other.sql
--                 ^^ variable.name.database.sql
--                   ^ punctuation.accessor.dot.sql
--                    ^ variable.name.table.sql
--                     ^ punctuation.terminator.statement.sql

-- DROP TRIGGER IF EXISTS <trigger name> ON <table name> (split over lines)
DROP TRIGGER IF EXISTS tr
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--^^ keyword.other.verb.sql
--   ^^^^^^^ keyword.other.noun.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ support.function.sql
--                     ^^ variable.name.other.sql
    ON t;
-- <- meta.statement.drop.sql meta.trigger.sql
--^^^^^^ meta.statement.drop.sql meta.trigger.sql
--      ^ - meta.statement - meta.trigger
--  ^^ keyword.other.sql
--     ^ variable.name.table.sql
--      ^ punctuation.terminator.statement.sql

-- DROP TRIGGER <trigger name> ON
DROP TRIGGER x ON;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--               ^ - meta.statement - meta.trigger
--^^ keyword.other.verb.sql
--   ^^^^^^^ keyword.other.noun.sql
--           ^ variable.name.other.sql
--             ^^ keyword.other.sql
--               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TYPE statements
-- ----------------------------------------------------------------------------

-- DROP TYPE <udt name>
DROP TYPE ty;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^ meta.statement.drop.sql meta.type.sql
--          ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^ keyword.other.noun.sql
--        ^^ variable.name.other.sql
--          ^ punctuation.terminator.statement.sql

-- DROP TYPE IF EXISTS <udt name>
DROP TYPE IF EXISTS ks.ty;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.type.sql
--                       ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^ keyword.other.noun.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ support.function.sql
--                  ^^ variable.name.database.sql
--                    ^ punctuation.accessor.dot.sql
--                     ^^ variable.name.other.sql
--                       ^ punctuation.terminator.statement.sql

-- DROP TYPE
DROP TYPE;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^ meta.statement.drop.sql meta.type.sql
--       ^ - meta.statement - meta.type
--^^ keyword.other.verb.sql
--   ^^^^ keyword.other.noun.sql
--       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP USER statements
-- ----------------------------------------------------------------------------

-- DROP USER <role name>
DROP USER iffy ;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--             ^ - meta.statement
--   ^^^^ keyword.other.noun.sql
--        ^^^^ variable.name.role.sql
--             ^ punctuation.terminator.statement.sql

-- DROP USER IF EXISTS <role name>
DROP USER IF EXISTS iffy ;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--                       ^ - meta.statement
--   ^^^^ keyword.other.noun.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ support.function.sql
--                  ^^^^ variable.name.role.sql
--                       ^ punctuation.terminator.statement.sql

-- DROP USER
DROP USER;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^ meta.statement.drop.sql meta.role.sql
--       ^ - meta.statement - meta.role
--^^ keyword.other.verb.sql
--   ^^^^ keyword.other.noun.sql
--       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- FREE statements
-- ----------------------------------------------------------------------------

-- FREE LOCATOR <locator reference> (ISO SQL only)
FREE LOCATOR a ;
-- <- - keyword.other.verb - meta.statement.free

-- ----------------------------------------------------------------------------
-- GET statements
-- ----------------------------------------------------------------------------

-- GET DIAGNOSTICS <target> = <item> (ISO SQL, MySQL, PL/pgSQL)
GET DIAGNOSTICS n = ROW_COUNT ;
-- <- - keyword.other.verb - meta.statement.get

-- ----------------------------------------------------------------------------
-- GRANT statements
-- ----------------------------------------------------------------------------

-- GRANT <role name> TO <role name>
GRANT r1 TO r2;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^ meta.statement.grant.sql
--            ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^ variable.name.role.sql
--       ^^ keyword.other.sql
--          ^^ variable.name.role.sql
--            ^ punctuation.terminator.statement.sql

-- GRANT SELECT ON ALL KEYSPACES TO <role name>
GRANT SELECT ON ALL KEYSPACES TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^^ keyword.other.verb.sql
--           ^^ keyword.other.sql
--              ^^^ keyword.other.sql
--                  ^^^^^^^^^ keyword.other.noun.sql
--                            ^^ keyword.other.sql
--                               ^ variable.name.role.sql
--                                ^ punctuation.terminator.statement.sql

-- GRANT ALL PERMISSIONS ON KEYSPACE <keyspace name> TO <role name>
GRANT ALL PERMISSIONS ON KEYSPACE k TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                      ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^ keyword.other.sql
--        ^^^^^^^^^^^ keyword.other.sql
--                    ^^ keyword.other.sql
--                       ^^^^^^^^ keyword.other.noun.sql
--                                ^ variable.name.database.sql
--                                  ^^ keyword.other.sql
--                                     ^ variable.name.role.sql
--                                      ^ punctuation.terminator.statement.sql

-- GRANT MODIFY ON TABLE <table name> TO <role name>
GRANT MODIFY ON TABLE ks.t TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                             ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^^ keyword.other.sql
--           ^^ keyword.other.sql
--              ^^^^^ keyword.other.noun.sql
--                    ^^ variable.name.database.sql
--                      ^ punctuation.accessor.dot.sql
--                       ^ variable.name.table.sql
--                         ^^ keyword.other.sql
--                            ^ variable.name.role.sql
--                             ^ punctuation.terminator.statement.sql

-- GRANT UNMASK , SELECT_MASKED ON TABLE <table name> TO <role name>
GRANT UNMASK, SELECT_MASKED ON TABLE ks.t TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                            ^ - meta.statement
--    ^^^^^^ keyword.other.sql
--            ^^^^^^^^^^^^^ keyword.other.sql
--                             ^^^^^ keyword.other.noun.sql

-- GRANT CREATE ON ALL FUNCTIONS IN KEYSPACE <keyspace name> TO <role name>
GRANT CREATE ON ALL FUNCTIONS IN KEYSPACE k TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                              ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^^ keyword.other.verb.sql
--           ^^ keyword.other.sql
--              ^^^ keyword.other.sql
--                  ^^^^^^^^^ keyword.other.noun.sql
--                            ^^ keyword.other.sql
--                               ^^^^^^^^ keyword.other.noun.sql
--                                        ^ variable.name.database.sql
--                                          ^^ keyword.other.sql
--                                             ^ variable.name.role.sql
--                                              ^ punctuation.terminator.statement.sql

-- <resource> ::= ALL TABLES IN KEYSPACE <keyspace name> | TABLE <table name>
GRANT SELECT ON ALL TABLES IN KEYSPACE ks TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                            ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^^ keyword.other.verb.sql
--           ^^ keyword.other.sql
--              ^^^ keyword.other.sql
--                  ^^^^^^ keyword.other.noun.sql
--                         ^^ keyword.other.sql
--                            ^^^^^^^^ keyword.other.noun.sql
--                                     ^^ variable.name.database.sql
--                                        ^^ keyword.other.sql
--                                           ^ variable.name.role.sql
--                                            ^ punctuation.terminator.statement.sql

-- <list permissions statement> ::= LIST <permissions> ON ALL TABLES IN KEYSPACE <keyspace name> OF <role name>
LIST ALL PERMISSIONS ON ALL TABLES IN KEYSPACE ks OF r NORECURSIVE;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.list.sql
--                                                                ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^ keyword.other.sql
--       ^^^^^^^^^^^ keyword.other.sql
--                   ^^ keyword.other.sql
--                      ^^^ keyword.other.sql
--                          ^^^^^^ keyword.other.noun.sql
--                                 ^^ keyword.other.sql
--                                    ^^^^^^^^ keyword.other.noun.sql
--                                             ^^ variable.name.database.sql
--                                                ^^ keyword.other.sql
--                                                   ^ variable.name.role.sql
--                                                     ^^^^^^^^^^^ storage.modifier.cql
--                                                                ^ punctuation.terminator.statement.sql

-- GRANT EXECUTE ON FUNCTION <function name> ( <cql type> ) TO <role name>
GRANT EXECUTE ON FUNCTION ks.f(int) TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql - meta.function
--^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.function
--               ^^^^^^^^^ meta.statement.grant.sql meta.function.sql - meta.function.identifier
--                        ^^^^ meta.statement.grant.sql meta.function.identifier.sql - meta.group - meta.function.parameters
--                            ^^^^^ meta.statement.grant.sql meta.function.parameters.sql meta.group.sql - meta.function.identifier
--                                 ^^^^^ meta.statement.grant.sql - meta.group - meta.function
--                                      ^ - meta.statement
--    ^^^^^^^ keyword.other.verb.sql
--            ^^ keyword.other.sql
--               ^^^^^^^^ keyword.other.noun.sql
--                        ^^ variable.name.database.sql
--                          ^ punctuation.accessor.dot.sql
--                           ^ variable.name.procedure.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^^ storage.type.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^ keyword.other.sql
--                                     ^ variable.name.role.sql
--                                      ^ punctuation.terminator.statement.sql

-- GRANT EXECUTE ON FUNCTION <function name> ( <data type> [ , ... ] ) TO <role name>
GRANT EXECUTE ON FUNCTION f(int, set<int>) TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql - meta.function
--^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.function
--               ^^^^^^^^^ meta.statement.grant.sql meta.function.sql - meta.function.identifier
--                        ^ meta.statement.grant.sql meta.function.identifier.sql - meta.function.parameters - meta.group
--                         ^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.function.parameters.sql meta.group.sql - meta.function.identifier
--                                        ^^^^^ meta.statement.grant.sql - meta.function - meta.group
--                                             ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^^^ keyword.other.verb.sql
--            ^^ keyword.other.sql
--               ^^^^^^^^ keyword.other.noun.sql
--                        ^ variable.name.procedure.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^^ storage.type.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^ storage.type.cql
--                                  ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                   ^^^ meta.generic.cql storage.type.sql
--                                      ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                       ^ punctuation.section.group.end.sql
--                                         ^^ keyword.other.sql
--                                            ^ variable.name.role.sql
--                                             ^ punctuation.terminator.statement.sql

-- GRANT DESCRIBE ON ROLE <role name> TO <role name> (quoted names)
GRANT DESCRIBE ON ROLE 'r1' TO 'r2';
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                 ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^^^^ keyword.other.verb.sql
--             ^^ keyword.other.sql
--                ^^^^ keyword.other.noun.sql
--                     ^ variable.name.role.sql punctuation.definition.identifier.begin.sql
--                      ^^ variable.name.role.sql
--                        ^ variable.name.role.sql punctuation.definition.identifier.end.sql
--                          ^^ keyword.other.sql
--                             ^ variable.name.role.sql punctuation.definition.identifier.begin.sql
--                              ^^ variable.name.role.sql
--                                ^ variable.name.role.sql punctuation.definition.identifier.end.sql
--                                 ^ punctuation.terminator.statement.sql

-- GRANT ALL PERMISSIONS ON ALL KEYSPACES TO <role name>
GRANT ALL
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^ meta.statement.grant.sql
--^^^ keyword.other.verb.sql
--    ^^^ keyword.other.sql
  PERMISSIONS ON ALL
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--^^^^^^^^^^^ keyword.other.sql
--            ^^ keyword.other.sql
--               ^^^ keyword.other.sql
  KEYSPACES TO r;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^ meta.statement.grant.sql
--              ^ - meta.statement
--^^^^^^^^^ keyword.other.noun.sql
--          ^^ keyword.other.sql
--             ^ variable.name.role.sql
--              ^ punctuation.terminator.statement.sql

-- GRANT <permissions> ON <resource> TO <role name> (unterminated), DROP TABLE follows
GRANT SELECT ON t TO r
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
DROP TABLE t2;
-- <- meta.statement.drop.sql keyword.other.verb.sql - meta.table - meta.statement.grant
--^^^ meta.statement.drop.sql - meta.table - meta.statement.grant
--   ^^^^^^^^ meta.statement.drop.sql meta.table.sql - meta.statement.grant
--           ^ - meta.statement - meta.table

-- GRANT <role name> TO
GRANT r TO;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^ meta.statement.grant.sql
--        ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^ variable.name.role.sql
--      ^^ keyword.other.sql
--        ^ punctuation.terminator.statement.sql

-- GRANT <permission> ON
GRANT SELECT ON;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.grant.sql
--             ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^^ keyword.other.verb.sql
--           ^^ keyword.other.sql
--             ^ punctuation.terminator.statement.sql

-- GRANT <permission> PERMISSION , <permission> PERMISSIONS , <permission> ON
--   <resource> TO <role name>
GRANT SELECT PERMISSION, ALTER PERMISSIONS, DROP ON TABLE t TO r;
-- <- meta.statement.grant.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                              ^ - meta.statement
--^^^ keyword.other.verb.sql
--    ^^^^^^ keyword.other.verb.sql
--           ^^^^^^^^^^ keyword.other.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^ keyword.other.verb.sql
--                             ^^^^^^^^^^^ keyword.other.sql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^^^^ keyword.other.verb.sql
--                                               ^^ keyword.other.sql
--                                                  ^^^^^ keyword.other.noun.sql
--                                                        ^ variable.name.table.sql
--                                                          ^^ keyword.other.sql
--                                                             ^ variable.name.role.sql
--                                                              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

-- INSERT INTO <table name> ( <column name> [ , ... ] ) VALUES ( <bind marker> [ , ... ] )
insert into something_by_countrycode (someid, countrycode) values (:someid, :countrycode);
-- <- meta.statement.insert.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                                   ^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql
--                                                        ^^^^^^^^ meta.statement.insert.sql - meta.group
--                                                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql
--                                                                                       ^ - meta.statement - meta.group
-- ^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^ variable.name.table
--                                   ^ punctuation.section.group.begin
--                                    ^^^^^^ variable.name.column
--                                          ^ punctuation.separator.sequence
--                                            ^^^^^^^^^^^ variable.name.column
--                                                       ^ punctuation.section.group.end
--                                                         ^^^^^^ keyword.other.sql
--                                                                ^ punctuation.section.group.begin
--                                                                 ^^^^^^^ variable.parameter.sql
--                                                                        ^ punctuation.separator.sequence
--                                                                          ^ punctuation.definition.variable
--                                                                           ^^^^^^^^^^^ variable.parameter.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.terminator.statement

-- INSERT INTO <table name> ( <column name> [ , ... ] )
--   VALUES ( <uuid> , <boolean> , <map literal> )
INSERT INTO something_by_someid (someid, somebool, somemap)
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^^^^^^^^^^^^^^^^^^^ variable.name.table.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^^^ variable.name.column.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^^^^^^ variable.name.column.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^^^^ variable.name.column.sql
--                                                        ^ punctuation.section.group.end.sql
VALUES (
-- <- meta.statement.insert.sql keyword.other.sql - meta.group
--^^^^^ meta.statement.insert.sql - meta.group
--     ^ meta.statement.insert.sql meta.group.sql
--^^^^ keyword.other.sql
--     ^ punctuation.section.group.begin.sql
    583395ca-0845-4517-b0f7-97bb0ea86b53,
-- <- meta.statement.insert.sql meta.group.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid.cql
--                                      ^ punctuation.separator.sequence.sql
    false,
-- <- meta.statement.insert.sql meta.group.sql
--^^^^^^^^ meta.statement.insert.sql meta.group.sql
--  ^^^^^ constant.language.boolean.false.sql
--       ^ punctuation.separator.sequence.sql
    {77a969b4-378a-4fb0-b531-83404ee3c395:{id:22f7244c-c6d7-4bd7-aeac-a886c4242cd8,sometext:'text here',empty:{}}}
-- <- meta.statement.insert.sql meta.group.sql - meta.braces
--^^ meta.statement.insert.sql meta.group.sql - meta.braces
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.braces meta.braces
--                                        ^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql - meta.mapping.key
--                                         ^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql meta.mapping.key.cql
--                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql - meta.mapping.key
--                                                                                 ^^^^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql meta.mapping.key.cql
--                                                                                         ^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql - meta.string - meta.mapping.key
--                                                                                          ^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql meta.string.sql
--                                                                                                     ^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql - meta.string - meta.mapping.key
--                                                                                                      ^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql meta.mapping.key.cql
--                                                                                                           ^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql - meta.mapping.key
--                                                                                                            ^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql meta.braces.cql
--                                                                                                              ^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.braces.cql
--                                                                                                               ^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.braces meta.braces
--  ^ punctuation.section.braces.begin.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid
--                                       ^ punctuation.separator.key-value
--                                        ^ punctuation.section.braces.begin
--                                         ^^ string.unquoted
--                                           ^ punctuation.separator.key-value
--                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid
--                                                                                ^ punctuation.separator.sequence
--                                                                                 ^^^^^^^^ string.unquoted
--                                                                                         ^ punctuation.separator.key-value
--                                                                                          ^^^^^^^^^^^ string.quoted.single
--                                                                                                     ^ punctuation.separator.sequence
--                                                                                                      ^^^^^ string.unquoted
--                                                                                                           ^ punctuation.separator.key-value
--                                                                                                            ^ punctuation.section.braces.begin
--                                                                                                             ^^^ punctuation.section.braces.end
);
-- <- meta.statement.insert.sql meta.group.sql punctuation.section.group.end.sql

-- INSERT INTO <table name> ( <column name> [ , ... ] ) VALUES ( <uuid> , <set literal> )
INSERT INTO something_by_someid (someid, someset)
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                              ^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^^^^^^^^^^^^^^^^^^^ variable.name.table.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^^^ variable.name.column.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^^^^^ variable.name.column.sql
--                                              ^ punctuation.section.group.end.sql
VALUES (22f7244c-c6d7-4bd7-aeac-a886c4242cd8,{'item1','item2','item3'});
-- <- meta.statement.insert.sql keyword.other.sql - meta.group
--^^^^^ meta.statement.insert.sql - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql - meta.braces
--                                           ^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.string
--                                            ^^^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.string.sql
--                                                   ^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.string
--                                                    ^^^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.string.sql
--                                                           ^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.string
--                                                            ^^^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.string.sql
--                                                                   ^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.string
--                                                                    ^ meta.statement.insert.sql meta.group.sql - meta.braces
--                                                                     ^ - meta.statement - meta.group
--^^^^ keyword.other.sql
--     ^ punctuation.section.group.begin.sql
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid.cql
--                                          ^ punctuation.separator.sequence.sql
--                                           ^ punctuation.section.braces.begin
--                                            ^^^^^^^ string.quoted.single
--                                                   ^ punctuation.separator.sequence
--                                                    ^^^^^^^ string.quoted.single
--                                                           ^ punctuation.separator.sequence
--                                                            ^^^^^^^ string.quoted.single
--                                                                   ^ punctuation.section.braces.end
--                                                                    ^ punctuation.section.group.end
--                                                                     ^ punctuation.terminator.statement

-- INSERT INTO <table name> ( <column name> [ , ... ] ) VALUES ( <term> [ , ... ] ) USING TTL
INSERT INTO cycling.calendar (race_id, race_name, race_start_date, race_end_date)
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^^^^^^^ variable.name.database.sql
--                 ^ punctuation.accessor.dot.sql
--                  ^^^^^^^^ variable.name.table.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^^ variable.name.column.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^^^^^^^^^ variable.name.column.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^^^^^^^^^^^^^ variable.name.column.sql
--                                                               ^ punctuation.separator.sequence.sql
--                                                                 ^^^^^^^^^^^^^ variable.name.column.sql
--                                                                              ^ punctuation.section.group.end.sql
VALUES (200, 'placeholder', '2015-05-27', '2015-05-27')
-- <- meta.statement.insert.sql keyword.other.sql - meta.group - meta.string
--^^^^^ meta.statement.insert.sql - meta.group - meta.string
--     ^^^^^^ meta.statement.insert.sql meta.group.sql - meta.string
--           ^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql meta.string.sql
--                        ^^ meta.statement.insert.sql meta.group.sql - meta.string
--                          ^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql meta.string.sql
--                                      ^^ meta.statement.insert.sql meta.group.sql - meta.string
--                                        ^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql meta.string.sql
--                                                    ^ meta.statement.insert.sql meta.group.sql - meta.string
--^^^^ keyword.other.sql
--     ^ punctuation.section.group.begin.sql
--      ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^ punctuation.separator.sequence.sql
--           ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^^^^^^^^^^^ string.quoted.single.sql
--                       ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^^^^^^^ string.quoted.single.sql
--                                     ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                         ^^^^^^^^^^ string.quoted.single.sql
--                                                   ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ punctuation.section.group.end.sql
USING TTL;
-- <- meta.statement.insert.sql keyword.other.sql
--^^^^^^^ meta.statement.insert.sql
--       ^ - meta.statement
--^^^ keyword.other.sql
--    ^^^ variable.parameter.sql
--       ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> ( <column name> ) VALUES ( <term> ) USING TTL <integer>
INSERT INTO t (a) VALUES (1) USING TTL 86400;
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--            ^^^ meta.statement.insert.sql meta.group.sql
--               ^^^^^^^^ meta.statement.insert.sql - meta.group
--                       ^^^ meta.statement.insert.sql meta.group.sql
--                          ^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                                          ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^ punctuation.section.group.begin.sql
--             ^ variable.name.column.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^^ keyword.other.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.section.group.end.sql
--                           ^^^^^ keyword.other.sql
--                                 ^^^ variable.parameter.sql
--                                     ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> JSON <string>
INSERT INTO t JSON '{"a": 1}';
-- <- meta.statement.insert.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.string
--                 ^^^^^^^^^^ meta.statement.insert.sql meta.string.sql
--                           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^^^^ storage.modifier.cql
--                 ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^^^^^ string.quoted.single.sql
--                        ^^ string.quoted.single.sql
--                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> JSON <string> DEFAULT UNSET
INSERT INTO t JSON '{"a": 1}' DEFAULT UNSET;
-- <- meta.statement.insert.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.string
--                 ^^^^^^^^^^ meta.statement.insert.sql meta.string.sql
--                           ^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.string
--                                         ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^^^^ storage.modifier.cql
--                 ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^^^^^ string.quoted.single.sql
--                        ^^ string.quoted.single.sql
--                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^^^^^^^ keyword.other.sql
--                                    ^^^^^ constant.language.unset.cql
--                                         ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> JSON <string> DEFAULT NULL IF NOT EXISTS
INSERT INTO t JSON '{"a": 1}' DEFAULT
-- <- meta.statement.insert.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.string
--                 ^^^^^^^^^^ meta.statement.insert.sql meta.string.sql
--                           ^^^^^^^^ meta.statement.insert.sql - meta.string
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^^^^ storage.modifier.cql
--                 ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^^^^^ string.quoted.single.sql
--                        ^^ string.quoted.single.sql
--                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^^^^^^^ keyword.other.sql
  NULL IF NOT EXISTS;
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                  ^ - meta.statement
--^^^^ constant.language.null.sql
--     ^^ keyword.control.conditional.if.sql
--        ^^^ keyword.operator.logical.sql
--            ^^^^^^ support.function.sql
--                  ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> ( <column name> , ... ) VALUES ( <term> , ... ) IF NOT EXISTS
--   USING TTL <integer> AND TIMESTAMP <integer>
INSERT INTO t (a, b) VALUES (1, 2) IF NOT EXISTS USING TTL 86400 AND TIMESTAMP 123;
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--            ^^^^^^ meta.statement.insert.sql meta.group.sql
--                  ^^^^^^^^ meta.statement.insert.sql - meta.group
--                          ^^^^^^ meta.statement.insert.sql meta.group.sql
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                                                                                ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^ punctuation.section.group.begin.sql
--             ^ variable.name.column.sql
--              ^ punctuation.separator.sequence.sql
--                ^ variable.name.column.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^ keyword.other.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^ keyword.control.conditional.if.sql
--                                    ^^^ keyword.operator.logical.sql
--                                        ^^^^^^ support.function.sql
--                                               ^^^^^ keyword.other.sql
--                                                     ^^^ variable.parameter.sql
--                                                         ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                               ^^^ keyword.operator.logical.sql
--                                                                   ^^^^^^^^^ variable.parameter.sql
--                                                                             ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> ( <column name> ) VALUES ( <bind marker> ) USING TIMESTAMP <bind marker>
INSERT INTO t (a) VALUES (?) USING TIMESTAMP ?;
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--            ^^^ meta.statement.insert.sql meta.group.sql
--               ^^^^^^^^ meta.statement.insert.sql - meta.group
--                       ^^^ meta.statement.insert.sql meta.group.sql
--                          ^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^ punctuation.section.group.begin.sql
--             ^ variable.name.column.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^^ keyword.other.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ variable.parameter.sql
--                         ^ punctuation.section.group.end.sql
--                           ^^^^^ keyword.other.sql
--                                 ^^^^^^^^^ variable.parameter.sql
--                                           ^ variable.parameter.sql
--                                            ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> ( <column name> ) VALUES ( ( <collection type> ) <term> )
INSERT INTO t (a) VALUES ((map<text, int>) :m);
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--            ^^^ meta.statement.insert.sql meta.group.sql
--               ^^^^^^^^ meta.statement.insert.sql - meta.group
--                       ^ meta.statement.insert.sql meta.group.sql
--                        ^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.group.sql meta.group.sql
--                                        ^^^^ meta.statement.insert.sql meta.group.sql
--                                            ^ - meta.statement - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^ punctuation.section.group.begin.sql
--             ^ variable.name.column.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^^ keyword.other.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^ storage.type.cql
--                            ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                             ^^^^ meta.generic.cql storage.type.sql
--                                 ^ meta.generic.cql punctuation.separator.sequence.cql
--                                   ^^^ meta.generic.cql storage.type.sql
--                                      ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                       ^ punctuation.section.group.end.sql
--                                         ^ variable.parameter.sql punctuation.definition.variable.cql
--                                          ^ variable.parameter.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- INSERT INTO <table> ( <column> ) VALUES ( { <identifier> : <term> , <quoted identifier> : <term> } )
INSERT INTO t (u) VALUES ({name: 'x', "Age": 3});
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--            ^^^ meta.statement.insert.sql meta.group.sql
--               ^^^^^^^^ meta.statement.insert.sql - meta.group
--                       ^ meta.statement.insert.sql meta.group.sql - meta.braces - meta.mapping.key
--                        ^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.mapping.key
--                         ^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.mapping.key.cql
--                             ^^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.string - meta.mapping.key
--                               ^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.string.sql - meta.mapping.key
--                                  ^^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.string - meta.mapping.key
--                                    ^^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql meta.mapping.key.cql
--                                         ^^^^ meta.statement.insert.sql meta.group.sql meta.braces.cql - meta.mapping.key
--                                             ^ meta.statement.insert.sql meta.group.sql - meta.braces - meta.mapping.key
--                                              ^ - meta.statement - meta.group
--                         ^^^^ string.unquoted.cql
--                                    ^^^^^ - string
--                                    ^ punctuation.definition.identifier.begin.sql
--                                        ^ punctuation.definition.identifier.end.sql
--                                         ^ punctuation.separator.key-value

-- INSERT INTO <table name> ( <column name> [ , ... ] ) ... (reserved words are no column names)
INSERT INTO t (allow, b) VALUES (1, 2);
-- <- meta.statement.insert.sql - meta.group
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--            ^^^^^^^^^^ meta.statement.insert.sql meta.group.sql
--                      ^^^^^^^^ meta.statement.insert.sql - meta.group
--                              ^^^^^^ meta.statement.insert.sql meta.group.sql
--                                    ^ - meta.statement - meta.group
--             ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql

-- INSERT INTO <table name>
INSERT INTO t;
-- <- meta.statement.insert.sql keyword.other.verb.sql
--^^^^^^^^^^^ meta.statement.insert.sql
--           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--           ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> ( <column name> ) VALUES
INSERT INTO t (a) VALUES;
-- <- meta.statement.insert.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.group
--            ^^^ meta.statement.insert.sql meta.group.sql
--               ^^^^^^^ meta.statement.insert.sql - meta.group
--                      ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ keyword.other.sql
--          ^ variable.name.table.sql
--            ^ punctuation.section.group.begin.sql
--             ^ variable.name.column.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^^ keyword.other.sql
--                      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- LIST statements
-- ----------------------------------------------------------------------------

-- LIST ROLES
LIST ROLES;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^ meta.statement.list.sql
--        ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--        ^ punctuation.terminator.statement.sql

-- LIST ROLES OF <role name> NORECURSIVE
LIST ROLES OF r NORECURSIVE;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.list.sql
--                         ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--         ^^ keyword.other.sql
--            ^ variable.name.role.sql
--              ^^^^^^^^^^^ storage.modifier.cql
--                         ^ punctuation.terminator.statement.sql

-- LIST ROLES OF <role name> NORECURSIVE (quoted name)
LIST ROLES OF 'r' NORECURSIVE;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.list.sql
--                           ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--         ^^ keyword.other.sql
--            ^ variable.name.role.sql punctuation.definition.identifier.begin.sql
--             ^ variable.name.role.sql
--              ^ variable.name.role.sql punctuation.definition.identifier.end.sql
--                ^^^^^^^^^^^ storage.modifier.cql
--                           ^ punctuation.terminator.statement.sql

-- LIST USERS
LIST USERS;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^ meta.statement.list.sql
--        ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--        ^ punctuation.terminator.statement.sql

-- LIST ALL PERMISSIONS OF <role name>
LIST ALL PERMISSIONS OF r;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.list.sql
--                       ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^ keyword.other.sql
--       ^^^^^^^^^^^ keyword.other.sql
--                   ^^ keyword.other.sql
--                      ^ variable.name.role.sql
--                       ^ punctuation.terminator.statement.sql

-- LIST SELECT ON <resource> OF <role name> NORECURSIVE
LIST SELECT ON t OF r NORECURSIVE;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.list.sql
--                               ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^^ keyword.other.verb.sql
--          ^^ keyword.other.sql
--             ^ variable.name.table.sql
--               ^^ keyword.other.sql
--                  ^ variable.name.role.sql
--                    ^^^^^^^^^^^ storage.modifier.cql
--                               ^ punctuation.terminator.statement.sql

-- LIST ALL PERMISSIONS ON ROLE <role name> OF <role name> NORECURSIVE
LIST ALL PERMISSIONS ON ROLE r1 OF 'r2' NORECURSIVE;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.list.sql
--                                                 ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^ keyword.other.sql
--       ^^^^^^^^^^^ keyword.other.sql
--                   ^^ keyword.other.sql
--                      ^^^^ keyword.other.noun.sql
--                           ^^ variable.name.role.sql
--                              ^^ keyword.other.sql
--                                 ^ variable.name.role.sql punctuation.definition.identifier.begin.sql
--                                  ^^ variable.name.role.sql
--                                    ^ variable.name.role.sql punctuation.definition.identifier.end.sql
--                                      ^^^^^^^^^^^ storage.modifier.cql
--                                                 ^ punctuation.terminator.statement.sql

-- LIST ALL PERMISSIONS
LIST ALL
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^ meta.statement.list.sql
--^^ keyword.other.verb.sql
--   ^^^ keyword.other.sql
  PERMISSIONS;
-- <- meta.statement.list.sql
--^^^^^^^^^^^ meta.statement.list.sql
--           ^ - meta.statement
--^^^^^^^^^^^ keyword.other.sql
--           ^ punctuation.terminator.statement.sql

-- LIST ROLES OF
LIST ROLES OF;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^ meta.statement.list.sql
--           ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^^^ keyword.other.noun.sql
--         ^^ keyword.other.sql
--           ^ punctuation.terminator.statement.sql

-- LIST ALL PERMISSIONS OF
LIST ALL PERMISSIONS OF;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.list.sql
--                     ^ - meta.statement
--^^ keyword.other.verb.sql
--   ^^^ keyword.other.sql
--       ^^^^^^^^^^^ keyword.other.sql
--                   ^^ keyword.other.sql
--                     ^ punctuation.terminator.statement.sql

-- LIST SUPERUSERS
LIST SUPERUSERS;
-- <- meta.statement.list.sql keyword.other.verb.sql
--^^^^^^^^^^^^^ meta.statement.list.sql
--             ^ - meta.statement
--   ^^^^^^^^^^ keyword.other.noun.sql
--             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- Merge Conflict Markers
-- ----------------------------------------------------------------------------

-- conflict markers inside a <character string literal>
SELECT 'x
<<<<<<< HEAD
-- <- meta.statement.select.sql meta.string.sql string.quoted.single.sql meta.block.conflict.begin.diff punctuation.section.block.begin.diff
--^^^^^^^^^^^ meta.statement.select.sql meta.string.sql meta.block.conflict.begin.diff
--      ^^^^ entity.name.section.diff
a
||||||| base
-- <- meta.statement.select.sql meta.string.sql string.quoted.single.sql meta.block.conflict.separator.diff punctuation.section.block.diff
--^^^^^^^^^^^ meta.statement.select.sql meta.string.sql meta.block.conflict.separator.diff
--      ^^^^ entity.name.section.diff
b
=======
-- <- meta.statement.select.sql meta.string.sql string.quoted.single.sql meta.block.conflict.separator.diff punctuation.section.block.diff
--^^^^^^ meta.statement.select.sql meta.string.sql meta.block.conflict.separator.diff
c
>>>>>>> master
-- <- meta.statement.select.sql meta.string.sql string.quoted.single.sql meta.block.conflict.end.diff punctuation.section.block.end.diff
--^^^^^^^^^^^^^ meta.statement.select.sql meta.string.sql meta.block.conflict.end.diff
--      ^^^^^^ entity.name.section.diff
';
-- <- meta.statement.select.sql meta.string.sql

-- ----------------------------------------------------------------------------
-- PIPE statements
-- ----------------------------------------------------------------------------

-- PIPE ROW <PTF descriptor name> (ISO SQL only)
PIPE ROW d ;
-- <- - keyword.other.verb - meta.statement.pipe

-- ----------------------------------------------------------------------------
-- PREPARE statements
-- ----------------------------------------------------------------------------

-- PREPARE <name> FROM <statement> (ISO SQL, not CQL)
PREPARE s FROM 'x' ;
-- <- - meta.statement - meta.string - keyword.other.verb
--^^^^^^^^^^^^^ - meta.statement - meta.string
--             ^^^ meta.string.sql - meta.statement
--                ^^ - meta.statement - meta.string

-- ----------------------------------------------------------------------------
-- REVOKE statements
-- ----------------------------------------------------------------------------

-- REVOKE <role name> FROM <role name>
REVOKE r1 FROM r2;
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--               ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^ variable.name.role.sql
--        ^^^^ keyword.other.sql
--             ^^ variable.name.role.sql
--               ^ punctuation.terminator.statement.sql

-- REVOKE DESCRIBE ON ALL ROLES FROM <role name>
REVOKE DESCRIBE ON ALL ROLES FROM r;
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.verb.sql
--              ^^ keyword.other.sql
--                 ^^^ keyword.other.sql
--                     ^^^^^ keyword.other.noun.sql
--                           ^^^^ keyword.other.sql
--                                ^ variable.name.role.sql
--                                 ^ punctuation.terminator.statement.sql

-- REVOKE AUTHORIZE ON ROLE <role name> FROM <role name>
REVOKE AUTHORIZE ON ROLE r1 FROM r2;
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^ keyword.other.sql
--               ^^ keyword.other.sql
--                  ^^^^ keyword.other.noun.sql
--                       ^^ variable.name.role.sql
--                          ^^^^ keyword.other.sql
--                               ^^ variable.name.role.sql
--                                 ^ punctuation.terminator.statement.sql

-- REVOKE <role name> FROM <role name> (quoted names)
REVOKE 'r1' FROM 'r2';
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                   ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.role.sql punctuation.definition.identifier.begin.sql
--      ^^ variable.name.role.sql
--        ^ variable.name.role.sql punctuation.definition.identifier.end.sql
--          ^^^^ keyword.other.sql
--               ^ variable.name.role.sql punctuation.definition.identifier.begin.sql
--                ^^ variable.name.role.sql
--                  ^ variable.name.role.sql punctuation.definition.identifier.end.sql
--                   ^ punctuation.terminator.statement.sql

-- REVOKE EXECUTE ON ALL MBEANS FROM <role name>
REVOKE EXECUTE ON ALL MBEANS FROM r;
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^ keyword.other.verb.sql
--             ^^ keyword.other.sql
--                ^^^ keyword.other.sql
--                    ^^^^^^ keyword.other.noun.sql
--                           ^^^^ keyword.other.sql
--                                ^ variable.name.role.sql
--                                 ^ punctuation.terminator.statement.sql

-- REVOKE MODIFY ON MBEAN <string> FROM <role name>
REVOKE MODIFY ON MBEAN 'org.apache.cassandra.db:type=Tables' FROM r;
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql - meta.string
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql meta.string.sql
--                                                          ^^^^^^^ meta.statement.revoke.sql - meta.string
--                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^ keyword.other.sql
--            ^^ keyword.other.sql
--               ^^^^^ keyword.other.noun.sql
--                     ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql
--                                                         ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                           ^^^^ keyword.other.sql
--                                                                ^ variable.name.role.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- REVOKE <permissions> ON (incomplete), TRUNCATE follows
REVOKE SELECT ON
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^ meta.statement.revoke.sql
TRUNCATE t2;
-- <- meta.statement.truncate.sql keyword.other.verb.sql
--^^^^^^^^^ meta.statement.truncate.sql - meta.statement.revoke

-- REVOKE <role name> FROM
REVOKE r FROM;
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^ meta.statement.revoke.sql
--           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.role.sql
--       ^^^^ keyword.other.sql
--           ^ punctuation.terminator.statement.sql

-- REVOKE <permission> ON <resource> FROM
REVOKE SELECT ON TABLE t FROM;
-- <- meta.statement.revoke.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^ keyword.other.verb.sql
--            ^^ keyword.other.sql
--               ^^^^^ keyword.other.noun.sql
--                     ^ variable.name.table.sql
--                       ^^^^ keyword.other.sql
--                           ^ punctuation.terminator.statement.sql

-- REVOKE ALL PERMISSIONS ON MBEANS <string> FROM <role name>
REVOKE ALL PERMISSIONS ON MBEANS 'x' FROM r;
-- <- meta.statement.revoke.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql - meta.string
--                               ^^^ meta.statement.revoke.sql meta.string.sql
--                                  ^^^^^^^ meta.statement.revoke.sql - meta.string
--                                         ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^ keyword.other.sql
--         ^^^^^^^^^^^ keyword.other.sql
--                     ^^ keyword.other.sql
--                        ^^^^^^ keyword.other.noun.sql
--                               ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^ string.quoted.single.sql
--                                 ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^^^^ keyword.other.sql
--                                        ^ variable.name.role.sql
--                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SECURITY LABEL statements
-- ----------------------------------------------------------------------------

-- SECURITY LABEL ON TABLE <table name> IS <string literal>
SECURITY LABEL ON TABLE ks.t IS 'label';
-- <- meta.statement.security-label.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.security-label.sql - meta.string
--                              ^^^^^^^ meta.statement.security-label.sql meta.string.sql
--                                     ^ - meta.statement - meta.string
--       ^^^^^ keyword.other.verb.sql
--             ^^ keyword.other.sql
--                ^^^^^ keyword.other.noun.sql
--                         ^ variable.name.table.sql
--                           ^^ keyword.operator.assignment.is.sql
--                                     ^ punctuation.terminator.statement.sql

-- SECURITY LABEL FOR <provider> ON COLUMN <table name> . <column name> IS NULL
SECURITY LABEL FOR p ON COLUMN t.c IS NULL;
-- <- meta.statement.security-label.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.security-label.sql
--                                        ^ - meta.statement
--             ^^^ keyword.other.sql
--                 ^ variable.name.other.sql
--                      ^^^^^^ keyword.other.noun.sql
--                               ^ variable.name.column.sql
--                                    ^^^^ constant.language.null.sql

-- SECURITY LABEL ON KEYSPACE <keyspace name> IS <string literal>
SECURITY LABEL ON KEYSPACE ks IS 'label';
-- <- meta.statement.security-label.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.security-label.sql - meta.string
--                               ^^^^^^^ meta.statement.security-label.sql meta.string.sql
--                                      ^ - meta.statement - meta.string
--                ^^^^^^^^ keyword.other.noun.sql
--                         ^^ variable.name.database.sql

-- SECURITY LABEL ON FIELD <udt name> . <field name> IS <string literal>
SECURITY LABEL ON FIELD ks.ty.f IS 'label';
-- <- meta.statement.security-label.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.security-label.sql - meta.string
--                                 ^^^^^^^ meta.statement.security-label.sql meta.string.sql
--                                        ^ - meta.statement - meta.string
--                ^^^^^ keyword.other.noun.sql
--                            ^ variable.name.column.sql
--                              ^^ keyword.operator.assignment.is.sql

-- SECURITY LABEL FOR
SECURITY LABEL FOR;
-- <- meta.statement.security-label.sql
--^^^^^^^^^^^^^^^^ meta.statement.security-label.sql
--                ^ - meta.statement
--             ^^^ keyword.other.sql
--                ^ punctuation.terminator.statement.sql

-- SECURITY LABEL
SECURITY LABEL;
-- <- meta.statement.security-label.sql keyword.other.verb.sql
--^^^^^^^^^^^^ meta.statement.security-label.sql
--            ^ - meta.statement
--       ^^^^^ keyword.other.verb.sql
--            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

-- SELECT <selector> , token ( <column name> ) , <selector> FROM <table name>
--   WHERE <where clause> LIMIT <integer>
select someid, token(someid), something
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--             ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                  ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                          ^^^^^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^^^ variable.name.column
--           ^ punctuation.separator.sequence
--             ^^^^^ support.function
--                  ^ punctuation.section.arguments.begin
--                   ^^^^^^ variable.name.column
--                         ^ punctuation.section.arguments.end
--                          ^ punctuation.separator.sequence
--                            ^^^^^^^^^ variable.name.column
from something_by_someid
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^^^^^^^^^^^^^ variable.name.table
where token(someid) >= token(d821d7d8-8265-402e-9a72-c61ab8473ab6)
-- <- meta.statement.select.sql keyword.other.sql - meta.function-call
--^^^^ meta.statement.select.sql - meta.function-call
--    ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--         ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                 ^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                     ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                                ^ - meta.function-call - meta.group
--^^^ keyword.other.sql
--    ^^^^^ support.function
--         ^ punctuation.section.arguments.begin
--          ^^^^^^ variable.name.column
--                ^ punctuation.section.arguments.end
--                  ^^ keyword.operator.comparison
--                     ^^^^^ support.function
--                          ^ punctuation.section.arguments.begin
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid
--                                                               ^ punctuation.section.arguments.end
and token(someid) <= token(cf0acefc-ccff-42a0-8753-65d82e9c9b0f)
-- <- meta.statement.select.sql keyword.operator.logical.sql - meta.function-call
--^^ meta.statement.select.sql - meta.function-call
--  ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--       ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--               ^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                   ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--^ keyword.operator.logical.sql
--  ^^^^^ support.function.scalar.cql
--       ^ punctuation.section.arguments.begin.sql
--        ^^^^^^ variable.name.column.sql
--              ^ punctuation.section.arguments.end.sql
--                ^^ keyword.operator.comparison.sql
--                   ^^^^^ support.function.scalar.cql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid.cql
--                                                             ^ punctuation.section.arguments.end.sql
limit 2000;
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^ meta.statement.select.sql
--        ^ - meta.statement
--^^^ keyword.other.sql
--    ^^^^ meta.number.integer.decimal constant.numeric.value
--        ^ punctuation.terminator.statement

-- SELECT count ( <column name> ) FROM <table name> WHERE <where clause> LIMIT <integer>
--   ALLOW FILTERING
select count(someid)
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--          ^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ support.function.aggregate.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^^^^^^ variable.name.column.sql
--                 ^ punctuation.section.arguments.end.sql
from something_by_someid
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^^^^^^^^^^^^^ variable.name.table.sql
where something = 'abc'
-- <- meta.statement.select.sql - meta.string
--^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                ^^^^^ meta.statement.select.sql meta.string.sql
-- ^^ keyword.other.sql
--    ^^^^^^^^^ variable.name.column
--              ^ keyword.operator.comparison
--                ^^^^^ string.quoted.single
limit 2000
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.sql
--    ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
allow filtering;
-- <- meta.statement.select.sql keyword.other.cql
--^^^^^^^^^^^^^ meta.statement.select.sql
--             ^ - meta.statement
--^^^ keyword.other.cql
--    ^^^^^^^^^ keyword.other.cql
--             ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> (JOIN is no CQL keyword)
select *
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
from test_by_example
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^^^^^^^^^ variable.name.table.sql
join fred -- there are no joins in CQL, so JOIN is no keyword
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- <- - keyword.other.sql
--^^ - keyword.other.sql
--   ^^^^ variable.name.column.sql

-- USE <keyspace name>
USE killrvideo;
-- <- meta.statement.use.sql keyword.other.verb.sql
--^^^^^^^^^^^^ meta.statement.use.sql
--            ^ - meta.statement
--^ keyword.other.verb.sql
--  ^^^^^^^^^^ variable.name.database
--            ^ punctuation.terminator.statement

-- SELECT uuid ( ) , now ( ) , * FROM <table name>
select uuid(), now(), *
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--         ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--           ^^ meta.statement.select.sql - meta.function-call - meta.group
--             ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                  ^^^ meta.statement.select.sql - meta.function-call - meta.group
--^^^^ keyword.other.verb.sql
--     ^^^^ support.function.scalar
--         ^ punctuation.section.arguments.begin.sql
--          ^ punctuation.section.arguments.end.sql
--           ^ punctuation.separator.sequence
--             ^^^ support.function
--                ^ punctuation.section.arguments.begin.sql
--                 ^ punctuation.section.arguments.end.sql
--                  ^ punctuation.separator.sequence
--                    ^ constant.other.wildcard.asterisk
from test_by_example;
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
--^^ keyword.other.sql
--   ^^^^^^^^^^^^^^^ variable.name.table.sql
--                  ^ punctuation.terminator.statement.sql

-- SELECT <selector> , <selector> FROM <table name> WHERE <column name> CONTAINS <term>
SELECT album, tags
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^ variable.name.column.sql
--          ^ punctuation.separator.sequence.sql
--            ^^^^ variable.name.column.sql
FROM playlists
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^^^ variable.name.table.sql
WHERE tags CONTAINS 'blues';
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                  ^^^^^^^ meta.statement.select.sql meta.string.sql
--                         ^ - meta.statement
--^^^ keyword.other.sql
--    ^^^^ variable.name.column.sql
--         ^^^^^^^^ keyword.operator.comparison
--                  ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^^^ string.quoted.single.sql
--                        ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> CONTAINS KEY <term>
SELECT *
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM playlists
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^^^ variable.name.table.sql
WHERE venue CONTAINS KEY '2014-09-22 22:00:00-0700';
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.string.sql
--                                                 ^ - meta.statement
--^^^ keyword.other.sql
--    ^^^^^ variable.name.column.sql
--          ^^^^^^^^ keyword.operator.comparison.sql
--                   ^^^ keyword.operator.comparison.sql
--                       ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^^^^^^^^^ string.quoted.single.sql
--                                   ^^^^^^^^^^^^^ string.quoted.single.sql
--                                                ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                 ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> [ <term> ] = <term>
SELECT *
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM cycling.birthday_list
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^ variable.name.database.sql
--          ^ punctuation.accessor.dot.sql
--           ^^^^^^^^^^^^^ variable.name.table.sql
WHERE blist['age'] = '23';
-- <- meta.statement.select.sql keyword.other.sql - meta.brackets
--^^^^^^^^^ meta.statement.select.sql - meta.brackets
--         ^ meta.statement.select.sql meta.brackets.cql - meta.string
--          ^^^^^ meta.statement.select.sql meta.brackets.cql meta.string.sql
--               ^ meta.statement.select.sql meta.brackets.cql - meta.string
--                ^^^ meta.statement.select.sql - meta.brackets - meta.string
--                   ^^^^ meta.statement.select.sql meta.string.sql
--                       ^ - meta.statement - meta.string
--^^^ keyword.other.sql
--    ^^^^^ variable.name.column
--         ^ punctuation.section.brackets.begin
--          ^^^^^ string.quoted.single
--               ^ punctuation.section.brackets.end
--                 ^ keyword.operator.comparison
--                   ^^^^ string.quoted.single
--                       ^ punctuation.terminator.statement

-- SELECT * FROM <table name> WHERE <column name> = <list literal>
SELECT *
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM cycling.race_starts
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^ variable.name.database.sql
--          ^ punctuation.accessor.dot.sql
--           ^^^^^^^^^^^ variable.name.table.sql
WHERE rnumbers = [39,7,14];
-- <- meta.statement.select.sql keyword.other.sql - meta.brackets
--^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.brackets
--               ^^^^^^^^^ meta.statement.select.sql meta.brackets.cql
--                        ^ - meta.statement - meta.brackets
--^^^ keyword.other.sql
--    ^^^^^^^^ variable.name.column
--             ^ keyword.operator.comparison
--               ^ punctuation.section.brackets.begin
--                ^^ meta.number.integer.decimal constant.numeric.value
--                  ^ punctuation.separator.sequence
--                   ^ meta.number.integer.decimal constant.numeric.value
--                    ^ punctuation.separator.sequence
--                     ^^ meta.number.integer.decimal constant.numeric.value
--                       ^ punctuation.section.brackets.end
--                        ^ punctuation.terminator.statement

-- SELECT * FROM <table name> WHERE ( <column name> , ... ) = ( <term> , ... )
SELECT *
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM ruling_stewards
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^^^^^^^^^ variable.name.table.sql
WHERE (steward_name, king) = ('Boromir', 'Brego');
-- <- meta.statement.select.sql keyword.other.sql - meta.group
--^^^^ meta.statement.select.sql - meta.group
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                        ^^^ meta.statement.select.sql - meta.group
--                           ^ meta.statement.select.sql meta.group.sql - meta.string
--                            ^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.string.sql
--                                     ^^ meta.statement.select.sql meta.group.sql - meta.string
--                                       ^^^^^^^ meta.statement.select.sql meta.group.sql meta.string.sql
--                                              ^ meta.statement.select.sql meta.group.sql - meta.string
--                                               ^ - meta.statement - meta.group
--^^^ keyword.other.sql
--    ^ punctuation.section.group.begin
--     ^^^^^^^^^^^^ variable.name.column
--                 ^ punctuation.separator.sequence
--                   ^^^^ variable.name.column
--                       ^ punctuation.section.group.end
--                         ^ keyword.operator.comparison
--                           ^ punctuation.section.group.begin
--                            ^^^^^^^^^ string.quoted.single
--                                     ^ punctuation.separator.sequence
--                                       ^^^^^^^ string.quoted.single
--                                              ^ punctuation.section.group.end
--                                               ^ punctuation.terminator.statement

-- SELECT WRITETIME ( <column name> ) FROM <table name> WHERE <where clause>
SELECT WRITETIME (first_name)
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--               ^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^^ support.function
--               ^ punctuation.section.arguments.begin.sql
--                ^^^^^^^^^^ variable.name.column.sql
--                          ^ punctuation.section.arguments.end.sql
FROM users
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^ variable.name.table.sql
WHERE last_name = 'Jones';
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                ^^^^^^^ meta.statement.select.sql meta.string.sql
--                       ^ - meta.statement
--^^^ keyword.other.sql
--    ^^^^^^^^^ variable.name.column.sql
--              ^ keyword.operator.comparison.sql
--                ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^^^^^ string.quoted.single.sql
--                      ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                       ^ punctuation.terminator.statement.sql

-- SELECT TTL ( <column name> ) FROM <table name> WHERE <where clause>
SELECT TTL(race_name)
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--        ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--^^^^ keyword.other.verb.sql
--     ^^^ support.function
--        ^ punctuation.section.arguments.begin.sql
--         ^^^^^^^^^ variable.name.column.sql
--                  ^ punctuation.section.arguments.end.sql
FROM cycling.calendar
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.sql
--   ^^^^^^^ variable.name.database.sql
--          ^ punctuation.accessor.dot.sql
--           ^^^^^^^^ variable.name.table.sql
WHERE race_id=200;
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--               ^ - meta.statement
--^^^ keyword.other.sql
--    ^^^^^^^ variable.name.column.sql
--           ^ keyword.operator.comparison.sql
--            ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.terminator.statement.sql

-- SELECT { TTL | WRITETIME | TOJSON | TOKEN | UUID | NOW } ( ... ) FROM <table name>
SELECT ttl(a), WriteTime(b), tojson(c), Token(d), UUID(), Now() FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--           ^^ meta.statement.select.sql - meta.function-call - meta.group
--             ^^^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                      ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                         ^^ meta.statement.select.sql - meta.function-call - meta.group
--                           ^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                 ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                    ^^ meta.statement.select.sql - meta.function-call - meta.group
--                                      ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                           ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                              ^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                                    ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                      ^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                        ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                                           ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                             ^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                    ^ - meta.statement
--     ^^^ support.function.scalar.cql
--             ^^^^^^^^^ support.function.scalar.cql
--                           ^^^^^^ support.function.scalar.cql
--                                      ^^^^^ support.function.scalar.cql
--                                                ^^^^ support.function.scalar.cql
--                                                        ^^^ support.function.scalar.cql

-- SELECT JSON <selector> [ , <selector> ... ] FROM <table name>
-- https://docs.datastax.com/en/cql-oss/3.x/cql/cql_using/useQueryJSON.html
select json name, checkin_id, timestamp from checkin;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.sql
--     ^^^^ storage.modifier
--          ^^^^ variable.name.column.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^^^^^^ variable.name.column.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^^^^^ storage.type.sql
--                                      ^^^^ keyword.other.sql
--                                           ^^^^^^^ variable.name.table.sql
--                                                  ^ punctuation.terminator.statement.sql

-- SELECT <selector> , ... , toJson ( <column name> ) FROM <table name>
select name, checkin_id, toJson(timestamp) from checkin;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                       ^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                             ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                        ^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                     ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ variable.name.column.sql
--         ^ punctuation.separator.sequence.sql
--           ^^^^^^^^^^ variable.name.column.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^ support.function
--                             ^ punctuation.section.arguments.begin.sql
--                              ^^^^^^^^^ storage.type.sql
--                                       ^ punctuation.section.arguments.end.sql
--                                         ^^^^ keyword.other.sql
--                                              ^^^^^^^ variable.name.table.sql
--                                                     ^ punctuation.terminator.statement.sql

-- SELECT DISTINCT <selector> FROM <table name>
SELECT DISTINCT a FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                      ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^^^^^ keyword.other.sql
--              ^ variable.name.column.sql
--                ^^^^ keyword.other.sql
--                     ^ variable.name.table.sql
--                      ^ punctuation.terminator.statement.sql

-- SELECT JSON * FROM <table name>
SELECT JSON * FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ storage.modifier.cql
--          ^ constant.other.wildcard.asterisk.sql
--            ^^^^ keyword.other.sql
--                 ^ variable.name.table.sql
--                  ^ punctuation.terminator.statement.sql

-- SELECT <selector> , count ( * ) AS <identifier> FROM <table name>
--   WHERE <column name> IN ( <term> , <term> ) GROUP BY <column name>
--   ORDER BY <column name> ASC LIMIT <integer>
SELECT a, count(*) AS n FROM t WHERE a IN (1, 2) GROUP BY a ORDER BY b ASC LIMIT 10;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^ meta.statement.select.sql - meta.function-call
--        ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--             ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                        ^^^^^^ meta.statement.select.sql meta.group.sql
--                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--      ^ punctuation.separator.sequence.sql
--        ^^^^^ support.function.aggregate.sql
--             ^ punctuation.section.arguments.begin.sql
--              ^ constant.other.wildcard.asterisk.sql
--               ^ punctuation.section.arguments.end.sql
--                 ^^ keyword.operator.assignment.as.sql
--                    ^ variable.name.column.sql
--                      ^^^^ keyword.other.sql
--                           ^ variable.name.table.sql
--                             ^^^^^ keyword.other.sql
--                                   ^ variable.name.column.sql
--                                     ^^ keyword.operator.comparison.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.section.group.end.sql
--                                               ^^^^^ keyword.other.sql
--                                                     ^^ keyword.other.sql
--                                                        ^ variable.name.column.sql
--                                                          ^^^^^ keyword.other.sql
--                                                                ^^ keyword.other.sql
--                                                                   ^ variable.name.column.sql
--                                                                     ^^^ keyword.other.sql
--                                                                         ^^^^^ keyword.other.sql
--                                                                               ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                 ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> = <bind marker>
--   AND <column name> > <bind marker> ALLOW FILTERING
SELECT * FROM t WHERE a = :a AND b > :b ALLOW FILTERING;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                     ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ variable.parameter.sql punctuation.definition.variable.cql
--                         ^ variable.parameter.sql
--                           ^^^ keyword.operator.logical.sql
--                               ^ variable.name.column.sql
--                                 ^ keyword.operator.comparison.sql
--                                   ^ variable.parameter.sql punctuation.definition.variable.cql
--                                    ^ variable.parameter.sql
--                                      ^^^^^ keyword.other.cql
--                                            ^^^^^^^^^ keyword.other.cql
--                                                     ^ punctuation.terminator.statement.sql

-- SELECT <selector> FROM <table name> PER PARTITION LIMIT <integer> LIMIT <bind marker>
SELECT a FROM t PER PARTITION LIMIT 2 LIMIT ?;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^ keyword.other.sql
--                  ^^^^^^^^^ keyword.other.sql
--                            ^^^^^ keyword.other.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^^^^^ keyword.other.sql
--                                          ^ variable.parameter.sql
--                                           ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> ORDER BY <column name> ANN OF <vector literal> LIMIT <integer>
SELECT ann FROM t ORDER BY ann ANN OF [0.1, 0.2] LIMIT 3;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.brackets
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.brackets
--                                    ^^^^^^^^^^ meta.statement.select.sql meta.brackets.cql
--                                              ^^^^^^^^ meta.statement.select.sql - meta.brackets
--                                                      ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^ variable.name.column.sql
--         ^^^^ keyword.other.sql
--              ^ variable.name.table.sql
--                ^^^^^ keyword.other.sql
--                      ^^ keyword.other.sql
--                         ^^^ variable.name.column.sql
--                             ^^^ keyword.other.cql
--                                 ^^ keyword.other.sql
--                                    ^ punctuation.section.brackets.begin.sql
--                                     ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                      ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                       ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                           ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                            ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.section.brackets.end.sql
--                                               ^^^^^ keyword.other.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> ORDER BY <column name> ANN OF (unterminated)
SELECT a FROM t ORDER BY b ANN OF;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^^ keyword.other.sql
--                       ^ variable.name.column.sql
--                         ^^^ keyword.other.cql
--                             ^^ keyword.other.sql
--                               ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> ORDER BY <column name> ANN OF <vector literal> (keywords on separate lines)
SELECT a FROM t ORDER BY /* c */ ann ANN
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^^ keyword.other.sql
--                       ^^ comment.block.sql punctuation.definition.comment.begin.sql
--                          ^ comment.block.sql
--                            ^^ comment.block.sql punctuation.definition.comment.end.sql
--                               ^^^ variable.name.column.sql
--                                   ^^^ keyword.other.cql
  OF [1, 2];
-- <- meta.statement.select.sql - meta.brackets
--^^^ meta.statement.select.sql - meta.brackets
--   ^^^^^^ meta.statement.select.sql meta.brackets.cql
--         ^ - meta.statement - meta.brackets
--^^ keyword.other.sql
--   ^ punctuation.section.brackets.begin.sql
--    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--     ^ punctuation.separator.sequence.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--        ^ punctuation.section.brackets.end.sql
--         ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> ORDER BY LIMIT <integer> (incomplete)
SELECT a FROM t ORDER BY LIMIT 1;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^^ keyword.other.sql
--                       ^^^^^ keyword.other.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> = <bind marker> ALLOW FILTERING
SELECT * FROM t WHERE a = ? ALLOW FILTERING;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                         ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ variable.parameter.sql
--                          ^^^^^ keyword.other.cql
--                                ^^^^^^^^^ keyword.other.cql
--                                         ^ punctuation.terminator.statement.sql

-- <like predicate> ::= <column name> LIKE <string literal> ('_' is no wildcard)
SELECT * FROM t WHERE a LIKE '%x_y%' ALLOW FILTERING;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                  ^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                  ^ - meta.statement
--                      ^^^^ keyword.operator.comparison.sql
--                           ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^ string.quoted.single.sql constant.other.wildcard.percent.sql
--                             ^^^ string.quoted.single.sql - constant.other.wildcard
--                                ^ string.quoted.single.sql constant.other.wildcard.percent.sql
--                                 ^ string.quoted.single.sql punctuation.definition.string.end.sql

-- SELECT JSON * FROM <table name> PER PARTITION LIMIT <integer> ALLOW FILTERING
SELECT JSON
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^^^^ storage.modifier.cql
  * FROM t PER
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^ constant.other.wildcard.asterisk.sql
--  ^^^^ keyword.other.sql
--       ^ variable.name.table.sql
--         ^^^ keyword.other.sql
  PARTITION LIMIT 1 ALLOW
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^^^^^^ keyword.other.sql
--          ^^^^^ keyword.other.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^^^^^ keyword.other.cql
  FILTERING;
-- <- meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql
--         ^ - meta.statement
--^^^^^^^^^ keyword.other.cql
--         ^ punctuation.terminator.statement.sql

-- SELECT <selector> FROM <table name> WHERE <column name> CONTAINS KEY <term>
SELECT a FROM t WHERE m CONTAINS
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^^^^^^^^ keyword.operator.comparison.sql
  KEY 'k';
-- <- meta.statement.select.sql
--^^^^ meta.statement.select.sql - meta.string
--    ^^^ meta.statement.select.sql meta.string.sql
--       ^ - meta.statement
--^^^ keyword.operator.comparison.sql
--    ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--     ^ string.quoted.single.sql
--      ^ string.quoted.single.sql punctuation.definition.string.end.sql
--       ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> (LIST is no reserved word)
SELECT list FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ variable.name.column.sql
--          ^^^^ keyword.other.sql
--               ^ variable.name.table.sql
--                ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column> = : <quoted identifier> AND <column> = : <identifier>
SELECT * FROM t WHERE k = :"Key" AND c = :c;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                         ^ - meta.statement
--                        ^^^^^^ variable.parameter.sql
--                        ^ punctuation.definition.variable.cql
--                         ^ punctuation.definition.identifier.begin.sql
--                             ^ punctuation.definition.identifier.end.sql
--                               ^^^ keyword.operator.logical.sql
--                                       ^^ variable.parameter.sql

-- SELECT <delimited identifier> FROM <delimited identifier>
SELECT "a""b" FROM "t""""u";
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                         ^ - meta.statement
--     ^^^^^^ variable.name.column.sql
--     ^ punctuation.definition.identifier.begin.sql
--       ^^ constant.character.escape.sql
--          ^ punctuation.definition.identifier.end.sql
--                 ^^^^^^^^ variable.name.table.sql
--                   ^^^^ constant.character.escape.sql
--                        ^ punctuation.definition.identifier.end.sql
--                         ^ punctuation.terminator.statement.sql

-- <like predicate>: '%' is a wildcard at the start or end of the <pattern> only
SELECT * FROM t WHERE a LIKE '%x%y_%' AND b LIKE 'a%';
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^^^^^ meta.statement.select.sql meta.string.like.sql
--                                   ^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                               ^^^^ meta.statement.select.sql meta.string.like.sql
--                                                   ^ - meta.statement
--                            ^ string.quoted.single.sql constant.other.wildcard.percent.sql
--                             ^^^^^^ string.quoted.single.sql - constant.other.wildcard.underscore
--                              ^ - constant.other.wildcard
--                                 ^ constant.other.wildcard.percent.sql
--                                                 ^ constant.other.wildcard.percent.sql

-- <like predicate> with a <pattern> of concatenated strings (+)
SELECT * FROM t WHERE a LIKE 'x%' + 'y%';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^ meta.statement.select.sql meta.string.like.sql
--                               ^^^ meta.statement.select.sql - meta.string
--                                  ^^^^ meta.statement.select.sql meta.string.like.sql
--                                      ^ - meta.statement
--                             ^ constant.other.wildcard.percent.sql
--                                ^ keyword.operator.arithmetic.sql
--                                    ^ constant.other.wildcard.percent.sql

-- <like predicate> going on behind a <pattern> with a leading wildcard
SELECT * FROM t WHERE a LIKE '%x' + 'y%';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^ meta.statement.select.sql meta.string.like.sql
--                               ^^^ meta.statement.select.sql - meta.string
--                                  ^^^^ meta.statement.select.sql meta.string.like.sql
--                                      ^ - meta.statement
--                            ^ constant.other.wildcard.percent.sql
--                                ^ keyword.operator.arithmetic.sql
--                                    ^ constant.other.wildcard.percent.sql

-- CQL has no || operator, strings are concatenated by + (see <concatenation>)
SELECT * FROM t WHERE a LIKE 'x%' || 'y%';
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^ meta.statement.select.sql meta.string.like.sql
--                               ^^^^ meta.statement.select.sql - meta.string
--                                   ^^^^ meta.statement.select.sql meta.string.sql
--                                       ^ - meta.statement
--                             ^ constant.other.wildcard.percent.sql
--                                ^^ - keyword.operator
--                                     ^ string.quoted.single.sql - constant

-- SELECT <column name> , <column name> FROM <table name> WHERE <column name> = ... (functions of SQL)
SELECT user, current_user FROM t WHERE user = 'a';
-- <- meta.statement.select.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                            ^^^ meta.statement.select.sql meta.string.sql
--                                               ^ - meta.statement - meta.string
--     ^^^^ variable.name.column.sql - support.function
--           ^^^^^^^^^^^^ variable.name.column.sql - support.function
--                                     ^^^^ variable.name.column.sql - support.function

-- SELECT <column name> FROM <table name> WHERE <column name> = <float> AND <column name> IN ( <float> , <float> ) ;
SELECT a FROM t WHERE b = 5. AND c IN (1.5, -2.);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                    ^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                              ^ - meta.statement - meta.group
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                         ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                           ^^^ keyword.operator.logical.sql
--                               ^ variable.name.column.sql
--                                 ^^ keyword.operator.comparison.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                      ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                       ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^ keyword.operator.arithmetic.sql
--                                           ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                            ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> > <duration> AND ... ;
SELECT * FROM t WHERE a > 89h4m48s AND b < '2017-01-01' - 2d AND c IN (1y2mo3w, 4us5µs6ns7ms, 1D);
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.string
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                         ^^^^^^^^^^^^ meta.statement.select.sql meta.string.sql
--                                                     ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.string
--                                                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                               ^ - meta.statement - meta.group
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^ keyword.operator.comparison.sql
--                        ^^^^^^^^ constant.numeric.duration.cql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^ variable.name.column.sql
--                                       ^ keyword.operator.comparison.sql
--                                         ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                          ^^^^^^^^^^ string.quoted.single.sql
--                                                    ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                      ^ keyword.operator.arithmetic.sql
--                                                        ^^ constant.numeric.duration.cql
--                                                           ^^^ keyword.operator.logical.sql
--                                                               ^ variable.name.column.sql
--                                                                 ^^ keyword.operator.comparison.sql
--                                                                    ^ punctuation.section.group.begin.sql
--                                                                     ^^^^^^^ constant.numeric.duration.cql
--                                                                            ^ punctuation.separator.sequence.sql
--                                                                              ^^^^^^^^^^^^ constant.numeric.duration.cql
--                                                                                          ^ punctuation.separator.sequence.sql
--                                                                                            ^^ constant.numeric.duration.cql
--                                                                                              ^ punctuation.section.group.end.sql
--                                                                                               ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> WHERE <column name> IN ( <ISO 8601 duration> , ... ) AND <column name> = <column name> ;
SELECT a FROM t WHERE b IN (P1Y2M3DT4H5M6S, PT89H8M53S, P2W, P0000-01-02T89:09:09, p1d) AND P1 = PT;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                     ^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^^^^^^^^^^^^^ constant.numeric.duration.cql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^^^^^^^^^^ constant.numeric.duration.cql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^^^ constant.numeric.duration.cql
--                                                         ^ punctuation.separator.sequence.sql
--                                                           ^^^^^^^^^^^^^^^^^^^^ constant.numeric.duration.cql
--                                                                               ^ punctuation.separator.sequence.sql
--                                                                                 ^^^ constant.numeric.duration.cql
--                                                                                    ^ punctuation.section.group.end.sql
--                                                                                      ^^^ keyword.operator.logical.sql
--                                                                                          ^^ variable.name.column.sql
--                                                                                             ^ keyword.operator.comparison.sql
--                                                                                               ^^ variable.name.column.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> = NAN AND <column name> < - INFINITY AND <column name> <> <uuid> ;
SELECT * FROM t WHERE a = NaN AND b < -Infinity AND c = 1d2d3d4d-0000-1111-2222-333344445555;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                          ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^ keyword.operator.comparison.sql
--                        ^^^ constant.language.nan.cql
--                            ^^^ keyword.operator.logical.sql
--                                ^ variable.name.column.sql
--                                  ^ keyword.operator.comparison.sql
--                                    ^ keyword.operator.arithmetic.sql
--                                     ^^^^^^^^ constant.language.infinity.cql
--                                              ^^^ keyword.operator.logical.sql
--                                                  ^ variable.name.column.sql
--                                                    ^ keyword.operator.comparison.sql
--                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid.cql
--                                                                                          ^ punctuation.terminator.statement.sql

-- SELECT ( <collection type> ) <term> , ( <native type> ) <term> (type hints)
SELECT f((set<int>) {1}, (int) ?), (map <text, int>) :m FROM t WHERE v = (vector<float, 2>) [1, 2];
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--      ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--       ^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                 ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.braces
--                  ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.braces.cql
--                     ^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.braces
--                       ^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.group.sql
--                            ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                               ^^ meta.statement.select.sql - meta.function-call - meta.group
--                                 ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                  ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                                                                       ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql
--                                                                                         ^ meta.statement.select.sql - meta.brackets - meta.group
--                                                                                          ^^^^^^ meta.statement.select.sql meta.brackets.cql
--                                                                                                ^ - meta.statement - meta.brackets
--^^^^ keyword.other.verb.sql
--     ^ variable.function.sql
--      ^ punctuation.section.arguments.begin.sql
--       ^ punctuation.section.group.begin.sql
--        ^^^ storage.type.cql
--           ^ meta.generic.cql punctuation.definition.generic.begin.cql
--            ^^^ meta.generic.cql storage.type.sql
--               ^ meta.generic.cql punctuation.definition.generic.end.cql
--                ^ punctuation.section.group.end.sql
--                  ^ punctuation.section.braces.begin.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.section.braces.end.sql
--                     ^ punctuation.separator.arguments.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^ storage.type.sql
--                           ^ punctuation.section.group.end.sql
--                             ^ variable.parameter.sql
--                              ^ punctuation.section.arguments.end.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^^^ storage.type.cql
--                                      ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                       ^^^^ meta.generic.cql storage.type.sql
--                                           ^ meta.generic.cql punctuation.separator.sequence.cql
--                                             ^^^ meta.generic.cql storage.type.sql
--                                                ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                 ^ punctuation.section.group.end.sql
--                                                   ^ variable.parameter.sql punctuation.definition.variable.cql
--                                                    ^ variable.parameter.sql
--                                                      ^^^^ keyword.other.sql
--                                                           ^ variable.name.table.sql
--                                                             ^^^^^ keyword.other.sql
--                                                                   ^ variable.name.column.sql
--                                                                     ^ keyword.operator.comparison.sql
--                                                                       ^ punctuation.section.group.begin.sql
--                                                                        ^^^^^^ storage.type.cql
--                                                                              ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                                                                               ^^^^^ meta.generic.cql storage.type.sql
--                                                                                    ^ meta.generic.cql punctuation.separator.sequence.cql
--                                                                                      ^ meta.generic.cql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                       ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                                                                        ^ punctuation.section.group.end.sql
--                                                                                          ^ punctuation.section.brackets.begin.sql
--                                                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                            ^ punctuation.separator.sequence.sql
--                                                                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                               ^ punctuation.section.brackets.end.sql
--                                                                                                ^ punctuation.terminator.statement.sql

-- SELECT ( ( <collection type> ) <term> , ( ( <collection type> ) <term> ) ) (type hints in nested groups)
SELECT ((list<int>) [1], ((set<int>) :x)) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^ meta.statement.select.sql - meta.group
--     ^ meta.statement.select.sql meta.group.sql
--      ^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.group.sql
--                 ^ meta.statement.select.sql meta.group.sql - meta.brackets
--                  ^^^ meta.statement.select.sql meta.group.sql meta.brackets.cql
--                     ^^ meta.statement.select.sql meta.group.sql - meta.brackets
--                       ^ meta.statement.select.sql meta.group.sql meta.group.sql
--                        ^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.group.sql meta.group.sql
--                                  ^^^^ meta.statement.select.sql meta.group.sql meta.group.sql
--                                      ^ meta.statement.select.sql meta.group.sql
--                                       ^^^^^^^ meta.statement.select.sql - meta.group
--                                              ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ punctuation.section.group.begin.sql
--      ^ punctuation.section.group.begin.sql
--       ^^^^ storage.type.cql
--           ^ meta.generic.cql punctuation.definition.generic.begin.cql
--            ^^^ meta.generic.cql storage.type.sql
--               ^ meta.generic.cql punctuation.definition.generic.end.cql
--                ^ punctuation.section.group.end.sql
--                  ^ punctuation.section.brackets.begin.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.section.brackets.end.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^ storage.type.cql
--                            ^ meta.generic.cql punctuation.definition.generic.begin.cql
--                             ^^^ meta.generic.cql storage.type.sql
--                                ^ meta.generic.cql punctuation.definition.generic.end.cql
--                                 ^ punctuation.section.group.end.sql
--                                   ^ variable.parameter.sql punctuation.definition.variable.cql
--                                    ^ variable.parameter.sql
--                                     ^ punctuation.section.group.end.sql
--                                      ^ punctuation.section.group.end.sql
--                                        ^^^^ keyword.other.sql
--                                             ^ variable.name.table.sql
--                                              ^ punctuation.terminator.statement.sql

-- SELECT ( <column name> < <term> ) (no type hint)
SELECT (a < 3), list < 3 FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^ meta.statement.select.sql - meta.group
--     ^^^^^^^ meta.statement.select.sql meta.group.sql
--            ^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                             ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ punctuation.section.group.begin.sql
--      ^ variable.name.column.sql
--        ^ keyword.operator.comparison.sql
--          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--           ^ punctuation.section.group.end.sql
--            ^ punctuation.separator.sequence.sql
--              ^^^^ variable.name.column.sql
--                   ^ keyword.operator.comparison.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^^^^ keyword.other.sql
--                            ^ variable.name.table.sql
--                             ^ punctuation.terminator.statement.sql

-- <selector> ::= CAST ( <selector> AS <cql type> ) | <column name> '[' <term> ']'
SELECT CAST(a AS text), m['k'] FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--         ^^^^^^^^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                    ^^^ meta.statement.select.sql - meta.brackets - meta.function-call - meta.group
--                       ^ meta.statement.select.sql meta.brackets.cql - meta.string
--                        ^^^ meta.statement.select.sql meta.brackets.cql meta.string.sql
--                           ^ meta.statement.select.sql meta.brackets.cql - meta.string
--                            ^^^^^^^ meta.statement.select.sql - meta.brackets
--                                   ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ variable.name.column.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^ storage.type.sql
--                   ^ punctuation.section.arguments.end.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^ variable.name.column.sql
--                       ^ punctuation.section.brackets.begin.sql
--                        ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                         ^ string.quoted.single.sql
--                          ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^ punctuation.section.brackets.end.sql
--                             ^^^^ keyword.other.sql
--                                  ^ variable.name.table.sql
--                                   ^ punctuation.terminator.statement.sql

-- <relation> ::= <column name> BETWEEN <term> AND <term> | TOKEN ( ... ) BETWEEN <term> AND <term>
SELECT a FROM t WHERE a BETWEEN 1 AND 9 AND token(k) BETWEEN 0 AND 5;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                                          ^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group
--                                               ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql
--                                                  ^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call - meta.group
--                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.column.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^ keyword.operator.comparison.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^^^ keyword.operator.logical.sql
--                                          ^^^^^ support.function.scalar.cql
--                                               ^ punctuation.section.arguments.begin.sql
--                                                ^ variable.name.column.sql
--                                                 ^ punctuation.section.arguments.end.sql
--                                                   ^^^^^^^ keyword.operator.comparison.sql
--                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^^^ keyword.operator.comparison.sql
--                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- SELECT <selector> [ AS <identifier> ] (reserved keywords are no column names)
SELECT a AS schema, token FROM t;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^ - meta.statement
--          ^^^^^^ keyword.other.sql
--                  ^^^^^ keyword.other.sql
--                        ^^^^ keyword.other.sql
--                             ^ variable.name.table.sql

-- SELECT ... FROM <table name> (reserved keywords are no table names)
SELECT a FROM schema WHERE a = 1;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^ - meta.statement
--            ^^^^^^ keyword.other.sql - variable.name.table
--                   ^^^^^ keyword.other.sql

-- SELECT ... FROM <table name> AS <table alias> (reserved keywords are no table aliases)
SELECT x FROM t AS schema WHERE x = 1;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                   ^ - meta.statement
--                 ^^^^^^ keyword.other.sql - variable.name.table
--                        ^^^^^ keyword.other.sql

-- ORDER BY <column name> DESC (reserved words are no column names)
SELECT * FROM t ORDER BY add DESC;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
--                       ^^^ keyword.other.sql

-- SELECT <column name> , ... FROM <table name> (no reserved words of CQL)
SELECT left, offset, union FROM window WHERE having = 1;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                     ^ - meta.statement
--     ^^^^ variable.name.column.sql
--           ^^^^^^ variable.name.column.sql
--                   ^^^^^ variable.name.column.sql
--                              ^^^^^^ variable.name.table.sql
--                                           ^^^^^^ variable.name.column.sql

-- SELECT <column name> , ... (no reserved words of CQL)
SELECT cross, except, fetch, having, inner, intersect, join, natural, outer, returning, right, window FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                          ^ - meta.statement
--     ^^^^^ variable.name.column.sql
--            ^^^^^^ variable.name.column.sql
--                    ^^^^^ variable.name.column.sql
--                           ^^^^^^ variable.name.column.sql
--                                   ^^^^^ variable.name.column.sql
--                                          ^^^^^^^^^ variable.name.column.sql
--                                                     ^^^^ variable.name.column.sql
--                                                           ^^^^^^^ variable.name.column.sql
--                                                                    ^^^^^ variable.name.column.sql
--                                                                           ^^^^^^^^^ variable.name.column.sql
--                                                                                      ^^^^^ variable.name.column.sql
--                                                                                             ^^^^^^ variable.name.column.sql

-- SELECT <select list> FROM <table name> : ONLY is a name
SELECT * FROM only WHERE a = 1;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                            ^ - meta.statement
--            ^^^^ variable.name.table.sql
--                 ^^^^^ keyword.other.sql

-- SELECT * FROM <table name> WHERE <column name> BETWEEN <term> AND <term> AND
--   <column name> IS NOT NULL
SELECT * FROM t WHERE a BETWEEN 1 AND 2 AND b IS NOT NULL;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                       ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^ keyword.operator.comparison.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^^^ keyword.operator.logical.sql
--                                          ^ variable.name.column.sql
--                                            ^^ keyword.operator.comparison.sql
--                                               ^^^ keyword.operator.logical.sql
--                                                   ^^^^ constant.language.null.sql
--                                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> BETWEEN
SELECT * FROM t WHERE a BETWEEN;
-- <- meta.statement.select.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                             ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                             ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE EXPR ( <index name> , <term> )
SELECT * FROM t WHERE EXPR(i, 'q');
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.function-call.identifier
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call.identifier
--                    ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.function-call.arguments - meta.group
--                        ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier - meta.string
--                            ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                               ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                ^ - meta.statement - meta.function-call.arguments - meta.group
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ variable.name.column.sql
--                          ^ punctuation.separator.arguments.sql
--                            ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ string.quoted.single.sql
--                              ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.section.arguments.end.sql
--                                ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> IN <in values> AND <column
--   name> CONTAINS KEY <term> AND <column name> NOT CONTAINS <term>
SELECT * FROM t WHERE a IN (1, 2) AND b CONTAINS KEY 'k' AND c NOT CONTAINS 1;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group
--                         ^^^^^^ meta.statement.select.sql meta.group.sql
--                               ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.string
--                                                   ^^^ meta.statement.select.sql meta.string.sql
--                                                      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^ variable.name.column.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^ variable.name.column.sql
--                                      ^^^^^^^^ keyword.operator.comparison.sql
--                                               ^^^ keyword.operator.comparison.sql
--                                                   ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^ string.quoted.single.sql
--                                                     ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                                       ^^^ keyword.operator.logical.sql
--                                                           ^ variable.name.column.sql
--                                                             ^^^ keyword.operator.logical.sql
--                                                                 ^^^^^^^^ keyword.operator.comparison.sql
--                                                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> ORDER BY <column name> ANN OF <term> DESC ,
--   <column name> ASC
SELECT * FROM t ORDER BY v ANN OF [1.0, 2.0] DESC, a ASC;
-- <- meta.statement.select.sql keyword.other.verb.sql - meta.brackets
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.brackets
--                                ^^^^^^^^^^ meta.statement.select.sql meta.brackets.cql
--                                          ^^^^^^^^^^^^ meta.statement.select.sql - meta.brackets
--                                                      ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.sql
--            ^ variable.name.table.sql
--              ^^^^^ keyword.other.sql
--                    ^^ keyword.other.sql
--                       ^ variable.name.column.sql
--                         ^^^ keyword.other.cql
--                             ^^ keyword.other.sql
--                                ^ punctuation.section.brackets.begin.sql
--                                 ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                  ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                   ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                       ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                        ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.section.brackets.end.sql
--                                           ^^^^ keyword.other.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^ variable.name.column.sql
--                                                   ^^^ keyword.other.sql
--                                                      ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WITH <option>
SELECT * FROM t WITH a = 1;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--              ^^^^ keyword.other.sql
--                   ^ variable.parameter.sql
--                     ^ keyword.operator.assignment.sql
--                        ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <where clause> ORDER BY <ordering clause>
--   LIMIT <integer> ALLOW FILTERING WITH <option> AND <option>
SELECT * FROM t WHERE k = 1 ORDER BY c DESC LIMIT 1 ALLOW FILTERING WITH ann_options = {'k': 1} AND b = 2;
-- <- meta.statement.select.sql - meta.braces
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--                                                                                     ^ meta.statement.select.sql meta.braces.cql - meta.string
--                                                                                      ^^^ meta.statement.select.sql meta.braces.cql meta.string.sql
--                                                                                         ^^^^ meta.statement.select.sql meta.braces.cql - meta.string
--                                                                                             ^^^^^^^^^^ meta.statement.select.sql - meta.braces
--                                                                                                       ^ - meta.statement
--                                                                  ^^^^ keyword.other.sql
--                                                                       ^^^^^^^^^^^ variable.parameter.sql
--                                                                                   ^ keyword.operator.assignment.sql
--                                                                                              ^^^ keyword.operator.logical.sql
--                                                                                                  ^ variable.parameter.sql
--                                                                                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <where clause> WITH <option>
SELECT * FROM t WHERE k = 1 WITH a = 1;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                    ^ - meta.statement
--                          ^^^^ keyword.other.sql
--                               ^ variable.parameter.sql

-- SELECT * FROM <table name> WITH
SELECT * FROM t WITH;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
--              ^^^^ keyword.other.sql
--                  ^ punctuation.terminator.statement.sql

-- SELECT <built-in function> , <user function> , <look-alike name> FROM <table name>
SELECT abs(a), my_abs(a), abs_(a), exp (a) FROM t;
-- <- meta.statement.select.sql - meta.function-call.identifier
--^^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--        ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--           ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--             ^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                   ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                      ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                        ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                            ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                               ^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                                 ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                     ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--                                        ^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments
--                                               ^ - meta.statement
--     ^^^ support.function.sql
--             ^^^^^^ variable.function.sql
--                        ^^^^ variable.function.sql
--                                 ^^^ support.function.sql

-- SELECT * FROM <table name> WHERE <custom index expression>
SELECT my_expr(a) FROM t WHERE expr(i, 'q');
-- <- meta.statement.select.sql - meta.function-call.identifier
--^^^^^ meta.statement.select.sql - meta.function-call.identifier
--     ^^^^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--            ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.function-call.identifier
--               ^^^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.function-call.arguments - meta.function-call.identifier
--                             ^^^^ meta.statement.select.sql meta.function-call.identifier.sql - meta.group - meta.function-call.arguments
--                                 ^^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string - meta.function-call.identifier
--                                     ^^^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql meta.string.sql
--                                        ^ meta.statement.select.sql meta.function-call.arguments.sql meta.group.sql - meta.string
--                                         ^ - meta.statement - meta.group - meta.function-call.arguments
--     ^^^^^^^ variable.function.sql
--                             ^^^^ support.function.sql

-- SELECT <built-in function> ( ) [ , ... ] (all listed ones: none is a user function)
SELECT abs(), ascii_as_blob(), avg(), bigint_as_blob(), blob_as_ascii(), blob_as_bigint();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT blob_as_boolean(), blob_as_counter(), blob_as_date(), blob_as_decimal();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT blob_as_double(), blob_as_duration(), blob_as_float(), blob_as_inet();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT blob_as_int(), blob_as_smallint(), blob_as_text(), blob_as_time();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT blob_as_timestamp(), blob_as_timeuuid(), blob_as_tinyint(), blob_as_uuid();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT blob_as_varchar(), blob_as_varint(), boolean_as_blob(), cast(), collection_avg();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT collection_count(), collection_max(), collection_min(), collection_sum(), count();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT counter_as_blob(), current_date(), current_time(), current_timestamp();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT current_timeuuid(), date_as_blob(), decimal_as_blob(), double_as_blob();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT duration_as_blob(), entries(), exp(), expr(), float_as_blob(), floor();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT format_bytes(), format_time(), from_json(), fromjson(), full(), inet_as_blob();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT int_as_blob(), json(), keys(), length(), log(), log10(), map_keys(), map_values();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT mask_default(), mask_hash(), mask_inner(), mask_null(), mask_outer();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT mask_replace(), max(), max_timeuuid(), maxtimeuuid(), maxwritetime(), min();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT min_timeuuid(), mintimeuuid(), now(), octet_length(), regexp(), round();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT similarity_cosine(), similarity_dot_product(), similarity_euclidean();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT smallint_as_blob(), sum(), text_as_blob(), time_as_blob(), timestamp_as_blob();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT timeuuid_as_blob(), tinyint_as_blob(), to_date(), to_json(), to_timestamp();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT to_unix_timestamp(), todate(), tojson(), token(), totimestamp(), tounixtimestamp();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT ttl(), uuid(), uuid_as_blob(), values(), varchar_as_blob(), varint_as_blob();
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - variable.function
SELECT writetime();
--     ^^^^^^^^^^^ - variable.function

-- ----------------------------------------------------------------------------
-- SET statements
-- ----------------------------------------------------------------------------

-- SET ROLE <role specification> (no statement of this dialect)
SET ROLE NONE;
-- <- meta.statement.set.sql
--^^^^^^^^^^^ meta.statement.set.sql
--           ^ - meta.statement
--  ^^^^ - variable.parameter

-- SET SCHEMA <value specification> (no statement of this dialect)
SET SCHEMA 's';
-- <- meta.statement.set.sql - meta.string
--^^^^^^^^^ meta.statement.set.sql - meta.string
--         ^^^ meta.statement.set.sql meta.string.sql
--            ^ - meta.statement - meta.string
--  ^^^^^^ - variable.parameter

-- SET TRANSACTION <transaction characteristics> (no statement of this dialect)
SET TRANSACTION READ ONLY;
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--  ^^^^^^^^^^^ - keyword
--              ^^^^ - constant

-- ----------------------------------------------------------------------------
-- SOURCE statements
-- ----------------------------------------------------------------------------

-- no CQL statement, but a command of cqlsh: SOURCE <file name>
SOURCE './myscript.cql';
-- <- - meta.statement - meta.string - keyword
--^^^^^ - meta.statement - meta.string
--     ^^^^^^^^^^^^^^^^ meta.string.sql - meta.statement
--                     ^ - meta.statement - meta.string
--^^^^ - keyword

-- ----------------------------------------------------------------------------
-- TRUNCATE statements
-- ----------------------------------------------------------------------------

-- TRUNCATE <table name>
TRUNCATE table1;
-- <- meta.statement.truncate.sql
--^^^^^^^^^^^^^ meta.statement.truncate.sql
--             ^ - meta.statement
-- ^^^^^ keyword.other.verb.sql
--       ^^^^^^ variable.name.table
--             ^ punctuation.terminator.statement

-- TRUNCATE TABLE <table name>
TRUNCATE TABLE t;
-- <- meta.statement.truncate.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^ meta.statement.truncate.sql
--              ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^ keyword.other.noun.sql
--             ^ variable.name.table.sql
--              ^ punctuation.terminator.statement.sql

-- TRUNCATE TABLE
TRUNCATE TABLE;
-- <- meta.statement.truncate.sql keyword.other.verb.sql
--^^^^^^^^^^^^ meta.statement.truncate.sql
--            ^ - meta.statement
--^^^^^^ keyword.other.verb.sql
--       ^^^^^ keyword.other.noun.sql
--            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

-- UPDATE <table name> USING TTL <integer> SET <assignment> WHERE <where clause>
UPDATE cycling.calendar
-- <- meta.statement.update.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.verb.sql
--     ^^^^^^^ variable.name.database.sql
--            ^ punctuation.accessor.dot.sql
--             ^^^^^^^^ variable.name.table.sql
USING TTL 300
-- <- meta.statement.update.sql keyword.other.sql
--^^^^^^^^^^^ meta.statement.update.sql
--^^^ keyword.other.sql
--    ^^^ variable.parameter.sql
--        ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
SET race_name = 'dummy'
-- <- meta.statement.update.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^ meta.statement.update.sql - meta.string
--              ^^^^^^^ meta.statement.update.sql meta.string.sql
--  ^^^^^^^^^ variable.name.column.sql
--            ^ keyword.operator.assignment.sql
--              ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--               ^^^^^ string.quoted.single.sql
--                    ^ string.quoted.single.sql punctuation.definition.string.end.sql
WHERE race_id = 200
-- <- meta.statement.update.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^ keyword.other.sql
--    ^^^^^^^ variable.name.column.sql
--            ^ keyword.operator.comparison.sql
--              ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
  AND race_start_date = '2015-05-27'
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.string
--                      ^^^^^^^^^^^^ meta.statement.update.sql meta.string.sql
--^^^ keyword.operator.logical.sql
--    ^^^^^^^^^^^^^^^ variable.name.column.sql
--                    ^ keyword.operator.comparison.sql
--                      ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^^^^^^^^^^ string.quoted.single.sql
--                                 ^ string.quoted.single.sql punctuation.definition.string.end.sql
  AND race_end_date = '2015-05-27';
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.string
--                    ^^^^^^^^^^^^ meta.statement.update.sql meta.string.sql
--                                ^ - meta.statement
--^^^ keyword.operator.logical.sql
--    ^^^^^^^^^^^^^ variable.name.column.sql
--                  ^ keyword.operator.comparison.sql
--                    ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^^^^^^^^^^ string.quoted.single.sql
--                               ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.terminator.statement.sql

-- UPDATE <table name> USING TTL <bind marker> AND TIMESTAMP <bind marker>
--   SET <assignment> WHERE <where clause>
UPDATE t USING TTL ? AND TIMESTAMP :ts SET a = 1 WHERE b = 2;
-- <- meta.statement.update.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                                          ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.table.sql
--       ^^^^^ keyword.other.sql
--             ^^^ variable.parameter.sql
--                 ^ variable.parameter.sql
--                   ^^^ keyword.operator.logical.sql
--                       ^^^^^^^^^ variable.parameter.sql
--                                 ^ variable.parameter.sql punctuation.definition.variable.cql
--                                  ^^ variable.parameter.sql
--                                     ^^^ keyword.other.verb.sql
--                                         ^ variable.name.column.sql
--                                           ^ keyword.operator.assignment.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                               ^^^^^ keyword.other.sql
--                                                     ^ variable.name.column.sql
--                                                       ^ keyword.operator.comparison.sql
--                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                          ^ punctuation.terminator.statement.sql

-- UPDATE <table name> SET <column name> = <column name> + <list literal> ,
--   <column name> = <column name> - <set literal> WHERE <where clause>
UPDATE t SET l = l + [1], s = s - {'x'} WHERE a = 1;
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.brackets - meta.string
--^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.brackets - meta.string
--                   ^^^ meta.statement.update.sql meta.brackets.cql - meta.string
--                      ^^^^^^^^^^ meta.statement.update.sql - meta.brackets - meta.braces - meta.string
--                                ^ meta.statement.update.sql meta.braces.cql - meta.string
--                                 ^^^ meta.statement.update.sql meta.braces.cql meta.string.sql
--                                    ^ meta.statement.update.sql meta.braces.cql - meta.string
--                                     ^^^^^^^^^^^^ meta.statement.update.sql - meta.braces - meta.string
--                                                 ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.table.sql
--       ^^^ keyword.other.verb.sql
--           ^ variable.name.column.sql
--             ^ keyword.operator.assignment.sql
--               ^ variable.name.column.sql
--                 ^ keyword.operator.arithmetic.sql
--                   ^ punctuation.section.brackets.begin.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.section.brackets.end.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^ variable.name.column.sql
--                          ^ keyword.operator.assignment.sql
--                            ^ variable.name.column.sql
--                              ^ keyword.operator.arithmetic.sql
--                                ^ punctuation.section.braces.begin.sql
--                                 ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ string.quoted.single.sql
--                                   ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                                    ^ punctuation.section.braces.end.sql
--                                      ^^^^^ keyword.other.sql
--                                            ^ variable.name.column.sql
--                                              ^ keyword.operator.comparison.sql
--                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^ punctuation.terminator.statement.sql

-- UPDATE <table name> SET <column name> = <term>
update blah.table
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.verb.sql
--     ^^^^ variable.name.database.sql
--         ^ punctuation.accessor.dot.sql
--          ^^^^^ variable.name.table
set x = 4
-- <- meta.statement.update.sql
--^^^^^^^ meta.statement.update.sql
--^ keyword.other.verb.sql
--  ^ variable.name.column
--    ^ keyword.operator
--      ^ meta.number.integer.decimal constant.numeric.value

-- UPDATE <table name> USING TIMESTAMP <integer> AND TTL <integer> SET <assignment>
--   WHERE <where clause> IF EXISTS
UPDATE t USING TIMESTAMP 1 AND TTL 2 SET b = 3 WHERE a = 1 IF EXISTS;
-- <- meta.statement.update.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.table.sql
--       ^^^^^ keyword.other.sql
--             ^^^^^^^^^ variable.parameter.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^^^ keyword.operator.logical.sql
--                             ^^^ variable.parameter.sql
--                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^^^ keyword.other.verb.sql
--                                       ^ variable.name.column.sql
--                                         ^ keyword.operator.assignment.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^^^ keyword.other.sql
--                                                   ^ variable.name.column.sql
--                                                     ^ keyword.operator.comparison.sql
--                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^^ keyword.control.conditional.if.sql
--                                                            ^^^^^^ support.function.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- UPDATE <table name> SET <column name> [ <term> ] = <term> WHERE <where clause>
--   IF <condition> AND <condition>
UPDATE t SET m['k'] = 'v' WHERE a = 1 IF b = 2 AND c = 3;
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.brackets - meta.string
--^^^^^^^^^^^^ meta.statement.update.sql - meta.brackets - meta.string
--            ^ meta.statement.update.sql meta.brackets.cql - meta.string
--             ^^^ meta.statement.update.sql meta.brackets.cql meta.string.sql
--                ^ meta.statement.update.sql meta.brackets.cql - meta.string
--                 ^^^ meta.statement.update.sql - meta.brackets - meta.string
--                    ^^^ meta.statement.update.sql meta.string.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.string
--                                                      ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.table.sql
--       ^^^ keyword.other.verb.sql
--           ^ variable.name.column.sql
--            ^ punctuation.section.brackets.begin.sql
--             ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^ string.quoted.single.sql
--               ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                ^ punctuation.section.brackets.end.sql
--                  ^ keyword.operator.assignment.sql
--                    ^ string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^ string.quoted.single.sql
--                      ^ string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^^^^^ keyword.other.sql
--                              ^ variable.name.column.sql
--                                ^ keyword.operator.comparison.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^^ keyword.control.conditional.if.sql
--                                       ^ variable.name.column.sql
--                                         ^ keyword.operator.comparison.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^ keyword.operator.logical.sql
--                                                 ^ variable.name.column.sql
--                                                   ^ keyword.operator.comparison.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.terminator.statement.sql

-- UPDATE <table name> USING TTL <integer> SET <assignment>
UPDATE t USING
-- <- meta.statement.update.sql keyword.other.verb.sql
--^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.verb.sql
--     ^ variable.name.table.sql
--       ^^^^^ keyword.other.sql
  TTL 1 SET a = 1;
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^ meta.statement.update.sql
--               ^ - meta.statement
--^^^ variable.parameter.sql
--    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^^^ keyword.other.verb.sql
--          ^ variable.name.column.sql
--            ^ keyword.operator.assignment.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.terminator.statement.sql

-- UPDATE <table name> SET <assignment> (unterminated) USE <keyspace name>
UPDATE t SET a = 1
-- <- meta.statement.update.sql keyword.other.verb.sql
--^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.verb.sql
--     ^ variable.name.table.sql
--       ^^^ keyword.other.verb.sql
--           ^ variable.name.column.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
USE ks;
-- <- meta.statement.use.sql keyword.other.verb.sql
--^^^^ meta.statement.use.sql
--    ^ - meta.statement
--^ keyword.other.verb.sql
--  ^^ variable.name.database.sql
--    ^ punctuation.terminator.statement.sql

-- UPDATE ... SET <column name> = { <bind marker> : <bind marker> , ... } , <column name> = { <bind marker> , ... }
UPDATE t SET a = {:k : :v, 'x': :y, z: :w, b:c}, d = {:e, :f};
-- <- meta.statement.update.sql - meta.braces
--^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.braces
--               ^^^^^^^^^^ meta.statement.update.sql meta.braces.cql - meta.string
--                         ^^^ meta.statement.update.sql meta.braces.cql meta.string.sql
--                            ^^^^^^ meta.statement.update.sql meta.braces.cql - meta.string - meta.mapping.key
--                                  ^ meta.statement.update.sql meta.braces.cql meta.mapping.key.cql - meta.string
--                                   ^^^^^^ meta.statement.update.sql meta.braces.cql - meta.mapping.key - meta.string
--                                         ^ meta.statement.update.sql meta.braces.cql meta.mapping.key.cql - meta.string
--                                          ^ meta.statement.update.sql meta.braces.cql - meta.mapping.key - meta.string
--                                           ^ meta.statement.update.sql meta.braces.cql meta.mapping.key.cql - meta.string
--                                            ^ meta.statement.update.sql meta.braces.cql - meta.mapping.key - meta.string
--                                             ^^^^^^ meta.statement.update.sql - meta.braces
--                                                   ^^^^^^^^ meta.statement.update.sql meta.braces.cql
--                                                           ^ - meta.statement - meta.braces
--                ^^ variable.parameter.sql
--                   ^ punctuation.separator.key-value.sql
--                     ^^ variable.parameter.sql
--                              ^^ variable.parameter.sql
--                                     ^^ variable.parameter.sql
--                                          ^^ - variable.parameter
--                                                    ^^ variable.parameter.sql
--                                                        ^^ variable.parameter.sql

-- UPDATE ... SET <column name> = { , : } (incomplete)
UPDATE t SET a = {'x': , 'y': };
-- <- meta.statement.update.sql - meta.braces
--^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.braces
--               ^ meta.statement.update.sql meta.braces.cql - meta.string
--                ^^^ meta.statement.update.sql meta.braces.cql meta.string.sql
--                   ^^^^ meta.statement.update.sql meta.braces.cql - meta.string
--                       ^^^ meta.statement.update.sql meta.braces.cql meta.string.sql
--                          ^^^ meta.statement.update.sql meta.braces.cql - meta.string
--                             ^ - meta.statement - meta.braces
--                     ^ punctuation.separator.sequence.sql
--                          ^ punctuation.separator.key-value.sql
--                            ^ punctuation.section.braces.end.sql

-- UPDATE ... SET <column name> = { <quoted bind marker> : <quoted bind marker> }
UPDATE t SET a = {:"K" : :"V", "c":"d"};
-- <- meta.statement.update.sql - meta.braces
--^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.braces
--               ^^^^^^^^^^^^^^ meta.statement.update.sql meta.braces.cql - meta.mapping.key
--                             ^^^ meta.statement.update.sql meta.braces.cql meta.mapping.key.cql
--                                ^ meta.statement.update.sql meta.braces.cql - meta.mapping.key
--                                 ^^^ meta.statement.update.sql meta.braces.cql meta.mapping.key.cql
--                                    ^ meta.statement.update.sql meta.braces.cql - meta.mapping.key
--                                     ^ - meta.statement - meta.braces
--                ^^^^ variable.parameter.sql
--                ^ punctuation.definition.variable.cql
--                       ^^^^ variable.parameter.sql
--                                ^ punctuation.separator.key-value.sql
--                                 ^^^ - variable.parameter

-- <list literal> ::= [ [ <term> [ , ... ] ] ]  (missing bracket)
UPDATE t SET a = [1, 2; SELECT b FROM t;
-- <- meta.statement.update.sql - meta.brackets
--^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.brackets
--               ^^^^^ meta.statement.update.sql meta.brackets.cql
--                    ^^ - meta.statement - meta.brackets
--                      ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.brackets
--                                     ^ - meta.statement
--                    ^ punctuation.terminator.statement.sql
--                      ^^^^^^ keyword.other.verb.sql

-- <set literal> ::= { [ <term> [ , ... ] ] }  (missing brace)
UPDATE t SET a = {1, 2; SELECT b FROM t;
-- <- meta.statement.update.sql - meta.braces
--^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.braces
--               ^^^^^ meta.statement.update.sql meta.braces.cql
--                    ^^ - meta.statement - meta.braces
--                      ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.braces
--                                     ^ - meta.statement
--                    ^ punctuation.terminator.statement.sql
--                      ^^^^^^ keyword.other.verb.sql

-- UPDATE <table name> SET <column name> = <integer> * <integer> WHERE <column name> = ( <integer> ) * <integer> ;
UPDATE t SET a = 2 * 3 WHERE b = (4) * 5;
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.group
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.group
--                               ^^^ meta.statement.update.sql meta.group.sql
--                                  ^^^^ meta.statement.update.sql - meta.group
--                                      ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.table.sql
--       ^^^ keyword.other.verb.sql
--           ^ variable.name.column.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ keyword.operator.arithmetic.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^^^^^ keyword.other.sql
--                           ^ variable.name.column.sql
--                             ^ keyword.operator.comparison.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                   ^ keyword.operator.arithmetic.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.terminator.statement.sql

-- UPDATE <table name> SET <column name> = <integer> % <integer> , <column name> = <column name> % <function call> WHERE <column name> = <integer> ;
UPDATE t SET a = 7 % 3, b = c % f(2 % 1) WHERE d = 1;
-- <- meta.statement.update.sql keyword.other.verb.sql - meta.function-call
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.function-call
--                              ^ meta.statement.update.sql meta.function-call.identifier.sql - meta.group
--                               ^^^^^^^ meta.statement.update.sql meta.function-call.arguments.sql meta.group.sql
--                                      ^^^^^^^^^^^^ meta.statement.update.sql - meta.function-call - meta.group
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.sql
--     ^ variable.name.table.sql
--       ^^^ keyword.other.verb.sql
--           ^ variable.name.column.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ keyword.operator.arithmetic.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^ variable.name.column.sql
--                        ^ keyword.operator.assignment.sql
--                          ^ variable.name.column.sql
--                            ^ keyword.operator.arithmetic.sql
--                              ^ variable.function.sql
--                               ^ punctuation.section.arguments.begin.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ keyword.operator.arithmetic.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.section.arguments.end.sql
--                                       ^^^^^ keyword.other.sql
--                                             ^ variable.name.column.sql
--                                               ^ keyword.operator.comparison.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql

-- UPDATE <table name> SET <column name> = <value expression> [ , ... ] (reserved words are no column names)
UPDATE t SET allow = 1, b = 2, allow = 3;
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                      ^ - meta.statement
--           ^^^^^ keyword.other.sql
--                      ^ variable.name.column.sql
--                             ^^^^^ keyword.other.sql

-- UPDATE <table name> SET ( <column name> , <qualifier> . <column name> ) = <row value> (reserved words are no names)
UPDATE t SET (allow, allow.a) = (1, 2);
-- <- meta.statement.update.sql - meta.group
--^^^^^^^^^^^ meta.statement.update.sql - meta.group
--           ^^^^^^^^^^^^^^^^ meta.statement.update.sql meta.group.sql
--                           ^^^ meta.statement.update.sql - meta.group
--                              ^^^^^^ meta.statement.update.sql meta.group.sql
--                                    ^ - meta.statement - meta.group
--            ^^^^^ keyword.other.sql
--                   ^^^^^ keyword.other.sql
--                         ^ variable.name.column.sql

-- UPDATE <table name> SET : ONLY is a name
UPDATE only SET a = 1;
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                   ^ - meta.statement
--     ^^^^ variable.name.table.sql
--          ^^^ keyword.other.verb.sql

-- ----------------------------------------------------------------------------
-- USE statements
-- ----------------------------------------------------------------------------

-- USE
USE;
-- <- meta.statement.use.sql keyword.other.verb.sql
--^ meta.statement.use.sql
-- ^ - meta.statement
--^ keyword.other.verb.sql
-- ^ punctuation.terminator.statement.sql
