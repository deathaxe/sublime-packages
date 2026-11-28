-- SYNTAX TEST "Packages/SQL/Cassandra.sublime-syntax"

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

ALTER TABLE someentity_by_somefield add usefulfield text;
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                                      ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
--                                  ^^^ keyword.other.ddl
--                                      ^^^^^^^^^^^ meta.column-name
--                                                  ^^^^ storage.type
--                                                      ^ punctuation.terminator.statement

ALTER TABLE someentity_by_somefield
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
    add usefulfield text;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                      ^ - meta.statement
--  ^^^ keyword.other.ddl
--      ^^^^^^^^^^^ meta.column-name
--                  ^^^^ storage.type
--                      ^ punctuation.terminator.statement

ALTER TABLE someentity_by_somefield
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
    DROP unnecessaryfield;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                       ^ - meta.statement
--  ^^^^ keyword.other.ddl
--       ^^^^^^^^^^^^^^^^ meta.column-name
--                       ^ punctuation.terminator.statement

-- ----------------------------------------------------------------------------
-- COPY statements
-- ----------------------------------------------------------------------------

COPY table1 (column1, column2, column3) FROM 'table1data.csv'
-- <- meta.statement.copy.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.copy.sql
-- ^ keyword.other.dml
--   ^^^^^^ meta.table-name
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--          ^ punctuation.section.group.begin
--           ^^^^^^^ meta.column-name
--                  ^ punctuation.separator.sequence
--                    ^^^^^^^ meta.column-name
--                           ^ punctuation.separator.sequence
--                             ^^^^^^^ meta.column-name
--                                    ^ punctuation.section.group.end
--                                      ^^^^ keyword.other
--                                           ^^^^^^^^^^^^^^^^ string.quoted.single
--                                           ^ punctuation.definition.string.begin
--                                                          ^ punctuation.definition.string.end
WITH HEADER=true;
-- <- meta.statement.copy.sql meta.clause.with.sql
--^^^^^^^^^^^^^^ meta.statement.copy.sql meta.clause.with.sql
--              ^ - meta.statement - meta.clause.with
-- ^ keyword.other
--   ^^^^^^ string.unquoted
--         ^ keyword.operator
--          ^^^^ constant.language.boolean.true
--              ^ punctuation.terminator.statement

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

CREATE INDEX user_state
-- <- meta.statement.create.sql keyword.other.ddl
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl
--     ^^^^^ keyword.other
--           ^^^^^^^^^^ entity.name.struct.index.sql
   ON myschema.users (state);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                          ^ - meta.statement
-- ^^ keyword.other
--    ^^^^^^^^^^^^^^ meta.table-name
--                   ^ punctuation.section.group.begin
--                    ^^^^^ meta.column-name
--                         ^ punctuation.section.group.end
--                          ^ punctuation.terminator.statement

CREATE INDEX ON myschema.users (zip);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                  ^ - meta.statement
-- ^^^ keyword.other.ddl
--     ^^^^^ keyword.other
--           ^^ keyword.other
--              ^^^^^^^^^^^^^^ meta.table-name
--                             ^ punctuation.section.group.begin
--                              ^^^ meta.column-name
--                                 ^ punctuation.section.group.end
--                                  ^ punctuation.terminator.statement.sql

CREATE INDEX todo_dates ON users (KEYS(todo));
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                           ^ - meta.statement
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.struct.index.sql
--                      ^^ keyword.other.sql
--                               ^ punctuation.section.group.begin
--                                ^^^^ meta.function-call support.function.scalar
--                                    ^ punctuation.section.arguments.begin
--                                     ^^^^ meta.column-name
--                                         ^ punctuation.section.arguments.end
--                                          ^ punctuation.section.group.end
--                                           ^ punctuation.terminator.statement.sql

CREATE INDEX entries_idx ON race (ENTRIES(race_wins));
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                   ^ - meta.statement
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^ entity.name.struct.index.sql
--                       ^^ keyword.other.sql
--                               ^ punctuation.section.group.begin
--                                ^^^^^^^ meta.function-call support.function.scalar
--                                       ^ punctuation.section.arguments.begin
--                                        ^^^^^^^^^ meta.column-name
--                                                 ^ punctuation.section.arguments.end
--                                                  ^ punctuation.section.group.end
--                                                   ^ punctuation.terminator.statement.sql

