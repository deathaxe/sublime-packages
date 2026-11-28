-- SYNTAX TEST "Packages/SQL/MySQL.sublime-syntax"

-- ----------------------------------------------------------------------------
-- String Literals
-- https://mariadb.com/kb/en/string-literals
-- ----------------------------------------------------------------------------

    '\0'  -- ASCII NUL (0x00).
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\''  -- Single quote (“'”).
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\"'  -- Double quote (“"”).
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\b'  -- Backspace.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\n'  -- Newline, or linefeed,.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\r'  -- Carriage return.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\t'  -- Tab.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\Z'  -- ASCII 26 (Control+Z). See note following the table.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\\'  -- Backslash (“\”).
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\%'  -- “%” character. See note following the table.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

    '\_'  -- A “_” character. See note following the table.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- ----------------------------------------------------------------------------
-- Constants
-- https://mariadb.com/kb/en/reserved-words
-- ----------------------------------------------------------------------------

    null none true false
-- ^ - constant
--  ^^^^ constant.language.null.sql
--      ^ - constant
--       ^^^^ constant.language.null.sql
--           ^ - constant
--            ^^^^ constant.language.boolean.true.sql
--                ^ - constant
--                 ^^^^^ constant.language.boolean.false.sql
--                      ^ - constant

    all maxvalue
-- ^ - constant
--  ^^^ constant.language.sql
--     ^ - constant
--      ^^^^^^^^ constant.language.sql
--              ^ - constant

    inplace copy nocopy instant exclusive shared
-- ^ - constant
--  ^^^^^^^ constant.language.sql
--         ^ - constant
--          ^^^^ constant.language.sql
--              ^ - constant
--               ^^^^^^ constant.language.sql
--                     ^ - constant
--                      ^^^^^^^ constant.language.sql
--                             ^ - constant
--                              ^^^^^^^^^ constant.language.sql
--                                       ^ - constant
--                                        ^^^^^^ constant.language.sql
--                                              ^ - constant

-- ----------------------------------------------------------------------------
-- Data Types
-- https://mariadb.com/kb/en/data-types
-- ----------------------------------------------------------------------------

    BIT BOOLEAN
-- ^ - storage
--  ^^^ storage.type.sql
--     ^ - storage
--      ^^^^^^^ storage.type.sql
--             ^ - storage

    INT INT1 INT2 INT3 INT4 INT8 INTEGER FLOAT FLOAT4 FLOAT8
-- ^ - storage
--  ^^^ storage.type.sql
--     ^ - storage
--      ^^^^ storage.type.sql
--          ^ - storage
--           ^^^^ storage.type.sql
--               ^ - storage
--                ^^^^ storage.type.sql
--                    ^ - storage
--                     ^^^^ storage.type.sql
--                         ^ - storage
--                          ^^^^ storage.type.sql
--                              ^ - storage
--                               ^^^^^^^ storage.type.sql
--                                      ^ - storage
--                                       ^^^^^ storage.type.sql
--                                            ^ - storage
--                                             ^^^^^^ storage.type.sql
--                                                   ^ - storage
--                                                    ^^^^^^ storage.type.sql
--                                                          ^ - storage

    BIGINT MEDIUMINT SMALLINT TINYINT
-- ^ - storage
--  ^^^^^^ storage.type.sql
--        ^ - storage
--         ^^^^^^^^^ storage.type.sql
--                  ^ - storage
--                   ^^^^^^^^ storage.type.sql
--                           ^ - storage
--                            ^^^^^^^ storage.type.sql
--                                   ^ - storage

    DECIMAL DEC NUMBER NUMERIC FIXED
-- ^ - storage
--  ^^^^^^^ storage.type.sql
--         ^ - storage
--          ^^^ storage.type.sql
--             ^ - storage
--              ^^^^^^ storage.type.sql
--                    ^ - storage
--                     ^^^^^^^ storage.type.sql
--                            ^ - storage
--                             ^^^^^ storage.type.sql
--                                  ^ - storage

    DOUBLE PRECISION DOUBLE FLOAT REAL
-- ^ - storage
--  ^^^^^^^^^^^^^^^^ storage.type.sql
--                  ^ - storage
--                   ^^^^^^ storage.type.sql
--                         ^ - storage
--                          ^^^^^ storage.type.sql
--                               ^ - storage
--                                ^^^^ storage.type.sql
--                                    ^ - storage

    CHAR BYTE
--  ^^^^^^^^^ storage.type.sql

    NATIONAL CHAR
--  ^^^^^^^^^^^^^ storage.type.sql

    ENUM('foo', 'bar')
--  ^^^^^^^^^^^^^^^^^^ - meta.function-call
--  ^^^^ storage.type.sql
--      ^^^^^^^^^^^^^^ meta.group.sql
--      ^ punctuation.section.group.begin.sql
--       ^^^^^ meta.string.sql string.quoted.single.sql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^ meta.string.sql string.quoted.single.sql
--                   ^ punctuation.section.group.end.sql

    ENUM ('foo', 'bar')
--  ^^^^^^^^^^^^^^^^^^^ - meta.function-call
--  ^^^^ storage.type.sql
--       ^^^^^^^^^^^^^^ meta.group.sql
--       ^ punctuation.section.group.begin.sql
--        ^^^^^ meta.string.sql string.quoted.single.sql
--             ^ punctuation.separator.sequence.sql
--               ^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ punctuation.section.group.end.sql

    INT(10) FIXED(10,2) TEXT(200) VARCHAR(10)
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.function-call
--  ^^^^^^^ storage.type.sql
--          ^^^^^^^^^^^ storage.type.sql
--                      ^^^^^^^^^ storage.type.sql
--                                ^^^^^^^^^^^ storage.type.sql

    SET SET('foo', 'bar')
--  ^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^ keyword.other.dml.sql
--      ^^^ storage.type.sql
--         ^^^^^^^^^^^^^^ meta.group.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^ meta.string.sql string.quoted.single.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^^^^ meta.string.sql string.quoted.single.sql
--                      ^ punctuation.section.group.end.sql

    UUID UUID()
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ storage.type.sql
--       ^^^^ meta.function-call.sql support.function.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ punctuation.section.arguments.end.sql

    YEAR YEAR()
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ storage.type.sql
--       ^^^^ meta.function-call.sql support.function.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ punctuation.section.arguments.end.sql

    SIGNED UNSIGNED ZEROFILL
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^ storage.modifier.sql
--         ^^^^^^^^ storage.modifier.sql
--                  ^^^^^^^^ storage.modifier.sql

-- ----------------------------------------------------------------------------
-- Units
-- https://mariadb.com/kb/en/reserved-words
-- ----------------------------------------------------------------------------

    DAY_HOUR DAY_MICROSECOND DAY_MINUTE DAY_SECOND
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^ keyword.other.unit.sql
--           ^^^^^^^^^^^^^^^ keyword.other.unit.sql
--                           ^^^^^^^^^^ keyword.other.unit.sql
--                                      ^^^^^^^^^^ keyword.other.unit.sql

    HOUR_MICROSECOND HOUR_MINUTE HOUR_SECOND
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^ keyword.other.unit.sql
--                   ^^^^^^^^^^^ keyword.other.unit.sql
--                               ^^^^^^^^^^^ keyword.other.unit.sql

    MINUTE_MICROSECOND MINUTE_SECOND
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^^^ keyword.other.unit.sql
--                     ^^^^^^^^^^^^^ keyword.other.unit.sql

    SECOND_MICROSECOND
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^^^ keyword.other.unit.sql

-- ----------------------------------------------------------------------------
-- Data Definition Statements
-- https://mariadb.com/kb/en/data-definition
-- ----------------------------------------------------------------------------

-- ----------------------------------------------------------------------------
-- Create Database Statements
-- https://mariadb.com/kb/en/create-database
--
-- CREATE [OR REPLACE] {DATABASE | SCHEMA} [IF NOT EXISTS] db_name
--     [create_specification] ...
--
-- create_specification:
--     [DEFAULT] CHARACTER SET [=] charset_name
--   | [DEFAULT] COLLATE [=] collation_name
--   | COMMENT [=] 'comment'
-- ----------------------------------------------------------------------------

CREATE DATABASE db_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.database
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^ entity.name.struct.database.sql

CREATE DATABASE IF NOT EXISTS db_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.database
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^ keyword.control.conditional.if.sql
--                 ^^^ keyword.operator.logical.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^^^^^^^ entity.name.struct.database.sql

CREATE OR REPLACE DATABASE db_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.database
--                ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^ keyword.other.ddl.sql
--                         ^^^^^^^ entity.name.struct.database.sql

CREATE SCHEMA schema_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.database
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^^^ entity.name.struct.database.sql

CREATE SCHEMA IF NOT EXISTS schema_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.database
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^ keyword.operator.logical.sql
--                   ^^^^^^ keyword.operator.logical.sql
--                          ^^^^^^^^^^^ entity.name.struct.database.sql

CREATE OR REPLACE SCHEMA schema_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.database
--                ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^^^^^^ entity.name.struct.database.sql

    CHARACTER SET = 'utf-8'
-- <- meta.statement.create.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
--  ^^^^^^^^^^^^^ variable.parameter.database.sql
--                ^ keyword.operator.assignment.sql
--                  ^^^^^^^ meta.string.sql string.quoted.single.sql

    DEFAULT CHARACTER SET = 'utf-16'
-- <- meta.statement.create.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
--  ^^^^^^^^^^^^^^^^^^^^^ variable.parameter.database.sql
--                        ^ keyword.operator.assignment.sql
--                          ^^^^^^^^ meta.string.sql string.quoted.single.sql
    DEFAULT CHARSET=utf8
-- <- meta.statement.create.sql meta.database.sql
--  ^^^^^^^^^^^^^^^ variable.parameter.database.sql
--                 ^ keyword.operator.assignment.sql
    COLLATE = 'collation'
-- <- meta.statement.create.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
--  ^^^^^^^ variable.parameter.database.sql
--          ^ keyword.operator.assignment.sql
--            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

    COMMENT = 'My new database'
-- <- meta.statement.create.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
--  ^^^^^^^ variable.parameter.sql
--          ^ keyword.operator.assignment.sql
--            ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

    COMMENT 'My new database'
-- <- meta.statement.create.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.database.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql


-- ----------------------------------------------------------------------------
-- Create Event Statements
-- https://mariadb.com/kb/en/create-event
--
-- CREATE [OR REPLACE]
--     [DEFINER = { user | CURRENT_USER | role | CURRENT_ROLE }]
--     EVENT
--     [IF NOT EXISTS]
--     event_name
--     ON SCHEDULE schedule
--     [ON COMPLETION [NOT] PRESERVE]
--     [ENABLE | DISABLE | DISABLE ON SLAVE]
--     [COMMENT 'comment']
--     DO sql_statement;
--
-- schedule:
--     AT timestamp [+ INTERVAL interval] ...
--   | EVERY interval
--     [STARTS timestamp [+ INTERVAL interval] ...]
--     [ENDS timestamp [+ INTERVAL interval] ...]
--
-- interval:
--     quantity {YEAR | QUARTER | MONTH | DAY | HOUR | MINUTE |
--               WEEK | SECOND | YEAR_MONTH | DAY_HOUR | DAY_MINUTE |
--               DAY_SECOND | HOUR_MINUTE | HOUR_SECOND | MINUTE_SECOND}
-- ----------------------------------------------------------------------------

CREATE EVENT event_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.event
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.event.sql

CREATE DEFINER = user@host EVENT event_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.event
--                         ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^^^^^ meta.username.sql
--                   ^ punctuation.accessor.at.sql
--                         ^^^^^ keyword.other.ddl.sql
--                               ^^^^^^^^^^ entity.name.event.sql

CREATE EVENT IF NOT EXISTS event_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.event
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^ entity.name.event.sql

CREATE EVENT event_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.event.sql
    ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR + INTERVAL 3 MINUTE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                                   ^ keyword.operator.arithmetic.sql
--                                     ^^^^^^^^ storage.type.interval.sql
--                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^^^^ keyword.other.unit.sql
--                                                     ^ keyword.operator.arithmetic.sql
--                                                       ^^^^^^^^ storage.type.interval.sql
--                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^^^^^^ keyword.other.unit.sql

CREATE EVENT event_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.event.sql
    ON SCHEDULE EVERY 1 MONTH
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^ keyword.other.ddl.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^^^^^ keyword.other.unit.sql

    STARTS CURRENT_TIMESTAMP + INTERVAL 1 MONTH
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                           ^ keyword.operator.arithmetic.sql
--                             ^^^^^^^^ storage.type.interval.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^^^^^ keyword.other.unit.sql

    ENDS CURRENT_TIMESTAMP + INTERVAL 1 MONTH + INTERVAL 1 WEEK
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                         ^ keyword.operator.arithmetic.sql
--                           ^^^^^^^^ storage.type.interval.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^^^^^ keyword.other.unit.sql
--                                            ^ keyword.operator.arithmetic.sql
--                                              ^^^^^^^^ storage.type.interval.sql
--                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^^^^ keyword.other.unit.sql

    ON COMPLETION PRESERVE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^ constant.language.sql

    ON COMPLETION NOT PRESERVE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^^^ constant.language.sql

    ENABLE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^ keyword.other.ddl.sql

    DISABLE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^^ keyword.other.ddl.sql

    DISABLE ON SLAVE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql

    COMMENT 'my comment'
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

    DO UPDATE myschema.mytable SET mycol = mycol + 1;
-- <- meta.statement.create.sql meta.event.sql
-- ^^^ meta.statement.create.sql meta.event.sql
--    ^ meta.statement.create.sql - meta.event - meta.statement.update
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.update.sql
--                                                  ^ - meta.statement
--  ^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^^^^ meta.table-name.sql
--                             ^^^ keyword.other.dml.sql
--                                 ^^^^^ meta.column-name.sql
--                                       ^ keyword.operator.assignment.sql
--                                         ^^^^^ meta.column-name.sql
--                                               ^ keyword.operator.arithmetic.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Create Function Statements
-- https://mariadb.com/kb/en/create-function
--
-- CREATE [OR REPLACE]
--     [DEFINER = {user | CURRENT_USER | role | CURRENT_ROLE }]
--     [AGGREGATE] FUNCTION [IF NOT EXISTS] func_name ([func_parameter[,...]])
--     RETURNS type
--     [characteristic ...]
--     RETURN func_body
--
-- func_parameter:
--     [ IN | OUT | INOUT | IN OUT ]  param_name type
--
-- type:
--     Any valid MariaDB data type
--
-- characteristic:
--     LANGUAGE SQL
--   | [NOT] DETERMINISTIC
--   | { CONTAINS SQL | NO SQL | READS SQL DATA | MODIFIES SQL DATA }
--   | SQL SECURITY { DEFINER | INVOKER }
--   | COMMENT 'string'
--
-- func_body:
--     Valid SQL procedure statement
--
-- CREATE [OR REPLACE] [AGGREGATE] FUNCTION [IF NOT EXISTS] function_name
--    RETURNS {STRING|INTEGER|REAL|DECIMAL}
--    SONAME shared_library_name
-- ----------------------------------------------------------------------------

CREATE DEFINER = CURRENT_ROLE AGGREGATE FUNCTION foo
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function
--                            ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                               ^^^ meta.statement.create.sql meta.function.identifier.sql
--                                                  ^ meta.statement.create.sql meta.function.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^^^^^^^^ meta.function-call.sql support.function.user.sql
--                            ^^^^^^^^^ keyword.other.ddl.sql
--                                      ^^^^^^^^ keyword.other.ddl.sql
--                                               ^^^ entity.name.function.sql

CREATE FUNCTION func_name(IN param_name number, IN OUT out varchar) RETURN
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.group
--              ^^^^^^^^^ meta.statement.create.sql meta.function.identifier.sql - meta.group
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                                                                 ^ meta.statement.create.sql meta.function.sql - meta.group
--                                                                  ^^^^^^ meta.statement.create.sql meta.function.body.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^^ entity.name.function.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^ storage.modifier.sql
--                           ^^^^^^^^^^ variable.parameter.sql
--                                      ^^^^^^ storage.type.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^^^^ storage.modifier.sql
--                                                     ^^^ variable.parameter.sql
--                                                         ^^^^^^^ storage.type.sql
--                                                                ^ punctuation.section.group.end.sql
--                                                                  ^^^^^^ keyword.control.flow.return.sql
--

CREATE AGGREGATE FUNCTION
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^^^^ keyword.other.ddl.sql

    func_name()
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ meta.function.identifier.sql entity.name.function.sql
--           ^ meta.function.parameters.sql meta.group.sql punctuation.section.group.begin.sql
--            ^ meta.function.parameters.sql meta.group.sql punctuation.section.group.end.sql

    RETURNS varchar(200)
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^ storage.type.sql
--                 ^^^^^ meta.parens.sql
--                 ^ punctuation.definition.parens.begin.sql
--                  ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.definition.parens.end.sql

    LANGUAGE SQL
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ constant.other.language.sql

    NOT DETERMINISTIC
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^ keyword.operator.logical.sql
--      ^^^^^^^^^^^^^ storage.modifier.sql

    CONTAINS SQL
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^^^^^ storage.modifier.sql

    NO SQL
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^ storage.modifier.sql

    READS SQL DATA
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^^^^^^^ storage.modifier.sql

    MODIFIES SQL DATA
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^^^^^^^^^^ storage.modifier.sql

    SQL SECURITY DEFINER
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^^^^^ storage.modifier.sql
--               ^^^^^^^ constant.language.user.sql
    SQL SECURITY INVOKER
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^^^^^ storage.modifier.sql
--               ^^^^^^^ constant.language.user.sql

    COMMENT 'string'
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^ meta.string.sql string.quoted.single.sql

    RETURN
-- <- meta.statement.create.sql meta.function.sql
-- ^ meta.statement.create.sql meta.function.sql
--  ^^^^^^ meta.statement.create.sql meta.function.body.sql
--        ^ meta.statement.create.sql meta.function.body.sql
--  ^^^^^^ keyword.control.flow.return.sql

CREATE FUNCTION function_name RETURNS STRING SONAME 'ha_connect.so';
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--              ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                                                 ^ - meta.statement
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^^^^^^ entity.name.function.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^^^^^^ support.type.sql
--                                           ^^^^^^ keyword.other.ddl.sql
--                                                  ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- Create Procedure Statements
-- https://mariadb.com/kb/en/create-function
--
-- CREATE
--     [OR REPLACE]
--     [DEFINER = { user | CURRENT_USER | role | CURRENT_ROLE }]
--     PROCEDURE sp_name ([proc_parameter[,...]])
--     [characteristic ...] routine_body
--
-- proc_parameter:
--     [ IN | OUT | INOUT ] param_name type
--
-- type:
--     Any valid MariaDB data type
--
-- characteristic:
--     LANGUAGE SQL
--   | [NOT] DETERMINISTIC
--   | { CONTAINS SQL | NO SQL | READS SQL DATA | MODIFIES SQL DATA }
--   | SQL SECURITY { DEFINER | INVOKER }
--   | COMMENT 'string'
--
-- routine_body:
--     Valid SQL procedure statement
-- ----------------------------------------------------------------------------

CREATE PROCEDURE
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--     ^^^^^^^^^ keyword.other.ddl.sql

CREATE OR REPLACE PROCEDURE sp_name (param int, out args varchar(200)) SELECT foo FROM bar;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function
--                ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.group
--                          ^^^^^^^ meta.statement.create.sql meta.function.identifier.sql - meta.group
--                                 ^ meta.statement.create.sql meta.function.sql - meta.group
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                                                                    ^ meta.statement.create.sql meta.function.sql - meta.group - meta.statement.select
--                                                                     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                                                                        ^ - meta.statement
-- ^^^^^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^^ meta.function.sql keyword.other.ddl.sql
--                          ^^^^^^^ entity.name.function.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^^^^ variable.parameter.sql
--                                         ^^^ storage.type.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^ storage.modifier.sql
--                                                  ^^^^ variable.parameter.sql
--                                                       ^^^^^^^ storage.type.sql - meta.parens
--                                                              ^^^^^ storage.type.sql meta.parens.sql
--                                                              ^ punctuation.definition.parens.begin.sql
--                                                               ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^ punctuation.definition.parens.end.sql
--                                                                   ^ punctuation.section.group.end.sql
--                                                                     ^^^^^^ keyword.other.dml.sql
--                                                                            ^^^ meta.column-name.sql
--                                                                                ^^^^ keyword.other.dml.sql
--                                                                                     ^^^ meta.table-name.sql
--                                                                                        ^ punctuation.terminator.statement.sql

CREATE PROCEDURE
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
    sp_name
-- <- meta.statement.create.sql
-- ^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^ entity.name.function.sql
    NOT DETERMINISTIC
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^ keyword.operator.logical.sql
--      ^^^^^^^^^^^^^ storage.modifier.sql
    SQL SECURITY INVOKER
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^^^^^ storage.modifier.sql
--               ^^^^^^^ constant.language.user.sql
    COMMENT 'my procedure'
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
BEGIN END
-- ^^^^^^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^^^^^ meta.statement.create.sql
-- ^^ keyword.control.flow.begin.sql
--    ^^^ keyword.control.flow.end.sql

-- ----------------------------------------------------------------------------
-- Create Index Statements
-- https://mariadb.com/kb/en/create-index
--
-- CREATE [OR REPLACE] [UNIQUE|FULLTEXT|SPATIAL] INDEX
--   [IF NOT EXISTS] index_name
--     [index_type]
--     ON tbl_name (index_col_name,...)
--     [WAIT n | NOWAIT]
--     [index_option]
--     [algorithm_option | lock_option] ...
--
-- index_col_name:
--     col_name [(length)] [ASC | DESC]
--
-- index_type:
--     USING {BTREE | HASH | RTREE}
--
-- index_option:
--     [ KEY_BLOCK_SIZE [=] value
--   | index_type
--   | WITH PARSER parser_name
--   | COMMENT 'string'
--   | CLUSTERING={YES| NO} ]
--   [ IGNORED | NOT IGNORED ]
--
-- algorithm_option:
--     ALGORITHM [=] {DEFAULT|INPLACE|COPY|NOCOPY|INSTANT}
--
-- lock_option:
--     LOCK [=] {DEFAULT|NONE|SHARED|EXCLUSIVE}
-- ----------------------------------------------------------------------------

CREATE INDEX ON fancy_table(mytime);
-- <- meta.statement.create.sql keyword.other.ddl
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                 ^ - meta.statement
--     ^^^^^ keyword.other.ddl
--           ^^ keyword.other
--              ^^^^^^^^^^^ meta.table-name
--                         ^^^^^^^^ meta.group.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^^^^^ meta.column-name.sql
--                                ^ punctuation.section.group.end.sql
--                                 ^ punctuation.terminator.statement.sql

CREATE UNIQUE INDEX ON fancy_table(fancy_column,mycount) WHERE myflag IS NULL;
-- <- meta.statement.create.sql keyword.other.ddl
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                                           ^ - meta.statement
-- ^^^ keyword.other.ddl
--     ^^^^^^ keyword.other.ddl
--            ^^^^^ keyword.other.ddl
--                  ^^ keyword.other
--                     ^^^^^^^^^^^ meta.table-name
--                                ^ meta.group punctuation.section.group.begin
--                                 ^^^^^^^^^^^^ meta.group meta.column-name
--                                             ^ meta.group punctuation.separator.sequence
--                                              ^^^^^^^ meta.group meta.column-name
--                                                     ^ meta.group punctuation.section.group.end
--                                                       ^^^^^ keyword.other.dml.sql
--                                                             ^^^^^^ meta.column-name.sql
--                                                                    ^^ keyword.operator.comparison.sql
--                                                                       ^^^^ constant.language.null.sql
--                                                                           ^ punctuation.terminator.statement.sql

create fulltext index if not exists `myindex` ON mytable;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                      ^ - meta.statement
--     ^^^^^^^^ keyword.other.ddl
--              ^^^^^ keyword.other.ddl
--                    ^^ keyword.control.conditional.if
--                       ^^^ keyword.operator.logical
--                           ^^^^^^ keyword.operator.logical
--                                  ^^^^^^^^^ entity.name.struct.index
--                                            ^^ keyword.other
--                                               ^^^^^^^ meta.table-name
--                                                      ^ punctuation.terminator.statement

CREATE INDEX index_name
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.struct.index.sql
    USING BTREE
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^ keyword.other.ddl.sql
--        ^^^^^ constant.language.sql
    ON tbl_name (col1(100) ASC, col2 DESC)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^ keyword.other.sql
--     ^^^^^^^^ meta.table-name.sql
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^ support.function.sql
--                   ^ punctuation.section.arguments.begin.sql
--                    ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.section.arguments.end.sql
--                         ^^^ keyword.other.order.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^ meta.column-name.sql
--                                   ^^^^ keyword.other.order.sql
--                                       ^ punctuation.section.group.end.sql
    NOWAIT
-- <- meta.statement.create.sql
-- ^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^ keyword.other.ddl.sql
    WAIT 1 DAY
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^ keyword.other.ddl.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^^^ keyword.other.unit.sql
    COMMENT 'my comment'
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
    WITH PARSER parser_name
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^^^^ meta.other-name.sql
    CLUSTERING = YES
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^^ keyword.other.ddl.sql
--             ^ keyword.operator.comparison.sql
--               ^^^ constant.language.boolean.sql
    KEY_BLOCK_SIZE 20
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    NOT IGNORED
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^ keyword.operator.logical.sql
--      ^^^^^^^ keyword.other.ddl.sql
    ALGORITHM INPLACE
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^ constant.language.sql
    LOCK SHARED
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ constant.language.sql


-- ----------------------------------------------------------------------------
-- Create Role Statements
-- https://mariadb.com/kb/en/create-role
--
-- CREATE [OR REPLACE] ROLE [IF NOT EXISTS] role
--  [WITH ADMIN
--    {CURRENT_USER | CURRENT_ROLE | user | role}]
-- ----------------------------------------------------------------------------

CREATE ROLE role
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.user
--     ^^^^^^^^^^ meta.statement.create.sql meta.user.sql
-- ^^^ keyword.other.ddl.sql
--    ^ - keyword
--     ^^^^ keyword.other.ddl.sql
--         ^ - keyword - entity
--          ^^^^ entity.name.user.sql
--              ^ - entity

CREATE ROLE IF NOT EXISTS role
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.user
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
-- ^^^ keyword.other.ddl.sql
--    ^ - keyword
--     ^^^^ keyword.other.ddl.sql
--         ^ - keyword
--          ^^ keyword.control.conditional.if.sql
--            ^ - keyword
--             ^^^ keyword.operator.logical.sql
--                ^ - keyword
--                 ^^^^^^ keyword.operator.logical.sql
--                       ^ - keyword - entity
--                        ^^^^ entity.name.user.sql
--                            ^ - entity

CREATE OR REPLACE ROLE IF NOT EXISTS role
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.user
--                ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^ keyword.other.ddl.sql
--                     ^^ keyword.control.conditional.if.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^^^ keyword.operator.logical.sql
--                                   ^^^^ entity.name.user.sql

CREATE OR REPLACE ROLE with WITH ADMIN lorinda@localhost
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.ddl.sql
--                ^^^^ keyword.other.ddl.sql
--                     ^^^^ entity.name.user.sql
--                          ^^^^ keyword.other.ddl.sql
--                               ^^^^^ keyword.other.ddl.sql
--                                     ^^^^^^^^^^^^^^^^^ meta.username.sql
--                                            ^ punctuation.accessor.at.sql

CREATE ROLE role WITH ADMIN CURRENT_ROLE
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.user
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^ entity.name.user.sql
--               ^^^^ keyword.other.ddl.sql
--                    ^^^^^ keyword.other.ddl.sql
--                          ^^^^^^^^^^^^ support.function.user.sql


-- ----------------------------------------------------------------------------
-- Create Table Statements
-- https://mariadb.com/kb/en/create-table
--
-- CREATE [OR REPLACE] [TEMPORARY] TABLE [IF NOT EXISTS] tbl_name
--     (create_definition,...) [table_options    ]... [partition_options]
-- CREATE [OR REPLACE] [TEMPORARY] TABLE [IF NOT EXISTS] tbl_name
--     [(create_definition,...)] [table_options   ]... [partition_options]
--     select_statement
-- CREATE [OR REPLACE] [TEMPORARY] TABLE [IF NOT EXISTS] tbl_name
--    { LIKE old_table_name | (LIKE old_table_name) }
--
-- create_definition:
--   { col_name column_definition | index_definition | period_definition | CHECK (expr) }
--
-- column_definition:
--   data_type
--     [NOT NULL | NULL] [DEFAULT default_value | (expression)]
--     [ON UPDATE [NOW | CURRENT_TIMESTAMP] [(precision)]]
--     [AUTO_INCREMENT] [ZEROFILL] [UNIQUE [KEY] | [PRIMARY] KEY]
--     [INVISIBLE] [{WITH|WITHOUT} SYSTEM VERSIONING]
--     [COMMENT 'string'] [REF_SYSTEM_ID = value]
--     [reference_definition]
--   | data_type [GENERATED ALWAYS]
--   AS { { ROW {START|END} } | { (expression) [VIRTUAL | PERSISTENT | STORED] } }
--       [UNIQUE [KEY]] [COMMENT 'string']
--
-- constraint_definition:
--    CONSTRAINT [constraint_name] CHECK (expression)
--
-- select_statement:
--     [IGNORE | REPLACE] [AS] SELECT ...   (Some legal select statement)
--
-- table_options:
--    table_option, [table_option ...]
--
-- table_option:
--     [STORAGE] ENGINE [=] engine_name
--   | AUTO_INCREMENT [=] value
--   | AVG_ROW_LENGTH [=] value
--   | [DEFAULT] CHARACTER SET [=] charset_name
--   | CHECKSUM [=] {0 | 1}
--   | [DEFAULT] COLLATE [=] collation_name
--   | COMMENT [=] 'string'
--   | CONNECTION [=] 'connect_string'
--   | DATA DIRECTORY [=] 'absolute path to directory'
--   | DELAY_KEY_WRITE [=] {0 | 1}
--   | ENCRYPTED [=] {YES | NO}
--   | ENCRYPTION_KEY_ID [=] value
--   | IETF_QUOTES [=] {YES | NO}
--   | INDEX DIRECTORY [=] 'absolute path to directory'
--   | INSERT_METHOD [=] { NO | FIRST | LAST }
--   | KEY_BLOCK_SIZE [=] value
--   | MAX_ROWS [=] value
--   | MIN_ROWS [=] value
--   | PACK_KEYS [=] {0 | 1 | DEFAULT}
--   | PAGE_CHECKSUM [=] {0 | 1}
--   | PAGE_COMPRESSED [=] {0 | 1}
--   | PAGE_COMPRESSION_LEVEL [=] {0 .. 9}
--   | PASSWORD [=] 'string'
--   | ROW_FORMAT [=] {DEFAULT|DYNAMIC|FIXED|COMPRESSED|REDUNDANT|COMPACT|PAGE}
--   | SEQUENCE [=] {0|1}
--   | STATS_AUTO_RECALC [=] {DEFAULT|0|1}
--   | STATS_PERSISTENT [=] {DEFAULT|0|1}
--   | STATS_SAMPLE_PAGES [=] {DEFAULT|value}
--   | TABLESPACE tablespace_name
--   | TRANSACTIONAL [=]  {0 | 1}
--   | UNION [=] (tbl_name[,tbl_name]...)
--   | WITH SYSTEM VERSIONING
--
-- partition_options:
--   PARTITION BY
--       { [LINEAR] HASH(expr)
--       | [LINEAR] KEY(column_list)
--       | RANGE(expr)
--       | LIST(expr)
--       | SYSTEM_TIME [INTERVAL time_quantity time_unit] [LIMIT num] }
--   [PARTITIONS num]
--   [SUBPARTITION BY
--       { [LINEAR] HASH(expr)
--       | [LINEAR] KEY(column_list) }
--     [SUBPARTITIONS num]
--   ]
--   [(partition_definition [, partition_definition] ...)]
--
--  partition_definition:
--      PARTITION partition_name
--          [VALUES {LESS THAN {(expr) | MAXVALUE} | IN (value_list)}]
--          [[STORAGE] ENGINE [=] engine_name]
--          [COMMENT [=] 'comment_text' ]
--          [DATA DIRECTORY [=] 'data_dir']
--          [INDEX DIRECTORY [=] 'index_dir']
--          [MAX_ROWS [=] max_number_of_rows]
--          [MIN_ROWS [=] min_number_of_rows]
--          [TABLESPACE [=] tablespace_name]
--          [NODEGROUP [=] node_group_id]
--          [(subpartition_definition [, subpartition_definition] ...)]
--
--  subpartition_definition:
--      SUBPARTITION logical_name
--          [[STORAGE] ENGINE [=] engine_name]
--          [COMMENT [=] 'comment_text' ]
--          [DATA DIRECTORY [=] 'data_dir']
--          [INDEX DIRECTORY [=] 'index_dir']
--          [MAX_ROWS [=] max_number_of_rows]
--          [MIN_ROWS [=] min_number_of_rows]
--          [TABLESPACE [=] tablespace_name]
--          [NODEGROUP [=] node_group_id]
-- ----------------------------------------------------------------------------

CREATE TABLE foo
-- <- meta.statement.create.sql keyword.other.ddl
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.ddl
--    ^ - keyword
--     ^^^^^ keyword.other.ddl
--          ^ - keyword
--           ^^^ entity.name.struct.table.sql

;CREATE OR REPLACE TABLE foo (id INTEGER PRIMARY KEY);
 -- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--                 ^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                           ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                                   ^ - meta.statement
-- <- punctuation.terminator.statement.sql - meta.statement
-- ^^^^ keyword.other.ddl
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^ keyword.other.ddl.sql
--                       ^^^ entity.name.struct
--                          ^ - entity.name
--                           ^ punctuation.section.group.begin.sql
--                            ^^ meta.column-name.sql variable.other.member.declaration.sql
--                               ^^^^^^^ storage.type.sql
--                                       ^^^^^^^^^^^ storage.modifier.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                   ^ punctuation.terminator.statement.sql

create table some_schema.test2( id serial );
-- <- meta.statement.create.sql
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                            ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                         ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^^^^^^^ entity.name.struct
--                      ^ punctuation.accessor.dot
--                            ^ punctuation.section.group.begin.sql
--                              ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                 ^^^^^^ support.type.sql
--                                        ^ punctuation.section.group.end.sql
--                                         ^ punctuation.terminator.statement.sql

