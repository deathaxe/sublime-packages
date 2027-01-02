-- SYNTAX TEST "Packages/SQL/SQLite/tests/test_embed_sql_jinja.sublime-syntax"

-- outputs as names of SQLite statements
INSERT OR REPLACE INTO {{ t }} ({{ c }}) VALUES (?1);
-- <- meta.statement.insert.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.interpolation
--                     ^^^^^^^ meta.statement.insert.sql meta.interpolation.test
--                            ^ meta.statement.insert.sql - meta.interpolation - meta.group
--                             ^ meta.statement.insert.sql meta.group.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.insert.sql meta.group.sql meta.interpolation.test
--                                     ^ meta.statement.insert.sql meta.group.sql - meta.interpolation
--                                      ^^^^^^^^ meta.statement.insert.sql - meta.group
--                                              ^^^^ meta.statement.insert.sql meta.group.sql
--                                                  ^ - meta.statement - meta.group
--                     ^^^^^^^ variable.name.table.sql
--                                               ^^ variable.parameter.sql

-- output in a PRAGMA argument
PRAGMA table_info({{ t }});
-- <- meta.statement.pragma.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--               ^ meta.statement.pragma.sql meta.group.sql - meta.interpolation
--                ^^^^^^^ meta.statement.pragma.sql meta.group.sql meta.interpolation.test
--                       ^ meta.statement.pragma.sql meta.group.sql - meta.interpolation
--                        ^ - meta.statement - meta.group
--                ^^^^^^^ variable.name.table.sql

-- output within a GLOB pattern
SELECT a FROM t WHERE b GLOB '{{ p }}*';
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^ meta.statement.select.sql meta.string.glob.sql - meta.interpolation
--                            ^^^^^^^ meta.statement.select.sql meta.string.glob.sql meta.interpolation.test
--                                   ^^ meta.statement.select.sql meta.string.glob.sql - meta.interpolation
--                                     ^ - meta.statement - meta.string
--                                   ^ constant.other.wildcard.asterisk.sql

-- tags within a column definition list
CREATE TABLE t (a {% if x %} TEXT {% endif %}) STRICT;
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.tag
--                ^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.tag.test
--                          ^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.tag
--                                ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.tag.test
--                                           ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.tag
--                                            ^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                                   ^ - meta.statement - meta.table
--                           ^^^^ storage.type.sql
--                                             ^^^^^^ storage.modifier.sqlite

-- outputs in parameter names
SELECT @{{ a }}, #p_{{ b }}, $v_{{ c }}::ns(1), @{{ d }}_x FROM t;
-- <- meta.statement.select.sql - meta.interpolation
-- ^^^^^ meta.statement.select.sql - meta.interpolation
--      ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--             ^^^^^ meta.statement.select.sql - meta.interpolation
--                  ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                         ^^^^^ meta.statement.select.sql - meta.interpolation
--                              ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                     ^^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                               ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                                                      ^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--                                                               ^ - meta.statement
--     ^^^^^^^^ variable.parameter.sql
--               ^^^ variable.parameter.sql
--                                     ^^^^^^^ variable.parameter.sql
--                                                      ^^ variable.parameter.sql
--                                                         ^^^^ keyword.other.sql

-- outputs as names of module arguments and pragma values
CREATE VIRTUAL TABLE v USING fts5({{ c }} UNINDEXED);
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--             ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                               ^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                ^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.interpolation.test
--                                       ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql - meta.interpolation
--                                                  ^ - meta.statement - meta.table - meta.group
--                                ^^^^^^^ entity.name.column.sql
--                                        ^^^^^^^^^ storage.modifier.sqlite

-- output as pragma name
PRAGMA {{ p }} = 1;
-- <- meta.statement.pragma.sql - meta.interpolation
-- ^^^^ meta.statement.pragma.sql - meta.interpolation
--     ^^^^^^^ meta.statement.pragma.sql meta.interpolation.test
--            ^^^^ meta.statement.pragma.sql - meta.interpolation
--                ^ - meta.statement
--     ^^^^^^^ variable.parameter.sql

-- output as index name
PRAGMA index_info({{ i }});
-- <- meta.statement.pragma.sql - meta.group
-- ^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.group
--               ^ meta.statement.pragma.sql meta.group.sql - meta.interpolation
--                ^^^^^^^ meta.statement.pragma.sql meta.group.sql meta.interpolation.test
--                       ^ meta.statement.pragma.sql meta.group.sql - meta.interpolation
--                        ^ - meta.statement - meta.group
--                ^^^^^^^ variable.name

-- output as pragma value
PRAGMA user_version = {{ v }};
-- <- meta.statement.pragma.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.pragma.sql - meta.interpolation
--                    ^^^^^^^ meta.statement.pragma.sql meta.interpolation.test
--                           ^ - meta.statement - meta.interpolation

-- output as transaction name
COMMIT TRANSACTION {{ t }};
-- <- meta.block.sql meta.statement.commit.sql - meta.interpolation
-- ^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.commit.sql - meta.interpolation
--                 ^^^^^^^ meta.block.sql meta.statement.commit.sql meta.interpolation.test
--                        ^ - meta.statement - meta.block - meta.interpolation
--                 ^^^^^^^ variable.name.transaction.sql

-- output as table name of IN
SELECT a IN {{ t }} FROM u;
-- <- meta.statement.select.sql - meta.interpolation
-- ^^^^^^^^^ meta.statement.select.sql - meta.interpolation
--          ^^^^^^^ meta.statement.select.sql meta.interpolation.test
--                 ^^^^^^^ meta.statement.select.sql - meta.interpolation
--                        ^ - meta.statement
--          ^^^^^^^ variable.name.table.sql

-- quotes and dashes within a GLOB pattern
SELECT a FROM t WHERE b GLOB 'x--{{ y }}';
-- <- meta.statement.select.sql - meta.string
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.string
--                           ^^^^ meta.statement.select.sql meta.string.glob.sql - meta.interpolation
--                               ^^^^^^^ meta.statement.select.sql meta.string.glob.sql meta.interpolation.test
--                                      ^ meta.statement.select.sql meta.string.glob.sql - meta.interpolation
--                                       ^ - meta.statement - meta.string
--                             ^^ - comment