CREATE INDEX rnumbers_idx ON cycling.race_starts (FULL(rnumbers));
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                               ^ - meta.statement
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^^ entity.name.struct.index.sql
--                        ^^ keyword.other.sql
--                                               ^ punctuation.section.group.begin
--                                                ^^^^ meta.function-call support.function.scalar
--                                                    ^ punctuation.section.arguments.begin
--                                                     ^^^^^^^^ meta.column-name
--                                                             ^ punctuation.section.arguments.end
--                                                              ^ punctuation.section.group.end
--                                                               ^ punctuation.terminator.statement.sql

CREATE INDEX i ON t (b);
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                     ^ - meta.statement
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.index.sql
--             ^^ keyword.other.sql
--                ^ meta.table-name.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^ meta.column-name.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE KEYSPACE statements
-- ----------------------------------------------------------------------------

CREATE KEYSPACE killrvideo WITH replication = {'class':'SimpleStrategy', 'replication_factor' : 1};
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                                                                ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.ddl
--     ^^^^^^^^ keyword.other
--              ^^^^^^^^^^ entity.name.struct.other
--                         ^^^^ keyword.other
--                              ^^^^^^^^^^^ string.unquoted.cql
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

CREATE KEYSPACE k WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                                                       ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
--                ^^^^ keyword.other.sql
--                     ^^^^^^^^^^^ string.unquoted.cql
--                                 ^ keyword.operator.assignment.sql
--                                   ^ punctuation.section.braces.begin.cql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^ punctuation.separator.key-value.cql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                             ^ punctuation.separator.sequence.sql
--                                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                ^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                   ^ punctuation.separator.key-value.cql
--                                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                      ^ punctuation.section.braces.end.cql
--                                                                                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE MATERIALIZED VIEW statements
-- ----------------------------------------------------------------------------

CREATE MATERIALIZED VIEW IF NOT EXISTS foo_by_bar AS
-- <- meta.statement.create.sql keyword.other.ddl
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl
--     ^^^^^^^^^^^^ keyword.other.ddl
--                  ^^^^ keyword.other.ddl
--                       ^^ keyword.control.conditional.if
--                          ^^^ keyword.operator.logical
--                              ^^^^^^ keyword.operator.logical
--                                     ^^^^^^^^^^ entity.name.struct.other
--                                                ^^ keyword.operator.assignment.as.sql
    SELECT *
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql - meta.statement.select
--  ^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.dml
--         ^ constant.other.wildcard.asterisk
    FROM foo
-- <- meta.statement.create.sql meta.statement.select.sql
--^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^ meta.table-name.sql
    WHERE bar IS NOT NULL
-- <- meta.statement.create.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^ meta.column-name.sql
--            ^^ keyword.operator.comparison.sql
--               ^^^ keyword.operator.logical.sql
--                   ^^^^ constant.language.null.sql
    PRIMARY KEY (foo_id, bar_id)
-- <- meta.statement.create.sql meta.statement.select.sql
--^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--  ^^^^^^^^^^^ storage.modifier
--              ^^^^^^^^^^^^^^^^ meta.group
--              ^ punctuation.section.group.begin
--               ^^^^^^ meta.column-name
--                     ^ punctuation.separator.sequence
--                       ^^^^^^ meta.column-name
--                             ^ punctuation.section.group.end
    WITH comment = 'allow querying by relationship more easily';
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql - meta.clause.with
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                             ^ - meta.statement - meta.clause.with
--  ^^^^ keyword.other
--       ^^^^^^^ string.unquoted
--               ^ keyword.operator
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single
--                                                             ^ punctuation.terminator.statement

CREATE MATERIALIZED VIEW mv AS SELECT * FROM t WHERE a IS NOT NULL AND b IS NOT NULL PRIMARY KEY (b, a);
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                                                                                   ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--                                                                                                     ^ - meta.statement
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^^^ keyword.other.ddl.sql
--                       ^^ entity.name.struct.other.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^ keyword.other.dml.sql
--                                    ^ constant.other.wildcard.asterisk.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                             ^^^^^ keyword.other.dml.sql
--                                                   ^ meta.column-name.sql
--                                                     ^^ keyword.operator.comparison.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^^^^ constant.language.null.sql
--                                                                 ^^^ keyword.operator.logical.sql
--                                                                     ^ meta.column-name.sql
--                                                                       ^^ keyword.operator.comparison.sql
--                                                                          ^^^ keyword.operator.logical.sql
--                                                                              ^^^^ constant.language.null.sql
--                                                                                   ^^^^^^^ storage.modifier.cql
--                                                                                           ^^^ storage.modifier.cql
--                                                                                               ^ punctuation.section.group.begin.sql
--                                                                                                ^ meta.column-name.sql
--                                                                                                 ^ punctuation.separator.sequence.sql
--                                                                                                   ^ meta.column-name.sql
--                                                                                                    ^ punctuation.section.group.end.sql
--                                                                                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE ROLE statements
-- ----------------------------------------------------------------------------