create table some_schema . test2 ( id serial );
-- <- meta.statement.create.sql
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                               ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--          ^ - entity.name
--           ^^^^^^^^^^^^^^^^^^^ entity.name.struct
--                       ^ punctuation.accessor.dot
--                              ^ - entity.name
--                               ^ punctuation.section.group.begin.sql
--                                 ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                    ^^^^^^ support.type.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.terminator.statement.sql

create temporary table "testing123" (id integer);
-- <- meta.statement.create.sql
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                  ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^ keyword.other.ddl.sql
--                     ^^^^^^^^^^^^ entity.name.struct.table.sql
--                     ^ punctuation.definition.identifier.begin.sql
--                                ^ punctuation.definition.identifier.end.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                      ^^^^^^^ storage.type.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

create table if not exists `dbo`."testing123" (id integer);
-- <- meta.statement.create.sql
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                            ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                                        ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                         ^ punctuation.definition.identifier.begin.sql
--                             ^ punctuation.definition.identifier.end.sql
--                              ^ punctuation.accessor.dot.sql
--                               ^ punctuation.definition.identifier.begin.sql
--                                          ^ punctuation.definition.identifier.end.sql
--                                            ^ punctuation.section.group.begin.sql
--                                             ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                ^^^^^^^ storage.type.sql
--                                                       ^ punctuation.section.group.end.sql
--                                                        ^ punctuation.terminator.statement.sql