CREATE ROLE r WITH PASSWORD = 'x' AND LOGIN = true;
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^^^ string.unquoted.cql
--                          ^ keyword.operator.assignment.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^^^^^ string.unquoted.cql
--                                          ^ keyword.operator.assignment.sql
--                                            ^^^^ constant.language.boolean.true.sql
--                                                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS userpermissions_by_userid (
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create
-- ^^^ keyword.other.ddl
--     ^^^^^ keyword.other.ddl
--           ^^ keyword.control.conditional.if
--              ^^^ keyword.operator.logical
--                  ^^^^^^ keyword.operator.logical
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^ entity.name.struct
--                                                   ^ meta.group.table-columns punctuation.section.group.begin
    userid uuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^ meta.statement.create meta.group.table-columns
--  ^^^^^^ meta.column-name
--         ^^^^ storage.type
--             ^ punctuation.separator.sequence
    permissions frozen<set<text>>,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create meta.group.table-columns
--  ^^^^^^^^^^^ meta.column-name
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.create meta.group.table-columns
--  ^^^^^^^^^^^ storage.modifier
--             ^ meta.group punctuation.section.group.begin
--              ^^^^^^ meta.group.partition-key meta.column-name
--                    ^ meta.group.partition-key punctuation.section.group.end
);
-- <- meta.statement.create.sql punctuation.section.group.end

CREATE TABLE IF NOT EXISTS test_by_userid_otherid (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                                                ^ punctuation.section.group.begin.sql
    userid uuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    other_id uuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^^^^ storage.type.sql
--               ^ punctuation.separator.sequence.sql
    test text,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
    PRIMARY KEY(userid, other_id)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ storage.modifier
--             ^ punctuation.section.group.begin
--              ^^^^^^ meta.group.partition-key meta.column-name
--                    ^^^^^^^^^^^ - meta.group.partition-key
--                    ^ meta.group punctuation.separator.sequence
--                      ^^^^^^^^ meta.group.table-columns meta.group meta.column-name
--                              ^ punctuation.section.group.end
);
-- <- meta.statement.create.sql punctuation.section.group.end
CREATE TABLE IF NOT EXISTS test_by_userid_otherid (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                                                ^ punctuation.section.group.begin.sql
    userid uuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    other_id uuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^^^^ storage.type.sql
--               ^ punctuation.separator.sequence.sql
    test text,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
    PRIMARY KEY ((userid), other_id)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ storage.modifier
--              ^ punctuation.section.group.begin
--               ^^^^^^^^ meta.group.partition-key
--               ^ punctuation.section.group.begin
--                ^^^^^^ meta.column-name
--                      ^ punctuation.section.group.end
--                       ^^^^^^^^^^^ - meta.group.partition-key
--                       ^ punctuation.separator.sequence
--                         ^^^^^^^^ meta.group.table-columns meta.group meta.column-name
--                                 ^ punctuation.section.group.end
);
-- <- meta.statement.create.sql punctuation.section.group.end
CREATE TABLE IF NOT EXISTS test_by_userid_otherid (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                                                ^ punctuation.section.group.begin.sql
    userid uuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    other_id timeuuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name
--           ^^^^^^^^ storage.type
--                   ^ punctuation.separator.sequence
    test int,
-- <- meta.statement.create.sql
--^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^ storage.type.sql
--          ^ punctuation.separator.sequence.sql
    PRIMARY KEY ((userid, other_id), test)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ storage.modifier
--              ^ punctuation.section.group.begin
--               ^^^^^^^^^^^^^^^^^^ meta.group.partition-key
--               ^ punctuation.section.group.begin
--                ^^^^^^ meta.column-name
--                      ^ punctuation.separator.sequence
--                        ^^^^^^^^ meta.column-name
--                                ^ punctuation.section.group.end
--                                 ^^^^^^^^ - meta.group.partition-key
--                                 ^ punctuation.separator.sequence
--                                   ^^^^ meta.group.table-columns meta.group meta.column-name
--                                       ^ punctuation.section.group.end
);
-- <- meta.statement.create.sql punctuation.section.group.end