create table IF NOT EXISTS `testing123` (
-- <- meta.statement.create.sql
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                      ^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^^^ entity.name.struct.table.sql
--                                      ^ punctuation.section.group.begin.sql

    -- ------------------
    -- column definitions
    -- ------------------

    `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--  ^^^^ meta.column-name.sql
--       ^^^ storage.type.sql - meta.parens
--          ^^^^ storage.type.sql meta.parens.sql
--          ^ punctuation.definition.parens.begin.sql
--           ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^ punctuation.definition.parens.end.sql
--               ^^^^^^^^ storage.modifier.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^ constant.language.null.sql
--                                 ^^^^^^^^^^^^^^ storage.modifier.sql
--                                               ^ punctuation.separator.sequence.sql
    `lastchanged` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--                ^^^^^^^^^ storage.type.sql
--                          ^^^ keyword.operator.logical.sql
--                              ^^^^ constant.language.null.sql
--                                   ^^^^^^^ keyword.other.ddl.sql
--                                           ^^^^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                             ^^ keyword.other.sql
--                                                                ^^^^^^ keyword.other.sql
--                                                                       ^^^^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                                                        ^ punctuation.separator.sequence.sql
    `col` bool DEFAULT FALSE,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--        ^^^^ storage.type.sql
--             ^^^^^^^ keyword.other.ddl.sql
--                     ^^^^^ constant.language.boolean.false.sql
--                          ^ punctuation.separator.sequence
    `fkey` INT UNSIGNED NULL REFERENCES test2(id),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--         ^^^ storage.type.sql
--             ^^^^^^^^ storage.modifier.sql
--                      ^^^^ constant.language.null.sql
--                           ^^^^^^^^^^ storage.modifier.sql
--                                      ^^^^^ meta.table-name.sql
--                                           ^ punctuation.section.group.begin.sql
--                                            ^^ meta.column-name.sql
--                                              ^ punctuation.section.group.end.sql
--                                               ^ punctuation.separator.sequence.sql
    `version` tinytext DEFAULT NULL COMMENT 'important clarification',
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--  ^ punctuation.definition.identifier.begin.sql
--          ^ punctuation.definition.identifier.end.sql
--            ^^^^^^^^ storage.type.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                             ^^^^ constant.language.null.sql
--                                  ^^^^^^^ variable.parameter.sql
--                                          ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ punctuation.definition.string.begin.sql
--                                                                  ^ punctuation.definition.string.end.sql
--                                                                   ^ punctuation.separator.sequence.sql
    `percentage` float DEFAULT '0',
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--             ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--               ^^^^^ storage.type.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.separator.sequence.sql

    `set` SET ('value1', 'value2') NOT NULL,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--        ^^^ storage.type.sql
--            ^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^^^^ constant.language.null.sql
--                                         ^ punctuation.separator.sequence.sql

    -- ------------------
    -- index definitions
    -- ------------------

    UNIQUE KEY `testing123_search` (`col`, `version`),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^ storage.modifier.sql
--             ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--              ^^^^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                               ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                   ^^^ meta.column-name.sql
--                                      ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                          ^^^^^^^ meta.column-name.sql
--                                                 ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                   ^ punctuation.separator.sequence.sql
    KEY `testing123_col` (`col`),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^ storage.modifier.sql
--      ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--       ^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                     ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                         ^^^ meta.column-name.sql
--                            ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                             ^ punctuation.section.group.end.sql
--                              ^ punctuation.separator.sequence.sql
    FULLTEXT KEY `testing123_version` (`version`)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ storage.modifier.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--                ^^^^^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                      ^^^^^^^ meta.column-name.sql
--                                             ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                              ^ punctuation.section.group.end.sql

) ENGINE=MyISAM AUTO_INCREMENT=42 DEFAULT CHARACTER SET=utf8;
-- <- meta.statement.create.sql punctuation.section.group.end.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                          ^ - meta.statement
-- ^^^^^ variable.parameter.sql
--      ^ keyword.operator.assignment.sql
--       ^^^^^^ meta.table.sql
--              ^^^^^^^^^^^^^^ variable.parameter.sql
--                            ^ keyword.operator.assignment.sql
--                             ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^^^^^ variable.parameter.sql
--                                        ^^^^^^^^^ variable.parameter.sql
--                                                  ^^^ variable.parameter.sql
--                                                     ^ keyword.operator.assignment.sql
--                                                      ^^^^ meta.table.sql
--                                                          ^ punctuation.terminator.statement.sql

create table fancy_table (
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^ entity.name.struct.table.sql
--                       ^ punctuation.section.group.begin.sql
    id SERIAL,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^ meta.statement.create.sql
--  ^^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^^^^ support.type.sql
--           ^ punctuation.separator.sequence.sql
    foreign_id integer,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--             ^^^^^^^ storage.type.sql
--                    ^ punctuation.separator.sequence.sql
    myflag boolean DEFAULT false,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^^^^ storage.type.sql
--                 ^^^^^^^ keyword.other.ddl.sql
--                         ^^^^^ constant.language.boolean.false.sql
--                              ^ punctuation.separator.sequence.sql
    mycount double  precision DEFAULT 1,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^^^^^^^^^^^^^^^^^ storage.type.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.separator.sequence.sql
    fancy_column character  varying(42) DEFAULT 'nice'::character varying,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--               ^^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--                                      ^^^^^^^ keyword.other.ddl.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                               ^^^^ meta.string.sql string.quoted.single.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ meta.group.table-columns.sql
--                                                     ^ variable.parameter.sql punctuation.definition.variable.sql
--                                                      ^^^^^^^^^ variable.parameter.sql
--                                                                ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                       ^ punctuation.separator.sequence.sql
    mytime timestamp(3) without time zone DEFAULT now(),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.without
--                      ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.without.sql
--                                       ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.without
--  ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^^^^^^^^^ storage.type.sql
--                   ^ constant.numeric
--                      ^^^^^^^ keyword.other.sql
--                              ^^^^ storage.modifier.sql
--                                   ^^^^ storage.modifier.sql
--                                        ^^^^^^^ keyword.other.ddl.sql
--                                                ^^^ meta.function-call support.function
--                                                   ^ punctuation.section.arguments.begin
--                                                    ^ punctuation.section.arguments.end
--                                                     ^ punctuation.separator.sequence
    mytime2 timestamp(3) without  time  zone DEFAULT '2008-01-18 00:00:00'::timestamp(3) without time zone, -- TODO: seems like :: is a postgresql cast operator
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.without
--                       ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.without.sql
--                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.without
--                                                                                       ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.without.sql
--                                                                                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.without
--  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^^^^^^^^^ storage.type.sql
--                   ^ storage.type.sql punctuation.definition.parens.begin.sql
--                    ^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ storage.type.sql punctuation.definition.parens.end.sql
--                       ^^^^^^^ keyword.other.sql
--                                ^^^^ storage.modifier.sql
--                                      ^^^^ storage.modifier.sql
--                                           ^^^^^^^ keyword.other.ddl.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                               ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                        ^ meta.group.table-columns.sql
--                                                                         ^ variable.parameter.sql punctuation.definition.variable.sql
--                                                                          ^^^^^^^^^ variable.parameter.sql
--                                                                                   ^ punctuation.section.group.begin.sql
--                                                                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                     ^ punctuation.section.group.end.sql
--                                                                                       ^^^^^^^ keyword.other.sql
--                                                                                               ^^^^ storage.modifier.sql
--                                                                                                    ^^^^ storage.modifier.sql
--                                                                                                        ^ punctuation.separator.sequence.sql
    fullname varchar(101) GENERATED ALWAYS AS (CONCAT(first_name,' ',last_name)),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^^^^^^^^^^^^ storage.type.sql
--                  ^^^^^ meta.parens.sql
--                  ^ punctuation.definition.parens.begin.sql
--                   ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ punctuation.definition.parens.end.sql
--                        ^^^^^^^^^ storage.modifier.sql
--                                  ^^^^^^ storage.modifier.sql
--                                         ^^ keyword.operator.assignment.as.sql
--                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                                            ^ punctuation.section.group.begin.sql
--                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                             ^^^^^^ support.function.sql
--                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                                                   ^ punctuation.section.arguments.begin.sql
--                                                    ^^^^^^^^^^ meta.column-name.sql
--                                                              ^ punctuation.separator.arguments.sql
--                                                               ^^^ meta.string.sql string.quoted.single.sql
--                                                               ^ punctuation.definition.string.begin.sql
--                                                                 ^ punctuation.definition.string.end.sql
--                                                                  ^ punctuation.separator.arguments.sql
--                                                                   ^^^^^^^^^ meta.column-name.sql
--                                                                            ^ punctuation.section.arguments.end.sql
--                                                                             ^ punctuation.section.group.end.sql
--                                                                              ^ punctuation.separator.sequence.sql
    some_number numeric(5, 2) DEFAULT 0,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ meta.column-name
--              ^^^^^^^^^^^^^ storage.type
--                      ^ constant.numeric
--                       ^ punctuation.separator.sequence
--                         ^ constant.numeric
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^ meta.number.integer.decimal constant.numeric.value
--                                     ^ punctuation.separator.sequence.sql
    primary key (id),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ storage.modifier.sql
--              ^ punctuation.section.group.begin.sql
--               ^^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                  ^ punctuation.separator.sequence.sql
    UNIQUE (foreign_id),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ storage.modifier.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^^^^^ meta.column-name.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.separator.sequence.sql
    CONSTRAINT fancy_table_valid1 CHECK (id <> foreign_id)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^ storage.modifier.sql
--             ^^^^^^^^^^^^^^^^^^ meta.constraint-name.sql
--                                ^^^^^ keyword.other
--                                      ^^^^^^^^^^^^^^^^^^ meta.group meta.group
--                                      ^ punctuation.section.group.begin.sql
--                                       ^^ meta.column-name
--                                          ^^ keyword.operator.comparison
--                                             ^^^^^^^^^^ meta.column-name
--                                                       ^ punctuation.section.group.end.sql
);
-- <- meta.statement.create.sql punctuation.section.group.end.sql


ALTER TABLE abc
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^ meta.table-name.sql
    ADD COLUMN column1 VARCHAR(10) NOT NULL DEFAULT 'Foo' AFTER bar,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                     ^^^^^^^^^^^ storage.type.sql
--                            ^^^^ meta.parens.sql
--                            ^ punctuation.definition.parens.begin.sql
--                             ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.definition.parens.end.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^^^^ constant.language.null.sql
--                                          ^^^^^^^ keyword.other.ddl.sql
--                                                  ^^^^^ meta.string.sql string.quoted.single.sql
--                                                  ^ punctuation.definition.string.begin.sql
--                                                      ^ punctuation.definition.string.end.sql
--                                                        ^^^^^ keyword.other.position.sql
--                                                              ^^^ meta.column-name.sql
--                                                                 ^ punctuation.separator.sequence.sql
    ADD COLUMN column2 DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) AFTER column1,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                     ^^^^^^^^^^^ storage.type.sql
--                             ^^^ meta.parens.sql
--                             ^ punctuation.definition.parens.begin.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.definition.parens.end.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^^^^ constant.language.null.sql
--                                          ^^^^^^^ keyword.other.ddl.sql
--                                                  ^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                                  ^^^^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                                   ^^^ meta.group.sql
--                                                                   ^ punctuation.section.arguments.begin.sql
--                                                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                     ^ punctuation.section.arguments.end.sql
--                                                                       ^^^^^ keyword.other.position.sql
--                                                                             ^^^^^^^ meta.column-name.sql
--                                                                                    ^ punctuation.separator.sequence.sql
    ADD COLUMN column3 DATETIME(6) NULL AFTER column2,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                     ^^^^^^^^ storage.type.sql
--                             ^ storage.type.sql punctuation.definition.parens.begin.sql
--                              ^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ storage.type.sql punctuation.definition.parens.end.sql
--                                 ^^^^ constant.language.null.sql
--                                      ^^^^^ keyword.other.position.sql
--                                            ^^^^^^^ meta.column-name.sql
--                                                   ^ punctuation.separator.sequence.sql
    ADD INDEX idx_abc_foo (column1, column2);
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                          ^ - meta.statement
--  ^^^ keyword.other.ddl.sql
--      ^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^^^ meta.index-name.sql
--                        ^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^^ meta.column-name.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^^^^^^^ meta.column-name.sql
--                                         ^ punctuation.section.group.end.sql
--                                          ^ punctuation.terminator.statement.sql


CREATE TABLE foo LIKE bar;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                       ^ - meta.statement
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--               ^^^^ keyword.other.sql
--                    ^^^ meta.table-name.sql
--                       ^ punctuation.terminator.statement.sql


CREATE TABLE foo (col1, col2)
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--               ^ punctuation.section.group.begin.sql
--                ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                          ^ punctuation.section.group.end.sql
    ENGINE = engine_name,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^ variable.parameter.sql
--         ^ keyword.operator.assignment.sql
--                      ^ punctuation.separator.sequence.sql
    STORAGE ENGINE = engine_name,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^ variable.parameter.sql
--                 ^ keyword.operator.assignment.sql
--                              ^ punctuation.separator.sequence.sql
    AUTO_INCREMENT = 30,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^ variable.parameter.sql
--                 ^ keyword.operator.assignment.sql
--                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
    AVG_ROW_LENGTH = 30,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^ variable.parameter.sql
--                 ^ keyword.operator.assignment.sql
--                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
    DEFAULT CHARACTER SET = 'utf-8',
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^ variable.parameter.sql
--                        ^ keyword.operator.assignment.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^ punctuation.separator.sequence.sql
    CHARACTER SET = 'utf-16',
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^ variable.parameter.sql
--                ^ keyword.operator.assignment.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.separator.sequence.sql
    CHECKSUM = 0, -- {0 | 1}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ variable.parameter.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.separator.sequence.sql
    COLLATE = collation_name,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^ variable.parameter.sql
--          ^ keyword.operator.assignment.sql
--                          ^ punctuation.separator.sequence.sql
    DEFAULT COLLATE = collation_name,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^ variable.parameter.sql
--                  ^ keyword.operator.assignment.sql
--                                  ^ punctuation.separator.sequence.sql
    COMMENT = 'string',
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^ variable.parameter.sql
--          ^ keyword.operator.assignment.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^^^^^ meta.string.sql string.quoted.single.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                    ^ punctuation.separator.sequence.sql
    CONNECTION = 'connect_string',
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ variable.parameter.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.separator.sequence.sql
    DATA DIRECTORY = 'absolute path to directory',
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^ variable.parameter.sql
--                 ^ keyword.operator.assignment.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                             ^^^^ meta.string.sql string.quoted.single.sql
--                                  ^^ meta.string.sql string.quoted.single.sql
--                                     ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                               ^ punctuation.separator.sequence.sql
    DELAY_KEY_WRITE = 0, -- {0 | 1}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^ variable.parameter.sql
--                  ^ keyword.operator.assignment.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
    ENCRYPTED = NO, -- {YES | NO}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^ variable.parameter.sql
--            ^ keyword.operator.assignment.sql
--              ^^ constant.language.boolean.sql
--                ^ punctuation.separator.sequence.sql
    ENCRYPTION_KEY_ID = 30,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^ variable.parameter.sql
--                    ^ keyword.operator.assignment.sql
--                      ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.separator.sequence.sql
    IETF_QUOTES = YES, -- {YES | NO}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^ variable.parameter.sql
--              ^ keyword.operator.assignment.sql
--                ^^^ constant.language.boolean.sql
--                   ^ punctuation.separator.sequence.sql
    INDEX DIRECTORY = 'absolute path to directory',
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^ variable.parameter.sql
--                  ^ keyword.operator.assignment.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                              ^^^^ meta.string.sql string.quoted.single.sql
--                                   ^^ meta.string.sql string.quoted.single.sql
--                                      ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^ punctuation.separator.sequence.sql
    INSERT_METHOD = FIRST, -- { NO | FIRST | LAST }
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^ variable.parameter.sql
--                ^ keyword.operator.assignment.sql
--                  ^^^^^ constant.language.sql
--                       ^ punctuation.separator.sequence.sql
    KEY_BLOCK_SIZE = 30,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^ variable.parameter.sql
--                 ^ keyword.operator.assignment.sql
--                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
    MAX_ROWS = 30,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ variable.parameter.sql
--           ^ keyword.operator.assignment.sql
--             ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.separator.sequence.sql
    MIN_ROWS = 30,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ variable.parameter.sql
--           ^ keyword.operator.assignment.sql
--             ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.separator.sequence.sql
    PACK_KEYS = 1, -- {0 | 1 | DEFAULT}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^ variable.parameter.sql
--            ^ keyword.operator.assignment.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.separator.sequence.sql
    PAGE_CHECKSUM = 0, -- {0 | 1}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^ variable.parameter.sql
--                ^ keyword.operator.assignment.sql
--                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^ punctuation.separator.sequence.sql
    PAGE_COMPRESSED = 0, -- {0 | 1}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^ variable.parameter.sql
--                  ^ keyword.operator.assignment.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
    PAGE_COMPRESSION_LEVEL = 9, -- {0 .. 9}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^^ variable.parameter.sql
--                         ^ keyword.operator.assignment.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.separator.sequence.sql
    PASSWORD = 'string',
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ variable.parameter.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^ punctuation.separator.sequence.sql
    ROW_FORMAT = DYNAMIC, -- {DEFAULT|DYNAMIC|FIXED|COMPRESSED|REDUNDANT|COMPACT|PAGE}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ variable.parameter.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^^^ constant.language.sql
--                      ^ punctuation.separator.sequence.sql
    SEQUENCE = 0, -- {0|1}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ variable.parameter.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.separator.sequence.sql
    STATS_AUTO_RECALC = DEFAULT, -- {DEFAULT|0|1}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^ variable.parameter.sql
--                    ^ keyword.operator.assignment.sql
--                      ^^^^^^^ constant.language.default.sql
--                             ^ punctuation.separator.sequence.sql
    STATS_PERSISTENT = DEFAULT, -- {DEFAULT|0|1}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^ variable.parameter.sql
--                   ^ keyword.operator.assignment.sql
--                     ^^^^^^^ constant.language.default.sql
--                            ^ punctuation.separator.sequence.sql
    STATS_SAMPLE_PAGES = DEFAULT, -- {DEFAULT|value}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^ variable.parameter.sql
--                     ^ keyword.operator.assignment.sql
--                       ^^^^^^^ constant.language.default.sql
--                              ^ punctuation.separator.sequence.sql
    TABLESPACE tablespace_name,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ variable.parameter.sql
--             ^^^^^^^^^^^^^^^ meta.other-name.sql
--                            ^ punctuation.separator.sequence.sql
    TRANSACTIONAL =  0, -- {0 | 1}
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^ variable.parameter.sql
--                ^ keyword.operator.assignment.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.separator.sequence.sql
    UNION = (`table1`, "table2", table3), -- (tbl_name[,tbl_name]...)
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^ variable.parameter.sql
--        ^ keyword.operator.assignment.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.sequence.tables.sql
--          ^ punctuation.section.sequence.begin.sql
--           ^^^^^^^^ meta.table-name.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^^ meta.table-name.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^^^ meta.table-name.sql
--                                     ^ punctuation.section.sequence.end.sql
--                                      ^ punctuation.separator.sequence.sql
    WITH SYSTEM VERSIONING
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.sql
--       ^^^^^^ storage.modifier.sql
--              ^^^^^^^^^^ storage.modifier.sql
;
-- <- punctuation.terminator.statement.sql

CREATE
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
    TABLE
-- <- meta.statement.create.sql
-- ^ meta.statement.create.sql - meta.table
--  ^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^ keyword.other.ddl.sql
    foo
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^ meta.statement.create.sql meta.table.sql
--  ^^^ entity.name.struct.table.sql
    (col1, col2)
-- <- meta.statement.create.sql meta.table.sql
-- ^ meta.statement.create.sql meta.table.sql - meta.group
--  ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--  ^ punctuation.section.group.begin.sql
--   ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^ punctuation.separator.sequence.sql
--         ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--             ^ punctuation.section.group.end.sql
    PARTITION BY
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^ keyword.other.sql
        LINEAR HASH( 20 + YEAR(col2) )
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^ storage.modifier.sql
--             ^^^^ support.function.sql
--                 ^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                 ^ punctuation.section.group.begin.sql
--                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ keyword.operator.arithmetic.sql
--                        ^^^^^^^^^^ meta.function-call
--                        ^^^^ support.function.sql
--                            ^^^^^^ meta.group.sql
--                            ^ punctuation.section.arguments.begin.sql
--                             ^^^^ meta.column-name.sql
--                                 ^ punctuation.section.arguments.end.sql
--                                   ^ punctuation.section.group.end.sql
        LINEAR KEY(col1, col2)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^ storage.modifier.sql
--             ^^^ support.function.sql
--                ^^^^^^^^^^^^ meta.group.table-columns.sql
--                ^ punctuation.section.group.begin.sql
--                 ^^^^ meta.column-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^ meta.column-name.sql
--                           ^ punctuation.section.group.end.sql
        RANGE(10)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^ support.function.sql
--           ^^^^ meta.group.sql
--           ^ punctuation.section.group.begin.sql
--            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.section.group.end.sql
        LIST()
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^ support.function.sql
--          ^^ meta.group.sql
--          ^ punctuation.section.group.begin.sql
--           ^ punctuation.section.group.end.sql
        SYSTEM_TIME INTERVAL 10 DAY LIMIT 10
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^^ keyword.other.sql
--                  ^^^^^^^^ storage.type.interval.sql
--                           ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^^^ keyword.other.unit.sql
--                                  ^^^^^ keyword.other.sql
--                                        ^^ meta.number.integer.decimal.sql constant.numeric.value.sql

    PARTITIONS 3
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ keyword.other.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    SUBPARTITION BY
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^ keyword.other.sql
        LINEAR HASH(10 + 20)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^ storage.modifier.sql
--             ^^^^ support.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ keyword.operator.arithmetic.sql
--                       ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.section.group.end.sql

        LINEAR KEY(col1, col2)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^ storage.modifier.sql
--             ^^^ support.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^^^^ meta.column-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^ meta.column-name.sql
--                           ^ punctuation.section.group.end.sql
        SUBPARTITIONS 3
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^^^^ keyword.other.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    (
-- <- meta.statement.create.sql
-- ^^ meta.statement.create.sql
--  ^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--  ^ punctuation.section.group.begin.sql
        PARTITION partition1
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--      ^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ entity.name.struct.partition.sql
            VALUES LESS THAN MAXVALUE
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^ keyword.operator.logical.sql
--                           ^^^^^^^^ constant.language.sql
            VALUES LESS THAN (20)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^ keyword.operator.logical.sql
--                           ^^^^ meta.group.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.section.group.end.sql
            ENGINE = engine_name
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^ variable.parameter.sql
--                 ^ keyword.operator.comparison.sql
            COMMENT = 'comment_text'
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^ variable.parameter.sql
--                  ^ keyword.operator.assignment.sql
--                    ^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
            DATA DIRECTORY = 'data_dir'
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^^^^^^^ variable.parameter.sql
--                         ^ keyword.operator.comparison.sql
--                           ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
            INDEX DIRECTORY = 'index_dir'
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^^^^^^^^ variable.parameter.sql
--                          ^ keyword.operator.comparison.sql
--                            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
            MAX_ROWS = 20
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^ variable.parameter.sql
--                   ^ keyword.operator.comparison.sql
--                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
            MIN_ROWS = 4
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^ variable.parameter.sql
--                   ^ keyword.operator.comparison.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
            TABLESPACE = tablespace_name
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^^^ variable.parameter.sql
--                     ^ keyword.operator.assignment.sql
--                       ^^^^^^^^^^^^^^^ meta.other-name.sql
            NODEGROUP = 32
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--          ^^^^^^^^^ variable.parameter.sql
--                    ^ keyword.operator.comparison.sql
--                      ^^ meta.number.integer.decimal.sql constant.numeric.value.sql

            (
-- <- meta.statement.create.sql
-- ^^^^^^^^^^ meta.statement.create.sql
--         ^ meta.group.partitions.sql - meta.sequence meta.sequence
--          ^^ meta.group.partitions.sql meta.group.partitions.sql
--          ^ punctuation.section.group.begin.sql
                subpartition partition1
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--              ^^^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^^^^ entity.name.struct.partition.sql
                    ENGINE engine_name
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                  ^^^^^^ variable.parameter.sql
--                         ^^^^^^^^^^^ meta.group.partitions.sql
                    COMMENT 'comment_text'
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                  ^^^^^^^ variable.parameter.sql
--                          ^^^^^^^^^^^^^^ string.quoted.single.sql

              , subpartition partition2
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^^^^ entity.name.struct.partition.sql
            ),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^ meta.statement.create.sql
--         ^^ meta.group.partitions.sql meta.group.partitions.sql
--          ^ punctuation.section.group.end.sql
--           ^ meta.group.partitions.sql - meta.sequence meta.sequence
--           ^ punctuation.separator.sequence.sql

        PARTITION partition2
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--      ^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ entity.name.struct.partition.sql
            VALUES IN ("value1", "value2", "value3")
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^^ keyword.operator.logical.sql
--                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                    ^ punctuation.section.group.begin.sql
--                     ^^^^^^^^ meta.string.sql string.quoted.double.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^^^^^ meta.string.sql string.quoted.double.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^ meta.string.sql string.quoted.double.sql
--                                                 ^ punctuation.section.group.end.sql
--
            STORAGE ENGINE = engine_name
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^^^^^^^ variable.parameter.sql
--                         ^ keyword.operator.comparison.sql
    )
-- <- meta.statement.create.sql meta.table.sql meta.group.partitions.sql
-- ^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--  ^ punctuation.section.group.end.sql


-- ----------------------------------------------------------------------------
-- Create User Statements
-- https://mariadb.com/kb/en/create-user
--
-- CREATE [OR REPLACE] USER [IF NOT EXISTS]
--  user_specification [,user_specification ...]
--   [REQUIRE {NONE | tls_option [[AND] tls_option ...] }]
--   [WITH resource_option [resource_option ...] ]
--   [lock_option] [password_option]
--
-- user_specification:
--   username [authentication_option]
--
-- authentication_option:
--   IDENTIFIED BY 'password'
--   | IDENTIFIED BY PASSWORD 'password_hash'
--   | IDENTIFIED {VIA|WITH} authentication_rule [OR authentication_rule  ...]
--
-- authentication_rule:
--     authentication_plugin
--   | authentication_plugin {USING|AS} 'authentication_string'
--   | authentication_plugin {USING|AS} PASSWORD('password')
--
-- tls_option:
--   SSL
--   | X509
--   | CIPHER 'cipher'
--   | ISSUER 'issuer'
--   | SUBJECT 'subject'
--
-- resource_option:
--   MAX_QUERIES_PER_HOUR count
--   | MAX_UPDATES_PER_HOUR count
--   | MAX_CONNECTIONS_PER_HOUR count
--   | MAX_USER_CONNECTIONS count
--   | MAX_STATEMENT_TIME time
--
-- password_option:
--   PASSWORD EXPIRE
--   | PASSWORD EXPIRE DEFAULT
--   | PASSWORD EXPIRE NEVER
--   | PASSWORD EXPIRE INTERVAL N DAY
--
-- lock_option:
--     ACCOUNT LOCK
--   | ACCOUNT UNLOCK
-- ----------------------------------------------------------------------------

CREATE USER IF NOT EXISTS
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ keyword.operator.logical.sql
    user1,
-- <- meta.statement.create.sql
-- ^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^ entity.name.user.sql
--       ^ punctuation.separator.sequence.sql

    user2@localhost IDENTIFIED BY 'password',
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^^^^^^^^ entity.name.user.sql
--       ^ punctuation.accessor.at.sql
--                  ^^^^^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.ddl.sql
--                                ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ punctuation.separator.sequence.sql

    'user3@'@'%' IDENTIFIED BY PASSWORD 'password_hash',
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^^^^^ entity.name.user.sql
--  ^ punctuation.definition.identifier.begin.sql
--        ^ - punctuation
--         ^ punctuation.definition.identifier.end.sql
--          ^ punctuation.accessor.at.sql
--           ^ punctuation.definition.identifier.begin.sql
--            ^ constant.other.wildcard.percent.sql
--             ^ punctuation.definition.identifier.end.sql
--               ^^^^^^^^^^ keyword.other.ddl.sql
--                          ^^ keyword.other.ddl.sql
--                             ^^^^^^^^ storage.modifier.sql
--                                      ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                     ^ punctuation.separator.sequence.sql

    user4 IDENTIFIED VIA
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^ entity.name.user.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^^ keyword.other.ddl.sql

        auth_plugin1,
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                  ^ punctuation.separator.sequence.sql

        auth_plugin2 AS 'auth_string',
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ punctuation.separator.sequence.sql

        auth_plugin3 USING 'auth_string',
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^^^^ keyword.other.ddl.sql
--                         ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ punctuation.separator.sequence.sql

        auth_plugin4 AS PASSWORD('password')
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                      ^^^^^^^^ support.function.sql
--                              ^^^^^^^^^^^^ meta.group.sql
--                              ^ punctuation.section.arguments.begin.sql
--                               ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ punctuation.section.arguments.end.sql

    REQUIRE NONE
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^ constant.language.null.sql

    REQUIRE SSL AND CIPHER 'ciphername' X509 AND SUBJECT 'subject'
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^ constant.language.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ constant.language.sql
--                         ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^^^^ constant.language.sql
--                                           ^^^ keyword.operator.logical.sql
--                                               ^^^^^^^ constant.language.sql
--                                                       ^^^^^^^^^ meta.string.sql string.quoted.single.sql

    WITH MAX_QUERIES_PER_HOUR 5
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    WITH MAX_UPDATES_PER_HOUR 5
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    WITH MAX_CONNECTIONS_PER_HOUR 5
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    WITH MAX_USER_CONNECTIONS 5
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    WITH MAX_STATEMENT_TIME 5
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^ constant.language.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    ACCOUNT LOCK
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^ constant.language.sql

    ACCOUNT UNLOCK
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^^^ constant.language.sql

    PASSWORD EXPIRE DEFAULT
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^ constant.language.default.sql

    PASSWORD EXPIRE NEVER
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ constant.language.sql

    PASSWORD EXPIRE INTERVAL 5 DAY
-- <- meta.statement.create.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.user.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^ storage.type.interval.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^^ keyword.other.unit.sql


-- ----------------------------------------------------------------------------
-- Alter Database Statements
-- https://mariadb.com/kb/en/alter-database
--
-- ALTER {DATABASE | SCHEMA} [db_name]
--     alter_specification ...
-- ALTER {DATABASE | SCHEMA} db_name
--     UPGRADE DATA DIRECTORY NAME
--
-- alter_specification:
--     [DEFAULT] CHARACTER SET [=] charset_name
--   | [DEFAULT] COLLATE [=] collation_name
--   | COMMENT [=] 'comment'
-- ----------------------------------------------------------------------------

ALTER DATABASE db_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.database.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.database-name.sql


ALTER DATABASE db_name UPGRADE DATA DIRECTORY NA
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.database.sql
--                            ^^^^^^^^^^^^^^^^^^^ - meta.statement.alter
-- ^^ keyword.other.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.database-name.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                            ^^^^^^^^^^^^^^^^^^ - keyword
--                             ^^^^ meta.column-name.sql
--                                  ^^^^^^^^^ meta.column-name.sql
--                                            ^^ meta.column-name.sql

ALTER DATABASE db_name UPGRADE DATA DIRECTORY NAME
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^ meta.statement.alter.sql - meta.database
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.database.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.database-name.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                            ^ - keyword
--                             ^^^^^^^^^^^^^^^^^^^ keyword.other.ddl.sql

ALTER SCHEMA schema_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.database.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^ meta.database-name.sql

    CHARACTER SET = 'utf-8'
-- <- meta.statement.alter.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.database.sql
--  ^^^^^^^^^^^^^ variable.parameter.database.sql
--                ^ keyword.operator.assignment.sql
--                  ^^^^^^^ meta.string.sql string.quoted.single.sql

    DEFAULT CHARACTER SET = 'utf-16'
-- <- meta.statement.alter.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.database.sql
--  ^^^^^^^^^^^^^^^^^^^^^ variable.parameter.database.sql
--                        ^ keyword.operator.assignment.sql
--                          ^^^^^^^^ meta.string.sql string.quoted.single.sql

    COLLATE = 'collation'
-- <- meta.statement.alter.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.database.sql
--  ^^^^^^^ variable.parameter.database.sql
--          ^ keyword.operator.assignment.sql
--            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

    COMMENT = 'My new database'
-- <- meta.statement.alter.sql meta.database.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.database.sql
--  ^^^^^^^ variable.parameter.sql
--          ^ keyword.operator.assignment.sql
--            ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- ----------------------------------------------------------------------------
-- Alter Event Statements
-- https://mariadb.com/kb/en/alter-event
--
-- ALTER
--     [DEFINER = { user | CURRENT_USER }]
--     EVENT event_name
--     [ON SCHEDULE schedule]
--     [ON COMPLETION [NOT] PRESERVE]
--     [RENAME TO new_event_name]
--     [ENABLE | DISABLE | DISABLE ON SLAVE]
--     [COMMENT 'comment']
--     [DO sql_statement]
-- ----------------------------------------------------------------------------

ALTER EVENT event_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^ meta.event-name.sql

ALTER DEFINER = user@host EVENT event_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.event
--                        ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^^^ variable.parameter.definer.sql
--            ^ keyword.operator.assignment.sql
--              ^^^^^^^^^ meta.username.sql
--                  ^ punctuation.accessor.at.sql
--                        ^^^^^ keyword.other.ddl.sql
--                              ^^^^^^^^^^ meta.event-name.sql

ALTER EVENT IF NOT EXISTS event_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ keyword.operator.logical.sql
--                        ^^^^^^^^^^ meta.event-name.sql

ALTER EVENT event_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^ meta.event-name.sql
    ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 1 HOUR + INTERVAL 3 MINUTE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                                   ^ keyword.operator.arithmetic.sql
--                                     ^^^^^^^^ storage.type.interval.sql
--                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^^^^ keyword.other.unit.sql
--                                                     ^ keyword.operator.arithmetic.sql
--                                                       ^^^^^^^^ storage.type.interval.sql
--                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^^^^^^ keyword.other.unit.sql

ALTER EVENT event_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^ meta.event-name.sql
    ON SCHEDULE EVERY 1 MONTH
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^ keyword.other.ddl.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^^^^^ keyword.other.unit.sql

    STARTS CURRENT_TIMESTAMP + INTERVAL 1 MONTH
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                           ^ keyword.operator.arithmetic.sql
--                             ^^^^^^^^ storage.type.interval.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^^^^^ keyword.other.unit.sql

    ENDS CURRENT_TIMESTAMP + INTERVAL 1 MONTH + INTERVAL 1 WEEK
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                         ^ keyword.operator.arithmetic.sql
--                           ^^^^^^^^ storage.type.interval.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^^^^^ keyword.other.unit.sql
--                                            ^ keyword.operator.arithmetic.sql
--                                              ^^^^^^^^ storage.type.interval.sql
--                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^^^^ keyword.other.unit.sql

    ON COMPLETION PRESERVE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^ constant.language.sql

    ON COMPLETION NOT PRESERVE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^^^ constant.language.sql

    ENABLE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^ keyword.other.ddl.sql

    DISABLE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^^ keyword.other.ddl.sql

    DISABLE ON SLAVE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql

    COMMENT 'my comment'
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

    DO UPDATE myschema.mytable SET mycol = mycol + 1;
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^ meta.statement.alter.sql meta.event.sql
--    ^ meta.statement.alter.sql - meta.event - meta.statement.update
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.statement.update.sql
--                                                  ^ - meta.statement
--  ^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^^^^ meta.table-name.sql
--                             ^^^ keyword.other.dml.sql
--                                 ^^^^^ meta.column-name.sql
--                                       ^ keyword.operator.assignment.sql
--                                         ^^^^^ meta.column-name.sql
--                                               ^ keyword.operator.arithmetic.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Alter Table Statements
-- https://mariadb.com/kb/en/alter-table
--
-- ALTER [ONLINE] [IGNORE] TABLE [IF EXISTS] tbl_name
--     [WAIT n | NOWAIT]
--     alter_specification [, alter_specification] ...
--
-- alter_specification:
--     table_option ...
--   | ADD [COLUMN] [IF NOT EXISTS] col_name column_definition
--         [FIRST | AFTER col_name ]
--   | ADD [COLUMN] [IF NOT EXISTS] (col_name column_definition,...)
--   | ADD {INDEX|KEY} [IF NOT EXISTS] [index_name]
--         [index_type] (index_col_name,...) [index_option] ...
--   | ADD [CONSTRAINT [symbol]] PRIMARY KEY
--         [index_type] (index_col_name,...) [index_option] ...
--   | ADD [CONSTRAINT [symbol]]
--         UNIQUE [INDEX|KEY] [index_name]
--         [index_type] (index_col_name,...) [index_option] ...
--   | ADD FULLTEXT [INDEX|KEY] [index_name]
--         (index_col_name,...) [index_option] ...
--   | ADD SPATIAL [INDEX|KEY] [index_name]
--         (index_col_name,...) [index_option] ...
--   | ADD [CONSTRAINT [symbol]]
--         FOREIGN KEY [IF NOT EXISTS] [index_name] (index_col_name,...)
--         reference_definition
--   | ADD PERIOD FOR SYSTEM_TIME (start_column_name, end_column_name)
--   | ALTER [COLUMN] col_name SET DEFAULT literal | (expression)
--   | ALTER [COLUMN] col_name DROP DEFAULT
--   | ALTER {INDEX|KEY} index_name [NOT] INVISIBLE
--   | CHANGE [COLUMN] [IF EXISTS] old_col_name new_col_name column_definition
--         [FIRST | AFTER col_name]
--   | MODIFY [COLUMN] [IF EXISTS] col_name column_definition
--         [FIRST | AFTER col_name]
--   | DROP [COLUMN] [IF EXISTS] col_name [RESTRICT|CASCADE]
--   | DROP PRIMARY KEY
--   | DROP {INDEX|KEY} [IF EXISTS] index_name
--   | DROP FOREIGN KEY [IF EXISTS] index_name
--   | DROP CONSTRAINT [IF EXISTS] constraint_name
--   | DISABLE KEYS
--   | ENABLE KEYS
--   | RENAME [TO] new_tbl_name
--   | ORDER BY col_name [, col_name] ...
--   | RENAME COLUMN old_col_name TO new_col_name
--   | RENAME {INDEX|KEY} old_index_name TO new_index_name
--   | CONVERT TO CHARACTER SET charset_name [COLLATE collation_name]
--   | [DEFAULT] CHARACTER SET [=] charset_name
--   | [DEFAULT] COLLATE [=] collation_name
--   | DISCARD TABLESPACE
--   | IMPORT TABLESPACE
--   | ALGORITHM [=] {DEFAULT|INPLACE|COPY|NOCOPY|INSTANT}
--   | LOCK [=] {DEFAULT|NONE|SHARED|EXCLUSIVE}
--   | FORCE
--   | partition_options
--   | CONVERT TABLE normal_table TO partition_definition
--   | CONVERT PARTITION partition_name TO TABLE tbl_name
--   | ADD PARTITION [IF NOT EXISTS] (partition_definition)
--   | DROP PARTITION [IF EXISTS] partition_names
--   | COALESCE PARTITION number
--   | REORGANIZE PARTITION [partition_names INTO (partition_definitions)]
--   | ANALYZE PARTITION partition_names
--   | CHECK PARTITION partition_names
--   | OPTIMIZE PARTITION partition_names
--   | REBUILD PARTITION partition_names
--   | REPAIR PARTITION partition_names
--   | EXCHANGE PARTITION partition_name WITH TABLE tbl_name
--   | REMOVE PARTITIONING
--   | ADD SYSTEM VERSIONING
--   | DROP SYSTEM VERSIONING
--
-- index_col_name:
--     col_name [(length)] [ASC | DESC]
--
-- index_type:
--     USING {BTREE | HASH | RTREE}
--
-- index_option:
--     [ KEY_BLOCK_SIZE [=] value
--   | index_type
--   | WITH PARSER parser_name
--   | COMMENT 'string'
--   | CLUSTERING={YES| NO} ]
--   [ IGNORED | NOT IGNORED ]
--
-- table_options:
--     table_option [[,] table_option] ...
-- ----------------------------------------------------------------------------

ALTER ONLINE IGNORE TABLE IF EXISTS tbl_name WAIT 100
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ 
-- ^^ keyword.other.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ keyword.other.ddl.sql
--                        ^^ keyword.control.conditional.if.sql
--                           ^^^^^^ keyword.operator.logical.sql
--                                  ^^^^^^^^ meta.table-name.sql
--                                           ^^^^ keyword.other.ddl.sql
--                                                ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql

    ADD id INTEGER PRIMARY KEY
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^^^^ storage.type.sql
--                 ^^^^^^^^^^^ storage.modifier.sql

    ADD COLUMN id INTEGER PRIMARY KEY
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                        ^^^^^^^^^^^ storage.modifier.sql

    ADD COLUMN IF NOT EXISTS id INTEGER PRIMARY KEY
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^^ meta.column-name.sql variable.other.member.declaration.sql
--                              ^^^^^^^ storage.type.sql
--                                      ^^^^^^^^^^^ storage.modifier.sql

    ADD (id INTEGER PRIMARY KEY, )
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--      ^ punctuation.section.group.begin.sql
--       ^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^^^^^^^ storage.type.sql
--                  ^^^^^^^^^^^ storage.modifier.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ punctuation.section.group.end.sql

    ADD COLUMN (id INTEGER PRIMARY KEY, ) FIRST
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--             ^ punctuation.section.group.begin.sql
--              ^^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^ storage.type.sql
--                         ^^^^^^^^^^^ storage.modifier.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^ punctuation.section.group.end.sql
--                                        ^^^^^ keyword.other.position.sql

    ADD COLUMN IF NOT EXISTS (id INTEGER PRIMARY KEY, ) AFTER col
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^ meta.column-name.sql variable.other.member.declaration.sql
--                               ^^^^^^^ storage.type.sql
--                                       ^^^^^^^^^^^ storage.modifier.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                      ^^^^^ keyword.other.position.sql
--                                                            ^^^ meta.column-name.sql

    ADD COLUMN stockValue DEC(10,2) GENERATED ALWAYS AS (buyprice*quantityinstock) STORED;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                                                                       ^ - meta.statement
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                        ^^^^^^^^^ storage.type.sql
--                           ^^^^^^ meta.parens.sql
--                           ^ punctuation.definition.parens.begin.sql
--                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.separator.sequence.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.definition.parens.end.sql
--                                  ^^^^^^^^^ storage.modifier.sql
--                                            ^^^^^^ storage.modifier.sql
--                                                   ^^ keyword.operator.assignment.as.sql
--                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                                                      ^ punctuation.section.group.begin.sql
--                                                       ^^^^^^^^ meta.column-name.sql
--                                                               ^ keyword.operator.arithmetic.sql
--                                                                ^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                                               ^ punctuation.section.group.end.sql
--                                                                                 ^^^^^^ storage.modifier.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
--  ADD {INDEX|KEY} [IF NOT EXISTS] [index_name]
--      [index_type] (index_col_name,...) [index_option] ...
--  ADD FULLTEXT [INDEX|KEY] [index_name]
--      (index_col_name,...) [index_option] ...
--  ADD SPATIAL [INDEX|KEY] [index_name]
--      (index_col_name,...) [index_option] ...
-- ----------------------------------------------------------------------------

ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

    ADD INDEX index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^^ meta.index-name.sql

    ADD INDEX IF NOT EXISTS index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^ keyword.operator.logical.sql
--                   ^^^^^^ keyword.operator.logical.sql
--                          ^^^^^^^^^^ meta.index-name.sql

    ADD FULLTEXT INDEX index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^ keyword.other.ddl.sql
--                     ^^^^^^^^^^ meta.index-name.sql

    ADD SPATIAL INDEX index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^^^ keyword.other.ddl.sql
--                    ^^^^^^^^^^ meta.index-name.sql

    ADD KEY index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^ meta.index-name.sql

    ADD FULLTEXT KEY index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^^^^^^^^^ meta.index-name.sql

    ADD SPATIAL KEY index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^ meta.index-name.sql

    ADD KEY IF NOT EXISTS index_name,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^ keyword.other.ddl.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ keyword.operator.logical.sql
--                        ^^^^^^^^^^ meta.index-name.sql
--                                  ^ punctuation.separator.sequence.sql

    ADD INDEX index_name USING BTREE (col1, col2, col3),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^^ meta.index-name.sql
--                       ^^^^^ keyword.other.ddl.sql
--                             ^^^^^ constant.language.sql
--                                   ^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^ meta.column-name.sql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^^^^ meta.column-name.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^^ meta.column-name.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                     ^ punctuation.separator.sequence.sql

    ADD INDEX index_name (col1, col2, col3) USING BTREE KEY_BLOCK_SIZE 10 WITH PARSER parser CLUSTERING = NO NOT IGNORED
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                                                        ^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--                                                                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^^ meta.index-name.sql
--                       ^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^ meta.column-name.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^^^^ keyword.other.ddl.sql
--                                                ^^^^^ constant.language.sql
--                                                      ^^^^^^^^^^^^^^ keyword.other.ddl.sql
--                                                                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                        ^^^^ keyword.other.ddl.sql
--                                                                             ^^^^^^ keyword.other.ddl.sql
--                                                                                    ^^^^^^ meta.other-name.sql
--                                                                                           ^^^^^^^^^^ keyword.other.ddl.sql
--                                                                                                      ^ keyword.operator.comparison.sql
--                                                                                                        ^^ constant.language.boolean.sql
--                                                                                                           ^^^ keyword.operator.logical.sql
--                                                                                                               ^^^^^^^ keyword.other.ddl.sql

-- ----------------------------------------------------------------------------
--   ADD [CONSTRAINT [symbol]]
--       FOREIGN KEY [IF NOT EXISTS] [index_name] (index_col_name,...)
--       reference_definition
-- ----------------------------------------------------------------------------

ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

    ADD FOREIGN KEY (col1, col2),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^^^ meta.group.table-columns.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^^^^ meta.column-name.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^ meta.column-name.sql
--                             ^ punctuation.section.group.end.sql
--                              ^ punctuation.separator.sequence.sql

    ADD FOREIGN KEY IF NOT EXISTS (col1, col2),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^ keyword.operator.logical.sql
--                         ^^^^^^ keyword.operator.logical.sql
--                                ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^^^^ meta.column-name.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^^ meta.column-name.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.separator.sequence.sql

    ADD FOREIGN KEY index_name (col1, col2) REFERENCES (col1, col2),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^ meta.index-name.sql
--                             ^^^^^^^^^^^^ meta.group.table-columns.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^ meta.column-name.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^^^^^^^^^ storage.modifier.sql
--                                                     ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                                     ^ punctuation.section.group.begin.sql
--                                                      ^^^^ meta.column-name.sql
--                                                          ^ punctuation.separator.sequence.sql
--                                                            ^^^^ meta.column-name.sql
--                                                                ^ punctuation.section.group.end.sql
--                                                                 ^ punctuation.separator.sequence.sql

    ADD FOREIGN KEY IF NOT EXISTS index_name (col1, col2),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^ keyword.operator.logical.sql
--                         ^^^^^^ keyword.operator.logical.sql
--                                ^^^^^^^^^^ meta.index-name.sql
--                                           ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                           ^ punctuation.section.group.begin.sql
--                                            ^^^^ meta.column-name.sql
--                                                ^ punctuation.separator.sequence.sql
--                                                  ^^^^ meta.column-name.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.separator.sequence.sql

    ADD CONSTRAINT FOREIGN KEY index_name (col1, col2),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^^ keyword.other.ddl.sql
--                         ^^^ keyword.other.ddl.sql
--                             ^^^^^^^^^^ meta.index-name.sql
--                                        ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^^^^ meta.column-name.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^ meta.column-name.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.separator.sequence.sql

    ADD CONSTRAINT symbol FOREIGN KEY index_name (col1, col2) REFERENCES (col1, col2),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^ meta.constraint-name.sql
--                        ^^^^^^^ keyword.other.ddl.sql
--                                ^^^ keyword.other.ddl.sql
--                                    ^^^^^^^^^^ meta.index-name.sql
--                                               ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                               ^ punctuation.section.group.begin.sql
--                                                ^^^^ meta.column-name.sql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^^^^ meta.column-name.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                            ^^^^^^^^^^ storage.modifier.sql
--                                                                       ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                                                       ^ punctuation.section.group.begin.sql
--                                                                        ^^^^ meta.column-name.sql
--                                                                            ^ punctuation.separator.sequence.sql
--                                                                              ^^^^ meta.column-name.sql
--                                                                                  ^ punctuation.section.group.end.sql
--                                                                                   ^ punctuation.separator.sequence.sql

-- ----------------------------------------------------------------------------
--   ADD [CONSTRAINT [symbol]] PRIMARY KEY
--       [index_type] (index_col_name,...) [index_option] ...
-- ----------------------------------------------------------------------------

ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

    ADD PRIMARY KEY (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                               ^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--                                                 ^ - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^^^ meta.group.table-columns.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^^^^ meta.column-name.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^ meta.column-name.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^^^ keyword.other.ddl.sql
--                                    ^^^^^^ keyword.other.ddl.sql
--                                           ^^^^^^ meta.other-name.sql
--                                                 ^ punctuation.separator.sequence.sql

    ADD CONSTRAINT PRIMARY KEY (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                          ^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--                                                            ^ - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^^ keyword.other.ddl.sql
--                         ^^^ keyword.other.ddl.sql
--                             ^^^^^^^^^^^^ meta.group.table-columns.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^ meta.column-name.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^^^ keyword.other.ddl.sql
--                                               ^^^^^^ keyword.other.ddl.sql
--                                                      ^^^^^^ meta.other-name.sql
--                                                            ^ punctuation.separator.sequence.sql

    ADD CONSTRAINT symbol PRIMARY KEY (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                                 ^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--                                                                   ^ - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^ meta.constraint-name.sql
--                        ^^^^^^^ keyword.other.ddl.sql
--                                ^^^ keyword.other.ddl.sql
--                                    ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^^^^ meta.column-name.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^^ meta.column-name.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^^^ keyword.other.ddl.sql
--                                                      ^^^^^^ keyword.other.ddl.sql
--                                                             ^^^^^^ meta.other-name.sql
--                                                                   ^ punctuation.separator.sequence.sql

    ADD CONSTRAINT symbol PRIMARY KEY USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                                             ^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--                                                                               ^ - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^ meta.constraint-name.sql
--                        ^^^^^^^ keyword.other.ddl.sql
--                                ^^^ keyword.other.ddl.sql
--                                    ^^^^^ keyword.other.ddl.sql
--                                          ^^^^^ constant.language.sql
--                                                ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                                ^ punctuation.section.group.begin.sql
--                                                 ^^^^ meta.column-name.sql
--                                                     ^ punctuation.separator.sequence.sql
--                                                       ^^^^ meta.column-name.sql
--                                                           ^ punctuation.section.group.end.sql
--                                                             ^^^^ keyword.other.ddl.sql
--                                                                  ^^^^^^ keyword.other.ddl.sql
--                                                                         ^^^^^^ meta.other-name.sql
--                                                                               ^ punctuation.separator.sequence.sql

-- ----------------------------------------------------------------------------
--   ADD [CONSTRAINT [symbol]]
--       UNIQUE [INDEX|KEY] [index_name]
--       [index_type] (index_col_name,...) [index_option] ...
-- ----------------------------------------------------------------------------

ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

    ADD UNIQUE INDEX index_name USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.clause.with
--                                                       ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.clause.with.sql
--                                                                         ^ meta.statement.alter.sql - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^^^^^^^^^^ meta.index-name.sql
--                              ^^^^^ keyword.other.ddl.sql
--                                    ^^^^^ constant.language.sql
--                                          ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^^^^ meta.column-name.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^ meta.column-name.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                       ^^^^ keyword.other.ddl.sql
--                                                            ^^^^^^ keyword.other.ddl.sql
--                                                                   ^^^^^^ meta.other-name.sql
--                                                                         ^ punctuation.separator.sequence.sql

    ADD UNIQUE KEY index_name USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.clause.with
--                                                     ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.clause.with.sql
--                                                                       ^ meta.statement.alter.sql - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^ meta.index-name.sql
--                            ^^^^^ keyword.other.ddl.sql
--                                  ^^^^^ constant.language.sql
--                                        ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^^^^ meta.column-name.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^ meta.column-name.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                     ^^^^ keyword.other.ddl.sql
--                                                          ^^^^^^ keyword.other.ddl.sql
--                                                                 ^^^^^^ meta.other-name.sql
--                                                                       ^ punctuation.separator.sequence.sql

    ADD CONSTRAINT UNIQUE KEY index_name USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.clause.with
--                                                                ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.clause.with.sql
--                                                                                  ^ meta.statement.alter.sql - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^ keyword.other.ddl.sql
--                        ^^^ keyword.other.ddl.sql
--                            ^^^^^^^^^^ meta.index-name.sql
--                                       ^^^^^ keyword.other.ddl.sql
--                                             ^^^^^ constant.language.sql
--                                                   ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                                   ^ punctuation.section.group.begin.sql
--                                                    ^^^^ meta.column-name.sql
--                                                        ^ punctuation.separator.sequence.sql
--                                                          ^^^^ meta.column-name.sql
--                                                              ^ punctuation.section.group.end.sql
--                                                                ^^^^ keyword.other.ddl.sql
--                                                                     ^^^^^^ keyword.other.ddl.sql
--                                                                            ^^^^^^ meta.other-name.sql
--                                                                                  ^ punctuation.separator.sequence.sql

    ADD CONSTRAINT symbol UNIQUE KEY index_name USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.clause.with
--                                                                       ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.clause.with.sql
--                                                                                         ^ meta.statement.alter.sql - meta.clause.with
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^ meta.constraint-name.sql
--                        ^^^^^^ keyword.other.ddl.sql
--                               ^^^ keyword.other.ddl.sql
--                                   ^^^^^^^^^^ meta.index-name.sql
--                                              ^^^^^ keyword.other.ddl.sql
--                                                    ^^^^^ constant.language.sql
--                                                          ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                                          ^ punctuation.section.group.begin.sql
--                                                           ^^^^ meta.column-name.sql
--                                                               ^ punctuation.separator.sequence.sql
--                                                                 ^^^^ meta.column-name.sql
--                                                                     ^ punctuation.section.group.end.sql
--                                                                       ^^^^ keyword.other.ddl.sql
--                                                                            ^^^^^^ keyword.other.ddl.sql
--                                                                                   ^^^^^^ meta.other-name.sql
--                                                                                         ^ punctuation.separator.sequence.sql

-- ----------------------------------------------------------------------------
--   ADD PARTITION ...
--   ADD PERIOD ...
--   ADD SYSTEM VERSIONING
-- ----------------------------------------------------------------------------

    ADD PARTITION (
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^ keyword.other.ddl.sql
--                ^^ meta.group.partitions.sql
--                ^ punctuation.section.group.begin.sql
--
            partition1
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--          ^^^^^^^^^^ entity.name.struct.partition.sql
            VALUES LESS THAN MAXVALUE
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^ keyword.operator.logical.sql
--                           ^^^^^^^^ constant.language.sql
    ),
-- <- meta.statement.alter.sql
-- ^^^ meta.statement.alter.sql
--  ^ punctuation.section.group.end.sql
--   ^ punctuation.separator.sequence.sql

    ADD PARTITION IF NOT EXISTS (partition1 DATA DIRECTORY '../dir'),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^ keyword.other.ddl.sql
--                ^^ keyword.control.conditional.if.sql
--                   ^^^ keyword.operator.logical.sql
--                       ^^^^^^ keyword.operator.logical.sql
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.partitions.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^^^^^^^ entity.name.struct.partition.sql
--                                          ^^^^ variable.parameter.sql
--                                               ^^^^^^^^^ variable.parameter.sql
--                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                          ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                 ^ punctuation.section.group.end.sql
--                                                                  ^ punctuation.separator.sequence.sql

    ADD PERIOD FOR SYSTEM_TIME (start_column_name, end_column_name),
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^^ keyword.other.ddl.sql
--                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                                ^ punctuation.section.group.end.sql
--                                                                 ^ punctuation.separator.sequence.sql

    ADD SYSTEM VERSIONING
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^^^^^^^^ constant.language.sql

-- ----------------------------------------------------------------------------
--   CHANGE [COLUMN] [IF EXISTS] old_col_name new_col_name column_definition
--       [FIRST | AFTER col_name]
-- ----------------------------------------------------------------------------

ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

    CHANGE old_col new_col INTEGER NOT NULL FIRST
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^ meta.column-name.sql
--                 ^^^^^^^ meta.column-name.sql
--                         ^^^^^^^ storage.type.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^^^^ constant.language.null.sql
--                                          ^^^^^ keyword.other.position.sql

    CHANGE IF EXISTS old_col new_col INTEGER NOT NULL AFTER col
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^^^^^^^ meta.column-name.sql
--                           ^^^^^^^ meta.column-name.sql
--                                   ^^^^^^^ storage.type.sql
--                                           ^^^ keyword.operator.logical.sql
--                                               ^^^^ constant.language.null.sql
--                                                    ^^^^^ keyword.other.position.sql
--                                                          ^^^ meta.column-name.sql

    CHANGE COLUMN old_col new_col INTEGER NOT NULL FIRST
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^ meta.column-name.sql
--                        ^^^^^^^ meta.column-name.sql
--                                ^^^^^^^ storage.type.sql
--                                        ^^^ keyword.operator.logical.sql
--                                            ^^^^ constant.language.null.sql
--                                                 ^^^^^ keyword.other.position.sql

    CHANGE COLUMN IF EXISTS old_col new_col INTEGER NOT NULL AFTER col
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^ keyword.control.conditional.if.sql
--                   ^^^^^^ keyword.operator.logical.sql
--                          ^^^^^^^ meta.column-name.sql
--                                  ^^^^^^^ meta.column-name.sql
--                                          ^^^^^^^ storage.type.sql
--                                                  ^^^ keyword.operator.logical.sql
--                                                      ^^^^ constant.language.null.sql
--                                                           ^^^^^ keyword.other.position.sql
--                                                                 ^^^ meta.column-name.sql

    CHANGE COLUMN old_col new_col ENUM('foo', 'bar')
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^ meta.column-name.sql
--                        ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                ^^^^ storage.type.sql - meta.parens
--                                    ^^^^^^^^^^^^^^ meta.group.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ punctuation.section.group.end.sql

-- ----------------------------------------------------------------------------
--   MODIFY [COLUMN] [IF EXISTS] col_name column_definition
--       [FIRST | AFTER col_name]
-- ----------------------------------------------------------------------------

ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

    MODIFY col_name INTEGER NOT NULL FIRST
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^ meta.column-name.sql
--                  ^^^^^^^ storage.type.sql
--                          ^^^ keyword.operator.logical.sql
--                              ^^^^ constant.language.null.sql
--                                   ^^^^^ keyword.other.position.sql

    MODIFY IF EXISTS col_name INTEGER NOT NULL AFTER col
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^^^^^^^ meta.column-name.sql
--                            ^^^^^^^ storage.type.sql
--                                    ^^^ keyword.operator.logical.sql
--                                        ^^^^ constant.language.null.sql
--                                             ^^^^^ keyword.other.position.sql
--                                                   ^^^ meta.column-name.sql

    MODIFY COLUMN col_name INTEGER NOT NULL FIRST
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^ meta.column-name.sql
--                         ^^^^^^^ storage.type.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^^^^ constant.language.null.sql
--                                          ^^^^^ keyword.other.position.sql

    MODIFY COLUMN IF EXISTS col_name INTEGER NOT NULL AFTER col
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^ keyword.control.conditional.if.sql
--                   ^^^^^^ keyword.operator.logical.sql
--                          ^^^^^^^ meta.column-name.sql
--                                   ^^^^^^^ storage.type.sql
--                                           ^^^ keyword.operator.logical.sql
--                                               ^^^^ constant.language.null.sql
--                                                    ^^^^^ keyword.other.position.sql
--                                                          ^^^ meta.column-name.sql

-- ----------------------------------------------------------------------------
--   DROP [COLUMN] [IF EXISTS] col_name [RESTRICT|CASCADE]
--   DROP PRIMARY KEY
--   DROP {INDEX|KEY} [IF EXISTS] index_name
--   DROP FOREIGN KEY [IF EXISTS] fk_symbol
--   DROP CONSTRAINT [IF EXISTS] constraint_name
--   DROP PARTITION [IF EXISTS] partition_names
--   DROP SYSTEM VERSIONING
-- ----------------------------------------------------------------------------

ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

    DROP col_name RESTRICT
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^ meta.column-name.sql
--                ^^^^^^^^ keyword.other.ddl.sql

    DROP IF EXISTS col_name RESTRICT
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^ keyword.control.conditional.if.sql
--          ^^^^^^ keyword.operator.logical.sql
--                 ^^^^^^^^ meta.column-name.sql
--                          ^^^^^^^^ keyword.other.ddl.sql

    DROP COLUMN col_name CASCADE
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^ meta.column-name.sql
--                       ^^^^^^^ keyword.other.ddl.sql

    DROP COLUMN IF EXISTS col_name CASCADE
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ keyword.other.ddl.sql
--              ^^ keyword.control.conditional.if.sql
--                 ^^^^^^ keyword.operator.logical.sql
--                        ^^^^^^^^ meta.column-name.sql
--                                 ^^^^^^^ keyword.other.ddl.sql

    DROP CONSTRAINT constraint_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^^^^^^ meta.constraint-name.sql

    DROP CONSTRAINT IF EXISTS constraint_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^^^^^^^^^^^^^^^ meta.constraint-name.sql

    DROP INDEX index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^ keyword.other.ddl.sql
--             ^^^^^^^^^^ meta.index-name.sql

    DROP INDEX IF EXISTS index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^^^^ keyword.operator.logical.sql
--                       ^^^^^^^^^^ meta.index-name.sql

    DROP KEY index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ meta.index-name.sql

    DROP KEY IF EXISTS index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ keyword.operator.logical.sql
--                     ^^^^^^^^^^ meta.index-name.sql

    DROP FOREIGN KEY index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^^^^^^^^^ meta.index-name.sql

    DROP FOREIGN KEY IF EXISTS index_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^ keyword.control.conditional.if.sql
--                      ^^^^^^ keyword.operator.logical.sql
--                             ^^^^^^^^^^ meta.index-name.sql

    DROP PRIMARY KEY
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^ keyword.other.ddl.sql

    DROP PARTITION partition_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^^^^^ meta.partition-name.sql

    DROP PARTITION IF EXISTS partition_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^ keyword.other.ddl.sql
--                 ^^ keyword.control.conditional.if.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^^^^^^^^^^^^^^ meta.partition-name.sql

    DROP SYSTEM VERSIONING
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^ constant.language.sql

-- ----------------------------------------------------------------------------
--   RENAME ...
-- ----------------------------------------------------------------------------

ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

    RENAME new_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^ meta.table-name.sql

    RENAME TO new_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^ keyword.other.ddl.sql
--            ^^^^^^^^ meta.table-name.sql

    RENAME COLUMN name TO new_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^^^ meta.column-name.sql
--                     ^^ keyword.other.ddl.sql
--                        ^^^^^^^^ meta.column-name.sql

    RENAME INDEX name TO new_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^ keyword.other.ddl.sql
--               ^^^^ meta.index-name.sql
--                    ^^ keyword.other.ddl.sql
--                       ^^^^^^^^ meta.index-name.sql

    RENAME KEY name TO new_name
-- <- meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^ keyword.other.ddl.sql
--             ^^^^ meta.index-name.sql
--                  ^^ keyword.other.ddl.sql
--                     ^^^^^^^^ meta.index-name.sql

ALTER TABLE tbl_name ALGORITHM = INPLACE
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql
--                   ^^^^^^^^^ keyword.other.ddl.sql
--                             ^ keyword.operator.assignment.sql
--                               ^^^^^^^ constant.language.sql

-- ----------------------------------------------------------------------------
-- Alter User Statements
-- https://mariadb.com/kb/en/alter-user
--
-- ALTER USER [IF EXISTS]
--  user_specification [,user_specification] ...
--   [REQUIRE {NONE | tls_option [[AND] tls_option] ...}]
--   [WITH resource_option [resource_option] ...]
--   [lock_option] [password_option]
--
-- user_specification:
--   username [authentication_option]
--
-- authentication_option:
--   IDENTIFIED BY 'password'
--   | IDENTIFIED BY PASSWORD 'password_hash'
--   | IDENTIFIED {VIA|WITH} authentication_rule [OR authentication_rule] ...
--
-- authentication_rule:
--   authentication_plugin
--   | authentication_plugin {USING|AS} 'authentication_string'
--   | authentication_plugin {USING|AS} PASSWORD('password')
--
-- tls_option
--   SSL
--   | X509
--   | CIPHER 'cipher'
--   | ISSUER 'issuer'
--   | SUBJECT 'subject'
--
-- resource_option
--   MAX_QUERIES_PER_HOUR count
--   | MAX_UPDATES_PER_HOUR count
--   | MAX_CONNECTIONS_PER_HOUR count
--   | MAX_USER_CONNECTIONS count
--   | MAX_STATEMENT_TIME time
--
-- password_option:
--   PASSWORD EXPIRE
--   | PASSWORD EXPIRE DEFAULT
--   | PASSWORD EXPIRE NEVER
--   | PASSWORD EXPIRE INTERVAL N DAY
--
-- lock_option:
--     ACCOUNT LOCK
--   | ACCOUNT UNLOCK
-- ----------------------------------------------------------------------------

ALTER USER IF EXISTS
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^ meta.statement.alter.sql
--    ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
-- ^^ keyword.other.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
    user1,
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^ meta.username.sql
--       ^ punctuation.separator.sequence.sql

    user2 IDENTIFIED BY 'password',
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^ meta.username.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^ keyword.other.ddl.sql
--                      ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                ^ punctuation.separator.sequence.sql

    user3 IDENTIFIED BY PASSWORD 'password_hash',
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^ meta.username.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^ keyword.other.ddl.sql
--                      ^^^^^^^^ storage.modifier.sql
--                               ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                              ^ punctuation.separator.sequence.sql

    user4 IDENTIFIED VIA
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^ meta.username.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^^ keyword.other.ddl.sql

        auth_plugin1,
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                  ^ punctuation.separator.sequence.sql

        auth_plugin2 AS 'auth_string',
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ punctuation.separator.sequence.sql

        auth_plugin3 USING 'auth_string',
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^^^^ keyword.other.ddl.sql
--                         ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ punctuation.separator.sequence.sql

        auth_plugin4 AS PASSWORD('password')
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                      ^^^^^^^^ support.function.sql
--                              ^^^^^^^^^^^^ meta.group.sql
--                              ^ punctuation.section.arguments.begin.sql
--                               ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ punctuation.section.arguments.end.sql

    REQUIRE NONE
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^ constant.language.null.sql

    REQUIRE SSL AND CIPHER 'ciphername' X509 AND SUBJECT 'subject'
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^ constant.language.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ constant.language.sql
--                         ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^^^^ constant.language.sql
--                                           ^^^ keyword.operator.logical.sql
--                                               ^^^^^^^ constant.language.sql
--                                                       ^^^^^^^^^ meta.string.sql string.quoted.single.sql

    WITH MAX_QUERIES_PER_HOUR 5
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    WITH MAX_UPDATES_PER_HOUR 5
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    WITH MAX_CONNECTIONS_PER_HOUR 5
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    WITH MAX_USER_CONNECTIONS 5
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    WITH MAX_STATEMENT_TIME 5
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^ constant.language.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql

    ACCOUNT LOCK
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^ constant.language.sql

    ACCOUNT UNLOCK
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^^^ constant.language.sql

    PASSWORD EXPIRE DEFAULT
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^ constant.language.default.sql

    PASSWORD EXPIRE NEVER
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ constant.language.sql

    PASSWORD EXPIRE INTERVAL 5 DAY
-- <- meta.statement.alter.sql meta.user.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.user.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^ storage.type.interval.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^^ keyword.other.unit.sql


-- ----------------------------------------------------------------------------
-- Drop Statements
-- https://mariadb.com/kb/en/drop
-- ----------------------------------------------------------------------------

DROP
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql
-- ^ keyword.other.ddl.sql
--  ^ - keyword


-- ----------------------------------------------------------------------------
-- Drop Database Statements
-- https://mariadb.com/kb/en/drop-database
--
-- DROP {DATABASE | SCHEMA} [IF EXISTS] db_name
-- ----------------------------------------------------------------------------

DROP DATABASE db_name ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.database
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.database.sql
--                   ^ meta.statement.drop.sql - meta.database
--                    ^ - meta.statement
-- ^ keyword.other.ddl.sql
--  ^ - keyword
--   ^^^^^^^^ keyword.other.ddl.sql
--           ^ - keyword
--            ^^^^^^^ meta.database-name.sql
--                    ^ punctuation.terminator.statement.sql

DROP DATABASE IF EXISTS db_name ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.database
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.database.sql
--                             ^ meta.statement.drop.sql - meta.database
--                              ^ - meta.statement
-- ^ keyword.other.ddl.sql
--  ^ - keyword
--   ^^^^^^^^ keyword.other.ddl.sql
--           ^ - keyword
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ keyword.operator.logical.sql
--                      ^^^^^^^ meta.database-name.sql
--                              ^ punctuation.terminator.statement.sql

DROP SCHEMA schema_name ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                      ^ - meta.statement
-- ^ keyword.other.ddl.sql
--  ^ - keyword
--   ^^^^^^ keyword.other.ddl.sql
--         ^ - keyword
--          ^^^^^^^^^^^ meta.database.sql meta.database-name.sql
--                      ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Drop Event Statements
-- https://mariadb.com/kb/en/drop-event
--
-- DROP EVENT [IF EXISTS] event_name
-- ----------------------------------------------------------------------------

DROP EVENT event ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.event - meta.user
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.event.sql
--              ^ meta.statement.drop.sql - meta.event
--               ^ - meta.statement
-- ^ keyword.other.ddl.sql
--  ^ - keyword
--   ^^^^^ keyword.other.ddl.sql
--        ^ - keyword - meta.event-name
--         ^^^^^ meta.event-name.sql
--              ^ - meta.event-name
--               ^ punctuation.terminator.statement.sql

DROP EVENT IF EXISTS event ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.event - meta.user
--   ^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.event.sql
--                        ^ meta.statement.drop.sql - meta.event
--                         ^ - meta.statement
-- ^ keyword.other.ddl.sql
--  ^ - keyword
--   ^^^^^ keyword.other.ddl.sql
--        ^ - keyword
--         ^^ keyword.control.conditional.if.sql
--           ^ - keyword
--            ^^^^^^ keyword.operator.logical.sql
--                  ^ - keyword - meta.event-name
--                   ^^^^^ meta.event-name.sql
--                        ^ - meta.event-name
--                         ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Drop Index Statements
-- https://mariadb.com/kb/en/drop-index
--
-- DROP INDEX [IF EXISTS] index_name ON tbl_name
--     [WAIT n |NOWAIT]
-- ----------------------------------------------------------------------------

DROP INDEX index_name ON tbl_name NOWAIT;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                                      ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^ meta.index-name.sql
--                    ^^ keyword.other.sql
--                       ^^^^^^^^ meta.table-name.sql
--                                ^^^^^^ keyword.other.ddl.sql
--                                      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- Drop Role Statements
-- https://mariadb.com/kb/en/drop-role
--
-- DROP ROLE [IF EXISTS] role_name [,role_name ...]
-- ----------------------------------------------------------------------------

DROP ROLE role ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.user
--   ^^^^^^^^^^ meta.statement.drop.sql meta.user.sql
--             ^ - meta.statement
-- ^ keyword.other.ddl.sql
--  ^ - keyword
--   ^^^^ keyword.other.ddl.sql
--       ^ - keyword
--        ^^^^ meta.username.sql
--             ^ punctuation.terminator.statement.sql

DROP ROLE IF EXISTS role1, role2, role3;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.user
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.user.sql
--                                     ^ - meta.statement
-- ^ keyword.other.ddl.sql
--  ^ - keyword
--   ^^^^ keyword.other.ddl.sql
--       ^ - keyword
--        ^^ keyword.control.conditional.if.sql
--          ^ - keyword
--           ^^^^^^ keyword.operator.logical.sql
--                 ^ - keyword
--                  ^^^^^ meta.username.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^^ meta.username.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^ meta.username.sql
--                                     ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Drop User Statements
-- https://mariadb.com/kb/en/drop-user
--
-- DROP USER [IF EXISTS] user_name [, user_name] ...
-- ----------------------------------------------------------------------------

DROP USER bob@'%' ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.user
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.user.sql
--                ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^^^^^^ meta.username.sql
--           ^ punctuation.accessor.at.sql
--            ^ punctuation.definition.identifier.begin.sql
--             ^ constant.other.wildcard.percent.sql
--              ^ punctuation.definition.identifier.end.sql
--                ^ punctuation.terminator.statement.sql

DROP USER iffy ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.user
--   ^^^^^^^^^^ meta.statement.drop.sql meta.user.sql
--             ^ - meta.statement
--   ^^^^ keyword.other.ddl.sql
--        ^^^^ meta.username.sql
--             ^ punctuation.terminator.statement.sql

DROP USER IF EXISTS ify, clara@localhost ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^ meta.statement.drop.sql - meta.user
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.user.sql
--                                       ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql
--                  ^^^ meta.username.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^^^^^^^^^^ meta.username.sql
--                            ^ punctuation.accessor.at.sql
--                                       ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Account Management SQL Commands
-- -------------------------------
-- Grant Statements
-- https://mariadb.com/kb/en/grant
--
-- GRANT
--     priv_type [(column_list)]
--       [, priv_type [(column_list)]] ...
--     ON [object_type] priv_level
--     TO user_specification [ user_options ...]
--
-- user_specification:
--   username [authentication_option]
--
-- authentication_option:
--   IDENTIFIED BY 'password'
--   | IDENTIFIED BY PASSWORD 'password_hash'
--   | IDENTIFIED {VIA|WITH} authentication_rule [OR authentication_rule  ...]
--
-- authentication_rule:
--     authentication_plugin
--   | authentication_plugin {USING|AS} 'authentication_string'
--   | authentication_plugin {USING|AS} PASSWORD('password')
--
-- GRANT PROXY ON username
--     TO user_specification [, user_specification ...]
--     [WITH GRANT OPTION]
--
-- GRANT rolename TO grantee [, grantee ...]
--     [WITH ADMIN OPTION]
--
-- grantee:
--     rolename
--     username [authentication_option]
--
-- user_options:
--     [REQUIRE {NONE | tls_option [[AND] tls_option] ...}]
--     [WITH with_option [with_option] ...]
--
-- object_type:
--     TABLE
--   | FUNCTION
--   | PROCEDURE
--   | PACKAGE
--
-- priv_level:
--     *
--   | *.*
--   | db_name.*
--   | db_name.tbl_name
--   | tbl_name
--   | db_name.routine_name
--
-- with_option:
--     GRANT OPTION
--   | resource_option
--
-- resource_option:
--   MAX_QUERIES_PER_HOUR count
--   | MAX_UPDATES_PER_HOUR count
--   | MAX_CONNECTIONS_PER_HOUR count
--   | MAX_USER_CONNECTIONS count
--   | MAX_STATEMENT_TIME time
--
-- tls_option:
--   SSL
--   | X509
--   | CIPHER 'cipher'
--   | ISSUER 'issuer'
--   | SUBJECT 'subject'
-- ----------------------------------------------------------------------------

GRANT
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^ meta.statement.grant.sql
--   ^ meta.statement.grant.sql - keyword
-- ^^ keyword.other.authorization.sql

GRANT ALL
-- <- meta.statement.grant.sql
-- ^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.authorization.sql
--    ^^^ constant.language.sql

GRANT ALL PRIVILEGES
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^^^^^^^^ constant.language.sql

GRANT DROP TABLE, ALTER COLUMN
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.authorization.sql
--    ^^^^ constant.language.sql
--         ^^^^^ constant.language.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^ constant.language.sql
--                      ^^^^^^ constant.language.sql

GRANT ALTER COLUMN ON *
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--    ^^^^^ constant.language.sql
--          ^^^^^^ constant.language.sql
--                 ^^ keyword.context.sql
--                    ^ meta.other-name.sql constant.other.wildcard.asterisk.sql

GRANT ALTER TABLE ON *.*
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--    ^^^^^ constant.language.sql
--          ^^^^^ constant.language.sql
--                ^^ keyword.context.sql
--                   ^^^ meta.other-name.sql
--                   ^ constant.other.wildcard.asterisk.sql
--                    ^ punctuation.accessor.dot.sql
--                     ^ constant.other.wildcard.asterisk.sql

GRANT ALTER INDEX ON db_name.*
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--    ^^^^^ constant.language.sql
--          ^^^^^ constant.language.sql
--                ^^ keyword.context.sql
--                   ^^^^^^^^^ meta.other-name.sql
--                          ^ punctuation.accessor.dot.sql
--                           ^ constant.other.wildcard.asterisk.sql

GRANT ALTER COLUMN ON db_name.table_name
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--    ^^^^^ constant.language.sql
--          ^^^^^^ constant.language.sql
--                 ^^ keyword.context.sql
--                    ^^^^^^^^^^^^^^^^^^ meta.other-name.sql
--                           ^ punctuation.accessor.dot.sql

GRANT ALTER COLUMN ON table_name
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--    ^^^^^ constant.language.sql
--          ^^^^^^ constant.language.sql
--                 ^^ keyword.context.sql
--                    ^^^^^^^^^^ meta.other-name.sql

GRANT CREATE INDEX ON TABLE * TO user1@% IDENTIFIED BY 'password' ;
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                                ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^^^^ constant.language.sql
--                 ^^ keyword.context.sql
--                    ^^^^^ storage.type.sql
--                          ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                            ^^ keyword.context.sql
--                               ^^^^^^^ meta.username.sql
--                                    ^ punctuation.accessor.at.sql
--                                     ^ constant.other.wildcard.percent.sql
--                                       ^^^^^^^^^^ keyword.other.ddl.sql
--                                                  ^^ keyword.other.ddl.sql
--                                                     ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                ^ punctuation.terminator.statement.sql

GRANT CREATE INDEX ON PROCEDURE *.* TO user1 IDENTIFIED BY PASSWORD 'password_hash' ;
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                                                  ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^^^^ constant.language.sql
--                 ^^ keyword.context.sql
--                    ^^^^^^^^^ storage.type.sql
--                              ^^^ meta.other-name.sql
--                                  ^^ keyword.context.sql
--                                     ^^^^^ meta.username.sql
--                                           ^^^^^^^^^^ keyword.other.ddl.sql
--                                                      ^^ keyword.other.ddl.sql
--                                                         ^^^^^^^^ storage.modifier.sql
--                                                                  ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                  ^ punctuation.terminator.statement.sql

GRANT CREATE INDEX ON PACKAGE *.* TO "user1" IDENTIFIED VIA auth1 or auth2 ;
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                                         ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^^^^ constant.language.sql
--                 ^^ keyword.context.sql
--                    ^^^^^^^ storage.type.sql
--                            ^^^ meta.other-name.sql
--                                ^^ keyword.context.sql
--                                   ^^^^^^^ meta.username.sql
--                                   ^ punctuation.definition.identifier.begin.sql
--                                         ^ punctuation.definition.identifier.end.sql
--                                           ^^^^^^^^^^ keyword.other.ddl.sql
--                                                      ^^^ keyword.other.ddl.sql
--                                                          ^^^^^ meta.other-name.sql
--                                                                ^^ keyword.operator.logical.sql
--                                                                   ^^^^^ meta.other-name.sql
--                                                                         ^ punctuation.terminator.statement.sql

GRANT PROXY
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.authorization.sql
--    ^^^^^ keyword.other.ddl.sql
    ON username
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^ meta.statement.grant.sql
--  ^^ keyword.context.sql
--     ^^^^^^^^ meta.username.sql
    TO user1 IDENTIFIED BY 'password',
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--  ^^ keyword.context.sql
--     ^^^^^ meta.username.sql
--           ^^^^^^^^^^ keyword.other.ddl.sql
--                      ^^ keyword.other.ddl.sql
--                         ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ punctuation.separator.sequence.sql
       user2 IDENTIFIED VIA auth USING PASSWORD('password')
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--     ^^^^^ meta.username.sql
--           ^^^^^^^^^^ keyword.other.ddl.sql
--                      ^^^ keyword.other.ddl.sql
--                          ^^^^ meta.other-name.sql
--                               ^^^^^ keyword.other.ddl.sql
--                                     ^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                     ^^^^^^^^ support.function.sql
--                                             ^^^^^^^^^^^^ meta.group.sql
--                                             ^ punctuation.section.arguments.begin.sql
--                                              ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                        ^ punctuation.section.arguments.end.sql
    WITH GRANT OPTION ;
-- <- meta.statement.grant.sql
-- ^ meta.statement.grant.sql - meta.clause.with
--  ^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                    ^ - meta.statement - meta.clause.with
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^ constant.language.sql
--                    ^ punctuation.terminator.statement.sql

GRANT rolename TO role, user IDENTIFIED BY 'password' WITH ADMIN OPTION ;
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.clause.with
--                                                    ^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                                                      ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^^ meta.username.sql
--             ^^ keyword.context.sql
--                ^^^^ meta.username.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^ meta.username.sql
--                           ^^^^^^^^^^ keyword.other.ddl.sql
--                                      ^^ keyword.other.ddl.sql
--                                         ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^^^^ keyword.other.ddl.sql
--                                                         ^^^^^^^^^^^^ constant.language.sql
--                                                                      ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Account Management SQL Commands
-- -------------------------------
-- Rename User Statements
-- https://mariadb.com/kb/en/rename-user
--
-- RENAME USER old_user TO new_user
--    [, old_user TO new_user] ...
-- ----------------------------------------------------------------------------

RENAME
-- <- meta.statement.rename.sql keyword.other.authorization.sql
-- ^^^^ meta.statement.rename.sql
-- ^^^ keyword.other.authorization.sql
--    ^ - keyword

RENAME USER
-- <- meta.statement.rename.sql keyword.other.authorization.sql
-- ^^^^^^^^^ meta.statement.rename.sql
-- ^^^ keyword.other.authorization.sql
--    ^ - keyword
--     ^^^^ keyword.other.authorization.sql
--         ^ - keyword

RENAME USER 'donald' TO 'duck'@'localhost', 'mickey' TO 'mouse'@'localhost';
-- <- meta.statement.rename.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.rename.sql
--                                                                         ^ - meta.statement
-- ^^^ keyword.other.authorization.sql
--    ^ - keyword
--     ^^^^ keyword.other.authorization.sql
--         ^ - keyword
--          ^^^^^^^^ meta.username.sql
--          ^ punctuation.definition.identifier.begin.sql
--                 ^ punctuation.definition.identifier.end.sql
--                   ^^ keyword.context.sql
--                      ^^^^^^^^^^^^^^^^^^ meta.username.sql
--                      ^ punctuation.definition.identifier.begin.sql
--                           ^ punctuation.definition.identifier.end.sql
--                            ^ punctuation.accessor.at.sql
--                             ^ punctuation.definition.identifier.begin.sql
--                                       ^ punctuation.definition.identifier.end.sql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^^^^^^^^ meta.username.sql
--                                          ^ punctuation.definition.identifier.begin.sql
--                                                 ^ punctuation.definition.identifier.end.sql
--                                                   ^^ keyword.context.sql
--                                                      ^^^^^^^^^^^^^^^^^^^ meta.username.sql
--                                                      ^ punctuation.definition.identifier.begin.sql
--                                                            ^ punctuation.definition.identifier.end.sql
--                                                             ^ punctuation.accessor.at.sql
--                                                              ^ punctuation.definition.identifier.begin.sql
--                                                                        ^ punctuation.definition.identifier.end.sql
--                                                                         ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Account Management SQL Commands
-- -------------------------------
-- Revoke Statements
-- https://mariadb.com/kb/en/revoke
--
-- REVOKE
--     priv_type [(column_list)]
--       [, priv_type [(column_list)]] ...
--     ON [object_type] priv_level
--     FROM user [, user] ...
--
-- REVOKE ALL PRIVILEGES, GRANT OPTION
--     FROM user [, user] ...
-- ----------------------------------------------------------------------------

REVOKE ;
-- <- meta.statement.revoke.sql keyword.other.authorization.sql
-- ^^^^ meta.statement.revoke.sql
--     ^ - meta.statement
-- ^^^ keyword.other.authorization.sql
--     ^ punctuation.terminator.statement.sql

REVOKE ALTER COLUMN (`col1`, `names`) ;
-- <- meta.statement.revoke.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                    ^ - meta.statement
--     ^^^^^^^^^^^^ constant.language.sql
--                  ^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^^^^^^ meta.column-name.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^^^^^ meta.column-name.sql
--                                  ^ punctuation.section.group.end.sql
--                                    ^ punctuation.terminator.statement.sql

REVOKE ALL PRIVILEGES, GRANT OPTION FROM user@'%', user2 ;
-- <- meta.statement.revoke.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                                       ^ - meta.statement
-- ^^^ keyword.other.authorization.sql
--     ^^^^^^^^^^^^^^ constant.language.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^^^^^^ constant.language.sql
--                                  ^^^^ keyword.context.sql
--                                       ^^^^^^^^ meta.username.sql
--                                           ^ punctuation.accessor.at.sql
--                                            ^ punctuation.definition.identifier.begin.sql
--                                             ^ constant.other.wildcard.percent.sql
--                                              ^ punctuation.definition.identifier.end.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^^ meta.username.sql
--                                                       ^ punctuation.terminator.statement.sql

REVOKE SUPER ON *.* FROM 'alexander'@'localhost';
-- <- meta.statement.revoke.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.authorization.sql
--     ^^^^^ constant.language.sql
--           ^^ keyword.context.sql
--              ^^^ meta.other-name.sql
--              ^ constant.other.wildcard.asterisk.sql
--               ^ punctuation.accessor.dot.sql
--                ^ constant.other.wildcard.asterisk.sql
--                  ^^^^ keyword.context.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^ meta.username.sql
--                       ^ punctuation.definition.identifier.begin.sql
--                                 ^ punctuation.definition.identifier.end.sql
--                                  ^ punctuation.accessor.at.sql
--                                   ^ punctuation.definition.identifier.begin.sql
--                                             ^ punctuation.definition.identifier.end.sql
--                                              ^ punctuation.terminator.statement.sql

REVOKE ADMIN OPTION FOR role FROM grantee, grantee2 ;
-- <- meta.statement.revoke.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.authorization.sql
--     ^^^^^^^^^^^^ constant.language.sql
--                  ^^^ keyword.context.sql
--                      ^^^^ meta.username.sql
--                           ^^^^ keyword.context.sql
--                                ^^^^^^^ meta.username.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^ meta.username.sql
--                                                  ^ punctuation.terminator.statement.sql

REVOKE role1, role2 FROM grantee, grantee2 ;
-- <- meta.statement.revoke.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                         ^ - meta.statement
--          ^ punctuation.separator.sequence.sql
--                  ^^^^ keyword.context.sql
--                       ^^^^^^^ meta.username.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^^^^ meta.username.sql
--                                         ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Account Management SQL Commands
-- -------------------------------
-- Set Password Statements
-- https://mariadb.com/kb/en/set-password
--
-- SET PASSWORD [FOR user] =
--    {
--        PASSWORD('some password')
--      | OLD_PASSWORD('some password')
--      | 'encrypted password'
--    }
-- ----------------------------------------------------------------------------

SET
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^ meta.statement.set.sql - keyword

SET PASSWORD =
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^ meta.statement.set.sql
-- ^ - keyword
--  ^^^^^^^^ keyword.other.dml.sql
--          ^ - keyword
--           ^ keyword.operator.assignment.sql

SET PASSWORD FOR user1@localhost =
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
-- ^ - keyword
--  ^^^^^^^^ keyword.other.dml.sql
--          ^ - keyword
--           ^^^ keyword.other.dml.sql
--               ^^^^^^^^^^^^^^^ meta.username.sql
--                    ^ punctuation.accessor.at.sql
--                               ^ keyword.operator.assignment.sql

SET PASSWORD = PASSWORD('some password')
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^ keyword.other.dml.sql
--           ^ keyword.operator.assignment.sql
--             ^^^^^^^^ meta.function-call - meta.group
--             ^^^^^^^^ support.function.sql
--                     ^^^^^^^^^^^^^^^^^ meta.function-call.sql meta.group.sql
--                     ^ punctuation.section.arguments.begin.sql
--                      ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                     ^ punctuation.section.arguments.end.sql

SET PASSWORD = OLD_PASSWORD('some password');
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                          ^ - meta.statement
--  ^^^^^^^^ keyword.other.dml.sql
--           ^ keyword.operator.assignment.sql
--             ^^^^^^^^^^^^ meta.function-call - meta.group
--             ^^^^^^^^^^^^ support.function.sql
--                         ^^^^^^^^^^^^^^^^^ meta.function-call.sql meta.group.sql
--                         ^ punctuation.section.arguments.begin.sql
--                          ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ punctuation.section.arguments.end.sql
--                                          ^ punctuation.terminator.statement.sql

SET PASSWORD for `user@`@'%' = 'encrypted password';
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                                 ^ - meta.statement
--  ^^^^^^^^ keyword.other.dml.sql
--           ^^^ keyword.other.dml.sql
--               ^^^^^^^^^^^ meta.username.sql
--               ^ punctuation.definition.identifier.begin.sql
--                     ^ punctuation.definition.identifier.end.sql
--                      ^ punctuation.accessor.at.sql
--                       ^ punctuation.definition.identifier.begin.sql
--                        ^ constant.other.wildcard.percent.sql
--                         ^ punctuation.definition.identifier.end.sql
--                           ^ keyword.operator.assignment.sql
--                             ^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Account Management SQL Commands
-- -------------------------------
-- Set Role Statements
-- https://mariadb.com/kb/en/set-role
--
-- SET ROLE { role | NONE }
-- ----------------------------------------------------------------------------

SET ROLE NONE
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^ constant.language.null.sql

SET ROLE role
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^ meta.username.sql

SET DEFAULT ROLE NONE
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ constant.language.null.sql

SET DEFAULT ROLE role
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ meta.username.sql

SET DEFAULT ROLE NONE FOR user@host
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ constant.language.null.sql
--                    ^^^ keyword.other.dml.sql
--                        ^^^^^^^^^ meta.username.sql
--                            ^ punctuation.accessor.at.sql

SET DEFAULT ROLE role FOR user@host
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ meta.username.sql
--                    ^^^ keyword.other.dml.sql
--                        ^^^^^^^^^ meta.username.sql
--                            ^ punctuation.accessor.at.sql


-- ----------------------------------------------------------------------------
-- Show Create Event Statements
-- https://mariadb.com/kb/en/show-create-event
--
-- SHOW CREATE EVENT event_name
-- ----------------------------------------------------------------------------

SHOW CREATE EVENT db_name.event_name
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^^^^^^^^^ meta.event-name.sql


-- ----------------------------------------------------------------------------
-- Account Management SQL Commands
-- -------------------------------
-- Show Create User Statements
-- https://mariadb.com/kb/en/show-create-user
-- ----------------------------------------------------------------------------

SHOW CREATE USER user_name
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^ keyword.other.ddl.sql
--               ^^^^^^^^^ meta.username.sql


-- ----------------------------------------------------------------------------
-- Account Management SQL Commands
-- -------------------------------
-- Show Grants Statements
-- https://mariadb.com/kb/en/show-grants
--
-- SHOW CREATE USER user_name
-- ----------------------------------------------------------------------------

SHOW GRANTS
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.dml.sql
--  ^ - keyword
--   ^^^^^^ keyword.other.dml.sql
--         ^ - keyword

SHOW GRANTS FOR user@host
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.dml.sql
--  ^ - keyword
--   ^^^^^^ keyword.other.dml.sql
--         ^ - keyword
--          ^^^ keyword.other.dml.sql
--              ^^^^^^^^^ meta.username.sql
--                  ^ punctuation.accessor.at.sql

SHOW GRANTS FOR role
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.dml.sql
--  ^ - keyword
--   ^^^^^^ keyword.other.dml.sql
--         ^ - keyword
--          ^^^ keyword.other.dml.sql
--              ^^^^ meta.username.sql

SHOW GRANTS FOR CURRENT_USER;
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                          ^ - meta.statement
--   ^^^^^^ keyword.other.dml.sql
--          ^^^ keyword.other.dml.sql
--              ^^^^^^^^^^^^ meta.function-call.sql support.function.user.sql
--                          ^ punctuation.terminator.statement.sql

SHOW GRANTS FOR CURRENT_USER();
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
--   ^^^^^^ keyword.other.dml.sql
--          ^^^ keyword.other.dml.sql
--              ^^^^^^^^^^^^ meta.function-call.sql support.function.user.sql
--                          ^^ meta.function-call.sql meta.group.sql
--                          ^ punctuation.section.arguments.begin.sql
--                           ^ punctuation.section.arguments.end.sql
--                            ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Join Syntax
-- https://mariadb.com/kb/en/join-syntax/
--
-- table_references:
--     table_reference [, table_reference] ...
--
-- table_reference:
--     table_factor
--   | join_table
--
-- table_factor:
--     tbl_name [PARTITION (partition_list)]
--         [query_system_time_period_specification] [[AS] alias] [index_hint_list]
--   | table_subquery [query_system_time_period_specification] [AS] alias
--   | ( table_references )
--   | { ON table_reference LEFT OUTER JOIN table_reference
--         ON conditional_expr }
--
-- join_table:
--     table_reference [INNER | CROSS] JOIN table_factor [join_condition]
--   | table_reference STRAIGHT_JOIN table_factor
--   | table_reference STRAIGHT_JOIN table_factor ON conditional_expr
--   | table_reference {LEFT|RIGHT} [OUTER] JOIN table_reference join_condition
--   | table_reference NATURAL [{LEFT|RIGHT} [OUTER]] JOIN table_factor
--
-- join_condition:
--     ON conditional_expr
--   | USING (column_list)
--
-- query_system_time_period_specification:
--     FOR SYSTEM_TIME AS OF point_in_time
--   | FOR SYSTEM_TIME BETWEEN point_in_time AND point_in_time
--   | FOR SYSTEM_TIME FROM point_in_time TO point_in_time
--   | FOR SYSTEM_TIME ALL
--
-- point_in_time:
--     [TIMESTAMP] expression
--   | TRANSACTION expression
--
-- index_hint_list:
--     index_hint [, index_hint] ...
--
-- index_hint:
--     USE {INDEX|KEY}
--       [{FOR {JOIN|ORDER BY|GROUP BY}] ([index_list])
--   | IGNORE {INDEX|KEY}
--       [{FOR {JOIN|ORDER BY|GROUP BY}] (index_list)
--   | FORCE {INDEX|KEY}
--       [{FOR {JOIN|ORDER BY|GROUP BY}] (index_list)
--
-- index_list:
--     index_name [, index_name] ...
--
-- ----------------------------------------------------------------------------

JOIN (table1 alias, table2 AS alias ON (col1=col2), table3 PARTITION(part1) USE KEY (id), IGNORE INDEX (foo) USING (col1))
-- <- keyword.other.dml.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--   ^ punctuation.section.group.begin.sql
--    ^^^^^^ meta.table-name.sql
--           ^^^^^ meta.alias.table.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^^^ meta.table-name.sql
--                         ^^ keyword.operator.assignment.as.sql
--                            ^^^^^ meta.alias.table.sql
--                                  ^^ keyword.control.conditional.sql
--                                     ^^^^^^^^^^^ meta.group.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^^^ meta.column-name.sql
--                                          ^ keyword.operator.comparison.sql
--                                           ^^^^ meta.column-name.sql
--                                               ^ punctuation.section.group.end.sql
--                                                ^ punctuation.separator.sequence.sql
--                                                  ^^^^^^ meta.table-name.sql
--                                                         ^^^^^^^^^ keyword.other.dml.sql
--                                                                  ^^^^^^^ meta.group.partitions.sql
--                                                                  ^ punctuation.section.group.begin.sql
--                                                                   ^^^^^ meta.partition-name.sql
--                                                                        ^ punctuation.section.group.end.sql
--                                                                          ^^^^^^^ keyword.other.dml.sql
--                                                                                  ^^^^ meta.group.sql
--                                                                                  ^ punctuation.section.sequence.begin.sql
--                                                                                   ^^ meta.index-name.sql
--                                                                                     ^ punctuation.section.group.end.sql
--                                                                                      ^ punctuation.separator.sequence.sql
--                                                                                        ^^^^^^^^^^^^ keyword.other.dml.sql
--                                                                                                     ^^^^^ meta.group.sql
--                                                                                                     ^ punctuation.section.sequence.begin.sql
--                                                                                                      ^^^ meta.index-name.sql
--                                                                                                         ^ punctuation.section.group.end.sql
--                                                                                                           ^^^^^ keyword.other.dml.sql
--                                                                                                                 ^^^^^^ meta.group.table-columns.sql
--                                                                                                                 ^ punctuation.section.group.begin.sql
--                                                                                                                  ^^^^ meta.column-name.sql
--                                                                                                                      ^ punctuation.section.group.end.sql
--                                                                                                                       ^ punctuation.section.group.end.sql

JOIN ( ( SELECT * FROM foo JOIN bar IGNORE KEY id ) alias, ( table1, ( SELECT * FROM baz) ) alias )
-- ^^^^^ - meta.statement
--       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                ^^^^^^^^^^^^^^^^^^^^ - meta.statement
--                                                                     ^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                      ^^^^^^^^^^^ - meta.statement
-- <- keyword.other.dml.sql - meta.statement
-- ^ keyword.other.dml.sql
--   ^^ meta.group.sql - meta.group meta.group
--   ^ punctuation.section.group.begin.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql meta.group.sql
--     ^ punctuation.section.group.begin.sql
--       ^^^^^^ keyword.other.dml.sql
--              ^ constant.other.wildcard.asterisk.sql
--                ^^^^ keyword.other.dml.sql
--                     ^^^ meta.table-name.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^^^ meta.table-name.sql
--                                  ^^^^^^^^^^ keyword.other.dml.sql
--                                             ^^ meta.column-name.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^^^^^^^^ meta.group.sql - meta.group meta.group
--                                                  ^^^^^ meta.alias.table.sql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^^^^^^^^^^ meta.group.sql meta.group.sql - meta.group meta.group meta.group
--                                                         ^ punctuation.section.group.begin.sql
--                                                           ^^^^^^ meta.table-name.sql
--                                                                 ^ punctuation.separator.sequence.sql
--                                                                   ^^^^^^^^^^^^^^^^^^^^ meta.group.sql meta.group.sql meta.group.sql
--                                                                   ^ punctuation.section.group.begin.sql
--                                                                     ^^^^^^ keyword.other.dml.sql
--                                                                            ^ constant.other.wildcard.asterisk.sql
--                                                                              ^^^^ keyword.other.dml.sql
--                                                                                   ^^^ meta.table-name.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^^ meta.group.sql meta.group.sql - meta.group meta.group meta.group
--                                                                                        ^ punctuation.section.group.end.sql
--                                                                                         ^^^^^^^^ meta.group.sql - meta.group meta.group
--                                                                                          ^^^^^ meta.alias.table.sql
--                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                 ^ - meta.group

-- ----------------------------------------------------------------------------
-- table_reference
-- ----------------------------------------------------------------------------

INNER JOIN tbl_name PARTITION (part1, part2, part3)
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^^^^^ keyword.other.dml.sql
--                            ^^^^^^^^^^^^^^^^^^^^^ meta.group.partitions.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^^^^ meta.partition-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^^ meta.partition-name.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^^^ meta.partition-name.sql
--                                                ^ punctuation.section.group.end.sql

INNER JOIN tbl_name alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^ meta.alias.table.sql

INNER JOIN tbl_name AS alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^^^^^ meta.alias.table.sql

INNER JOIN tbl_name PARTITION () alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^^^^^ keyword.other.dml.sql
--                            ^^ meta.group.partitions.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^^^^ meta.alias.table.sql

INNER JOIN tbl_name PARTITION () AS alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^^^^^ keyword.other.dml.sql
--                            ^^ meta.group.partitions.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^ keyword.operator.assignment.as.sql
--                                  ^^^^^ meta.alias.table.sql

INNER JOIN tbl_name FOR SYSTEM_TIME ALL alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^^ constant.other.sql
--                                      ^^^^^ meta.alias.table.sql

INNER JOIN tbl_name FOR SYSTEM_TIME AS OF 20341 alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^ keyword.operator.assignment.as.sql
--                                     ^^ keyword.operator.logical.sql
--                                        ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^^^^^ meta.alias.table.sql

INNER JOIN tbl_name FOR SYSTEM_TIME FROM 20341 TO 423204 alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^^^ keyword.operator.logical.sql
--                                       ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^ keyword.operator.logical.sql
--                                                ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                       ^^^^^ meta.alias.table.sql

INNER JOIN (SELECT * FROM tbl_name) alias USE KEY bar
-- ^^^^^^^^^ - meta.statement
--          ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                ^^^^^^^^^^^^^^^^^^^ - meta.statement
-- <- keyword.other.dml.sql - meta.statement
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^ keyword.other.dml.sql
--                 ^ constant.other.wildcard.asterisk.sql
--                   ^^^^ keyword.other.dml.sql
--                        ^^^^^^^^ meta.table-name.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^^^^ meta.alias.table.sql
--                                        ^^^^^^^ keyword.other.dml.sql
--                                                ^^^ meta.column-name.sql

INNER JOIN (SELECT * FROM tbl_name) PARTITION (part1, part2, part3) alias
-- ^^^^^^^^^ - meta.statement
--          ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement
-- <- keyword.other.dml.sql - meta.statement
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^ keyword.other.dml.sql
--                 ^ constant.other.wildcard.asterisk.sql
--                   ^^^^ keyword.other.dml.sql
--                        ^^^^^^^^ meta.table-name.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^^^^^^^^ keyword.other.dml.sql
--                                            ^^^^^^^^^^^^^^^^^^^^^ meta.group.partitions.sql
--                                            ^ punctuation.section.group.begin.sql
--                                             ^^^^^ meta.partition-name.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^^^^^ meta.partition-name.sql
--                                                         ^ punctuation.separator.sequence.sql
--                                                           ^^^^^ meta.partition-name.sql
--                                                                ^ punctuation.section.group.end.sql
--                                                                  ^^^^^ meta.alias.table.sql

INNER JOIN {ON tbl_name LEFT OUTER JOIN other1 other2 ON TRUE}
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.braces.mysql
--         ^ punctuation.section.braces.begin.mysql
--          ^^ keyword.other.dml.sql
--             ^^^^^^^^ meta.table-name.sql
--                      ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                                      ^^^^^^ meta.table-name.sql
--                                             ^^^^^^ meta.alias.table.sql
--                                                    ^^ keyword.control.conditional.sql
--                                                       ^^^^ constant.language.boolean.true.sql
--                                                           ^ punctuation.section.braces.end.mysql

-- ----------------------------------------------------------------------------
-- join_condition
-- ----------------------------------------------------------------------------

INNER JOIN tbl_name ON (t2.a=t1.a AND t3.b=t1.b AND t4.c=t1.c)
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^ keyword.control.conditional.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^^^^ meta.column-name.sql
--                          ^ keyword.operator.comparison.sql
--                           ^^^^ meta.column-name.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^^^^ meta.column-name.sql
--                                        ^ keyword.operator.comparison.sql
--                                         ^^^^ meta.column-name.sql
--                                              ^^^ keyword.operator.logical.sql
--                                                  ^^^^ meta.column-name.sql
--                                                      ^ keyword.operator.comparison.sql
--                                                       ^^^^ meta.column-name.sql
--                                                           ^ punctuation.section.group.end.sql

INNER JOIN tbl_name USING (col1, col2)
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^ keyword.other.dml.sql
--                        ^^^^^^^^^^^^ meta.group.table-columns.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^ meta.column-name.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^ meta.column-name.sql
--                                   ^ punctuation.section.group.end.sql

INNER JOIN tbl_name alias USING (col1, col2)
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^ meta.alias.table.sql
--                        ^^^^^ keyword.other.dml.sql
--                              ^^^^^^^^^^^^ meta.group.table-columns.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^ meta.column-name.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^^^^ meta.column-name.sql
--                                         ^ punctuation.section.group.end.sql

INNER JOIN tbl_name AS alias USING (col1, col2)
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^^^^^ meta.alias.table.sql
--                           ^^^^^ keyword.other.dml.sql
--                                 ^^^^^^^^^^^^ meta.group.table-columns.sql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^^^^ meta.column-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^ meta.column-name.sql
--                                            ^ punctuation.section.group.end.sql

-- ----------------------------------------------------------------------------
-- index_hint
-- ----------------------------------------------------------------------------

FORCE INDEX FOR JOIN (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^^^^^^^ keyword.other.dml.sql
--          ^^^^^^^^ keyword.other.dml.sql
--                   ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                   ^ punctuation.section.sequence.begin.sql
--                    ^^^^^^ meta.index-name.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^^ meta.index-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^^^ meta.index-name.sql
--                                          ^ punctuation.section.group.end.sql

FORCE INDEX FOR ORDER BY (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^^^^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^ keyword.other.dml.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                       ^ punctuation.section.sequence.begin.sql
--                        ^^^^^^ meta.index-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^^ meta.index-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^ meta.index-name.sql
--                                              ^ punctuation.section.group.end.sql

FORCE INDEX FOR GROUP BY (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^^^^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^ keyword.other.dml.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                       ^ punctuation.section.sequence.begin.sql
--                        ^^^^^^ meta.index-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^^ meta.index-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^ meta.index-name.sql
--                                              ^ punctuation.section.group.end.sql

USE INDEX FOR JOIN (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^^^^^ keyword.other.dml.sql
--        ^^^^^^^^ keyword.other.dml.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                 ^ punctuation.section.sequence.begin.sql
--                  ^^^^^^ meta.index-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^^^^^ meta.index-name.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^^^^^^ meta.index-name.sql
--                                        ^ punctuation.section.group.end.sql

USE INDEX FOR ORDER BY (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^^^^ keyword.other.dml.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                     ^ punctuation.section.sequence.begin.sql
--                      ^^^^^^ meta.index-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^ meta.index-name.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^^^^^^ meta.index-name.sql
--                                            ^ punctuation.section.group.end.sql

USE INDEX FOR GROUP BY (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^^^^ keyword.other.dml.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                     ^ punctuation.section.sequence.begin.sql
--                      ^^^^^^ meta.index-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^ meta.index-name.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^^^^^^ meta.index-name.sql
--                                            ^ punctuation.section.group.end.sql

SELECT * FROM table FORCE INDEX FOR GROUP BY (Name)
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.table-name.sql
--                  ^^^^^^^^^^^ keyword.other.dml.sql
--                              ^^^^^^^^^^^^ keyword.other.dml.sql
--                                           ^^^^^^ meta.group.sql
--                                           ^ punctuation.section.sequence.begin.sql
--                                            ^^^^ meta.index-name.sql
--                                                ^ punctuation.section.group.end.sql

SELECT * FROM table USE INDEX FOR GROUP BY (Name)
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.table-name.sql
--                  ^^^^^^^^^ keyword.other.dml.sql
--                            ^^^^^^^^^^^^ keyword.other.dml.sql
--                                         ^^^^^^ meta.group.sql
--                                         ^ punctuation.section.sequence.begin.sql
--                                          ^^^^ meta.index-name.sql
--                                              ^ punctuation.section.group.end.sql


-- ----------------------------------------------------------------------------
-- Legacy Tests
-- ----------------------------------------------------------------------------

SELECT 'Foo Bar';
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^ meta.statement.select.sql
--              ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^^^^^^^^ string.quoted.single
--     ^ punctuation.definition.string.begin
--             ^ punctuation.definition.string.end
--              ^ punctuation.terminator.statement - string

SELECT 'Foo '' Bar';
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--      ^^^ meta.string.sql string.quoted.single.sql
--          ^^ constant.character.escape.sql
--             ^^^ meta.string.sql string.quoted.single.sql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                 ^ punctuation.terminator.statement.sql

SELECT "My "" Crazy Column Name" FROM my_table;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string string.quoted.double
--     ^ punctuation.definition.string.begin
--         ^^ constant.character.escape.sql
--                             ^ punctuation.definition.string.end
--                               ^^^^ keyword.other.dml.sql
--                                    ^^^^^^^^ meta.table-name.sql
--                                            ^ punctuation.terminator.statement.sql

SELECT "My -- Crazy Column Name" FROM my_table;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.begin.sql
--      ^^ meta.string.sql string.quoted.double.sql
--         ^^ meta.string.sql string.quoted.double.sql - comment - punctuation
--            ^^^^^ meta.string.sql string.quoted.double.sql
--                  ^^^^^^ meta.string.sql string.quoted.double.sql
--                         ^^^^ meta.string.sql string.quoted.double.sql
--                             ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.end.sql
--                               ^^^^ keyword.other.dml.sql
--                                    ^^^^^^^^ meta.table-name.sql
--                                            ^ punctuation.terminator.statement.sql

SELECT "My /* Crazy Column Name" FROM my_table;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.begin.sql
--      ^^ meta.string.sql string.quoted.double.sql
--         ^^ meta.string.sql string.quoted.double.sql - comment - punctuation
--            ^^^^^ meta.string.sql string.quoted.double.sql
--                  ^^^^^^ meta.string.sql string.quoted.double.sql
--                         ^^^^ meta.string.sql string.quoted.double.sql
--                             ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.end.sql
--                               ^^^^ keyword.other.dml.sql
--                                    ^^^^^^^^ meta.table-name.sql
--                                            ^ punctuation.terminator.statement.sql

DROP TABLE IF EXISTS testing123;
-- <- meta.statement.drop.sql keyword.other.ddl
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                             ^ - meta.statement
-- ^ keyword.other.ddl
--   ^^^^^ keyword.other.ddl
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^^^^^^^^^^ meta.table-name
--                             ^ punctuation.terminator.statement

select *
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
from some_table
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^^ meta.table-name.sql
where exists(select * from other_table where id = some_table.id)
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^ meta.statement.select.sql
--           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                             ^ meta.statement.select.sql
-- ^^ keyword.other.dml.sql
--    ^^^^^^ keyword.operator.logical
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^ keyword.other.dml.sql
--                  ^ constant.other.wildcard.asterisk.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^^^^^^^^^^^ meta.table-name.sql
--                                     ^^^^^ keyword.other.dml.sql
--                                           ^^ meta.column-name.sql
--                                              ^ keyword.operator.comparison.sql
--                                                ^^^^^^^^^^ meta.column-name.sql
--                                                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                           ^^ meta.column-name.sql
--                                                             ^ punctuation.section.group.end.sql

SELECT
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
(
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
SELECT CASE field
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql keyword.other.dml.sql
-- ^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.conditional
--     ^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
-- ^^^ keyword.other.dml.sql
--     ^^^^ keyword.control.conditional.case.sql
--          ^^^^^ meta.column-name.sql
USING a
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql keyword.other
-- ^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--    ^ meta.column-name.sql
    WHEN 1
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
-- ^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--  ^^^^ keyword.control.conditional.when.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    THEN -- comment's say that
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--  ^^^^ keyword.control.conditional.then.sql
--                    ^ comment.line.double-dash
        EXISTS(
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
-- ^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--      ^^^^^^ keyword.operator.logical.sql
--            ^ punctuation.section.group.begin.sql
        select 1)
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
-- ^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--      ^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql meta.group.sql meta.statement.select.sql
--              ^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--      ^^^^^^ keyword.other.dml.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.section.group.end.sql
    ELSE NULL
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
-- ^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--  ^^^^ keyword.control.conditional.else.sql
--       ^^^^ constant.language.null.sql
    END
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
-- ^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--  ^^^ keyword.control.conditional.end.sql
) as result
-- <- meta.statement.select.sql punctuation.section.group.end.sql
-- ^^^^^^^^ meta.statement.select.sql
-- ^ keyword.operator.assignment.as.sql
--   ^^^^^^ meta.alias.column.sql


/*
-- <- comment.block punctuation.definition.comment.begin
This is a
multiline comment
-- ^^^^^^^^^^^^^^^ source.sql comment.block.sql
*/
-- <- comment.block punctuation.definition.comment.end

/**
    *
--  ^ punctuation.definition.comment.sql
*/

select
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql


   <=>
-- <- meta.statement.select.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.operator.comparison.sql

SELECT  *,
-- <- meta.statement.select.sql
-- ^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--      ^ constant.other.wildcard.asterisk.sql
--       ^ punctuation.separator.sequence.sql
        f.id AS database_id
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--      ^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^^ meta.column-name.sql
--           ^^ keyword.operator.assignment.as.sql
--              ^^^^^^^^^^^ meta.alias.column
FROM    foo
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
--      ^^^ meta.table-name.sql
WHERE   f.a IS NULL
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^ keyword.other.dml.sql
--      ^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^ meta.column-name.sql
--          ^^ keyword.operator.comparison.sql
--             ^^^^ constant.language.null.sql
        AND f.b IS NOT NULL
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--      ^^^ keyword.operator.logical.sql
--          ^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.accessor.dot.sql
--            ^ meta.column-name.sql
--              ^^ keyword.operator.comparison.sql
--                 ^^^ keyword.operator.logical.sql
--                     ^^^^ constant.language.null.sql

CREATE INDEX IX_some_index ON dbo.some_table(
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl
--     ^^^^^ keyword.other.ddl
--           ^^^^^^^^^^^^^ entity.name.struct.index
--                         ^^ keyword.other
--                            ^^^^^^^^^^^^^^ meta.table-name
--                                          ^ meta.group punctuation.section.group.begin
    some_column ASC
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ meta.group meta.column-name
--              ^^^ meta.group keyword.other.order
)
-- <- meta.statement.create.sql punctuation.section.group.end.sql

CREATE ALGORITHM=MERGE VIEW contactPersons(
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl
--     ^^^^^^^^^ keyword.other
--              ^ keyword.operator.assignment
--               ^^^^^ constant.language
--                     ^^^^ keyword.other.ddl
--                          ^^^^^^^^^^^^^^ entity.name.struct.other
--                                        ^ meta.group punctuation.section.group.begin
    customerName,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^ meta.group meta.column-name
--              ^ meta.group punctuation.separator.sequence
    firstName,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^ punctuation.separator.sequence.sql
    lastName,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^ punctuation.separator.sequence.sql
    phone
-- <- meta.statement.create.sql
-- ^^^^^^ meta.statement.create.sql
--  ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
) AS
-- <- meta.statement.create.sql meta.group punctuation.section.group.end
-- ^ meta.statement.create.sql
-- ^ keyword.operator.assignment.as.sql
SELECT
-- <- meta.statement.create.sql meta.statement.select.sql
-- ^^^ meta.statement.create.sql meta.statement.select.sql
-- ^^^ keyword.other.dml
    customerName,
-- <- meta.statement.create.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^^^^^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
    contactFirstName,
-- <- meta.statement.create.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                  ^ punctuation.separator.sequence.sql
    contactLastName,
-- <- meta.statement.create.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^^^^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
    phone
-- <- meta.statement.create.sql meta.statement.select.sql
-- ^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^ meta.column-name.sql
FROM customers;
-- <- meta.statement.create.sql meta.statement.select.sql
-- ^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--            ^ - meta.statement
-- ^ keyword.other.dml
--   ^^^^^^^^^ meta.table-name
--            ^ punctuation.terminator.statement

CREATE TEMPORARY TABLE IF NOT EXISTS foo (
-- <- meta.statement.create.sql keyword.other.ddl
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl
--     ^^^^^^^^^ keyword.other.ddl
--               ^^^^^ keyword.other.ddl
--                     ^^ keyword.control.conditional.if.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^^^ keyword.operator.logical.sql
--                                   ^^^ entity.name.struct.table
--                                       ^ punctuation.section.group.begin.sql
    bar NVARCHAR(400),
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^^^^^^^^ support.type.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.section.group.end.sql
--                   ^ punctuation.separator.sequence.sql
    baz INT
-- <- meta.statement.create.sql
-- ^^^^^^^^ meta.statement.create.sql
--  ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^^^ storage.type.sql
);
-- <- meta.statement.create.sql punctuation.section.group.end.sql

CREATE FUNCTION myFunction(id INT) RETURNS TABLE
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^^^ entity.name.function.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^ variable.parameter.sql
--                            ^^^ storage.type.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^^^^^ keyword.other.ddl.sql
--                                         ^^^^^ support.type.sql
BEGIN
-- ^^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^ meta.statement.create.sql
-- ^^ keyword.control.flow.begin.sql
   RETURN SELECT * FROM board;
-- <- meta.statement.create.sql
-- ^^^^^^^ meta.statement.create.sql - meta.statement.select
--        ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                           ^ meta.statement.create.sql - meta.statement.select
-- ^^^^^^ keyword.control.flow.return
--        ^^^^^^ keyword.other.dml.sql
--               ^ constant.other.wildcard.asterisk.sql
--                 ^^^^ keyword.other.dml.sql
--                      ^^^^^ meta.table-name.sql
--                           ^ punctuation.terminator.statement.sql
END
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end

INSERT INTO some_table (id, `from`, `to`, a, b)
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^^^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^ meta.table-name.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^^ meta.column-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^^^^^ meta.column-name.sql
--                          ^ punctuation.definition.identifier.begin.sql
--                               ^ punctuation.definition.identifier.end.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                   ^^ meta.column-name.sql
--                                     ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^ meta.column-name.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^ meta.column-name.sql
--                                            ^ punctuation.section.group.end.sql
VALUES (
-- <- meta.statement.insert.sql keyword.other.dml.II.sql
-- ^^^^^ meta.statement.insert.sql
--     ^ punctuation.section.group.begin.sql
    :id,
-- <- meta.statement.insert.sql
-- ^^^^^ meta.statement.insert.sql
--  ^^^ variable.parameter.sql
--  ^ punctuation.definition.variable.sql
--     ^ punctuation.separator.sequence.sql
    :from,
-- <- meta.statement.insert.sql
-- ^^^^^^^ meta.statement.insert.sql
--  ^^^^^ variable.parameter.sql
--  ^ punctuation.definition.variable.sql
--       ^ punctuation.separator.sequence.sql
    :to,
-- <- meta.statement.insert.sql
-- ^^^^^ meta.statement.insert.sql
--  ^ variable.parameter.sql punctuation.definition.variable.sql
--   ^^ variable.parameter.sql
--     ^ punctuation.separator.sequence.sql
    :a,
-- <- meta.statement.insert.sql
-- ^^^^ meta.statement.insert.sql
--  ^ variable.parameter.sql punctuation.definition.variable.sql
--   ^ variable.parameter.sql
--    ^ punctuation.separator.sequence.sql
    :b
-- <- meta.statement.insert.sql
-- ^^^ meta.statement.insert.sql
--  ^ variable.parameter.sql punctuation.definition.variable.sql
--   ^ variable.parameter.sql
)
-- <- meta.statement.insert.sql punctuation.section.group.end.sql
ON DUPLICATE KEY UPDATE
-- <- meta.statement.insert.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.update
--               ^^^^^^ meta.statement.update.sql - meta.statement.insert
-- ^^^^^^^^^^^^^ keyword.other.dml.sql
--               ^^^^^^ keyword.other.dml.sql
    a = :a,
-- <- meta.statement.update.sql
-- ^^^^^^^^ meta.statement.update.sql
--  ^ meta.column-name.sql
--    ^ keyword.operator.comparison.sql
--      ^ variable.parameter.sql punctuation.definition.variable.sql
--       ^ variable.parameter.sql
--        ^ punctuation.separator.sequence.sql
    b = :b
-- <- meta.statement.update.sql
-- ^^^^^^^ meta.statement.update.sql
--  ^ meta.column-name.sql
--    ^ keyword.operator
--      ^ variable.parameter.sql punctuation.definition.variable.sql
--       ^ variable.parameter.sql

select @@hostname;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^ meta.statement.select.sql
--               ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^ variable.language.sql punctuation.definition.variable.sql
--       ^^^^^^^^ variable.language.sql
--               ^ punctuation.terminator.statement.sql

SELECT *
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM suppliers
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
WHERE supplier_name LIKE 'H%\_';
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                             ^ - meta.statement
-- ^^ keyword.other.dml.sql
--    ^^^^^^^^^^^^^ meta.column-name.sql
--                  ^^^^ keyword.operator.comparison.sql
--                       ^^^^^^ meta.string.like.sql string.quoted.single.sql
--                       ^ punctuation.definition.string.begin.sql
--                        ^ - constant
--                         ^ constant.other.wildcard.percent.sql
--                          ^^ constant.character.escape.sql
--                            ^ punctuation.definition.string.end.sql
--                             ^ punctuation.terminator.statement.sql

SELECT *
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM suppliers
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
WHERE supplier_name LIKE 'H%\__' ESCAPE '\\';
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                          ^ - meta.statement
-- ^^ keyword.other.dml.sql
--    ^^^^^^^^^^^^^ meta.column-name.sql
--                  ^^^^ keyword.operator.comparison.sql
--                       ^^^^^^ meta.string.like.sql string.quoted.single.sql
--                        ^ - constant
--                         ^ constant.other.wildcard.percent.sql
--                          ^^ constant.character.escape.sql
--                            ^ constant.other.wildcard.underscore.sql
--                             ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^^^^^^ keyword.operator.word.sql
--                                      ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^ meta.string.escape.sql string.quoted.single.sql constant.character.escape.sql
--                                         ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.terminator.statement.sql

SELECT *
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM suppliers
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
WHERE supplier_name LIKE 'H%\_#_' ESCAPE '#';
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                          ^ - meta.statement
-- ^^ keyword.other.dml.sql
--    ^^^^^^^^^^^^^ meta.column-name.sql
--                  ^^^^ keyword.operator.comparison.sql
--                       ^^^^^^^^ meta.string.like.sql string.quoted.single.sql
--                        ^ - constant
--                         ^ constant.other.wildcard.percent.sql
--                          ^ - constant
--                           ^ constant.other.wildcard.underscore.sql
--                            ^^ constant.character.escape.sql
--                              ^ punctuation.definition.string.end.sql
--                                ^^^^^^ keyword.operator.word.sql
--                                       ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^ meta.string.escape.sql string.quoted.single.sql constant.character.escape.sql
--                                         ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.terminator.statement.sql

LOCK TABLES trans READ, customer WRITE;
-- <- meta.statement.lock.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                                    ^ - meta.statement
-- ^^^^^^^^ keyword.context.resource.mysql
--          ^^^^^ meta.table-name.sql
--                ^^^^ constant.language.lock-type.mysql
--                    ^ punctuation.separator.sequence.mysql
--                      ^^^^^^^^ meta.table-name.sql
--                               ^^^^^ constant.language.lock-type.mysql
--                                    ^ punctuation.terminator.statement.sql
SELECT SUM(value) FROM trans WHERE customer_id=some_id;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                    ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^^^^^ meta.column-name.sql
--              ^ punctuation.section.arguments.end.sql
--                ^^^^ keyword.other.dml.sql
--                     ^^^^^ meta.table-name.sql
--                           ^^^^^ keyword.other.dml.sql
--                                 ^^^^^^^^^^^ meta.column-name.sql
--                                            ^ keyword.operator.comparison.sql
--                                             ^^^^^^^ meta.column-name.sql
--                                                    ^ punctuation.terminator.statement.sql
UPDATE customer
-- <- meta.statement.update.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^ meta.statement.update.sql
-- ^^^ keyword.other.dml.sql
--     ^^^^^^^^ meta.table-name.sql
  SET total_value=sum_from_previous_statement
-- <- meta.statement.update.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
-- ^^ keyword.other.dml.sql
--    ^^^^^^^^^^^ meta.column-name.sql
--               ^ keyword.operator.assignment.sql
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.column-name.sql
  WHERE customer_id=some_id;
-- <- meta.statement.update.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                         ^ - meta.statement
-- ^^^^ keyword.other.dml.sql
--      ^^^^^^^^^^^ meta.column-name.sql
--                 ^ keyword.operator.comparison.sql
--                  ^^^^^^^ meta.column-name.sql
--                         ^ punctuation.terminator.statement.sql
UNLOCK TABLES;
-- <- meta.statement.lock.sql
-- ^^^^^^^^^^ meta.statement.lock.sql
--           ^ - meta.statement
-- ^^^^^^^^^^ keyword.context.resource.mysql
--           ^ punctuation.terminator.statement.sql

DESCRIBE City;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^ meta.statement.show.sql
--           ^ - meta.statement
-- ^^^^^ keyword.other.dml.sql
--       ^^^^ meta.column-name.sql
--           ^ punctuation.terminator.statement.sql
SHOW COLUMNS FROM City;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                    ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^^ meta.table-name.sql
--                    ^ punctuation.terminator.statement.sql
SHOW FULL COLUMNS FROM mytable FROM mydb;
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                      ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^ keyword.other.mysql
--        ^^^^^^^ keyword.other.mysql
--                ^^^^ keyword.other.mysql
--                     ^^^^^^^ meta.table-name.sql
--                             ^^^^ keyword.other.dml.sql
--                                  ^^^^ meta.table-name.sql
--                                      ^ punctuation.terminator.statement.sql

SHOW EXTENDED COLUMNS FROM mydb.mytable;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                     ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^^ keyword.other.mysql
--            ^^^^^^^ keyword.other.mysql
--                    ^^^^ keyword.other.mysql
--                         ^^^^^^^^^^^^ meta.table-name.sql
--                                     ^ punctuation.terminator.statement.sql

EXPLAIN FORMAT=JSON INTO @myselect 
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql
-- ^^^^ keyword.other.dml.sql
--      ^^^^^^ variable.parameter.explain.sql
--            ^ keyword.operator.assignment.sql
--             ^^^^ string.unquoted.mysql
--                  ^^^^ keyword.other.dml.sql
--                       ^ variable.other.sql punctuation.definition.variable.sql
--                        ^^^^^^^^ variable.other.sql
    SELECT name FROM a WHERE id = 2;
-- <- meta.statement.explain.sql
-- ^ meta.statement.explain.sql - meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                 ^ - meta.statement
--  ^^^^^^ keyword.other.dml.sql
--         ^^^^ meta.column-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ meta.table-name.sql
--                     ^^^^^ keyword.other.dml.sql
--                           ^^ meta.column-name.sql
--                              ^ keyword.operator.comparison.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql
SELECT @myselect
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ variable.other.sql punctuation.definition.variable.sql
--      ^^^^^^^^ variable.other.sql

EXPLAIN FORMAT=TREE FOR SCHEMA s1 SELECT * FROM t WHERE c2 > 50;
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.select
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                                             ^ - meta.statement
-- ^^^^ keyword.other.dml.sql
--      ^^^^^^ variable.parameter.explain.sql
--            ^ keyword.operator.assignment.sql
--             ^^^^ string.unquoted.mysql
--                  ^^^^^^^^^^ keyword.other.dml.sql
--                             ^^ meta.other-name.sql
--                                ^^^^^^ keyword.other.dml.sql
--                                       ^ constant.other.wildcard.asterisk.sql
--                                         ^^^^ keyword.other.dml.sql
--                                              ^ meta.table-name.sql
--                                                ^^^^^ keyword.other.dml.sql
--                                                      ^^ meta.column-name.sql
--                                                         ^ keyword.operator.comparison.sql
--                                                           ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^ punctuation.terminator.statement.sql
SELECT @@explain_format;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^ variable.language.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^ variable.language.sql
--                     ^ punctuation.terminator.statement.sql
SET @@explain_format=TREE;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--  ^^ variable.language.sql punctuation.definition.variable.sql
--    ^^^^^^^^^^^^^^ variable.language.sql
--                  ^ keyword.operator.assignment.sql
--                   ^^^^ meta.column-name.sql
--                       ^ punctuation.terminator.statement.sql

EXPLAIN ANALYZE SELECT * FROM t1 JOIN t2 ON (t1.c1 = t2.c2);
-- <- meta.statement.explain.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.select
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                                         ^ - meta.statement
-- ^^^^ keyword.other.dml.sql
--      ^^^^^^^ keyword.other.dml.sql
--              ^^^^^^ keyword.other.dml.sql
--                     ^ constant.other.wildcard.asterisk.sql
--                       ^^^^ keyword.other.dml.sql
--                            ^^ meta.table-name.sql
--                               ^^^^ keyword.other.dml.sql
--                                    ^^ meta.table-name.sql
--                                       ^^ keyword.control.conditional.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^^ meta.column-name.sql
--                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                              ^^ meta.column-name.sql
--                                                 ^ keyword.operator.comparison.sql
--                                                   ^^ meta.column-name.sql
--                                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                      ^^ meta.column-name.sql
--                                                        ^ punctuation.section.group.end.sql
--                                                         ^ punctuation.terminator.statement.sql
EXPLAIN ANALYZE FORMAT=TREE SELECT * FROM t3 WHERE pk > 17;
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.select
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                                        ^ - meta.statement
-- ^^^^^^^^^^^^ keyword.other.dml.sql
--              ^^^^^^ variable.parameter.explain.sql
--                    ^ keyword.operator.assignment.sql
--                     ^^^^ string.unquoted.mysql
--                          ^^^^^^ keyword.other.dml.sql
--                                 ^ constant.other.wildcard.asterisk.sql
--                                   ^^^^ keyword.other.dml.sql
--                                        ^^ meta.table-name.sql
--                                           ^^^^^ keyword.other.dml.sql
--                                                 ^^ meta.column-name.sql
--                                                    ^ keyword.operator.comparison.sql
--                                                      ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                        ^ punctuation.terminator.statement.sql

CREATE USER 'read' IDENTIFIED BY 'toor';
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                     ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.user.sql punctuation.definition.identifier.begin.sql
--           ^^^^ entity.name.user.sql
--               ^ entity.name.user.sql punctuation.definition.identifier.end.sql
--                 ^^^^^^^^^^ keyword.other.ddl.sql
--                            ^^ keyword.other.ddl.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.terminator.statement.sql
GRANT SELECT ON * . * TO 'read';
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                             ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^ keyword.context.sql
--              ^^^^^ meta.other-name.sql
--              ^ constant.other.wildcard.asterisk.sql
--                ^ punctuation.accessor.dot.sql
--                  ^ constant.other.wildcard.asterisk.sql
--                    ^^ keyword.context.sql
--                       ^^^^^^ meta.username.sql
--                       ^ punctuation.definition.identifier.begin.sql
--                            ^ punctuation.definition.identifier.end.sql
--                             ^ punctuation.terminator.statement.sql
FLUSH PRIVILEGES;
-- <- meta.statement.flush.sql keyword.other.mysql
-- ^^^^^^^^^^^^^ meta.statement.flush.sql
--              ^ - meta.statement
-- ^^ keyword.other.mysql
--    ^^^^^^^^^^ keyword.other.mysql
--              ^ punctuation.terminator.statement.sql


REPLACE INTO test2 VALUES (1, 'Old', '2014-08-20 18:47:00');
-- <- meta.statement.replace.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.replace.sql
--                                                         ^ - meta.statement
-- ^^^^^^^^^ keyword.other.dml
--           ^^^^^ meta.table-name
--                 ^^^^^^ keyword.other
--                        ^ punctuation.section.group.begin.sql
--                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^^^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                    ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                               ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^ punctuation.section.group.end.sql
--                                                         ^ punctuation.terminator.statement.sql
REPLACE test2 VALUES (1, 'Old', '2014-08-20 18:47:00');
-- <- meta.statement.replace.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.replace.sql
--                                                    ^ - meta.statement
-- ^^^^ keyword.other.dml
--      ^^^^^ meta.table-name
--            ^^^^^^ keyword.other
--                   ^ punctuation.section.group.begin.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.terminator.statement.sql

INSERT IGNORE INTO users_partners (uid,pid) VALUES (1,1);
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                      ^ - meta.statement
-- ^^^^^^^^^^^^^^^ keyword.other.dml
--                 ^^^^^^^^^^^^^^ meta.table-name
--                                ^^^^^^^^^ meta.group
--                                ^ punctuation.section.group.begin
--                                 ^^^ meta.column-name
--                                    ^ punctuation.separator.sequence
--                                     ^^^ meta.column-name
--                                        ^ punctuation.section.group.end
--                                          ^^^^^^ keyword.other
--                                                 ^^^^^ meta.group
--                                                 ^ punctuation.section.group.begin
--                                                  ^ meta.number.integer.decimal constant.numeric.value
--                                                   ^ punctuation.separator.sequence
--                                                    ^ meta.number.integer.decimal constant.numeric.value
--                                                     ^ punctuation.section.group.end
--                                                      ^ punctuation.terminator.statement

INSERT IGNORE users_partners (uid,pid) VALUES (1,1);
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                 ^ - meta.statement
-- ^^^^^^^^^^ keyword.other.dml
--            ^^^^^^^^^^^^^^ meta.table-name
--                           ^ punctuation.section.group.begin.sql
--                            ^^^ meta.column-name.sql
--                               ^ punctuation.separator.sequence.sql
--                                ^^^ meta.column-name.sql
--                                   ^ punctuation.section.group.end.sql
--                                     ^^^^^^ keyword.other.dml.II.sql
--                                            ^ punctuation.section.group.begin.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.separator.sequence.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.terminator.statement.sql

DELIMITER $$
-- <- meta.statement.delimiter.sql
-- ^^^^^^^^^ meta.statement.delimiter.sql
-- ^^^^^^ keyword.other.sql
--        ^^ punctuation.terminator.mysql

CREATE DEFINER=`root`@`%` FUNCTION `RandString`(length SMALLINT(3), initial_seed INT)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--            ^ keyword.operator.assignment.sql
--             ^^^^^^^^^^ meta.username.sql
--             ^ punctuation.definition.identifier.begin.sql
--                  ^ punctuation.definition.identifier.end.sql
--                   ^ punctuation.accessor.at.sql
--                    ^ punctuation.definition.identifier.begin.sql
--                     ^ constant.other.wildcard.percent.sql
--                      ^ punctuation.definition.identifier.end.sql
--                        ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                 ^^^^^^^^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                        ^^^^^^^^ keyword.other.ddl.sql
--                                 ^^^^^^^^^^^^ entity.name.function.sql
--                                 ^ punctuation.definition.identifier.begin.sql
--                                            ^ punctuation.definition.identifier.end.sql
--                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function.parameters.sql meta.group.sql
--                                             ^ punctuation.section.group.begin.sql
--                                              ^^^^^^ variable.parameter.sql
--                                                     ^^^^^^^^^^^ storage.type.sql
--                                                             ^^^ meta.parens.sql
--                                                             ^ punctuation.definition.parens.begin.sql
--                                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                               ^ punctuation.definition.parens.end.sql
--                                                                ^ punctuation.separator.sequence.sql
--                                                                  ^^^^^^^^^^^^ variable.parameter.sql
--                                                                               ^^^ storage.type.sql
--                                                                                  ^ punctuation.section.group.end.sql
    RETURNS varchar(100) CHARSET UTF8MB4
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^^^ storage.type.sql
--                 ^^^^^ meta.parens.sql
--                 ^ punctuation.definition.parens.begin.sql
--                  ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.definition.parens.end.sql
--                       ^^^^^^^ storage.modifier.mysql
--                               ^^^^^^^ constant.language.mysql
    CONTAINS SQL
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^ storage.modifier.sql
    DETERMINISTIC
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^ storage.modifier.sql
BEGIN
-- ^^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^ meta.statement.create.sql
-- ^^ keyword.control.flow.begin.sql
    SET @returnStr = '';
-- <- meta.statement.create.sql
-- ^ meta.statement.create.sql - meta.statement.set
--  ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                     ^ meta.statement.create.sql - meta.statement.set
--  ^^^ keyword.other.dml.sql
--      ^ variable.other.sql punctuation.definition.variable.sql
--       ^^^^^^^^^ variable.other.sql
--                 ^ keyword.operator.assignment.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^ punctuation.terminator.statement.sql
    SET @allowedChars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789abcdefghijklmnopqrstuvwxyz';
-- <- meta.statement.create.sql
-- ^ meta.statement.create.sql - meta.statement.set
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                                                                                      ^ meta.statement.create.sql - meta.statement.set
--  ^^^ keyword.other.dml.sql
--      ^ variable.other.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^ variable.other.sql
--                    ^ keyword.operator.assignment.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                      ^ punctuation.terminator.statement.sql
    SET @i = 0;
-- <- meta.statement.create.sql
-- ^ meta.statement.create.sql - meta.statement.set
--  ^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--            ^ meta.statement.create.sql - meta.statement.set
--  ^^^ keyword.other.dml.sql
--      ^ variable.other.sql punctuation.definition.variable.sql
--       ^ variable.other.sql
--         ^ keyword.operator.assignment.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.terminator.statement.sql
    
    SET @seed := initial_seed;
-- <- meta.statement.create.sql
-- ^ meta.statement.create.sql - meta.statement.set
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                           ^ meta.statement.create.sql - meta.statement.set
--  ^^^ keyword.other.dml.sql
--      ^^^^^ variable.other.sql
--      ^ punctuation.definition.variable.sql
--            ^^ keyword.operator.assignment.mysql
--               ^^^^^^^^^^^^ meta.column-name.sql
--                           ^ punctuation.terminator.statement.sql

    WHILE (@i < length) DO
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^ keyword.control.loop.sql
--        ^^^^^^^^^^^^^ meta.group.sql
--        ^ punctuation.section.group.begin.sql
--         ^^ variable.other.sql
--         ^ punctuation.definition.variable.sql
--            ^ keyword.operator.comparison.sql
--              ^^^^^^ meta.column-name.sql
--                    ^ punctuation.section.group.end.sql
--                      ^^ keyword.control.loop.sql
        SET @returnStr = CONCAT(@returnStr, substring(@allowedChars, FLOOR(RAND(@seed) * LENGTH(@allowedChars) + 1), 1));
-- <- meta.statement.create.sql
-- ^^^^^ meta.statement.create.sql - meta.statement.set
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                                                                                                                      ^ meta.statement.create.sql - meta.statement.set
--      ^^^ keyword.other.dml.sql
--          ^ variable.other.sql punctuation.definition.variable.sql
--           ^^^^^^^^^ variable.other.sql
--                     ^ keyword.operator.assignment.sql
--                       ^^^^^^ support.function.sql
--                             ^ punctuation.section.arguments.begin.sql
--                              ^ variable.other.sql punctuation.definition.variable.sql
--                               ^^^^^^^^^ variable.other.sql
--                                        ^ punctuation.separator.arguments.sql
--                                          ^^^^^^^^^ support.function.string.sql
--                                                   ^ punctuation.section.group.begin.sql
--                                                    ^ variable.other.sql punctuation.definition.variable.sql
--                                                     ^^^^^^^^^^^^ variable.other.sql
--                                                                 ^ punctuation.separator.sequence.sql
--                                                                   ^^^^^ support.function.sql
--                                                                        ^ punctuation.section.arguments.begin.sql
--                                                                         ^^^^ support.function.sql
--                                                                             ^ punctuation.section.arguments.begin.sql
--                                                                              ^ variable.other.sql punctuation.definition.variable.sql
--                                                                               ^^^^ variable.other.sql
--                                                                                   ^ punctuation.section.arguments.end.sql
--                                                                                     ^ constant.other.wildcard.asterisk.sql
--                                                                                       ^^^^^^ support.function.sql
--                                                                                             ^ punctuation.section.arguments.begin.sql
--                                                                                              ^ variable.other.sql punctuation.definition.variable.sql
--                                                                                               ^^^^^^^^^^^^ variable.other.sql
--                                                                                                           ^ punctuation.section.arguments.end.sql
--                                                                                                             ^ keyword.operator.arithmetic.sql
--                                                                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                ^ punctuation.section.arguments.end.sql
--                                                                                                                 ^ punctuation.separator.sequence.sql
--                                                                                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                    ^ punctuation.section.group.end.sql
--                                                                                                                     ^ punctuation.section.arguments.end.sql
--                                                                                                                      ^ punctuation.terminator.statement.sql
        SET @i = @i + 1;
-- <- meta.statement.create.sql
-- ^^^^^ meta.statement.create.sql - meta.statement.set
--      ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                     ^ meta.statement.create.sql - meta.statement.set
--      ^^^ keyword.other.dml.sql
--          ^ variable.other.sql punctuation.definition.variable.sql
--           ^ variable.other.sql
--             ^ keyword.operator.assignment.sql
--               ^ variable.other.sql punctuation.definition.variable.sql
--                ^ variable.other.sql
--                  ^ keyword.operator.arithmetic.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.terminator.statement.sql
        SET @seed = round(rand(@seed)*4294967296);
-- <- meta.statement.create.sql
-- ^^^^^ meta.statement.create.sql - meta.statement.set
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                                               ^ meta.statement.create.sql - meta.statement.set
--      ^^^ keyword.other.dml.sql
--          ^ variable.other.sql punctuation.definition.variable.sql
--           ^^^^ variable.other.sql
--                ^ keyword.operator.assignment.sql
--                  ^^^^^ support.function.sql
--                       ^ punctuation.section.arguments.begin.sql
--                        ^^^^ support.function.sql
--                            ^ punctuation.section.arguments.begin.sql
--                             ^ variable.other.sql punctuation.definition.variable.sql
--                              ^^^^ variable.other.sql
--                                  ^ punctuation.section.arguments.end.sql
--                                   ^ constant.other.wildcard.asterisk.sql
--                                    ^^^^^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.section.arguments.end.sql
--                                               ^ punctuation.terminator.statement.sql
    END WHILE;
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^ meta.statement.create.sql
--  ^^^ keyword.control.loop.sql
--      ^^^^^ keyword.control.loop.sql
--           ^ punctuation.terminator.statement.sql

    RETURN @returnStr;
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ keyword.control.flow.return.sql
--         ^ variable.other.sql punctuation.definition.variable.sql
--          ^^^^^^^^^ variable.other.sql
--                   ^ punctuation.terminator.statement.sql
END
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end.sql
$$
-- <- punctuation.terminator.mysql
DELIMITER ;
-- <- meta.statement.delimiter.sql keyword.other.sql
-- ^^^^^^^^ meta.statement.delimiter.sql
-- ^^^^^^ keyword.other.sql
--        ^ punctuation.terminator.mysql


-- https://dev.mysql.com/doc/refman/26.10/en/set-variable.html
SET GLOBAL max_connections = 1000;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                               ^ - meta.statement
--  ^^^^^^ storage.modifier.mysql
--         ^^^^^^^^^^^^^^^ variable.other
--                         ^ keyword.operator.assignment
--                           ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.terminator.statement.sql
SET @@GLOBAL.max_connections = 1000;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                 ^ - meta.statement
--  ^^^^^^^^ variable.language
--  ^^ punctuation.definition.variable
--          ^^^^^^^^^^^^^^^^ - meta.column-name
--          ^ punctuation.accessor.dot
--           ^^^^^^^^^^^^^^^ variable.other
--                           ^ keyword.operator.assignment
--                             ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql

SET SESSION sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                  ^ - meta.statement
--  ^^^^^^^ storage.modifier.mysql
--          ^^^^^^^^ variable.other.member.sql
--                   ^ keyword.operator.assignment.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql
SET LOCAL sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                ^ - meta.statement
--  ^^^^^ storage.modifier.mysql
--        ^^^^^^^^ variable.other.member.sql
--                 ^ keyword.operator.assignment.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.terminator.statement.sql
SET @@SESSION.sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                    ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^^^ variable.language.mysql
--           ^ punctuation.accessor.dot.mysql
--            ^^^^^^^^ variable.other.member.sql
--                     ^ keyword.operator.assignment.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                    ^ punctuation.terminator.statement.sql
SET @@LOCAL.sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                  ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^ variable.language.mysql
--         ^ punctuation.accessor.dot.mysql
--          ^^^^^^^^ variable.other.member.sql
--                   ^ keyword.operator.assignment.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql
SET @@sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                            ^ - meta.statement
--  ^^ variable.language.sql punctuation.definition.variable.sql
--    ^^^^^^^^ variable.language.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.terminator.statement.sql
SET sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                          ^ - meta.statement
--  ^^^^^^^^ variable.other.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.terminator.statement.sql

SET PERSIST max_connections = 1000;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                ^ - meta.statement
--  ^^^^^^^ storage.modifier.mysql
--          ^^^^^^^^^^^^^^^ variable.other.member.sql
--                          ^ keyword.operator.assignment.sql
--                            ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.terminator.statement.sql
SET @@PERSIST.max_connections = 1000;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                  ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^^^ variable.language.mysql
--           ^ punctuation.accessor.dot.mysql
--            ^^^^^^^^^^^^^^^ variable.other.member.sql
--                            ^ keyword.operator.assignment.sql
--                              ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ punctuation.terminator.statement.sql

SET PERSIST_ONLY back_log = 100;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                             ^ - meta.statement
--  ^^^^^^^^^^^^ storage.modifier.mysql
--               ^^^^^^^^ variable.other.member.sql
--                        ^ keyword.operator.assignment.sql
--                          ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.terminator.statement.sql
SET @@PERSIST_ONLY.back_log = 100;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                               ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^^^^^^^^ variable.language.mysql
--                ^ punctuation.accessor.dot.mysql
--                 ^^^^^^^^ variable.other.member.sql
--                          ^ keyword.operator.assignment.sql
--                            ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.terminator.statement.sql

SET @@SESSION.max_join_size = DEFAULT;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                   ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^^^ variable.language.mysql
--           ^ punctuation.accessor.dot.mysql
--            ^^^^^^^^^^^^^ variable.other.member.sql
--                          ^ keyword.operator.assignment.sql
--                            ^^^^^^^ constant.language.default.sql
--                                   ^ punctuation.terminator.statement.sql
SET @@SESSION.max_join_size = @@GLOBAL.max_join_size;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                                  ^ - meta.statement
--  ^^^^^^^^^ variable.language.mysql
--  ^^ punctuation.definition.variable.mysql
--           ^ punctuation.accessor.dot.mysql
--            ^^^^^^^^^^^^^ variable.other
--                          ^ keyword.operator.assignment.sql
--                            ^^^^^^^^ variable.language.sql
--                            ^^ punctuation.definition.variable.sql
--                                    ^ punctuation.accessor.dot.sql
--                                     ^^^^^^^^^^^^^ variable.other.member.sql
--                                                  ^ punctuation.terminator.statement.sql

LOCK TABLES `some_table` WRITE;
-- <- meta.statement.lock.sql keyword.context.resource.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                            ^ - meta.statement
-- ^ keyword.context.resource.mysql
--   ^^^^^^ keyword.context.resource.mysql
--          ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--           ^^^^^^^^^^ meta.table-name.sql
--                     ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                       ^^^^^ constant.language.lock-type.mysql
--                            ^ punctuation.terminator.statement.sql

SET AUTOCOMMIT=0;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^ meta.statement.set.sql
--              ^ - meta.statement
--  ^^^^^^^^^^ variable.other.sql
--            ^ keyword.operator.assignment.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.terminator.statement.sql
SET foreign_key_checks = 0;
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                        ^ - meta.statement
--  ^^^^^^^^^^^^^^^^^^ variable.other.sql
--                     ^ keyword.operator.assignment.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.terminator.statement.sql

-- https://dev.mysql.com/doc/refman/26.10/en/load-data.html
LOAD DATA /*LOCAL*/ INFILE "/var/lib/mysql-files/some_pipe_delimited_file.txt"
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^^^ keyword.other.dml.mysql
--        ^^^^^^^^^ comment.block.sql
--        ^^ punctuation.definition.comment.begin.sql
--               ^^ punctuation.definition.comment.end.sql
--                  ^^^^^^ keyword.other.dml.mysql
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.filepath.mysql
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.double.sql
--                         ^ punctuation.definition.string.begin.sql
--                                                                           ^ punctuation.definition.string.end.sql
IGNORE
-- <- meta.statement.load.sql
-- ^^^ meta.statement.load.sql
-- ^^^ storage.modifier.mysql
    INTO TABLE some_table
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--  ^^^^^^^^^^ keyword.other.dml.mysql
--             ^^^^^^^^^^ meta.table-name.sql
COLUMNS TERMINATED BY '|'
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^ storage.modifier.mysql
--      ^^^^^^^^^^^^^ keyword.other.dml.mysql
--                    ^^^ meta.string.sql string.quoted.single.sql
--                    ^ punctuation.definition.string.begin.sql
--                      ^ punctuation.definition.string.end.sql
OPTIONALLY ENCLOSED BY '"'
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^ keyword.other.dml.mysql
--                     ^^^ meta.string.sql string.quoted.single.sql
--                     ^ punctuation.definition.string.begin.sql
--                       ^ punctuation.definition.string.end.sql
ESCAPED BY '"'
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^^^^ keyword.other.dml.mysql
--         ^^^ meta.string.sql string.quoted.single.sql
--         ^ punctuation.definition.string.begin.sql
--           ^ punctuation.definition.string.end.sql
LINES TERMINATED BY '\n'
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^ storage.modifier.mysql
--    ^^^^^^^^^^^^^ keyword.other.dml.mysql
--                  ^^^^ meta.string.sql string.quoted.single.sql
--                  ^ punctuation.definition.string.begin.sql
--                   ^^ constant.character.escape.sql
--                     ^ punctuation.definition.string.end.sql
IGNORE 1 LINES;
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^ meta.statement.load.sql
--            ^ - meta.statement
-- ^^^ storage.modifier.mysql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^^^^^ storage.modifier.mysql
--            ^ punctuation.terminator.statement.sql

COMMIT;
-- <- meta.statement.transaction.sql keyword.other.luw.sql
-- ^^^ meta.statement.transaction.sql
--    ^ - meta.statement
-- ^^^ keyword.other.luw.sql
--    ^ punctuation.terminator.statement.sql
UNLOCK TABLES;
-- <- meta.statement.lock.sql keyword.context.resource.mysql
-- ^^^^^^^^^^ meta.statement.lock.sql
--           ^ - meta.statement
-- ^^^ keyword.context.resource.mysql
--     ^^^^^^ keyword.context.resource.mysql
--           ^ punctuation.terminator.statement.sql

show open tables where in_use>0;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                             ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^^^ constant.language.mysql
--               ^^^^^ keyword.other.dml.sql
--                     ^^^^^^ meta.column-name.sql
--                           ^ keyword.operator.comparison.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.terminator.statement.sql
show processlist;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^ meta.statement.show.sql
--              ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^^^ constant.language.mysql
--              ^ punctuation.terminator.statement.sql
SHOW ENGINE INNODB STATUS;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                       ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^ constant.language.mysql
--                 ^^^^^^ constant.language.mysql
--                       ^ punctuation.terminator.statement.sql

CREATE TABLE jokes
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^ entity.name.struct.table.sql
  (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^ meta.column-name.sql variable.other.member.declaration.sql
--   ^^^ storage.type.sql
--       ^^^ keyword.operator.logical.sql
--           ^^^^ constant.language.null.sql
--                ^^^^^^^^^^^^^^ storage.modifier.sql
--                               ^^^^^^^ storage.modifier.sql
--                                       ^^^ storage.modifier.sql
--                                          ^ punctuation.separator.sequence.sql
  joke TEXT NOT NULL);
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                   ^ - meta.statement
-- ^^^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^^ storage.type.sql
--          ^^^ keyword.operator.logical.sql
--              ^^^^ constant.language.null.sql
--                  ^ punctuation.section.group.end.sql
--                   ^ punctuation.terminator.statement.sql
LOAD DATA INFILE '/tmp/jokes.txt' INTO TABLE jokes
-- <- meta.statement.load.sql keyword.other.dml.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.dml.mysql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^ meta.string.sql string.quoted.single.sql
--                 ^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql
--                     ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^^ keyword.other.dml.mysql
--                                     ^^^^^ keyword.other.dml.mysql
--                                           ^^^^^ meta.table-name.sql
  FIELDS TERMINATED BY ''
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^^ storage.modifier.mysql
--       ^^^^^^^^^^ keyword.other.dml.mysql
--                  ^^ keyword.other.dml.mysql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
  LINES TERMINATED BY '\n%%\n' (joke);
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                   ^ - meta.statement
-- ^^^^ storage.modifier.mysql
--      ^^^^^^^^^^ keyword.other.dml.mysql
--                 ^^ keyword.other.dml.mysql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^^ meta.string.sql string.quoted.single.sql constant.character.escape.sql
--                       ^^ meta.string.sql string.quoted.single.sql
--                         ^^ meta.string.sql string.quoted.single.sql constant.character.escape.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^ meta.column-name.sql
--                                  ^ punctuation.section.group.end.sql
--                                   ^ punctuation.terminator.statement.sql

LOAD DATA INFILE 'file.txt'
-- <- meta.statement.load.sql keyword.other.dml.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.dml.mysql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
  INTO TABLE t1
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^ keyword.other.dml.mysql
--     ^^^^^ keyword.other.dml.mysql
--           ^^ meta.table-name.sql
    (column1, @dummy, column2, @dummy, column3);
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                             ^ - meta.statement
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--  ^ punctuation.section.group.begin.sql
--   ^^^^^^^ meta.column-name.sql
--          ^ punctuation.separator.sequence.sql
--            ^^^^^^ variable.other.sql
--            ^ punctuation.definition.variable.sql
--                  ^ punctuation.separator.sequence.sql
--                    ^^^^^^^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^^^ variable.other.sql
--                             ^ punctuation.definition.variable.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^^^^^^^ meta.column-name.sql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.terminator.statement.sql

LOAD DATA INFILE 'file.txt'
-- <- meta.statement.load.sql keyword.other.dml.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.dml.mysql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
  INTO TABLE t1
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^ keyword.other.dml.mysql
--     ^^^^^ keyword.other.dml.mysql
--           ^^ meta.table-name.sql
  (column1, @var1)
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^^^^ meta.column-name.sql
--        ^ punctuation.separator.sequence.sql
--          ^ variable.other.sql punctuation.definition.variable.sql
--           ^^^^ variable.other.sql
--               ^ punctuation.section.group.end.sql
    SET column2 = @var1/100;
-- <- meta.statement.load.sql
-- ^ meta.statement.load.sql - meta.statement.set
--  ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.statement.load
--                         ^ - meta.statement
--  ^^^ keyword.other.dml.sql
--      ^^^^^^^ variable.other.sql
--              ^ keyword.operator.assignment.sql
--                ^^^^^ variable.other.sql
--                ^ punctuation.definition.variable.sql
--                     ^ keyword.operator.arithmetic.sql
--                      ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.terminator.statement.sql

LOAD DATA INFILE 'file.txt'
-- <- meta.statement.load.sql keyword.other.dml.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.dml.mysql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
  INTO TABLE t1
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^ keyword.other.dml.mysql
--     ^^^^^ keyword.other.dml.mysql
--           ^^ meta.table-name.sql
  (column1, column2)
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^^^^ meta.column-name.sql
--        ^ punctuation.separator.sequence.sql
--          ^^^^^^^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
    SET column3 = CURRENT_TIMESTAMP;
-- <- meta.statement.load.sql
-- ^ meta.statement.load.sql - meta.statement.set
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.statement.load
--                                 ^ - meta.statement
--  ^^^ keyword.other.dml.sql
--      ^^^^^^^ variable.other.sql
--              ^ keyword.operator.assignment.sql
--                ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                                 ^ punctuation.terminator.statement.sql

CREATE TEMPORARY TABLE temporary_table LIKE target_table;
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                      ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.table.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^ keyword.other.ddl.sql
--                     ^^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                                     ^^^^ keyword.other.sql
--                                          ^^^^^^^^^^^^ meta.table-name.sql
--                                                      ^ punctuation.terminator.statement.sql

SHOW INDEX FROM temporary_table;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                             ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^ meta.index.sql
--   ^^^^^ keyword.other.dml.mysql
--         ^^^^ keyword.other.mysql
--              ^^^^^^^^^^^^^^^ meta.table-name.sql
--                             ^ punctuation.terminator.statement.sql
DROP INDEX `PRIMARY` ON temporary_table;
-- <- meta.statement.drop.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                                     ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.index.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^ meta.index-name.sql
--         ^ punctuation.definition.identifier.begin.sql
--                 ^ punctuation.definition.identifier.end.sql
--                   ^^ keyword.other.sql
--                      ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                     ^ punctuation.terminator.statement.sql
DROP INDEX `some_other_index` ON temporary_table;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                                              ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.index-name.sql punctuation.definition.identifier.begin.sql
--          ^^^^^^^^^^^^^^^^ meta.index-name.sql
--                          ^ meta.index-name.sql punctuation.definition.identifier.end.sql
--                            ^^ keyword.other.sql
--                               ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                              ^ punctuation.terminator.statement.sql

LOAD DATA INFILE 'your_file.csv'
-- <- meta.statement.load.sql keyword.other.dml.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.dml.mysql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
INTO TABLE temporary_table
-- <- meta.statement.load.sql keyword.other.dml.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.dml.mysql
--   ^^^^^ keyword.other.dml.mysql
--         ^^^^^^^^^^^^^^^ meta.table-name.sql
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- <- meta.statement.load.sql storage.modifier.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^ storage.modifier.mysql
--     ^^^^^^^^^^ keyword.other.dml.mysql
--                ^^ keyword.other.dml.mysql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                       ^^^^^^^^^^ keyword.other.dml.mysql
--                                  ^^^^^^^^ keyword.other.dml.mysql
--                                           ^^ keyword.other.dml.mysql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                               ^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
(field1, field2);
-- <- meta.statement.load.sql punctuation.section.group.begin.sql
-- ^^^^^^^^^^^^^ meta.statement.load.sql
--              ^ - meta.statement
-- ^^^^ meta.column-name.sql
--     ^ punctuation.separator.sequence.sql
--       ^^^^^^ meta.column-name.sql
--             ^ punctuation.section.group.end.sql
--              ^ punctuation.terminator.statement.sql

SHOW COLUMNS FROM target_table;
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^^^^^^^^^^ meta.table-name.sql
--                            ^ punctuation.terminator.statement.sql
INSERT INTO target_table
-- <- meta.statement.insert.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^ keyword.other.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^ meta.table-name.sql
SELECT * FROM temporary_table
-- <- meta.statement.insert.sql meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^^^ meta.table-name.sql
ON DUPLICATE KEY UPDATE field1 = VALUES(field1), field2 = VALUES(field2);
-- <- meta.statement.insert.sql meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                                                                      ^ - meta.statement
-- ^^^^^^^^^ keyword.other.dml.sql
--           ^^^ keyword.other.dml.sql
--               ^^^^^^ keyword.other.dml.sql
--                      ^^^^^^ meta.column-name.sql
--                             ^ keyword.operator.assignment.sql
--                               ^^^^^^ support.function.sql
--                                     ^ punctuation.section.arguments.begin.sql
--                                      ^^^^^^ meta.column-name.sql
--                                            ^ punctuation.section.arguments.end.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^ meta.column-name.sql
--                                                      ^ keyword.operator.assignment.sql
--                                                        ^^^^^^ support.function.sql
--                                                              ^ punctuation.section.arguments.begin.sql
--                                                               ^^^^^^ meta.column-name.sql
--                                                                     ^ punctuation.section.arguments.end.sql
--                                                                      ^ punctuation.terminator.statement.sql

DROP TEMPORARY TABLE temporary_table;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                                  ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- ----------------------
SELECT a,b,a+b INTO OUTFILE '/tmp/result.txt'
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--      ^ punctuation.separator.sequence.sql
--       ^ meta.column-name.sql
--        ^ punctuation.separator.sequence.sql
--         ^ meta.column-name.sql
--          ^ keyword.operator.arithmetic.sql
--           ^ meta.column-name.sql
--             ^^^^^^^^^^^^ keyword.other.dml.sql
--                         ^^^^^^^^^^^^^^^^^^ meta.filepath.mysql
--                          ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                          ^ punctuation.definition.string.begin.sql
--                                          ^ punctuation.definition.string.end.sql
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^^^ storage.modifier.mysql
--       ^^^^^^^^^^^^^ keyword.other.dml.mysql
--                     ^^^ meta.string.sql string.quoted.single.sql
--                     ^ punctuation.definition.string.begin.sql
--                       ^ punctuation.definition.string.end.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^ keyword.other.dml.mysql
--                                                ^^^ meta.string.sql string.quoted.single.sql
--                                                ^ punctuation.definition.string.begin.sql
--                                                  ^ punctuation.definition.string.end.sql
  LINES TERMINATED BY '\n'
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^^ storage.modifier.mysql
--      ^^^^^^^^^^ keyword.other.dml.mysql
--                 ^^ keyword.other.dml.mysql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^^ meta.string.sql string.quoted.single.sql constant.character.escape.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
  FROM test_table;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^ meta.statement.select.sql
--               ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^^^^^^^^^ meta.table-name.sql
--               ^ punctuation.terminator.statement.sql

SELECT * FROM (VALUES ROW(1,2,3),ROW(4,5,6),ROW(7,8,9)) AS t
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.ddl.sql
--                    ^^^ keyword.other.ddl.sql
--                       ^^^^^^^ meta.group.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.section.group.end.sql
--                              ^ punctuation.separator.sequence.sql
--                               ^^^ keyword.other.ddl.sql
--                                  ^^^^^^^ meta.group.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.separator.sequence.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.separator.sequence.sql
--                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^ punctuation.section.group.end.sql
--                                         ^ punctuation.separator.sequence.sql
--                                          ^^^ keyword.other.ddl.sql
--                                             ^^^^^^^ meta.group.sql
--                                             ^ punctuation.section.group.begin.sql
--                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                      ^^ keyword.operator.assignment.as.sql
--                                                         ^ meta.alias.table.sql
    INTO OUTFILE '/tmp/select-values.txt';
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
--  ^^^^ keyword.other.dml.sql
--       ^^^^^^^ keyword.other.dml.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^ meta.string.sql string.quoted.single.sql
--                 ^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql
--                     ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.terminator.statement.sql

TABLE employees ORDER BY lname LIMIT 1000
-- <- meta.statement.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
-- ^^^ - meta.table-name
-- ^^ keyword.context.mysql
--    ^^^^^^^^^ meta.table-name.sql
--             ^ - meta.table-name
--              ^^^^^^^^ keyword.other.dml.sql
--                       ^^^^^ meta.column-name.sql
--                             ^^^^^ keyword.other.dml.sql
--                                   ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    INTO OUTFILE '/tmp/employee_data_1.txt'
-- <- meta.statement.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^^^^ keyword.other.dml.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^ meta.string.sql string.quoted.single.sql
--                 ^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql
--                     ^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '\\'
-- <- meta.statement.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
--  ^^^^^^ storage.modifier.mysql
--         ^^^^^^^^^^ keyword.other.dml.mysql
--                    ^^ keyword.other.dml.mysql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^^^^^^^^^^ keyword.other.dml.mysql
--                                      ^^^^^^^^ keyword.other.dml.mysql
--                                               ^^ keyword.other.dml.mysql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                   ^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                      ^^^^^^^ keyword.other.dml.mysql
--                                                              ^^ keyword.other.dml.mysql
--                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                  ^^ meta.string.sql string.quoted.single.sql constant.character.escape.sql
--                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    LINES TERMINATED BY '\n';
-- <- meta.statement.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
--                          ^ - meta.statement
--  ^^^^^ storage.modifier.mysql
--        ^^^^^^^^^^^^^ keyword.other.dml.mysql
--                      ^^^^ meta.string.sql string.quoted.single.sql
--                      ^ punctuation.definition.string.begin.sql
--                       ^^ constant.character.escape.sql
--                         ^ punctuation.definition.string.end.sql
--                          ^ punctuation.terminator.statement.sql

SELECT id, data INTO @x, @y FROM test.t1 LIMIT 1;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^ meta.column-name.sql
--       ^ punctuation.separator.sequence.sql
--         ^^^^ meta.column-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ variable.other.sql punctuation.definition.variable.sql
--                    ^ variable.other.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ variable.other.sql punctuation.definition.variable.sql
--                        ^ variable.other.sql
--                          ^^^^ keyword.other.dml.sql
--                               ^^^^ meta.table-name.sql
--                                   ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                    ^^ meta.table-name.sql
--                                       ^^^^^ keyword.other.dml.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.terminator.statement.sql

TABLE employees ORDER BY lname DESC LIMIT 1
-- <- meta.statement.table.sql keyword.context.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
-- ^^ keyword.context.mysql
--    ^^^^^^^^^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^^^^^ meta.column-name.sql
--                             ^^^^ keyword.other.order.sql
--                                  ^^^^^ keyword.other.dml.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    INTO @id, @fname, @lname, @hired, @separated, @job_code, @store_id;
-- <- meta.statement.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
--                                                                    ^ - meta.statement
--  ^^^^ keyword.other.dml.sql
--       ^ variable.other.sql punctuation.definition.variable.sql
--        ^^ variable.other.sql
--          ^ punctuation.separator.sequence.sql
--            ^ variable.other.sql punctuation.definition.variable.sql
--             ^^^^^ variable.other.sql
--                  ^ punctuation.separator.sequence.sql
--                    ^ variable.other.sql punctuation.definition.variable.sql
--                     ^^^^^ variable.other.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^ variable.other.sql punctuation.definition.variable.sql
--                             ^^^^^ variable.other.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^ variable.other.sql punctuation.definition.variable.sql
--                                     ^^^^^^^^^ variable.other.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^ variable.other.sql punctuation.definition.variable.sql
--                                                 ^^^^^^^^ variable.other.sql
--                                                         ^ punctuation.separator.sequence.sql
--                                                           ^ variable.other.sql punctuation.definition.variable.sql
--                                                            ^^^^^^^^ variable.other.sql
--                                                                    ^ punctuation.terminator.statement.sql

SELECT * FROM (VALUES ROW(2,4,8)) AS t INTO @x,@y,@z;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^^^^^^^ meta.group.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.ddl.sql
--                    ^^^ keyword.other.ddl.sql
--                       ^^^^^^^ meta.group.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.section.group.end.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^ keyword.operator.assignment.as.sql
--                                   ^ meta.alias.table.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^^ variable.other.sql
--                                          ^ punctuation.definition.variable.sql
--                                            ^ punctuation.separator.sequence.sql
--                                             ^^ variable.other.sql
--                                             ^ punctuation.definition.variable.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                ^^ variable.other.sql
--                                                ^ punctuation.definition.variable.sql
--                                                  ^ punctuation.terminator.statement.sql

SELECT * FROM (VALUES ROW(2,4,8)) AS t(a,b,c) INTO @x,@y,@z;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                         ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^^^^^^^ meta.group.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.ddl.sql
--                    ^^^ keyword.other.ddl.sql
--                       ^^^^^^^ meta.group.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.section.group.end.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^ keyword.operator.assignment.as.sql
--                                   ^ meta.alias.table.sql
--                                    ^^^^^^^ meta.group.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^ meta.column-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                       ^ meta.column-name.sql
--                                        ^ punctuation.separator.sequence.sql
--                                         ^ meta.column-name.sql
--                                          ^ punctuation.section.group.end.sql
--                                            ^^^^ keyword.other.dml.sql
--                                                 ^^ variable.other.sql
--                                                 ^ punctuation.definition.variable.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                    ^^ variable.other.sql
--                                                    ^ punctuation.definition.variable.sql
--                                                      ^ punctuation.separator.sequence.sql
--                                                       ^^ variable.other.sql
--                                                       ^ punctuation.definition.variable.sql
--                                                         ^ punctuation.terminator.statement.sql

-- https://dev.mysql.com/doc/refman/26.10/en/lateral-derived-tables.html
SELECT
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
    salesperson.name,
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^^^^ meta.column-name.sql
--             ^ meta.column-name.sql punctuation.accessor.dot.sql
--              ^^^^ meta.column-name.sql
--                  ^ punctuation.separator.sequence.sql
    max_sale.amount,
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^ meta.column-name.sql
--          ^ meta.column-name.sql punctuation.accessor.dot.sql
--           ^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
    max_sale_customer.customer_name
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^^ meta.column-name.sql
--                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                    ^^^^^^^^^^^^^ meta.column-name.sql
FROM
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
    salesperson,
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^^^^ meta.table-name.sql
--             ^ punctuation.separator.sequence.sql
    -- calculate maximum size, cache it in transient derived table max_sale
    LATERAL
-- <- meta.statement.select.sql
-- ^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^ keyword.other.dml.sql
    (SELECT MAX(amount) AS amount
-- <- meta.statement.select.sql
-- ^^ meta.statement.select.sql
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^ punctuation.section.group.begin.sql
--   ^^^^^^ keyword.other.dml.sql
--          ^^^ support.function.aggregate.sql
--             ^ punctuation.section.arguments.begin.sql
--              ^^^^^^ meta.column-name.sql
--                    ^ punctuation.section.arguments.end.sql
--                      ^^ keyword.operator.assignment.as.sql
--                         ^^^^^^ meta.alias.column.sql
      FROM all_sales
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^ meta.table-name.sql
      WHERE all_sales.salesperson_id = salesperson.id)
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                   ^ meta.statement.select.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^^^^^^^ meta.column-name.sql
--                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                    ^^^^^^^^^^^^^^ meta.column-name.sql
--                                   ^ keyword.operator.comparison.sql
--                                     ^^^^^^^^^^^ meta.column-name.sql
--                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                 ^^ meta.column-name.sql
--                                                   ^ punctuation.section.group.end.sql
    AS max_sale,
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^ keyword.operator.assignment.as.sql
--     ^^^^^^^^ meta.alias.table.sql
--             ^ punctuation.separator.sequence.sql
    -- find customer, reusing cached maximum size
    LATERAL
-- <- meta.statement.select.sql
-- ^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^ keyword.other.dml.sql
    (SELECT customer_name
-- <- meta.statement.select.sql
-- ^^ meta.statement.select.sql
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--  ^ punctuation.section.group.begin.sql
--   ^^^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^^ meta.column-name.sql
      FROM all_sales
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^ meta.table-name.sql
      WHERE all_sales.salesperson_id = salesperson.id
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^^^^^^^ meta.column-name.sql
--                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                    ^^^^^^^^^^^^^^ meta.column-name.sql
--                                   ^ keyword.operator.comparison.sql
--                                     ^^^^^^^^^^^ meta.column-name.sql
--                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                 ^^ meta.column-name.sql
      AND all_sales.amount =
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--    ^^^ keyword.operator.logical.sql
--        ^^^^^^^^^ meta.column-name.sql
--                 ^ meta.column-name.sql punctuation.accessor.dot.sql
--                  ^^^^^^ meta.column-name.sql
--                         ^ keyword.operator.comparison.sql
          -- the cached maximum size
          max_sale.amount)
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                       ^ meta.statement.select.sql
--        ^^^^^^^^ meta.column-name.sql
--                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                 ^^^^^^ meta.column-name.sql
--                       ^ punctuation.section.group.end.sql
    AS max_sale_customer;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                      ^ - meta.statement
--  ^^ keyword.operator.assignment.as.sql
--     ^^^^^^^^^^^^^^^^^ meta.alias.table.sql
--                      ^ punctuation.terminator.statement.sql

-- comment one
select
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
    col1, col2
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^ meta.column-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^^^^ meta.column-name.sql
-- comment two
from table1
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^ meta.table-name.sql
-- comment three
left join lateral (
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
--   ^^^^ keyword.other.dml.sql
--        ^^^^^^^ keyword.other.dml.sql
--                ^ punctuation.section.group.begin.sql
    -- comment four
    select col2
-- <- meta.statement.select.sql
-- ^ meta.statement.select.sql
--  ^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^^ meta.column-name.sql
    -- comment five
--  ^^^^^^^^^^^^^^^^ comment.line.double-dash.sql
--  ^^ punctuation.definition.comment.sql
    from table2
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^^^ meta.table-name.sql
    -- comment six
    where col2 = 'string'
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^ meta.column-name.sql
--             ^ keyword.operator.comparison.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^ meta.string.sql string.quoted.single.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    and col3 = 123
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^ keyword.operator.logical.sql
--      ^^^^ meta.column-name.sql
--           ^ keyword.operator.comparison.sql
--             ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    -- comment seven
    and col4 = '123'
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^ keyword.operator.logical.sql
--      ^^^^ meta.column-name.sql
--           ^ keyword.operator.comparison.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^ meta.string.sql string.quoted.single.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    -- comment eight
    and col5 = 123
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^ keyword.operator.logical.sql
--      ^^^^ meta.column-name.sql
--           ^ keyword.operator.comparison.sql
--             ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    -- seems to toggle the commenting when using
    -- certain keywords
    group by col6
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^ keyword.other.dml.sql
--           ^^^^ meta.column-name.sql
    -- comment nine with single quote: don't use the wrong columns
    order by col7
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^ keyword.other.dml.sql
--           ^^^^ meta.column-name.sql
)
-- <- meta.statement.select.sql punctuation.section.group.end.sql

-- ----------------------------------------------------------------------------
-- Starting with version 5.7.8, MySQL supports JSON columns.
-- This gives the advantage of storing and querying unstructured data.
-- Here's how you can query a JSON column in MySQL:
-- ----------------------------------------------------------------------------

-- Getting the params.name string value from events table
SELECT params->>'$.name',
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^^^^^^ meta.column-name.sql
--           ^^^ punctuation.accessor.arrow.mysql
--              ^^^^^^^^ meta.string.mysql
--              ^ punctuation.definition.string.begin.mysql
--               ^^^^^^ meta.json-accessor.mysql
--               ^^ punctuation.accessor.mysql
--                 ^^^^ variable.other.member.mysql
--                     ^ punctuation.definition.string.end.mysql
--                      ^ punctuation.separator.sequence.sql

-- This also shows the difference of using -> vs ->>
-- Using -> will cause strings to be enclosed in quotes
       browser->>'$.name', browser->'$.name',
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^^^^ meta.column-name.sql
--            ^^^ punctuation.accessor.arrow.mysql
--               ^^^^^^^^ meta.string.mysql
--               ^ punctuation.definition.string.begin.mysql
--                ^^^^^^ meta.json-accessor.mysql
--                ^^ punctuation.accessor.mysql
--                  ^^^^ variable.other.member.mysql
--                      ^ punctuation.definition.string.end.mysql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^^^^ meta.column-name.sql
--                                ^^ punctuation.accessor.arrow.mysql
--                                  ^^^^^^^^ meta.string.mysql
--                                  ^ punctuation.definition.string.begin.mysql
--                                   ^^^^^^ meta.json-accessor.mysql
--                                   ^^ punctuation.accessor.mysql
--                                     ^^^^ variable.other.member.mysql
--                                         ^ punctuation.definition.string.end.mysql
--                                          ^ punctuation.separator.sequence.sql

-- Give me the first index of a JSON array
       properties->>'$.my_array[0]',
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^^^^^^^ meta.column-name.sql
--               ^^^ punctuation.accessor.arrow.mysql
--                  ^^^^^^^^^^^^^^^ meta.string.mysql
--                  ^ punctuation.definition.string.begin.mysql
--                   ^^^^^^^^^^^^^ meta.json-accessor.mysql
--                   ^^ punctuation.accessor.mysql
--                     ^^^^^^^^ variable.other.member.mysql
--                             ^ punctuation.accessor.mysql
--                              ^ variable.other.member.mysql
--                               ^ punctuation.accessor.mysql
--                                ^ punctuation.definition.string.end.mysql
--                                 ^ punctuation.separator.sequence.sql

-- Going deeper to get the X resolution only
       properties->'$.resolution.x'
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^^^^^^^ meta.column-name.sql
--               ^^ punctuation.accessor.arrow.mysql
--                 ^^^^^^^^^^^^^^^^ meta.string.mysql
--                 ^ punctuation.definition.string.begin.mysql
--                  ^^^^^^^^^^^^^^ meta.json-accessor.mysql
--                  ^^ punctuation.accessor.mysql
--                    ^^^^^^^^^^ variable.other.member.mysql
--                              ^ punctuation.accessor.mysql
--                               ^ variable.other.member.mysql
--                                ^ punctuation.definition.string.end.mysql
FROM events
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
--   ^^^^^^ meta.table-name.sql
WHERE browser->>'$.name' = 'Chrome';
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                 ^ - meta.statement
-- ^^ keyword.other.dml.sql
--    ^^^^^^^ meta.column-name.sql
--           ^^^ punctuation.accessor.arrow.mysql
--              ^^^^^^^^ meta.string.mysql
--              ^ punctuation.definition.string.begin.mysql
--               ^^^^^^ meta.json-accessor.mysql
--               ^^ punctuation.accessor.mysql
--                 ^^^^ variable.other.member.mysql
--                     ^ punctuation.definition.string.end.mysql
--                       ^ keyword.operator.comparison.sql
--                         ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                         ^ punctuation.definition.string.begin.sql
--                                ^ punctuation.definition.string.end.sql
--                                 ^ punctuation.terminator.statement.sql

SET @ids = JSON_ARRAY(
-- <- meta.statement.set.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ variable.other.sql
--  ^ punctuation.definition.variable.sql
--       ^ keyword.operator.assignment.sql
--         ^^^^^^^^^^^ meta.function-call.sql
--         ^^^^^^^^^^ support.function.sql
--                   ^ meta.group.sql punctuation.section.arguments.begin.sql
        1234,
-- <- meta.statement.set.sql
-- ^^^^^^^^^^ meta.statement.set.sql
--      ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.separator.arguments.sql
        5678,
-- <- meta.statement.set.sql
-- ^^^^^^^^^^ meta.statement.set.sql
--      ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.separator.arguments.sql
        9012);
-- <- meta.statement.set.sql
-- ^^^^^^^^^^ meta.statement.set.sql
--           ^ - meta.statement
--      ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.section.arguments.end.sql
--           ^ punctuation.terminator.statement.sql

select *
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
from
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^ meta.statement.select.sql
-- ^ keyword.other.dml.sql
    JSON_TABLE(@ids, '$[*]' COLUMNS (
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^^^^^ meta.function-call.sql support.function.mysql
--            ^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^^^^ variable.other.sql
--             ^ punctuation.definition.variable.sql
--                 ^ punctuation.separator.arguments.sql
--                   ^^^^^^ meta.string.sql string.quoted.single.sql
--                   ^ punctuation.definition.string.begin.sql
--                        ^ punctuation.definition.string.end.sql
--                          ^^^^^^^^ keyword.context.block.mysql
--                                  ^ meta.group.table-columns.sql punctuation.section.group.begin.sql
                id int  PATH '$')
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql meta.group.sql meta.group.table-columns.sql
--              ^^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^ storage.type.sql
--                      ^^^^ keyword.context.resource.mysql
--                           ^^^ meta.string
--                           ^ punctuation.definition.string.begin
--                            ^ meta.json-accessor.mysql punctuation.accessor.mysql
--                             ^ punctuation.definition.string.end
--                              ^ punctuation.section.group.end.sql
     ) ids
-- <- meta.statement.select.sql
-- ^^^^^^^ meta.statement.select.sql
-- ^^^ meta.function-call.sql meta.group.sql
--   ^ punctuation.section.arguments.end.sql
--     ^^^ meta.column-name.sql
left join another_table.id = ids.id;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                 ^ - meta.statement
-- ^^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^^^^^^^^ meta.table-name.sql
--                     ^ punctuation.accessor.dot.sql
--                         ^ keyword.operator.comparison.sql
--                           ^^^^^^ meta.column-name.sql
--                              ^ punctuation.accessor.dot.sql
--                                 ^ punctuation.terminator.statement.sql

show table status where Name = 'another_table';
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                            ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^ keyword.other.ddl.mysql
--         ^^^^^^ constant.language.mysql
--                ^^^^^ keyword.other.dml.sql
--                      ^^^^ meta.column-name.sql
--                           ^ keyword.operator.comparison.sql
--                             ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                             ^ punctuation.definition.string.begin.sql
--                                           ^ punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql


-- ----------------------------------------------------------------------------
-- Diff Conflict Markers
-- https://mariadb.com/kb/en/string-literals
-- ----------------------------------------------------------------------------

SELECT
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml.sql
<<<<<<< HEAD
-- <- meta.statement.select.sql meta.block.conflict.begin.diff punctuation.section.block.begin.diff
-- ^^^^^^^^^ meta.statement.select.sql
-- ^^^^^^^^^ meta.block.conflict.begin.diff
-- ^^^^ punctuation.section.block.begin.diff
--      ^^^^ entity.name.section.diff
    *
-- <- meta.statement.select.sql
-- ^^ meta.statement.select.sql
--  ^ constant.other.wildcard.asterisk.sql
=======
-- <- meta.statement.select.sql meta.block.conflict.separator.diff punctuation.section.block.diff
-- ^^^^ meta.statement.select.sql
-- ^^^^ meta.block.conflict.separator.diff punctuation.section.block.diff
    column1, column2
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^ meta.column-name.sql
--         ^ punctuation.separator.sequence.sql
--           ^^^^^^^ meta.column-name.sql
>>>>>>> master
-- <- meta.statement.select.sql meta.block.conflict.end.diff punctuation.section.block.end.diff
-- ^^^^^^^^^^^ meta.statement.select.sql
-- ^^^^^^^^^^^ meta.block.conflict.end.diff
-- ^^^^ punctuation.section.block.end.diff
--      ^^^^^^ entity.name.section.diff


-- ============================================================================
-- Programmatic & Compound Statements
-- see: https://mariadb.com/docs/server/reference/sql-statements/programmatic-compound-statements
-- ============================================================================


-- ----------------------------------------------------------------------------
-- DECLARE CURSOR
--
-- https://dev.mysql.com/doc/refman/26.10/en/declare-cursor.html
--
-- DECLARE cursor_name CURSOR FOR select_statement
-- ----------------------------------------------------------------------------

    DECLARE cursor CURSOR FOR SELECT * FROM table;
-- <- meta.statement.select.sql
-- ^ meta.statement.select.sql - meta.statement.declare
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select
--                            ^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                               ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^ variable.other.sql
--                 ^^^^^^ storage.type.cursor.sql
--                        ^^^ keyword.other.sql
--                            ^^^^^^ keyword.other.dml.sql
--                                   ^ constant.other.wildcard.asterisk.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^^^^^ meta.table-name.sql
--                                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DECLARE CONDITION
--
-- https://mariadb.com/docs/server/reference/sql-statements/programmatic-compound-statements/declare-condition
--
-- DECLARE condition_name CONDITION FOR condition_value
--
-- condition_value:
--     SQLSTATE [VALUE] sqlstate_value
--   | mysql_error_code
-- ----------------------------------------------------------------------------

    DECLARE condition CONDITION
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^^ variable.other.sql
--                    ^^^^^^^^^ storage.type.condition.sql

    DECLARE condition CONDITION FOR 102044
-- <- meta.statement.declare.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^^ variable.other.sql
--                    ^^^^^^^^^ storage.type.condition.sql
--                              ^^^ keyword.other.sql
--                                  ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql

    DECLARE condition CONDITION FOR SQLSTATE "0005";
-- <- meta.statement.declare.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                 ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^^ variable.other.sql
--                    ^^^^^^^^^ storage.type.condition.sql
--                              ^^^ keyword.other.sql
--                                  ^^^^^^^^ storage.modifier.sql
--                                           ^^^^^^ meta.string.sql string.quoted.double.sql
--                                           ^ punctuation.definition.string.begin.sql
--                                                ^ punctuation.definition.string.end.sql
--                                                 ^ punctuation.terminator.statement.sql

    DECLARE condition CONDITION FOR SQLSTATE VALUE '0000';
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                       ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^^ variable.other.sql
--                    ^^^^^^^^^ storage.type.condition.sql
--                              ^^^ keyword.other.sql
--                                  ^^^^^^^^^^^^^^ storage.modifier.sql
--                                                 ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ punctuation.definition.string.begin.sql
--                                                      ^ punctuation.definition.string.end.sql
--                                                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DECLARE HANDLER
--
-- DECLARE handler_type HANDLER
--     FOR condition_value [, condition_value] ...
--     statement
--
-- handler_type:
--     CONTINUE
--   | EXIT
--   | UNDO
--
-- condition_value:
--     SQLSTATE [VALUE] sqlstate_value
--   | condition_name
--   | SQLWARNING
--   | NOT FOUND
--   | SQLEXCEPTION
--   | mariadb_error_code
-- ----------------------------------------------------------------------------

    DECLARE HANDLER;
--  ^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                 ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^ variable.other.sql
--                 ^ punctuation.terminator.statement.sql

    DECLARE CONTINUE HANDLER;
--  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                          ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^ entity.name.handler.sql
--                   ^^^^^^^ storage.type.handler.sql
--                          ^ punctuation.terminator.statement.sql

    DECLARE EXIT HANDLER;
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                      ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                      ^ punctuation.terminator.statement.sql

    DECLARE UNDO HANDLER;
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                      ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                      ^ punctuation.terminator.statement.sql

    DECLARE name HANDLER;
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                      ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ variable.other.sql
--               ^^^^^^^ storage.type.handler.sql
--                      ^ punctuation.terminator.statement.sql

    DECLARE EXIT HANDLER FOR SQLSTATE "0005";
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                          ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^ storage.modifier.sql
--                                    ^^^^^^ meta.string.sql string.quoted.double.sql
--                                    ^ punctuation.definition.string.begin.sql
--                                         ^ punctuation.definition.string.end.sql
--                                          ^ punctuation.terminator.statement.sql

    DECLARE EXIT HANDLER FOR SQLSTATE VALUE "0005";
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^^^^^^^ storage.modifier.sql
--                                          ^^^^^^ meta.string.sql string.quoted.double.sql
--                                          ^ punctuation.definition.string.begin.sql
--                                               ^ punctuation.definition.string.end.sql
--                                                ^ punctuation.terminator.statement.sql

    DECLARE EXIT HANDLER FOR condition, other_condition;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                     ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^^ variable.other.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^^^^^^^^^^^^^^^ variable.other.sql
--                                                     ^ punctuation.terminator.statement.sql

    DECLARE EXIT HANDLER FOR NOT FOUND;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                    ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^^ constant.language.condition.sql
--                                    ^ punctuation.terminator.statement.sql

    DECLARE UNDO HANDLER FOR SQLEXCEPTION;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                       ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^^^^^ constant.language.condition.sql
--                                       ^ punctuation.terminator.statement.sql

    DECLARE CONTINUE HANDLER FOR SQLWARNING SET done = TRUE;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.set
--                                          ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.set.sql
--                                                         ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^ entity.name.handler.sql
--                   ^^^^^^^ storage.type.handler.sql
--                           ^^^ keyword.other.sql
--                               ^^^^^^^^^^ constant.language.condition.sql
--                                          ^^^ keyword.other.dml.sql
--                                              ^^^^ variable.other.sql
--                                                   ^ keyword.operator.assignment.sql
--                                                     ^^^^ constant.language.boolean.true.sql
--                                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DECLARE Type
--
-- https://mariadb.com/docs/server/reference/sql-statements/programmatic-compound-statements/declare-type
--
-- DECLARE
--    TYPE type_name [IS] TABLE OF rec_type_name INDEX BY idx_type_name
-- ----------------------------------------------------------------------------

    DECLARE TYPE array_t IS TABLE OF VARCHAR2(64) INDEX BY PLS_INTEGER;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                                    ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--         ^ - keyword - storage
--          ^^^^ keyword.declaration.type.sql
--              ^ - entity - keyword - storage
--               ^^^^^^^ entity.name.type.sql
--                      ^ - entity - keyword - storage
--                       ^^ keyword.other.is.sql
--                         ^ - keyword - storage
--                          ^^^^^ storage.type.table.sql
--                               ^ - keyword - storage
--                                ^^ keyword.other.of.sql
--                                  ^ - keyword - storage
--                                   ^^^^^^^^ support.type.sql
--                                           ^^^^ meta.group.sql
--                                           ^ punctuation.section.group.begin.sql
--                                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.section.group.end.sql
--                                               ^ - keyword - storage
--                                                ^^^^^^^^ storage.modifier.table.sql
--                                                        ^ - keyword - storage
--                                                         ^^^^^^^^^^^ support.type.sql
--                                                                    ^ punctuation.terminator.statement.sql

    DECLARE TYPE array_t IS TABLE OF NUMBER INDEX BY VARCHAR2(20);
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                               ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ keyword.declaration.type.sql
--               ^^^^^^^ entity.name.type.sql
--                       ^^ keyword.other.is.sql
--                          ^^^^^ storage.type.table.sql
--                                ^^ keyword.other.of.sql
--                                   ^^^^^^ storage.type.sql
--                                          ^^^^^^^^ storage.modifier.table.sql
--                                                   ^^^^^^^^ support.type.sql
--                                                           ^^^^ meta.group.sql
--                                                           ^ punctuation.section.group.begin.sql
--                                                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                              ^ punctuation.section.group.end.sql
--                                                               ^ punctuation.terminator.statement.sql

    DECLARE TYPE person_t IS RECORD ( first VARCHAR(64), last VARCHAR(64) );
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                                         ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ keyword.declaration.type.sql
--               ^^^^^^^^ entity.name.type.sql
--                        ^^ keyword.other.is.sql
--                           ^^^^^^ storage.type.struct.sql
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                                  ^ punctuation.section.group.begin.sql
--                                    ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                          ^^^^^^^^^^^ storage.type.sql
--                                                 ^^^^ meta.parens.sql
--                                                 ^ punctuation.definition.parens.begin.sql
--                                                  ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^ punctuation.definition.parens.end.sql
--                                                     ^ punctuation.separator.sequence.sql
--                                                       ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                            ^^^^^^^^^^^ storage.type.sql
--                                                                   ^^^^ meta.parens.sql
--                                                                   ^ punctuation.definition.parens.begin.sql
--                                                                    ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                      ^ punctuation.definition.parens.end.sql
--                                                                        ^ punctuation.section.group.end.sql
--                                                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DECLARE Variable
--
-- https://mariadb.com/docs/server/reference/sql-statements/programmatic-compound-statements/declare-variable
-- https://dev.mysql.com/doc/refman/26.10/en/declare-local-variable.html
--
-- DECLARE var_name [, var_name] ... [[ROW] TYPE OF]] type [DEFAULT value]
-- ----------------------------------------------------------------------------

    DECLARE varchar VARCHAR(20) CHARSET UTF8 DEFAULT 'varchar';
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                            ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^ variable.other.sql
--                  ^^^^^^^^^^^ storage.type.sql
--                         ^^^^ meta.parens.sql
--                         ^ punctuation.definition.parens.begin.sql
--                          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.definition.parens.end.sql
--                              ^^^^^^^ storage.modifier.mysql
--                                      ^^^^ constant.language.mysql
--                                           ^^^^^^^ keyword.other.ddl.sql
--                                                   ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                   ^ punctuation.definition.string.begin.sql
--                                                           ^ punctuation.definition.string.end.sql
--                                                            ^ punctuation.terminator.statement.sql

    DECLARE var INT DEFAULT 0;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                           ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--              ^^^ storage.type.sql
--                  ^^^^^^^ keyword.other.ddl.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.terminator.statement.sql

    DECLARE foo, bar, baz INT DEFAULT 0;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                     ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--             ^ punctuation.separator.sequence.sql
--               ^^^ variable.other.sql
--                  ^ punctuation.separator.sequence.sql
--                    ^^^ variable.other.sql
--                        ^^^ storage.type.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.terminator.statement.sql

    DECLARE var TYPE OF table.column DEFAULT 0;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                            ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--              ^^^^^^^ keyword.other.sql
--                      ^^^^^^^^^^^^ meta.column-name.sql
--                           ^ punctuation.accessor.dot.sql
--                                   ^^^^^^^ keyword.other.ddl.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.terminator.statement.sql

    DECLARE var ROW TYPE OF `column` DEFAULT 0;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                            ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--              ^^^^^^^^^^^ keyword.other.sql
--                          ^^^^^^^^ meta.column-name.sql
--                          ^ punctuation.definition.identifier.begin.sql
--                                 ^ punctuation.definition.identifier.end.sql
--                                   ^^^^^^^ keyword.other.ddl.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.terminator.statement.sql

    DECLARE r ROW (c1 INT, c2 VARCHAR(10));
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                        ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^ variable.other.sql
--            ^^^ storage.type.sql
--                ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                ^ punctuation.section.group.begin.sql
--                 ^^ meta.column-name.sql variable.other.member.declaration.sql
--                    ^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^ meta.column-name.sql variable.other.member.declaration.sql
--                            ^^^^^^^^^^^ storage.type.sql
--                                   ^^^^ meta.parens.sql
--                                   ^ punctuation.definition.parens.begin.sql
--                                    ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.definition.parens.end.sql
--                                       ^ punctuation.section.group.end.sql
--                                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- IF
--
-- IF search_condition THEN statement_list
--     [ELSEIF search_condition THEN statement_list] ...
--     [ELSE statement_list]
-- END IF;
-- ----------------------------------------------------------------------------

    IF @var = TRUE THEN
--  ^^ keyword.control.conditional.sql
--     ^^^^ variable.other.sql
--          ^ keyword.operator.comparison.sql
--            ^^^^ constant.language.boolean.true.sql
--                 ^^^^ keyword.control.conditional.sql

    ELSEIF @var = FALSE THEN
--  ^^^^^^ keyword.control.conditional.sql
--         ^^^^ variable.other.sql
--              ^ keyword.operator.comparison.sql
--                ^^^^^ constant.language.boolean.false.sql
--                      ^^^^ keyword.control.conditional.sql

    ELSE
--  ^^^^ keyword.control.conditional.sql

    END IF
--  ^^^^^^ keyword.control.conditional.sql

-- ----------------------------------------------------------------------------
-- LOOP
--
-- [begin_label:] LOOP
--     statement_list
-- END LOOP [end_label]
-- ----------------------------------------------------------------------------

    LOOP
--  ^^^^ keyword.control.loop.sql

    END LOOP
--  ^^^^^^^^ keyword.control.loop.sql

-- ----------------------------------------------------------------------------
-- REPEAT LOOP
--
-- [begin_label:] REPEAT
--     statement_list
-- UNTIL search_condition
-- END REPEAT [end_label]
-- ----------------------------------------------------------------------------

    REPEAT
--  ^^^^^^ keyword.control.loop.sql

    END REPEAT
--  ^^^^^^^^^^ keyword.control.loop.sql

-- ----------------------------------------------------------------------------
-- WHILE
--
-- [begin_label:] WHILE search_condition DO
--     statement_list
-- END WHILE [end_label]
-- ----------------------------------------------------------------------------

    WHILE TRUE
--  ^^^^^ keyword.control.loop.sql
--        ^^^^ constant.language.boolean.true.sql

    END WHILE
--  ^^^^^^^^^ keyword.control.loop.sql

    CONTINUE
--  ^^^^^^^^ keyword.control.flow.continue.sql

    EXIT
--  ^^^^ keyword.control.flow.exit.sql

    RETURN
--  ^^^^^^ keyword.control.flow.return.sql

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

SELECT IF(a, 1, 2), REPEAT('x', 3) FROM t;
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                       ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^ support.function.sql
--       ^ punctuation.section.arguments.begin.sql
--        ^ meta.column-name.sql
--         ^ punctuation.separator.arguments.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.separator.arguments.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.section.arguments.end.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.separator.arguments.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                       ^ punctuation.terminator.statement.sql

INSERT INTO t SELECT * FROM u ON DUPLICATE KEY UPDATE a = 1;
-- <- meta.statement.insert.sql keyword.other.dml.sql - meta.statement.select
-- ^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.select
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                         ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.dml.sql
--                   ^ constant.other.wildcard.asterisk.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.table-name.sql
--                            ^^^ keyword.other.dml.sql
--                               ^^^^^^^^^^ keyword.other.dml.sql
--                                         ^^^ keyword.other.dml.sql
--                                             ^^^^^^ keyword.other.dml.sql
--                                                    ^ meta.column-name.sql
--                                                      ^ keyword.operator.assignment.sql
--                                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^ punctuation.terminator.statement.sql

SELECT 1
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
-- ^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
-- ^^^ keyword.other.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
SHOW TABLES;
-- <- meta.statement.show.sql keyword.other.dml.sql - meta.statement.select
-- ^^^^^^^^ meta.statement.show.sql - meta.statement.select
--         ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^ meta.column-name.sql
--         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- Nested SELECT statements
-- ----------------------------------------------------------------------------

SELECT * FROM t WHERE a = ANY (SELECT a FROM u LIMIT 1) LIMIT 1;
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                             ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                    ^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                             ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^^^^^ keyword.other.dml.sql
--                                    ^ meta.column-name.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                             ^^^^^ keyword.other.dml.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                      ^^^^^ keyword.other.dml.sql
--                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^ punctuation.terminator.statement.sql

SELECT IF((SELECT 1), 1, 2);
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
-- ^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--         ^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                 ^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                         ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^ support.function.sql
--       ^ punctuation.section.arguments.begin.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.section.group.end.sql
--                  ^ punctuation.separator.arguments.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.arguments.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.section.arguments.end.sql
--                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE statements
-- ----------------------------------------------------------------------------

CREATE TABLE t (a INT AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                                                    ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^^^^^^^^ storage.modifier.sql
--                                   ^^^^^^^ storage.modifier.sql
--                                           ^^^ storage.modifier.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                  ^^^^^^^ storage.type.sql
--                                                         ^ storage.type.sql punctuation.definition.parens.begin.sql
--                                                          ^^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                            ^ storage.type.sql punctuation.definition.parens.end.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                               ^^^^^^ variable.parameter.sql
--                                                                     ^ keyword.operator.assignment.sql
--                                                                      ^^^^^^ meta.table.sql
--                                                                             ^^^^^^^ variable.parameter.sql
--                                                                                     ^^^^^^^ variable.parameter.sql
--                                                                                            ^ keyword.operator.assignment.sql
--                                                                                             ^^^^^^^ meta.table.sql
--                                                                                                    ^ punctuation.terminator.statement.sql

CREATE TABLE t2 SELECT * FROM t;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--              ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                             ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^^^^^^ keyword.other.dml.sql
--                     ^ constant.other.wildcard.asterisk.sql
--                       ^^^^ keyword.other.dml.sql
--                            ^ meta.table-name.sql
--                             ^ punctuation.terminator.statement.sql

CREATE TABLE t3 AS SELECT * FROM t;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--                 ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                                ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^ keyword.other.dml.sql
--                        ^ constant.other.wildcard.asterisk.sql
--                          ^^^^ keyword.other.dml.sql
--                               ^ meta.table-name.sql
--                                ^ punctuation.terminator.statement.sql

CREATE OR REPLACE VIEW v AS SELECT a FROM t WITH LOCAL CHECK OPTION;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--                          ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql - meta.clause.with
--                                          ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql - meta.statement.select
--                                                                 ^ - meta.statement - meta.clause.with
-- ^^^ keyword.other.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.ddl.sql
--                ^^^^ keyword.other.ddl.sql
--                     ^ entity.name.struct.other.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^^^^^^ keyword.other.dml.sql
--                                 ^ meta.column-name.sql
--                                   ^^^^ keyword.other.dml.sql
--                                        ^ meta.table-name.sql
--                                          ^^^^ keyword.other.sql
--                                               ^^^^^ storage.modifier.sql
--                                                     ^^^^^ storage.modifier.sql
--                                                           ^^^^^^ storage.modifier.sql
--                                                                 ^ punctuation.terminator.statement.sql

CREATE PROCEDURE p (IN x INT)
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^ storage.modifier.sql
--                     ^ variable.parameter.sql
--                       ^^^ storage.type.sql
--                          ^ punctuation.section.group.end.sql
BEGIN
-- ^^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^ meta.statement.create.sql
-- ^^ keyword.control.flow.begin.sql
    DECLARE y INT;
-- <- meta.statement.create.sql
-- ^ meta.statement.create.sql - meta.statement.declare
--  ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.declare.sql
--               ^ meta.statement.create.sql - meta.statement.declare
--  ^^^^^^^ keyword.declaration.sql
--          ^ variable.other.sql
--            ^^^ storage.type.sql
--               ^ punctuation.terminator.statement.sql
    SET y = x;
-- <- meta.statement.create.sql
-- ^ meta.statement.create.sql - meta.statement.set
--  ^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--           ^ meta.statement.create.sql - meta.statement.set
--  ^^^ keyword.other.dml.sql
--      ^ variable.other.sql
--        ^ keyword.operator.assignment.sql
--          ^ meta.column-name.sql
--           ^ punctuation.terminator.statement.sql
    IF y > 0 THEN
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^ keyword.control.conditional.sql
--     ^ meta.column-name.sql
--       ^ keyword.operator.comparison.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--           ^^^^ keyword.control.conditional.sql
        SELECT y;
-- <- meta.statement.create.sql
-- ^^^^^ meta.statement.create.sql - meta.statement.select
--      ^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--              ^ meta.statement.create.sql - meta.statement.select
--      ^^^^^^ keyword.other.dml.sql
--             ^ meta.column-name.sql
--              ^ punctuation.terminator.statement.sql
    END IF;
-- <- meta.statement.create.sql
-- ^^^^^^^^ meta.statement.create.sql
--  ^^^ keyword.control.conditional.sql
--      ^^ keyword.control.conditional.sql
--        ^ punctuation.terminator.statement.sql
END;
-- ^ - meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end.sql
-- ^ - meta.statement
-- ^ punctuation.terminator.statement.sql

CREATE FUNCTION f (x INT) RETURNS INT DETERMINISTIC RETURN x + 1;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                              ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql
--                   ^^^ storage.type.sql
--                      ^ punctuation.section.group.end.sql
--                        ^^^^^^^ keyword.other.ddl.sql
--                                ^^^ storage.type.sql
--                                    ^^^^^^^^^^^^^ storage.modifier.sql
--                                                  ^^^^^^ keyword.control.flow.return.sql
--                                                         ^ meta.column-name.sql
--                                                           ^ keyword.operator.arithmetic.sql
--                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                              ^ punctuation.terminator.statement.sql

CREATE EVENT e ON SCHEDULE EVERY 1 HOUR DO DELETE FROM t;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.delete
--                                         ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.delete.sql
--                                                      ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.event.sql
--             ^^ keyword.other.ddl.sql
--                ^^^^^^^^ keyword.other.ddl.sql
--                         ^^^^^ keyword.other.ddl.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^^^^ keyword.other.unit.sql
--                                      ^^ keyword.other.ddl.sql
--                                         ^^^^^^ keyword.other.dml.sql
--                                                ^^^^ keyword.other.dml.sql
--                                                     ^ meta.table-name.sql
--                                                      ^ punctuation.terminator.statement.sql

CREATE INDEX i ON t (a) USING BTREE;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                 ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.index.sql
--             ^^ keyword.other.sql
--                ^ meta.table-name.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^ meta.column-name.sql
--                    ^ punctuation.section.group.end.sql
--                      ^^^^^ keyword.other.ddl.sql
--                            ^^^^^ constant.language.sql
--                                 ^ punctuation.terminator.statement.sql

CREATE DATABASE IF NOT EXISTS d CHARACTER SET utf8mb4;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                   ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^ keyword.control.conditional.if.sql
--                 ^^^ keyword.operator.logical.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^ entity.name.struct.database.sql
--                              ^^^^^^^^^ variable.parameter.database.sql
--                                        ^^^ variable.parameter.database.sql
--                                            ^^^^^^^ string.unquoted.mysql
--                                                   ^ punctuation.terminator.statement.sql

CREATE USER 'u'@'%' IDENTIFIED BY 'p';
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                   ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.user.sql punctuation.definition.identifier.begin.sql
--           ^ entity.name.user.sql
--            ^ entity.name.user.sql punctuation.definition.identifier.end.sql
--             ^ entity.name.user.sql punctuation.accessor.at.sql
--              ^ entity.name.user.sql punctuation.definition.identifier.begin.sql
--               ^ entity.name.user.sql constant.other.wildcard.percent.sql
--                ^ entity.name.user.sql punctuation.definition.identifier.end.sql
--                  ^^^^^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.ddl.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^ meta.string.sql string.quoted.single.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^ punctuation.terminator.statement.sql

CREATE TRIGGER tr BEFORE INSERT ON t FOR EACH ROW SET NEW.a = 1;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.set
--                                                ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                                                             ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^ keyword.other.ddl.sql
--                              ^^ keyword.other.sql
--                                 ^ meta.table-name.sql
--                                   ^^^ keyword.other.ddl.sql
--                                       ^^^^ storage.modifier.sql
--                                            ^^^ storage.modifier.sql
--                                                ^^^ keyword.other.dml.sql
--                                                    ^^^ variable.language.transition.sql
--                                                       ^ punctuation.accessor.dot.sql - meta.column-name
--                                                        ^ meta.column-name.sql
--                                                          ^ keyword.operator.assignment.sql
--                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- Inherited ANSI SQL features
-- ----------------------------------------------------------------------------

SELECT * FROM t WHERE MATCH (a, b) AGAINST ('x' IN BOOLEAN MODE);
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                              ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^ support.function.sql
--                          ^ punctuation.section.arguments.begin.sql
--                           ^ meta.column-name.sql
--                            ^ punctuation.separator.arguments.sql
--                              ^ meta.column-name.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^^^^^^^ support.function.sql
--                                         ^ punctuation.section.arguments.begin.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                           ^ meta.string.sql string.quoted.single.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                              ^^ keyword.other.mysql
--                                                 ^^^^^^^^^^^^ storage.modifier.mysql
--                                                             ^ punctuation.section.arguments.end.sql
--                                                              ^ punctuation.terminator.statement.sql

SELECT MATCH (a) AGAINST ('x' IN NATURAL LANGUAGE MODE WITH QUERY EXPANSION), MATCH (a) AGAINST ('y' WITH QUERY EXPANSION) FROM t;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.clause.with
--              ^ meta.statement.select.sql - meta.function-call
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.clause.with
--                                                     ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.clause.with.sql
--                                                                         ^ meta.statement.select.sql meta.function-call.sql - meta.clause.with
--                                                                          ^^ meta.statement.select.sql - meta.function-call
--                                                                            ^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.clause.with
--                                                                                     ^ meta.statement.select.sql - meta.function-call
--                                                                                      ^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql - meta.clause.with
--                                                                                                   ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.clause.with.sql
--                                                                                                                       ^ meta.statement.select.sql meta.function-call.sql - meta.clause.with
--                                                                                                                        ^^^^^^^ meta.statement.select.sql - meta.function-call
--                                                                                                                               ^ - meta.statement
--     ^^^^^ support.function.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ meta.column-name.sql
--             ^ punctuation.section.arguments.end.sql
--               ^^^^^^^ support.function.sql
--                       ^ punctuation.section.arguments.begin.sql
--                        ^^^ meta.string.sql string.quoted.single.sql
--                            ^^ keyword.other.mysql
--                               ^^^^^^^^^^^^^^^^^^^^^ storage.modifier.mysql
--                                                     ^^^^ keyword.other.mysql
--                                                          ^^^^^^^^^^^^^^^ storage.modifier.mysql
--                                                                         ^ punctuation.section.arguments.end.sql
--                                                                          ^ punctuation.separator.sequence.sql
--                                                                            ^^^^^ support.function.sql
--                                                                                  ^ punctuation.section.arguments.begin.sql
--                                                                                   ^ meta.column-name.sql
--                                                                                    ^ punctuation.section.arguments.end.sql
--                                                                                      ^^^^^^^ support.function.sql
--                                                                                              ^ punctuation.section.arguments.begin.sql
--                                                                                               ^^^ meta.string.sql string.quoted.single.sql
--                                                                                                   ^^^^ keyword.other.mysql
--                                                                                                        ^^^^^^^^^^^^^^^ storage.modifier.mysql
--                                                                                                                       ^ punctuation.section.arguments.end.sql
--                                                                                                                         ^^^^ keyword.other.dml.sql
--                                                                                                                              ^ meta.table-name.sql
--                                                                                                                               ^ punctuation.terminator.statement.sql

ALTER TABLE t ADD UNIQUE (a);
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                          ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.column-name.sql
--                         ^ punctuation.section.group.end.sql
--                          ^ punctuation.terminator.statement.sql

SELECT a FROM t GROUP BY a WITH ROLLUP;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                    ^ - meta.statement - meta.clause.with
-- ^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^^^^^^ keyword.other.dml.sql
--                                    ^ punctuation.terminator.statement.sql

ALTER TABLE t MODIFY COLUMN a INT UNSIGNED NOT NULL COMMENT 'x' AFTER b, ADD SYSTEM VERSIONING;
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                                                                            ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.ddl.sql
--                   ^^^^^^ keyword.other.ddl.sql
--                          ^ meta.column-name.sql variable.other.member.declaration.sql
--                            ^^^ storage.type.sql
--                                ^^^^^^^^ storage.modifier.sql
--                                         ^^^ keyword.operator.logical.sql
--                                             ^^^^ constant.language.null.sql
--                                                  ^^^^^^^ variable.parameter.sql
--                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                           ^ meta.string.sql string.quoted.single.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                              ^^^^^ keyword.other.position.sql
--                                                                    ^ meta.column-name.sql
--                                                                     ^ punctuation.separator.sequence.sql
--                                                                       ^^^ keyword.other.ddl.sql
--                                                                           ^^^^^^ constant.language.sql
--                                                                                  ^^^^^^^^^^ constant.language.sql
--                                                                                            ^ punctuation.terminator.statement.sql

ALTER TABLE t DROP SYSTEM VERSIONING;
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                  ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^ constant.language.sql
--                        ^^^^^^^^^^ constant.language.sql
--                                  ^ punctuation.terminator.statement.sql

GRANT SELECT ON db.* TO u@localhost WITH MAX_QUERIES_PER_HOUR 10 GRANT OPTION;
-- <- meta.statement.grant.sql keyword.other.authorization.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.clause.with
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                                                           ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^ keyword.context.sql
--              ^^ meta.other-name.sql
--                ^ meta.other-name.sql punctuation.accessor.dot.sql
--                 ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                   ^^ keyword.context.sql
--                      ^ meta.username.sql
--                       ^ meta.username.sql punctuation.accessor.at.sql
--                        ^^^^^^^^^ meta.username.sql
--                                  ^^^^ keyword.other.ddl.sql
--                                       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                                                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                               ^^^^^ constant.language.sql
--                                                                     ^^^^^^ constant.language.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- MySQL 26.10 features
-- ----------------------------------------------------------------------------

CREATE TABLE emb (id INT, v VECTOR(3), w VECTOR);
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--               ^ punctuation.section.group.begin.sql
--                ^^ meta.column-name.sql variable.other.member.declaration.sql
--                   ^^^ storage.type.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^ meta.column-name.sql variable.other.member.declaration.sql
--                          ^^^^^^ storage.type.sql
--                                ^ storage.type.sql punctuation.definition.parens.begin.sql
--                                 ^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ storage.type.sql punctuation.definition.parens.end.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                                       ^^^^^^ storage.type.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

SELECT STRING_TO_VECTOR('[1, 2, 3]'), VECTOR_DIM(v), DISTANCE(v, w, 'COSINE'), VERSION_WITH_UPDATE() FROM emb;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                           ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^^^^^^^^^^^^^^^ support.function.sql
--                     ^ punctuation.section.arguments.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^ meta.string.sql string.quoted.single.sql
--                        ^^ meta.string.sql string.quoted.single.sql
--                           ^^ meta.string.sql string.quoted.single.sql
--                              ^^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^ punctuation.section.arguments.end.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^^^^^^^ support.function.sql
--                                              ^ punctuation.section.arguments.begin.sql
--                                               ^ meta.column-name.sql
--                                                ^ punctuation.section.arguments.end.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^^^^^^^^ support.function.sql
--                                                           ^ punctuation.section.arguments.begin.sql
--                                                            ^ meta.column-name.sql
--                                                             ^ punctuation.separator.arguments.sql
--                                                               ^ meta.column-name.sql
--                                                                ^ punctuation.separator.arguments.sql
--                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                   ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                          ^ punctuation.section.arguments.end.sql
--                                                                           ^ punctuation.separator.sequence.sql
--                                                                             ^^^^^^^^^^^^^^^^^^^ support.function.sql
--                                                                                                ^ punctuation.section.arguments.begin.sql
--                                                                                                 ^ punctuation.section.arguments.end.sql
--                                                                                                   ^^^^ keyword.other.dml.sql
--                                                                                                        ^^^ meta.table-name.sql
--                                                                                                           ^ punctuation.terminator.statement.sql

CREATE LIBRARY IF NOT EXISTS jslib.lib1 LANGUAGE JAVASCRIPT COMMENT "lib" AS $$ export function f(n) { return n } $$;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                                                                  ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^^^^^ entity.name.struct.other.sql
--                                ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                                 ^^^^ entity.name.struct.other.sql
--                                      ^^^^^^^^ storage.modifier.sql
--                                               ^^^^^^^^^^ constant.other.language.sql
--                                                          ^^^^^^^ variable.parameter.sql
--                                                                  ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.begin.sql
--                                                                   ^^^ meta.string.sql string.quoted.double.sql
--                                                                      ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.end.sql
--                                                                        ^^ keyword.operator.assignment.as.sql
--                                                                           ^^ punctuation.section.block.begin.mysql
--                                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.mysql source.js.embedded.sql
--                                                                                                                ^^ punctuation.section.block.end.mysql
--                                                                                                                  ^ punctuation.terminator.statement.sql

CREATE LIBRARY wasmlib.lib1 LANGUAGE WASM AS $$AGFzbQEAAAAB$$;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                           ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ entity.name.struct.other.sql
--                    ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                     ^^^^ entity.name.struct.other.sql
--                          ^^^^^^^^ storage.modifier.sql
--                                   ^^^^ constant.other.language.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^^ meta.string.mysql string.quoted.dollar.mysql punctuation.definition.string.begin.mysql
--                                             ^^^^^^^^^^^^ meta.string.mysql string.quoted.dollar.mysql
--                                                         ^^ meta.string.mysql string.quoted.dollar.mysql punctuation.definition.string.end.mysql
--                                                           ^ punctuation.terminator.statement.sql

ALTER LIBRARY jslib.lib1 COMMENT "x";
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                  ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^^^^^ keyword.other.ddl.sql
--            ^^^^^ meta.other-name.sql
--                 ^ meta.other-name.sql punctuation.accessor.dot.sql
--                  ^^^^ meta.other-name.sql
--                       ^^^^^^^ variable.parameter.sql
--                               ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.begin.sql
--                                ^ meta.string.sql string.quoted.double.sql
--                                 ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql

DROP LIBRARY IF EXISTS jslib.lib1;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                               ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ keyword.operator.logical.sql
--                     ^^^^^ meta.other-name.sql
--                          ^ meta.other-name.sql punctuation.accessor.dot.sql
--                           ^^^^ meta.other-name.sql
--                               ^ punctuation.terminator.statement.sql

CREATE FUNCTION foo(n INTEGER) RETURNS INTEGER NO SQL LANGUAGE JAVASCRIPT
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ variable.parameter.sql
--                    ^^^^^^^ storage.type.sql
--                           ^ punctuation.section.group.end.sql
--                             ^^^^^^^ keyword.other.ddl.sql
--                                     ^^^^^^^ storage.type.sql
--                                             ^^ storage.modifier.sql
--                                                ^^^ storage.modifier.sql
--                                                    ^^^^^^^^ storage.modifier.sql
--                                                             ^^^^^^^^^^ constant.other.language.sql
USING (jslib.lib1 AS mylib, jslib.lib2 yourlib, lib3) AS $$ return mylib.f(n) $$;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                              ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^ punctuation.section.group.begin.sql
--     ^^^^^ meta.other-name.sql
--          ^ meta.other-name.sql punctuation.accessor.dot.sql
--           ^^^^ meta.other-name.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^^^ meta.alias.library.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^^^^ meta.other-name.sql
--                               ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                ^^^^ meta.other-name.sql
--                                     ^^^^^^^ meta.alias.library.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^^ meta.other-name.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                    ^^ keyword.operator.assignment.as.sql
--                                                       ^^ punctuation.section.block.begin.mysql
--                                                          ^^^^^^^^^^^^^^^^^ meta.block.mysql source.js.embedded.sql
--                                                                            ^^ punctuation.section.block.end.mysql
--                                                                              ^ punctuation.terminator.statement.sql

CREATE PROCEDURE bar(IN n INT) LANGUAGE JAVASCRIPT AS $js$ console.log(n) $js$;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                            ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ entity.name.function.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^^ storage.modifier.sql
--                      ^ variable.parameter.sql
--                        ^^^ storage.type.sql
--                           ^ punctuation.section.group.end.sql
--                             ^^^^^^^^ storage.modifier.sql
--                                      ^^^^^^^^^^ constant.other.language.sql
--                                                 ^^ keyword.operator.assignment.as.sql
--                                                    ^^^^ punctuation.section.block.begin.mysql
--                                                         ^^^^^^^^^^^^^^ meta.block.mysql source.js.embedded.sql
--                                                                        ^^^^ punctuation.section.block.end.mysql
--                                                                            ^ punctuation.terminator.statement.sql

CREATE MASKING POLICY IF NOT EXISTS mask_pw(pass_column)
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^ keyword.other.ddl.sql
--                    ^^ keyword.control.conditional.if.sql
--                       ^^^ keyword.operator.logical.sql
--                           ^^^^^^ keyword.operator.logical.sql
--                                  ^^^^^^^ entity.name.struct.other.sql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^^^^^^^^^^^ variable.parameter.sql
--                                                     ^ punctuation.section.group.end.sql
CASE WHEN CURRENT_ROLE_IN('admin') THEN pass_column ELSE sha2(pass_column, 256) END;
-- <- meta.statement.create.sql meta.statement.conditional.case.sql keyword.control.conditional.case.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.conditional.case.sql
--                                                                                 ^ - meta.statement
-- ^ keyword.control.conditional.case.sql
--   ^^^^ keyword.control.conditional.when.sql
--        ^^^^^^^^^^^^^^^ support.function.sql
--                       ^ punctuation.section.arguments.begin.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                         ^^^^^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^^^^ keyword.control.conditional.then.sql
--                                      ^^^^^^^^^^^ meta.column-name.sql
--                                                  ^^^^ keyword.control.conditional.else.sql
--                                                       ^^^^ support.function.sql
--                                                           ^ punctuation.section.arguments.begin.sql
--                                                            ^^^^^^^^^^^ meta.column-name.sql
--                                                                       ^ punctuation.separator.arguments.sql
--                                                                         ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                            ^ punctuation.section.arguments.end.sql
--                                                                              ^^^ keyword.control.conditional.end.sql
--                                                                                 ^ punctuation.terminator.statement.sql

DROP MASKING POLICY IF EXISTS mask_pw;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                                   ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^^^^^^^ meta.other-name.sql
--                                   ^ punctuation.terminator.statement.sql

CREATE OR REPLACE ALGORITHM = MERGE SQL SECURITY INVOKER JSON RELATIONAL DUALITY VIEW IF NOT EXISTS db.cv AS
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^^ keyword.other.mysql
--                          ^ keyword.operator.assignment.sql
--                            ^^^^^ constant.language.sql
--                                  ^^^ storage.modifier.sql
--                                      ^^^^^^^^ storage.modifier.sql
--                                               ^^^^^^^ constant.language.user.sql
--                                                       ^^^^ keyword.other.ddl.sql
--                                                            ^^^^^^^^^^ keyword.other.ddl.sql
--                                                                       ^^^^^^^ keyword.other.ddl.sql
--                                                                               ^^^^ keyword.other.ddl.sql
--                                                                                    ^^ keyword.control.conditional.if.sql
--                                                                                       ^^^ keyword.operator.logical.sql
--                                                                                           ^^^^^^ keyword.operator.logical.sql
--                                                                                                  ^^ entity.name.struct.other.sql
--                                                                                                    ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                                                                                                     ^^ entity.name.struct.other.sql
--                                                                                                        ^^ keyword.operator.assignment.as.sql
SELECT JSON_DUALITY_OBJECT( WITH (INSERT, NO UPDATE) '_id': c.id, 'name': c.name WITH (NO CHECK),
-- <- meta.statement.create.sql meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql - meta.clause.with
--                          ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql meta.clause.with.sql
--                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql - meta.clause.with
--                                                                               ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql meta.clause.with.sql
--                                                                                              ^ meta.statement.create.sql meta.statement.select.sql - meta.clause.with
-- ^^^ keyword.other.dml.sql
--     ^^^^^^^^^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                          ^^^^ keyword.other.json.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^^^^^^ storage.modifier.mysql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^ storage.modifier.mysql
--                                           ^^^^^^ storage.modifier.mysql
--                                                 ^ punctuation.section.group.end.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^^^ meta.string.sql string.quoted.single.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^ punctuation.separator.key-value.sql
--                                                          ^ meta.column-name.sql
--                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                            ^^ meta.column-name.sql
--                                                              ^ punctuation.separator.arguments.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                 ^^^^ meta.string.sql string.quoted.single.sql
--                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                      ^ punctuation.separator.key-value.sql
--                                                                        ^ meta.column-name.sql
--                                                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                          ^^^^ meta.column-name.sql
--                                                                               ^^^^ keyword.other.json.sql
--                                                                                    ^ punctuation.section.group.begin.sql
--                                                                                     ^^ storage.modifier.mysql
--                                                                                        ^^^^^ storage.modifier.mysql
--                                                                                             ^ punctuation.section.group.end.sql
--                                                                                              ^ punctuation.separator.arguments.sql
  'orders': (SELECT JSON_ARRAYAGG(JSON_DUALITY_OBJECT('id': o.id) ABSENT ON NULL) FROM orders o WHERE o.cid = c.id) )
-- <- meta.statement.create.sql meta.statement.select.sql
-- ^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql meta.statement.select.sql
--                                                                                                                ^^^ meta.statement.create.sql meta.statement.select.sql
-- ^^^^^^ meta.string.sql string.quoted.single.sql
--       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--        ^ punctuation.separator.key-value.sql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^^^^ support.function.sql
--                               ^ punctuation.section.arguments.begin.sql
--                                ^^^^^^^^^^^^^^^^^^^ support.function.sql
--                                                   ^ punctuation.section.arguments.begin.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                     ^^ meta.string.sql string.quoted.single.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^ punctuation.separator.key-value.sql
--                                                          ^ meta.column-name.sql
--                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                            ^^ meta.column-name.sql
--                                                              ^ punctuation.section.arguments.end.sql
--                                                                ^^^^^^ keyword.other.json.sql
--                                                                       ^^ keyword.other.json.sql
--                                                                          ^^^^ constant.language.null.sql
--                                                                              ^ punctuation.section.arguments.end.sql
--                                                                                ^^^^ keyword.other.dml.sql
--                                                                                     ^^^^^^ meta.table-name.sql
--                                                                                            ^ meta.alias.table.sql
--                                                                                              ^^^^^ keyword.other.dml.sql
--                                                                                                    ^ meta.column-name.sql
--                                                                                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                      ^^^ meta.column-name.sql
--                                                                                                          ^ keyword.operator.comparison.sql
--                                                                                                            ^ meta.column-name.sql
--                                                                                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                              ^^ meta.column-name.sql
--                                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                                  ^ punctuation.section.arguments.end.sql
FROM customers AS c;
-- <- meta.statement.create.sql meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                 ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
--             ^^ keyword.operator.assignment.as.sql
--                ^ meta.alias.table.sql
--                 ^ punctuation.terminator.statement.sql

ALTER JSON DUALITY VIEW cv AS SELECT JSON_DUALITY_OBJECT('_id': id) FROM customers;
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.statement.select
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.statement.select.sql
--                                                                                ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^^ keyword.other.ddl.sql
--                 ^^^^ keyword.other.ddl.sql
--                      ^^ meta.other-name.sql
--                         ^^ keyword.operator.assignment.as.sql
--                            ^^^^^^ keyword.other.dml.sql
--                                   ^^^^^^^^^^^^^^^^^^^ support.function.sql
--                                                      ^ punctuation.section.arguments.begin.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                        ^^^ meta.string.sql string.quoted.single.sql
--                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                            ^ punctuation.separator.key-value.sql
--                                                              ^^ meta.column-name.sql
--                                                                ^ punctuation.section.arguments.end.sql
--                                                                  ^^^^ keyword.other.dml.sql
--                                                                       ^^^^^^^^^ meta.table-name.sql
--                                                                                ^ punctuation.terminator.statement.sql

CREATE DEFINER = CURRENT_USER TRIGGER trg BEFORE INSERT ON t FOR EACH ROW SET NEW.a = 1;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.set
--                                                                        ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                                                                                     ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^^^^^^^^ support.function.user.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^^^ entity.name.struct.other.sql
--                                        ^^^^^^ keyword.other.ddl.sql
--                                               ^^^^^^ keyword.other.ddl.sql
--                                                      ^^ keyword.other.sql
--                                                         ^ meta.table-name.sql
--                                                           ^^^ keyword.other.ddl.sql
--                                                               ^^^^ storage.modifier.sql
--                                                                    ^^^ storage.modifier.sql
--                                                                        ^^^ keyword.other.dml.sql
--                                                                            ^^^ variable.language.transition.sql
--                                                                               ^ punctuation.accessor.dot.sql
--                                                                                ^ meta.column-name.sql
--                                                                                  ^ keyword.operator.assignment.sql
--                                                                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                     ^ punctuation.terminator.statement.sql

CREATE DEFINER = admin@localhost SQL SECURITY DEFINER VIEW v AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--                                                              ^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                                                                      ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^ meta.username.sql
--                    ^ meta.username.sql punctuation.accessor.at.sql
--                     ^^^^^^^^^ meta.username.sql
--                               ^^^ storage.modifier.sql
--                                   ^^^^^^^^ storage.modifier.sql
--                                            ^^^^^^^ constant.language.user.sql
--                                                    ^^^^ keyword.other.ddl.sql
--                                                         ^ entity.name.struct.other.sql
--                                                           ^^ keyword.operator.assignment.as.sql
--                                                              ^^^^^^ keyword.other.dml.sql
--                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                      ^ punctuation.terminator.statement.sql

CREATE DEFINER = CURRENT_USER PROCEDURE p() SQL SECURITY INVOKER SELECT 1;
-- <- meta.statement.create.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--                                                               ^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                                                                       ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^^^^^^^^ support.function.user.sql
--                            ^^^^^^^^^ keyword.other.ddl.sql
--                                      ^ entity.name.function.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^^ storage.modifier.sql
--                                              ^^^^^^^^ storage.modifier.sql
--                                                       ^^^^^^^ constant.language.user.sql
--                                                               ^^^^^^ keyword.other.dml.sql
--                                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                       ^ punctuation.terminator.statement.sql

ALTER ALGORITHM = TEMPTABLE DEFINER = CURRENT_USER SQL SECURITY INVOKER VIEW v AS SELECT a FROM t;
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.statement.select
--                                                                                ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.statement.select.sql
--                                                                                               ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^^^^^^^ keyword.other.mysql
--              ^ keyword.operator.assignment.sql
--                ^^^^^^^^^ constant.language.sql
--                          ^^^^^^^ variable.parameter.definer.sql
--                                  ^ keyword.operator.assignment.sql
--                                    ^^^^^^^^^^^^ support.function.user.sql
--                                                 ^^^ storage.modifier.sql
--                                                     ^^^^^^^^ storage.modifier.sql
--                                                              ^^^^^^^ constant.language.user.sql
--                                                                      ^^^^ keyword.other.ddl.sql
--                                                                           ^ meta.other-name.sql
--                                                                             ^^ keyword.operator.assignment.as.sql
--                                                                                ^^^^^^ keyword.other.dml.sql
--                                                                                       ^ meta.column-name.sql
--                                                                                         ^^^^ keyword.other.dml.sql
--                                                                                              ^ meta.table-name.sql
--                                                                                               ^ punctuation.terminator.statement.sql

ALTER SQL SECURITY DEFINER JSON DUALITY VIEW cv AS SELECT JSON_DUALITY_OBJECT('_id': id) FROM t;
-- <- meta.statement.alter.sql keyword.other.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.statement.select
--                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.statement.select.sql
--                                                                                             ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^ storage.modifier.sql
--        ^^^^^^^^ storage.modifier.sql
--                 ^^^^^^^ constant.language.user.sql
--                         ^^^^ keyword.other.ddl.sql
--                              ^^^^^^^ keyword.other.ddl.sql
--                                      ^^^^ keyword.other.ddl.sql
--                                           ^^ meta.other-name.sql
--                                              ^^ keyword.operator.assignment.as.sql
--                                                 ^^^^^^ keyword.other.dml.sql
--                                                        ^^^^^^^^^^^^^^^^^^^ support.function.sql
--                                                                           ^ punctuation.section.arguments.begin.sql
--                                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                             ^^^ meta.string.sql string.quoted.single.sql
--                                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                 ^ punctuation.separator.key-value.sql
--                                                                                   ^^ meta.column-name.sql
--                                                                                     ^ punctuation.section.arguments.end.sql
--                                                                                       ^^^^ keyword.other.dml.sql
--                                                                                            ^ meta.table-name.sql
--                                                                                             ^ punctuation.terminator.statement.sql

SHOW CREATE LIBRARY jslib.lib1;
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ meta.other-name.sql
--                       ^ meta.other-name.sql punctuation.accessor.dot.sql
--                        ^^^^ meta.other-name.sql
--                            ^ punctuation.terminator.statement.sql

SHOW CREATE MASKING POLICY mask_pw;
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^^^^^^^ meta.other-name.sql
--                                ^ punctuation.terminator.statement.sql

SHOW LIBRARY STATUS LIKE 'my%';
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^ constant.language.mysql
--           ^^^^^^ constant.language.mysql
--                  ^^^^ keyword.operator.comparison.sql
--                       ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^ meta.string.like.sql string.quoted.single.sql
--                          ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                           ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.terminator.statement.sql

SHOW BINARY LOG STATUS;
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                    ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^ constant.language.mysql
--          ^^^ constant.language.mysql
--              ^^^^^^ constant.language.mysql
--                    ^ punctuation.terminator.statement.sql

SHOW REPLICA STATUS FOR CHANNEL 'c';
-- <- meta.statement.show.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                 ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^ constant.language.mysql
--           ^^^^^^ constant.language.mysql
--                  ^^^ keyword.other.mysql
--                      ^^^^^^^ keyword.other.mysql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^ punctuation.terminator.statement.sql

RESET BINARY LOGS AND GTIDS TO 1234;
-- <- meta.statement.reset.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.reset.sql
--                                 ^ - meta.statement
-- ^^ keyword.other.mysql
--    ^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^ keyword.other.mysql
--                    ^^^^^ keyword.other.mysql
--                          ^^ keyword.other.mysql
--                             ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql

RESET PERSIST IF EXISTS max_connections;
-- <- meta.statement.reset.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.reset.sql
--                                     ^ - meta.statement
-- ^^ keyword.other.mysql
--    ^^^^^^^ keyword.other.mysql
--            ^^ keyword.other.mysql
--               ^^^^^^ keyword.other.mysql
--                      ^^^^^^^^^^^^^^^ variable.other.sql
--                                     ^ punctuation.terminator.statement.sql

RESET PERSIST;
-- <- meta.statement.reset.sql keyword.other.mysql
-- ^^^^^^^^^^ meta.statement.reset.sql
--           ^ - meta.statement
-- ^^ keyword.other.mysql
--    ^^^^^^^ keyword.other.mysql
--           ^ punctuation.terminator.statement.sql

RESET REPLICA ALL FOR CHANNEL 'c';
-- <- meta.statement.reset.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.reset.sql
--                               ^ - meta.statement
-- ^^ keyword.other.mysql
--    ^^^^^^^ keyword.other.mysql
--            ^^^ keyword.other.mysql
--                ^^^ keyword.other.mysql
--                    ^^^^^^^ keyword.other.mysql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.terminator.statement.sql

PURGE BINARY LOGS BEFORE '2026-01-01 00:00:00';
-- <- meta.statement.purge.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.purge.sql
--                                            ^ - meta.statement
-- ^^ keyword.other.mysql
--    ^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^^^^ keyword.other.mysql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql

CHANGE REPLICATION SOURCE TO SOURCE_HOST = 'h', SOURCE_PORT = 3306 FOR CHANNEL 'c';
-- <- meta.statement.change.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.change.sql
--                                                                                ^ - meta.statement
-- ^^^ keyword.other.mysql
--     ^^^^^^^^^^^ keyword.other.mysql
--                 ^^^^^^ keyword.other.mysql
--                        ^^ keyword.other.mysql
--                           ^^^^^^^^^^^ variable.parameter.replication.mysql
--                                       ^ keyword.operator.assignment.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                          ^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^^^^^^^^^ variable.parameter.replication.mysql
--                                                          ^ keyword.operator.assignment.sql
--                                                            ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^^^ keyword.other.mysql
--                                                                     ^^^^^^^ keyword.other.mysql
--                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                              ^ meta.string.sql string.quoted.single.sql
--                                                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                ^ punctuation.terminator.statement.sql

CHANGE REPLICATION FILTER REPLICATE_DO_DB = (db1, db2);
-- <- meta.statement.change.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.change.sql
--                                                    ^ - meta.statement
-- ^^^ keyword.other.mysql
--     ^^^^^^^^^^^ keyword.other.mysql
--                 ^^^^^^ keyword.other.mysql
--                        ^^^^^^^^^^^^^^^ variable.parameter.replication.mysql
--                                        ^ keyword.operator.assignment.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^^^ meta.column-name.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^ meta.column-name.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.terminator.statement.sql

START REPLICA IO_THREAD FOR CHANNEL 'c';
-- <- meta.statement.start.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.start.sql
--                                     ^ - meta.statement
-- ^^ keyword.other.mysql
--    ^^^^^^^ keyword.other.mysql
--            ^^^^^^^^^ keyword.other.mysql
--                      ^^^ keyword.other.mysql
--                          ^^^^^^^ keyword.other.mysql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.terminator.statement.sql

STOP REPLICA;
-- <- meta.statement.stop.sql keyword.other.mysql
-- ^^^^^^^^^ meta.statement.stop.sql
--          ^ - meta.statement
-- ^ keyword.other.mysql
--   ^^^^^^^ keyword.other.mysql
--          ^ punctuation.terminator.statement.sql

CLONE INSTANCE FROM 'user'@'host':3306 IDENTIFIED BY 'pw' DATA DIRECTORY = '/clone';
-- <- meta.statement.clone.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.clone.sql
--                                                                                 ^ - meta.statement
-- ^^ keyword.other.mysql
--    ^^^^^^^^ keyword.other.mysql
--             ^^^^ keyword.other.mysql
--                  ^ meta.username.sql punctuation.definition.identifier.begin.sql
--                   ^^^^ meta.username.sql
--                       ^ meta.username.sql punctuation.definition.identifier.end.sql
--                        ^ meta.username.sql punctuation.accessor.at.sql
--                         ^ meta.username.sql punctuation.definition.identifier.begin.sql
--                          ^^^^ meta.username.sql
--                              ^ meta.username.sql punctuation.definition.identifier.end.sql
--                               ^ punctuation.separator.port.mysql
--                                ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^^^^^^^^^^ keyword.other.mysql
--                                                ^^ keyword.other.mysql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^^ meta.string.sql string.quoted.single.sql
--                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^^^^ keyword.other.mysql
--                                                             ^^^^^^^^^ keyword.other.mysql
--                                                                       ^ keyword.operator.assignment.sql
--                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                          ^ meta.string.sql string.quoted.single.sql
--                                                                           ^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                 ^ punctuation.terminator.statement.sql

INSTALL COMPONENT 'file://component_validate_password';
-- <- meta.statement.install.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.install.sql
--                                                    ^ - meta.statement
-- ^^^^ keyword.other.mysql
--      ^^^^^^^^^ keyword.other.mysql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ punctuation.terminator.statement.sql

UNINSTALL PLUGIN audit_log;
-- <- meta.statement.uninstall.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.uninstall.sql
--                        ^ - meta.statement
-- ^^^^^^ keyword.other.mysql
--        ^^^^^^ keyword.other.mysql
--               ^^^^^^^^^ meta.other-name.sql
--                        ^ punctuation.terminator.statement.sql

IMPORT TABLE FROM '/tmp/t1.sdi';
-- <- meta.statement.import.sql keyword.other.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.import.sql
--                             ^ - meta.statement
-- ^^^ keyword.other.mysql
--     ^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^ meta.string.sql string.quoted.single.sql
--                  ^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql
--                      ^^^^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.terminator.statement.sql

RESTART;
-- <- meta.statement.restart.sql keyword.other.mysql
-- ^^^^ meta.statement.restart.sql
--     ^ - meta.statement
-- ^^^^ keyword.other.mysql
--     ^ punctuation.terminator.statement.sql

SHUTDOWN;
-- <- meta.statement.shutdown.sql keyword.other.mysql
-- ^^^^^ meta.statement.shutdown.sql
--      ^ - meta.statement
-- ^^^^^ keyword.other.mysql
--      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- Numeric literals (no SQL:2023 forms)
-- ----------------------------------------------------------------------------

SELECT 0xFF, 0b101, 0X1F, 0B1, 0o7, 1_000;
-- <- meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^^ meta.number.integer.hexadecimal.sql constant.numeric.base.sql
--       ^^ meta.number.integer.hexadecimal.sql constant.numeric.value.sql
--         ^ punctuation.separator.sequence.sql
--           ^^ meta.number.integer.binary.sql constant.numeric.base.sql
--             ^^^ meta.number.integer.binary.sql constant.numeric.value.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^ - constant.numeric
--                      ^ punctuation.separator.sequence.sql
--                        ^^^ - constant.numeric
--                           ^ punctuation.separator.sequence.sql
--                             ^^^ - constant.numeric
--                                ^ punctuation.separator.sequence.sql
--                                  ^^^^^ - constant.numeric
--                                       ^ punctuation.terminator.statement.sql