CREATE TABLE IF NOT EXISTS date_by_userid (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                                        ^ punctuation.section.group.begin.sql
    userid uuid PRIMARY KEY,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create meta.group.table-columns
--  ^^^^^^ meta.column-name
--         ^^^^ storage.type
--              ^^^^^^^^^^^ storage.modifier
--                         ^ punctuation.separator.sequence
    `date` timestamp
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ meta.column-name
--         ^^^^^^^^^ storage.type
);
-- <- meta.statement.create.sql punctuation.section.group.end.sql

CREATE TABLE IF NOT EXISTS someentity_by_somefield (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                                                 ^ punctuation.section.group.begin.sql
    entityid uuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^^^^ storage.type.sql
--               ^ punctuation.separator.sequence.sql
    datecreated timestamp,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^^^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
    somefield int,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--            ^^^ storage.type.sql
--               ^ punctuation.separator.sequence.sql
    anotherfield text
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--               ^^^^ storage.type.sql
PRIMARY KEY (entityid, datecreated, somefield)
-- <- meta.statement.create.sql storage.modifier.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^^ storage.modifier.sql
--      ^^^ storage.modifier.sql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^^^ meta.column-name.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^^^^^ meta.column-name.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^^^^^^^^^ meta.column-name.sql
--                                           ^ punctuation.section.group.end.sql
) WITH CLUSTERING ORDER BY (datecreated DESC, somefield ASC);
-- <- meta.statement.create.sql punctuation.section.group.end.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                          ^ - meta.statement - meta.clause.with
-- ^^^ keyword.other
--     ^^^^^^^^^^ storage.modifier.cql
--                ^^^^^ keyword.other.dml.sql
--                      ^^ keyword.other.dml.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--                         ^ punctuation.section.group.begin
--                          ^^^^^^^^^^^ meta.column-name
--                                      ^^^^ keyword.other.order
--                                          ^ punctuation.separator.sequence
--                                            ^^^^^^^^^ meta.column-name
--                                                      ^^^ keyword.other.order
--                                                         ^ punctuation.section.group.end
--                                                          ^ punctuation.terminator.statement

-- https://docs.datastax.com/en/cql-oss/3.x/cql/cql_reference/cqlCreateIndex.html
CREATE TABLE myschema.users (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^ entity.name.struct.table.sql
--                   ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--                    ^^^^^ entity.name.struct.table.sql
--                          ^ punctuation.section.group.begin.sql
   userID uuid,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--        ^^^^ storage.type.sql
--            ^ punctuation.separator.sequence.sql
   fname text,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
   lname text,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
   email text,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
   address text,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
   zip int,
-- <- meta.statement.create.sql
--^^^^^^^^^ meta.statement.create.sql
-- ^^^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^ storage.type.sql
--        ^ punctuation.separator.sequence.sql
   state text,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^ storage.type.sql
--           ^ punctuation.separator.sequence.sql
   PRIMARY KEY (userID)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^ storage.modifier.cql
--         ^^^ storage.modifier.cql
--             ^ punctuation.section.group.begin.cql
--              ^^^^^^ meta.column-name.sql
--                    ^ punctuation.section.group.end.cql
 );
-- <- meta.statement.create.sql
--^ - meta.statement
--^ punctuation.terminator.statement.sql

CREATE TABLE t (a int, b text, PRIMARY KEY ((a), b)) WITH CLUSTERING ORDER BY (b DESC);
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                                                    ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                       ^^^^ storage.type.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^^^^ storage.modifier.cql
--                                     ^^^ storage.modifier.cql
--                                         ^ punctuation.section.group.begin.cql
--                                          ^ punctuation.section.group.begin.cql
--                                           ^ meta.column-name.sql
--                                            ^ punctuation.section.group.end.cql
--                                             ^ punctuation.separator.sequence.cql
--                                               ^ meta.column-name.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.section.group.end.sql
--                                                   ^^^^ keyword.other.sql
--                                                        ^^^^^^^^^^ storage.modifier.cql
--                                                                   ^^^^^ keyword.other.dml.sql
--                                                                         ^^ keyword.other.dml.sql
--                                                                            ^ punctuation.section.group.begin.sql
--                                                                             ^ meta.column-name.sql
--                                                                               ^^^^ keyword.other.order.sql
--                                                                                   ^ punctuation.section.group.end.sql
--                                                                                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TYPE statements
-- ----------------------------------------------------------------------------

CREATE TYPE user_defined_type (
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl
--     ^^^^ keyword.other
--          ^^^^^^^^^^^^^^^^^ entity.name.type
--                            ^ meta.group punctuation.section.group.begin
    type1 timestamp,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^ meta.column-name variable.other.member.declaration
--        ^^^^^^^^^ storage.type
--                 ^ punctuation.separator.sequence
    type2 text,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--        ^^^^ storage.type.sql
--            ^ punctuation.separator.sequence.sql
    type3 counter,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^ meta.column-name
--        ^^^^^^^ storage.type
--               ^ punctuation.separator.sequence.sql
    type4 boolean,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^ meta.column-name
--        ^^^^^^^ storage.type
--               ^ punctuation.separator.sequence.sql
    type5 blob,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^ meta.column-name
--        ^^^^ storage.type
--            ^ punctuation.separator.sequence.sql
    type6 inet);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^ meta.statement.create.sql
--             ^ - meta.statement
--  ^^^^^ meta.column-name
--        ^^^^ storage.type
--            ^ punctuation.section.group.end.sql
--             ^ punctuation.terminator.statement.sql

CREATE TYPE ty (a int, b text);
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                            ^ - meta.statement
--^^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.cql
--          ^^ entity.name.type.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                       ^^^^ storage.type.sql
--                           ^ punctuation.section.group.end.sql
--                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS userpermissions_by_userid;
-- <- meta.statement.drop.sql keyword.other.ddl
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                                            ^ - meta.statement
-- ^ keyword.other.ddl
--   ^^^^^ keyword.other.ddl
--         ^^ keyword.control.conditional.if
--            ^^^^^^ keyword.operator.logical
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
--                                            ^ punctuation.terminator.statement

-- ----------------------------------------------------------------------------
-- DROP USER statements
-- ----------------------------------------------------------------------------

DROP USER iffy ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^ meta.statement.drop.sql
--             ^ - meta.statement
--   ^^^^ storage.type.sql
--        ^^^^ meta.username.sql
--             ^ punctuation.terminator.statement.sql

DROP USER IF EXISTS iffy ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                       ^ - meta.statement
--   ^^^^ storage.type.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql
--                  ^^^^ meta.username.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

insert into something_by_countrycode (someid, countrycode) values (:someid, :countrycode);
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                                                       ^ - meta.statement
-- ^^^^^^^^ keyword.other.dml
--          ^^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
--                                   ^^^^^^^^^^^^^^^^^^^^^ meta.group
--                                   ^ punctuation.section.group.begin
--                                    ^^^^^^ meta.column-name
--                                          ^ punctuation.separator.sequence
--                                            ^^^^^^^^^^^ meta.column-name
--                                                       ^ punctuation.section.group.end
--                                                         ^^^^^^ keyword.other.dml.II
--                                                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--                                                                ^ punctuation.section.group.begin
--                                                                 ^^^^^^^ variable.other.constant
--                                                                        ^ punctuation.separator.sequence
--                                                                          ^ punctuation.definition.variable
--                                                                           ^^^^^^^^^^^ variable.other.constant
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.terminator.statement

INSERT INTO something_by_someid (someid, somebool, somemap)
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^^^ meta.column-name.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^^^^^^ meta.column-name.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^^^^ meta.column-name.sql
--                                                        ^ punctuation.section.group.end.sql
VALUES (
-- <- meta.statement.insert.sql keyword.other.dml.II.sql
--^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.II.sql
--     ^ punctuation.section.group.begin.sql
    583395ca-0845-4517-b0f7-97bb0ea86b53,
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid.cql
--                                      ^ punctuation.separator.sequence.sql
    false,
-- <- meta.statement.insert.sql
--^^^^^^^^ meta.statement.insert.sql
--  ^^^^^ constant.language.boolean.false.sql
--       ^ punctuation.separator.sequence.sql
    {77a969b4-378a-4fb0-b531-83404ee3c395:{id:22f7244c-c6d7-4bd7-aeac-a886c4242cd8,sometext:'text here',empty:{}}}
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
    -- <- meta.braces.cql punctuation.section.braces.begin.cql
    --^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.braces.cql - meta.braces meta.braces
    -- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid
    --                                   ^ punctuation.separator.key-value
    --                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.braces.cql meta.braces.cql
    --                                    ^ punctuation.section.braces.begin
    --                                     ^^ meta.mapping.key string.unquoted
    --                                       ^ punctuation.separator.key-value
    --                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid
    --                                                                            ^ punctuation.separator.sequence
    --                                                                             ^^^^^^^^ meta.mapping.key string.unquoted
    --                                                                                     ^ punctuation.separator.key-value
    --                                                                                      ^^^^^^^^^^^ string.quoted.single
    --                                                                                                 ^ punctuation.separator.sequence
    --                                                                                                  ^^^^^ meta.mapping.key string.unquoted
    --                                                                                                       ^ punctuation.separator.key-value
    --                                                                                                        ^ punctuation.section.braces.begin
    --                                                                                                         ^^^ punctuation.section.braces.end
    --                                                                                                           ^ meta.braces.cql - meta.braces meta.braces
);
-- <- meta.statement.insert.sql punctuation.section.group.end.sql

INSERT INTO something_by_someid (someid, someset)
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^^^ meta.column-name.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^^^^^ meta.column-name.sql
--                                              ^ punctuation.section.group.end.sql
VALUES (22f7244c-c6d7-4bd7-aeac-a886c4242cd8,{'item1','item2','item3'});
-- <- meta.statement.insert.sql keyword.other.dml.II.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                                     ^ - meta.statement
--^^^^ keyword.other.dml.II.sql
--     ^ punctuation.section.group.begin.sql
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid.cql
--                                          ^ punctuation.separator.sequence.sql
--                                           ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.braces.cql
--                                           ^ punctuation.section.braces.begin
--                                            ^^^^^^^ string.quoted.single
--                                                   ^ punctuation.separator.sequence
--                                                    ^^^^^^^ string.quoted.single
--                                                           ^ punctuation.separator.sequence
--                                                            ^^^^^^^ string.quoted.single
--                                                                   ^ punctuation.section.braces.end
--                                                                    ^ meta.group punctuation.section.group.end
--                                                                     ^ punctuation.terminator.statement

INSERT INTO cycling.calendar (race_id, race_name, race_start_date, race_end_date)
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^ meta.table-name.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^^ meta.column-name.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^^^^^^^^^ meta.column-name.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                               ^ punctuation.separator.sequence.sql
--                                                                 ^^^^^^^^^^^^^ meta.column-name.sql
--                                                                              ^ punctuation.section.group.end.sql
VALUES (200, 'placeholder', '2015-05-27', '2015-05-27')
-- <- meta.statement.insert.sql keyword.other.dml.II.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.II.sql
--     ^ punctuation.section.group.begin.sql
--      ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^ punctuation.separator.sequence.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                         ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ punctuation.section.group.end.sql
USING TTL;
-- <- meta.statement.insert.sql
--^^^^^^^ meta.statement.insert.sql
--       ^ - meta.statement
-- ^^^^^^ keyword.other
--       ^ punctuation.terminator.statement

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

select someid, token(someid), something
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml
--     ^^^^^^ meta.column-name
--           ^ punctuation.separator.sequence
--             ^^^^^ meta.function-call support.function
--                  ^ meta.function-call meta.group punctuation.section.arguments.begin
--                   ^^^^^^ meta.function-call meta.group meta.column-name
--                         ^ meta.function-call meta.group punctuation.section.arguments.end
--                          ^ punctuation.separator.sequence
--                            ^^^^^^^^^ meta.column-name
from something_by_someid
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml
--   ^^^^^^^^^^^^^^^^^^^ meta.table-name
where token(someid) >= token(d821d7d8-8265-402e-9a72-c61ab8473ab6)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml
--    ^^^^^^^^^^^^^ meta.function-call
--    ^^^^^ support.function
--         ^^^^^^^^ meta.group
--         ^ punctuation.section.arguments.begin
--          ^^^^^^ meta.column-name
--                ^ punctuation.section.arguments.end
--                  ^^ keyword.operator.comparison
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call
--                     ^^^^^ support.function
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--                          ^ punctuation.section.arguments.begin
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid
--                                                               ^ punctuation.section.arguments.end
--                                                                ^ - meta.function-call - meta.group
and token(someid) <= token(cf0acefc-ccff-42a0-8753-65d82e9c9b0f)
-- <- meta.statement.select.sql keyword.operator.logical.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^ keyword.operator.logical.sql
--  ^^^^^ support.function.scalar.cql
--       ^ punctuation.section.arguments.begin.sql
--        ^^^^^^ meta.column-name.sql
--              ^ punctuation.section.arguments.end.sql
--                ^^ keyword.operator.comparison.sql
--                   ^^^^^ support.function.scalar.cql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.numeric.uuid.cql
--                                                             ^ punctuation.section.arguments.end.sql
limit 2000;
-- <- meta.statement.select.sql keyword.other.dml
--^^^^^^^^ meta.statement.select.sql
--        ^ - meta.statement
--^^^ keyword.other.dml
--    ^^^^ meta.number.integer.decimal constant.numeric.value
--        ^ punctuation.terminator.statement

select count(someid)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^ support.function.aggregate.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^^^^^^ meta.column-name.sql
--                 ^ punctuation.section.arguments.end.sql
from something_by_someid
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
where something = 'abc'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^ keyword.other.dml
--    ^^^^^^^^^ meta.column-name
--              ^ keyword.operator.comparison
--                ^^^^^ string.quoted.single
limit 2000
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
allow filtering;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--             ^ - meta.statement
-- ^^^^^^^^^^^^ keyword.other.dml
--             ^ punctuation.terminator.statement

select *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
from test_by_example
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^^ meta.table-name.sql
join fred -- there are no joins in CQL
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- <- - keyword
--^^ meta.column-name.sql - keyword
--   ^^^^ meta.column-name.sql

USE killrvideo;
-- <- meta.statement.use.sql keyword.context
--^^^^^^^^^^^^ meta.statement.use.sql
--            ^ - meta.statement
--^ keyword.context
--  ^^^^^^^^^^ meta.database-name
--            ^ punctuation.terminator.statement

select uuid(), now(), *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^^ meta.function-call support.function.scalar
--         ^ punctuation.section.arguments.begin.sql
--          ^ punctuation.section.arguments.end.sql
--           ^ punctuation.separator.sequence
--             ^^^ meta.function-call support.function
--                ^ punctuation.section.arguments.begin.sql
--                 ^ punctuation.section.arguments.end.sql
--                  ^ punctuation.separator.sequence
--                    ^ constant.other.wildcard.asterisk
from test_by_example;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^^ meta.table-name.sql
--                  ^ punctuation.terminator.statement.sql

SELECT album, tags
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^ meta.column-name.sql
--          ^ punctuation.separator.sequence.sql
--            ^^^^ meta.column-name.sql
FROM playlists
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
WHERE tags CONTAINS 'blues';
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                         ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^^^ meta.column-name.sql
--         ^^^^^^^^ keyword.operator.logical
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^^^ meta.string.sql string.quoted.single.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^ punctuation.terminator.statement.sql

SELECT *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM playlists
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
WHERE venue CONTAINS KEY '2014-09-22 22:00:00-0700';
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                 ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^^^^ meta.column-name.sql
--          ^^^^^^^^^^^^ keyword.operator.logical
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                 ^ punctuation.terminator.statement.sql

SELECT *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM cycling.birthday_list
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^ meta.table-name.sql
--          ^ meta.table-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^^^^^ meta.table-name.sql
WHERE blist['age'] = '23';
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                       ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^^^^ meta.column-name
--         ^^^^^^^ meta.brackets.cql
--         ^ punctuation.section.brackets.begin
--          ^^^^^ string.quoted.single
--               ^ punctuation.section.brackets.end
--                 ^ keyword.operator.comparison
--                   ^^^^ string.quoted.single
--                       ^ punctuation.terminator.statement

SELECT *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM cycling.race_starts
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^ meta.table-name.sql
--          ^ meta.table-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^^^ meta.table-name.sql
WHERE rnumbers = [39,7,14];
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^^^^^^^ meta.column-name
--             ^ keyword.operator.comparison
--               ^^^^^^^^^ meta.brackets.cql
--               ^ punctuation.section.brackets.begin
--                ^^ meta.number.integer.decimal constant.numeric.value
--                  ^ punctuation.separator.sequence
--                   ^ meta.number.integer.decimal constant.numeric.value
--                    ^ punctuation.separator.sequence
--                     ^^ meta.number.integer.decimal constant.numeric.value
--                       ^ punctuation.section.brackets.end
--                        ^ punctuation.terminator.statement

SELECT *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM ruling_stewards
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^^ meta.table-name.sql
WHERE (steward_name, king) = ('Boromir', 'Brego');
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                               ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^ meta.group punctuation.section.group.begin
--     ^^^^^^^^^^^^ meta.group meta.column-name
--                 ^ meta.group punctuation.separator.sequence
--                   ^^^^ meta.group meta.column-name
--                       ^ meta.group punctuation.section.group.end
--                         ^ keyword.operator.comparison
--                           ^ meta.group punctuation.section.group.begin
--                            ^^^^^^^^^ meta.group string.quoted.single
--                                     ^ meta.group punctuation.separator.sequence
--                                       ^^^^^^^ meta.group string.quoted.single
--                                              ^ meta.group punctuation.section.group.end
--                                               ^ punctuation.terminator.statement

SELECT WRITETIME (first_name)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml
--     ^^^^^^^^^ meta.function-call support.function
--               ^ punctuation.section.arguments.begin.sql
--                ^^^^^^^^^^ meta.column-name.sql
--                          ^ punctuation.section.arguments.end.sql
FROM users
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^ meta.table-name.sql
WHERE last_name = 'Jones';
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                       ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^^^^^^^^ meta.column-name.sql
--              ^ keyword.operator.comparison.sql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^^^^^ meta.string.sql string.quoted.single.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                       ^ punctuation.terminator.statement.sql

SELECT TTL(race_name)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^ meta.function-call support.function
--        ^ punctuation.section.arguments.begin.sql
--         ^^^^^^^^^ meta.column-name.sql
--                  ^ punctuation.section.arguments.end.sql
FROM cycling.calendar
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^ meta.table-name.sql
--          ^ meta.table-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^ meta.table-name.sql
WHERE race_id=200;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--               ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^^^^^^ meta.column-name.sql
--           ^ keyword.operator.comparison.sql
--            ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.terminator.statement.sql

-- https://docs.datastax.com/en/cql-oss/3.x/cql/cql_using/useQueryJSON.html
select json name, checkin_id, timestamp from checkin;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.dml
--     ^^^^ storage.modifier
--          ^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^^^^^^ meta.column-name.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^^^^^ storage.type.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^^^^^^^ meta.table-name.sql
--                                                  ^ punctuation.terminator.statement.sql

select name, checkin_id, toJson(timestamp) from checkin;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                     ^ - meta.statement
--^^^^ keyword.other.dml.sql
--     ^^^^ meta.column-name.sql
--         ^ punctuation.separator.sequence.sql
--           ^^^^^^^^^^ meta.column-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^ meta.function-call support.function
--                             ^ punctuation.section.arguments.begin.sql
--                              ^^^^^^^^^ storage.type.sql
--                                       ^ punctuation.section.arguments.end.sql
--                                         ^^^^ keyword.other.dml.sql
--                                              ^^^^^^^ meta.table-name.sql
--                                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SOURCE statements
-- ----------------------------------------------------------------------------

SOURCE './myscript.cql';
-- <- meta.statement.source.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.source.sql
--                     ^ - meta.statement
-- ^^^ keyword.other
--     ^^^^^^^^^^^^^^^^ string.quoted.single
--                     ^ punctuation.terminator.statement

-- ----------------------------------------------------------------------------
-- TRUNCATE statements
-- ----------------------------------------------------------------------------

TRUNCATE table1;
-- <- meta.statement.truncate.sql
--^^^^^^^^^^^^^ meta.statement.truncate.sql
--             ^ - meta.statement
-- ^^^^^ keyword.other.dml
--       ^^^^^^ meta.table-name
--             ^ punctuation.terminator.statement

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

UPDATE cycling.calendar
-- <- meta.statement.update.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^ meta.table-name.sql
--            ^ meta.table-name.sql punctuation.accessor.dot.sql
--             ^^^^^^^^ meta.table-name.sql
USING TTL 300
-- <- meta.statement.update.sql
--^^^^^^^^^^^ meta.statement.update.sql
-- ^^^^^^ keyword.other
--        ^^^ meta.number.integer.decimal constant.numeric.value
SET race_name = 'dummy'
-- <- meta.statement.update.sql keyword.other.dml
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--  ^^^^^^^^^ meta.column-name.sql
--            ^ keyword.operator.assignment.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--               ^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
WHERE race_id = 200
-- <- meta.statement.update.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^ keyword.other.dml.sql
--    ^^^^^^^ meta.column-name.sql
--            ^ keyword.operator.comparison.sql
--              ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
  AND race_start_date = '2015-05-27'
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^ keyword.operator.logical.sql
--    ^^^^^^^^^^^^^^^ meta.column-name.sql
--                    ^ keyword.operator.comparison.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
  AND race_end_date = '2015-05-27';
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                ^ - meta.statement
--^^^ keyword.operator.logical.sql
--    ^^^^^^^^^^^^^ meta.column-name.sql
--                  ^ keyword.operator.comparison.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.terminator.statement.sql

update blah.table
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.dml
--     ^^^^^^^^^^ meta.table-name
set x = 4
-- <- meta.statement.update.sql
--^^^^^^^ meta.statement.update.sql
--^ keyword.other.dml
--  ^ meta.column-name
--    ^ keyword.operator
--      ^ meta.number.integer.decimal constant.numeric.value
