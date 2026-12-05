-- SYNTAX TEST "Packages/SQL/MySQL.sublime-syntax"

-- ----------------------------------------------------------------------------
-- Comments
-- ----------------------------------------------------------------------------

-- <number sign comment> ::= # [ <comment character> ... ] <newline>
# comment
-- <- comment.line.number-sign.sql punctuation.definition.comment.sql - meta.statement
-- ^^^^^^^ comment.line.number-sign.sql - meta.statement

-- <select statement> ; <number sign comment>
SELECT 1; # comment
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^ meta.statement.select.sql
--      ^^^^^^^^^^^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql
--        ^ comment.line.number-sign.sql punctuation.definition.comment.sql
--          ^^^^^^^ comment.line.number-sign.sql

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- <escape sequence> ::= \0
    '\0'  -- ASCII NUL (0x00).
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \'
    '\''  -- Single quote (“'”).
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \"
    '\"'  -- Double quote (“"”).
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \b
    '\b'  -- Backspace.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \n
    '\n'  -- Newline, or linefeed,.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \r
    '\r'  -- Carriage return.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \t
    '\t'  -- Tab.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \Z
    '\Z'  -- ASCII 26 (Control+Z). See note following the table.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \\
    '\\'  -- Backslash (“\”).
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \%
    '\%'  -- “%” character. See note following the table.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <escape sequence> ::= \_
    '\_'  -- A “_” character. See note following the table.
--  ^^^^ meta.string.sql string.quoted.single.sql
--  ^ punctuation.definition.string.begin.sql
--   ^^ constant.character.escape.sql
--     ^ punctuation.definition.string.end.sql

-- <null specification> ::= NULL | NONE, <boolean literal> ::= TRUE | FALSE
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

-- <constant> ::= ALL | MAXVALUE
    all maxvalue
-- ^ - constant
--  ^^^ constant.language.sql
--     ^ - constant
--      ^^^^^^^^ constant.language.sql
--              ^ - constant

-- <index algorithm option> / <index lock option> values: INPLACE | COPY | NOCOPY | INSTANT
--   | EXCLUSIVE | SHARED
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

-- <data type> ::= BIT | BOOLEAN
    BIT BOOLEAN
-- ^ - storage
--  ^^^ storage.type.sql
--     ^ - storage
--      ^^^^^^^ storage.type.sql
--             ^ - storage

-- <numeric type> ::= INT | INT1 | INT2 | INT3 | INT4 | INT8 | INTEGER | FLOAT | FLOAT4 | FLOAT8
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

-- <numeric type> ::= BIGINT | MEDIUMINT | SMALLINT | TINYINT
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

-- <numeric type> ::= DECIMAL | DEC | NUMBER | NUMERIC | FIXED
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

-- <numeric type> ::= DOUBLE PRECISION | DOUBLE | FLOAT | REAL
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

-- <string type> ::= CHAR BYTE
    CHAR BYTE
--  ^^^^^^^^^ storage.type.sql

-- <string type> ::= NATIONAL CHAR
    NATIONAL CHAR
--  ^^^^^^^^^^^^^ storage.type.sql

-- <enum type> ::= ENUM ( <string literal> [ , ... ] )
    ENUM('foo', 'bar')
--  ^^^^^^^^^^^^^^^^^^ - meta.function-call
--  ^^^^ storage.type.sql
--      ^^^^^^^^^^^^^^ meta.group.sql
--      ^ punctuation.section.group.begin.sql
--       ^^^^^ meta.string.sql string.quoted.single.sql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^ meta.string.sql string.quoted.single.sql
--                   ^ punctuation.section.group.end.sql

-- <enum type> ::= ENUM ( <string literal> [ , ... ] )
    ENUM ('foo', 'bar')
--  ^^^^^^^^^^^^^^^^^^^ - meta.function-call
--  ^^^^ storage.type.sql
--       ^^^^^^^^^^^^^^ meta.group.sql
--       ^ punctuation.section.group.begin.sql
--        ^^^^^ meta.string.sql string.quoted.single.sql
--             ^ punctuation.separator.sequence.sql
--               ^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ punctuation.section.group.end.sql

-- <data type> ::= <type name> ( <length> [ , <scale> ] )
    INT(10) FIXED(10,2) TEXT(200) VARCHAR(10)
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.function-call
--  ^^^^^^^ storage.type.sql
--          ^^^^^^^^^^^ storage.type.sql
--                      ^^^^^^^^^ storage.type.sql
--                                ^^^^^^^^^^^ storage.type.sql

-- <joined table> ::= JOIN ( <table factor> [ , ... ] ) <join specification>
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
--                                                                          ^^^ keyword.other.dml.sql
--                                                                              ^^^ keyword.other.dml.sql
--                                                                                  ^^^^ meta.group.sql
--                                                                                  ^ punctuation.section.sequence.begin.sql
--                                                                                   ^^ meta.index-name.sql
--                                                                                     ^ punctuation.section.group.end.sql
--                                                                                      ^ punctuation.separator.sequence.sql
--                                                                                        ^^^^^^ keyword.other.dml.sql
--                                                                                               ^^^^^ keyword.other.dml.sql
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

-- <joined table> ::= JOIN ( <table subquery> <alias> , ( <table references> ) <alias> )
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
--       ^^^^^^ keyword.other.verb.dml.sql
--              ^ constant.other.wildcard.asterisk.sql
--                ^^^^ keyword.other.dml.sql
--                     ^^^ meta.table-name.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^^^ meta.table-name.sql
--                                  ^^^^^^ keyword.other.dml.sql
--                                         ^^^ keyword.other.dml.sql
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
--                                                                     ^^^^^^ keyword.other.verb.dml.sql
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

-- <joined table> ::= INNER JOIN <table name> PARTITION ( <partition name> [ , ... ] )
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

-- <joined table> ::= INNER JOIN <table name> <alias>
INNER JOIN tbl_name alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^^^ meta.alias.table.sql

-- <joined table> ::= INNER JOIN <table name> AS <alias>
INNER JOIN tbl_name AS alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^^^^^ meta.alias.table.sql

-- <joined table> ::= INNER JOIN <table name> PARTITION ( ) <alias>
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

-- <joined table> ::= INNER JOIN <table name> PARTITION ( ) AS <alias>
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

-- <joined table> ::= INNER JOIN <table name> FOR SYSTEM_TIME ALL <alias>
INNER JOIN tbl_name FOR SYSTEM_TIME ALL alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^ keyword.other.dml.sql
--                      ^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^^ constant.other.sql
--                                      ^^^^^ meta.alias.table.sql

-- <joined table> ::= INNER JOIN <table name> FOR SYSTEM_TIME AS OF <expression> <alias>
INNER JOIN tbl_name FOR SYSTEM_TIME AS OF 20341 alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^ keyword.other.dml.sql
--                      ^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^ keyword.operator.assignment.as.sql
--                                     ^^ keyword.operator.comparison.sql
--                                        ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^^^^^ meta.alias.table.sql

-- <joined table> ::= INNER JOIN <table name> FOR SYSTEM_TIME FROM <expression> TO <expression>
--   <alias>
INNER JOIN tbl_name FOR SYSTEM_TIME FROM 20341 TO 423204 alias
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^ meta.table-name.sql
--                  ^^^ keyword.other.dml.sql
--                      ^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^^^ keyword.operator.comparison.sql
--                                       ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^ keyword.operator.comparison.sql
--                                                ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                       ^^^^^ meta.alias.table.sql

-- <joined table> ::= INNER JOIN <table subquery> <alias> <index hint>
INNER JOIN (SELECT * FROM tbl_name) alias USE KEY bar
-- ^^^^^^^^^ - meta.statement
--          ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                ^^^^^^^^^^^^^^^^^^^ - meta.statement
-- <- keyword.other.dml.sql - meta.statement
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^ keyword.other.verb.dml.sql
--                 ^ constant.other.wildcard.asterisk.sql
--                   ^^^^ keyword.other.dml.sql
--                        ^^^^^^^^ meta.table-name.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^^^^ meta.alias.table.sql
--                                        ^^^ keyword.other.dml.sql
--                                            ^^^ keyword.other.dml.sql
--                                                ^^^ meta.column-name.sql

-- <joined table> ::= INNER JOIN <table subquery> PARTITION ( <partition name> [ , ... ] ) <alias>
INNER JOIN (SELECT * FROM tbl_name) PARTITION (part1, part2, part3) alias
-- ^^^^^^^^^ - meta.statement
--          ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement
-- <- keyword.other.dml.sql - meta.statement
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^ keyword.other.verb.dml.sql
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

-- <joined table> ::= INNER JOIN <escaped table reference>
INNER JOIN {ON tbl_name LEFT OUTER JOIN other1 other2 ON TRUE}
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.braces.mysql
--         ^ punctuation.section.braces.begin.sql
--          ^^ keyword.other.dml.sql
--             ^^^^^^^^ meta.table-name.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^^^^^ keyword.other.dml.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^^^^^^ meta.table-name.sql
--                                             ^^^^^^ meta.alias.table.sql
--                                                    ^^ keyword.control.conditional.sql
--                                                       ^^^^ constant.language.boolean.true.sql
--                                                           ^ punctuation.section.braces.end.sql

-- <joined table> ::= INNER JOIN <table name> ON <search condition>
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

-- <joined table> ::= INNER JOIN <table name> USING ( <column name> [ , ... ] )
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

-- <joined table> ::= INNER JOIN <table name> <alias> USING ( <column name> [ , ... ] )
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

-- <joined table> ::= INNER JOIN <table name> AS <alias> USING ( <column name> [ , ... ] )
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

-- <index hint> ::= FORCE INDEX FOR JOIN ( <index name> [ , ... ] )
FORCE INDEX FOR JOIN (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^ keyword.other.dml.sql
--              ^^^^ keyword.other.dml.sql
--                   ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                   ^ punctuation.section.sequence.begin.sql
--                    ^^^^^^ meta.index-name.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^^ meta.index-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^^^ meta.index-name.sql
--                                          ^ punctuation.section.group.end.sql

-- <index hint> ::= FORCE INDEX FOR ORDER BY ( <index name> [ , ... ] )
FORCE INDEX FOR ORDER BY (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^ keyword.other.dml.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                       ^ punctuation.section.sequence.begin.sql
--                        ^^^^^^ meta.index-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^^ meta.index-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^ meta.index-name.sql
--                                              ^ punctuation.section.group.end.sql

-- <index hint> ::= FORCE INDEX FOR GROUP BY ( <index name> [ , ... ] )
FORCE INDEX FOR GROUP BY (index1, index2, index3)
-- <- keyword.other.dml.sql
-- ^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^ keyword.other.dml.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                       ^ punctuation.section.sequence.begin.sql
--                        ^^^^^^ meta.index-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^^ meta.index-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^ meta.index-name.sql
--                                              ^ punctuation.section.group.end.sql

-- <index hint> ::= USE INDEX FOR JOIN ( <index name> [ , ... ] )
USE INDEX FOR JOIN (index1, index2, index3)
-- <- keyword.other.dml.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^ keyword.other.dml.sql
--            ^^^^ keyword.other.dml.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                 ^ punctuation.section.sequence.begin.sql
--                  ^^^^^^ meta.index-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^^^^^ meta.index-name.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^^^^^^ meta.index-name.sql
--                                        ^ punctuation.section.group.end.sql

-- <index hint> ::= USE INDEX FOR ORDER BY ( <index name> [ , ... ] )
USE INDEX FOR ORDER BY (index1, index2, index3)
-- <- keyword.other.dml.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^ keyword.other.dml.sql
--            ^^^^^ keyword.other.dml.sql
--                  ^^ keyword.other.dml.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                     ^ punctuation.section.sequence.begin.sql
--                      ^^^^^^ meta.index-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^ meta.index-name.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^^^^^^ meta.index-name.sql
--                                            ^ punctuation.section.group.end.sql

-- <index hint> ::= USE INDEX FOR GROUP BY ( <index name> [ , ... ] )
USE INDEX FOR GROUP BY (index1, index2, index3)
-- <- keyword.other.dml.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^ keyword.other.dml.sql
--            ^^^^^ keyword.other.dml.sql
--                  ^^ keyword.other.dml.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                     ^ punctuation.section.sequence.begin.sql
--                      ^^^^^^ meta.index-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^ meta.index-name.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^^^^^^ meta.index-name.sql
--                                            ^ punctuation.section.group.end.sql

-- <if statement> ::= IF <search condition> THEN
    IF @var = TRUE THEN
--  ^^ keyword.control.conditional.if.sql
--     ^^^^ variable.other.sql
--          ^ keyword.operator.comparison.sql
--            ^^^^ constant.language.boolean.true.sql
--                 ^^^^ keyword.control.conditional.then.sql

-- <if statement> ::= ... ELSEIF <search condition> THEN
    ELSEIF @var = FALSE THEN
--  ^^^^^^ keyword.control.conditional.elseif.sql
--         ^^^^ variable.other.sql
--              ^ keyword.operator.comparison.sql
--                ^^^^^ constant.language.boolean.false.sql
--                      ^^^^ keyword.control.conditional.then.sql

-- ELSIF <search condition> THEN (PL/pgSQL, no MySQL keyword)
    ELSIF @var = FALSE THEN
--  ^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement
--  ^^^^^ meta.column-name.sql - keyword.control
--        ^ variable.other.sql punctuation.definition.variable.sql
--         ^^^ variable.other.sql
--             ^ keyword.operator.comparison.sql
--               ^^^^^ constant.language.boolean.false.sql
--                     ^^^^ keyword.control.conditional.then.sql

-- <if statement> ::= ... ELSE
    ELSE
--  ^^^^ keyword.control.conditional.else.sql

-- <if statement> ::= ... END IF
    END IF
--  ^^^^^^ keyword.control.conditional.endif.sql

-- <loop statement> ::= LOOP
    LOOP
--  ^^^^ keyword.control.loop.sql

-- <loop statement> ::= ... END LOOP
    END LOOP
--  ^^^^^^^^ keyword.control.loop.end.sql

-- <repeat statement> ::= REPEAT
    REPEAT
--  ^^^^^^ keyword.control.loop.sql

-- <repeat statement> ::= ... END REPEAT
    END REPEAT
--  ^^^^^^^^^^ keyword.control.loop.end.sql

-- <while statement> ::= WHILE <search condition>
    WHILE TRUE
--  ^^^^^ keyword.control.loop.sql
--        ^^^^ constant.language.boolean.true.sql

-- <while statement> ::= ... END WHILE
    END WHILE
--  ^^^^^^^^^ keyword.control.loop.end.sql

-- END FOR (no MySQL keyword: MySQL has no FOR loop)
    END FOR
--  ^^^ keyword.control.flow.end.sql
--  ^^^^^^^ - keyword.control.loop.end

-- <handler action> ::= CONTINUE
    CONTINUE
--  ^^^^^^^^ keyword.control.flow.continue.sql

-- <handler action> ::= EXIT
    EXIT
--  ^^^^ keyword.control.flow.exit.sql

-- <return statement> ::= RETURN
    RETURN
--  ^^^^^^ keyword.control.flow.return.sql

-- <bit value literal> ::= B ' <bit> ... '
SELECT B'01', b'1';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^ meta.statement.select.sql
--                ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--       ^^ meta.string.sql string.quoted.single.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--          ^ punctuation.separator.sequence.sql
--            ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^ meta.string.sql string.quoted.single.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                ^ punctuation.terminator.statement.sql

-- <temporal interval> ::= INTERVAL <expression> <unit>
SELECT DATE_ADD(d, INTERVAL 1 DAY), d + INTERVAL 1 HOUR_MINUTE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                            ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ support.function.sql
--             ^ punctuation.section.arguments.begin.sql
--              ^ meta.column-name.sql
--               ^ punctuation.separator.arguments.sql
--                 ^^^^^^^^ storage.type.interval.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^^^ keyword.other.unit.sql
--                               ^ punctuation.section.arguments.end.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^ meta.column-name.sql
--                                    ^ keyword.operator.arithmetic.sql
--                                      ^^^^^^^^ storage.type.interval.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^^^^^^^^^^^ keyword.other.unit.sql
--                                                            ^ punctuation.terminator.statement.sql

-- <modulo operator> ::= %
SELECT a % 2;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^ meta.statement.select.sql
--          ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^ keyword.operator.arithmetic.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.terminator.statement.sql

-- <bit value literal> ::= b ' { 0 | 1 } ... ' (invalid digit)
SELECT b'0102';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^ meta.statement.select.sql
--            ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--       ^^^ meta.string.sql string.quoted.single.sql
--          ^ meta.string.sql string.quoted.single.sql invalid.illegal.not-a-bit.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER DATABASE statements
-- ----------------------------------------------------------------------------

-- ALTER DATABASE <database name>
ALTER DATABASE db_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.database-name.sql

-- ALTER DATABASE <database name> UPGRADE DATA DIRECTORY (incomplete)
ALTER DATABASE db_name UPGRADE DATA DIRECTORY NA
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                            ^^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.database-name.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                             ^^^^ keyword.other.ddl.sql
--                                  ^^^^^^^^^ keyword.other.ddl.sql
--                                            ^^ meta.column-name.sql

-- ALTER DATABASE <database name> UPGRADE DATA DIRECTORY NAME
ALTER DATABASE db_name UPGRADE DATA DIRECTORY NAME
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.database - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ meta.database-name.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                            ^ - keyword
--                             ^^^^ keyword.other.ddl.sql
--                                  ^^^^^^^^^ keyword.other.ddl.sql
--                                            ^^^^ keyword.other.ddl.sql

-- ALTER DATABASE <database name> DEFAULT CHARACTER SET = <character set name>
ALTER DATABASE d DEFAULT CHARACTER SET = utf8mb4;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                              ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.database-name.sql
--               ^^^^^^^ variable.parameter.database.sql
--                       ^^^^^^^^^ variable.parameter.database.sql
--                                 ^^^ variable.parameter.database.sql
--                                     ^ keyword.operator.assignment.sql
--                                       ^^^^^^^ string.unquoted.sql
--                                              ^ punctuation.terminator.statement.sql

-- ALTER DATABASE <database name> DEFAULT CHARACTER SET = <character set name> DEFAULT COLLATE = <collation name>
ALTER DATABASE d DEFAULT CHARACTER SET = utf8mb4 DEFAULT COLLATE = utf8mb4_bin;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                                                            ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.database-name.sql
--               ^^^^^^^ variable.parameter.database.sql
--                       ^^^^^^^^^ variable.parameter.database.sql
--                                 ^^^ variable.parameter.database.sql
--                                     ^ keyword.operator.assignment.sql
--                                       ^^^^^^^ string.unquoted.sql
--                                               ^^^^^^^ variable.parameter.database.sql
--                                                       ^^^^^^^ variable.parameter.database.sql
--                                                               ^ keyword.operator.assignment.sql
--                                                                 ^^^^^^^^^^^ string.unquoted.sql
--                                                                            ^ punctuation.terminator.statement.sql

-- ALTER DATABASE <database name> ENCRYPTION = 'Y' READ ONLY = 1
ALTER DATABASE d ENCRYPTION = 'Y' READ ONLY = 1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                             ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.database-name.sql
--               ^^^^^^^^^^ variable.parameter.database.sql
--                          ^ keyword.operator.assignment.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^^ variable.parameter.database.sql
--                                     ^^^^ variable.parameter.database.sql
--                                          ^ keyword.operator.assignment.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.terminator.statement.sql

-- ALTER DATABASE <database name> READ ONLY DEFAULT
ALTER DATABASE d READ ONLY DEFAULT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.database-name.sql
--               ^^^^ variable.parameter.database.sql
--                    ^^^^ variable.parameter.database.sql
--                         ^^^^^^^ constant.language.default.sql
--                                ^ punctuation.terminator.statement.sql

-- ALTER DATABASE CHARACTER SET <character set name>
ALTER DATABASE CHARACTER SET utf8mb4;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                  ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^^^ variable.parameter.database.sql
--                       ^^^ variable.parameter.database.sql
--                           ^^^^^^^ string.unquoted.sql
--                                  ^ punctuation.terminator.statement.sql

-- ALTER DATABASE <database name> DEFAULT COLLATE <collation name> (split over lines)
ALTER DATABASE d
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.database-name.sql
  DEFAULT
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^^^^^ variable.parameter.database.sql
  COLLATE
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^^^^^ variable.parameter.database.sql
  utf8mb4_bin;
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--           ^ - meta.statement
-- ^^^^^^^^^^ string.unquoted.sql
--           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER DOMAIN statements
-- ----------------------------------------------------------------------------

-- ALTER DOMAIN <domain name> DROP DEFAULT (no MySQL statement)
ALTER DOMAIN d DROP DEFAULT;
--    ^^^^^^ - keyword.other.ddl - meta.domain
--           ^ - meta.domain - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER EVENT statements
-- ----------------------------------------------------------------------------

-- ALTER EVENT <event name>
ALTER EVENT event_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^ meta.event-name.sql

-- ALTER EVENT IF NOT EXISTS <event name>
ALTER EVENT IF NOT EXISTS event_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ keyword.operator.logical.sql
--                        ^^^^^^^^^^ meta.event-name.sql

-- ALTER EVENT <event name> ON SCHEDULE AT <timestamp> + INTERVAL <interval> ...
ALTER EVENT event_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.verb.ddl.sql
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

-- ALTER EVENT <event name> ON SCHEDULE EVERY <interval>
ALTER EVENT event_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.verb.ddl.sql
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

-- <schedule> ::= ... STARTS <timestamp> + INTERVAL <interval>
    STARTS CURRENT_TIMESTAMP + INTERVAL 1 MONTH
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                           ^ keyword.operator.arithmetic.sql
--                             ^^^^^^^^ storage.type.interval.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^^^^^ keyword.other.unit.sql

-- <schedule> ::= ... ENDS <timestamp> + INTERVAL <interval> + INTERVAL <interval>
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

-- <event completion clause> ::= ON COMPLETION PRESERVE
    ON COMPLETION PRESERVE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^ constant.language.sql

-- <event completion clause> ::= ON COMPLETION NOT PRESERVE
    ON COMPLETION NOT PRESERVE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^^^ constant.language.sql

-- <event status clause> ::= ENABLE
    ENABLE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^ keyword.other.ddl.sql

-- <event status clause> ::= DISABLE
    DISABLE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^^ keyword.other.ddl.sql

-- <event status clause> ::= DISABLE ON SLAVE
    DISABLE ON SLAVE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql

-- <comment option> ::= COMMENT <string literal>
    COMMENT 'my comment'
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- DO <event body>
    DO UPDATE myschema.mytable SET mycol = mycol + 1;
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^ meta.statement.alter.sql meta.event.sql
--    ^ meta.statement.alter.sql meta.event.sql - meta.statement.update
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql meta.statement.update.sql
--                                                  ^ - meta.statement
--  ^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^^^^^^^^^^^^^^^^ meta.table-name.sql
--                             ^^^ keyword.other.dml.sql
--                                 ^^^^^ meta.column-name.sql
--                                       ^ keyword.operator.assignment.sql
--                                         ^^^^^ meta.column-name.sql
--                                               ^ keyword.operator.arithmetic.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql

-- ALTER EVENT <event name> ENABLE DO <event body>
ALTER EVENT e ENABLE DO SELECT 1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--                      ^^^^^^^^ meta.statement.alter.sql meta.event.sql meta.statement.select.sql
--                              ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ meta.event.sql keyword.other.ddl.sql
--          ^ meta.event.sql meta.event-name.sql
--            ^^^^^^ meta.event.sql keyword.other.ddl.sql
--                   ^^ meta.event.sql keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.verb.dml.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql

-- ALTER EVENT <event name> RENAME TO <event name>
ALTER EVENT e RENAME TO e2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
--                        ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ meta.event.sql keyword.other.ddl.sql
--          ^ meta.event.sql meta.event-name.sql
--            ^^^^^^ meta.event.sql keyword.other.ddl.sql
--                   ^^ meta.event.sql keyword.other.ddl.sql
--                      ^^ meta.event.sql meta.event-name.sql
--                        ^ punctuation.terminator.statement.sql

-- ALTER EVENT <event name> DISABLE ON REPLICA COMMENT <string literal> DO <event body>
ALTER EVENT e DISABLE ON REPLICA COMMENT 'x' DO SELECT 1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.event
-- ^^^ meta.statement.alter.sql - meta.statement.select - meta.event
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql - meta.statement.select
--                                              ^^^^^^^^ meta.statement.alter.sql meta.event.sql meta.statement.select.sql
--                                                      ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ meta.event.sql keyword.other.ddl.sql
--          ^ meta.event.sql meta.event-name.sql
--            ^^^^^^^ meta.event.sql keyword.other.ddl.sql
--                    ^^ meta.event.sql keyword.other.ddl.sql
--                       ^^^^^^^ meta.event.sql keyword.other.ddl.sql
--                               ^^^^^^^ meta.event.sql variable.parameter.sql
--                                       ^ meta.event.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^ meta.event.sql meta.string.sql string.quoted.single.sql
--                                         ^ meta.event.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^^ meta.event.sql keyword.other.ddl.sql
--                                              ^^^^^^ keyword.other.verb.dml.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.terminator.statement.sql

-- ALTER EVENT <event name> ON COMPLETION PRESERVE DISABLE ON REPLICA (split over lines)
ALTER EVENT e
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^ meta.statement.alter.sql - meta.event
--    ^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ meta.event.sql keyword.other.ddl.sql
--          ^ meta.event.sql meta.event-name.sql
  ON
-- <- meta.statement.alter.sql meta.event.sql
-- ^ meta.statement.alter.sql meta.event.sql
-- ^ meta.event.sql keyword.other.ddl.sql
  COMPLETION PRESERVE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^^^^^^^^ meta.event.sql keyword.other.ddl.sql
--           ^^^^^^^^ meta.event.sql constant.language.sql
  DISABLE
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^^^^^ meta.event.sql keyword.other.ddl.sql
  ON
-- <- meta.statement.alter.sql meta.event.sql
-- ^ meta.statement.alter.sql meta.event.sql
-- ^ meta.event.sql keyword.other.ddl.sql
  REPLICA;
-- <- meta.statement.alter.sql meta.event.sql
-- ^^^^^^ meta.statement.alter.sql meta.event.sql
--       ^ - meta.statement
-- ^^^^^^ meta.event.sql keyword.other.ddl.sql
--       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER FUNCTION statements
-- ----------------------------------------------------------------------------

-- ALTER FUNCTION <function name> COMMENT '<string>'
ALTER FUNCTION f COMMENT 'x';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^ meta.statement.alter.sql - meta.function
--    ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.sql
--                          ^ - meta.statement
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.procedure-name.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER INDEX statements
-- ----------------------------------------------------------------------------

-- ALTER INDEX <index name> RENAME TO <new name> (no MySQL statement)
ALTER INDEX i RENAME TO j;
--    ^^^^^ - keyword.other.ddl - meta.index
--          ^ - meta.index - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER JSON DUALITY VIEW statements
-- ----------------------------------------------------------------------------

-- ALTER JSON DUALITY VIEW <view name> AS <json duality select statement>
ALTER JSON DUALITY VIEW cv AS SELECT JSON_DUALITY_OBJECT('_id': id) FROM customers;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.statement.select - meta.view
--                 ^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                                                                ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^^ keyword.other.ddl.sql
--                 ^^^^ keyword.other.ddl.sql
--                      ^^ meta.other-name.sql
--                         ^^ keyword.operator.assignment.as.sql
--                            ^^^^^^ keyword.other.verb.dml.sql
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

-- ALTER <sql security clause> JSON DUALITY VIEW <view name> AS <json duality select statement>
ALTER SQL SECURITY DEFINER JSON DUALITY VIEW cv AS SELECT JSON_DUALITY_OBJECT('_id': id) FROM t;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.statement.select - meta.view
--                                      ^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                                                                             ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^ storage.modifier.sql
--        ^^^^^^^^ storage.modifier.sql
--                 ^^^^^^^ constant.language.user.sql
--                         ^^^^ keyword.other.ddl.sql
--                              ^^^^^^^ keyword.other.ddl.sql
--                                      ^^^^ keyword.other.ddl.sql
--                                           ^^ meta.other-name.sql
--                                              ^^ keyword.operator.assignment.as.sql
--                                                 ^^^^^^ keyword.other.verb.dml.sql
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

-- ALTER ALGORITHM = MERGE DEFINER = <account name> JSON DUALITY VIEW <view name>
--   AS <json duality select statement> WITH CASCADED CHECK OPTION
ALTER ALGORITHM = MERGE DEFINER = CURRENT_USER JSON DUALITY VIEW cv AS
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.view
--                                                          ^^^^^^^^^^ meta.statement.alter.sql meta.view.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^ keyword.other.mysql
--              ^ keyword.operator.assignment.sql
--                ^^^^^ constant.language.sql
--                      ^^^^^^^ variable.parameter.definer.sql
--                              ^ keyword.operator.assignment.sql
--                                ^^^^^^^^^^^^ support.function.user.sql
--                                             ^^^^ keyword.other.ddl.sql
--                                                  ^^^^^^^ keyword.other.ddl.sql
--                                                          ^^^^ keyword.other.ddl.sql
--                                                               ^^ meta.other-name.sql
--                                                                  ^^ keyword.operator.assignment.as.sql
SELECT JSON_DUALITY_OBJECT('_id': id) FROM t WITH CASCADED CHECK OPTION;
-- <- meta.statement.alter.sql meta.view.sql meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.clause.with.sql
--                                                                     ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^^^ meta.string.sql string.quoted.single.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                              ^ punctuation.separator.key-value.sql
--                                ^^ meta.column-name.sql
--                                  ^ punctuation.section.arguments.end.sql
--                                    ^^^^ keyword.other.dml.sql
--                                         ^ meta.table-name.sql
--                                           ^^^^ keyword.other.sql
--                                                ^^^^^^^^ storage.modifier.sql
--                                                         ^^^^^ storage.modifier.sql
--                                                               ^^^^^^ storage.modifier.sql
--                                                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER LIBRARY statements
-- ----------------------------------------------------------------------------

-- ALTER LIBRARY <database name> . <library name> COMMENT <string literal>
ALTER LIBRARY jslib.lib1 COMMENT "x";
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.library
-- ^^^ meta.statement.alter.sql - meta.library
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.library.sql
--                                  ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^ keyword.other.ddl.sql
--            ^^^^^ meta.other-name.sql
--                 ^ meta.other-name.sql punctuation.accessor.dot.sql
--                  ^^^^ meta.other-name.sql
--                       ^^^^^^^ variable.parameter.sql
--                               ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.begin.sql
--                                ^ meta.string.sql string.quoted.double.sql
--                                 ^ meta.string.sql string.quoted.double.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER MASKING POLICY statements
-- ----------------------------------------------------------------------------

-- ALTER MASKING POLICY <policy name> (no MySQL statement)
ALTER MASKING POLICY x;
--            ^^^^^^ - keyword.other.ddl
--                   ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- ALTER PROPERTY GRAPH <property graph name> ADD VERTEX TABLES ( <table name> ) (no MySQL statement)
ALTER PROPERTY GRAPH g ADD VERTEX TABLES (t);
--             ^^^^^ - keyword.other.ddl - meta.graph
--                   ^ - meta.graph - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER ROLE statements
-- ----------------------------------------------------------------------------

-- ALTER ROLE <role name> WITH LOGIN (no MySQL statement)
ALTER ROLE r WITH LOGIN;
--    ^^^^ - keyword.other.ddl - meta.role
--         ^ - meta.role - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER SCHEMA statements
-- ----------------------------------------------------------------------------

-- ALTER SCHEMA <database name>
ALTER SCHEMA schema_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^ meta.database-name.sql

-- <alter database option> ::= CHARACTER SET = <character set name>
    CHARACTER SET = 'utf-8'
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--  ^^^^^^^^^ variable.parameter.database.sql
--            ^^^ variable.parameter.database.sql
--                ^ keyword.operator.assignment.sql
--                  ^^^^^^^ meta.string.sql string.quoted.single.sql

-- <alter database option> ::= DEFAULT CHARACTER SET = <character set name>
    DEFAULT CHARACTER SET = 'utf-16'
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--  ^^^^^^^ variable.parameter.database.sql
--          ^^^^^^^^^ variable.parameter.database.sql
--                    ^^^ variable.parameter.database.sql
--                        ^ keyword.operator.assignment.sql
--                          ^^^^^^^^ meta.string.sql string.quoted.single.sql

-- <alter database option> ::= COLLATE = <collation name>
    COLLATE = 'collation'
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--  ^^^^^^^ variable.parameter.database.sql
--          ^ keyword.operator.assignment.sql
--            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- <comment option> ::= COMMENT = <string literal>
    COMMENT = 'My new database'
-- <- meta.statement.alter.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--  ^^^^^^^ variable.parameter.sql
--          ^ keyword.operator.assignment.sql
--            ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- ----------------------------------------------------------------------------
-- ALTER SEQUENCE statements
-- ----------------------------------------------------------------------------

-- ALTER SEQUENCE <sequence name> RESTART WITH <integer>
ALTER SEQUENCE s RESTART WITH 10;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.sequence
-- ^^^ meta.statement.alter.sql - meta.sequence
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.sequence.sql
--                              ^ - meta.statement
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^^^^ storage.modifier.sql
--                       ^^^^ keyword.other.sql
--                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLE <table name> ADD COLUMN <column name> <column definition> <column position> , ...
--   ADD INDEX <index name> ( <key part> [ , ... ] )
ALTER TABLE abc
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^ meta.table-name.sql
    ADD COLUMN column1 VARCHAR(10) NOT NULL DEFAULT 'Foo' AFTER bar,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- ALTER ONLINE IGNORE TABLE IF EXISTS <table name> <wait option>
ALTER ONLINE IGNORE TABLE IF EXISTS tbl_name WAIT 100
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.table
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ 
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ keyword.other.ddl.sql
--                        ^^ keyword.control.conditional.if.sql
--                           ^^^^^^ keyword.operator.logical.sql
--                                  ^^^^^^^^ meta.table-name.sql
--                                           ^^^^ keyword.other.ddl.sql
--                                                ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <alter option> ::= ADD <column name> <column definition>
    ADD id INTEGER PRIMARY KEY
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^^^^ storage.type.sql
--                 ^^^^^^^ storage.modifier.sql
--                         ^^^ storage.modifier.sql

-- <alter option> ::= ADD COLUMN <column name> <column definition>
    ADD COLUMN id INTEGER PRIMARY KEY
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                        ^^^^^^^ storage.modifier.sql
--                                ^^^ storage.modifier.sql

-- <alter option> ::= ADD COLUMN IF NOT EXISTS <column name> <column definition>
    ADD COLUMN IF NOT EXISTS id INTEGER PRIMARY KEY
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^^ meta.column-name.sql variable.other.member.declaration.sql
--                              ^^^^^^^ storage.type.sql
--                                      ^^^^^^^ storage.modifier.sql
--                                              ^^^ storage.modifier.sql

-- <alter option> ::= ADD ( <column name> <column definition> [ , ... ] )
    ADD (id INTEGER PRIMARY KEY, )
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--      ^ punctuation.section.group.begin.sql
--       ^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^^^^^^^ storage.type.sql
--                  ^^^^^^^ storage.modifier.sql
--                          ^^^ storage.modifier.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ punctuation.section.group.end.sql

-- <alter option> ::= ADD COLUMN ( <column name> <column definition> [ , ... ] ) FIRST
    ADD COLUMN (id INTEGER PRIMARY KEY, ) FIRST
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--             ^ punctuation.section.group.begin.sql
--              ^^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^ storage.type.sql
--                         ^^^^^^^ storage.modifier.sql
--                                 ^^^ storage.modifier.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^ punctuation.section.group.end.sql
--                                        ^^^^^ keyword.other.position.sql

-- <alter option> ::= ADD COLUMN IF NOT EXISTS ( <column name> <column definition> [ , ... ] )
--   AFTER <column name>
    ADD COLUMN IF NOT EXISTS (id INTEGER PRIMARY KEY, ) AFTER col
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^ meta.column-name.sql variable.other.member.declaration.sql
--                               ^^^^^^^ storage.type.sql
--                                       ^^^^^^^ storage.modifier.sql
--                                               ^^^ storage.modifier.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                      ^^^^^ keyword.other.position.sql
--                                                            ^^^ meta.column-name.sql

-- <alter option> ::= ADD COLUMN <column name> <data type> GENERATED ALWAYS AS ( <expression> )
--   STORED
    ADD COLUMN stockValue DEC(10,2) GENERATED ALWAYS AS (buyprice*quantityinstock) STORED;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- ALTER TABLE <table name>
ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= ADD INDEX <index name>
    ADD INDEX index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= ADD INDEX IF NOT EXISTS <index name>
    ADD INDEX IF NOT EXISTS index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^ keyword.operator.logical.sql
--                   ^^^^^^ keyword.operator.logical.sql
--                          ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= ADD FULLTEXT INDEX <index name>
    ADD FULLTEXT INDEX index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^ keyword.other.ddl.sql
--                     ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= ADD SPATIAL INDEX <index name>
    ADD SPATIAL INDEX index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^^^ keyword.other.ddl.sql
--                    ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= ADD KEY <index name>
    ADD KEY index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= ADD FULLTEXT KEY <index name>
    ADD FULLTEXT KEY index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= ADD SPATIAL KEY <index name>
    ADD SPATIAL KEY index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= ADD KEY IF NOT EXISTS <index name>
    ADD KEY IF NOT EXISTS index_name,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^ keyword.other.ddl.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ keyword.operator.logical.sql
--                        ^^^^^^^^^^ meta.index-name.sql
--                                  ^ punctuation.separator.sequence.sql

-- <alter option> ::= ADD INDEX <index name> <index type> ( <key part> [ , ... ] )
    ADD INDEX index_name USING BTREE (col1, col2, col3),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD INDEX <index name> ( <key part> [ , ... ] ) <index option> ...
    ADD INDEX index_name (col1, col2, col3) USING BTREE KEY_BLOCK_SIZE 10 WITH PARSER parser CLUSTERING = NO NOT IGNORED
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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
--                                                                                                      ^ keyword.operator.assignment.sql
--                                                                                                        ^^ constant.language.boolean.sql
--                                                                                                           ^^^ keyword.operator.logical.sql
--                                                                                                               ^^^^^^^ keyword.other.ddl.sql

-- ALTER TABLE <table name>
ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= ADD FOREIGN KEY ( <column name> [ , ... ] )
    ADD FOREIGN KEY (col1, col2),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD FOREIGN KEY IF NOT EXISTS ( <column name> [ , ... ] )
    ADD FOREIGN KEY IF NOT EXISTS (col1, col2),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD FOREIGN KEY <index name> ( <column name> [ , ... ] )
--   REFERENCES ( <column name> [ , ... ] )
    ADD FOREIGN KEY index_name (col1, col2) REFERENCES (col1, col2),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD FOREIGN KEY IF NOT EXISTS <index name> ( <column name> [ , ... ] )
    ADD FOREIGN KEY IF NOT EXISTS index_name (col1, col2),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD CONSTRAINT FOREIGN KEY <index name> ( <column name> [ , ... ] )
    ADD CONSTRAINT FOREIGN KEY index_name (col1, col2),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD CONSTRAINT <constraint name> FOREIGN KEY <index name>
--   ( <column name> [ , ... ] ) REFERENCES ( <column name> [ , ... ] )
    ADD CONSTRAINT symbol FOREIGN KEY index_name (col1, col2) REFERENCES (col1, col2),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- ALTER TABLE <table name>
ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= ADD PRIMARY KEY ( <key part> [ , ... ] ) WITH PARSER <parser name>
    ADD PRIMARY KEY (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD CONSTRAINT PRIMARY KEY ( <key part> [ , ... ] )
--   WITH PARSER <parser name>
    ADD CONSTRAINT PRIMARY KEY (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD CONSTRAINT <constraint name> PRIMARY KEY ( <key part> [ , ... ] )
--   WITH PARSER <parser name>
    ADD CONSTRAINT symbol PRIMARY KEY (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= ADD CONSTRAINT <constraint name> PRIMARY KEY <index type>
--   ( <key part> [ , ... ] ) WITH PARSER <parser name>
    ADD CONSTRAINT symbol PRIMARY KEY USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- ALTER TABLE <table name>
ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= ADD UNIQUE INDEX <index name> <index type> ( <key part> [ , ... ] )
--   WITH PARSER <parser name>
    ADD UNIQUE INDEX index_name USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.clause.with
--                                                       ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.clause.with.sql
--                                                                         ^ meta.statement.alter.sql meta.table.sql - meta.clause.with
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

-- <alter option> ::= ADD UNIQUE KEY <index name> <index type> ( <key part> [ , ... ] )
--   WITH PARSER <parser name>
    ADD UNIQUE KEY index_name USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.clause.with
--                                                     ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.clause.with.sql
--                                                                       ^ meta.statement.alter.sql meta.table.sql - meta.clause.with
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

-- <alter option> ::= ADD CONSTRAINT UNIQUE KEY <index name> <index type>
--   ( <key part> [ , ... ] ) WITH PARSER <parser name>
    ADD CONSTRAINT UNIQUE KEY index_name USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.clause.with
--                                                                ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.clause.with.sql
--                                                                                  ^ meta.statement.alter.sql meta.table.sql - meta.clause.with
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

-- <alter option> ::= ADD CONSTRAINT <constraint name> UNIQUE KEY <index name> <index type>
--   ( <key part> [ , ... ] ) WITH PARSER <parser name>
    ADD CONSTRAINT symbol UNIQUE KEY index_name USING BTREE (col1, col2) WITH PARSER parser,
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.clause.with
--                                                                       ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.clause.with.sql
--                                                                                         ^ meta.statement.alter.sql meta.table.sql - meta.clause.with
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

-- <alter option> ::= ADD PARTITION ( <partition definition> )
    ADD PARTITION (
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^ keyword.other.ddl.sql
--                ^^ meta.group.partitions.sql
--                ^ punctuation.section.group.begin.sql
--
            partition1
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--          ^^^^^^^^^^ entity.name.struct.partition.sql
            VALUES LESS THAN MAXVALUE
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^^^^ keyword.operator.comparison.sql
--                      ^^^^ keyword.operator.comparison.sql
--                           ^^^^^^^^ constant.language.sql
    ),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^ meta.statement.alter.sql meta.table.sql
--  ^ punctuation.section.group.end.sql
--   ^ punctuation.separator.sequence.sql

-- <alter option> ::= ADD PARTITION IF NOT EXISTS ( <partition definition> )
    ADD PARTITION IF NOT EXISTS (partition1 DATA DIRECTORY '../dir'),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <period definition> ::= ADD PERIOD FOR SYSTEM_TIME ( <column name> , <column name> )
    ADD PERIOD FOR SYSTEM_TIME (start_column_name, end_column_name),
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <system versioning clause> ::= ADD SYSTEM VERSIONING
    ADD SYSTEM VERSIONING
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^ storage.modifier.sql
--             ^^^^^^^^^^ storage.modifier.sql

-- ALTER TABLE <table name>
ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= CHANGE <column name> <column name> <column definition> FIRST
    CHANGE old_col new_col INTEGER NOT NULL FIRST
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^ meta.column-name.sql
--                 ^^^^^^^ meta.column-name.sql
--                         ^^^^^^^ storage.type.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^^^^ constant.language.null.sql
--                                          ^^^^^ keyword.other.position.sql

-- <alter option> ::= CHANGE IF EXISTS <column name> <column name> <column definition>
--   AFTER <column name>
    CHANGE IF EXISTS old_col new_col INTEGER NOT NULL AFTER col
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= CHANGE COLUMN <column name> <column name> <column definition> FIRST
    CHANGE COLUMN old_col new_col INTEGER NOT NULL FIRST
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^ meta.column-name.sql
--                        ^^^^^^^ meta.column-name.sql
--                                ^^^^^^^ storage.type.sql
--                                        ^^^ keyword.operator.logical.sql
--                                            ^^^^ constant.language.null.sql
--                                                 ^^^^^ keyword.other.position.sql

-- <alter option> ::= CHANGE COLUMN IF EXISTS <column name> <column name> <column definition>
--   AFTER <column name>
    CHANGE COLUMN IF EXISTS old_col new_col INTEGER NOT NULL AFTER col
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- <alter option> ::= CHANGE COLUMN <column name> <column name> <enum type>
    CHANGE COLUMN old_col new_col ENUM('foo', 'bar')
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- ALTER TABLE <table name>
ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= MODIFY <column name> <column definition> FIRST
    MODIFY col_name INTEGER NOT NULL FIRST
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^ meta.column-name.sql
--                  ^^^^^^^ storage.type.sql
--                          ^^^ keyword.operator.logical.sql
--                              ^^^^ constant.language.null.sql
--                                   ^^^^^ keyword.other.position.sql

-- <alter option> ::= MODIFY IF EXISTS <column name> <column definition> AFTER <column name>
    MODIFY IF EXISTS col_name INTEGER NOT NULL AFTER col
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^^^^^^^ meta.column-name.sql
--                            ^^^^^^^ storage.type.sql
--                                    ^^^ keyword.operator.logical.sql
--                                        ^^^^ constant.language.null.sql
--                                             ^^^^^ keyword.other.position.sql
--                                                   ^^^ meta.column-name.sql

-- <alter option> ::= MODIFY COLUMN <column name> <column definition> FIRST
    MODIFY COLUMN col_name INTEGER NOT NULL FIRST
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^ meta.column-name.sql
--                         ^^^^^^^ storage.type.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^^^^ constant.language.null.sql
--                                          ^^^^^ keyword.other.position.sql

-- <alter option> ::= MODIFY COLUMN IF EXISTS <column name> <column definition>
--   AFTER <column name>
    MODIFY COLUMN IF EXISTS col_name INTEGER NOT NULL AFTER col
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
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

-- ALTER TABLE <table name>
ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= DROP <column name> RESTRICT
    DROP col_name RESTRICT
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^ meta.column-name.sql
--                ^^^^^^^^ keyword.other.ddl.sql

-- <alter option> ::= DROP IF EXISTS <column name> RESTRICT
    DROP IF EXISTS col_name RESTRICT
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^ keyword.control.conditional.if.sql
--          ^^^^^^ keyword.operator.logical.sql
--                 ^^^^^^^^ meta.column-name.sql
--                          ^^^^^^^^ keyword.other.ddl.sql

-- <alter option> ::= DROP COLUMN <column name> CASCADE
    DROP COLUMN col_name CASCADE
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^ meta.column-name.sql
--                       ^^^^^^^ keyword.other.ddl.sql

-- <alter option> ::= DROP COLUMN IF EXISTS <column name> CASCADE
    DROP COLUMN IF EXISTS col_name CASCADE
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ keyword.other.ddl.sql
--              ^^ keyword.control.conditional.if.sql
--                 ^^^^^^ keyword.operator.logical.sql
--                        ^^^^^^^^ meta.column-name.sql
--                                 ^^^^^^^ keyword.other.ddl.sql

-- <alter option> ::= DROP CONSTRAINT <constraint name>
    DROP CONSTRAINT constraint_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^^^^^^ meta.constraint-name.sql

-- <alter option> ::= DROP CONSTRAINT IF EXISTS <constraint name>
    DROP CONSTRAINT IF EXISTS constraint_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^^^^^^^^^^^^^^^ meta.constraint-name.sql

-- <alter option> ::= DROP INDEX <index name>
    DROP INDEX index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^ keyword.other.ddl.sql
--             ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= DROP INDEX IF EXISTS <index name>
    DROP INDEX IF EXISTS index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^^^^ keyword.operator.logical.sql
--                       ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= DROP KEY <index name>
    DROP KEY index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= DROP KEY IF EXISTS <index name>
    DROP KEY IF EXISTS index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ keyword.operator.logical.sql
--                     ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= DROP FOREIGN KEY <constraint name>
    DROP FOREIGN KEY index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= DROP FOREIGN KEY IF EXISTS <constraint name>
    DROP FOREIGN KEY IF EXISTS index_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^ keyword.control.conditional.if.sql
--                      ^^^^^^ keyword.operator.logical.sql
--                             ^^^^^^^^^^ meta.index-name.sql

-- <alter option> ::= DROP PRIMARY KEY
    DROP PRIMARY KEY
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql

-- <alter option> ::= DROP PARTITION <partition name>
    DROP PARTITION partition_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^^^^^ meta.partition-name.sql

-- <alter option> ::= DROP PARTITION IF EXISTS <partition name>
    DROP PARTITION IF EXISTS partition_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^ keyword.other.ddl.sql
--                 ^^ keyword.control.conditional.if.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^^^^^^^^^^^^^^ meta.partition-name.sql

-- <system versioning clause> ::= DROP SYSTEM VERSIONING
    DROP SYSTEM VERSIONING
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ storage.modifier.sql
--              ^^^^^^^^^^ storage.modifier.sql

-- ALTER TABLE <table name>
ALTER TABLE tbl_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= RENAME <table name>
    RENAME new_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= RENAME TO <table name>
    RENAME TO new_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^ keyword.other.ddl.sql
--            ^^^^^^^^ meta.table-name.sql

-- <alter option> ::= RENAME COLUMN <column name> TO <column name>
    RENAME COLUMN name TO new_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^ keyword.other.ddl.sql
--                ^^^^ meta.column-name.sql
--                     ^^ keyword.other.ddl.sql
--                        ^^^^^^^^ meta.column-name.sql

-- <alter option> ::= RENAME INDEX <index name> TO <index name>
    RENAME INDEX name TO new_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^ keyword.other.ddl.sql
--               ^^^^ meta.index-name.sql
--                    ^^ keyword.other.ddl.sql
--                       ^^^^^^^^ meta.index-name.sql

-- <alter option> ::= RENAME KEY <index name> TO <index name>
    RENAME KEY name TO new_name
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^ keyword.other.ddl.sql
--             ^^^^ meta.index-name.sql
--                  ^^ keyword.other.ddl.sql
--                     ^^^^^^^^ meta.index-name.sql

-- ALTER TABLE <table name> ALGORITHM = INPLACE
ALTER TABLE tbl_name ALGORITHM = INPLACE
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ meta.table-name.sql
--                   ^^^^^^^^^ keyword.other.ddl.sql
--                             ^ keyword.operator.assignment.sql
--                               ^^^^^^^ constant.language.sql

-- ALTER TABLE <table name> ADD UNIQUE ( <key part> )
ALTER TABLE t ADD UNIQUE (a);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                          ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.column-name.sql
--                         ^ punctuation.section.group.end.sql
--                          ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> MODIFY COLUMN <column name> <column definition> AFTER <column name> ,
--   ADD SYSTEM VERSIONING
ALTER TABLE t MODIFY COLUMN a INT UNSIGNED NOT NULL COMMENT 'x' AFTER b, ADD SYSTEM VERSIONING;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                                                            ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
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
--                                                                           ^^^^^^ storage.modifier.sql
--                                                                                  ^^^^^^^^^^ storage.modifier.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP SYSTEM VERSIONING
ALTER TABLE t DROP SYSTEM VERSIONING;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                  ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^ storage.modifier.sql
--                        ^^^^^^^^^^ storage.modifier.sql
--                                  ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ENGINE = <engine name> , ROW_FORMAT = <row format>
ALTER TABLE t ENGINE = InnoDB, ROW_FORMAT = COMPRESSED;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                    ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^^ variable.parameter.sql
--                   ^ keyword.operator.assignment.sql
--                     ^^^^^^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^^^^^^^ variable.parameter.sql
--                                        ^ keyword.operator.assignment.sql
--                                          ^^^^^^^^^^ constant.language.sql
--                                                    ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> LOCK = EXCLUSIVE , ALGORITHM = INSTANT
ALTER TABLE t LOCK = EXCLUSIVE, ALGORITHM = INSTANT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                 ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^ keyword.operator.assignment.sql
--                   ^^^^^^^^^ constant.language.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^^^^ keyword.other.ddl.sql
--                                        ^ keyword.operator.assignment.sql
--                                          ^^^^^^^ constant.language.sql
--                                                 ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> LOCK NONE , ALGORITHM COPY
ALTER TABLE t LOCK NONE, ALGORITHM COPY;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                     ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^ constant.language.null.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^^^^ keyword.other.ddl.sql
--                                 ^^^^ constant.language.sql
--                                     ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> CHECK ( <search condition> )
ALTER TABLE t ADD CONSTRAINT c1 CHECK (a > 0);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                           ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^ meta.constraint-name.sql
--                              ^^^^^ keyword.other.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^ meta.column-name.sql
--                                       ^ keyword.operator.comparison.sql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.section.group.end.sql
--                                           ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> PARTITION BY HASH ( <expression> ) PARTITIONS <unsigned integer>
ALTER TABLE t PARTITION BY HASH (a) PARTITIONS 4;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                              ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^^^^^ keyword.other.sql
--                      ^^ keyword.other.sql
--                         ^^^^ support.function.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^ meta.column-name.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^^^^^^^^^ keyword.other.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD CHECK ( <expression> )
ALTER TABLE t ADD CHECK (a > 0);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                             ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^ keyword.other.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^ meta.column-name.sql
--                         ^ keyword.operator.comparison.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.section.group.end.sql
--                             ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD FULLTEXT ( <key part> )
ALTER TABLE t ADD FULLTEXT (a);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                            ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^^ keyword.other.ddl.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^ meta.column-name.sql
--                           ^ punctuation.section.group.end.sql
--                            ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP CHECK <constraint name>
ALTER TABLE t DROP CHECK c1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                         ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^ keyword.other.ddl.sql
--                       ^^ meta.constraint-name.sql
--                         ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> RENAME AS <table name>
ALTER TABLE t RENAME AS t2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                        ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.ddl.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^ meta.table-name.sql
--                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> CHECK PARTITION ALL
ALTER TABLE t CHECK PARTITION ALL;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                               ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.sql
--                  ^^^^^^^^^ keyword.other.ddl.sql
--                            ^^^ constant.language.sql
--                               ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ANALYZE PARTITION <partition name> , <partition name>
ALTER TABLE t ANALYZE PARTITION p1, p2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                    ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^^^ keyword.other.sql
--                    ^^^^^^^^^ keyword.other.ddl.sql
--                              ^^ meta.partition-name.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^^ meta.partition-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP PARTITION <partition name> , <partition name>
ALTER TABLE t DROP PARTITION p1, p2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                 ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^ keyword.other.ddl.sql
--                           ^^ meta.partition-name.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^ meta.partition-name.sql
--                                 ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD COLUMN <column name> <data type> INVISIBLE FIRST
ALTER TABLE t ADD COLUMN c INT INVISIBLE FIRST;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                            ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^ meta.column-name.sql variable.other.member.declaration.sql
--                         ^^^ storage.type.sql
--                             ^^^^^^^^^ storage.modifier.sql
--                                       ^^^^^ keyword.other.position.sql
--                                            ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD FULLTEXT INDEX <index name> ( <key part> ) (split over lines)
ALTER TABLE t ADD
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
  FULLTEXT
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^^^^^^ keyword.other.ddl.sql
  INDEX i (a);
-- <- meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--           ^ - meta.statement
-- ^^^^ keyword.other.ddl.sql
--      ^ meta.index-name.sql
--        ^ punctuation.section.group.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.group.end.sql
--           ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD INDEX <index name> ( <column name> ) COMMENT <string literal>
--   INVISIBLE KEY_BLOCK_SIZE = <unsigned integer> WITH PARSER <parser name>
ALTER TABLE t ADD INDEX i (a) COMMENT 'x' INVISIBLE KEY_BLOCK_SIZE = 4 WITH PARSER ngram;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.table
-- ^^^ meta.statement.alter.sql - meta.clause.with - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.clause.with
--                                                                     ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.clause.with.sql
--                                                                                      ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^ meta.index-name.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^ meta.column-name.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^^^ variable.parameter.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^^^^^^^^^ storage.modifier.sql
--                                                  ^^^^^^^^^^^^^^ keyword.other.ddl.sql
--                                                                 ^ keyword.operator.assignment.sql
--                                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                     ^^^^ keyword.other.ddl.sql
--                                                                          ^^^^^^ keyword.other.ddl.sql
--                                                                                 ^^^^^ meta.other-name.sql
--                                                                                      ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> REMOVE PARTITIONING
ALTER TABLE t REMOVE PARTITIONING;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                               ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.sql
--                   ^^^^^^^^^^^^ keyword.other.ddl.sql
--                               ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DISCARD TABLESPACE
ALTER TABLE t DISCARD TABLESPACE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                              ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^^^ keyword.other.sql
--                    ^^^^^^^^^^ keyword.other.ddl.sql
--                              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER TABLESPACE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLESPACE <tablespace name> RENAME TO <tablespace name>
ALTER TABLESPACE ts RENAME TO ts2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^ meta.statement.alter.sql - meta.tablespace
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.tablespace.sql
--                               ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^^ keyword.other.ddl.sql
--               ^^ meta.other-name.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^^ keyword.other.ddl.sql
--                            ^^^ meta.other-name.sql
--                               ^ punctuation.terminator.statement.sql

-- ALTER UNDO TABLESPACE <tablespace name> SET INACTIVE
ALTER UNDO TABLESPACE ts SET INACTIVE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^^^^^^ meta.statement.alter.sql - meta.tablespace
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.tablespace.sql
--                                   ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^ keyword.other.ddl.sql
--                    ^^ meta.other-name.sql
--                       ^^^ keyword.other.ddl.sql
--                           ^^^^^^^^ constant.language.sql
--                                   ^ punctuation.terminator.statement.sql

-- ALTER UNDO TABLESPACE <tablespace name> SET ACTIVE
ALTER UNDO TABLESPACE ts SET ACTIVE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^^^^^^ meta.statement.alter.sql - meta.tablespace
--         ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.tablespace.sql
--                                 ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^ keyword.other.ddl.sql
--                    ^^ meta.other-name.sql
--                       ^^^ keyword.other.ddl.sql
--                           ^^^^^^ constant.language.sql
--                                 ^ punctuation.terminator.statement.sql

-- ALTER TABLESPACE <tablespace name> ADD DATAFILE <file name> INITIAL_SIZE = <value> WAIT
--   ENGINE = <engine name>
ALTER TABLESPACE ts ADD DATAFILE 'ts2.dat' INITIAL_SIZE = 4M WAIT ENGINE = NDB;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^ meta.statement.alter.sql - meta.tablespace
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.tablespace.sql
--                                                                            ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^^ keyword.other.ddl.sql
--               ^^ meta.other-name.sql
--                  ^^^ keyword.other.ddl.sql
--                      ^^^^^^^^ keyword.other.ddl.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^^^^^^^^^^ variable.parameter.sql
--                                                      ^ keyword.operator.assignment.sql
--                                                           ^^^^ storage.modifier.sql
--                                                                ^^^^^^ variable.parameter.sql
--                                                                       ^ keyword.operator.assignment.sql
--                                                                            ^ punctuation.terminator.statement.sql

-- ALTER TABLESPACE <tablespace name> DROP DATAFILE <file name> ENGINE <engine name>
ALTER TABLESPACE ts DROP DATAFILE 'ts2.dat' ENGINE NDB;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^ meta.statement.alter.sql - meta.tablespace
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.tablespace.sql
--                                                    ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^^ keyword.other.ddl.sql
--               ^^ meta.other-name.sql
--                  ^^^^ keyword.other.ddl.sql
--                       ^^^^^^^^ keyword.other.ddl.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^^^^^^ variable.parameter.sql
--                                                    ^ punctuation.terminator.statement.sql

-- ALTER TABLESPACE <tablespace name> AUTOEXTEND_SIZE = <value> ENCRYPTION 'N'
ALTER TABLESPACE ts AUTOEXTEND_SIZE = 4M ENCRYPTION 'N';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^ meta.statement.alter.sql - meta.tablespace
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.tablespace.sql
--                                                     ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^^ keyword.other.ddl.sql
--               ^^ meta.other-name.sql
--                  ^^^^^^^^^^^^^^^ variable.parameter.sql
--                                  ^ keyword.operator.assignment.sql
--                                       ^^^^^^^^^^ variable.parameter.sql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                   ^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.terminator.statement.sql

-- ALTER TABLESPACE <tablespace name> RENAME TO <tablespace name> (unterminated)
-- SELECT <value> ;
ALTER TABLESPACE ts RENAME TO ts2
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^ meta.statement.alter.sql - meta.tablespace
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.tablespace.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^^ keyword.other.ddl.sql
--               ^^ meta.other-name.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^^ keyword.other.ddl.sql
--                            ^^^ meta.other-name.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.tablespace
-- ^^^^^ meta.statement.select.sql - meta.tablespace
--      ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql

-- ALTER TABLESPACE <tablespace name> ENGINE <engine name> (unterminated)
-- DROP TABLE <table name> ;
ALTER TABLESPACE ts ENGINE NDB
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table - meta.tablespace
-- ^^^ meta.statement.alter.sql - meta.table - meta.tablespace
--    ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.tablespace.sql - meta.table
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^^ keyword.other.ddl.sql
--               ^^ meta.other-name.sql
--                  ^^^^^^ variable.parameter.sql
DROP TABLE t;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table - meta.tablespace
-- ^^ meta.statement.drop.sql - meta.table - meta.tablespace
--   ^^^^^^^ meta.statement.drop.sql meta.table.sql - meta.tablespace
--          ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.table-name.sql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER TRANSFORM statements
-- ----------------------------------------------------------------------------

-- ALTER TRANSFORM FOR <type name> <group name> ( DROP ( <transform kind> ) ) (no MySQL statement)
ALTER TRANSFORM FOR t g (DROP (TO SQL));
--    ^^^^^^^^^ - keyword.other.ddl - meta.transform
--                  ^ - meta.transform - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER TRIGGER statements
-- ----------------------------------------------------------------------------

-- ALTER TRIGGER <trigger name> (no MySQL statement)
ALTER TRIGGER x;
--    ^^^^^^^ - keyword.other.ddl
--            ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER TYPE statements
-- ----------------------------------------------------------------------------

-- ALTER TYPE <type name> ADD ATTRIBUTE <attribute definition> (no MySQL statement)
ALTER TYPE t ADD ATTRIBUTE a int;
--    ^^^^ - keyword.other.ddl - meta.type
--         ^ - meta.type - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER USER statements
-- ----------------------------------------------------------------------------

-- ALTER <definer clause> EVENT <event name>
ALTER DEFINER = user@host EVENT event_name
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.event
--                        ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.event.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^ variable.parameter.definer.sql
--            ^ keyword.operator.assignment.sql
--              ^^^^^^^^^ meta.role-name.sql
--                  ^ punctuation.accessor.at.sql
--                        ^^^^^ keyword.other.ddl.sql
--                              ^^^^^^^^^^ meta.event-name.sql

-- ALTER USER IF EXISTS <account name> [ <authentication option> ] , ... <tls requirement>
--   <user resource clause> <account lock option> <password option>
ALTER USER IF EXISTS
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
    user1,
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^ meta.role-name.sql
--       ^ punctuation.separator.sequence.sql

-- <account name> IDENTIFIED BY <string literal>
    user2 IDENTIFIED BY 'password',
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^ meta.role-name.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^ keyword.other.ddl.sql
--                      ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                ^ punctuation.separator.sequence.sql

-- <account name> IDENTIFIED BY PASSWORD <string literal>
    user3 IDENTIFIED BY PASSWORD 'password_hash',
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^ meta.role-name.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^ keyword.other.ddl.sql
--                      ^^^^^^^^ storage.modifier.sql
--                               ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                              ^ punctuation.separator.sequence.sql

-- <account name> IDENTIFIED VIA <authentication rule> , ...
    user4 IDENTIFIED VIA
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^ meta.role-name.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^^ keyword.other.ddl.sql

-- <authentication rule> ::= <authentication plugin>
        auth_plugin1,
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                  ^ punctuation.separator.sequence.sql

-- <authentication rule> ::= <authentication plugin> AS <string literal>
        auth_plugin2 AS 'auth_string',
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ punctuation.separator.sequence.sql

-- <authentication rule> ::= <authentication plugin> USING <string literal>
        auth_plugin3 USING 'auth_string',
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^^^^ keyword.other.ddl.sql
--                         ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ punctuation.separator.sequence.sql

-- <authentication rule> ::= <authentication plugin> AS PASSWORD ( <string literal> )
        auth_plugin4 AS PASSWORD('password')
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                      ^^^^^^^^ support.function.sql
--                              ^^^^^^^^^^^^ meta.group.sql
--                              ^ punctuation.section.arguments.begin.sql
--                               ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ punctuation.section.arguments.end.sql

-- <tls requirement> ::= REQUIRE NONE
    REQUIRE NONE
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^ constant.language.null.sql

-- <tls requirement> ::= REQUIRE <tls option> AND <tls option> <tls option> AND <tls option>
    REQUIRE SSL AND CIPHER 'ciphername' X509 AND SUBJECT 'subject'
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^ constant.language.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ constant.language.sql
--                         ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^^^^ constant.language.sql
--                                           ^^^ keyword.operator.logical.sql
--                                               ^^^^^^^ constant.language.sql
--                                                       ^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- <user resource clause> ::= WITH MAX_QUERIES_PER_HOUR <count>
    WITH MAX_QUERIES_PER_HOUR 5
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <user resource clause> ::= WITH MAX_UPDATES_PER_HOUR <count>
    WITH MAX_UPDATES_PER_HOUR 5
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <user resource clause> ::= WITH MAX_CONNECTIONS_PER_HOUR <count>
    WITH MAX_CONNECTIONS_PER_HOUR 5
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <user resource clause> ::= WITH MAX_USER_CONNECTIONS <count>
    WITH MAX_USER_CONNECTIONS 5
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <user resource clause> ::= WITH MAX_STATEMENT_TIME <time>
    WITH MAX_STATEMENT_TIME 5
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^ constant.language.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <account lock option> ::= ACCOUNT LOCK
    ACCOUNT LOCK
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^ constant.language.sql

-- <account lock option> ::= ACCOUNT UNLOCK
    ACCOUNT UNLOCK
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^^^ constant.language.sql

-- <password option> ::= PASSWORD EXPIRE DEFAULT
    PASSWORD EXPIRE DEFAULT
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^ constant.language.default.sql

-- <password option> ::= PASSWORD EXPIRE NEVER
    PASSWORD EXPIRE NEVER
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ constant.language.sql

-- <password option> ::= PASSWORD EXPIRE INTERVAL <unsigned integer> DAY
    PASSWORD EXPIRE INTERVAL 5 DAY
-- <- meta.statement.alter.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^ storage.type.interval.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^^ keyword.other.unit.sql

-- ALTER USER <account name> DEFAULT ROLE <role name> , <role name>
ALTER USER u DEFAULT ROLE r1, r2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                              ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                   ^^^^ meta.role.sql keyword.other.ddl.sql
--                        ^^ meta.role.sql meta.role-name.sql
--                          ^ meta.role.sql punctuation.separator.sequence.sql
--                            ^^ meta.role.sql meta.role-name.sql
--                              ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> DEFAULT ROLE ALL
ALTER USER u DEFAULT ROLE ALL;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                           ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                   ^^^^ meta.role.sql keyword.other.ddl.sql
--                        ^^^ meta.role.sql constant.language.sql
--                           ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> IDENTIFIED WITH <authentication plugin> BY RANDOM PASSWORD
ALTER USER u IDENTIFIED WITH caching_sha2_password BY RANDOM PASSWORD;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.role
-- ^^^ meta.statement.alter.sql - meta.clause.with - meta.role
--    ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.clause.with
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql meta.clause.with.sql
--                                                ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.clause.with
--                                                                   ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                      ^^^^ meta.role.sql keyword.other.ddl.sql
--                           ^^^^^^^^^^^^^^^^^^^^^ meta.role.sql meta.other-name.sql
--                                                 ^^ meta.role.sql keyword.other.ddl.sql
--                                                    ^^^^^^ meta.role.sql storage.modifier.mysql
--                                                           ^^^^^^^^ meta.role.sql storage.modifier.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> IDENTIFIED BY RANDOM PASSWORD
ALTER USER u IDENTIFIED BY RANDOM PASSWORD;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                        ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                      ^^ meta.role.sql keyword.other.ddl.sql
--                         ^^^^^^ meta.role.sql storage.modifier.mysql
--                                ^^^^^^^^ meta.role.sql storage.modifier.sql
--                                        ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> PASSWORD HISTORY <unsigned integer>
--   PASSWORD REUSE INTERVAL <unsigned integer> DAY COMMENT <string literal>
ALTER USER u PASSWORD HISTORY 5 PASSWORD REUSE INTERVAL 30 DAY COMMENT 'x';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                                                        ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                    ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                            ^ meta.role.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                       ^^^^^ meta.role.sql keyword.other.ddl.sql
--                                             ^^^^^^^^ meta.role.sql storage.type.interval.sql
--                                                      ^^ meta.role.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^^^ meta.role.sql keyword.other.unit.sql
--                                                             ^^^^^^^ meta.role.sql variable.parameter.sql
--                                                                     ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                      ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                                                                       ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> ATTRIBUTE <string literal>
ALTER USER u ATTRIBUTE '{}';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                         ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^^ meta.role.sql variable.parameter.sql
--                     ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^ meta.role.sql meta.string.sql string.quoted.single.sql
--                        ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> REQUIRE ISSUER <string literal>
ALTER USER u REQUIRE ISSUER 'i';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                             ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                   ^^^^^^ meta.role.sql constant.language.sql
--                          ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                            ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> IDENTIFIED BY <string literal> REQUIRE ISSUER <string literal> AND SUBJECT <string literal>
ALTER USER u IDENTIFIED BY 'x' REQUIRE ISSUER 'i' AND SUBJECT 's';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                                               ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                      ^^ meta.role.sql keyword.other.ddl.sql
--                         ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                           ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                     ^^^^^^ meta.role.sql constant.language.sql
--                                            ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                             ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                                              ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^^^ meta.role.sql keyword.operator.logical.sql
--                                                    ^^^^^^^ meta.role.sql constant.language.sql
--                                                            ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                             ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                                                              ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                               ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> IDENTIFIED BY <string literal> PASSWORD EXPIRE
ALTER USER u IDENTIFIED BY 'x' PASSWORD EXPIRE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                            ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                      ^^ meta.role.sql keyword.other.ddl.sql
--                         ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                           ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                      ^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                            ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> IDENTIFIED BY <string literal> REPLACE <string literal> RETAIN CURRENT PASSWORD
ALTER USER u IDENTIFIED BY 'x' REPLACE 'y' RETAIN CURRENT PASSWORD;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                                                ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                      ^^ meta.role.sql keyword.other.ddl.sql
--                         ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                           ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                     ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                                       ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                                ^^^^^^^ meta.role.sql storage.modifier.mysql
--                                                        ^^^^^^^^ meta.role.sql storage.modifier.mysql
--                                                                ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> PASSWORD REQUIRE CURRENT OPTIONAL
ALTER USER u PASSWORD REQUIRE CURRENT OPTIONAL;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                            ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                    ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                            ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                    ^^^^^^^^ meta.role.sql constant.language.sql
--                                            ^ punctuation.terminator.statement.sql

-- ALTER USER <account name> PASSWORD REQUIRE CURRENT DEFAULT
ALTER USER u PASSWORD REQUIRE CURRENT DEFAULT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                           ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ meta.role.sql keyword.other.ddl.sql
--         ^ meta.role.sql meta.role-name.sql
--           ^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                    ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                            ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                    ^^^^^^^ meta.role.sql constant.language.default.sql
--                                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER VIEW statements
-- ----------------------------------------------------------------------------

-- ALTER ALGORITHM = TEMPTABLE <definer clause> <sql security clause> VIEW <view name>
--   AS <query expression>
ALTER ALGORITHM = TEMPTABLE DEFINER = CURRENT_USER SQL SECURITY INVOKER VIEW v AS SELECT a FROM t;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.statement.select - meta.view
--                                                                      ^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                                                                                ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                                                                               ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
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
--                                                                                ^^^^^^ keyword.other.verb.dml.sql
--                                                                                       ^ meta.column-name.sql
--                                                                                         ^^^^ keyword.other.dml.sql
--                                                                                              ^ meta.table-name.sql
--                                                                                               ^ punctuation.terminator.statement.sql

-- ALTER VIEW <view name> AS <query expression>
ALTER VIEW v AS SELECT 1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^ meta.statement.alter.sql meta.view.sql
--              ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                      ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^ meta.other-name.sql
--           ^^ keyword.operator.assignment.as.sql
--              ^^^^^^ keyword.other.verb.dml.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ punctuation.terminator.statement.sql

-- ALTER VIEW <view name> AS <query expression> WITH CHECK OPTION
ALTER VIEW v AS SELECT 1 WITH CHECK OPTION;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^ meta.statement.alter.sql meta.view.sql
--              ^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                       ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.clause.with.sql
--                                        ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^ meta.other-name.sql
--           ^^ keyword.operator.assignment.as.sql
--              ^^^^^^ keyword.other.verb.dml.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^^^^ keyword.other.sql
--                            ^^^^^ storage.modifier.sql
--                                  ^^^^^^ storage.modifier.sql
--                                        ^ punctuation.terminator.statement.sql

-- ALTER ALGORITHM = UNDEFINED VIEW <view name> AS <query expression> WITH LOCAL CHECK OPTION
ALTER ALGORITHM = UNDEFINED VIEW v AS SELECT 1 WITH LOCAL CHECK OPTION;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.view
--                          ^^^^^^^^^^ meta.statement.alter.sql meta.view.sql
--                                    ^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                             ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.clause.with.sql
--                                                                    ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^ keyword.other.mysql
--              ^ keyword.operator.assignment.sql
--                ^^^^^^^^^ constant.language.sql
--                          ^^^^ keyword.other.ddl.sql
--                               ^ meta.other-name.sql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^^^^^^ keyword.other.verb.dml.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^^ keyword.other.sql
--                                                  ^^^^^ storage.modifier.sql
--                                                        ^^^^^ storage.modifier.sql
--                                                              ^^^^^^ storage.modifier.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- ALTER VIEW <view name> ( <column name> , <column name> ) AS <query expression> WITH CASCADED CHECK OPTION
ALTER VIEW v (a, b) AS SELECT 1, 2 WITH CASCADED CHECK OPTION;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.view
-- ^^^ meta.statement.alter.sql - meta.statement.select - meta.view
--    ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                     ^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql - meta.clause.with
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.clause.with.sql - meta.statement.select
--                                                           ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^ meta.other-name.sql
--           ^ punctuation.section.group.begin.sql
--            ^ meta.column-name.sql variable.other.member.declaration.sql
--             ^ punctuation.separator.sequence.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^ punctuation.section.group.end.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^^^^^^ keyword.other.verb.dml.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^^^^ keyword.other.sql
--                                      ^^^^^^^^ storage.modifier.sql
--                                               ^^^^^ storage.modifier.sql
--                                                     ^^^^^^ storage.modifier.sql
--                                                           ^ punctuation.terminator.statement.sql

-- ALTER DEFINER = <account name> SQL SECURITY INVOKER VIEW <view name> AS <query expression>
ALTER DEFINER = admin@localhost SQL SECURITY INVOKER VIEW v AS SELECT 1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.statement.select - meta.view
--                                                   ^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                                                             ^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                                                     ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^^^^ variable.parameter.definer.sql
--            ^ keyword.operator.assignment.sql
--              ^^^^^ meta.role-name.sql
--                   ^ meta.role-name.sql punctuation.accessor.at.sql
--                    ^^^^^^^^^ meta.role-name.sql
--                              ^^^ storage.modifier.sql
--                                  ^^^^^^^^ storage.modifier.sql
--                                           ^^^^^^^ constant.language.user.sql
--                                                   ^^^^ keyword.other.ddl.sql
--                                                        ^ meta.other-name.sql
--                                                          ^^ keyword.operator.assignment.as.sql
--                                                             ^^^^^^ keyword.other.verb.dml.sql
--                                                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- BEGIN statements
-- ----------------------------------------------------------------------------

-- BEGIN WORK
BEGIN WORK;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^ meta.statement.transaction.sql
--        ^ - meta.statement
-- ^^ keyword.other.verb.tcl.sql
--    ^^^^ keyword.other.luw.sql
--        ^ punctuation.terminator.statement.sql

-- BEGIN
BEGIN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^ meta.statement.transaction.sql
--   ^ - meta.statement
-- ^^ keyword.other.verb.tcl.sql
--   ^ punctuation.terminator.statement.sql

-- BEGIN WORK (split over lines)
BEGIN
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^ meta.statement.transaction.sql
-- ^^ keyword.other.verb.tcl.sql
  WORK;
-- <- meta.statement.transaction.sql
-- ^^^ meta.statement.transaction.sql
--    ^ - meta.statement
-- ^^^ keyword.other.luw.sql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CALL statements
-- ----------------------------------------------------------------------------

-- CALL <procedure name> ( <expression> , <user variable> )
CALL p(1, @x);
-- <- meta.statement.call.sql keyword.other.verb.control.sql
-- ^^^^^^^^^^ meta.statement.call.sql
--           ^ - meta.statement
-- ^ keyword.other.verb.control.sql
--   ^ support.function.sql
--    ^ punctuation.section.arguments.begin.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.separator.arguments.sql
--        ^ variable.other.sql punctuation.definition.variable.sql
--         ^ variable.other.sql
--          ^ punctuation.section.arguments.end.sql
--           ^ punctuation.terminator.statement.sql

-- CALL <procedure name>
CALL p;
-- <- meta.statement.call.sql keyword.other.verb.control.sql
-- ^^^ meta.statement.call.sql
--    ^ - meta.statement
-- ^ keyword.other.verb.control.sql
--   ^ support.function.sql
--    ^ punctuation.terminator.statement.sql

-- CALL <database name> . <procedure name> ( <expression> )
CALL db.p(1);
-- <- meta.statement.call.sql keyword.other.verb.control.sql
-- ^^^^^^^^^ meta.statement.call.sql
--          ^ - meta.statement
-- ^ keyword.other.verb.control.sql
--     ^ punctuation.accessor.dot.sql
--      ^ support.function.sql
--       ^ punctuation.section.arguments.begin.sql
--        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^ punctuation.section.arguments.end.sql
--          ^ punctuation.terminator.statement.sql

-- CALL <routine name> <comment> ( <argument> )
CALL p # c
-- ^^^^^^^^ meta.statement.call.sql
--   ^ meta.function-call.sql support.function.sql
--     ^^^ comment.line.number-sign.sql - meta.function-call
   (1);
-- ^^^ meta.function-call.sql meta.group.sql
-- ^ punctuation.section.arguments.begin.sql
--  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--   ^ punctuation.section.arguments.end.sql
--    ^ punctuation.terminator.statement.sql - meta.statement

-- ----------------------------------------------------------------------------
-- CHANGE statements
-- ----------------------------------------------------------------------------

-- CHANGE REPLICATION SOURCE TO <replication source option> , ... <channel option>
CHANGE REPLICATION SOURCE TO SOURCE_HOST = 'h', SOURCE_PORT = 3306 FOR CHANNEL 'c';
-- <- meta.statement.change.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.change.sql
--                                                                                ^ - meta.statement
-- ^^^ keyword.other.verb.admin.sql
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

-- CHANGE REPLICATION FILTER <replication filter>
CHANGE REPLICATION FILTER REPLICATE_DO_DB = (db1, db2);
-- <- meta.statement.change.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.change.sql
--                                                    ^ - meta.statement
-- ^^^ keyword.other.verb.admin.sql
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

-- CHANGE REPLICATION SOURCE TO <replication source option>
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION = 1;
-- <- meta.statement.change.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.change.sql
--                                                   ^ - meta.statement
-- ^^^ keyword.other.verb.admin.sql
--     ^^^^^^^^^^^ keyword.other.mysql
--                 ^^^^^^ keyword.other.mysql
--                        ^^ keyword.other.mysql
--                           ^^^^^^^^^^^^^^^^^^^^ variable.parameter.replication.mysql
--                                                ^ keyword.operator.assignment.sql
--                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                   ^ punctuation.terminator.statement.sql

-- CHANGE REPLICATION FILTER <replication filter> , <replication filter> <channel option>
CHANGE REPLICATION FILTER REPLICATE_DO_DB = (), REPLICATE_IGNORE_DB = (db3) FOR CHANNEL 'c';
-- <- meta.statement.change.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.change.sql
--                                                                                         ^ - meta.statement
-- ^^^ keyword.other.verb.admin.sql
--     ^^^^^^^^^^^ keyword.other.mysql
--                 ^^^^^^ keyword.other.mysql
--                        ^^^^^^^^^^^^^^^ variable.parameter.replication.mysql
--                                        ^ keyword.operator.assignment.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^^^^^^^^^^^^^^^^^ variable.parameter.replication.mysql
--                                                                  ^ keyword.operator.assignment.sql
--                                                                    ^ punctuation.section.group.begin.sql
--                                                                     ^^^ meta.column-name.sql
--                                                                        ^ punctuation.section.group.end.sql
--                                                                          ^^^ keyword.other.mysql
--                                                                              ^^^^^^^ keyword.other.mysql
--                                                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                       ^ meta.string.sql string.quoted.single.sql
--                                                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CLONE statements
-- ----------------------------------------------------------------------------

-- CLONE INSTANCE FROM <account name> : <port number> IDENTIFIED BY <string literal>
--   DATA DIRECTORY = <string literal>
CLONE INSTANCE FROM 'user'@'host':3306 IDENTIFIED BY 'pw' DATA DIRECTORY = '/clone';
-- <- meta.statement.clone.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.clone.sql
--                                                                                 ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^^ keyword.other.mysql
--             ^^^^ keyword.other.mysql
--                  ^ meta.role-name.sql punctuation.definition.identifier.begin.sql
--                   ^^^^ meta.role-name.sql
--                       ^ meta.role-name.sql punctuation.definition.identifier.end.sql
--                        ^ meta.role-name.sql punctuation.accessor.at.sql
--                         ^ meta.role-name.sql punctuation.definition.identifier.begin.sql
--                          ^^^^ meta.role-name.sql
--                              ^ meta.role-name.sql punctuation.definition.identifier.end.sql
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

-- CLONE LOCAL DATA DIRECTORY = <string literal>
CLONE LOCAL DATA DIRECTORY = '/var/lib/clone';
-- <- meta.statement.clone.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.clone.sql
--                                           ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^ keyword.other.mysql
--          ^^^^ keyword.other.mysql
--               ^^^^^^^^^ keyword.other.mysql
--                         ^ keyword.operator.assignment.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^ meta.string.sql string.quoted.single.sql
--                             ^^^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql
--                                 ^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql
--                                     ^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^ punctuation.terminator.statement.sql

-- CLONE LOCAL DATA DIRECTORY <string literal>
CLONE LOCAL DATA DIRECTORY '/var/lib/clone';
-- <- meta.statement.clone.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.clone.sql
--                                         ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^ keyword.other.mysql
--          ^^^^ keyword.other.mysql
--               ^^^^^^^^^ keyword.other.mysql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^ meta.string.sql string.quoted.single.sql
--                           ^^^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql
--                               ^^^ meta.string.sql string.quoted.single.sql
--                                  ^ meta.string.sql string.quoted.single.sql
--                                   ^^^^^ meta.string.sql string.quoted.single.sql
--                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^ punctuation.terminator.statement.sql

-- CLONE INSTANCE FROM <account name> : <port number> IDENTIFIED BY <string literal>
--   DATA DIRECTORY <string literal> REQUIRE NO SSL
CLONE INSTANCE FROM u@h:3306 IDENTIFIED BY 'pw' DATA DIRECTORY '/clone' REQUIRE NO SSL;
-- <- meta.statement.clone.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.clone.sql
--                                                                                    ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^^ keyword.other.mysql
--             ^^^^ keyword.other.mysql
--                  ^ meta.role-name.sql
--                   ^ meta.role-name.sql punctuation.accessor.at.sql
--                    ^ meta.role-name.sql
--                     ^ punctuation.separator.port.mysql
--                      ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^^^^^^^^^^ keyword.other.mysql
--                                      ^^ keyword.other.mysql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                          ^^ meta.string.sql string.quoted.single.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                              ^^^^ keyword.other.mysql
--                                                   ^^^^^^^^^ keyword.other.mysql
--                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                              ^ meta.string.sql string.quoted.single.sql
--                                                               ^^^^^ meta.string.sql string.quoted.single.sql
--                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                      ^^^^^^^ keyword.other.mysql
--                                                                              ^^ keyword.other.mysql
--                                                                                 ^^^ keyword.other.mysql
--                                                                                    ^ punctuation.terminator.statement.sql

-- CLONE INSTANCE FROM <account name> : <port number> IDENTIFIED BY <string literal> REQUIRE SSL
CLONE INSTANCE FROM 'u'@'h':3306 IDENTIFIED BY 'pw' REQUIRE SSL;
-- <- meta.statement.clone.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.clone.sql
--                                                             ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^^ keyword.other.mysql
--             ^^^^ keyword.other.mysql
--                  ^ meta.role-name.sql punctuation.definition.identifier.begin.sql
--                   ^ meta.role-name.sql
--                    ^ meta.role-name.sql punctuation.definition.identifier.end.sql
--                     ^ meta.role-name.sql punctuation.accessor.at.sql
--                      ^ meta.role-name.sql punctuation.definition.identifier.begin.sql
--                       ^ meta.role-name.sql
--                        ^ meta.role-name.sql punctuation.definition.identifier.end.sql
--                         ^ punctuation.separator.port.mysql
--                          ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^^^^^^^^^^ keyword.other.mysql
--                                          ^^ keyword.other.mysql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^^^^^^^ keyword.other.mysql
--                                                          ^^^ keyword.other.mysql
--                                                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- COMMIT statements
-- ----------------------------------------------------------------------------

-- COMMIT
COMMIT;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^ meta.statement.transaction.sql
--    ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--    ^ punctuation.terminator.statement.sql
-- UNLOCK TABLES
UNLOCK TABLES;
-- <- meta.statement.lock.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^ meta.statement.lock.sql
--           ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--     ^^^^^^ keyword.context.resource.mysql
--           ^ punctuation.terminator.statement.sql

-- COMMIT WORK
COMMIT WORK;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^ meta.statement.transaction.sql
--         ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--     ^^^^ keyword.other.luw.sql
--         ^ punctuation.terminator.statement.sql

-- COMMIT AND CHAIN RELEASE
COMMIT AND CHAIN RELEASE;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                      ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--     ^^^ keyword.other.luw.sql
--         ^^^^^ keyword.other.luw.sql
--               ^^^^^^^ keyword.other.luw.sql
--                      ^ punctuation.terminator.statement.sql

-- COMMIT WORK AND NO CHAIN NO RELEASE
COMMIT WORK AND NO CHAIN NO RELEASE;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                                 ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--     ^^^^ keyword.other.luw.sql
--          ^^^ keyword.other.luw.sql
--              ^^ keyword.other.luw.sql
--                 ^^^^^ keyword.other.luw.sql
--                       ^^ keyword.other.luw.sql
--                          ^^^^^^^ keyword.other.luw.sql
--                                 ^ punctuation.terminator.statement.sql

-- COMMIT NO RELEASE
COMMIT NO RELEASE;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^ meta.statement.transaction.sql
--               ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--     ^^ keyword.other.luw.sql
--        ^^^^^^^ keyword.other.luw.sql
--               ^ punctuation.terminator.statement.sql

-- COMMIT AND NO CHAIN RELEASE (split over lines)
COMMIT
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^ meta.statement.transaction.sql
-- ^^^ keyword.other.verb.tcl.sql
  AND
-- <- meta.statement.transaction.sql
-- ^^ meta.statement.transaction.sql
-- ^^ keyword.other.luw.sql
  NO
-- <- meta.statement.transaction.sql
-- ^ meta.statement.transaction.sql
-- ^ keyword.other.luw.sql
  CHAIN
-- <- meta.statement.transaction.sql
-- ^^^^ meta.statement.transaction.sql
-- ^^^^ keyword.other.luw.sql
  RELEASE;
-- <- meta.statement.transaction.sql
-- ^^^^^^ meta.statement.transaction.sql
--       ^ - meta.statement
-- ^^^^^^ keyword.other.luw.sql
--       ^ punctuation.terminator.statement.sql

-- COMMIT AND CHAIN RELEASE (unterminated, ends before the next statement)
COMMIT AND CHAIN RELEASE
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
-- ^^^ keyword.other.verb.tcl.sql
--     ^^^ keyword.other.luw.sql
--         ^^^^^ keyword.other.luw.sql
--               ^^^^^^^ keyword.other.luw.sql
FLUSH TABLES;
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^ meta.statement.flush.sql
--          ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^ keyword.other.mysql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE ASSERTION statements
-- ----------------------------------------------------------------------------

-- CREATE ASSERTION <constraint name> CHECK ( <search condition> ) (no MySQL statement)
CREATE ASSERTION a CHECK (1 = 1);
--     ^^^^^^^^^ - keyword.other.ddl
--               ^ - entity.name

-- ----------------------------------------------------------------------------
-- CREATE CAST statements
-- ----------------------------------------------------------------------------

-- CREATE CAST ( <source data type> AS <target data type> ) WITH FUNCTION <function name> ( <data type> ) (no MySQL statement)
CREATE CAST (int AS text) WITH FUNCTION f (int);
--     ^^^^ - keyword.other.ddl - meta.cast

-- ----------------------------------------------------------------------------
-- CREATE CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- CREATE CHARACTER SET <character set name> (no MySQL statement)
CREATE CHARACTER SET x;
--     ^^^^^^^^^^^^^ - keyword.other.ddl - meta.character-set
--                   ^ - meta.other-name - entity.name - meta.character-set

-- ----------------------------------------------------------------------------
-- CREATE COLLATION statements
-- ----------------------------------------------------------------------------

-- CREATE COLLATION <collation name> FROM <existing collation name> (no MySQL statement)
CREATE COLLATION c FROM "C";
--     ^^^^^^^^^ - keyword.other.ddl - meta.collation
--               ^ - meta.collation - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE CONVERSION statements
-- ----------------------------------------------------------------------------

-- CREATE CONVERSION <conversion name> (no MySQL statement)
CREATE CONVERSION x;
--     ^^^^^^^^^^ - keyword.other.ddl
--                ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE DATABASE statements
-- ----------------------------------------------------------------------------

-- CREATE DATABASE <database name>
CREATE DATABASE db_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.database - meta.schema
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^ entity.name.struct.database.sql

-- CREATE DATABASE IF NOT EXISTS <database name>
CREATE DATABASE IF NOT EXISTS db_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.database - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^ keyword.control.conditional.if.sql
--                 ^^^ keyword.operator.logical.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^^^^^^^ entity.name.struct.database.sql

-- CREATE OR REPLACE DATABASE <database name>
CREATE OR REPLACE DATABASE db_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.database - meta.schema
--                ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.verb.ddl.sql
--                ^^^^^^^^ keyword.other.ddl.sql
--                         ^^^^^^^ entity.name.struct.database.sql

-- CREATE DATABASE IF NOT EXISTS <database name> CHARACTER SET <character set name>
CREATE DATABASE IF NOT EXISTS d CHARACTER SET utf8mb4;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                                                   ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^ keyword.control.conditional.if.sql
--                 ^^^ keyword.operator.logical.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^ entity.name.struct.database.sql
--                              ^^^^^^^^^ variable.parameter.database.sql
--                                        ^^^ variable.parameter.database.sql
--                                            ^^^^^^^ string.unquoted.sql
--                                                   ^ punctuation.terminator.statement.sql

-- CREATE DATABASE <database name> COLLATE <collation name> DEFAULT ENCRYPTION 'Y'
CREATE DATABASE d COLLATE utf8mb4_bin DEFAULT ENCRYPTION 'Y';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                                                          ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.database.sql
--                ^^^^^^^ variable.parameter.database.sql
--                        ^^^^^^^^^^^ string.unquoted.sql
--                                    ^^^^^^^ variable.parameter.database.sql
--                                            ^^^^^^^^^^ variable.parameter.database.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                        ^ meta.string.sql string.quoted.single.sql
--                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE DOMAIN statements
-- ----------------------------------------------------------------------------

-- CREATE DOMAIN <domain name> AS <data type> (no MySQL statement)
CREATE DOMAIN d AS int;
--     ^^^^^^ - keyword.other.ddl - meta.domain
--            ^ - meta.domain - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE EVENT statements
-- ----------------------------------------------------------------------------

-- CREATE EVENT <event name>
CREATE EVENT event_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^^ meta.statement.create.sql - meta.event
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.event.sql

-- CREATE EVENT IF NOT EXISTS <event name>
CREATE EVENT IF NOT EXISTS event_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^^ meta.statement.create.sql - meta.event
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^ entity.name.event.sql

-- CREATE EVENT <event name> ON SCHEDULE AT <timestamp> + INTERVAL <interval> ...
CREATE EVENT event_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^^ meta.statement.create.sql - meta.event
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE EVENT <event name> ON SCHEDULE EVERY <interval>
CREATE EVENT event_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^^ meta.statement.create.sql - meta.event
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.verb.ddl.sql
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

-- <schedule> ::= ... STARTS <timestamp> + INTERVAL <interval>
    STARTS CURRENT_TIMESTAMP + INTERVAL 1 MONTH
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                           ^ keyword.operator.arithmetic.sql
--                             ^^^^^^^^ storage.type.interval.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^^^^^ keyword.other.unit.sql

-- <schedule> ::= ... ENDS <timestamp> + INTERVAL <interval> + INTERVAL <interval>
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

-- <event completion clause> ::= ON COMPLETION PRESERVE
    ON COMPLETION PRESERVE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^ constant.language.sql

-- <event completion clause> ::= ON COMPLETION NOT PRESERVE
    ON COMPLETION NOT PRESERVE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^ keyword.other.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^^^ constant.language.sql

-- <event status clause> ::= ENABLE
    ENABLE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^ keyword.other.ddl.sql

-- <event status clause> ::= DISABLE
    DISABLE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^^ keyword.other.ddl.sql

-- <event status clause> ::= DISABLE ON SLAVE
    DISABLE ON SLAVE
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql

-- <comment option> ::= COMMENT <string literal>
    COMMENT 'my comment'
-- <- meta.statement.create.sql meta.event.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- DO <event body>
    DO UPDATE myschema.mytable SET mycol = mycol + 1;
-- <- meta.statement.create.sql meta.event.sql
-- ^^^ meta.statement.create.sql meta.event.sql
--    ^ meta.statement.create.sql meta.event.sql - meta.statement.update
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql meta.statement.update.sql
--                                                  ^ - meta.statement
--  ^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^^^^^^^^^^^^^^^^ meta.table-name.sql
--                             ^^^ keyword.other.dml.sql
--                                 ^^^^^ meta.column-name.sql
--                                       ^ keyword.operator.assignment.sql
--                                         ^^^^^ meta.column-name.sql
--                                               ^ keyword.operator.arithmetic.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql

-- CREATE EVENT <event name> ON SCHEDULE EVERY <interval> DO <event body>
CREATE EVENT e ON SCHEDULE EVERY 1 HOUR DO DELETE FROM t;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^^ meta.statement.create.sql - meta.statement.delete - meta.event
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql - meta.statement.delete
--                                         ^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql meta.statement.delete.sql
--                                                      ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.event.sql
--             ^^ keyword.other.ddl.sql
--                ^^^^^^^^ keyword.other.ddl.sql
--                         ^^^^^ keyword.other.ddl.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^^^^ keyword.other.unit.sql
--                                      ^^ keyword.other.ddl.sql
--                                         ^^^^^^ keyword.other.verb.dml.sql
--                                                ^^^^ keyword.other.dml.sql
--                                                     ^ meta.table-name.sql
--                                                      ^ punctuation.terminator.statement.sql

-- CREATE EVENT <event name> ON SCHEDULE AT <timestamp> ENABLE DO <compound statement>
CREATE EVENT e ON SCHEDULE AT '2026-01-01 00:00:00' ENABLE DO
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^^ meta.statement.create.sql - meta.event
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.event.sql keyword.other.ddl.sql
--           ^ meta.event.sql entity.name.event.sql
--             ^^ meta.event.sql keyword.other.ddl.sql
--                ^^^^^^^^ meta.event.sql keyword.other.ddl.sql
--                         ^^ meta.event.sql keyword.other.ddl.sql
--                            ^ meta.event.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^^^^^^^^^^ meta.event.sql meta.string.sql string.quoted.single.sql
--                                        ^^^^^^^^ meta.event.sql meta.string.sql string.quoted.single.sql
--                                                ^ meta.event.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^^^^^^ meta.event.sql keyword.other.ddl.sql
--                                                         ^^ meta.event.sql keyword.other.ddl.sql
BEGIN
-- <- meta.statement.create.sql meta.event.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^ meta.statement.create.sql meta.event.sql meta.block.sql
-- ^^ keyword.control.flow.begin.sql
    DELETE FROM t;
-- <- meta.statement.create.sql meta.event.sql meta.block.sql
-- ^ meta.statement.create.sql meta.event.sql meta.block.sql
--  ^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql meta.block.sql meta.statement.delete.sql
--               ^ meta.statement.create.sql meta.event.sql meta.block.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
--               ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.event.sql meta.block.sql keyword.control.flow.end.sql
-- ^ - meta.statement
-- ^ punctuation.terminator.statement.sql

-- CREATE EVENT <event name> ON SCHEDULE <schedule> DISABLE ON REPLICA DO <event body>
CREATE EVENT e ON SCHEDULE EVERY 1 DAY DISABLE ON REPLICA DO SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.event
-- ^^^^ meta.statement.create.sql - meta.statement.select - meta.event
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql - meta.statement.select
--                                                           ^^^^^^^^ meta.statement.create.sql meta.event.sql meta.statement.select.sql
--                                                                   ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.event.sql keyword.other.ddl.sql
--           ^ meta.event.sql entity.name.event.sql
--             ^^ meta.event.sql keyword.other.ddl.sql
--                ^^^^^^^^ meta.event.sql keyword.other.ddl.sql
--                         ^^^^^ meta.event.sql keyword.other.ddl.sql
--                               ^ meta.event.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^^^ meta.event.sql keyword.other.unit.sql
--                                     ^^^^^^^ meta.event.sql keyword.other.ddl.sql
--                                             ^^ meta.event.sql keyword.other.ddl.sql
--                                                ^^^^^^^ meta.event.sql keyword.other.ddl.sql
--                                                        ^^ meta.event.sql keyword.other.ddl.sql
--                                                           ^^^^^^ keyword.other.verb.dml.sql
--                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE FUNCTION statements
-- ----------------------------------------------------------------------------

-- CREATE <definer clause> AGGREGATE FUNCTION <function name>
CREATE DEFINER = CURRENT_ROLE AGGREGATE FUNCTION foo
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function
--                                      ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                               ^^^ meta.statement.create.sql meta.function.identifier.sql
--                                                  ^ meta.statement.create.sql meta.function.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^^^^^^^^ meta.function-call.sql support.function.user.sql
--                            ^^^^^^^^^ keyword.other.ddl.sql
--                                      ^^^^^^^^ keyword.other.ddl.sql
--                                               ^^^ entity.name.function.sql

-- CREATE FUNCTION <function name> ( IN <parameter name> <data type> , IN OUT ... ) RETURN
CREATE FUNCTION func_name(IN param_name number, IN OUT out varchar) RETURN
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.group
--              ^^^^^^^^^ meta.statement.create.sql meta.function.identifier.sql - meta.group
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                                                                 ^ meta.statement.create.sql meta.function.sql - meta.group
--                                                                  ^^^^^^ meta.statement.create.sql meta.function.body.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^^ entity.name.function.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^ storage.modifier.sql
--                           ^^^^^^^^^^ variable.parameter.sql
--                                      ^^^^^^ storage.type.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^ storage.modifier.sql
--                                                 ^^^ storage.modifier.sql
--                                                     ^^^ variable.parameter.sql
--                                                         ^^^^^^^ storage.type.sql
--                                                                ^ punctuation.section.group.end.sql
--                                                                  ^^^^^^ keyword.control.flow.return.sql
--

-- CREATE AGGREGATE FUNCTION
CREATE AGGREGATE FUNCTION
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function
--               ^^^^^^^^^ meta.statement.create.sql meta.function.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^^^^ keyword.other.ddl.sql

-- <function name> ( )
    func_name()
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ meta.function.identifier.sql entity.name.function.sql
--           ^ meta.function.parameters.sql meta.group.sql punctuation.section.group.begin.sql
--            ^ meta.function.parameters.sql meta.group.sql punctuation.section.group.end.sql

-- RETURNS <data type>
    RETURNS varchar(200)
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^ storage.type.sql
--                 ^^^^^ meta.parens.sql
--                 ^ punctuation.definition.parens.begin.sql
--                  ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.definition.parens.end.sql

-- <characteristic> ::= LANGUAGE SQL
    LANGUAGE SQL
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ constant.other.language.sql

-- <characteristic> ::= NOT DETERMINISTIC
    NOT DETERMINISTIC
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^ keyword.operator.logical.sql
--      ^^^^^^^^^^^^^ storage.modifier.sql

-- <characteristic> ::= CONTAINS SQL
    CONTAINS SQL
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ storage.modifier.sql

-- <characteristic> ::= NO SQL
    NO SQL
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^ storage.modifier.sql
--     ^^^ storage.modifier.sql

-- <characteristic> ::= READS SQL DATA
    READS SQL DATA
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^ storage.modifier.sql
--        ^^^ storage.modifier.sql
--            ^^^^ storage.modifier.sql

-- <characteristic> ::= MODIFIES SQL DATA
    MODIFIES SQL DATA
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ storage.modifier.sql
--               ^^^^ storage.modifier.sql

-- <characteristic> ::= SQL SECURITY DEFINER | SQL SECURITY INVOKER
    SQL SECURITY DEFINER
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^ storage.modifier.sql
--      ^^^^^^^^ storage.modifier.sql
--               ^^^^^^^ constant.language.user.sql
    SQL SECURITY INVOKER
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^ storage.modifier.sql
--      ^^^^^^^^ storage.modifier.sql
--               ^^^^^^^ constant.language.user.sql

-- <characteristic> ::= COMMENT <string literal>
    COMMENT 'string'
-- <- meta.statement.create.sql meta.function.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^ meta.string.sql string.quoted.single.sql

-- <routine body> ::= RETURN ...
    RETURN
-- <- meta.statement.create.sql meta.function.sql
-- ^ meta.statement.create.sql meta.function.sql
--  ^^^^^^ meta.statement.create.sql meta.function.body.sql
--        ^ meta.statement.create.sql meta.function.body.sql
--  ^^^^^^ keyword.control.flow.return.sql

-- CREATE FUNCTION <function name> RETURNS STRING SONAME <string literal>
CREATE FUNCTION function_name RETURNS STRING SONAME 'ha_connect.so';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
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

-- CREATE FUNCTION <function name> ( <parameter name> <data type> ) RETURNS TABLE
--   BEGIN RETURN <query expression> ; END
CREATE FUNCTION myFunction(id INT) RETURNS TABLE
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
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
--        ^^^^^^ keyword.other.verb.dml.sql
--               ^ constant.other.wildcard.asterisk.sql
--                 ^^^^ keyword.other.dml.sql
--                      ^^^^^ meta.table-name.sql
--                           ^ punctuation.terminator.statement.sql
END
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end

-- CREATE <definer clause> FUNCTION <function name> ( <parameter name> <data type> , ... )
--   RETURNS <data type> <character set clause> <characteristic> ... BEGIN <statement list> END
CREATE DEFINER=`root`@`%` FUNCTION `RandString`(length SMALLINT(3), initial_seed INT)
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--            ^ keyword.operator.assignment.sql
--             ^^^^^^^^^^ meta.role-name.sql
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
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ storage.modifier.sql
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
--  ^^^ keyword.other.verb.session.sql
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
--  ^^^ keyword.other.verb.session.sql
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
--  ^^^ keyword.other.verb.session.sql
--      ^ variable.other.sql punctuation.definition.variable.sql
--       ^ variable.other.sql
--         ^ keyword.operator.assignment.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.terminator.statement.sql
    
-- SET <user variable> := <expression>
    SET @seed := initial_seed;
-- <- meta.statement.create.sql
-- ^ meta.statement.create.sql - meta.statement.set
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                           ^ meta.statement.create.sql - meta.statement.set
--  ^^^ keyword.other.verb.session.sql
--      ^^^^^ variable.other.sql
--      ^ punctuation.definition.variable.sql
--            ^^ keyword.operator.assignment.sql
--               ^^^^^^^^^^^^ meta.column-name.sql
--                           ^ punctuation.terminator.statement.sql

-- <while statement> ::= WHILE <search condition> DO <statement list> END WHILE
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
--      ^^^ keyword.other.verb.session.sql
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
--      ^^^ keyword.other.verb.session.sql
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
--      ^^^ keyword.other.verb.session.sql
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
--  ^^^^^^^^^ keyword.control.loop.end.sql
--           ^ punctuation.terminator.statement.sql

-- RETURN <expression> ; END $$ DELIMITER ;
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
-- <- meta.statement.delimiter.sql keyword.other.verb.admin.sql
-- ^^^^^^^^ meta.statement.delimiter.sql
-- ^^^^^^ keyword.other.verb.admin.sql
--        ^ punctuation.terminator.mysql


-- SET GLOBAL <system variable name> = <expression>
-- https://dev.mysql.com/doc/refman/26.10/en/set-variable.html
SET GLOBAL max_connections = 1000;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                               ^ - meta.statement
--  ^^^^^^ storage.modifier.mysql
--         ^^^^^^^^^^^^^^^ variable.other
--                         ^ keyword.operator.assignment
--                           ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.terminator.statement.sql
-- SET @@GLOBAL. <system variable name> = <expression>
SET @@GLOBAL.max_connections = 1000;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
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

-- CREATE FUNCTION <function name> ( <parameter name> <data type> ) RETURNS <data type>
--   DETERMINISTIC RETURN <expression>
CREATE FUNCTION f (x INT) RETURNS INT DETERMINISTIC RETURN x + 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                              ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE FUNCTION <function name> ( <parameter name> <data type> ) RETURNS <data type>
--   NO SQL LANGUAGE JAVASCRIPT USING ( <library reference> , ... ) AS <javascript routine body>
CREATE FUNCTION foo(n INTEGER) RETURNS INTEGER NO SQL LANGUAGE JAVASCRIPT
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE AGGREGATE FUNCTION IF NOT EXISTS <function name> RETURNS INTEGER SONAME <string literal>
CREATE AGGREGATE FUNCTION IF NOT EXISTS f RETURNS INTEGER SONAME 'f.so';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function
--               ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                      ^ meta.statement.create.sql meta.function.identifier.sql
--                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                                                     ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^^^^ keyword.other.ddl.sql
--                        ^^ keyword.control.conditional.if.sql
--                           ^^^ keyword.operator.logical.sql
--                               ^^^^^^ keyword.operator.logical.sql
--                                      ^ entity.name.function.sql
--                                        ^^^^^^^ keyword.other.ddl.sql
--                                                ^^^^^^^ storage.type.sql
--                                                        ^^^^^^ keyword.other.ddl.sql
--                                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                ^^^^ meta.string.sql string.quoted.single.sql
--                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                     ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <function name> RETURNS REAL SONAME <string literal>
CREATE FUNCTION f RETURNS REAL SONAME 'f.so';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                          ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^^^^^^^ keyword.other.ddl.sql
--                        ^^^^ storage.type.sql
--                             ^^^^^^ keyword.other.ddl.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <function name> RETURNS DECIMAL SONAME <string literal>
CREATE FUNCTION f RETURNS DECIMAL SONAME 'f.so';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                             ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^^^^^^^ keyword.other.ddl.sql
--                        ^^^^^^^ storage.type.sql
--                                ^^^^^^ keyword.other.ddl.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^^^^ meta.string.sql string.quoted.single.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                             ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <function name> ( ) RETURNS <data type> CONTAINS SQL SQL SECURITY DEFINER
--   RETURN <expression> (split over lines)
CREATE FUNCTION f() RETURNS INT CONTAINS
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql - meta.function.parameters
--               ^^ meta.statement.create.sql meta.function.parameters.sql - meta.function.identifier
--                 ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--               ^ punctuation.section.group.begin.sql
--                ^ punctuation.section.group.end.sql
--                  ^^^^^^^ keyword.other.ddl.sql
--                          ^^^ storage.type.sql
--                              ^^^^^^^^ storage.modifier.sql
SQL SQL
-- <- meta.statement.create.sql meta.function.sql storage.modifier.sql
-- ^^^^ meta.statement.create.sql meta.function.sql
--  ^^^ storage.modifier.sql
SECURITY DEFINER RETURN 1;
-- <- meta.statement.create.sql meta.function.sql storage.modifier.sql - meta.function.body
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body
--               ^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--                       ^ - meta.statement - meta.function.body
-- ^^^^^ storage.modifier.sql
--       ^^^^^^^ constant.language.user.sql
--               ^^^^^^ keyword.control.flow.return.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <function name> ( <parameter name> <data type> ) RETURNS <data type>
--   LANGUAGE JAVASCRIPT DETERMINISTIC COMMENT <string literal> AS <javascript routine body>
CREATE FUNCTION f(n INT) RETURNS INT LANGUAGE JAVASCRIPT DETERMINISTIC COMMENT 'x' AS $$ return n $$;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
-- ^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql - meta.block - meta.function.parameters
--               ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.block - meta.function.identifier
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                                                                                    ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.mysql
--                                                                                                  ^ - meta.statement - meta.block - meta.function.body
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--               ^ punctuation.section.group.begin.sql
--                ^ variable.parameter.sql
--                  ^^^ storage.type.sql
--                     ^ punctuation.section.group.end.sql
--                       ^^^^^^^ keyword.other.ddl.sql
--                               ^^^ storage.type.sql
--                                   ^^^^^^^^ storage.modifier.sql
--                                            ^^^^^^^^^^ constant.other.language.sql
--                                                       ^^^^^^^^^^^^^ storage.modifier.sql
--                                                                     ^^^^^^^ variable.parameter.sql
--                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                              ^ meta.string.sql string.quoted.single.sql
--                                                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                    ^^ punctuation.section.block.begin.mysql
--                                                                                                ^^ punctuation.section.block.end.mysql
--                                                                                                  ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <function name> ( <parameter name> <data type> ) RETURNS <data type>
--   LANGUAGE JAVASCRIPT AS <javascript routine body> (single-quoted, doubled quotes)
CREATE FUNCTION f(a INT) RETURNS INT LANGUAGE JAVASCRIPT AS 'return a + ''1'';';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function.body - meta.block
--                                                          ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.mysql
--                                                                             ^ - meta.statement - meta.block - meta.function
--                                                       ^^ keyword.operator.assignment.as.sql
--                                                          ^ punctuation.section.block.begin.mysql
--                                                           ^^^^^^^^^^^ source.js.embedded.sql
--                                                                      ^^ source.js.embedded.sql constant.character.escape.sql
--                                                                         ^^ source.js.embedded.sql constant.character.escape.sql
--                                                                           ^ source.js.embedded.sql
--                                                                            ^ punctuation.section.block.end.mysql - source.js
--                                                                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE GROUP statements
-- ----------------------------------------------------------------------------

-- CREATE GROUP <group name> (no MySQL statement)
CREATE GROUP x;
--     ^^^^^ - keyword.other.ddl
--           ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

-- CREATE INDEX ON <table name> ( <key part> )
CREATE INDEX ON fancy_table(mytime);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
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

-- CREATE UNIQUE INDEX ON <table name> ( <key part> , <key part> ) WHERE <search condition>
CREATE UNIQUE INDEX ON fancy_table(fancy_column,mycount) WHERE myflag IS NULL;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^^^^^^^^ meta.statement.create.sql - meta.index
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                                           ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE FULLTEXT INDEX IF NOT EXISTS <index name> ON <table name>
create fulltext index if not exists `myindex` ON mytable;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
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

-- CREATE INDEX <index name> <index type> ON <table name> ( <key part> [ , ... ] )
--   <wait option> ... <index option> ... <index algorithm option> <index lock option>
CREATE INDEX index_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.struct.index.sql
    USING BTREE
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^ keyword.other.ddl.sql
--        ^^^^^ constant.language.sql
    ON tbl_name (col1(100) ASC, col2 DESC)
-- <- meta.statement.create.sql meta.index.sql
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
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^ keyword.other.ddl.sql
    WAIT 1 DAY
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^ keyword.other.ddl.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^^^ keyword.other.unit.sql
    COMMENT 'my comment'
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
    WITH PARSER parser_name
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^^^^ meta.other-name.sql
    CLUSTERING = YES
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^^ keyword.other.ddl.sql
--             ^ keyword.operator.assignment.sql
--               ^^^ constant.language.boolean.sql
    KEY_BLOCK_SIZE 20
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    NOT IGNORED
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^ keyword.operator.logical.sql
--      ^^^^^^^ keyword.other.ddl.sql
    ALGORITHM INPLACE
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^ constant.language.sql
    LOCK SHARED
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^ constant.language.sql

-- CREATE INDEX <index name> ON <table name> ( <column name> ASC )
CREATE INDEX IX_some_index ON dbo.some_table(
-- <- meta.statement.create.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl
--           ^^^^^^^^^^^^^ entity.name.struct.index
--                         ^^ keyword.other
--                            ^^^^^^^^^^^^^^ meta.table-name
--                                          ^ meta.group punctuation.section.group.begin
    some_column ASC
-- <- meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^^^ meta.group meta.column-name
--              ^^^ meta.group keyword.other.order
)
-- <- meta.statement.create.sql meta.index.sql punctuation.section.group.end.sql

-- CREATE INDEX <index name> ON <table name> ( <key part> ) <index type>
CREATE INDEX i ON t (a) USING BTREE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                 ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE UNIQUE INDEX <index name> ON <table name> ( <key part> )
CREATE UNIQUE INDEX i ON t (a);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^^^^^^^^ meta.statement.create.sql - meta.index
--            ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                            ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql - meta.index
--            ^^^^^ meta.index.sql keyword.other.ddl.sql
--                  ^ meta.index.sql entity.name.struct.index.sql
--                    ^^ meta.index.sql keyword.other.sql
--                       ^ meta.index.sql meta.table-name.sql
--                         ^ meta.index.sql punctuation.section.group.begin.sql
--                          ^ meta.index.sql meta.column-name.sql
--                           ^ meta.index.sql punctuation.section.group.end.sql
--                            ^ punctuation.terminator.statement.sql

-- CREATE FULLTEXT INDEX <index name> ON <table name> ( <key part> ) WITH PARSER <parser name>
CREATE FULLTEXT INDEX i ON t (a) WITH PARSER ngram;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--              ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                               ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.clause.with.sql
--                                                ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql - meta.index
--              ^^^^^ meta.index.sql keyword.other.ddl.sql
--                    ^ meta.index.sql entity.name.struct.index.sql
--                      ^^ meta.index.sql keyword.other.sql
--                         ^ meta.index.sql meta.table-name.sql
--                           ^ meta.index.sql punctuation.section.group.begin.sql
--                            ^ meta.index.sql meta.column-name.sql
--                             ^ meta.index.sql punctuation.section.group.end.sql
--                               ^^^^ meta.index.sql keyword.other.ddl.sql
--                                    ^^^^^^ meta.index.sql keyword.other.ddl.sql
--                                           ^^^^^ meta.index.sql meta.other-name.sql
--                                                ^ punctuation.terminator.statement.sql

-- CREATE SPATIAL INDEX <index name> ON <table name> ( <key part> )
CREATE SPATIAL INDEX i ON t (g);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--             ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                             ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql - meta.index
--             ^^^^^ meta.index.sql keyword.other.ddl.sql
--                   ^ meta.index.sql entity.name.struct.index.sql
--                     ^^ meta.index.sql keyword.other.sql
--                        ^ meta.index.sql meta.table-name.sql
--                          ^ meta.index.sql punctuation.section.group.begin.sql
--                           ^ meta.index.sql meta.column-name.sql
--                            ^ meta.index.sql punctuation.section.group.end.sql
--                             ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( ( <expression> ) DESC )
CREATE INDEX i ON t ((a + b) DESC);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.index.sql keyword.other.ddl.sql
--           ^ meta.index.sql entity.name.struct.index.sql
--             ^^ meta.index.sql keyword.other.sql
--                ^ meta.index.sql meta.table-name.sql
--                  ^ meta.index.sql punctuation.section.group.begin.sql
--                   ^ meta.index.sql punctuation.section.group.begin.sql
--                    ^ meta.index.sql meta.column-name.sql
--                      ^ meta.index.sql keyword.operator.arithmetic.sql
--                        ^ meta.index.sql meta.column-name.sql
--                         ^ meta.index.sql punctuation.section.group.end.sql
--                           ^^^^ meta.index.sql keyword.other.order.sql
--                               ^ meta.index.sql punctuation.section.group.end.sql
--                                ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( <key part> ) ALGORITHM = COPY LOCK = NONE
CREATE INDEX i ON t (a) ALGORITHM = COPY LOCK = NONE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.index.sql keyword.other.ddl.sql
--           ^ meta.index.sql entity.name.struct.index.sql
--             ^^ meta.index.sql keyword.other.sql
--                ^ meta.index.sql meta.table-name.sql
--                  ^ meta.index.sql punctuation.section.group.begin.sql
--                   ^ meta.index.sql meta.column-name.sql
--                    ^ meta.index.sql punctuation.section.group.end.sql
--                      ^^^^^^^^^ meta.index.sql keyword.other.ddl.sql
--                                ^ meta.index.sql keyword.operator.assignment.sql
--                                  ^^^^ meta.index.sql constant.language.sql
--                                       ^^^^ meta.index.sql keyword.other.ddl.sql
--                                            ^ meta.index.sql keyword.operator.assignment.sql
--                                              ^^^^ meta.index.sql constant.language.null.sql
--                                                  ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> USING HASH ON <table name> ( <key part> ) KEY_BLOCK_SIZE = <value>
--   IGNORED
CREATE INDEX i USING HASH ON t (a) KEY_BLOCK_SIZE = 8 IGNORED;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                           ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.index.sql keyword.other.ddl.sql
--           ^ meta.index.sql entity.name.struct.index.sql
--             ^^^^^ meta.index.sql keyword.other.ddl.sql
--                   ^^^^ meta.index.sql constant.language.sql
--                        ^^ meta.index.sql keyword.other.sql
--                           ^ meta.index.sql meta.table-name.sql
--                             ^ meta.index.sql punctuation.section.group.begin.sql
--                              ^ meta.index.sql meta.column-name.sql
--                               ^ meta.index.sql punctuation.section.group.end.sql
--                                 ^^^^^^^^^^^^^^ meta.index.sql keyword.other.ddl.sql
--                                                ^ meta.index.sql keyword.operator.assignment.sql
--                                                  ^ meta.index.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^^^^^^^ meta.index.sql keyword.other.ddl.sql
--                                                           ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( <key part> ) INVISIBLE
CREATE INDEX i ON t (a) INVISIBLE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                               ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.index.sql keyword.other.ddl.sql
--           ^ meta.index.sql entity.name.struct.index.sql
--             ^^ meta.index.sql keyword.other.sql
--                ^ meta.index.sql meta.table-name.sql
--                  ^ meta.index.sql punctuation.section.group.begin.sql
--                   ^ meta.index.sql meta.column-name.sql
--                    ^ meta.index.sql punctuation.section.group.end.sql
--                      ^^^^^^^^^ meta.index.sql storage.modifier.sql
--                               ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( <key part> ) VISIBLE ENGINE_ATTRIBUTE = <string literal>
--   SECONDARY_ENGINE_ATTRIBUTE <string literal>
CREATE INDEX i ON t (a) VISIBLE ENGINE_ATTRIBUTE = '{}' SECONDARY_ENGINE_ATTRIBUTE '{}';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
-- ^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                                                     ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.index.sql keyword.other.ddl.sql
--           ^ meta.index.sql entity.name.struct.index.sql
--             ^^ meta.index.sql keyword.other.sql
--                ^ meta.index.sql meta.table-name.sql
--                  ^ meta.index.sql punctuation.section.group.begin.sql
--                   ^ meta.index.sql meta.column-name.sql
--                    ^ meta.index.sql punctuation.section.group.end.sql
--                      ^^^^^^^ meta.index.sql storage.modifier.sql
--                              ^^^^^^^^^^^^^^^^ meta.index.sql keyword.other.ddl.sql
--                                               ^ meta.index.sql keyword.operator.assignment.sql
--                                                 ^ meta.index.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                  ^^ meta.index.sql meta.string.sql string.quoted.single.sql
--                                                    ^ meta.index.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.index.sql keyword.other.ddl.sql
--                                                                                 ^ meta.index.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                  ^^ meta.index.sql meta.string.sql string.quoted.single.sql
--                                                                                    ^ meta.index.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE JSON RELATIONAL DUALITY VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE OR REPLACE ALGORITHM = MERGE <sql security clause> JSON RELATIONAL DUALITY VIEW
--   IF NOT EXISTS <schema name> . <view name> AS <json duality select statement>
CREATE OR REPLACE ALGORITHM = MERGE SQL SECURITY INVOKER JSON RELATIONAL DUALITY VIEW IF NOT EXISTS db.cv AS
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.view
--                                                                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.verb.ddl.sql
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
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql - meta.clause.with
--                          ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql meta.clause.with.sql
--                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql - meta.clause.with
--                                                                               ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql meta.clause.with.sql
--                                                                                              ^ meta.statement.create.sql meta.view.sql meta.statement.select.sql - meta.clause.with
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                          ^^^^ keyword.other.json.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^^^^^^ keyword.other.verb.dml.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^ storage.modifier.mysql
--                                           ^^^^^^ keyword.other.verb.dml.sql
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
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql meta.statement.select.sql
--                                                                                                                ^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^^^^ meta.string.sql string.quoted.single.sql
--       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--        ^ punctuation.separator.key-value.sql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^ keyword.other.verb.dml.sql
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
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                 ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
--             ^^ keyword.operator.assignment.as.sql
--                ^ meta.alias.table.sql
--                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE LANGUAGE statements
-- ----------------------------------------------------------------------------

-- CREATE LANGUAGE <language name> (no MySQL statement)
CREATE LANGUAGE x;
--     ^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE LIBRARY statements
-- ----------------------------------------------------------------------------

-- CREATE LIBRARY IF NOT EXISTS <database name> . <library name> LANGUAGE <language name>
--   COMMENT <string literal> AS <library code>
CREATE LIBRARY IF NOT EXISTS jslib.lib1 LANGUAGE JAVASCRIPT COMMENT "lib" AS $$ export function f(n) { return n } $$;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.library
-- ^^^^ meta.statement.create.sql - meta.library
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql
--                                                                                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE LIBRARY <database name> . <library name> LANGUAGE <language name> AS <library code>
CREATE LIBRARY wasmlib.lib1 LANGUAGE WASM AS $$AGFzbQEAAAAB$$;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.library
-- ^^^^ meta.statement.create.sql - meta.library
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql
--                                                           ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ entity.name.struct.other.sql
--                    ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                     ^^^^ entity.name.struct.other.sql
--                          ^^^^^^^^ storage.modifier.sql
--                                   ^^^^ constant.other.language.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^^ meta.string.sql string.quoted.dollar.sql punctuation.definition.string.begin.sql
--                                             ^^^^^^^^^^^^ meta.string.sql string.quoted.dollar.sql
--                                                         ^^ meta.string.sql string.quoted.dollar.sql punctuation.definition.string.end.sql
--                                                           ^ punctuation.terminator.statement.sql

-- CREATE LIBRARY <library name> LANGUAGE <language name> AS <library code>
CREATE LIBRARY lib1 LANGUAGE JAVASCRIPT AS $$ export const a = 1 $$;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.library
-- ^^^^ meta.statement.create.sql - meta.library
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql
--                                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^^ entity.name.struct.other.sql
--                  ^^^^^^^^ storage.modifier.sql
--                           ^^^^^^^^^^ constant.other.language.sql
--                                      ^^ keyword.operator.assignment.as.sql
--                                         ^^ meta.block.mysql punctuation.section.block.begin.mysql
--                                            ^^^^^^ meta.block.mysql
--                                                   ^^^^^ meta.block.mysql
--                                                         ^ meta.block.mysql
--                                                           ^ meta.block.mysql
--                                                             ^ meta.block.mysql
--                                                               ^^ meta.block.mysql punctuation.section.block.end.mysql
--                                                                 ^ punctuation.terminator.statement.sql

-- CREATE LIBRARY <library name> (incomplete)
CREATE LIBRARY lib1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.library
-- ^^^^ meta.statement.create.sql - meta.library
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql
--                 ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^^ entity.name.struct.other.sql
--                 ^ punctuation.terminator.statement.sql

-- CREATE LIBRARY <database name> . <library name> LANGUAGE <language name> AS <string literal>
CREATE LIBRARY wasmlib.lib1 LANGUAGE WASM AS 'AGFzbQ==';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.library
-- ^^^^ meta.statement.create.sql - meta.library
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql
--                                                     ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ entity.name.struct.other.sql
--                    ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                     ^^^^ entity.name.struct.other.sql
--                          ^^^^^^^^ storage.modifier.sql
--                                   ^^^^ constant.other.language.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                            ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.terminator.statement.sql

-- CREATE LIBRARY <database name> . <library name> LANGUAGE <language name> AS <hexadecimal literal>
CREATE LIBRARY wasmlib.lib2 LANGUAGE WASM AS X'0061';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.library
-- ^^^^ meta.statement.create.sql - meta.library
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.library.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ entity.name.struct.other.sql
--                    ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                     ^^^^ entity.name.struct.other.sql
--                          ^^^^^^^^ storage.modifier.sql
--                                   ^^^^ constant.other.language.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                             ^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE MASKING POLICY statements
-- ----------------------------------------------------------------------------

-- CREATE MASKING POLICY IF NOT EXISTS <policy name> ( <policy argument> )
--   CASE WHEN CURRENT_ROLE_IN ( <role name> ) THEN <policy argument> ELSE <masking expression> END
CREATE MASKING POLICY IF NOT EXISTS mask_pw(pass_column)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.policy
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.policy
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql
-- ^^^ keyword.other.verb.ddl.sql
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
-- <- meta.statement.create.sql meta.policy.sql meta.statement.conditional.case.sql keyword.control.conditional.case.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.statement.conditional.case.sql
--                                                                                 ^ - meta.statement
-- ^ keyword.control.conditional.case.sql
--   ^^^^ keyword.control.conditional.when.sql
--        ^^^^^^^^^^^^^^^ support.function.sql
--                       ^ punctuation.section.arguments.begin.sql
--                        ^ meta.role-name.sql punctuation.definition.identifier.begin.sql
--                         ^^^^^ meta.role-name.sql
--                              ^ meta.role-name.sql punctuation.definition.identifier.end.sql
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

-- CREATE MASKING POLICY <policy name> ( <policy argument> ) CASE WHEN CURRENT_USER_IN ( <account name> , <account name> )
--   THEN <policy argument> ELSE <masking expression> END
CREATE MASKING POLICY p (x) CASE WHEN CURRENT_USER_IN('u1'@'%', u2@localhost) THEN x ELSE 'x' END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.function.parameters - meta.policy
-- ^^^^^^^^^^^^ meta.statement.create.sql - meta.function - meta.function.parameters - meta.policy
--             ^^^^^^^^^ meta.statement.create.sql meta.policy.sql - meta.function - meta.function.parameters
--                      ^^^ meta.statement.create.sql meta.policy.sql meta.function.parameters.sql
--                         ^ meta.statement.create.sql meta.policy.sql - meta.function - meta.statement.conditional.case - meta.function.parameters
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.policy.sql meta.statement.conditional.case.sql - meta.function
--                                                                                               ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^ keyword.other.ddl.sql
--                    ^ entity.name.struct.other.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^ variable.parameter.sql
--                        ^ punctuation.section.group.end.sql
--                          ^^^^ keyword.control.conditional.case.sql
--                               ^^^^ keyword.control.conditional.when.sql
--                                    ^^^^^^^^^^^^^^^ support.function.sql
--                                                   ^ punctuation.section.arguments.begin.sql
--                                                    ^ meta.role-name.sql punctuation.definition.identifier.begin.sql
--                                                     ^^ meta.role-name.sql
--                                                       ^ meta.role-name.sql punctuation.definition.identifier.end.sql
--                                                        ^ meta.role-name.sql punctuation.accessor.at.sql
--                                                         ^ meta.role-name.sql punctuation.definition.identifier.begin.sql
--                                                          ^ meta.role-name.sql constant.other.wildcard.percent.sql
--                                                           ^ meta.role-name.sql punctuation.definition.identifier.end.sql
--                                                            ^ punctuation.separator.arguments.sql
--                                                              ^^ meta.role-name.sql
--                                                                ^ meta.role-name.sql punctuation.accessor.at.sql
--                                                                 ^^^^^^^^^ meta.role-name.sql
--                                                                          ^ punctuation.section.arguments.end.sql
--                                                                            ^^^^ keyword.control.conditional.then.sql
--                                                                                 ^ meta.column-name.sql
--                                                                                   ^^^^ keyword.control.conditional.else.sql
--                                                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                         ^ meta.string.sql string.quoted.single.sql
--                                                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                            ^^^ keyword.control.conditional.end.sql
--                                                                                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE MEMBER statements
-- ----------------------------------------------------------------------------

-- CREATE MEMBER <member name> (no MySQL statement)
CREATE MEMBER x;
--     ^^^^^^ - keyword.other.ddl
--            ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE OPERATOR statements
-- ----------------------------------------------------------------------------

-- CREATE OPERATOR <operator name> (no MySQL statement)
CREATE OPERATOR x;
--     ^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE PROCEDURE statements
-- ----------------------------------------------------------------------------

-- CREATE PROCEDURE
CREATE PROCEDURE
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--     ^^^^^^^^^ keyword.other.ddl.sql

-- CREATE OR REPLACE PROCEDURE <procedure name> ( <parameter name> <data type> ,
--   OUT <parameter name> <data type> ) <routine body>
CREATE OR REPLACE PROCEDURE sp_name (param int, out args varchar(200)) SELECT foo FROM bar;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function
--                ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.group
--                          ^^^^^^^ meta.statement.create.sql meta.function.identifier.sql - meta.group
--                                 ^ meta.statement.create.sql meta.function.sql - meta.group
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--                                                                    ^ meta.statement.create.sql meta.function.sql - meta.group - meta.statement.select
--                                                                     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                                                                        ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.verb.ddl.sql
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
--                                                                     ^^^^^^ keyword.other.verb.dml.sql
--                                                                            ^^^ meta.column-name.sql
--                                                                                ^^^^ keyword.other.dml.sql
--                                                                                     ^^^ meta.table-name.sql
--                                                                                        ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> <characteristic> ... BEGIN END
CREATE PROCEDURE
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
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
--  ^^^ storage.modifier.sql
--      ^^^^^^^^ storage.modifier.sql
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

-- CREATE PROCEDURE <procedure name> ( IN <parameter name> <data type> )
--   BEGIN DECLARE ... ; SET ... ; IF ... END IF ; END
CREATE PROCEDURE p (IN x INT)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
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
--  ^^^ keyword.other.verb.session.sql
--      ^ variable.other.sql
--        ^ keyword.operator.assignment.sql
--          ^ meta.column-name.sql
--           ^ punctuation.terminator.statement.sql
    IF y > 0 THEN
-- <- meta.statement.create.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^ keyword.control.conditional.if.sql
--     ^ meta.column-name.sql
--       ^ keyword.operator.comparison.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--           ^^^^ keyword.control.conditional.then.sql
        SELECT y;
-- <- meta.statement.create.sql
-- ^^^^^ meta.statement.create.sql - meta.statement.select
--      ^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--              ^ meta.statement.create.sql - meta.statement.select
--      ^^^^^^ keyword.other.verb.dml.sql
--             ^ meta.column-name.sql
--              ^ punctuation.terminator.statement.sql
    END IF;
-- <- meta.statement.create.sql
-- ^^^^^^^^ meta.statement.create.sql
--  ^^^^^^ keyword.control.conditional.endif.sql
--        ^ punctuation.terminator.statement.sql
END;
-- ^ - meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end.sql
-- ^ - meta.statement
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( IN <parameter name> <data type> ) LANGUAGE JAVASCRIPT
--   AS <javascript routine body>
CREATE PROCEDURE bar(IN n INT) LANGUAGE JAVASCRIPT AS $js$ console.log(n) $js$;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                            ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE PROCEDURE <procedure name> ( IN <parameter name> <data type> ) LANGUAGE JAVASCRIPT
--   AS <javascript routine body> (double-quoted, doubled quotes)
CREATE PROCEDURE p(IN a INT) LANGUAGE JAVASCRIPT AS "console.log(""a"")";
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function.body - meta.block
--                                                  ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.mysql
--                                                                      ^ - meta.statement - meta.block - meta.function
--                                               ^^ keyword.operator.assignment.as.sql
--                                                  ^ punctuation.section.block.begin.mysql
--                                                   ^^^^^^^^^^^^ source.js.embedded.sql
--                                                               ^^ source.js.embedded.sql constant.character.escape.sql
--                                                                 ^ source.js.embedded.sql
--                                                                  ^^ source.js.embedded.sql constant.character.escape.sql
--                                                                    ^ source.js.embedded.sql
--                                                                     ^ punctuation.section.block.end.mysql - source.js
--                                                                      ^ punctuation.terminator.statement.sql

-- CREATE <definer clause> PROCEDURE <procedure name> ( ) <sql security clause> <routine body>
CREATE DEFINER = CURRENT_USER PROCEDURE p() SQL SECURITY INVOKER SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--                                                               ^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                                                                       ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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
--                                                               ^^^^^^ keyword.other.verb.dml.sql
--                                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                       ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( ) <characteristic> ... <compound statement>
CREATE PROCEDURE p () MODIFIES SQL DATA COMMENT 'c' LANGUAGE SQL BEGIN END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
-- ^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--                                                               ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                                        ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^^^^ storage.modifier.sql
--                             ^^^ storage.modifier.sql
--                                 ^^^^ storage.modifier.sql
--                                      ^^^^^^^ variable.parameter.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                               ^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^^^^^^^^ storage.modifier.sql
--                                                           ^^^ constant.other.language.sql
--                                                               ^^^^^ keyword.control.flow.begin.sql
--                                                                     ^^^ keyword.control.flow.end.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( INOUT <parameter name> <data type> , OUT ... )
--   BEGIN <local variable declaration> ; <cursor declaration> ; <handler declaration> ;
--   OPEN ... ; <loop statement> ; CLOSE ... ; END
CREATE PROCEDURE p (INOUT x INT, OUT y INT)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^ storage.modifier.sql
--                        ^ variable.parameter.sql
--                          ^^^ storage.type.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^ storage.modifier.sql
--                                   ^ variable.parameter.sql
--                                     ^^^ storage.type.sql
--                                        ^ punctuation.section.group.end.sql
BEGIN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^^ keyword.control.flow.begin.sql
    DECLARE done INT DEFAULT FALSE;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql
--                                ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ variable.other.sql
--               ^^^ storage.type.sql
--                   ^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^ constant.language.boolean.false.sql
--                                ^ punctuation.terminator.statement.sql
    DECLARE c CURSOR FOR SELECT a FROM t;
--  ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql
--                       ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.statement.select.sql
--                                      ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^ variable.other.sql
--            ^^^^^^ storage.type.cursor.sql
--                   ^^^ keyword.other.sql
--                       ^^^^^^ keyword.other.verb.dml.sql
--                              ^ meta.column-name.sql
--                                ^^^^ keyword.other.dml.sql
--                                     ^ meta.table-name.sql
--                                      ^ punctuation.terminator.statement.sql
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql
--                                         ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.statement.set.sql
--                                                        ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^ entity.name.handler.sql
--                   ^^^^^^^ storage.type.handler.sql
--                           ^^^ keyword.other.sql
--                               ^^^ constant.language.condition.sql
--                                   ^^^^^ constant.language.condition.sql
--                                         ^^^ keyword.other.verb.session.sql
--                                             ^^^^ variable.other.sql
--                                                  ^ keyword.operator.assignment.sql
--                                                    ^^^^ constant.language.boolean.true.sql
--                                                        ^ punctuation.terminator.statement.sql
    OPEN c;
--  ^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.cursor.sql
--        ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^ keyword.other.verb.dml.sql
--       ^ meta.cursor-name.sql
--        ^ punctuation.terminator.statement.sql
    read_loop: LOOP
--  ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^^^ entity.name.label.sql
--           ^ punctuation.separator.label.sql
--             ^^^^ keyword.control.loop.sql
        FETCH c INTO y;
--      ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.cursor.sql
--                    ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^^ keyword.other.verb.dml.sql
--            ^ meta.cursor-name.sql
--              ^^^^ keyword.other.sql
--                   ^ variable.other.sql
--                    ^ punctuation.terminator.statement.sql
        IF done THEN
--      ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^ keyword.control.conditional.if.sql
--         ^^^^ meta.column-name.sql
--              ^^^^ keyword.control.conditional.then.sql
            LEAVE read_loop;
--          ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--          ^^^^^ keyword.control.flow.sql
--                ^^^^^^^^^ meta.label-name.sql
--                         ^ punctuation.terminator.statement.sql
        END IF;
--      ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^^^ keyword.control.conditional.endif.sql
--            ^ punctuation.terminator.statement.sql
        ITERATE read_loop;
--      ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^^^^ keyword.control.flow.sql
--              ^^^^^^^^^ meta.label-name.sql
--                       ^ punctuation.terminator.statement.sql
    END LOOP read_loop;
--  ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^^ keyword.control.loop.end.sql
--           ^^^^^^^^^ meta.label-name.sql
--                    ^ punctuation.terminator.statement.sql
    CLOSE c;
--  ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.cursor.sql
--         ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^ keyword.other.verb.dml.sql
--        ^ meta.cursor-name.sql
--         ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
-- ^ - meta.statement
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( ) BEGIN <while statement> ; <repeat statement> ; END
CREATE PROCEDURE p ()
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql
--                 ^^ meta.statement.create.sql meta.function.parameters.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^^ keyword.control.flow.begin.sql
    w: WHILE x > 0 DO
--  ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^ entity.name.label.sql
--   ^ punctuation.separator.label.sql
--     ^^^^^ keyword.control.loop.sql
--           ^ meta.column-name.sql
--             ^ keyword.operator.comparison.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^^ keyword.control.loop.sql
        SET x = x - 1;
--      ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                   ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^ keyword.other.verb.session.sql
--          ^ variable.other.sql
--            ^ keyword.operator.assignment.sql
--              ^ meta.column-name.sql
--                ^ keyword.operator.arithmetic.sql
--                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^ punctuation.terminator.statement.sql
    END WHILE w;
--  ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^^^ keyword.control.loop.end.sql
--            ^ meta.label-name.sql
--             ^ punctuation.terminator.statement.sql
    r: REPEAT
--  ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^ entity.name.label.sql
--   ^ punctuation.separator.label.sql
--     ^^^^^^ keyword.control.loop.sql
        SET x = x + 1;
--      ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                   ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^ keyword.other.verb.session.sql
--          ^ variable.other.sql
--            ^ keyword.operator.assignment.sql
--              ^ meta.column-name.sql
--                ^ keyword.operator.arithmetic.sql
--                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^ punctuation.terminator.statement.sql
    UNTIL x > 10 END REPEAT r;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^ keyword.control.loop.sql
--        ^ meta.column-name.sql
--          ^ keyword.operator.comparison.sql
--            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^^^^^^^^^^ keyword.control.loop.end.sql
--                          ^ meta.label-name.sql
--                           ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
-- ^ - meta.statement
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( ) BEGIN <simple case statement> ; END
CREATE PROCEDURE p ()
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql
--                 ^^ meta.statement.create.sql meta.function.parameters.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^^ keyword.control.flow.begin.sql
    CASE x
--  ^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^ keyword.control.conditional.case.sql
--       ^ meta.column-name.sql
        WHEN 1 THEN SELECT 1;
--      ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                  ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                          ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^ keyword.control.conditional.when.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^^^^ keyword.control.conditional.then.sql
--                  ^^^^^^ keyword.other.verb.dml.sql
--                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.terminator.statement.sql
        ELSE SELECT 2;
--      ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--           ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                   ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^ keyword.control.conditional.else.sql
--           ^^^^^^ keyword.other.verb.dml.sql
--                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^ punctuation.terminator.statement.sql
    END CASE;
--  ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^^ keyword.control.conditional.end.sql
--          ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
-- ^ - meta.statement
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( IN OUT <parameter name> <data type> ) <statement>
--   (split over lines)
CREATE PROCEDURE p(IN
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.function.parameters
--                ^^^ meta.statement.create.sql meta.function.parameters.sql - meta.function.identifier
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^^ storage.modifier.sql
OUT a INT) SELECT 1;
-- <- meta.statement.create.sql meta.function.parameters.sql storage.modifier.sql
-- ^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--        ^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.function.body - meta.function.parameters
--         ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                 ^ - meta.statement - meta.function.body
--  ^ variable.parameter.sql
--    ^^^ storage.type.sql
--       ^ punctuation.section.group.end.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <routine name> ( ) BEGIN SIGNAL SQLSTATE <sqlstate value>
--   SET MESSAGE_TEXT = <simple value> , MYSQL_ERRNO = <simple value> ; END
CREATE PROCEDURE p () BEGIN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'x', MYSQL_ERRNO = 1001; END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
-- ^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                                                                 ^ - meta.statement - meta.block - meta.function.body
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^ keyword.control.flow.begin.sql
--                          ^^^^^^ keyword.control.flow.signal.sql
--                                 ^^^^^^^^ keyword.other.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                           ^^^^^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^^^ keyword.other.dml.sql
--                                                      ^^^^^^^^^^^^ variable.language.diagnostics.sql
--                                                                   ^ keyword.operator.assignment.sql
--                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                      ^ meta.string.sql string.quoted.single.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                        ^ punctuation.separator.sequence.sql
--                                                                          ^^^^^^^^^^^ variable.language.diagnostics.sql
--                                                                                      ^ keyword.operator.assignment.sql
--                                                                                        ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                            ^ punctuation.terminator.statement.sql
--                                                                                              ^^^ keyword.control.flow.end.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( ) <replace statement>
CREATE PROCEDURE p() REPLACE INTO t VALUES (1);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
-- ^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql - meta.function.identifier
--                  ^ meta.statement.create.sql meta.function.sql - meta.statement.replace - meta.function.body - meta.function.parameters
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.replace.sql
--                                            ^ - meta.statement - meta.function.body
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^^ keyword.other.verb.dml.sql
--                           ^^^^ keyword.other.dml.sql
--                                ^ meta.table-name.sql
--                                  ^^^^^^ keyword.other.dml.II.sql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- CREATE PROPERTY GRAPH <property graph name> VERTEX TABLES ( <table name> ) (no MySQL statement)
CREATE PROPERTY GRAPH g VERTEX TABLES (t);
--              ^^^^^ - keyword.other.ddl - meta.graph
--                    ^ - meta.graph - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE ROLE statements
-- ----------------------------------------------------------------------------

-- CREATE ROLE <role name>
CREATE ROLE role
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.user
-- ^^^ keyword.other.verb.ddl.sql
--    ^ - keyword
--     ^^^^ keyword.other.ddl.sql
--         ^ - keyword - entity
--          ^^^^ entity.name.role.sql
--              ^ - entity

-- CREATE ROLE IF NOT EXISTS <role name>
CREATE ROLE IF NOT EXISTS role
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^ keyword.other.verb.ddl.sql
--    ^ - keyword
--     ^^^^ keyword.other.ddl.sql
--         ^ - keyword
--          ^^ keyword.control.conditional.if.sql
--            ^ - keyword
--             ^^^ keyword.operator.logical.sql
--                ^ - keyword
--                 ^^^^^^ keyword.operator.logical.sql
--                       ^ - keyword - entity
--                        ^^^^ entity.name.role.sql
--                            ^ - entity

-- CREATE OR REPLACE ROLE IF NOT EXISTS <role name>
CREATE OR REPLACE ROLE IF NOT EXISTS role
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.role
--                ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.verb.ddl.sql
--                ^^^^ keyword.other.ddl.sql
--                     ^^ keyword.control.conditional.if.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^^^ keyword.operator.logical.sql
--                                   ^^^^ entity.name.role.sql

-- CREATE OR REPLACE ROLE <role name> <with admin clause>
CREATE OR REPLACE ROLE with WITH ADMIN lorinda@localhost
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with - meta.role
--                ^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.clause.with
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.verb.ddl.sql
--                ^^^^ keyword.other.ddl.sql
--                     ^^^^ entity.name.role.sql
--                          ^^^^ keyword.other.sql
--                               ^^^^^ storage.modifier.sql
--                                     ^^^^^^^^^^^^^^^^^ meta.role-name.sql
--                                            ^ punctuation.accessor.at.sql

-- CREATE ROLE <role name> WITH ADMIN CURRENT_ROLE
CREATE ROLE role WITH ADMIN CURRENT_ROLE
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^ entity.name.role.sql
--               ^^^^ keyword.other.sql
--                    ^^^^^ storage.modifier.sql
--                          ^^^^^^^^^^^^ support.function.user.sql

-- CREATE ROLE <role name> , <role name> , <role name>
CREATE ROLE r1, 'r2'@'%', r3@localhost;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                    ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^^ meta.role.sql entity.name.role.sql
--            ^ meta.role.sql punctuation.separator.sequence.sql
--              ^ meta.role.sql entity.name.role.sql punctuation.definition.identifier.begin.sql
--               ^^ meta.role.sql entity.name.role.sql
--                 ^ meta.role.sql entity.name.role.sql punctuation.definition.identifier.end.sql
--                  ^ meta.role.sql entity.name.role.sql punctuation.accessor.at.sql
--                   ^ meta.role.sql entity.name.role.sql punctuation.definition.identifier.begin.sql
--                    ^ meta.role.sql entity.name.role.sql constant.other.wildcard.percent.sql
--                     ^ meta.role.sql entity.name.role.sql punctuation.definition.identifier.end.sql
--                      ^ meta.role.sql punctuation.separator.sequence.sql
--                        ^^ meta.role.sql entity.name.role.sql
--                          ^ meta.role.sql entity.name.role.sql punctuation.accessor.at.sql
--                           ^^^^^^^^^ meta.role.sql entity.name.role.sql
--                                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE RULE statements
-- ----------------------------------------------------------------------------

-- CREATE RULE <rule name> (no MySQL statement)
CREATE RULE x;
--     ^^^^ - keyword.other.ddl
--          ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE SCHEMA statements
-- ----------------------------------------------------------------------------

-- CREATE SCHEMA <database name>
CREATE SCHEMA schema_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.database - meta.schema
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^^^ entity.name.struct.database.sql

-- CREATE SCHEMA IF NOT EXISTS <database name>
CREATE SCHEMA IF NOT EXISTS schema_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^^ meta.statement.create.sql - meta.database - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^ keyword.operator.logical.sql
--                   ^^^^^^ keyword.operator.logical.sql
--                          ^^^^^^^^^^^ entity.name.struct.database.sql

-- CREATE OR REPLACE SCHEMA <database name>
CREATE OR REPLACE SCHEMA schema_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.database - meta.schema
--                ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.verb.ddl.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^^^^^^ entity.name.struct.database.sql

-- <create database option> ::= CHARACTER SET = <character set name>
    CHARACTER SET = 'utf-8'
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--  ^^^^^^^^^ variable.parameter.database.sql
--            ^^^ variable.parameter.database.sql
--                ^ keyword.operator.assignment.sql
--                  ^^^^^^^ meta.string.sql string.quoted.single.sql

-- <create database option> ::= DEFAULT CHARACTER SET = <character set name>
--   | DEFAULT CHARSET = ... | COLLATE = <collation name>
    DEFAULT CHARACTER SET = 'utf-16'
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--  ^^^^^^^ variable.parameter.database.sql
--          ^^^^^^^^^ variable.parameter.database.sql
--                    ^^^ variable.parameter.database.sql
--                        ^ keyword.operator.assignment.sql
--                          ^^^^^^^^ meta.string.sql string.quoted.single.sql
    DEFAULT CHARSET=utf8
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--  ^^^^^^^ variable.parameter.database.sql
--          ^^^^^^^ variable.parameter.database.sql
--                 ^ keyword.operator.assignment.sql
    COLLATE = 'collation'
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--  ^^^^^^^ variable.parameter.database.sql
--          ^ keyword.operator.assignment.sql
--            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- <comment option> ::= COMMENT = <string literal>
    COMMENT = 'My new database'
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--  ^^^^^^^ variable.parameter.sql
--          ^ keyword.operator.assignment.sql
--            ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- <comment option> ::= COMMENT <string literal>
    COMMENT 'My new database'
-- <- meta.statement.create.sql meta.schema.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- ----------------------------------------------------------------------------
-- CREATE SEQUENCE statements
-- ----------------------------------------------------------------------------

-- CREATE SEQUENCE <sequence name> START WITH <integer> INCREMENT BY <integer>
CREATE SEQUENCE s START WITH 1 INCREMENT BY 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
-- ^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--                                           ^ - meta.statement
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
--                ^^^^^ storage.modifier.sql
--                      ^^^^ keyword.other.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^^^^^^^^ storage.modifier.sql
--                                       ^^ storage.modifier.sql
--                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE TABLE <table name>
CREATE TABLE foo
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.ddl.sql
--    ^ - keyword
--     ^^^^^ keyword.other.ddl
--          ^ - keyword
--           ^^^ entity.name.struct.table.sql

-- CREATE OR REPLACE TABLE <table name> ( <column name> <column definition> )
;CREATE OR REPLACE TABLE foo (id INTEGER PRIMARY KEY);
 -- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--                 ^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                           ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                                   ^ - meta.statement
-- <- punctuation.terminator.statement.sql - meta.statement
-- ^^^^ keyword.other.verb.ddl.sql
--      ^^ keyword.other.ddl.sql
--         ^^^^^^^ keyword.other.verb.ddl.sql
--                 ^^^^^ keyword.other.ddl.sql
--                       ^^^ entity.name.struct
--                          ^ - entity.name
--                           ^ punctuation.section.group.begin.sql
--                            ^^ meta.column-name.sql variable.other.member.declaration.sql
--                               ^^^^^^^ storage.type.sql
--                                       ^^^^^^^ storage.modifier.sql
--                                               ^^^ storage.modifier.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                   ^ punctuation.terminator.statement.sql

-- CREATE TABLE <schema name> . <table name> ( <column name> <data type> )
create table some_schema.test2( id serial );
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                            ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                         ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^^^^^^^ entity.name.struct
--                      ^ punctuation.accessor.dot
--                            ^ punctuation.section.group.begin.sql
--                              ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                 ^^^^^^ support.type.sql
--                                        ^ punctuation.section.group.end.sql
--                                         ^ punctuation.terminator.statement.sql

-- CREATE TABLE <schema name> . <table name> ( <column name> <data type> )
create table some_schema . test2 ( id serial );
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                               ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE TEMPORARY TABLE <table name> ( <column name> <data type> )
create temporary table "testing123" (id integer);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^ meta.statement.create.sql - meta.table - meta.group
--               ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                  ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE TABLE IF NOT EXISTS <schema name> . <table name> ( <column name> <data type> )
create table if not exists `dbo`."testing123" (id integer);
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                            ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                                        ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE TABLE IF NOT EXISTS <table name> ( <create definition> [ , ... ] ) <table options>
create table IF NOT EXISTS `testing123` (
-- <- meta.statement.create.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--                                      ^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ keyword.operator.logical.sql
--                         ^^^^^^^^^^^^ entity.name.struct.table.sql
--                                      ^ punctuation.section.group.begin.sql

    -- ------------------
    -- column definitions
    -- ------------------

-- <column name> <column definition> , ...
    `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
-- <- meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--        ^^^^ storage.type.sql
--             ^^^^^^^ keyword.other.ddl.sql
--                     ^^^^^ constant.language.boolean.false.sql
--                          ^ punctuation.separator.sequence
    `fkey` INT UNSIGNED NULL REFERENCES test2(id),
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--             ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--               ^^^^^ storage.type.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.separator.sequence.sql

-- <column name> <set type> NOT NULL
    `set` SET ('value1', 'value2') NOT NULL,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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

-- { UNIQUE KEY | KEY | FULLTEXT KEY } <index name> ( <key part> [ , ... ] )
    UNIQUE KEY `testing123_search` (`col`, `version`),
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^ storage.modifier.sql
--         ^^^ storage.modifier.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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

-- ) <table options>
) ENGINE=MyISAM AUTO_INCREMENT=42 DEFAULT CHARACTER SET=utf8;
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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

-- CREATE TABLE <table name> ( <column name> <column definition> , ... , PRIMARY KEY ( ... ) ,
--   UNIQUE ( ... ) , CONSTRAINT <constraint name> CHECK ( <search condition> ) )
create table fancy_table (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^ entity.name.struct.table.sql
--                       ^ punctuation.section.group.begin.sql
    id SERIAL,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^^^^ support.type.sql
--           ^ punctuation.separator.sequence.sql
    foreign_id integer,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--             ^^^^^^^ storage.type.sql
--                    ^ punctuation.separator.sequence.sql
    myflag boolean DEFAULT false,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^^^^ storage.type.sql
--                 ^^^^^^^ keyword.other.ddl.sql
--                         ^^^^^ constant.language.boolean.false.sql
--                              ^ punctuation.separator.sequence.sql
    mycount double  precision DEFAULT 1,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^^^^^^^^^^^^^^^^^ storage.type.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.separator.sequence.sql
    fancy_column character  varying(42) DEFAULT 'nice'::character varying,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.without
--                      ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.without.sql
--                                       ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.without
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.without
--                       ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.without.sql
--                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.without
--                                                                                       ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.without.sql
--                                                                                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.without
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^ meta.column-name
--              ^^^^^^^^^^^^^ storage.type
--                      ^ constant.numeric
--                       ^ punctuation.separator.sequence
--                         ^ constant.numeric
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^ meta.number.integer.decimal constant.numeric.value
--                                     ^ punctuation.separator.sequence.sql
    primary key (id),
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^ storage.modifier.sql
--          ^^^ storage.modifier.sql
--              ^ punctuation.section.group.begin.sql
--               ^^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                  ^ punctuation.separator.sequence.sql
    UNIQUE (foreign_id),
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^ storage.modifier.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^^^^^ meta.column-name.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.separator.sequence.sql
    CONSTRAINT fancy_table_valid1 CHECK (id <> foreign_id)
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql

-- CREATE TABLE <table name> LIKE <table name>
CREATE TABLE foo LIKE bar;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                       ^ - meta.statement
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--               ^^^^ keyword.other.sql
--                    ^^^ meta.table-name.sql
--                       ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <create definition> , ... ) <table option> , ...
CREATE TABLE foo (col1, col2)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.ddl.sql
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
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^ variable.parameter.sql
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
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^^^ variable.parameter.sql
--                    ^^^ variable.parameter.sql
--                        ^ keyword.operator.assignment.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^ punctuation.separator.sequence.sql
    CHARACTER SET = 'utf-16',
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^ variable.parameter.sql
--            ^^^ variable.parameter.sql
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
--  ^^^^^^^ variable.parameter.sql
--          ^^^^^^^ variable.parameter.sql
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
--  ^^^^ variable.parameter.sql
--       ^^^^^^^^^ variable.parameter.sql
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
--  ^^^^^ variable.parameter.sql
--        ^^^^^^^^^ variable.parameter.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.sql
--       ^^^^^^ storage.modifier.sql
--              ^^^^^^^^^^ storage.modifier.sql
;
-- <- punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <create definition> , ... ) <partition options>
CREATE
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
    TABLE
-- <- meta.statement.create.sql - meta.table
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
--  ^^^^^^^^^ keyword.other.sql
--            ^^ keyword.other.sql
        LINEAR HASH( 20 + YEAR(col2) )
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^ support.function.sql
--           ^^^^ meta.group.sql
--           ^ punctuation.section.group.begin.sql
--            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.section.group.end.sql
        LIST()
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^ support.function.sql
--          ^^ meta.group.sql
--          ^ punctuation.section.group.begin.sql
--           ^ punctuation.section.group.end.sql
        SYSTEM_TIME INTERVAL 10 DAY LIMIT 10
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^^ keyword.other.sql
--                  ^^^^^^^^ storage.type.interval.sql
--                           ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^^^ keyword.other.unit.sql
--                                  ^^^^^ keyword.other.sql
--                                        ^^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <partition options> ::= ... PARTITIONS <unsigned integer> SUBPARTITION BY ...
    PARTITIONS 3
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ keyword.other.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    SUBPARTITION BY
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^ keyword.other.sql
--               ^^ keyword.other.sql
        LINEAR HASH(10 + 20)
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^ storage.modifier.sql
--             ^^^^ support.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ keyword.operator.arithmetic.sql
--                       ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.section.group.end.sql

-- SUBPARTITION BY LINEAR KEY ( <column name> [ , ... ] ) SUBPARTITIONS <unsigned integer>
        LINEAR KEY(col1, col2)
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^ storage.modifier.sql
--             ^^^ support.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^^^^ meta.column-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^ meta.column-name.sql
--                           ^ punctuation.section.group.end.sql
        SUBPARTITIONS 3
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^^^^ keyword.other.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- ( <partition definition> [ , ... ] )
    (
-- <- meta.statement.create.sql meta.table.sql
-- ^^ meta.statement.create.sql meta.table.sql
--  ^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--  ^ punctuation.section.group.begin.sql
        PARTITION partition1
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--      ^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ entity.name.struct.partition.sql
            VALUES LESS THAN MAXVALUE
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^^^^ keyword.operator.comparison.sql
--                      ^^^^ keyword.operator.comparison.sql
--                           ^^^^^^^^ constant.language.sql
            VALUES LESS THAN (20)
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^^^^ keyword.operator.comparison.sql
--                      ^^^^ keyword.operator.comparison.sql
--                           ^^^^ meta.group.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.section.group.end.sql
            ENGINE = engine_name
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^ variable.parameter.sql
--                 ^ keyword.operator.comparison.sql
            COMMENT = 'comment_text'
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^ variable.parameter.sql
--                  ^ keyword.operator.assignment.sql
--                    ^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
            DATA DIRECTORY = 'data_dir'
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^ variable.parameter.sql
--               ^^^^^^^^^ variable.parameter.sql
--                         ^ keyword.operator.comparison.sql
--                           ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
            INDEX DIRECTORY = 'index_dir'
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^ variable.parameter.sql
--                ^^^^^^^^^ variable.parameter.sql
--                          ^ keyword.operator.comparison.sql
--                            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
            MAX_ROWS = 20
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^ variable.parameter.sql
--                   ^ keyword.operator.comparison.sql
--                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
            MIN_ROWS = 4
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^ variable.parameter.sql
--                   ^ keyword.operator.comparison.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
            TABLESPACE = tablespace_name
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^^^^ variable.parameter.sql
--                     ^ keyword.operator.assignment.sql
--                       ^^^^^^^^^^^^^^^ meta.other-name.sql
            NODEGROUP = 32
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--          ^^^^^^^^^ variable.parameter.sql
--                    ^ keyword.operator.comparison.sql
--                      ^^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- ( <subpartition definition> [ , ... ] )
            (
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^ meta.group.partitions.sql - meta.sequence meta.sequence
--          ^^ meta.group.partitions.sql meta.group.partitions.sql
--          ^ punctuation.section.group.begin.sql
                subpartition partition1
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--              ^^^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^^^^ entity.name.struct.partition.sql
                    ENGINE engine_name
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                  ^^^^^^ variable.parameter.sql
--                         ^^^^^^^^^^^ meta.group.partitions.sql
                    COMMENT 'comment_text'
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                  ^^^^^^^ variable.parameter.sql
--                          ^^^^^^^^^^^^^^ string.quoted.single.sql

-- , <subpartition definition>
              , subpartition partition2
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^^^^ entity.name.struct.partition.sql
            ),
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^ meta.group.partitions.sql meta.group.partitions.sql
--          ^ punctuation.section.group.end.sql
--           ^ meta.group.partitions.sql - meta.sequence meta.sequence
--           ^ punctuation.separator.sequence.sql

-- <partition definition> ::= PARTITION <partition name> VALUES IN ( <value list> )
--   STORAGE ENGINE = <engine name>
        PARTITION partition2
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--      ^^^^^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ entity.name.struct.partition.sql
            VALUES IN ("value1", "value2", "value3")
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^^ keyword.operator.comparison.sql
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
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.partitions.sql
--          ^^^^^^^ variable.parameter.sql
--                  ^^^^^^ variable.parameter.sql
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

-- CREATE USER IF NOT EXISTS <account name> [ <authentication option> ] , ... <tls requirement>
--   <user resource clause> <account lock option> <password option>
CREATE USER IF NOT EXISTS
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ keyword.operator.logical.sql
    user1,
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^ entity.name.role.sql
--       ^ punctuation.separator.sequence.sql

-- <account name> IDENTIFIED BY <string literal>
    user2@localhost IDENTIFIED BY 'password',
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^^^^^^^^ entity.name.role.sql
--       ^ punctuation.accessor.at.sql
--                  ^^^^^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.ddl.sql
--                                ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ punctuation.separator.sequence.sql

-- <account name> IDENTIFIED BY PASSWORD <string literal>
    'user3@'@'%' IDENTIFIED BY PASSWORD 'password_hash',
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^^^^^ entity.name.role.sql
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

-- <account name> IDENTIFIED VIA <authentication rule> , ...
    user4 IDENTIFIED VIA
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^ entity.name.role.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^^ keyword.other.ddl.sql

-- <authentication rule> ::= <authentication plugin>
        auth_plugin1,
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                  ^ punctuation.separator.sequence.sql

-- <authentication rule> ::= <authentication plugin> AS <string literal>
        auth_plugin2 AS 'auth_string',
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ punctuation.separator.sequence.sql

-- <authentication rule> ::= <authentication plugin> USING <string literal>
        auth_plugin3 USING 'auth_string',
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^^^^ keyword.other.ddl.sql
--                         ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ punctuation.separator.sequence.sql

-- <authentication rule> ::= <authentication plugin> AS PASSWORD ( <string literal> )
        auth_plugin4 AS PASSWORD('password')
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--      ^^^^^^^^^^^^ meta.other-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                      ^^^^^^^^ support.function.sql
--                              ^^^^^^^^^^^^ meta.group.sql
--                              ^ punctuation.section.arguments.begin.sql
--                               ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ punctuation.section.arguments.end.sql

-- <tls requirement> ::= REQUIRE NONE
    REQUIRE NONE
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^ constant.language.null.sql

-- <tls requirement> ::= REQUIRE <tls option> AND <tls option> <tls option> AND <tls option>
    REQUIRE SSL AND CIPHER 'ciphername' X509 AND SUBJECT 'subject'
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^ constant.language.sql
--              ^^^ keyword.operator.logical.sql
--                  ^^^^^^ constant.language.sql
--                         ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^^^^ constant.language.sql
--                                           ^^^ keyword.operator.logical.sql
--                                               ^^^^^^^ constant.language.sql
--                                                       ^^^^^^^^^ meta.string.sql string.quoted.single.sql

-- <user resource clause> ::= WITH MAX_QUERIES_PER_HOUR <count>
    WITH MAX_QUERIES_PER_HOUR 5
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <user resource clause> ::= WITH MAX_UPDATES_PER_HOUR <count>
    WITH MAX_UPDATES_PER_HOUR 5
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <user resource clause> ::= WITH MAX_CONNECTIONS_PER_HOUR <count>
    WITH MAX_CONNECTIONS_PER_HOUR 5
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <user resource clause> ::= WITH MAX_USER_CONNECTIONS <count>
    WITH MAX_USER_CONNECTIONS 5
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <user resource clause> ::= WITH MAX_STATEMENT_TIME <time>
    WITH MAX_STATEMENT_TIME 5
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.clause.with.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^^^^^^^^^^^^ constant.language.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <account lock option> ::= ACCOUNT LOCK
    ACCOUNT LOCK
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^ constant.language.sql

-- <account lock option> ::= ACCOUNT UNLOCK
    ACCOUNT UNLOCK
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^^^^ constant.language.sql

-- <password option> ::= PASSWORD EXPIRE DEFAULT
    PASSWORD EXPIRE DEFAULT
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^ constant.language.default.sql

-- <password option> ::= PASSWORD EXPIRE NEVER
    PASSWORD EXPIRE NEVER
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ constant.language.sql

-- <password option> ::= PASSWORD EXPIRE INTERVAL <unsigned integer> DAY
    PASSWORD EXPIRE INTERVAL 5 DAY
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^ storage.type.interval.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^^ keyword.other.unit.sql

-- CREATE TEMPORARY TABLE IF NOT EXISTS <table name> ( <column name> <data type> , ... )
CREATE TEMPORARY TABLE IF NOT EXISTS foo (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl
--               ^^^^^ keyword.other.ddl
--                     ^^ keyword.control.conditional.if.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^^^ keyword.operator.logical.sql
--                                   ^^^ entity.name.struct.table
--                                       ^ punctuation.section.group.begin.sql
    bar NVARCHAR(400),
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^^^^^^^^ support.type.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.section.group.end.sql
--                   ^ punctuation.separator.sequence.sql
    baz INT
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^^^ storage.type.sql
);
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql

-- CREATE TABLE <table name> ( <column name> <column definition> , ... )
CREATE TABLE jokes
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^ entity.name.struct.table.sql
  (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^ meta.column-name.sql variable.other.member.declaration.sql
--   ^^^ storage.type.sql
--       ^^^ keyword.operator.logical.sql
--           ^^^^ constant.language.null.sql
--                ^^^^^^^^^^^^^^ storage.modifier.sql
--                               ^^^^^^^ storage.modifier.sql
--                                       ^^^ storage.modifier.sql
--                                          ^ punctuation.separator.sequence.sql
  joke TEXT NOT NULL);
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                   ^ - meta.statement
-- ^^^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^^ storage.type.sql
--          ^^^ keyword.operator.logical.sql
--              ^^^^ constant.language.null.sql
--                  ^ punctuation.section.group.end.sql
--                   ^ punctuation.terminator.statement.sql
-- LOAD DATA INFILE <file name> INTO TABLE <table name> FIELDS TERMINATED BY <string literal>
--   LINES TERMINATED BY <string literal> ( <column name> )
LOAD DATA INFILE '/tmp/jokes.txt' INTO TABLE jokes
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.verb.dml.sql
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

-- CREATE TEMPORARY TABLE <table name> LIKE <table name>
CREATE TEMPORARY TABLE temporary_table LIKE target_table;
-- <- meta.statement.create.sql - meta.table
-- ^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                      ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ - meta.table
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.table.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^ keyword.other.ddl.sql
--                     ^^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                                     ^^^^ keyword.other.sql
--                                          ^^^^^^^^^^^^ meta.table-name.sql
--                                                      ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <column definition> , ... ) <table options>
CREATE TABLE t (a INT AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                                    ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE TABLE <table name> <query expression>
CREATE TABLE t2 SELECT * FROM t;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.statement.select - meta.table
--     ^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--              ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                             ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^^^^^^ keyword.other.verb.dml.sql
--                     ^ constant.other.wildcard.asterisk.sql
--                       ^^^^ keyword.other.dml.sql
--                            ^ meta.table-name.sql
--                             ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> AS <query expression>
CREATE TABLE t3 AS SELECT * FROM t;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.statement.select - meta.table
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                 ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                                ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^ keyword.other.verb.dml.sql
--                        ^ constant.other.wildcard.asterisk.sql
--                          ^^^^ keyword.other.dml.sql
--                               ^ meta.table-name.sql
--                                ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> VECTOR ( <length> ) , <column name> VECTOR , ... )
CREATE TABLE emb (id INT, v VECTOR(3), w VECTOR);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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

-- CREATE TABLE <table name> IGNORE <query expression>
CREATE TABLE t IGNORE SELECT * FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                    ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                                   ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^^^^^^ keyword.other.ddl.sql
--                    ^^^^^^ keyword.other.verb.dml.sql
--                           ^ constant.other.wildcard.asterisk.sql
--                             ^^^^ keyword.other.dml.sql
--                                  ^ meta.table-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> REPLACE AS <query expression>
CREATE TABLE t REPLACE AS SELECT * FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                        ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                                       ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^^^^^^^ keyword.other.ddl.sql
--                     ^^ keyword.operator.assignment.as.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ constant.other.wildcard.asterisk.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                       ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <create definition> ) IGNORE AS <query expression>
CREATE TABLE t (a INT) IGNORE AS SELECT a FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                               ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^ keyword.other.ddl.sql
--                            ^^ keyword.operator.assignment.as.sql
--                               ^^^^^^ keyword.other.verb.dml.sql
--                                      ^ meta.column-name.sql
--                                        ^^^^ keyword.other.dml.sql
--                                             ^ meta.table-name.sql
--                                              ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <create definition> ) PARTITION BY HASH ( <expression> )
--   SUBPARTITION BY KEY ( <column name> ) SUBPARTITIONS <unsigned integer>
CREATE TABLE t (a INT) PARTITION BY HASH (a) SUBPARTITION BY KEY (a) SUBPARTITIONS 2;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^^^^ keyword.other.sql
--                               ^^ keyword.other.sql
--                                  ^^^^ support.function.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^ meta.column-name.sql
--                                         ^ punctuation.section.group.end.sql
--                                           ^^^^^^^^^^^^ keyword.other.sql
--                                                        ^^ keyword.other.sql
--                                                           ^^^ support.function.sql
--                                                               ^ punctuation.section.group.begin.sql
--                                                                ^ meta.column-name.sql
--                                                                 ^ punctuation.section.group.end.sql
--                                                                   ^^^^^^^^^^^^^ keyword.other.sql
--                                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                  ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> COLLATE <collation name> )
CREATE TABLE t (c VARCHAR(10) COLLATE utf8mb4_bin);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                       ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                        ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                            ^^^^^^^ keyword.other.sql
--                                    ^^^^^^^^^^^ support.constant.sql
--                                               ^ punctuation.section.group.end.sql
--                                                ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> AS ( <expression> ) VIRTUAL ,
--   <column name> <data type> GENERATED ALWAYS AS ( <expression> ) STORED NOT NULL )
CREATE TABLE t (a INT, b INT AS (a + 1) VIRTUAL, c INT GENERATED ALWAYS AS (a * 2) STORED NOT NULL);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                       ^^^ storage.type.sql
--                           ^^ keyword.operator.assignment.as.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^ meta.column-name.sql
--                                 ^ keyword.operator.arithmetic.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.section.group.end.sql
--                                      ^^^^^^^ storage.modifier.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                 ^^^ storage.type.sql
--                                                     ^^^^^^^^^ storage.modifier.sql
--                                                               ^^^^^^ storage.modifier.sql
--                                                                      ^^ keyword.operator.assignment.as.sql
--                                                                         ^ punctuation.section.group.begin.sql
--                                                                          ^ meta.column-name.sql
--                                                                            ^ keyword.operator.arithmetic.sql
--                                                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                               ^ punctuation.section.group.end.sql
--                                                                                 ^^^^^^ storage.modifier.sql
--                                                                                        ^^^ keyword.operator.logical.sql
--                                                                                            ^^^^ constant.language.null.sql
--                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> UNIQUE KEY ,
--   <column name> <data type> KEY , <column name> <data type> DEFAULT ( <expression> ) )
CREATE TABLE t (a INT UNIQUE KEY, b INT KEY, c INT DEFAULT (a + 1));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                    ^^^^^^ storage.modifier.sql
--                           ^^^ storage.modifier.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                  ^^^ storage.type.sql
--                                      ^^^ storage.modifier.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^ meta.column-name.sql variable.other.member.declaration.sql
--                                             ^^^ storage.type.sql
--                                                 ^^^^^^^ keyword.other.ddl.sql
--                                                         ^ punctuation.section.group.begin.sql
--                                                          ^ meta.column-name.sql
--                                                            ^ keyword.operator.arithmetic.sql
--                                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                               ^ punctuation.section.group.end.sql
--                                                                ^ punctuation.section.group.end.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( LIKE <table name> )
CREATE TABLE t (LIKE u);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                     ^ - meta.statement - meta.table
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^^ keyword.other.sql
--                   ^ meta.table-name.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( ... ) PARTITION BY RANGE COLUMNS ( <column name> ) ( <partition definition> )
CREATE TABLE t (a INT) PARTITION BY RANGE COLUMNS (a) (PARTITION p0 VALUES LESS THAN (10));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                        ^ - meta.statement - meta.table
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^^^^ keyword.other.sql
--                               ^^ keyword.other.sql
--                                  ^^^^^ support.function.sql
--                                        ^^^^^^^ keyword.other.sql
--                                                ^ punctuation.section.group.begin.sql
--                                                 ^ meta.column-name.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^^^^^^^^^ keyword.other.ddl.sql
--                                                               ^^ entity.name.struct.partition.sql
--                                                                  ^^^^^^ keyword.other.ddl.sql
--                                                                         ^^^^ keyword.operator.comparison.sql
--                                                                              ^^^^ keyword.operator.comparison.sql
--                                                                                   ^ punctuation.section.group.begin.sql
--                                                                                    ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.section.group.end.sql
--                                                                                        ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( ... ) PARTITION BY KEY ALGORITHM = 2 ( <column name> ) PARTITIONS <unsigned integer>
CREATE TABLE t (a INT) PARTITION BY KEY ALGORITHM = 2 (a) PARTITIONS 4;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                    ^ - meta.statement - meta.table
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^^^^ keyword.other.sql
--                               ^^ keyword.other.sql
--                                  ^^^ support.function.sql
--                                      ^^^^^^^^^ keyword.other.ddl.sql
--                                                ^ keyword.operator.assignment.sql
--                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^ meta.column-name.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                        ^^^^^^^^^^ keyword.other.sql
--                                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> VISIBLE , <column name> <data type> INVISIBLE )
CREATE TABLE t (a INT VISIBLE, b INT INVISIBLE);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                             ^ - meta.statement - meta.table
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^ storage.modifier.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.column-name.sql variable.other.member.declaration.sql
--                               ^^^ storage.type.sql
--                                   ^^^^^^^^^ storage.modifier.sql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( ... ) TABLESPACE <tablespace name> STORAGE DISK
CREATE TABLE t (a INT) TABLESPACE ts STORAGE DISK;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                               ^ - meta.statement - meta.table
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^^^^^ variable.parameter.sql
--                                ^^ meta.other-name.sql
--                                   ^^^^^^^ variable.parameter.sql
--                                           ^^^^ constant.language.sql
--                                               ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( ... ) PARTITION BY LIST COLUMNS ( <column name> ) (split over lines)
CREATE TABLE t (a INT)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
  PARTITION
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^^^^^^ keyword.other.sql
  BY LIST
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^ meta.statement.create.sql meta.table.sql
-- ^ keyword.other.sql
--   ^^^^ support.function.sql
  COLUMNS (a)
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^^^^ keyword.other.sql
--        ^ punctuation.section.group.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.group.end.sql
  (PARTITION p0 VALUES
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.partition.sql
--              ^^^^^^ keyword.other.ddl.sql
   LESS
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^ meta.statement.create.sql meta.table.sql
-- ^^^^ keyword.operator.comparison.sql
   THAN (10));
-- <- meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--           ^ - meta.statement - meta.table
-- ^^^^ keyword.operator.comparison.sql
--      ^ punctuation.section.group.begin.sql
--       ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^ punctuation.section.group.end.sql
--          ^ punctuation.section.group.end.sql
--           ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> ) STORAGE ENGINE = <engine name>
--   DEFAULT CHARACTER SET = <character set name> (split over lines)
CREATE TABLE t (a INT) STORAGE
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^^ variable.parameter.sql
ENGINE = InnoDB DEFAULT CHARACTER
-- <- meta.statement.create.sql meta.table.sql variable.parameter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ variable.parameter.sql
--     ^ keyword.operator.assignment.sql
--              ^^^^^^^ variable.parameter.sql
--                      ^^^^^^^^^ variable.parameter.sql
SET = utf8mb4;
-- <- meta.statement.create.sql meta.table.sql variable.parameter.sql
-- ^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--           ^ - meta.statement - meta.table
--  ^ keyword.operator.assignment.sql
--           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TABLESPACE statements
-- ----------------------------------------------------------------------------

-- CREATE TABLESPACE <tablespace name> ADD DATAFILE <file name> ENGINE = <engine name>
CREATE TABLESPACE ts ADD DATAFILE 'ts.ibd' ENGINE = InnoDB;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^^ meta.statement.create.sql - meta.tablespace
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.tablespace.sql
--                                                        ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^ entity.name.struct.other.sql
--                   ^^^ keyword.other.ddl.sql
--                       ^^^^^^^^ keyword.other.ddl.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^^^^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^^^^ variable.parameter.sql
--                                                ^ keyword.operator.assignment.sql
--                                                        ^ punctuation.terminator.statement.sql

-- CREATE UNDO TABLESPACE <tablespace name> ADD DATAFILE <file name>
CREATE UNDO TABLESPACE ts ADD DATAFILE 'ts.ibu';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^^^^^^^ meta.statement.create.sql - meta.tablespace
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.tablespace.sql
--                                             ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^ keyword.other.ddl.sql
--                     ^^ entity.name.struct.other.sql
--                        ^^^ keyword.other.ddl.sql
--                            ^^^^^^^^ keyword.other.ddl.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^^^^^^ meta.string.sql string.quoted.single.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                             ^ punctuation.terminator.statement.sql

-- CREATE TABLESPACE <tablespace name> ADD DATAFILE <file name> AUTOEXTEND_SIZE = <value>
--   FILE_BLOCK_SIZE = <value> ENCRYPTION = 'Y' ENGINE_ATTRIBUTE = <string literal>
CREATE TABLESPACE ts ADD DATAFILE 'ts.ibd' AUTOEXTEND_SIZE = 4M FILE_BLOCK_SIZE = 8192 ENCRYPTION = 'Y' ENGINE_ATTRIBUTE = '{}';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^^ meta.statement.create.sql - meta.tablespace
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.tablespace.sql
--                                                                                                                             ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^ entity.name.struct.other.sql
--                   ^^^ keyword.other.ddl.sql
--                       ^^^^^^^^ keyword.other.ddl.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^^^^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^^^^^^^^^^^^^ variable.parameter.sql
--                                                         ^ keyword.operator.assignment.sql
--                                                              ^^^^^^^^^^^^^^^ variable.parameter.sql
--                                                                              ^ keyword.operator.assignment.sql
--                                                                                ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                     ^^^^^^^^^^ variable.parameter.sql
--                                                                                                ^ keyword.operator.assignment.sql
--                                                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                   ^ meta.string.sql string.quoted.single.sql
--                                                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                      ^^^^^^^^^^^^^^^^ variable.parameter.sql
--                                                                                                                       ^ keyword.operator.assignment.sql
--                                                                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                          ^^ meta.string.sql string.quoted.single.sql
--                                                                                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                             ^ punctuation.terminator.statement.sql

-- CREATE TABLESPACE <tablespace name> ADD DATAFILE <file name> USE LOGFILE GROUP <logfile group>
--   INITIAL_SIZE <value> EXTENT_SIZE <value> MAX_SIZE <value> NODEGROUP <value> WAIT
--   COMMENT <string literal> ENGINE <engine name>
CREATE TABLESPACE ts ADD DATAFILE 'ts.dat' USE LOGFILE GROUP lg INITIAL_SIZE 512M EXTENT_SIZE 1M MAX_SIZE 1G NODEGROUP 1 WAIT COMMENT 'x' ENGINE NDB;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^^ meta.statement.create.sql - meta.tablespace
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.tablespace.sql
--                                                                                                                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^ entity.name.struct.other.sql
--                   ^^^ keyword.other.ddl.sql
--                       ^^^^^^^^ keyword.other.ddl.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^^^^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^ keyword.other.ddl.sql
--                                             ^^^^^^^ keyword.other.ddl.sql
--                                                     ^^^^^ keyword.other.ddl.sql
--                                                           ^^ meta.other-name.sql
--                                                              ^^^^^^^^^^^^ variable.parameter.sql
--                                                                                ^^^^^^^^^^^ variable.parameter.sql
--                                                                                               ^^^^^^^^ variable.parameter.sql
--                                                                                                           ^^^^^^^^^ variable.parameter.sql
--                                                                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                       ^^^^ storage.modifier.sql
--                                                                                                                            ^^^^^^^ variable.parameter.sql
--                                                                                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                                     ^ meta.string.sql string.quoted.single.sql
--                                                                                                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                                        ^^^^^^ variable.parameter.sql
--                                                                                                                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TRANSFORM statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSFORM FOR <type name> <group name> ( <to sql> ) (no MySQL statement)
CREATE TRANSFORM FOR t g (TO SQL WITH FUNCTION f);
--     ^^^^^^^^^ - keyword.other.ddl - meta.transform
--                   ^ - meta.transform - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE TRANSLATION statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSLATION <transliteration name> (no MySQL statement)
CREATE TRANSLATION x;
--     ^^^^^^^^^^^ - keyword.other.ddl
--                 ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE TRIGGER statements
-- ----------------------------------------------------------------------------

-- CREATE TRIGGER <trigger name> BEFORE INSERT ON <table name> FOR EACH ROW
--   <transition variable assignment>
CREATE TRIGGER tr BEFORE INSERT ON t FOR EACH ROW SET NEW.a = 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.statement.set - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.set
--                                                ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.set.sql
--                                                             ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^ keyword.other.ddl.sql
--                              ^^ keyword.other.sql
--                                 ^ meta.table-name.sql
--                                   ^^^ keyword.other.ddl.sql
--                                       ^^^^ storage.modifier.sql
--                                            ^^^ storage.modifier.sql
--                                                ^^^ keyword.other.verb.session.sql
--                                                    ^^^ variable.language.transition.sql
--                                                       ^ punctuation.accessor.dot.sql - meta.column-name
--                                                        ^ meta.column-name.sql
--                                                          ^ keyword.operator.assignment.sql
--                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^ punctuation.terminator.statement.sql

-- CREATE <definer clause> TRIGGER <trigger name> BEFORE INSERT ON <table name> FOR EACH ROW
--   <transition variable assignment>
CREATE DEFINER = CURRENT_USER TRIGGER trg BEFORE INSERT ON t FOR EACH ROW SET NEW.a = 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.set - meta.trigger
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.set
--                                                                        ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.set.sql
--                                                                                     ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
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
--                                                                        ^^^ keyword.other.verb.session.sql
--                                                                            ^^^ variable.language.transition.sql
--                                                                               ^ punctuation.accessor.dot.sql
--                                                                                ^ meta.column-name.sql
--                                                                                  ^ keyword.operator.assignment.sql
--                                                                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                     ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER IF NOT EXISTS <trigger name> AFTER UPDATE ON <table name> FOR EACH ROW
--   FOLLOWS <trigger name> <trigger body>
CREATE TRIGGER IF NOT EXISTS tr AFTER UPDATE ON t FOR EACH ROW FOLLOWS tr0 SET @x = 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                         ^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.set.sql
--                                                                                   ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^ keyword.operator.logical.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^^ entity.name.struct.other.sql
--                              ^^^^^ keyword.other.ddl.sql
--                                    ^^^^^^ keyword.other.ddl.sql
--                                           ^^ keyword.other.sql
--                                              ^ meta.table-name.sql
--                                                ^^^ keyword.other.ddl.sql
--                                                    ^^^^ storage.modifier.sql
--                                                         ^^^ storage.modifier.sql
--                                                             ^^^^^^^ keyword.other.ddl.sql
--                                                                     ^^^ meta.other-name.sql
--                                                                         ^^^ keyword.other.verb.session.sql
--                                                                             ^ variable.other.sql punctuation.definition.variable.sql
--                                                                              ^ variable.other.sql
--                                                                                ^ keyword.operator.assignment.sql
--                                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                   ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> AFTER DELETE ON <table name> FOR EACH ROW
--   PRECEDES <trigger name> <trigger body>
CREATE TRIGGER tr AFTER DELETE ON t FOR EACH ROW PRECEDES tr0 DELETE FROM u WHERE id = 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                                      ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^ keyword.other.ddl.sql
--                                      ^^^^ storage.modifier.sql
--                                           ^^^ storage.modifier.sql
--                                               ^^^^^^^^ keyword.other.ddl.sql
--                                                        ^^^ meta.other-name.sql
--                                                            ^^^^^^ keyword.other.verb.dml.sql
--                                                                   ^^^^ keyword.other.dml.sql
--                                                                        ^ meta.table-name.sql
--                                                                          ^^^^^ keyword.other.dml.sql
--                                                                                ^^ meta.column-name.sql
--                                                                                   ^ keyword.operator.comparison.sql
--                                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                      ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> BEFORE UPDATE ON <table name> FOR EACH ROW <compound statement>
CREATE TRIGGER tr BEFORE UPDATE ON t FOR EACH ROW
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^ keyword.other.ddl.sql
--                              ^^ keyword.other.sql
--                                 ^ meta.table-name.sql
--                                   ^^^ keyword.other.ddl.sql
--                                       ^^^^ storage.modifier.sql
--                                            ^^^ storage.modifier.sql
BEGIN
-- <- meta.statement.create.sql meta.trigger.sql meta.block.sql keyword.control.flow.begin.sql
-- ^^ meta.statement.create.sql meta.trigger.sql meta.block.sql
-- ^^ keyword.control.flow.begin.sql
    SET NEW.b = 1;
-- <- meta.statement.create.sql meta.trigger.sql meta.block.sql
-- ^ meta.statement.create.sql meta.trigger.sql meta.block.sql
--  ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.set.sql
--               ^ meta.statement.create.sql meta.trigger.sql meta.block.sql
--  ^^^ keyword.other.verb.session.sql
--      ^^^ variable.language.transition.sql
--         ^ punctuation.accessor.dot.sql
--          ^ meta.column-name.sql
--            ^ keyword.operator.assignment.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.trigger.sql meta.block.sql keyword.control.flow.end.sql
-- ^ - meta.statement
-- ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> BEFORE INSERT ON <schema name> . <table name> FOR EACH ROW
--   <trigger body>
CREATE TRIGGER tr BEFORE INSERT ON s.t FOR EACH ROW SET NEW.a = 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                  ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.set.sql
--                                                               ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^ keyword.other.ddl.sql
--                              ^^ keyword.other.sql
--                                 ^ meta.table-name.sql
--                                  ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                   ^ meta.table-name.sql
--                                     ^^^ keyword.other.ddl.sql
--                                         ^^^^ storage.modifier.sql
--                                              ^^^ storage.modifier.sql
--                                                  ^^^ keyword.other.verb.session.sql
--                                                      ^^^ variable.language.transition.sql
--                                                         ^ punctuation.accessor.dot.sql
--                                                          ^ meta.column-name.sql
--                                                            ^ keyword.operator.assignment.sql
--                                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                               ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> AFTER UPDATE ON <table name> FOR EACH ROW
--   PRECEDES <schema name> . <trigger name> <trigger body>
CREATE TRIGGER tr AFTER UPDATE ON t FOR EACH ROW PRECEDES s.tr2 INSERT INTO log VALUES (NEW.a);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.insert.sql
--                                                                                            ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^ keyword.other.ddl.sql
--                                      ^^^^ storage.modifier.sql
--                                           ^^^ storage.modifier.sql
--                                               ^^^^^^^^ keyword.other.ddl.sql
--                                                        ^ meta.other-name.sql
--                                                         ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                                          ^^^ meta.other-name.sql
--                                                              ^^^^^^ keyword.other.verb.dml.sql
--                                                                     ^^^^ keyword.other.dml.sql
--                                                                          ^^^ meta.table-name.sql
--                                                                              ^^^^^^ keyword.other.dml.II.sql
--                                                                                     ^ meta.group.sql punctuation.section.group.begin.sql
--                                                                                      ^^^ meta.group.sql meta.column-name.sql
--                                                                                         ^ meta.group.sql meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                          ^ meta.group.sql meta.column-name.sql
--                                                                                           ^ meta.group.sql punctuation.section.group.end.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- CREATE OR REPLACE TRIGGER <trigger name> BEFORE DELETE ON <table name> FOR EACH ROW
--   <trigger body> (MariaDB)
CREATE OR REPLACE TRIGGER tr BEFORE DELETE ON t FOR EACH ROW SET @a = OLD.a;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.trigger
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                           ^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.set.sql
--                                                                         ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.verb.ddl.sql
--                ^^^^^^^ keyword.other.ddl.sql
--                        ^^ entity.name.struct.other.sql
--                           ^^^^^^ keyword.other.ddl.sql
--                                  ^^^^^^ keyword.other.ddl.sql
--                                         ^^ keyword.other.sql
--                                            ^ meta.table-name.sql
--                                              ^^^ keyword.other.ddl.sql
--                                                  ^^^^ storage.modifier.sql
--                                                       ^^^ storage.modifier.sql
--                                                           ^^^ keyword.other.verb.session.sql
--                                                               ^ variable.other.sql punctuation.definition.variable.sql
--                                                                ^ variable.other.sql
--                                                                  ^ keyword.operator.assignment.sql
--                                                                    ^^^ meta.column-name.sql
--                                                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                        ^ meta.column-name.sql
--                                                                         ^ punctuation.terminator.statement.sql

-- CREATE <definer clause> TRIGGER <schema name> . <trigger name> AFTER INSERT ON <table name>
--   FOR EACH ROW FOLLOWS <trigger name> <trigger body> (split over lines)
CREATE DEFINER = CURRENT_USER TRIGGER s.tr
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.trigger
--                            ^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^^^^^^^^ meta.function-call.sql support.function.user.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^ entity.name.struct.other.sql
--                                     ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                                      ^^ entity.name.struct.other.sql
    AFTER INSERT
-- <- meta.statement.create.sql meta.trigger.sql
-- ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--  ^^^^^ keyword.other.ddl.sql
--        ^^^^^^ keyword.other.ddl.sql
    ON t
-- <- meta.statement.create.sql meta.trigger.sql
-- ^^^^^ meta.statement.create.sql meta.trigger.sql
--  ^^ keyword.other.sql
--     ^ meta.table-name.sql
    FOR EACH
-- <- meta.statement.create.sql meta.trigger.sql
-- ^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^ storage.modifier.sql
    ROW
-- <- meta.statement.create.sql meta.trigger.sql
-- ^^^^ meta.statement.create.sql meta.trigger.sql
--  ^^^ storage.modifier.sql
    FOLLOWS tr2
-- <- meta.statement.create.sql meta.trigger.sql
-- ^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--  ^^^^^^^ keyword.other.ddl.sql
--          ^^^ meta.other-name.sql
    INSERT INTO u VALUES (NEW.a);
-- <- meta.statement.create.sql meta.trigger.sql
-- ^ meta.statement.create.sql meta.trigger.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.insert.sql
--                              ^ - meta.statement
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
--                ^^^^^^ keyword.other.dml.II.sql
--                       ^ meta.group.sql punctuation.section.group.begin.sql
--                        ^^^ meta.group.sql meta.column-name.sql
--                           ^ meta.group.sql meta.column-name.sql punctuation.accessor.dot.sql
--                            ^ meta.group.sql meta.column-name.sql
--                             ^ meta.group.sql punctuation.section.group.end.sql
--                              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TYPE statements
-- ----------------------------------------------------------------------------

-- CREATE TYPE <type name> AS ( <attribute definition> ) (no MySQL statement)
CREATE TYPE t AS (a int);
--     ^^^^ - keyword.other.ddl - meta.type
--          ^ - meta.type - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE USER statements
-- ----------------------------------------------------------------------------

-- CREATE <definer clause> EVENT <event name>
CREATE DEFINER = user@host EVENT event_name
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.event
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.event
--                         ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.event.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^^^^^ meta.role-name.sql
--                   ^ punctuation.accessor.at.sql
--                         ^^^^^ keyword.other.ddl.sql
--                               ^^^^^^^^^^ entity.name.event.sql

-- CREATE USER <account name> IDENTIFIED BY <string literal>
CREATE USER 'read' IDENTIFIED BY 'toor';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                     ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql punctuation.definition.identifier.begin.sql
--           ^^^^ entity.name.role.sql
--               ^ entity.name.role.sql punctuation.definition.identifier.end.sql
--                 ^^^^^^^^^^ keyword.other.ddl.sql
--                            ^^ keyword.other.ddl.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.terminator.statement.sql
-- GRANT <privilege type> ON *.* TO <account name>
GRANT SELECT ON * . * TO 'read';
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                             ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^^ keyword.context.sql
--              ^^^^^ meta.other-name.sql
--              ^ constant.other.wildcard.asterisk.sql
--                ^ punctuation.accessor.dot.sql
--                  ^ constant.other.wildcard.asterisk.sql
--                    ^^ keyword.context.sql
--                       ^^^^^^ meta.role-name.sql
--                       ^ punctuation.definition.identifier.begin.sql
--                            ^ punctuation.definition.identifier.end.sql
--                             ^ punctuation.terminator.statement.sql
-- FLUSH PRIVILEGES
FLUSH PRIVILEGES;
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^ meta.statement.flush.sql
--              ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^^^^ keyword.other.mysql
--              ^ punctuation.terminator.statement.sql

-- CREATE USER <account name> IDENTIFIED BY <string literal>
CREATE USER 'u'@'%' IDENTIFIED BY 'p';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                   ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql punctuation.definition.identifier.begin.sql
--           ^ entity.name.role.sql
--            ^ entity.name.role.sql punctuation.definition.identifier.end.sql
--             ^ entity.name.role.sql punctuation.accessor.at.sql
--              ^ entity.name.role.sql punctuation.definition.identifier.begin.sql
--               ^ entity.name.role.sql constant.other.wildcard.percent.sql
--                ^ entity.name.role.sql punctuation.definition.identifier.end.sql
--                  ^^^^^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.ddl.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^ meta.string.sql string.quoted.single.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^ punctuation.terminator.statement.sql

-- CREATE USER <account name>
CREATE USER u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^ meta.statement.create.sql meta.role.sql
--           ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^ meta.role.sql entity.name.role.sql
--           ^ punctuation.terminator.statement.sql

-- CREATE USER <account name> IDENTIFIED WITH <authentication plugin> AS <string literal>
--   DEFAULT ROLE <role name> , <role name>
CREATE USER u IDENTIFIED WITH plugin AS 'hash' DEFAULT ROLE r1, r2;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.role
-- ^^^^ meta.statement.create.sql - meta.clause.with - meta.role
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.clause.with
--                       ^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.clause.with
--                                                                ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^ meta.role.sql entity.name.role.sql
--            ^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                       ^^^^ meta.role.sql keyword.other.ddl.sql
--                            ^^^^^^ meta.role.sql meta.other-name.sql
--                                   ^^ meta.role.sql keyword.operator.assignment.as.sql
--                                      ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^^^ meta.role.sql meta.string.sql string.quoted.single.sql
--                                           ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                             ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                                     ^^^^ meta.role.sql keyword.other.ddl.sql
--                                                          ^^ meta.role.sql meta.role-name.sql
--                                                            ^ meta.role.sql punctuation.separator.sequence.sql
--                                                              ^^ meta.role.sql meta.role-name.sql
--                                                                ^ punctuation.terminator.statement.sql

-- CREATE USER <account name> IDENTIFIED BY RANDOM PASSWORD COMMENT <string literal>
CREATE USER u IDENTIFIED BY RANDOM PASSWORD COMMENT 'x';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                                     ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^ meta.role.sql entity.name.role.sql
--            ^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                       ^^ meta.role.sql keyword.other.ddl.sql
--                          ^^^^^^ meta.role.sql storage.modifier.mysql
--                                 ^^^^^^^^ meta.role.sql storage.modifier.sql
--                                          ^^^^^^^ meta.role.sql variable.parameter.sql
--                                                  ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                   ^ meta.role.sql meta.string.sql string.quoted.single.sql
--                                                    ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.terminator.statement.sql

-- CREATE USER <account name> ATTRIBUTE <string literal>
CREATE USER u ATTRIBUTE '{}';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                          ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^ meta.role.sql entity.name.role.sql
--            ^^^^^^^^^ meta.role.sql variable.parameter.sql
--                      ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^^ meta.role.sql meta.string.sql string.quoted.single.sql
--                         ^ meta.role.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.terminator.statement.sql

-- CREATE USER <account name> PASSWORD HISTORY DEFAULT PASSWORD REUSE INTERVAL <unsigned integer> DAY
CREATE USER u PASSWORD HISTORY DEFAULT PASSWORD REUSE INTERVAL 30 DAY;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                                                   ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^ meta.role.sql entity.name.role.sql
--            ^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                     ^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                             ^^^^^^^ meta.role.sql constant.language.default.sql
--                                     ^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                              ^^^^^ meta.role.sql keyword.other.ddl.sql
--                                                    ^^^^^^^^ meta.role.sql storage.type.interval.sql
--                                                             ^^ meta.role.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                ^^^ meta.role.sql keyword.other.unit.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- CREATE USER <account name> IDENTIFIED WITH <authentication plugin> BY RANDOM PASSWORD (split over lines)
CREATE USER u
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^ meta.role.sql entity.name.role.sql
  IDENTIFIED
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
  WITH plugin
-- <- meta.statement.create.sql meta.role.sql - meta.clause.with
-- ^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
-- ^^^ meta.role.sql keyword.other.ddl.sql
--     ^^^^^^ meta.role.sql meta.other-name.sql
  BY
-- <- meta.statement.create.sql meta.role.sql
-- ^ meta.statement.create.sql meta.role.sql
-- ^ meta.role.sql keyword.other.ddl.sql
  RANDOM
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^^^ meta.role.sql storage.modifier.mysql
  PASSWORD
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^^^^^ meta.role.sql storage.modifier.sql
  DEFAULT
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^^^^ meta.role.sql keyword.other.ddl.sql
  ROLE r1;
-- <- meta.statement.create.sql meta.role.sql
-- ^^^^^^ meta.statement.create.sql meta.role.sql
--       ^ - meta.statement
-- ^^^ meta.role.sql keyword.other.ddl.sql
--     ^^ meta.role.sql meta.role-name.sql
--       ^ punctuation.terminator.statement.sql

-- CREATE USER <account name> FAILED_LOGIN_ATTEMPTS <unsigned integer> PASSWORD_LOCK_TIME UNBOUNDED
CREATE USER u FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME UNBOUNDED;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.user
--                                                                ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^ meta.role.sql entity.name.role.sql
--            ^^^^^^^^^^^^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                  ^ meta.role.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^^^^^^^^^^^^^^^^^^ meta.role.sql keyword.other.ddl.sql
--                                                       ^^^^^^^^^ meta.role.sql constant.language.sql
--                                                                ^ punctuation.terminator.statement.sql

-- CREATE USER <user name> @ " % "
CREATE USER 'u'@"%";
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                 ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ meta.role.sql keyword.other.ddl.sql
--          ^ meta.role.sql entity.name.role.sql punctuation.definition.identifier.begin.sql
--           ^ meta.role.sql entity.name.role.sql
--            ^ meta.role.sql entity.name.role.sql punctuation.definition.identifier.end.sql
--             ^ meta.role.sql entity.name.role.sql punctuation.accessor.at.sql
--              ^ meta.role.sql entity.name.role.sql punctuation.definition.identifier.begin.sql
--               ^ meta.role.sql entity.name.role.sql constant.other.wildcard.percent.sql
--                ^ meta.role.sql entity.name.role.sql punctuation.definition.identifier.end.sql
--                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE ALGORITHM = MERGE VIEW <view name> <view column list> AS <query expression>
CREATE ALGORITHM=MERGE VIEW contactPersons(
-- <- meta.statement.create.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.view
--                     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other
--              ^ keyword.operator.assignment
--               ^^^^^ constant.language
--                     ^^^^ keyword.other.ddl
--                          ^^^^^^^^^^^^^^ entity.name.struct.other
--                                        ^ meta.group punctuation.section.group.begin
    customerName,
-- <- meta.statement.create.sql meta.view.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--  ^^^^^^^^^^^^ meta.group meta.column-name
--              ^ meta.group punctuation.separator.sequence
    firstName,
-- <- meta.statement.create.sql meta.view.sql
-- ^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^ punctuation.separator.sequence.sql
    lastName,
-- <- meta.statement.create.sql meta.view.sql
-- ^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^ punctuation.separator.sequence.sql
    phone
-- <- meta.statement.create.sql meta.view.sql
-- ^^^^^^ meta.statement.create.sql meta.view.sql
--  ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
) AS
-- <- meta.statement.create.sql meta.view.sql meta.group punctuation.section.group.end
-- ^ meta.statement.create.sql meta.view.sql
-- ^ keyword.operator.assignment.as.sql
SELECT
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
    customerName,
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--  ^^^^^^^^^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
    contactFirstName,
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                  ^ punctuation.separator.sequence.sql
    contactLastName,
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--  ^^^^^^^^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
    phone
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--  ^^^^^ meta.column-name.sql
FROM customers;
-- <- meta.statement.create.sql meta.view.sql meta.statement.select.sql
-- ^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--            ^ - meta.statement
-- ^ keyword.other.dml
--   ^^^^^^^^^ meta.table-name
--            ^ punctuation.terminator.statement

-- CREATE OR REPLACE VIEW <view name> AS <query expression> WITH LOCAL CHECK OPTION
CREATE OR REPLACE VIEW v AS SELECT a FROM t WITH LOCAL CHECK OPTION;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--                ^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                          ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql - meta.clause.with
--                                          ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.clause.with.sql - meta.statement.select
--                                                                 ^ - meta.statement - meta.clause.with
-- ^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^^^ keyword.other.verb.ddl.sql
--                ^^^^ keyword.other.ddl.sql
--                     ^ entity.name.struct.other.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^^^^^^ keyword.other.verb.dml.sql
--                                 ^ meta.column-name.sql
--                                   ^^^^ keyword.other.dml.sql
--                                        ^ meta.table-name.sql
--                                          ^^^^ keyword.other.sql
--                                               ^^^^^ storage.modifier.sql
--                                                     ^^^^^ storage.modifier.sql
--                                                           ^^^^^^ storage.modifier.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- CREATE <definer clause> <sql security clause> VIEW <view name> AS <query expression>
CREATE DEFINER = admin@localhost SQL SECURITY DEFINER VIEW v AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--                                                    ^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                                                              ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                                      ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ variable.parameter.definer.sql
--             ^ keyword.operator.assignment.sql
--               ^^^^^ meta.role-name.sql
--                    ^ meta.role-name.sql punctuation.accessor.at.sql
--                     ^^^^^^^^^ meta.role-name.sql
--                               ^^^ storage.modifier.sql
--                                   ^^^^^^^^ storage.modifier.sql
--                                            ^^^^^^^ constant.language.user.sql
--                                                    ^^^^ keyword.other.ddl.sql
--                                                         ^ entity.name.struct.other.sql
--                                                           ^^ keyword.operator.assignment.as.sql
--                                                              ^^^^^^ keyword.other.verb.dml.sql
--                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- CREATE VIEW <view name> AS <query expression>
CREATE VIEW v AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--               ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                       ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^ keyword.other.verb.dml.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- CREATE VIEW IF NOT EXISTS <view name> <view column list> AS <query expression>
--   WITH CASCADED CHECK OPTION
CREATE VIEW IF NOT EXISTS v (a) AS SELECT 1 WITH CASCADED CHECK OPTION;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--                                 ^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.clause.with.sql
--                                                                    ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^^^^^ keyword.operator.logical.sql
--                        ^ entity.name.struct.other.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^ meta.column-name.sql variable.other.member.declaration.sql
--                            ^ punctuation.section.group.end.sql
--                              ^^ keyword.operator.assignment.as.sql
--                                 ^^^^^^ keyword.other.verb.dml.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^^ keyword.other.sql
--                                               ^^^^^^^^ storage.modifier.sql
--                                                        ^^^^^ storage.modifier.sql
--                                                              ^^^^^^ storage.modifier.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- CREATE VIEW <view name> AS <query expression> WITH CHECK OPTION
CREATE VIEW v AS SELECT 1 WITH CHECK OPTION;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--               ^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                        ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.clause.with.sql
--                                         ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^ keyword.other.verb.dml.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^^^^ keyword.other.sql
--                             ^^^^^ storage.modifier.sql
--                                   ^^^^^^ storage.modifier.sql
--                                         ^ punctuation.terminator.statement.sql

-- CREATE ALGORITHM = UNDEFINED SQL SECURITY INVOKER VIEW <view name> AS <query expression>
CREATE ALGORITHM = UNDEFINED SQL SECURITY INVOKER VIEW v AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.view
--                                                ^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--                                                          ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.mysql
--               ^ keyword.operator.assignment.sql
--                 ^^^^^^^^^ constant.language.sql
--                           ^^^ storage.modifier.sql
--                               ^^^^^^^^ storage.modifier.sql
--                                        ^^^^^^^ constant.language.user.sql
--                                                ^^^^ keyword.other.ddl.sql
--                                                     ^ entity.name.struct.other.sql
--                                                       ^^ keyword.operator.assignment.as.sql
--                                                          ^^^^^^ keyword.other.verb.dml.sql
--                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- CREATE ALGORITHM = TEMPTABLE VIEW <view name> AS <query expression>
CREATE ALGORITHM = TEMPTABLE VIEW v AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.view
--                           ^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--                                     ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                             ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.mysql
--               ^ keyword.operator.assignment.sql
--                 ^^^^^^^^^ constant.language.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^ entity.name.struct.other.sql
--                                  ^^ keyword.operator.assignment.as.sql
--                                     ^^^^^^ keyword.other.verb.dml.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.terminator.statement.sql

-- CREATE SQL SECURITY INVOKER VIEW <view name> AS <query expression> (split over lines)
CREATE SQL
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
-- ^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^ storage.modifier.sql
SECURITY INVOKER VIEW v AS SELECT 1;
-- <- meta.statement.create.sql storage.modifier.sql - meta.statement.select - meta.view
-- ^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--               ^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                         ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                 ^ - meta.statement
-- ^^^^^ storage.modifier.sql
--       ^^^^^^^ constant.language.user.sql
--               ^^^^ keyword.other.ddl.sql
--                    ^ entity.name.struct.other.sql
--                      ^^ keyword.operator.assignment.as.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql

-- CREATE ALGORITHM = MERGE DEFINER = <account name> SQL SECURITY INVOKER VIEW <view name>
--   AS <query expression>
CREATE ALGORITHM = MERGE DEFINER = admin@localhost SQL SECURITY INVOKER VIEW v AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.view
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--                                                                      ^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                                                                                ^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                                                                        ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.mysql
--               ^ keyword.operator.assignment.sql
--                 ^^^^^ constant.language.sql
--                       ^^^^^^^ variable.parameter.definer.sql
--                               ^ keyword.operator.assignment.sql
--                                 ^^^^^ meta.role-name.sql
--                                      ^ meta.role-name.sql punctuation.accessor.at.sql
--                                       ^^^^^^^^^ meta.role-name.sql
--                                                 ^^^ storage.modifier.sql
--                                                     ^^^^^^^^ storage.modifier.sql
--                                                              ^^^^^^^ constant.language.user.sql
--                                                                      ^^^^ keyword.other.ddl.sql
--                                                                           ^ entity.name.struct.other.sql
--                                                                             ^^ keyword.operator.assignment.as.sql
--                                                                                ^^^^^^ keyword.other.verb.dml.sql
--                                                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DECLARE statements
-- ----------------------------------------------------------------------------

-- <condition declaration> ::= DECLARE <condition name> CONDITION (incomplete)
    DECLARE condition CONDITION
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^^ variable.other.sql
--                    ^^^^^^^^^ storage.type.condition.sql

-- <condition declaration> ::= DECLARE <condition name> CONDITION FOR <mysql error code>
    DECLARE condition CONDITION FOR 102044
-- <- meta.statement.declare.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^^ variable.other.sql
--                    ^^^^^^^^^ storage.type.condition.sql
--                              ^^^ keyword.other.sql
--                                  ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <condition declaration> ::= DECLARE <condition name> CONDITION FOR SQLSTATE <sqlstate value>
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

-- <condition declaration> ::= DECLARE <condition name> CONDITION
--   FOR SQLSTATE VALUE <sqlstate value>
    DECLARE condition CONDITION FOR SQLSTATE VALUE '0000';
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                       ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^^ variable.other.sql
--                    ^^^^^^^^^ storage.type.condition.sql
--                              ^^^ keyword.other.sql
--                                  ^^^^^^^^ storage.modifier.sql
--                                           ^^^^^ storage.modifier.sql
--                                                 ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ punctuation.definition.string.begin.sql
--                                                      ^ punctuation.definition.string.end.sql
--                                                       ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE HANDLER (incomplete)
    DECLARE HANDLER;
--  ^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                 ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^ variable.other.sql
--                 ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE CONTINUE HANDLER (incomplete)
    DECLARE CONTINUE HANDLER;
--  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                          ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^ entity.name.handler.sql
--                   ^^^^^^^ storage.type.handler.sql
--                          ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE EXIT HANDLER (incomplete)
    DECLARE EXIT HANDLER;
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                      ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                      ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE UNDO HANDLER (incomplete)
    DECLARE UNDO HANDLER;
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                      ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                      ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE <handler action> HANDLER (invalid action)
    DECLARE name HANDLER;
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                      ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ variable.other.sql
--               ^^^^^^^ storage.type.handler.sql
--                      ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE EXIT HANDLER FOR SQLSTATE <sqlstate value>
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

-- <handler declaration> ::= DECLARE EXIT HANDLER FOR SQLSTATE VALUE <sqlstate value>
    DECLARE EXIT HANDLER FOR SQLSTATE VALUE "0005";
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                                ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^ storage.modifier.sql
--                                    ^^^^^ storage.modifier.sql
--                                          ^^^^^^ meta.string.sql string.quoted.double.sql
--                                          ^ punctuation.definition.string.begin.sql
--                                               ^ punctuation.definition.string.end.sql
--                                                ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE EXIT HANDLER FOR <condition name> , <condition name>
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

-- <handler declaration> ::= DECLARE EXIT HANDLER FOR NOT FOUND
    DECLARE EXIT HANDLER FOR NOT FOUND;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                    ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^ constant.language.condition.sql
--                               ^^^^^ constant.language.condition.sql
--                                    ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE UNDO HANDLER FOR SQLEXCEPTION
    DECLARE UNDO HANDLER FOR SQLEXCEPTION;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                       ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ entity.name.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^^^^^ constant.language.condition.sql
--                                       ^ punctuation.terminator.statement.sql

-- <handler declaration> ::= DECLARE CONTINUE HANDLER FOR SQLWARNING <statement>
    DECLARE CONTINUE HANDLER FOR SQLWARNING SET done = TRUE;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.set
--                                          ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.set.sql
--                                                         ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^ entity.name.handler.sql
--                   ^^^^^^^ storage.type.handler.sql
--                           ^^^ keyword.other.sql
--                               ^^^^^^^^^^ constant.language.condition.sql
--                                          ^^^ keyword.other.verb.session.sql
--                                              ^^^^ variable.other.sql
--                                                   ^ keyword.operator.assignment.sql
--                                                     ^^^^ constant.language.boolean.true.sql
--                                                         ^ punctuation.terminator.statement.sql

-- <type declaration> ::= DECLARE TYPE <type name> IS TABLE OF <data type> INDEX BY <data type>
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
--                                                ^^^^^ storage.modifier.table.sql
--                                                      ^^ storage.modifier.table.sql
--                                                        ^ - keyword - storage
--                                                         ^^^^^^^^^^^ support.type.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- <type declaration> ::= DECLARE TYPE <type name> IS TABLE OF <data type> INDEX BY <data type>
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
--                                          ^^^^^ storage.modifier.table.sql
--                                                ^^ storage.modifier.table.sql
--                                                   ^^^^^^^^ support.type.sql
--                                                           ^^^^ meta.group.sql
--                                                           ^ punctuation.section.group.begin.sql
--                                                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                              ^ punctuation.section.group.end.sql
--                                                               ^ punctuation.terminator.statement.sql

-- <type declaration> ::= DECLARE TYPE <type name> IS RECORD ( <column definition> , ... )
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

-- <local variable declaration> ::= DECLARE <variable name> <data type> <character set clause>
--   DEFAULT <value>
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

-- <local variable declaration> ::= DECLARE <variable name> <data type> DEFAULT <value>
    DECLARE var INT DEFAULT 0;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                           ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--              ^^^ storage.type.sql
--                  ^^^^^^^ keyword.other.ddl.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.terminator.statement.sql

-- <local variable declaration> ::= DECLARE <variable name> , ... <data type> DEFAULT <value>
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

-- <local variable declaration> ::= DECLARE <variable name> <anchored data type> DEFAULT <value>
--   (TYPE OF <column name>)
    DECLARE var TYPE OF table.column DEFAULT 0;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                            ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--              ^^^^ keyword.other.sql
--                   ^^ keyword.other.sql
--                      ^^^^^^^^^^^^ meta.column-name.sql
--                           ^ punctuation.accessor.dot.sql
--                                   ^^^^^^^ keyword.other.ddl.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.terminator.statement.sql

-- <local variable declaration> ::= DECLARE <variable name> <anchored data type> DEFAULT <value>
--   (ROW TYPE OF <column name>)
    DECLARE var ROW TYPE OF `column` DEFAULT 0;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                            ^ - meta.statement
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--              ^^^ keyword.other.sql
--                  ^^^^ keyword.other.sql
--                       ^^ keyword.other.sql
--                          ^^^^^^^^ meta.column-name.sql
--                          ^ punctuation.definition.identifier.begin.sql
--                                 ^ punctuation.definition.identifier.end.sql
--                                   ^^^^^^^ keyword.other.ddl.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.terminator.statement.sql

-- <local variable declaration> ::= DECLARE <variable name> <row type>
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

-- <local variable declaration> ::= DECLARE <variable name> <row type> (split over lines)
    DECLARE s ROW
--  ^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^ variable.other.sql
--            ^^^ storage.type.sql
      (c INT);
-- <- meta.statement.declare.sql
-- ^^^^^^^^^^ meta.statement.declare.sql
--           ^ - meta.statement
--    ^^^^^^^ meta.group.table-columns.sql
--    ^ punctuation.section.group.begin.sql
--     ^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^ storage.type.sql
--          ^ punctuation.section.group.end.sql
--           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DELETE statements
-- ----------------------------------------------------------------------------

-- DELETE FROM <table name>
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^ meta.statement.delete.sql
--           ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--           ^ punctuation.terminator.statement.sql

-- DELETE FROM <table name> PARTITION ( <partition name> ) WHERE <search condition>
--   ORDER BY <sort specification> LIMIT <unsigned integer>
DELETE FROM t PARTITION (p1) WHERE a = 1 ORDER BY a LIMIT 10;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                          ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^^^^ keyword.other.dml.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^ meta.partition-name.sql
--                         ^ punctuation.section.group.end.sql
--                           ^^^^^ keyword.other.dml.sql
--                                 ^ meta.column-name.sql
--                                   ^ keyword.operator.comparison.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                       ^^^^^ keyword.other.dml.sql
--                                             ^^ keyword.other.dml.sql
--                                                ^ meta.column-name.sql
--                                                  ^^^^^ keyword.other.dml.sql
--                                                        ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                          ^ punctuation.terminator.statement.sql

-- DELETE LOW_PRIORITY QUICK IGNORE FROM <table name> WHERE <expression>
DELETE LOW_PRIORITY QUICK IGNORE FROM t WHERE a = 1;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^ storage.modifier.mysql
--                  ^^^^^ storage.modifier.mysql
--                        ^^^^^^ storage.modifier.mysql
--                               ^^^^ keyword.other.dml.sql
--                                    ^ meta.table-name.sql
--                                      ^^^^^ keyword.other.dml.sql
--                                            ^ meta.column-name.sql
--                                              ^ keyword.operator.comparison.sql
--                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^ punctuation.terminator.statement.sql

-- DELETE <table name> , <table name> FROM <table references> WHERE <expression>
DELETE t1, t2 FROM t1 INNER JOIN t2 ON t1.id = t2.id WHERE t1.a = 1;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ meta.table-name.sql
--       ^ punctuation.separator.sequence.sql
--         ^^ meta.table-name.sql
--            ^^^^ keyword.other.dml.sql
--                 ^^ meta.table-name.sql
--                    ^^^^^ keyword.other.dml.sql
--                          ^^^^ keyword.other.dml.sql
--                               ^^ meta.table-name.sql
--                                  ^^ keyword.control.conditional.sql
--                                     ^^ meta.column-name.sql
--                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                        ^^ meta.column-name.sql
--                                           ^ keyword.operator.comparison.sql
--                                             ^^ meta.column-name.sql
--                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                ^^ meta.column-name.sql
--                                                   ^^^^^ keyword.other.dml.sql
--                                                         ^^ meta.column-name.sql
--                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                            ^ meta.column-name.sql
--                                                              ^ keyword.operator.comparison.sql
--                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- DELETE FROM <table name> , <table name> USING <table references>
DELETE FROM t1, t2 USING t1 JOIN t2 ON t1.id = t2.id;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^ meta.table-name.sql
--            ^ punctuation.separator.sequence.sql
--              ^^ meta.table-name.sql
--                 ^^^^^ keyword.other.dml.sql
--                       ^^ meta.table-name.sql
--                          ^^^^ keyword.other.dml.sql
--                               ^^ meta.table-name.sql
--                                  ^^ keyword.control.conditional.sql
--                                     ^^ meta.column-name.sql
--                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                        ^^ meta.column-name.sql
--                                           ^ keyword.operator.comparison.sql
--                                             ^^ meta.column-name.sql
--                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                ^^ meta.column-name.sql
--                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DELIMITER statements
-- ----------------------------------------------------------------------------

-- <delimiter command> ::= DELIMITER <delimiter>
DELIMITER $$
-- <- meta.statement.delimiter.sql
-- ^^^^^^^^^ meta.statement.delimiter.sql
-- ^^^^^^ keyword.other.verb.admin.sql
--        ^^ punctuation.terminator.mysql

-- ----------------------------------------------------------------------------
-- DESCRIBE statements
-- ----------------------------------------------------------------------------

-- <describe statement> ::= DESCRIBE <table name>
DESCRIBE City;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^ meta.statement.explain.sql
--           ^ - meta.statement
-- ^^^^^ keyword.other.verb.admin.sql
--       ^^^^ meta.table-name.sql
--           ^ punctuation.terminator.statement.sql
-- <show columns statement> ::= SHOW COLUMNS FROM <table name>
SHOW COLUMNS FROM City;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                    ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^^ meta.table-name.sql
--                    ^ punctuation.terminator.statement.sql
-- <show columns statement> ::= SHOW FULL COLUMNS FROM <table name> FROM <database name>
SHOW FULL COLUMNS FROM mytable FROM mydb;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                      ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^ storage.modifier.mysql
--        ^^^^^^^ keyword.other.mysql
--                ^^^^ keyword.other.mysql
--                     ^^^^^^^ meta.table-name.sql
--                             ^^^^ keyword.other.mysql
--                                  ^^^^ meta.database-name.sql
--                                      ^ punctuation.terminator.statement.sql

-- DESCRIBE <table name> <wild>
DESCRIBE City 'N%';
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^ meta.statement.explain.sql
--                ^ - meta.statement
-- ^^^^^ keyword.other.verb.admin.sql
--       ^^^^ meta.table-name.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^ meta.string.sql string.quoted.single.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                ^ punctuation.terminator.statement.sql

-- DESC <table name> <column name>
DESC City Name;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^ meta.statement.explain.sql
--            ^ - meta.statement
-- ^ keyword.other.verb.admin.sql
--   ^^^^ meta.table-name.sql
--        ^^^^ meta.column-name.sql
--            ^ punctuation.terminator.statement.sql

-- DESCRIBE FORMAT = TRADITIONAL <select statement>
DESCRIBE FORMAT = TRADITIONAL SELECT 1;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql - meta.statement.select
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.select
--                            ^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                    ^ - meta.statement
-- ^^^^^ keyword.other.verb.admin.sql
--       ^^^^^^ variable.parameter.explain.sql
--              ^ keyword.operator.assignment.sql
--                ^^^^^^^^^^^ string.unquoted.mysql
--                            ^^^^^^ keyword.other.verb.dml.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.terminator.statement.sql

-- DESC <select statement>
DESC SELECT * FROM t;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql - meta.statement.select
-- ^^ meta.statement.explain.sql - meta.statement.select
--   ^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                  ^ - meta.statement
-- ^ keyword.other.verb.admin.sql
--   ^^^^^^ keyword.other.verb.dml.sql
--          ^ constant.other.wildcard.asterisk.sql
--            ^^^^ keyword.other.dml.sql
--                 ^ meta.table-name.sql
--                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP CAST statements
-- ----------------------------------------------------------------------------

-- DROP CAST ( <source data type> AS <target data type> ) (no MySQL statement)
DROP CAST (int AS text);
--   ^^^^ - keyword.other.ddl - meta.cast

-- ----------------------------------------------------------------------------
-- DROP CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- DROP CHARACTER SET <character set name> (no MySQL statement)
DROP CHARACTER SET x;
--   ^^^^^^^^^^^^^ - keyword.other.ddl - meta.character-set
--                 ^ - meta.other-name - entity.name - meta.character-set

-- ----------------------------------------------------------------------------
-- DROP COLLATION statements
-- ----------------------------------------------------------------------------

-- DROP COLLATION <collation name> (no MySQL statement)
DROP COLLATION c;
--   ^^^^^^^^^ - keyword.other.ddl - meta.collation
--             ^ - meta.collation - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP DOMAIN statements
-- ----------------------------------------------------------------------------

-- DROP DOMAIN <domain name> (no MySQL statement)
DROP DOMAIN d;
--   ^^^^^^ - keyword.other.ddl - meta.domain
--          ^ - meta.domain - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- DROP PROPERTY GRAPH <property graph name> (no MySQL statement)
DROP PROPERTY GRAPH g;
--            ^^^^^ - keyword.other.ddl - meta.graph
--                  ^ - meta.graph - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP SEQUENCE statements
-- ----------------------------------------------------------------------------

-- DROP SEQUENCE IF EXISTS <sequence name>
DROP SEQUENCE IF EXISTS s;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.sequence
-- ^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--                       ^ - meta.statement
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ keyword.operator.logical.sql
--                      ^ meta.other-name.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TRANSFORM statements
-- ----------------------------------------------------------------------------

-- DROP TRANSFORM ALL FOR <type name> (no MySQL statement)
DROP TRANSFORM ALL FOR t;
--   ^^^^^^^^^ - keyword.other.ddl - meta.transform
--                     ^ - meta.transform - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP TYPE statements
-- ----------------------------------------------------------------------------

-- DROP TYPE <type name> (no MySQL statement)
DROP TYPE t;
--   ^^^^ - keyword.other.ddl - meta.type
--        ^ - meta.type - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP statements
-- ----------------------------------------------------------------------------

-- DROP (incomplete)
DROP
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql
-- ^^ meta.statement.drop.sql
-- ^ keyword.other.verb.ddl.sql
--  ^ - keyword

-- ----------------------------------------------------------------------------
-- DROP COLUMN statements
-- ----------------------------------------------------------------------------

-- DROP COLUMN <column name> (no statement: a clause of ALTER TABLE)
DROP COLUMN x;
--   ^^^^^^ - keyword.other.ddl
--          ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- DROP CONSTRAINT statements
-- ----------------------------------------------------------------------------

-- DROP CONSTRAINT <constraint name> (no statement: a clause of ALTER TABLE)
DROP CONSTRAINT x;
--   ^^^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- DROP DATABASE statements
-- ----------------------------------------------------------------------------

-- DROP DATABASE <database name>
DROP DATABASE db_name ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^ meta.statement.drop.sql - meta.database - meta.schema
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--                   ^ meta.statement.drop.sql meta.schema.sql - meta.database
--                    ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--  ^ - keyword
--   ^^^^^^^^ keyword.other.ddl.sql
--           ^ - keyword
--            ^^^^^^^ meta.database-name.sql
--                    ^ punctuation.terminator.statement.sql

-- DROP DATABASE IF EXISTS <database name>
DROP DATABASE IF EXISTS db_name ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^ meta.statement.drop.sql - meta.database - meta.schema
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--                             ^ meta.statement.drop.sql meta.schema.sql - meta.database
--                              ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--  ^ - keyword
--   ^^^^^^^^ keyword.other.ddl.sql
--           ^ - keyword
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ keyword.operator.logical.sql
--                      ^^^^^^^ meta.database-name.sql
--                              ^ punctuation.terminator.statement.sql

-- DROP DATABASE <database name>
DROP DATABASE d;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--             ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^ meta.database-name.sql
--             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP EVENT statements
-- ----------------------------------------------------------------------------

-- DROP EVENT <event name>
DROP EVENT event ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.event
-- ^^ meta.statement.drop.sql - meta.event - meta.role
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.event.sql
--              ^ meta.statement.drop.sql - meta.event
--               ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--  ^ - keyword
--   ^^^^^ keyword.other.ddl.sql
--        ^ - keyword - meta.event-name
--         ^^^^^ meta.event-name.sql
--              ^ - meta.event-name
--               ^ punctuation.terminator.statement.sql

-- DROP EVENT IF EXISTS <event name>
DROP EVENT IF EXISTS event ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.event
-- ^^ meta.statement.drop.sql - meta.event - meta.role
--   ^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.event.sql
--                        ^ meta.statement.drop.sql - meta.event
--                         ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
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

-- DROP EVENT IF EXISTS <database name> . <event name>
DROP EVENT IF EXISTS db.e;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.event
-- ^^ meta.statement.drop.sql - meta.event
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.event.sql
--                       ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ meta.event.sql keyword.other.ddl.sql
--         ^^ meta.event.sql keyword.control.conditional.if.sql
--            ^^^^^^ meta.event.sql keyword.operator.logical.sql
--                   ^^ meta.event.sql meta.event-name.sql
--                     ^ meta.event.sql meta.event-name.sql punctuation.accessor.dot.sql
--                      ^ meta.event.sql meta.event-name.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP FUNCTION statements
-- ----------------------------------------------------------------------------

-- DROP FUNCTION <function name>
DROP FUNCTION f;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
-- ^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--             ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^ meta.procedure-name.sql
--             ^ punctuation.terminator.statement.sql

-- DROP FUNCTION IF EXISTS <function name>
DROP FUNCTION IF EXISTS f;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
-- ^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                       ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ keyword.operator.logical.sql
--                      ^ meta.procedure-name.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP INDEX statements
-- ----------------------------------------------------------------------------

-- DROP INDEX <index name> ON <table name> <wait option>
DROP INDEX index_name ON tbl_name NOWAIT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                                      ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^ meta.index-name.sql
--                    ^^ keyword.other.sql
--                       ^^^^^^^^ meta.table-name.sql
--                                ^^^^^^ keyword.other.ddl.sql
--                                      ^ punctuation.terminator.statement.sql

-- DROP INDEX <index name> ON <table name> ALGORITHM = INPLACE LOCK = DEFAULT
DROP INDEX i ON t ALGORITHM = INPLACE LOCK = DEFAULT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                                                  ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ meta.index.sql keyword.other.ddl.sql
--         ^ meta.index.sql meta.index-name.sql
--           ^^ meta.index.sql keyword.other.sql
--              ^ meta.index.sql meta.table-name.sql
--                ^^^^^^^^^ meta.index.sql keyword.other.ddl.sql
--                          ^ meta.index.sql keyword.operator.assignment.sql
--                            ^^^^^^^ meta.index.sql constant.language.sql
--                                    ^^^^ meta.index.sql keyword.other.ddl.sql
--                                         ^ meta.index.sql keyword.operator.assignment.sql
--                                           ^^^^^^^ meta.index.sql constant.language.default.sql
--                                                  ^ punctuation.terminator.statement.sql

-- DROP INDEX <index name> ON <table name> ALGORITHM INPLACE LOCK EXCLUSIVE WAIT <unsigned integer>
DROP INDEX i ON t ALGORITHM INPLACE LOCK EXCLUSIVE WAIT 10;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                                                        ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ meta.index.sql keyword.other.ddl.sql
--         ^ meta.index.sql meta.index-name.sql
--           ^^ meta.index.sql keyword.other.sql
--              ^ meta.index.sql meta.table-name.sql
--                ^^^^^^^^^ meta.index.sql keyword.other.ddl.sql
--                          ^^^^^^^ meta.index.sql constant.language.sql
--                                  ^^^^ meta.index.sql keyword.other.ddl.sql
--                                       ^^^^^^^^^ meta.index.sql constant.language.sql
--                                                 ^^^^ meta.index.sql keyword.other.ddl.sql
--                                                      ^^ meta.index.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP LIBRARY statements
-- ----------------------------------------------------------------------------

-- DROP LIBRARY IF EXISTS <database name> . <library name>
DROP LIBRARY IF EXISTS jslib.lib1;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.library
-- ^^ meta.statement.drop.sql - meta.library
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.library.sql
--                               ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ keyword.operator.logical.sql
--                     ^^^^^ meta.other-name.sql
--                          ^ meta.other-name.sql punctuation.accessor.dot.sql
--                           ^^^^ meta.other-name.sql
--                               ^ punctuation.terminator.statement.sql

-- DROP LIBRARY <library name>
DROP LIBRARY lib1;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.library
-- ^^ meta.statement.drop.sql - meta.library
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.library.sql
--               ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^^^ meta.other-name.sql
--               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP MASKING POLICY statements
-- ----------------------------------------------------------------------------

-- DROP MASKING POLICY IF EXISTS <policy name>
DROP MASKING POLICY IF EXISTS mask_pw;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.policy
-- ^^^^^^^^^^ meta.statement.drop.sql - meta.policy
--           ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.policy.sql
--                                   ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^ keyword.control.conditional.if.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^^^^^^^ meta.other-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- DROP MASKING POLICY <policy name>
DROP MASKING POLICY mask_pw;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.policy
-- ^^^^^^^^^^ meta.statement.drop.sql - meta.policy
--           ^^^^^^^^^^^^^^ meta.statement.drop.sql meta.policy.sql
--                         ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^ meta.other-name.sql
--                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP PROCEDURE statements
-- ----------------------------------------------------------------------------

-- DROP PROCEDURE <database name> . <procedure name>
DROP PROCEDURE db.p;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
-- ^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                 ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^ meta.procedure-name.sql
--               ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                ^ meta.procedure-name.sql
--                 ^ punctuation.terminator.statement.sql

-- DROP PROCEDURE IF EXISTS <procedure name>
DROP PROCEDURE IF EXISTS p;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
-- ^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                        ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^^^^ keyword.operator.logical.sql
--                       ^ meta.procedure-name.sql
--                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP ROLE statements
-- ----------------------------------------------------------------------------

-- DROP ROLE <role name>
DROP ROLE role ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
-- ^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^ meta.statement.drop.sql meta.role.sql - meta.user
--             ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--  ^ - keyword
--   ^^^^ keyword.other.ddl.sql
--       ^ - keyword
--        ^^^^ meta.role-name.sql
--             ^ punctuation.terminator.statement.sql

-- DROP ROLE IF EXISTS <role name> , <role name> , <role name>
DROP ROLE IF EXISTS role1, role2, role3;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
-- ^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--                                     ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--  ^ - keyword
--   ^^^^ keyword.other.ddl.sql
--       ^ - keyword
--        ^^ keyword.control.conditional.if.sql
--          ^ - keyword
--           ^^^^^^ keyword.operator.logical.sql
--                 ^ - keyword
--                  ^^^^^ meta.role-name.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^^ meta.role-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^ meta.role-name.sql
--                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP SCHEMA statements
-- ----------------------------------------------------------------------------

-- DROP SCHEMA <database name>
DROP SCHEMA schema_name ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--                      ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--  ^ - keyword
--   ^^^^^^ keyword.other.ddl.sql
--         ^ - keyword
--          ^^^^^^^^^^^ meta.database-name.sql
--                      ^ punctuation.terminator.statement.sql

-- DROP SCHEMA IF EXISTS <database name>
DROP SCHEMA IF EXISTS s;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.schema
-- ^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--                     ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^ keyword.control.conditional.if.sql
--             ^^^^^^ keyword.operator.logical.sql
--                    ^ meta.database-name.sql
--                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

-- DROP TABLE IF EXISTS <table name>
DROP TABLE IF EXISTS testing123;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                             ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^^^^^^^^^^ meta.table-name
--                             ^ punctuation.terminator.statement

-- DROP TEMPORARY TABLE <table name>
DROP TEMPORARY TABLE temporary_table;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
-- ^^^^^^^^^^^^ meta.statement.drop.sql - meta.table
--             ^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                                  ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- DROP TABLE <table name> RESTRICT
DROP TABLE t RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^ meta.statement.drop.sql meta.table.sql
--           ^^^^^^^^ meta.statement.drop.sql - meta.table
--                   ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.table-name.sql
--           ^^^^^^^^ keyword.other.sql
--                   ^ punctuation.terminator.statement.sql

-- DROP TABLE <table name> , <table name> CASCADE
DROP TABLE t1, t2 CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
-- ^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                ^^^^^^^ meta.statement.drop.sql - meta.table
--                       ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^ meta.table-name.sql
--           ^ punctuation.separator.sequence.sql
--             ^^ meta.table-name.sql
--                ^^^^^^^ keyword.other.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TABLESPACE statements
-- ----------------------------------------------------------------------------

-- DROP TABLESPACE <tablespace name>
DROP TABLESPACE class;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^ meta.statement.drop.sql - meta.tablespace
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.tablespace.sql
--                   ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^ meta.other-name.sql
--                   ^ punctuation.terminator.statement.sql

-- DROP UNDO TABLESPACE <tablespace name> ENGINE = <engine name>
DROP UNDO TABLESPACE ts ENGINE = InnoDB;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.tablespace
-- ^^^^^^^ meta.statement.drop.sql - meta.tablespace
--        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.tablespace.sql
--                                     ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^^^^^^^^^ keyword.other.ddl.sql
--                   ^^ meta.other-name.sql
--                      ^^^^^^ variable.parameter.sql
--                             ^ keyword.operator.assignment.sql
--                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TRANSLATION statements
-- ----------------------------------------------------------------------------

-- DROP TRANSLATION <transliteration name> (no MySQL statement)
DROP TRANSLATION x;
--   ^^^^^^^^^^^ - keyword.other.ddl
--               ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- DROP TRIGGER statements
-- ----------------------------------------------------------------------------

-- DROP TRIGGER <trigger name>
DROP TRIGGER tr;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--             ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ meta.other-name.sql
--             ^ punctuation.terminator.statement.sql

-- DROP TRIGGER IF EXISTS <schema name> . <trigger name>
DROP TRIGGER IF EXISTS s.tr;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                         ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ keyword.operator.logical.sql
--                     ^ meta.other-name.sql
--                      ^ meta.other-name.sql punctuation.accessor.dot.sql
--                       ^^ meta.other-name.sql
--                         ^ punctuation.terminator.statement.sql

-- DROP TRIGGER <schema name> . <trigger name>
DROP TRIGGER s.tr;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
-- ^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--               ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^ meta.other-name.sql
--            ^ meta.other-name.sql punctuation.accessor.dot.sql
--             ^^ meta.other-name.sql
--               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP USER statements
-- ----------------------------------------------------------------------------

-- DROP USER <account name>
DROP USER bob@'%' ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
-- ^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.role.sql - meta.user
--                ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^^^^^^ meta.role-name.sql
--           ^ punctuation.accessor.at.sql
--            ^ punctuation.definition.identifier.begin.sql
--             ^ constant.other.wildcard.percent.sql
--              ^ punctuation.definition.identifier.end.sql
--                ^ punctuation.terminator.statement.sql

-- DROP USER <account name>
DROP USER iffy ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
-- ^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--             ^ - meta.statement
--   ^^^^ keyword.other.ddl.sql
--        ^^^^ meta.role-name.sql
--             ^ punctuation.terminator.statement.sql

-- DROP USER IF EXISTS <account name> , <account name>
DROP USER IF EXISTS ify, clara@localhost ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
-- ^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--                                       ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql
--                  ^^^ meta.role-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^^^^^^^^^^ meta.role-name.sql
--                            ^ punctuation.accessor.at.sql
--                                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP VIEW statements
-- ----------------------------------------------------------------------------

-- DROP VIEW <view name> CASCADE
DROP VIEW v CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.view
-- ^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^ meta.statement.drop.sql meta.view.sql
--          ^^^^^^^ meta.statement.drop.sql - meta.view
--                 ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^ meta.other-name.sql
--          ^^^^^^^ keyword.other.sql
--                 ^ punctuation.terminator.statement.sql

-- DROP VIEW IF EXISTS <view name> , <view name> RESTRICT
DROP VIEW IF EXISTS v1, v2 RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.view
-- ^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--                         ^^^^^^^^ meta.statement.drop.sql - meta.view
--                                 ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql
--                  ^^ meta.other-name.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^ meta.other-name.sql
--                         ^^^^^^^^ keyword.other.sql
--                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- EXPLAIN statements
-- ----------------------------------------------------------------------------

-- EXPLAIN <with clause> <select statement>
EXPLAIN WITH c AS (SELECT 1) SELECT * FROM c;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql - meta.statement.select - meta.clause.with
-- ^^^^^ meta.statement.explain.sql - meta.statement.select - meta.clause.with
--      ^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql meta.clause.with.sql
--                 ^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                         ^^ meta.statement.explain.sql meta.statement.select.sql meta.clause.with.sql
--                           ^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql - meta.clause.with
--                                          ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^ keyword.other.dml.sql
--           ^ meta.cte-table-name.sql
--             ^^ keyword.operator.assignment.as.sql
--                ^ punctuation.section.group.begin.sql
--                 ^^^^^^ keyword.other.verb.dml.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.section.group.end.sql
--                           ^^^^^^ keyword.other.verb.dml.sql
--                                  ^ constant.other.wildcard.asterisk.sql
--                                    ^^^^ keyword.other.dml.sql
--                                         ^ meta.table-name.sql
--                                          ^ punctuation.terminator.statement.sql

-- EXPLAIN <explain type> INTO <variable> <explainable statement>
EXPLAIN FORMAT=JSON INTO @myselect 
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql
-- ^^^^ keyword.other.verb.admin.sql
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
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^ meta.column-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ meta.table-name.sql
--                     ^^^^^ keyword.other.dml.sql
--                           ^^ meta.column-name.sql
--                              ^ keyword.operator.comparison.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql
-- SELECT <user variable>
SELECT @myselect
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^ variable.other.sql punctuation.definition.variable.sql
--      ^^^^^^^^ variable.other.sql

-- EXPLAIN <explain type> <schema spec> <explainable statement>
EXPLAIN FORMAT=TREE FOR SCHEMA s1 SELECT * FROM t WHERE c2 > 50;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql - meta.statement.select
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.select
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                                             ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^ variable.parameter.explain.sql
--            ^ keyword.operator.assignment.sql
--             ^^^^ string.unquoted.mysql
--                  ^^^ keyword.other.dml.sql
--                      ^^^^^^ keyword.other.dml.sql
--                             ^^ meta.database-name.sql
--                                ^^^^^^ keyword.other.verb.dml.sql
--                                       ^ constant.other.wildcard.asterisk.sql
--                                         ^^^^ keyword.other.dml.sql
--                                              ^ meta.table-name.sql
--                                                ^^^^^ keyword.other.dml.sql
--                                                      ^^ meta.column-name.sql
--                                                         ^ keyword.operator.comparison.sql
--                                                           ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^ punctuation.terminator.statement.sql
-- SELECT <system variable>
SELECT @@explain_format;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ variable.language.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^ variable.language.sql
--                     ^ punctuation.terminator.statement.sql
-- SET <system variable> = <expression>
SET @@explain_format=TREE;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--  ^^ variable.language.sql punctuation.definition.variable.sql
--    ^^^^^^^^^^^^^^ variable.language.sql
--                  ^ keyword.operator.assignment.sql
--                   ^^^^ meta.column-name.sql
--                       ^ punctuation.terminator.statement.sql

-- EXPLAIN ANALYZE <query expression>
EXPLAIN ANALYZE SELECT * FROM t1 JOIN t2 ON (t1.c1 = t2.c2);
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.select
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                                         ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^^ keyword.other.dml.sql
--              ^^^^^^ keyword.other.verb.dml.sql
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
-- EXPLAIN ANALYZE FORMAT = TREE <query expression>
EXPLAIN ANALYZE FORMAT=TREE SELECT * FROM t3 WHERE pk > 17;
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.select
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                                        ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^^ keyword.other.dml.sql
--              ^^^^^^ variable.parameter.explain.sql
--                    ^ keyword.operator.assignment.sql
--                     ^^^^ string.unquoted.mysql
--                          ^^^^^^ keyword.other.verb.dml.sql
--                                 ^ constant.other.wildcard.asterisk.sql
--                                   ^^^^ keyword.other.dml.sql
--                                        ^^ meta.table-name.sql
--                                           ^^^^^ keyword.other.dml.sql
--                                                 ^^ meta.column-name.sql
--                                                    ^ keyword.operator.comparison.sql
--                                                      ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                        ^ punctuation.terminator.statement.sql

-- EXPLAIN ANALYZE FORMAT = JSON INTO <variable> <query expression>
EXPLAIN ANALYZE FORMAT = JSON INTO @v SELECT 1;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql
--                                    ^^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--                                            ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^^ keyword.other.dml.sql
--              ^^^^^^ variable.parameter.explain.sql
--                     ^ keyword.operator.assignment.sql
--                       ^^^^ string.unquoted.mysql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ variable.other.sql punctuation.definition.variable.sql
--                                  ^ variable.other.sql
--                                    ^^^^^^ keyword.other.verb.dml.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.terminator.statement.sql

-- EXPLAIN <explainable statement>
EXPLAIN INSERT INTO t VALUES (1);
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^ meta.statement.explain.sql
--      ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.insert.sql
--                              ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^ keyword.other.verb.dml.sql
--             ^^^^ keyword.other.dml.sql
--                  ^ meta.table-name.sql
--                    ^^^^^^ keyword.other.dml.II.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.section.group.end.sql
--                              ^ punctuation.terminator.statement.sql

-- EXPLAIN <explainable statement>
EXPLAIN DELETE FROM t;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^ meta.statement.explain.sql
--      ^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.delete.sql
--                   ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^ keyword.other.verb.dml.sql
--             ^^^^ keyword.other.dml.sql
--                  ^ meta.table-name.sql
--                   ^ punctuation.terminator.statement.sql

-- EXPLAIN <table name>
EXPLAIN City;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^ meta.statement.explain.sql
--          ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^ meta.table-name.sql
--          ^ punctuation.terminator.statement.sql

-- EXPLAIN FOR CONNECTION <connection id>
EXPLAIN FOR CONNECTION 42;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql
--                       ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^ keyword.other.dml.sql
--          ^^^^^^^^^^ keyword.other.dml.sql
--                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- EXPLAIN FOR DATABASE <schema name> <update statement>
EXPLAIN FOR DATABASE d UPDATE t SET a = 1;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql - meta.statement.update
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql - meta.statement.update
--                     ^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.update.sql
--                                       ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^ keyword.other.dml.sql
--          ^^^^^^^^ keyword.other.dml.sql
--                   ^ meta.database-name.sql
--                     ^^^^^^ keyword.other.verb.dml.sql
--                            ^ meta.table-name.sql
--                              ^^^ keyword.other.dml.sql
--                                  ^ meta.column-name.sql
--                                    ^ keyword.operator.assignment.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                       ^ punctuation.terminator.statement.sql

-- EXPLAIN <replace statement>
EXPLAIN REPLACE INTO t VALUES (1);
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql - meta.statement.replace
-- ^^^^^ meta.statement.explain.sql - meta.statement.replace
--      ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.explain.sql meta.statement.replace.sql
--                               ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^^ keyword.other.verb.dml.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ meta.table-name.sql
--                     ^^^^^^ keyword.other.dml.II.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.terminator.statement.sql

-- EXPLAIN <table statement>
EXPLAIN TABLE t;
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql - meta.statement.table
-- ^^^^^ meta.statement.explain.sql - meta.statement.table
--      ^^^^^^^ meta.statement.explain.sql meta.statement.table.sql
--             ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^ keyword.other.verb.dml.sql
--            ^ meta.table-name.sql
--             ^ punctuation.terminator.statement.sql

-- EXPLAIN ANALYZE FORMAT = TREE <select statement> (split over lines)
EXPLAIN
-- <- meta.statement.explain.sql keyword.other.verb.admin.sql
-- ^^^^ meta.statement.explain.sql
-- ^^^^ keyword.other.verb.admin.sql
  ANALYZE
-- <- meta.statement.explain.sql
-- ^^^^^^ meta.statement.explain.sql
-- ^^^^^^ keyword.other.dml.sql
  FORMAT = TREE
-- <- meta.statement.explain.sql
-- ^^^^^^^^^^^^ meta.statement.explain.sql
-- ^^^^^ variable.parameter.explain.sql
--       ^ keyword.operator.assignment.sql
--         ^^^^ string.unquoted.mysql
  SELECT 1;
-- <- meta.statement.explain.sql - meta.statement.select
-- ^^^^^^^ meta.statement.explain.sql meta.statement.select.sql
--        ^ - meta.statement
-- ^^^^^ keyword.other.verb.dml.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- FLUSH statements
-- ----------------------------------------------------------------------------

-- FLUSH <flush option>
FLUSH PRIVILEGES;
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^ meta.statement.flush.sql
--              ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^^^^ keyword.other.mysql
--              ^ punctuation.terminator.statement.sql

-- FLUSH NO_WRITE_TO_BINLOG <flush option> , <flush option> , ...
FLUSH NO_WRITE_TO_BINLOG BINARY LOGS, ENGINE LOGS, ERROR LOGS, GENERAL LOGS, SLOW LOGS;
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.flush.sql
--                                                                                    ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^^^^^^^^^^^^ storage.modifier.mysql
--                       ^^^^^^ keyword.other.mysql
--                              ^^^^ keyword.other.mysql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^^^ keyword.other.mysql
--                                           ^^^^ keyword.other.mysql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^^ keyword.other.mysql
--                                                       ^^^^ keyword.other.mysql
--                                                           ^ punctuation.separator.sequence.sql
--                                                             ^^^^^^^ keyword.other.mysql
--                                                                     ^^^^ keyword.other.mysql
--                                                                         ^ punctuation.separator.sequence.sql
--                                                                           ^^^^ keyword.other.mysql
--                                                                                ^^^^ keyword.other.mysql
--                                                                                    ^ punctuation.terminator.statement.sql

-- FLUSH <flush option> , ...
FLUSH LOGS, OPTIMIZER_COSTS, STATUS, USER_RESOURCES;
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.flush.sql
--                                                 ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^ keyword.other.mysql
--        ^ punctuation.separator.sequence.sql
--          ^^^^^^^^^^^^^^^ keyword.other.mysql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^^^^ keyword.other.mysql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^^^^^^^^^ keyword.other.mysql
--                                                 ^ punctuation.terminator.statement.sql

-- FLUSH TABLES
FLUSH TABLES;
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^ meta.statement.flush.sql
--          ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^ keyword.other.mysql
--          ^ punctuation.terminator.statement.sql

-- FLUSH LOCAL RELAY LOGS FOR CHANNEL <channel name>
FLUSH LOCAL RELAY LOGS FOR CHANNEL 'c';
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.flush.sql
--                                    ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^ storage.modifier.mysql
--          ^^^^^ keyword.other.mysql
--                ^^^^ keyword.other.mysql
--                     ^^^ keyword.other.mysql
--                         ^^^^^^^ keyword.other.mysql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ meta.string.sql string.quoted.single.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                    ^ punctuation.terminator.statement.sql

-- FLUSH TABLES <table name> , <table name> WITH READ LOCK
FLUSH TABLES t1, t2 WITH READ LOCK;
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql - meta.clause.with
-- ^^^^^^^^^^^^^^^^^ meta.statement.flush.sql - meta.clause.with
--                  ^^^^^^^^^^^^^^ meta.statement.flush.sql meta.clause.with.sql
--                                ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^ keyword.other.mysql
--           ^^ meta.table-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^^ meta.table-name.sql
--                  ^^^^ keyword.other.mysql
--                       ^^^^ storage.modifier.mysql
--                            ^^^^ storage.modifier.mysql
--                                ^ punctuation.terminator.statement.sql

-- FLUSH TABLE <table name> FOR EXPORT
FLUSH TABLE t1 FOR EXPORT;
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.flush.sql
--                       ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^ keyword.other.mysql
--          ^^ meta.table-name.sql
--             ^^^ keyword.other.mysql
--                 ^^^^^^ storage.modifier.mysql
--                       ^ punctuation.terminator.statement.sql

-- FLUSH TABLES <table name> WITH READ LOCK (split over lines)
FLUSH
-- <- meta.statement.flush.sql keyword.other.verb.admin.sql
-- ^^ meta.statement.flush.sql
-- ^^ keyword.other.verb.admin.sql
  TABLES t1
-- <- meta.statement.flush.sql
-- ^^^^^^^^ meta.statement.flush.sql
-- ^^^^^ keyword.other.mysql
--       ^^ meta.table-name.sql
  WITH
-- <- meta.statement.flush.sql - meta.clause.with
-- ^^^ meta.statement.flush.sql meta.clause.with.sql
-- ^^^ keyword.other.mysql
  READ
-- <- meta.statement.flush.sql meta.clause.with.sql
-- ^^^ meta.statement.flush.sql meta.clause.with.sql
-- ^^^ storage.modifier.mysql
  LOCK;
-- <- meta.statement.flush.sql meta.clause.with.sql
-- ^^^ meta.statement.flush.sql meta.clause.with.sql
--    ^ - meta.statement - meta.clause.with
-- ^^^ storage.modifier.mysql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- GRANT statements
-- ----------------------------------------------------------------------------

-- GRANT (incomplete)
GRANT
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^ meta.statement.grant.sql
--   ^ meta.statement.grant.sql - keyword
-- ^^ keyword.other.verb.dcl.sql

-- GRANT ALL
GRANT ALL
-- <- meta.statement.grant.sql
-- ^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^ constant.language.sql

-- GRANT ALL PRIVILEGES
GRANT ALL PRIVILEGES
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^ constant.language.sql
--        ^^^^^^^^^^ constant.language.sql

-- GRANT <privilege type> , <privilege type>
GRANT DROP, ALTER ROUTINE
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^ keyword.other.verb.ddl.sql
--        ^ punctuation.separator.sequence.sql
--          ^^^^^ keyword.other.verb.ddl.sql
--                ^^^^^^^ constant.language.sql

-- GRANT <privilege type> ON *
GRANT ALTER ON *
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^ keyword.other.verb.ddl.sql
--          ^^ keyword.context.sql
--             ^ meta.other-name.sql constant.other.wildcard.asterisk.sql

-- GRANT <privilege type> ON *.*
GRANT CREATE ROUTINE ON *.*
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.ddl.sql
--           ^^^^^^^ constant.language.sql
--                   ^^ keyword.context.sql
--                      ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                       ^ meta.other-name.sql punctuation.accessor.dot.sql
--                        ^ meta.other-name.sql constant.other.wildcard.asterisk.sql

-- GRANT <privilege type> ON <database name> .*
GRANT ALTER ON db_name.*
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^ keyword.other.verb.ddl.sql
--          ^^ keyword.context.sql
--             ^^^^^^^ meta.other-name.sql
--                    ^ meta.other-name.sql punctuation.accessor.dot.sql
--                     ^ meta.other-name.sql constant.other.wildcard.asterisk.sql

-- GRANT <privilege type> ON <database name> . <table name>
GRANT CREATE VIEW ON db_name.table_name
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.ddl.sql
--           ^^^^ constant.language.sql
--                ^^ keyword.context.sql
--                   ^^^^^^^ meta.other-name.sql
--                          ^ meta.other-name.sql punctuation.accessor.dot.sql
--                           ^^^^^^^^^^ meta.other-name.sql

-- GRANT <privilege type> ON <table name>
GRANT ALTER ON table_name
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^ keyword.other.verb.ddl.sql
--          ^^ keyword.context.sql
--             ^^^^^^^^^^ meta.other-name.sql

-- GRANT <privilege type> ON TABLE * TO <account name> IDENTIFIED BY <string literal>
GRANT INDEX ON TABLE * TO user1@% IDENTIFIED BY 'password' ;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                         ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^ constant.language.sql
--          ^^ keyword.context.sql
--             ^^^^^ storage.type.sql
--                   ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                     ^^ keyword.context.sql
--                        ^^^^^ meta.role-name.sql
--                             ^ meta.role-name.sql punctuation.accessor.at.sql
--                              ^ meta.role-name.sql constant.other.wildcard.percent.sql
--                                ^^^^^^^^^^ keyword.other.ddl.sql
--                                           ^^ keyword.other.ddl.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                               ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                         ^ punctuation.terminator.statement.sql

-- GRANT <privilege type> ON PROCEDURE *.* TO <account name>
--   IDENTIFIED BY PASSWORD <string literal>
GRANT ALTER ROUTINE ON PROCEDURE *.* TO user1 IDENTIFIED BY PASSWORD 'password_hash' ;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                                                   ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^ keyword.other.verb.ddl.sql
--          ^^^^^^^ constant.language.sql
--                  ^^ keyword.context.sql
--                     ^^^^^^^^^ storage.type.sql
--                               ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                                ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                 ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                                   ^^ keyword.context.sql
--                                      ^^^^^ meta.role-name.sql
--                                            ^^^^^^^^^^ keyword.other.ddl.sql
--                                                       ^^ keyword.other.ddl.sql
--                                                          ^^^^^^^^ storage.modifier.sql
--                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                    ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                   ^ punctuation.terminator.statement.sql

-- GRANT LOCK TABLES , SHOW DATABASES , SHOW VIEW , SHUTDOWN ON <privilege level> TO <user>
GRANT LOCK TABLES, SHOW DATABASES, SHOW VIEW, SHUTDOWN ON *.* TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                                ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^ keyword.other.verb.tcl.sql
--         ^^^^^^ constant.language.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^^^ keyword.other.verb.session.sql
--                      ^^^^^^^^^ constant.language.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^^^^ keyword.other.verb.session.sql
--                                      ^^^^ constant.language.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^^^^^^^^ keyword.other.verb.admin.sql
--                                                     ^^ keyword.context.sql
--                                                        ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                                                         ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                                          ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                                                            ^^ keyword.context.sql
--                                                               ^ meta.role-name.sql
--                                                                ^ punctuation.terminator.statement.sql

-- GRANT <privilege type> ON PACKAGE *.* TO <account name>
--   IDENTIFIED VIA <authentication rule> OR <authentication rule>
GRANT EXECUTE ON PACKAGE *.* TO "user1" IDENTIFIED VIA auth1 or auth2 ;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                                    ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ keyword.other.verb.control.sql
--            ^^ keyword.context.sql
--               ^^^^^^^ storage.type.sql
--                       ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                        ^ meta.other-name.sql punctuation.accessor.dot.sql
--                         ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                           ^^ keyword.context.sql
--                              ^ meta.role-name.sql punctuation.definition.identifier.begin.sql
--                               ^^^^^ meta.role-name.sql
--                                    ^ meta.role-name.sql punctuation.definition.identifier.end.sql
--                                      ^^^^^^^^^^ keyword.other.ddl.sql
--                                                 ^^^ keyword.other.ddl.sql
--                                                     ^^^^^ meta.other-name.sql
--                                                           ^^ keyword.operator.logical.sql
--                                                              ^^^^^ meta.other-name.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- GRANT PROXY ON <account name> TO <account name> <authentication option> , ...
--   WITH GRANT OPTION
GRANT PROXY
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^ keyword.other.ddl.sql
    ON username
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^ meta.statement.grant.sql
--  ^^ keyword.context.sql
--     ^^^^^^^^ meta.role-name.sql
    TO user1 IDENTIFIED BY 'password',
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--  ^^ keyword.context.sql
--     ^^^^^ meta.role-name.sql
--           ^^^^^^^^^^ keyword.other.ddl.sql
--                      ^^ keyword.other.ddl.sql
--                         ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ punctuation.separator.sequence.sql
       user2 IDENTIFIED VIA auth USING PASSWORD('password')
-- <- meta.statement.grant.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--     ^^^^^ meta.role-name.sql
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
--       ^^^^^ constant.language.sql
--             ^^^^^^ constant.language.sql
--                    ^ punctuation.terminator.statement.sql

-- GRANT <role name> TO <account name> , <account name> <authentication option>
--   WITH ADMIN OPTION
GRANT rolename TO role, user IDENTIFIED BY 'password' WITH ADMIN OPTION ;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.clause.with
--                                                    ^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                                                      ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^^^ meta.role-name.sql
--             ^^ keyword.context.sql
--                ^^^^ meta.role-name.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^ meta.role-name.sql
--                           ^^^^^^^^^^ keyword.other.ddl.sql
--                                      ^^ keyword.other.ddl.sql
--                                         ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^^^^ keyword.other.ddl.sql
--                                                         ^^^^^ constant.language.sql
--                                                               ^^^^^^ constant.language.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- GRANT <privilege type> ON <database name> .* TO <account name> WITH <resource option>
--   GRANT OPTION
GRANT SELECT ON db.* TO u@localhost WITH MAX_QUERIES_PER_HOUR 10 GRANT OPTION;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.clause.with
--                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                                                           ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^^ keyword.context.sql
--              ^^ meta.other-name.sql
--                ^ meta.other-name.sql punctuation.accessor.dot.sql
--                 ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                   ^^ keyword.context.sql
--                      ^ meta.role-name.sql
--                       ^ meta.role-name.sql punctuation.accessor.at.sql
--                        ^^^^^^^^^ meta.role-name.sql
--                                  ^^^^ keyword.other.ddl.sql
--                                       ^^^^^^^^^^^^^^^^^^^^ constant.language.sql
--                                                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                               ^^^^^ constant.language.sql
--                                                                     ^^^^^^ constant.language.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- GRANT <privilege type> ( <column name> , ... ) , <privilege type> ( <column name> )
--   ON TABLE <privilege level> TO <account name> , <account name> WITH GRANT OPTION
GRANT SELECT (a, b), INSERT (a) ON TABLE db.t TO u1, u2 WITH GRANT OPTION;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                      ^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                                                       ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^ punctuation.section.group.begin.sql
--            ^ meta.column-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^ meta.column-name.sql
--                ^ punctuation.section.group.end.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^ meta.column-name.sql
--                            ^ punctuation.section.group.end.sql
--                              ^^ keyword.context.sql
--                                 ^^^^^ storage.type.sql
--                                       ^^ meta.other-name.sql
--                                         ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                          ^ meta.other-name.sql
--                                            ^^ keyword.context.sql
--                                               ^^ meta.role-name.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^^ meta.role-name.sql
--                                                      ^^^^ keyword.other.ddl.sql
--                                                           ^^^^^ constant.language.sql
--                                                                 ^^^^^^ constant.language.sql
--                                                                       ^ punctuation.terminator.statement.sql

-- GRANT PROXY ON <account name> TO <account name>
GRANT PROXY ON a TO b;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                   ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^ keyword.context.sql
--             ^ meta.role-name.sql
--               ^^ keyword.context.sql
--                  ^ meta.role-name.sql
--                   ^ punctuation.terminator.statement.sql

-- GRANT <privilege type> ON FUNCTION <database name> . <routine name> TO <account name>
GRANT EXECUTE ON FUNCTION db.f TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                 ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ keyword.other.verb.control.sql
--            ^^ keyword.context.sql
--               ^^^^^^^^ storage.type.sql
--                        ^^ meta.other-name.sql
--                          ^ meta.other-name.sql punctuation.accessor.dot.sql
--                           ^ meta.other-name.sql
--                             ^^ keyword.context.sql
--                                ^ meta.role-name.sql
--                                 ^ punctuation.terminator.statement.sql

-- GRANT <privilege type> ON PROCEDURE <database name> . <routine name> TO <account name>
GRANT EXECUTE ON PROCEDURE db.p TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                  ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ keyword.other.verb.control.sql
--            ^^ keyword.context.sql
--               ^^^^^^^^^ storage.type.sql
--                         ^^ meta.other-name.sql
--                           ^ meta.other-name.sql punctuation.accessor.dot.sql
--                            ^ meta.other-name.sql
--                              ^^ keyword.context.sql
--                                 ^ meta.role-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- GRANT <privilege type> ON <privilege level> TO <account name> AS <account name> WITH ROLE DEFAULT
GRANT SELECT ON *.* TO u AS admin WITH ROLE DEFAULT;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql - meta.clause.with
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.clause.with
--                                ^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                                 ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^^ keyword.context.sql
--              ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--               ^ meta.other-name.sql punctuation.accessor.dot.sql
--                ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                  ^^ keyword.context.sql
--                     ^ meta.role-name.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^^^^^ meta.role-name.sql
--                                ^^^^ keyword.other.ddl.sql
--                                     ^^^^ keyword.other.ddl.sql
--                                          ^^^^^^^ constant.language.default.sql
--                                                 ^ punctuation.terminator.statement.sql

-- GRANT <role name> , <role name> TO <account name>
GRANT r1, r2 TO u1;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^ meta.role-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^^ meta.role-name.sql
--           ^^ keyword.context.sql
--              ^^ meta.role-name.sql
--                ^ punctuation.terminator.statement.sql

-- GRANT EVENT ON <privilege level> TO <account name>
GRANT EVENT ON db.* TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                      ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^ constant.language.sql
--          ^^ keyword.context.sql
--             ^^ meta.other-name.sql
--               ^ meta.other-name.sql punctuation.accessor.dot.sql
--                ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                  ^^ keyword.context.sql
--                     ^ meta.role-name.sql
--                      ^ punctuation.terminator.statement.sql

-- GRANT EXECUTE ON LIBRARY <privilege level> TO <account name>
GRANT EXECUTE ON LIBRARY db.lib TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                  ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ keyword.other.verb.control.sql
--            ^^ keyword.context.sql
--               ^^^^^^^ storage.type.sql
--                       ^^ meta.other-name.sql
--                         ^ meta.other-name.sql punctuation.accessor.dot.sql
--                          ^^^ meta.other-name.sql
--                              ^^ keyword.context.sql
--                                 ^ meta.role-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- GRANT <privilege type> ON <privilege level> TO <account name> AS <account name>
--   WITH ROLE ALL EXCEPT <role name> (split over lines)
GRANT SELECT ON db.* TO u
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^^ keyword.context.sql
--              ^^ meta.other-name.sql
--                ^ meta.other-name.sql punctuation.accessor.dot.sql
--                 ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                   ^^ keyword.context.sql
--                      ^ meta.role-name.sql
  AS admin
-- <- meta.statement.grant.sql
-- ^^^^^^^ meta.statement.grant.sql
-- ^ keyword.operator.assignment.as.sql
--   ^^^^^ meta.role-name.sql
  WITH
-- <- meta.statement.grant.sql - meta.clause.with
-- ^^^ meta.statement.grant.sql meta.clause.with.sql
-- ^^^ keyword.other.ddl.sql
  ROLE
-- <- meta.statement.grant.sql meta.clause.with.sql
-- ^^^ meta.statement.grant.sql meta.clause.with.sql
-- ^^^ keyword.other.ddl.sql
  ALL
-- <- meta.statement.grant.sql meta.clause.with.sql
-- ^^ meta.statement.grant.sql meta.clause.with.sql
-- ^^ constant.language.sql
  EXCEPT r1;
-- <- meta.statement.grant.sql meta.clause.with.sql
-- ^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--         ^ - meta.statement - meta.clause.with
-- ^^^^^ keyword.other.dml.sql
--       ^^ meta.role-name.sql
--         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- IMPORT statements
-- ----------------------------------------------------------------------------

-- IMPORT TABLE FROM <sdi file>
IMPORT TABLE FROM '/tmp/t1.sdi';
-- <- meta.statement.import.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.import.sql
--                             ^ - meta.statement
-- ^^^ keyword.other.verb.admin.sql
--     ^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^ meta.string.sql string.quoted.single.sql
--                  ^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql
--                      ^^^^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.terminator.statement.sql

-- IMPORT TABLE FROM <sdi file> , <sdi file>
IMPORT TABLE FROM '/tmp/t1.sdi', '/tmp/t2.sdi';
-- <- meta.statement.import.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.import.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.verb.admin.sql
--     ^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^ meta.string.sql string.quoted.single.sql
--                  ^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql
--                      ^^^^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^ meta.string.sql string.quoted.single.sql
--                                 ^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql
--                                     ^^^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

-- INSERT INTO <table name> ( <column name> , ... ) VALUES ( <named parameter marker> , ... )
--   ON DUPLICATE KEY UPDATE <assignment list>
INSERT INTO some_table (id, `from`, `to`, a, b)
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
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
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^^^^^^^ keyword.other.dml.sql
--           ^^^ keyword.other.dml.sql
--               ^^^^^^ keyword.other.dml.sql
    a = :a,
-- <- meta.statement.insert.sql
-- ^^^^^^^^ meta.statement.insert.sql
--  ^ meta.column-name.sql
--    ^ keyword.operator.assignment.sql
--      ^ variable.parameter.sql punctuation.definition.variable.sql
--       ^ variable.parameter.sql
--        ^ punctuation.separator.sequence.sql
    b = :b
-- <- meta.statement.insert.sql
-- ^^^^^^^ meta.statement.insert.sql
--  ^ meta.column-name.sql
--    ^ keyword.operator.assignment.sql
--      ^ variable.parameter.sql punctuation.definition.variable.sql
--       ^ variable.parameter.sql

-- INSERT IGNORE INTO <table name> ( <column name> , ... ) VALUES ( <value list> )
INSERT IGNORE INTO users_partners (uid,pid) VALUES (1,1);
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                      ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^ storage.modifier.mysql
--            ^^^^ keyword.other.dml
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

-- INSERT IGNORE <table name> ( <column name> , ... ) VALUES ( <value list> )
INSERT IGNORE users_partners (uid,pid) VALUES (1,1);
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^ storage.modifier.mysql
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

-- INSERT INTO <table name> <query expression> ON DUPLICATE KEY UPDATE <assignment list>
INSERT INTO t SELECT * FROM u ON DUPLICATE KEY UPDATE a = 1;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql - meta.statement.select
-- ^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.select
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                         ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.verb.dml.sql
--                   ^ constant.other.wildcard.asterisk.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.table-name.sql
--                            ^^ keyword.other.dml.sql
--                               ^^^^^^^^^ keyword.other.dml.sql
--                                         ^^^ keyword.other.dml.sql
--                                             ^^^^^^ keyword.other.dml.sql
--                                                    ^ meta.column-name.sql
--                                                      ^ keyword.operator.assignment.sql
--                                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> VALUES <row constructor list>
INSERT INTO t VALUES ROW(1, 2), ROW(3, 4);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                       ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.dml.II.sql
--                   ^^^ keyword.other.ddl.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.section.group.end.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^ keyword.other.ddl.sql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.section.group.end.sql
--                                       ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> TABLE <table name>
INSERT INTO t TABLE u;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^ meta.statement.insert.sql
--            ^^^^^^^ meta.statement.insert.sql meta.statement.table.sql
--                   ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.verb.dml.sql
--                  ^ meta.table-name.sql
--                   ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> ( <column name> , ... ) VALUES ( <value list> )
--   AS <row alias> ( <column alias> , ... ) ON DUPLICATE KEY UPDATE <assignment list>
INSERT INTO t (a, b) VALUES (1, 2) AS new (x, y) ON DUPLICATE KEY UPDATE a = x;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                                            ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^ keyword.other.dml.II.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^^^ meta.alias.column.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^ meta.column-name.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ meta.column-name.sql
--                                             ^ punctuation.section.group.end.sql
--                                               ^^ keyword.other.dml.sql
--                                                  ^^^^^^^^^ keyword.other.dml.sql
--                                                            ^^^ keyword.other.dml.sql
--                                                                ^^^^^^ keyword.other.dml.sql
--                                                                       ^ meta.column-name.sql
--                                                                         ^ keyword.operator.assignment.sql
--                                                                           ^ meta.column-name.sql
--                                                                            ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> VALUES ( <value list> ) AS <row alias>
--   ON DUPLICATE KEY UPDATE <assignment list>
INSERT INTO t VALUES (1, 2) AS new ON DUPLICATE KEY UPDATE a = new.a;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.dml.II.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.section.group.end.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^ meta.alias.column.sql
--                                 ^^ keyword.other.dml.sql
--                                    ^^^^^^^^^ keyword.other.dml.sql
--                                              ^^^ keyword.other.dml.sql
--                                                  ^^^^^^ keyword.other.dml.sql
--                                                         ^ meta.column-name.sql
--                                                           ^ keyword.operator.assignment.sql
--                                                             ^^^ meta.column-name.sql
--                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                 ^ meta.column-name.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> ( <column name> ) <query expression>
INSERT INTO t (a) SELECT a FROM u;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                               ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^^ keyword.other.verb.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^ meta.table-name.sql
--                               ^ punctuation.terminator.statement.sql

-- INSERT LOW_PRIORITY IGNORE INTO <table name> ( <column name> ) VALUES ( <value list> )
INSERT LOW_PRIORITY IGNORE INTO t (a) VALUES (1);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^ storage.modifier.mysql
--                  ^^^^^^ storage.modifier.mysql
--                         ^^^^ keyword.other.dml.sql
--                              ^ meta.table-name.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^ meta.column-name.sql
--                                  ^ punctuation.section.group.end.sql
--                                    ^^^^^^ keyword.other.dml.II.sql
--                                           ^ punctuation.section.group.begin.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- INSERT DELAYED <table name> VALUES ( <value list> )
INSERT DELAYED t VALUES (1);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                         ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ storage.modifier.mysql
--             ^ meta.table-name.sql
--               ^^^^^^ keyword.other.dml.II.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.section.group.end.sql
--                         ^ punctuation.terminator.statement.sql

-- INSERT HIGH_PRIORITY <table name> VALUES ( <value list> )
INSERT HIGH_PRIORITY t VALUES (1);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                               ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^ storage.modifier.mysql
--                   ^ meta.table-name.sql
--                     ^^^^^^ keyword.other.dml.II.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> PARTITION ( <partition name> , <partition name> ) ( <column name> ) VALUES ( <value list> )
INSERT INTO t PARTITION (p1, p2) (a) VALUES (1);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                             ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^^^^ keyword.other.dml.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^ meta.partition-name.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^ meta.partition-name.sql
--                             ^ punctuation.section.group.end.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^ meta.column-name.sql
--                                 ^ punctuation.section.group.end.sql
--                                   ^^^^^^ keyword.other.dml.II.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> SET <assignment list> ON DUPLICATE KEY UPDATE <assignment list>
INSERT INTO t SET a = 1, b = 2 ON DUPLICATE KEY UPDATE b = 3;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                          ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.dml.sql
--                ^ meta.column-name.sql
--                  ^ keyword.operator.assignment.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ meta.column-name.sql
--                         ^ keyword.operator.assignment.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^ keyword.other.dml.sql
--                                ^^^^^^^^^ keyword.other.dml.sql
--                                          ^^^ keyword.other.dml.sql
--                                              ^^^^^^ keyword.other.dml.sql
--                                                     ^ meta.column-name.sql
--                                                       ^ keyword.operator.assignment.sql
--                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                          ^ punctuation.terminator.statement.sql

-- INSERT LOW_PRIORITY INTO <table name> SET <assignment list> (split over lines)
INSERT
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^ meta.statement.insert.sql
-- ^^^ keyword.other.verb.dml.sql
  LOW_PRIORITY
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^^^^^^^^^ storage.modifier.mysql
  INTO t
-- <- meta.statement.insert.sql
-- ^^^^^ meta.statement.insert.sql
-- ^^^ keyword.other.dml.sql
--     ^ meta.table-name.sql
  SET a = 1
-- <- meta.statement.insert.sql
-- ^^^^^^^^ meta.statement.insert.sql
-- ^^ keyword.other.dml.sql
--    ^ meta.column-name.sql
--      ^ keyword.operator.assignment.sql
--        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
  ON
-- <- meta.statement.insert.sql
-- ^ meta.statement.insert.sql
-- ^ keyword.other.dml.sql
  DUPLICATE
-- <- meta.statement.insert.sql
-- ^^^^^^^^ meta.statement.insert.sql
-- ^^^^^^^^ keyword.other.dml.sql
  KEY
-- <- meta.statement.insert.sql
-- ^^ meta.statement.insert.sql
-- ^^ keyword.other.dml.sql
  UPDATE a = 2;
-- <- meta.statement.insert.sql
-- ^^^^^^^^^^^ meta.statement.insert.sql
--            ^ - meta.statement
-- ^^^^^ keyword.other.dml.sql
--       ^ meta.column-name.sql
--         ^ keyword.operator.assignment.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- INSTALL statements
-- ----------------------------------------------------------------------------

-- INSTALL COMPONENT <component name>
INSTALL COMPONENT 'file://component_validate_password';
-- <- meta.statement.install.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.install.sql
--                                                    ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^^^^ keyword.other.mysql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ punctuation.terminator.statement.sql

-- INSTALL PLUGIN <plugin name> SONAME <string literal>
INSTALL PLUGIN audit_log SONAME 'audit_log.so';
-- <- meta.statement.install.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.install.sql
--                                            ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^ keyword.other.mysql
--             ^^^^^^^^^ meta.other-name.sql
--                       ^^^^^^ keyword.other.ddl.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- INSTALL COMPONENT <component name> SET GLOBAL <variable> = <expression> , PERSIST <variable> = <expression>
INSTALL COMPONENT 'a' SET GLOBAL a.x = 1, PERSIST b.y = 'z';
-- <- meta.statement.install.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.install.sql
--                                                         ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--      ^^^^^^^^^ keyword.other.mysql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^ meta.string.sql string.quoted.single.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                    ^^^ keyword.other.dml.sql
--                        ^^^^^^ storage.modifier.mysql
--                               ^ variable.other.sql
--                                ^ variable.other.sql punctuation.accessor.dot.sql
--                                 ^ variable.other.sql
--                                   ^ keyword.operator.assignment.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^^ storage.modifier.mysql
--                                                ^ variable.other.sql
--                                                 ^ variable.other.sql punctuation.accessor.dot.sql
--                                                  ^ variable.other.sql
--                                                    ^ keyword.operator.assignment.sql
--                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                       ^ meta.string.sql string.quoted.single.sql
--                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- LOAD statements
-- ----------------------------------------------------------------------------

-- LOAD DATA INFILE <file name> IGNORE INTO TABLE <table name> COLUMNS TERMINATED BY ...
--   OPTIONALLY ENCLOSED BY ... ESCAPED BY ... LINES TERMINATED BY ...
--   IGNORE <unsigned integer> LINES
-- https://dev.mysql.com/doc/refman/26.10/en/load-data.html
LOAD DATA /*LOCAL*/ INFILE "/var/lib/mysql-files/some_pipe_delimited_file.txt"
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.verb.dml.sql
--   ^^^^ keyword.other.dml.mysql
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
--  ^^^^ keyword.other.dml.mysql
--       ^^^^^ keyword.other.dml.mysql
--             ^^^^^^^^^^ meta.table-name.sql
COLUMNS TERMINATED BY '|'
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^ storage.modifier.mysql
--      ^^^^^^^^^^ keyword.other.dml.mysql
--                 ^^ keyword.other.dml.mysql
--                    ^^^ meta.string.sql string.quoted.single.sql
--                    ^ punctuation.definition.string.begin.sql
--                      ^ punctuation.definition.string.end.sql
OPTIONALLY ENCLOSED BY '"'
-- <- meta.statement.load.sql storage.modifier.mysql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^^^^ storage.modifier.mysql
--         ^^^^^^^^ keyword.other.dml.mysql
--                  ^^ keyword.other.dml.mysql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
ESCAPED BY '"'
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^ meta.statement.load.sql
-- ^^^^ keyword.other.dml.mysql
--      ^^ keyword.other.dml.mysql
--         ^^^ meta.string.sql string.quoted.single.sql
--         ^ punctuation.definition.string.begin.sql
--           ^ punctuation.definition.string.end.sql
LINES TERMINATED BY '\n'
-- <- meta.statement.load.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^^ storage.modifier.mysql
--    ^^^^^^^^^^ keyword.other.dml.mysql
--               ^^ keyword.other.dml.mysql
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

-- LOAD DATA INFILE <file name> INTO TABLE <table name> ( <column name or user variable> , ... )
LOAD DATA INFILE 'file.txt'
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.verb.dml.sql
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

-- LOAD DATA INFILE <file name> INTO TABLE <table name> ( <column name or user variable> , ... )
--   SET <assignment list>
LOAD DATA INFILE 'file.txt'
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.verb.dml.sql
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
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                         ^ - meta.statement
--  ^^^ keyword.other.dml.sql
--      ^^^^^^^ meta.column-name.sql
--              ^ keyword.operator.assignment.sql
--                ^ variable.other.sql punctuation.definition.variable.sql
--                 ^^^^ variable.other.sql
--                     ^ keyword.operator.arithmetic.sql
--                      ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.terminator.statement.sql

-- LOAD DATA INFILE <file name> INTO TABLE <table name> ( <column name> , ... )
--   SET <assignment list>
LOAD DATA INFILE 'file.txt'
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.verb.dml.sql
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
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                 ^ - meta.statement
--  ^^^ keyword.other.dml.sql
--      ^^^^^^^ meta.column-name.sql
--              ^ keyword.operator.assignment.sql
--                ^^^^^^^^^^^^^^^^^ support.function.scalar.sql
--                                 ^ punctuation.terminator.statement.sql

-- LOAD DATA INFILE <file name> INTO TABLE <table name>
--   FIELDS TERMINATED BY <string literal> OPTIONALLY ENCLOSED BY <string literal>
--   ( <column name> , ... )
LOAD DATA INFILE 'your_file.csv'
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.verb.dml.sql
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
--                       ^^^^^^^^^^ storage.modifier.mysql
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

-- LOAD DATA INFILE <file name> INTO TABLE <table name>
LOAD DATA INFILE 'f.txt' INTO TABLE t;
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                   ^ - meta.statement
-- ^ keyword.other.verb.dml.sql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                     ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                       ^^^^ keyword.other.dml.mysql
--                            ^^^^^ keyword.other.dml.mysql
--                                  ^ meta.table-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- LOAD DATA CONCURRENT INFILE <file name> INTO TABLE <table name>
LOAD DATA CONCURRENT INFILE 'f.txt' INTO TABLE t;
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                              ^ - meta.statement
-- ^ keyword.other.verb.dml.sql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^^^^^ storage.modifier.mysql
--                   ^^^^^^ keyword.other.dml.mysql
--                          ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                                ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^^^^ keyword.other.dml.mysql
--                                       ^^^^^ keyword.other.dml.mysql
--                                             ^ meta.table-name.sql
--                                              ^ punctuation.terminator.statement.sql

-- LOAD DATA INFILE <file name> INTO TABLE <table name> PARTITION ( <partition name> , ... )
LOAD DATA INFILE 'f.txt' INTO TABLE t PARTITION (p1, p2);
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                                      ^ - meta.statement
-- ^ keyword.other.verb.dml.sql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                     ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                       ^^^^ keyword.other.dml.mysql
--                            ^^^^^ keyword.other.dml.mysql
--                                  ^ meta.table-name.sql
--                                    ^^^^^^^^^ keyword.other.ddl.sql
--                                              ^ punctuation.section.group.begin.sql
--                                               ^^ meta.partition-name.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^^ meta.partition-name.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                      ^ punctuation.terminator.statement.sql

-- LOAD DATA LOW_PRIORITY LOCAL INFILE <file name> REPLACE INTO TABLE <table name>
--   FIELDS TERMINATED BY <string literal> ENCLOSED BY <string literal>
--   LINES STARTING BY <string literal> TERMINATED BY <string literal>
--   IGNORE <unsigned integer> LINES
LOAD DATA LOW_PRIORITY LOCAL INFILE 'f.txt' REPLACE INTO TABLE t
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
-- ^ keyword.other.verb.dml.sql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^^^^^^^ storage.modifier.mysql
--                     ^^^^^ storage.modifier.mysql
--                           ^^^^^^ keyword.other.dml.mysql
--                                  ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^^^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                                        ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^^^^^^^ keyword.other.verb.dml.sql
--                                                  ^^^^ keyword.other.dml.mysql
--                                                       ^^^^^ keyword.other.dml.mysql
--                                                             ^ meta.table-name.sql
    FIELDS TERMINATED BY ',' ENCLOSED BY '"'
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--  ^^^^^^ storage.modifier.mysql
--         ^^^^^^^^^^ keyword.other.dml.mysql
--                    ^^ keyword.other.dml.mysql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^^^^^^^^ keyword.other.dml.mysql
--                                    ^^ keyword.other.dml.mysql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    LINES STARTING BY 'x' TERMINATED BY '\n'
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--  ^^^^^ storage.modifier.mysql
--        ^^^^^^^^ keyword.other.dml.mysql
--                 ^^ keyword.other.dml.mysql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^ meta.string.sql string.quoted.single.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^^^^^^^^^^ keyword.other.dml.mysql
--                                   ^^ keyword.other.dml.mysql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^ meta.string.sql string.quoted.single.sql constant.character.escape.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    IGNORE 2 LINES;
--  ^^^^^^^^^^^^^^ meta.statement.load.sql
--                ^ - meta.statement
--  ^^^^^^ storage.modifier.mysql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--           ^^^^^ storage.modifier.mysql
--                ^ punctuation.terminator.statement.sql

-- LOAD DATA INFILE <file name> INTO TABLE <table name> CHARACTER SET <character set name> <export options>
LOAD DATA INFILE 'f' INTO TABLE t CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',';
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                                                              ^ - meta.statement
-- ^ keyword.other.verb.dml.sql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                 ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^^^ keyword.other.dml.mysql
--                        ^^^^^ keyword.other.dml.mysql
--                              ^ meta.table-name.sql
--                                ^^^^^^^^^ storage.modifier.mysql
--                                          ^^^ storage.modifier.mysql
--                                              ^^^^^^^ constant.language.mysql
--                                                      ^^^^^^ storage.modifier.mysql
--                                                             ^^^^^^^^^^ keyword.other.dml.mysql
--                                                                        ^^ keyword.other.dml.mysql
--                                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                            ^ meta.string.sql string.quoted.single.sql
--                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                              ^ punctuation.terminator.statement.sql

-- LOAD DATA LOCAL INFILE <file name> REPLACE INTO TABLE <table name> PARTITION ( <partition name> )
--   <export options> IGNORE <unsigned integer> ROWS ( <column name or user variable> , ... ) SET <assignment list>
LOAD DATA LOCAL INFILE 'f' REPLACE INTO TABLE t PARTITION (p1) FIELDS TERMINATED BY ',' LINES STARTING BY 'x' IGNORE 2 ROWS (a, @b) SET c = @b;
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                                                                                                                            ^ - meta.statement
-- ^ keyword.other.verb.dml.sql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^ storage.modifier.mysql
--              ^^^^^^ keyword.other.dml.mysql
--                     ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                       ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^^^^^^^ keyword.other.verb.dml.sql
--                                 ^^^^ keyword.other.dml.mysql
--                                      ^^^^^ keyword.other.dml.mysql
--                                            ^ meta.table-name.sql
--                                              ^^^^^^^^^ keyword.other.ddl.sql
--                                                        ^ punctuation.section.group.begin.sql
--                                                         ^^ meta.partition-name.sql
--                                                           ^ punctuation.section.group.end.sql
--                                                             ^^^^^^ storage.modifier.mysql
--                                                                    ^^^^^^^^^^ keyword.other.dml.mysql
--                                                                               ^^ keyword.other.dml.mysql
--                                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                   ^ meta.string.sql string.quoted.single.sql
--                                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                      ^^^^^ storage.modifier.mysql
--                                                                                            ^^^^^^^^ keyword.other.dml.mysql
--                                                                                                     ^^ keyword.other.dml.mysql
--                                                                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                         ^ meta.string.sql string.quoted.single.sql
--                                                                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                            ^^^^^^ storage.modifier.mysql
--                                                                                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                     ^^^^ storage.modifier.mysql
--                                                                                                                          ^ punctuation.section.group.begin.sql
--                                                                                                                           ^ meta.column-name.sql
--                                                                                                                            ^ punctuation.separator.sequence.sql
--                                                                                                                              ^ variable.other.sql punctuation.definition.variable.sql
--                                                                                                                               ^ variable.other.sql
--                                                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                                                  ^^^ keyword.other.dml.sql
--                                                                                                                                      ^ meta.column-name.sql
--                                                                                                                                        ^ keyword.operator.assignment.sql
--                                                                                                                                          ^ variable.other.sql punctuation.definition.variable.sql
--                                                                                                                                           ^ variable.other.sql
--                                                                                                                                            ^ punctuation.terminator.statement.sql

-- LOAD DATA INFILE <file name> INTO TABLE <table name> (split over lines)
LOAD
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^ meta.statement.load.sql
-- ^ keyword.other.verb.dml.sql
  DATA
-- <- meta.statement.load.sql
-- ^^^ meta.statement.load.sql
-- ^^^ keyword.other.dml.mysql
  INFILE 'f'
-- <- meta.statement.load.sql
-- ^^^^^^^^^ meta.statement.load.sql
-- ^^^^^ keyword.other.dml.mysql
--       ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--        ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--         ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
  INTO
-- <- meta.statement.load.sql
-- ^^^ meta.statement.load.sql
-- ^^^ keyword.other.dml.mysql
  TABLE t
-- <- meta.statement.load.sql
-- ^^^^^^ meta.statement.load.sql
-- ^^^^ keyword.other.dml.mysql
--      ^ meta.table-name.sql
  FIELDS
-- <- meta.statement.load.sql
-- ^^^^^ meta.statement.load.sql
-- ^^^^^ storage.modifier.mysql
  TERMINATED
-- <- meta.statement.load.sql
-- ^^^^^^^^^ meta.statement.load.sql
-- ^^^^^^^^^ keyword.other.dml.mysql
  BY ',';
-- <- meta.statement.load.sql
-- ^^^^^ meta.statement.load.sql
--      ^ - meta.statement
-- ^ keyword.other.dml.mysql
--   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--    ^ meta.string.sql string.quoted.single.sql
--     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--      ^ punctuation.terminator.statement.sql

-- LOAD DATA INFILE <file name> INTO TABLE <table name> CHARSET <character set name>
--   FIELDS TERMINATED BY <string literal>
LOAD DATA INFILE 'f' INTO TABLE t CHARSET utf8mb4 FIELDS TERMINATED BY ',';
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                                                        ^ - meta.statement
-- ^ keyword.other.verb.dml.sql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^^^ keyword.other.dml.mysql
--               ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                 ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^^^ keyword.other.dml.mysql
--                        ^^^^^ keyword.other.dml.mysql
--                              ^ meta.table-name.sql
--                                ^^^^^^^ storage.modifier.mysql
--                                        ^^^^^^^ constant.language.mysql
--                                                ^^^^^^ storage.modifier.mysql
--                                                       ^^^^^^^^^^ keyword.other.dml.mysql
--                                                                  ^^ keyword.other.dml.mysql
--                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                      ^ meta.string.sql string.quoted.single.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- LOAD XML INFILE <file name> INTO TABLE <table name> (generic statement)
LOAD XML INFILE 'f.xml' INTO TABLE t;
-- <- meta.statement.load.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.load.sql
--                                  ^ - meta.statement
-- ^ keyword.other.verb.dml.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--               ^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- LOCK statements
-- ----------------------------------------------------------------------------

-- LOCK TABLES <table name> <lock type> , <table name> <lock type>
LOCK TABLES trans READ, customer WRITE;
-- <- meta.statement.lock.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                                    ^ - meta.statement
-- ^ keyword.other.verb.tcl.sql
--   ^^^^^^ keyword.context.resource.mysql
--          ^^^^^ meta.table-name.sql
--                ^^^^ constant.language.lock-type.mysql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^^^^^ meta.table-name.sql
--                               ^^^^^ constant.language.lock-type.mysql
--                                    ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> WHERE <search condition>
SELECT SUM(value) FROM trans WHERE customer_id=some_id;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                    ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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
-- UPDATE <table name> SET <set clause list> WHERE <search condition>
UPDATE customer
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^ meta.statement.update.sql
-- ^^^ keyword.other.verb.dml.sql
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
-- UNLOCK TABLES
UNLOCK TABLES;
-- <- meta.statement.lock.sql
-- ^^^^^^^^^^ meta.statement.lock.sql
--           ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--     ^^^^^^ keyword.context.resource.mysql
--           ^ punctuation.terminator.statement.sql

-- LOCK TABLES <table name> WRITE
LOCK TABLES `some_table` WRITE;
-- <- meta.statement.lock.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                            ^ - meta.statement
-- ^ keyword.other.verb.tcl.sql
--   ^^^^^^ keyword.context.resource.mysql
--          ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--           ^^^^^^^^^^ meta.table-name.sql
--                     ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                       ^^^^^ constant.language.lock-type.mysql
--                            ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> (unterminated) LOCK TABLES <table name> READ
SELECT * FROM t
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.lock
--            ^ meta.table-name.sql - meta.alias
LOCK TABLES t READ;
-- <- meta.statement.lock.sql keyword.other.verb.tcl.sql - meta.statement.select
-- ^^^^^^^^^^^^^^^ meta.statement.lock.sql - meta.statement.select
--   ^^^^^^ keyword.context.resource.mysql
--                ^ punctuation.terminator.statement.sql - meta.statement

-- LOCK TABLE <table name> READ LOCAL , <table name> WRITE
LOCK TABLE t1 READ LOCAL, t2 WRITE;
-- <- meta.statement.lock.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                                ^ - meta.statement
-- ^ keyword.other.verb.tcl.sql
--   ^^^^^ keyword.context.resource.mysql
--         ^^ meta.table-name.sql
--            ^^^^ constant.language.lock-type.mysql
--                 ^^^^^ storage.modifier.mysql
--                      ^ punctuation.separator.sequence.sql
--                        ^^ meta.table-name.sql
--                           ^^^^^ constant.language.lock-type.mysql
--                                ^ punctuation.terminator.statement.sql

-- LOCK TABLES <table name> <alias> READ , <table name> AS <alias> LOW_PRIORITY WRITE
LOCK TABLES t1 a READ, t2 AS b LOW_PRIORITY WRITE;
-- <- meta.statement.lock.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                                               ^ - meta.statement
-- ^ keyword.other.verb.tcl.sql
--   ^^^^^^ keyword.context.resource.mysql
--          ^^ meta.table-name.sql
--             ^ meta.alias.table.sql
--               ^^^^ constant.language.lock-type.mysql
--                   ^ punctuation.separator.sequence.sql
--                     ^^ meta.table-name.sql
--                        ^^ keyword.operator.assignment.as.sql
--                           ^ meta.alias.table.sql
--                             ^^^^^^^^^^^^ storage.modifier.mysql
--                                          ^^^^^ constant.language.lock-type.mysql
--                                               ^ punctuation.terminator.statement.sql

-- LOCK INSTANCE FOR BACKUP
LOCK INSTANCE FOR BACKUP;
-- <- meta.statement.lock.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.lock.sql
--                      ^ - meta.statement
-- ^ keyword.other.verb.tcl.sql
--   ^^^^^^^^ keyword.context.resource.mysql
--            ^^^ keyword.context.resource.mysql
--                ^^^^^^ storage.modifier.mysql
--                      ^ punctuation.terminator.statement.sql

-- UNLOCK INSTANCE
UNLOCK INSTANCE;
-- <- meta.statement.lock.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^ meta.statement.lock.sql
--             ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--     ^^^^^^^^ keyword.context.resource.mysql
--             ^ punctuation.terminator.statement.sql

-- LOCK TABLES <table name> <alias> READ (split over lines)
LOCK
-- <- meta.statement.lock.sql keyword.other.verb.tcl.sql
-- ^ meta.statement.lock.sql
-- ^ keyword.other.verb.tcl.sql
  TABLES
-- <- meta.statement.lock.sql
-- ^^^^^ meta.statement.lock.sql
-- ^^^^^ keyword.context.resource.mysql
  t1
-- <- meta.statement.lock.sql
-- ^ meta.statement.lock.sql
-- ^ meta.table-name.sql
  a
-- <- meta.statement.lock.sql
  READ;
-- <- meta.statement.lock.sql
-- ^^^ meta.statement.lock.sql
--    ^ - meta.statement
-- ^^^ constant.language.lock-type.mysql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- PURGE statements
-- ----------------------------------------------------------------------------

-- PURGE BINARY LOGS BEFORE <datetime expression>
PURGE BINARY LOGS BEFORE '2026-01-01 00:00:00';
-- <- meta.statement.purge.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.purge.sql
--                                            ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^^^^ keyword.other.mysql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- PURGE BINARY LOGS TO <string literal>
PURGE BINARY LOGS TO 'binlog.000010';
-- <- meta.statement.purge.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.purge.sql
--                                  ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^ keyword.other.mysql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- RELEASE statements
-- ----------------------------------------------------------------------------

-- RELEASE SAVEPOINT <savepoint name>
RELEASE SAVEPOINT sp1;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                   ^ - meta.statement
-- ^^^^ keyword.other.verb.tcl.sql
--      ^^^^^^^^^ keyword.other.luw.sql
--                ^^^ meta.savepoint-name.sql
--                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- RENAME statements
-- ----------------------------------------------------------------------------

-- RENAME (incomplete)
RENAME
-- <- meta.statement.rename.sql keyword.other.verb.ddl.sql
-- ^^^^ meta.statement.rename.sql
-- ^^^ keyword.other.verb.ddl.sql
--    ^ - keyword

-- RENAME USER (incomplete)
RENAME USER
-- <- meta.statement.rename.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^ meta.statement.rename.sql
-- ^^^ keyword.other.verb.ddl.sql
--    ^ - keyword
--     ^^^^ keyword.other.authorization.sql
--         ^ - keyword

-- RENAME USER <account name> TO <account name> , <account name> TO <account name>
RENAME USER 'donald' TO 'duck'@'localhost', 'mickey' TO 'mouse'@'localhost';
-- <- meta.statement.rename.sql keyword.other.verb.ddl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.rename.sql
--                                                                         ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--    ^ - keyword
--     ^^^^ keyword.other.authorization.sql
--         ^ - keyword
--          ^^^^^^^^ meta.role-name.sql
--          ^ punctuation.definition.identifier.begin.sql
--                 ^ punctuation.definition.identifier.end.sql
--                   ^^ keyword.context.sql
--                      ^^^^^^^^^^^^^^^^^^ meta.role-name.sql
--                      ^ punctuation.definition.identifier.begin.sql
--                           ^ punctuation.definition.identifier.end.sql
--                            ^ punctuation.accessor.at.sql
--                             ^ punctuation.definition.identifier.begin.sql
--                                       ^ punctuation.definition.identifier.end.sql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^^^^^^^^ meta.role-name.sql
--                                          ^ punctuation.definition.identifier.begin.sql
--                                                 ^ punctuation.definition.identifier.end.sql
--                                                   ^^ keyword.context.sql
--                                                      ^^^^^^^^^^^^^^^^^^^ meta.role-name.sql
--                                                      ^ punctuation.definition.identifier.begin.sql
--                                                            ^ punctuation.definition.identifier.end.sql
--                                                             ^ punctuation.accessor.at.sql
--                                                              ^ punctuation.definition.identifier.begin.sql
--                                                                        ^ punctuation.definition.identifier.end.sql
--                                                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- REPLACE statements
-- ----------------------------------------------------------------------------

-- REPLACE INTO <table name> VALUES ( <value list> )
REPLACE INTO test2 VALUES (1, 'Old', '2014-08-20 18:47:00');
-- <- meta.statement.replace.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.replace.sql
--                                                         ^ - meta.statement
-- ^^^^ keyword.other.verb.dml.sql
--      ^^^^ keyword.other.dml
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
-- REPLACE <table name> VALUES ( <value list> )
REPLACE test2 VALUES (1, 'Old', '2014-08-20 18:47:00');
-- <- meta.statement.replace.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.replace.sql
--                                                    ^ - meta.statement
-- ^^^^ keyword.other.verb.dml.sql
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

-- REPLACE INTO <table name> <query expression>
REPLACE INTO t SELECT * FROM u;
-- <- meta.statement.replace.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^ meta.statement.replace.sql
--             ^^^^^^^^^^^^^^^ meta.statement.replace.sql meta.statement.select.sql
--                            ^ - meta.statement
-- ^^^^ keyword.other.verb.dml.sql
--      ^^^^ keyword.other.dml.sql
--           ^ meta.table-name.sql
--             ^^^^^^ keyword.other.verb.dml.sql
--                    ^ constant.other.wildcard.asterisk.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                            ^ punctuation.terminator.statement.sql

-- REPLACE INTO <table name> TABLE <table name>
REPLACE INTO t TABLE u;
-- <- meta.statement.replace.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^ meta.statement.replace.sql
--             ^^^^^^^ meta.statement.replace.sql meta.statement.table.sql
--                    ^ - meta.statement
-- ^^^^ keyword.other.verb.dml.sql
--      ^^^^ keyword.other.dml.sql
--           ^ meta.table-name.sql
--             ^^^^^ keyword.other.verb.dml.sql
--                   ^ meta.table-name.sql
--                    ^ punctuation.terminator.statement.sql

-- REPLACE INTO <table name> VALUES <row constructor list>
REPLACE INTO t VALUES ROW(1, 2);
-- <- meta.statement.replace.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.replace.sql
--                             ^ - meta.statement
-- ^^^^ keyword.other.verb.dml.sql
--      ^^^^ keyword.other.dml.sql
--           ^ meta.table-name.sql
--             ^^^^^^ keyword.other.dml.II.sql
--                    ^^^ keyword.other.ddl.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.section.group.end.sql
--                             ^ punctuation.terminator.statement.sql

-- REPLACE LOW_PRIORITY INTO <table name> SET <assignment list>
REPLACE LOW_PRIORITY INTO t SET a = 1;
-- <- meta.statement.replace.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.replace.sql
--                                   ^ - meta.statement
-- ^^^^ keyword.other.verb.dml.sql
--      ^^^^^^^^^^^^ storage.modifier.mysql
--                   ^^^^ keyword.other.dml.sql
--                        ^ meta.table-name.sql
--                          ^^^ keyword.other.dml.sql
--                              ^ meta.column-name.sql
--                                ^ keyword.operator.assignment.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^ punctuation.terminator.statement.sql

-- REPLACE DELAYED <table name> PARTITION ( <partition name> ) VALUES ( DEFAULT )
REPLACE DELAYED t PARTITION (p1) VALUES (DEFAULT);
-- <- meta.statement.replace.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.replace.sql
--                                               ^ - meta.statement
-- ^^^^ keyword.other.verb.dml.sql
--      ^^^^^^^ storage.modifier.mysql
--              ^ meta.table-name.sql
--                ^^^^^^^^^ keyword.other.dml.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^ meta.partition-name.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^^^^^ keyword.other.dml.II.sql
--                                      ^ punctuation.section.group.begin.sql
--                                       ^^^^^^^ constant.language.default.sql
--                                              ^ punctuation.section.group.end.sql
--                                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- RESET statements
-- ----------------------------------------------------------------------------

-- RESET BINARY LOGS AND GTIDS TO <binary log file index number>
RESET BINARY LOGS AND GTIDS TO 1234;
-- <- meta.statement.reset.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.reset.sql
--                                 ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^ keyword.other.mysql
--                    ^^^^^ keyword.other.mysql
--                          ^^ keyword.other.mysql
--                             ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql

-- RESET PERSIST IF EXISTS <system variable name>
RESET PERSIST IF EXISTS max_connections;
-- <- meta.statement.reset.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.reset.sql
--                                     ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^ keyword.other.mysql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ keyword.operator.logical.sql
--                      ^^^^^^^^^^^^^^^ variable.other.sql
--                                     ^ punctuation.terminator.statement.sql

-- RESET PERSIST
RESET PERSIST;
-- <- meta.statement.reset.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^ meta.statement.reset.sql
--           ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^ keyword.other.mysql
--           ^ punctuation.terminator.statement.sql

-- RESET REPLICA ALL <channel option>
RESET REPLICA ALL FOR CHANNEL 'c';
-- <- meta.statement.reset.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.reset.sql
--                               ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^ keyword.other.mysql
--            ^^^ keyword.other.mysql
--                ^^^ keyword.other.mysql
--                    ^^^^^^^ keyword.other.mysql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.terminator.statement.sql

-- RESET BINARY LOGS AND GTIDS
RESET BINARY LOGS AND GTIDS;
-- <- meta.statement.reset.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.reset.sql
--                         ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^ keyword.other.mysql
--                    ^^^^^ keyword.other.mysql
--                         ^ punctuation.terminator.statement.sql

-- RESET PERSIST <system variable name>
RESET PERSIST max_connections;
-- <- meta.statement.reset.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.reset.sql
--                           ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^ keyword.other.mysql
--            ^^^^^^^^^^^^^^^ variable.other.sql
--                           ^ punctuation.terminator.statement.sql

-- RESET REPLICA
RESET REPLICA;
-- <- meta.statement.reset.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^ meta.statement.reset.sql
--           ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^ keyword.other.mysql
--           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- RESTART statements
-- ----------------------------------------------------------------------------

-- RESTART
RESTART;
-- <- meta.statement.restart.sql keyword.other.verb.admin.sql
-- ^^^^ meta.statement.restart.sql
--     ^ - meta.statement
-- ^^^^ keyword.other.verb.admin.sql
--     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- REVOKE statements
-- ----------------------------------------------------------------------------

-- REVOKE (incomplete)
REVOKE ;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^ meta.statement.revoke.sql
--     ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^ punctuation.terminator.statement.sql

-- REVOKE <privilege type> ( <column name> , ... ) (incomplete)
REVOKE UPDATE (`col1`, `names`) ;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                              ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--              ^^^^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                      ^^^^^ meta.column-name.sql
--                           ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                            ^ punctuation.section.group.end.sql
--                              ^ punctuation.terminator.statement.sql

-- REVOKE ALL PRIVILEGES , GRANT OPTION FROM <account name> , <account name>
REVOKE ALL PRIVILEGES, GRANT OPTION FROM user@'%', user2 ;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                                       ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^^ constant.language.sql
--         ^^^^^^^^^^ constant.language.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^ constant.language.sql
--                           ^^^^^^ constant.language.sql
--                                  ^^^^ keyword.context.sql
--                                       ^^^^^^^^ meta.role-name.sql
--                                           ^ punctuation.accessor.at.sql
--                                            ^ punctuation.definition.identifier.begin.sql
--                                             ^ constant.other.wildcard.percent.sql
--                                              ^ punctuation.definition.identifier.end.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^^ meta.role-name.sql
--                                                       ^ punctuation.terminator.statement.sql

-- REVOKE <privilege type> ON *.* FROM <account name>
REVOKE SUPER ON *.* FROM 'alexander'@'localhost';
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^^^^ constant.language.sql
--           ^^ keyword.context.sql
--              ^^^ meta.other-name.sql
--              ^ constant.other.wildcard.asterisk.sql
--               ^ punctuation.accessor.dot.sql
--                ^ constant.other.wildcard.asterisk.sql
--                  ^^^^ keyword.context.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^ meta.role-name.sql
--                       ^ punctuation.definition.identifier.begin.sql
--                                 ^ punctuation.definition.identifier.end.sql
--                                  ^ punctuation.accessor.at.sql
--                                   ^ punctuation.definition.identifier.begin.sql
--                                             ^ punctuation.definition.identifier.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- REVOKE ADMIN OPTION FOR <role name> FROM <account name> , <account name>
REVOKE ADMIN OPTION FOR role FROM grantee, grantee2 ;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^^^^ constant.language.sql
--           ^^^^^^ constant.language.sql
--                  ^^^ keyword.context.sql
--                      ^^^^ meta.role-name.sql
--                           ^^^^ keyword.context.sql
--                                ^^^^^^^ meta.role-name.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^ meta.role-name.sql
--                                                  ^ punctuation.terminator.statement.sql

-- REVOKE <role name> , <role name> FROM <account name> , <account name>
REVOKE role1, role2 FROM grantee, grantee2 ;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                         ^ - meta.statement
--          ^ punctuation.separator.sequence.sql
--                  ^^^^ keyword.context.sql
--                       ^^^^^^^ meta.role-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^^^^ meta.role-name.sql
--                                         ^ punctuation.terminator.statement.sql

-- REVOKE <privilege type> ( <column name> ) ON TABLE <table name> FROM <account name>
REVOKE INSERT (a) ON TABLE t FROM u;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                 ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.section.group.end.sql
--                ^^ keyword.context.sql
--                   ^^^^^ storage.type.sql
--                         ^ meta.other-name.sql
--                           ^^^^ keyword.context.sql
--                                ^ meta.role-name.sql
--                                 ^ punctuation.terminator.statement.sql

-- REVOKE IF EXISTS <privilege type> ON <privilege level> FROM <account name>
REVOKE IF EXISTS SELECT ON db.* FROM u;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                    ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^ keyword.control.conditional.if.sql
--        ^^^^^^ keyword.operator.logical.sql
--               ^^^^^^ keyword.other.verb.dml.sql
--                      ^^ keyword.context.sql
--                         ^^ meta.other-name.sql
--                           ^ meta.other-name.sql punctuation.accessor.dot.sql
--                            ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                              ^^^^ keyword.context.sql
--                                   ^ meta.role-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- REVOKE <privilege type> ON <privilege level> FROM <account name> IGNORE UNKNOWN USER
REVOKE SELECT ON db.* FROM u IGNORE UNKNOWN USER;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^^ keyword.context.sql
--               ^^ meta.other-name.sql
--                 ^ meta.other-name.sql punctuation.accessor.dot.sql
--                  ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                    ^^^^ keyword.context.sql
--                         ^ meta.role-name.sql
--                           ^^^^^^ keyword.other.ddl.sql
--                                  ^^^^^^^ keyword.other.ddl.sql
--                                          ^^^^ keyword.other.ddl.sql
--                                              ^ punctuation.terminator.statement.sql

-- REVOKE PROXY ON <account name> FROM <account name> , <account name>
REVOKE PROXY ON a FROM b, c;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                         ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ keyword.context.sql
--              ^ meta.role-name.sql
--                ^^^^ keyword.context.sql
--                     ^ meta.role-name.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^ meta.role-name.sql
--                         ^ punctuation.terminator.statement.sql

-- REVOKE <role name> , <role name> FROM <account name>
REVOKE r1, r2 FROM u;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                  ^ - meta.statement
-- ^^^ keyword.other.verb.dcl.sql
--     ^^ meta.role-name.sql
--       ^ punctuation.separator.sequence.sql
--         ^^ meta.role-name.sql
--            ^^^^ keyword.context.sql
--                 ^ meta.role-name.sql
--                  ^ punctuation.terminator.statement.sql

-- REVOKE <privilege type> ON <privilege level> FROM <account name> IGNORE UNKNOWN USER (split over lines)
REVOKE SELECT ON db.* FROM u
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
-- ^^^ keyword.other.verb.dcl.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^^ keyword.context.sql
--               ^^ meta.other-name.sql
--                 ^ meta.other-name.sql punctuation.accessor.dot.sql
--                  ^ meta.other-name.sql constant.other.wildcard.asterisk.sql
--                    ^^^^ keyword.context.sql
--                         ^ meta.role-name.sql
  IGNORE
-- <- meta.statement.revoke.sql
-- ^^^^^ meta.statement.revoke.sql
-- ^^^^^ keyword.other.ddl.sql
  UNKNOWN
-- <- meta.statement.revoke.sql
-- ^^^^^^ meta.statement.revoke.sql
-- ^^^^^^ keyword.other.ddl.sql
  USER;
-- <- meta.statement.revoke.sql
-- ^^^ meta.statement.revoke.sql
--    ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ROLLBACK statements
-- ----------------------------------------------------------------------------

-- ROLLBACK
ROLLBACK;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^ meta.statement.transaction.sql
--      ^ - meta.statement
-- ^^^^^ keyword.other.verb.tcl.sql
--      ^ punctuation.terminator.statement.sql

-- ROLLBACK WORK
ROLLBACK WORK;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^ meta.statement.transaction.sql
--           ^ - meta.statement
-- ^^^^^ keyword.other.verb.tcl.sql
--       ^^^^ keyword.other.luw.sql
--           ^ punctuation.terminator.statement.sql

-- ROLLBACK WORK TO SAVEPOINT <savepoint name>
ROLLBACK WORK TO SAVEPOINT sp1;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                            ^ - meta.statement
-- ^^^^^ keyword.other.verb.tcl.sql
--       ^^^^ keyword.other.luw.sql
--            ^^ keyword.other.luw.sql
--               ^^^^^^^^^ keyword.other.luw.sql
--                         ^^^ meta.savepoint-name.sql
--                            ^ punctuation.terminator.statement.sql

-- ROLLBACK TO <savepoint name>
ROLLBACK TO sp1;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^ meta.statement.transaction.sql
--             ^ - meta.statement
-- ^^^^^ keyword.other.verb.tcl.sql
--       ^^ keyword.other.luw.sql
--          ^^^ meta.savepoint-name.sql
--             ^ punctuation.terminator.statement.sql

-- ROLLBACK AND NO CHAIN RELEASE
ROLLBACK AND NO CHAIN RELEASE;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                           ^ - meta.statement
-- ^^^^^ keyword.other.verb.tcl.sql
--       ^^^ keyword.other.luw.sql
--           ^^ keyword.other.luw.sql
--              ^^^^^ keyword.other.luw.sql
--                    ^^^^^^^ keyword.other.luw.sql
--                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SAVEPOINT statements
-- ----------------------------------------------------------------------------

-- SAVEPOINT <savepoint name>
SAVEPOINT sp1;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^ meta.statement.transaction.sql
--           ^ - meta.statement
-- ^^^^^^ keyword.other.verb.tcl.sql
--        ^^^ meta.savepoint-name.sql
--           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

-- SELECT * FROM <table name> FORCE INDEX FOR GROUP BY ( <index name> )
SELECT * FROM table FORCE INDEX FOR GROUP BY (Name)
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.table-name.sql
--                  ^^^^^ keyword.other.dml.sql
--                        ^^^^^ keyword.other.dml.sql
--                              ^^^ keyword.other.dml.sql
--                                  ^^^^^ keyword.other.dml.sql
--                                        ^^ keyword.other.dml.sql
--                                           ^^^^^^ meta.group.sql
--                                           ^ punctuation.section.sequence.begin.sql
--                                            ^^^^ meta.index-name.sql
--                                                ^ punctuation.section.group.end.sql

-- SELECT * FROM <table name> USE INDEX FOR GROUP BY ( <index name> )
SELECT * FROM table USE INDEX FOR GROUP BY (Name)
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.table-name.sql
--                  ^^^ keyword.other.dml.sql
--                      ^^^^^ keyword.other.dml.sql
--                            ^^^ keyword.other.dml.sql
--                                ^^^^^ keyword.other.dml.sql
--                                      ^^ keyword.other.dml.sql
--                                         ^^^^^^ meta.group.sql
--                                         ^ punctuation.section.sequence.begin.sql
--                                          ^^^^ meta.index-name.sql
--                                              ^ punctuation.section.group.end.sql

-- SELECT <string literal>
SELECT 'Foo Bar';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^ meta.statement.select.sql
--              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ string.quoted.single
--     ^ punctuation.definition.string.begin
--             ^ punctuation.definition.string.end
--              ^ punctuation.terminator.statement - string

-- SELECT <string literal> (with '' escape)
SELECT 'Foo '' Bar';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--      ^^^ meta.string.sql string.quoted.single.sql
--          ^^ constant.character.escape.sql
--             ^^^ meta.string.sql string.quoted.single.sql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                 ^ punctuation.terminator.statement.sql

-- SELECT <double quoted string> FROM <table name>
SELECT "My "" Crazy Column Name" FROM my_table;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string string.quoted.double
--     ^ punctuation.definition.string.begin
--         ^^ constant.character.escape.sql
--                             ^ punctuation.definition.string.end
--                               ^^^^ keyword.other.dml.sql
--                                    ^^^^^^^^ meta.table-name.sql
--                                            ^ punctuation.terminator.statement.sql

-- SELECT <double quoted string> FROM <table name>
SELECT "My -- Crazy Column Name" FROM my_table;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT <double quoted string> FROM <table name>
SELECT "My /* Crazy Column Name" FROM my_table;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT * FROM <table name> WHERE EXISTS ( <query expression> )
select *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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
--           ^^^^^^ keyword.other.verb.dml.sql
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

-- SELECT ( SELECT CASE <expression> ... WHEN ... THEN ... ELSE ... END ) AS <alias>
SELECT
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
(
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
SELECT CASE field
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.conditional
--     ^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
-- ^^^ keyword.other.verb.dml.sql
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
--      ^^^^^^ keyword.other.verb.dml.sql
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


-- <bracketed comment> ::= /* <comment character> ... */
/*
-- <- comment.block punctuation.definition.comment.begin
This is a
multiline comment
-- ^^^^^^^^^^^^^^^ source.sql comment.block.sql
*/
-- <- comment.block punctuation.definition.comment.end

-- <bracketed comment> ::= /** <comment character> ... */
/**
    *
--  ^ punctuation.definition.comment.sql
*/

-- SELECT (incomplete)
select
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql


-- <null-safe equal operator> ::= <=>
   <=>
-- <- meta.statement.select.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.operator.comparison.sql

-- SELECT * , <column name> AS <alias> FROM <table name> WHERE ... IS NULL AND ... IS NOT NULL
SELECT  *,
-- <- meta.statement.select.sql
-- ^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT <system variable>
select @@hostname;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^ meta.statement.select.sql
--               ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ variable.language.sql punctuation.definition.variable.sql
--       ^^^^^^^^ variable.language.sql
--               ^ punctuation.terminator.statement.sql

-- <like predicate> ::= <expression> LIKE <pattern>
SELECT *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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

-- <like predicate> ::= <expression> LIKE <pattern> ESCAPE <escape character>
SELECT *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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

-- <like predicate> ::= <expression> LIKE <pattern> ESCAPE <escape character>
SELECT *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT <select list> INTO OUTFILE <file name> <export options> FROM <table name>
-- ----------------------
SELECT a,b,a+b INTO OUTFILE '/tmp/result.txt'
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ punctuation.separator.sequence.sql
--       ^ meta.column-name.sql
--        ^ punctuation.separator.sequence.sql
--         ^ meta.column-name.sql
--          ^ keyword.operator.arithmetic.sql
--           ^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^^^ keyword.other.dml.sql
--                         ^^^^^^^^^^^^^^^^^^ meta.filepath.mysql
--                          ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                          ^ punctuation.definition.string.begin.sql
--                                          ^ punctuation.definition.string.end.sql
  FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^^^ storage.modifier.mysql
--       ^^^^^^^^^^ keyword.other.dml.mysql
--                  ^^ keyword.other.dml.mysql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^^^^^^^^^^ storage.modifier.mysql
--                                    ^^^^^^^^ keyword.other.dml.mysql
--                                             ^^ keyword.other.dml.mysql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                 ^ meta.string.sql string.quoted.single.sql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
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

-- SELECT * FROM ( <values statement> ) AS <alias> INTO OUTFILE <file name>
SELECT * FROM (VALUES ROW(1,2,3),ROW(4,5,6),ROW(7,8,9)) AS t
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT <select list> INTO <variable name> , ... FROM <table name> LIMIT <unsigned integer>
SELECT id, data INTO @x, @y FROM test.t1 LIMIT 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT * FROM ( <values statement> ) AS <alias> INTO <variable name> , ...
SELECT * FROM (VALUES ROW(2,4,8)) AS t INTO @x,@y,@z;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT * FROM ( <values statement> ) AS <alias> ( <column name> , ... )
--   INTO <variable name> , ...
SELECT * FROM (VALUES ROW(2,4,8)) AS t(a,b,c) INTO @x,@y,@z;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                         ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT <select list> FROM <table name> , LATERAL <table subquery> AS <alias> , ...
-- https://dev.mysql.com/doc/refman/26.10/en/lateral-derived-tables.html
SELECT
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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
--   ^^^^^^ keyword.other.verb.dml.sql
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
--   ^^^^^^ keyword.other.verb.dml.sql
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

-- SELECT <select list> FROM <table name> LEFT JOIN LATERAL ( <query expression> ) (with comments)
-- comment one
select
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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
--  ^^^^^^ keyword.other.verb.dml.sql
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

-- SELECT <json column path> , ...
-- Getting the params.name string value from events table
SELECT params->>'$.name',
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^ meta.column-name.sql
--           ^^^ punctuation.accessor.arrow.mysql
--              ^^^^^^^^ meta.string.mysql
--              ^ punctuation.definition.string.begin.mysql
--               ^^^^^^ meta.json-accessor.mysql
--               ^^ punctuation.accessor.mysql
--                 ^^^^ variable.other.member.mysql
--                     ^ punctuation.definition.string.end.mysql
--                      ^ punctuation.separator.sequence.sql

-- <json column path> ::= <column name> { ->> | -> } <json path>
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

-- <json column path> ::= <column name> ->> <json path> (array index)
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

-- <json column path> ::= <column name> -> <json path> FROM <table name> WHERE ...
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

-- SELECT * FROM JSON_TABLE ( <expression> , <json path> <json table columns clause> ) <alias>
--   LEFT JOIN ...
select *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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
--                          ^^^^^^^ keyword.context.block.mysql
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
-- ^ keyword.other.dml.sql
--   ^^^^ keyword.other.dml.sql
--        ^^^^^^^^^^^^^^^^ meta.table-name.sql
--                     ^ punctuation.accessor.dot.sql
--                         ^ keyword.operator.comparison.sql
--                           ^^^^^^ meta.column-name.sql
--                              ^ punctuation.accessor.dot.sql
--                                 ^ punctuation.terminator.statement.sql

-- SELECT <select list> (with merge conflict markers)
SELECT
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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

-- <cursor declaration> ::= DECLARE <cursor name> CURSOR FOR <query expression>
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
--                            ^^^^^^ keyword.other.verb.dml.sql
--                                   ^ constant.other.wildcard.asterisk.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^^^^^ meta.table-name.sql
--                                               ^ punctuation.terminator.statement.sql

-- <if function> ::= IF ( <expression> , <expression> , <expression> ),
--   <repeat function> ::= REPEAT ( <string expression> , <count> )
SELECT IF(a, 1, 2), REPEAT('x', 3) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                       ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT <select list> (unterminated, ends before the next statement)
SELECT 1
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
-- ^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
-- <show statement> ::= SHOW TABLES
SHOW TABLES;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^ meta.statement.show.sql
--         ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--         ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <expression> = ANY ( <table subquery> ) LIMIT <unsigned integer>
SELECT * FROM t WHERE a = ANY (SELECT a FROM u LIMIT 1) LIMIT 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                             ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                    ^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                             ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^^^ keyword.operator.comparison.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^^^^^ keyword.other.verb.dml.sql
--                                    ^ meta.column-name.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                             ^^^^^ keyword.other.dml.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                      ^^^^^ keyword.other.dml.sql
--                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^ punctuation.terminator.statement.sql

-- <if function> ::= IF ( <scalar subquery> , <expression> , <expression> )
SELECT IF((SELECT 1), 1, 2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
-- ^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--         ^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                 ^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                         ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ support.function.sql
--       ^ punctuation.section.arguments.begin.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.section.group.end.sql
--                  ^ punctuation.separator.arguments.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.arguments.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.section.arguments.end.sql
--                         ^ punctuation.terminator.statement.sql

-- <full-text search expression> ::= MATCH ( <column name> , ... )
--   AGAINST ( <expression> IN BOOLEAN MODE )
SELECT * FROM t WHERE MATCH (a, b) AGAINST ('x' IN BOOLEAN MODE);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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
--                                                 ^^^^^^^ storage.modifier.mysql
--                                                         ^^^^ storage.modifier.mysql
--                                                             ^ punctuation.section.arguments.end.sql
--                                                              ^ punctuation.terminator.statement.sql

-- <full-text search expression> ::= MATCH ( <column name> ) AGAINST ( <expression>
--   IN NATURAL LANGUAGE MODE WITH QUERY EXPANSION | WITH QUERY EXPANSION )
SELECT MATCH (a) AGAINST ('x' IN NATURAL LANGUAGE MODE WITH QUERY EXPANSION), MATCH (a) AGAINST ('y' WITH QUERY EXPANSION) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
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
--                               ^^^^^^^ storage.modifier.mysql
--                                       ^^^^^^^^ storage.modifier.mysql
--                                                ^^^^ storage.modifier.mysql
--                                                     ^^^^ keyword.other.mysql
--                                                          ^^^^^ storage.modifier.mysql
--                                                                ^^^^^^^^^ storage.modifier.mysql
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
--                                                                                                        ^^^^^ storage.modifier.mysql
--                                                                                                              ^^^^^^^^^ storage.modifier.mysql
--                                                                                                                       ^ punctuation.section.arguments.end.sql
--                                                                                                                         ^^^^ keyword.other.dml.sql
--                                                                                                                              ^ meta.table-name.sql
--                                                                                                                               ^ punctuation.terminator.statement.sql

-- <group by clause> ::= GROUP BY <grouping element> WITH ROLLUP
SELECT a FROM t GROUP BY a WITH ROLLUP;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                         ^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                    ^ - meta.statement - meta.clause.with
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^^^^^^ keyword.other.dml.sql
--                                    ^ punctuation.terminator.statement.sql

-- <vector function> ::= STRING_TO_VECTOR ( ... ) | VECTOR_DIM ( ... ) | DISTANCE ( ... ) | ...
SELECT STRING_TO_VECTOR('[1, 2, 3]'), VECTOR_DIM(v), DISTANCE(v, w, 'COSINE'), VERSION_WITH_UPDATE() FROM emb;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                           ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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

-- <hexadecimal integer> ::= 0x <hexit> ..., <binary integer> ::= 0b <bit> ... (no 0X, 0B, 0o, _)
SELECT 0xFF, 0b101, 0X1F, 0B1, 0o7, 1_000;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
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

-- SELECT DISTINCT <select list> FROM <table reference>
SELECT DISTINCT a FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                      ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ keyword.other.dml.sql
--              ^ meta.column-name.sql
--                ^^^^ keyword.other.dml.sql
--                     ^ meta.table-name.sql
--                      ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> CROSS JOIN <table factor>
SELECT * FROM t1 CROSS JOIN t2;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                            ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^^ keyword.other.dml.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^^ meta.table-name.sql
--                            ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> NATURAL LEFT OUTER JOIN <table factor>
SELECT * FROM t1 NATURAL LEFT OUTER JOIN t2;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                         ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^^^^ keyword.other.dml.sql
--                       ^^^^ keyword.other.dml.sql
--                            ^^^^^ keyword.other.dml.sql
--                                  ^^^^ keyword.other.dml.sql
--                                       ^^ meta.table-name.sql
--                                         ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> NATURAL JOIN <table factor>
SELECT * FROM t1 NATURAL JOIN t2;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^^^^ keyword.other.dml.sql
--                       ^^^^ keyword.other.dml.sql
--                            ^^ meta.table-name.sql
--                              ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> RIGHT JOIN <table reference> USING ( <column name> )
SELECT * FROM t1 RIGHT JOIN t2 USING (id);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^^ keyword.other.dml.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^^ meta.table-name.sql
--                             ^^^^^ keyword.other.dml.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^ meta.column-name.sql
--                                      ^ punctuation.section.group.end.sql
--                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> LEFT JOIN <table reference> ON <search condition>
SELECT * FROM t1 LEFT JOIN t2 ON t1.id = t2.id;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^ keyword.other.dml.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^^ meta.table-name.sql
--                            ^^ keyword.control.conditional.sql
--                               ^^ meta.column-name.sql
--                                 ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                  ^^ meta.column-name.sql
--                                     ^ keyword.operator.comparison.sql
--                                       ^^ meta.column-name.sql
--                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                          ^^ meta.column-name.sql
--                                            ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> IGNORE KEY FOR ORDER BY ( <index name> ) USE INDEX ( )
SELECT * FROM t IGNORE KEY FOR ORDER BY (i1) USE INDEX ();
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                       ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.sql
--                     ^^^ keyword.other.dml.sql
--                         ^^^ keyword.other.dml.sql
--                             ^^^^^ keyword.other.dml.sql
--                                   ^^ keyword.other.dml.sql
--                                      ^ punctuation.section.sequence.begin.sql
--                                       ^^ meta.index-name.sql
--                                         ^ punctuation.section.group.end.sql
--                                           ^^^ keyword.other.dml.sql
--                                               ^^^^^ keyword.other.dml.sql
--                                                     ^ punctuation.section.sequence.begin.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> PARTITION ( <partition name> ) AS <alias>
--   USE INDEX ( <index name> ) FORCE KEY FOR JOIN ( <index name> )
SELECT * FROM t PARTITION (p1) AS a USE INDEX (i1) FORCE KEY FOR JOIN (i2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                        ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^^^ keyword.other.dml.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^ meta.partition-name.sql
--                           ^ punctuation.section.group.end.sql
--                             ^^ keyword.operator.assignment.as.sql
--                                ^ meta.alias.table.sql
--                                  ^^^ keyword.other.dml.sql
--                                      ^^^^^ keyword.other.dml.sql
--                                            ^ punctuation.section.sequence.begin.sql
--                                             ^^ meta.index-name.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^^^^ keyword.other.dml.sql
--                                                       ^^^ keyword.other.dml.sql
--                                                           ^^^ keyword.other.dml.sql
--                                                               ^^^^ keyword.other.dml.sql
--                                                                    ^ punctuation.section.sequence.begin.sql
--                                                                     ^^ meta.index-name.sql
--                                                                       ^ punctuation.section.group.end.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> AS <alias> ,
--   LATERAL <table subquery> AS <alias> ( <column name> , ... )
SELECT * FROM t1 AS a, LATERAL (SELECT * FROM t2 WHERE t2.id = a.id) AS b (x, y);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                                 ^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.table.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^ keyword.other.dml.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^^^ keyword.other.verb.dml.sql
--                                     ^ constant.other.wildcard.asterisk.sql
--                                       ^^^^ keyword.other.dml.sql
--                                            ^^ meta.table-name.sql
--                                               ^^^^^ keyword.other.dml.sql
--                                                     ^^ meta.column-name.sql
--                                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                        ^^ meta.column-name.sql
--                                                           ^ keyword.operator.comparison.sql
--                                                             ^ meta.column-name.sql
--                                                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                               ^^ meta.column-name.sql
--                                                                 ^ punctuation.section.group.end.sql
--                                                                   ^^ keyword.operator.assignment.as.sql
--                                                                      ^ meta.alias.table.sql
--                                                                        ^ punctuation.section.group.begin.sql
--                                                                         ^ meta.column-name.sql
--                                                                          ^ punctuation.separator.sequence.sql
--                                                                            ^ meta.column-name.sql
--                                                                             ^ punctuation.section.group.end.sql
--                                                                              ^ punctuation.terminator.statement.sql

-- SELECT * FROM ( <table references> )
SELECT * FROM (t1, t2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                    ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^^ meta.table-name.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^ meta.table-name.sql
--                   ^ punctuation.section.group.end.sql
--                    ^ punctuation.terminator.statement.sql

-- SELECT ... FROM <table name> FOR UPDATE
SELECT * FROM t FOR UPDATE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^ keyword.other.dml.sql
--                        ^ punctuation.terminator.statement.sql

-- SELECT ... FROM <table name> FOR SHARE NOWAIT
SELECT * FROM t FOR SHARE NOWAIT;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^ keyword.other.dml.sql
--                        ^^^^^^ keyword.other.dml.sql
--                              ^ punctuation.terminator.statement.sql

-- SELECT ... FROM <table name> LOCK IN SHARE MODE
SELECT * FROM t LOCK IN SHARE MODE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.lock
--                                ^ - meta.statement
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^^ keyword.other.dml.sql
--                      ^^^^^ keyword.other.dml.sql
--                            ^^^^ keyword.other.dml.sql
--                                ^ punctuation.terminator.statement.sql

-- SELECT ... FROM <table name> LIMIT <unsigned integer> OFFSET <unsigned integer>
SELECT * FROM t LIMIT 10 OFFSET 5;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^^^^^^ keyword.other.dml.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.terminator.statement.sql

-- SELECT ... FROM <table name> LIMIT <unsigned integer> , <unsigned integer>
SELECT * FROM t LIMIT 5, 10;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                         ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.terminator.statement.sql

-- SELECT ... FROM <table name> GROUP BY <grouping element> ORDER BY <sort specification> DESC
SELECT a FROM t GROUP BY a ORDER BY a DESC;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                        ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^^ keyword.other.dml.sql
--                               ^^ keyword.other.dml.sql
--                                  ^ meta.column-name.sql
--                                    ^^^^ keyword.other.order.sql
--                                        ^ punctuation.terminator.statement.sql

-- <like predicate> ::= <expression> NOT LIKE <pattern>
SELECT a FROM t WHERE a NOT LIKE 'x%';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                   ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^ keyword.operator.logical.sql
--                          ^^^^ keyword.operator.comparison.sql
--                               ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^ meta.string.like.sql string.quoted.single.sql
--                                 ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                  ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^ punctuation.terminator.statement.sql

-- <in predicate> ::= <expression> [ NOT ] IN ( <in value list> | <table subquery> )
SELECT * FROM t WHERE a IN (1, 2) AND b NOT IN (SELECT b FROM u);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                              ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                             ^ meta.statement.select.sql
--                                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^ meta.column-name.sql
--                                      ^^^ keyword.operator.logical.sql
--                                          ^^ keyword.operator.comparison.sql
--                                             ^ punctuation.section.group.begin.sql
--                                              ^^^^^^ keyword.other.verb.dml.sql
--                                                     ^ meta.column-name.sql
--                                                       ^^^^ keyword.other.dml.sql
--                                                            ^ meta.table-name.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                              ^ punctuation.terminator.statement.sql

-- <between predicate>, <null predicate> ::= <expression> IS NOT NULL
SELECT * FROM t WHERE a BETWEEN 1 AND 2 OR b IS NOT NULL;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                      ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^ keyword.operator.comparison.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^^ keyword.operator.logical.sql
--                                         ^ meta.column-name.sql
--                                           ^^ keyword.operator.comparison.sql
--                                              ^^^ keyword.operator.logical.sql
--                                                  ^^^^ constant.language.null.sql
--                                                      ^ punctuation.terminator.statement.sql

-- <exists predicate> ::= EXISTS <table subquery>
SELECT a FROM t1 WHERE EXISTS (SELECT 1 FROM t2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                             ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                             ^ meta.statement.select.sql
--                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^^ keyword.other.dml.sql
--                     ^^^^^^ keyword.operator.logical.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^^^^^ keyword.other.verb.dml.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^^ meta.table-name.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- <null-safe equal operator>, <integer division operator>, <modulo operator>,
--   <logical not operator>, <assignment operator>
SELECT a <=> b, a DIV 2, a MOD 2, !a, a := 1 FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^ keyword.operator.comparison.sql
--           ^ meta.column-name.sql
--            ^ punctuation.separator.sequence.sql
--              ^ meta.column-name.sql
--                ^^^ keyword.operator.arithmetic.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ meta.column-name.sql
--                         ^^^ keyword.operator.arithmetic.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ keyword.operator.logical.sql
--                                 ^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^ meta.column-name.sql
--                                      ^^ keyword.operator.assignment.sql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^^^^ keyword.other.dml.sql
--                                                ^ meta.table-name.sql
--                                                 ^ punctuation.terminator.statement.sql

-- <json column path> ::= <column name> { -> | ->> } <json path>
SELECT a->'$.b', a->>'$.c[0]' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                  ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^^ punctuation.accessor.arrow.mysql
--        ^ meta.string.mysql punctuation.definition.string.begin.mysql
--         ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--          ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--           ^ meta.string.mysql meta.json-accessor.mysql variable.other.member.mysql
--            ^ meta.string.mysql punctuation.definition.string.end.mysql
--             ^ punctuation.separator.sequence.sql
--               ^ meta.column-name.sql
--                ^^^ punctuation.accessor.arrow.mysql
--                   ^ meta.string.mysql punctuation.definition.string.begin.mysql
--                    ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                     ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                      ^ meta.string.mysql meta.json-accessor.mysql variable.other.member.mysql
--                       ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                        ^ meta.string.mysql meta.json-accessor.mysql variable.other.member.mysql
--                         ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                          ^ meta.string.mysql punctuation.definition.string.end.mysql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- <json column path> ::= <column name> { -> | ->> } <json path> (whitespace around the operator,
--   double-quoted key name)
SELECT j -> '$.a', j ->> '$."b c"' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
--       ^^ punctuation.accessor.arrow.mysql
--         ^ - meta.string - punctuation
--          ^ meta.string.mysql punctuation.definition.string.begin.mysql
--           ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--            ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--             ^ meta.string.mysql meta.json-accessor.mysql variable.other.member.mysql
--              ^ meta.string.mysql punctuation.definition.string.end.mysql - meta.json-accessor
--                   ^^^ punctuation.accessor.arrow.mysql
--                      ^ - meta.string - punctuation
--                       ^ meta.string.mysql punctuation.definition.string.begin.mysql
--                        ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                         ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                          ^^^^^ meta.string.mysql meta.json-accessor.mysql variable.other.member.mysql
--                               ^ meta.string.mysql punctuation.definition.string.end.mysql - meta.json-accessor
--                                 ^^^^ keyword.other.dml.sql

-- <system variable> ::= @@ { GLOBAL | SESSION | PERSIST | PERSIST_ONLY } . <variable name>
SELECT @@SESSION.sql_mode, @@GLOBAL.max_connections, @@PERSIST.x, @@PERSIST_ONLY.y;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ variable.language.sql punctuation.definition.variable.sql
--       ^^^^^^^ variable.language.sql
--              ^ variable.other.member.sql punctuation.accessor.dot.sql
--               ^^^^^^^^ variable.other.member.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^ variable.language.sql punctuation.definition.variable.sql
--                           ^^^^^^ variable.language.sql
--                                 ^ variable.other.member.sql punctuation.accessor.dot.sql
--                                  ^^^^^^^^^^^^^^^ variable.other.member.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^^ variable.language.sql punctuation.definition.variable.sql
--                                                     ^^^^^^^ variable.language.sql
--                                                            ^ variable.other.member.sql punctuation.accessor.dot.sql
--                                                             ^ variable.other.member.sql
--                                                              ^ punctuation.separator.sequence.sql
--                                                                ^^ variable.language.sql punctuation.definition.variable.sql
--                                                                  ^^^^^^^^^^^^ variable.language.sql
--                                                                              ^ variable.other.member.sql punctuation.accessor.dot.sql
--                                                                               ^ variable.other.member.sql
--                                                                                ^ punctuation.terminator.statement.sql

-- <collate clause> ::= <expression> COLLATE <collation name>
SELECT a COLLATE utf8mb4_bin FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                 ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^^^^ keyword.other.sql
--               ^^^^^^^^^^^ support.constant.sql
--                           ^^^^ keyword.other.dml.sql
--                                ^ meta.table-name.sql
--                                 ^ punctuation.terminator.statement.sql

-- CAST ( <expression> AS <data type> ), CONVERT ( <expression> , <data type> ),
--   CONVERT ( <expression> USING <character set name> )
SELECT CAST(a AS CHAR), CONVERT(a, SIGNED), CONVERT(a USING utf8mb4) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                         ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.column-name.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^ storage.type.sql
--                   ^ punctuation.section.arguments.end.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^^^^ support.function.string.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^ meta.column-name.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^^^^^^ storage.modifier.sql
--                                       ^ punctuation.section.group.end.sql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^^^^^^^ support.function.string.sql
--                                                 ^ punctuation.section.group.begin.sql
--                                                  ^ meta.column-name.sql
--                                                    ^^^^^ keyword.other.dml.sql
--                                                          ^^^^^^^ meta.column-name.sql
--                                                                 ^ punctuation.section.group.end.sql
--                                                                   ^^^^ keyword.other.dml.sql
--                                                                        ^ meta.table-name.sql
--                                                                         ^ punctuation.terminator.statement.sql

-- <window function> ::= <function> ( ) OVER ( PARTITION BY ... ORDER BY ... )
SELECT ROW_NUMBER() OVER (PARTITION BY a ORDER BY b) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                         ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^ punctuation.section.arguments.end.sql
--                  ^^^^ keyword.other.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^^^^^^ keyword.other.sql
--                                  ^^ keyword.other.sql
--                                     ^ meta.column-name.sql
--                                       ^^^^^ keyword.other.sql
--                                             ^^ keyword.other.sql
--                                                ^ meta.column-name.sql
--                                                 ^ punctuation.section.group.end.sql
--                                                   ^^^^ keyword.other.dml.sql
--                                                        ^ meta.table-name.sql
--                                                         ^ punctuation.terminator.statement.sql

-- <window clause> ::= WINDOW <window name> AS ( <window specification> )
SELECT * FROM t WINDOW w AS (ORDER BY a);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                      ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.sql
--                     ^ entity.name.window.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^^^^ keyword.other.sql
--                                 ^^ keyword.other.sql
--                                    ^ meta.column-name.sql
--                                     ^ punctuation.section.group.end.sql
--                                      ^ punctuation.terminator.statement.sql

-- <query expression> ::= <query term> UNION <query term>
SELECT a FROM t1 UNION SELECT a FROM t2;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                     ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^^ keyword.other.dml.sql
--                     ^^^^^^ keyword.other.verb.dml.sql
--                            ^ meta.column-name.sql
--                              ^^^^ keyword.other.dml.sql
--                                   ^^ meta.table-name.sql
--                                     ^ punctuation.terminator.statement.sql

-- <query term> UNION DISTINCT <query term> EXCEPT <query term> INTERSECT <query term>
SELECT a FROM t1 UNION DISTINCT SELECT a FROM t2 EXCEPT SELECT a FROM t3 INTERSECT SELECT a FROM t4;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^^ keyword.other.dml.sql
--                     ^^^^^^^^ keyword.other.dml.sql
--                              ^^^^^^ keyword.other.verb.dml.sql
--                                     ^ meta.column-name.sql
--                                       ^^^^ keyword.other.dml.sql
--                                            ^^ meta.table-name.sql
--                                               ^^^^^^ keyword.other.dml.sql
--                                                      ^^^^^^ keyword.other.verb.dml.sql
--                                                             ^ meta.column-name.sql
--                                                               ^^^^ keyword.other.dml.sql
--                                                                    ^^ meta.table-name.sql
--                                                                       ^^^^^^^^^ keyword.other.dml.sql
--                                                                                 ^^^^^^ keyword.other.verb.dml.sql
--                                                                                        ^ meta.column-name.sql
--                                                                                          ^^^^ keyword.other.dml.sql
--                                                                                               ^^ meta.table-name.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- WITH <with list element> <query expression>
WITH cte AS (SELECT 1) SELECT * FROM cte;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
-- ^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--           ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                   ^^ meta.statement.select.sql meta.clause.with.sql
--                     ^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                      ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^ meta.cte-table-name.sql
--       ^^ keyword.operator.assignment.as.sql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^ keyword.other.verb.dml.sql
--                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^ keyword.other.verb.dml.sql
--                            ^ constant.other.wildcard.asterisk.sql
--                              ^^^^ keyword.other.dml.sql
--                                   ^^^ meta.table-name.sql
--                                      ^ punctuation.terminator.statement.sql

-- WITH RECURSIVE <query name> ( <column name> ) AS ( <query expression> ) <query expression>
WITH RECURSIVE cte (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM cte WHERE n < 5) SELECT * FROM cte;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                                                                             ^^ meta.statement.select.sql meta.clause.with.sql
--                                                                               ^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^^^^^^^^^ storage.modifier.sql
--             ^^^ meta.cte-table-name.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ meta.column-name.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^ keyword.operator.assignment.as.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^^^^^ keyword.other.dml.sql
--                                        ^^^ keyword.other.dml.sql
--                                            ^^^^^^ keyword.other.verb.dml.sql
--                                                   ^ meta.column-name.sql
--                                                     ^ keyword.operator.arithmetic.sql
--                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^^^^ keyword.other.dml.sql
--                                                              ^^^ meta.table-name.sql
--                                                                  ^^^^^ keyword.other.dml.sql
--                                                                        ^ meta.column-name.sql
--                                                                          ^ keyword.operator.comparison.sql
--                                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                             ^ punctuation.section.group.end.sql
--                                                                               ^^^^^^ keyword.other.verb.dml.sql
--                                                                                      ^ constant.other.wildcard.asterisk.sql
--                                                                                        ^^^^ keyword.other.dml.sql
--                                                                                             ^^^ meta.table-name.sql
--                                                                                                ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> INTO OUTFILE <file name>
SELECT a FROM t INTO OUTFILE '/tmp/a.txt';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^^^^^^^ keyword.other.dml.sql
--                           ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                             ^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                                ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                                 ^^^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                                      ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.terminator.statement.sql

-- SELECT <select list> INTO DUMPFILE <file name> FROM <table name>
SELECT a INTO DUMPFILE '/tmp/a.bin' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                        ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^ keyword.other.dml.sql
--                     ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                       ^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                          ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                           ^^^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                                ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^^^^ keyword.other.dml.sql
--                                       ^ meta.table-name.sql
--                                        ^ punctuation.terminator.statement.sql

-- SELECT ... INTO OUTFILE <file name> CHARACTER SET <character set name> <export options>
SELECT a FROM t INTO OUTFILE '/x' CHARACTER SET utf8mb4 FIELDS TERMINATED BY ',';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                              ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^^^^^^^ keyword.other.dml.sql
--                           ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                             ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                              ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^^^^^^^ storage.modifier.mysql
--                                          ^^^ storage.modifier.mysql
--                                              ^^^^^^^ constant.language.mysql
--                                                      ^^^^^^ storage.modifier.mysql
--                                                             ^^^^^^^^^^ keyword.other.dml.mysql
--                                                                        ^^ keyword.other.dml.mysql
--                                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                            ^ meta.string.sql string.quoted.single.sql
--                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                              ^ punctuation.terminator.statement.sql

-- SELECT ... INTO OUTFILE <file name> <export options> (split over lines)
SELECT a FROM t INTO
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
  OUTFILE '/x'
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^ meta.statement.select.sql
-- ^^^^^^ keyword.other.dml.sql
--        ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--         ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--          ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--           ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
  CHARACTER
-- <- meta.statement.select.sql
-- ^^^^^^^^ meta.statement.select.sql
-- ^^^^^^^^ storage.modifier.mysql
  SET utf8mb4
-- <- meta.statement.select.sql
-- ^^^^^^^^^^ meta.statement.select.sql
-- ^^ storage.modifier.mysql
--    ^^^^^^^ constant.language.mysql
  LINES
-- <- meta.statement.select.sql
-- ^^^^ meta.statement.select.sql
-- ^^^^ storage.modifier.mysql
  TERMINATED
-- <- meta.statement.select.sql
-- ^^^^^^^^^ meta.statement.select.sql
-- ^^^^^^^^^ keyword.other.dml.mysql
  BY '\n';
-- <- meta.statement.select.sql
-- ^^^^^^ meta.statement.select.sql
--       ^ - meta.statement
-- ^ keyword.other.dml.mysql
--   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--    ^^ meta.string.sql string.quoted.single.sql constant.character.escape.sql
--      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--       ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> STRAIGHT_JOIN <table name> ON <search condition>
SELECT * FROM t1 STRAIGHT_JOIN t2 ON t1.id = t2.id;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^ meta.table-name.sql
--               ^^^^^^^^^^^^^ keyword.other.dml.sql
--                             ^^ meta.table-name.sql
--                                ^^ keyword.control.conditional.sql
--                                   ^^ meta.column-name.sql
--                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                      ^^ meta.column-name.sql
--                                         ^ keyword.operator.comparison.sql
--                                           ^^ meta.column-name.sql
--                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                              ^^ meta.column-name.sql
--                                                ^ punctuation.terminator.statement.sql

-- SELECT * FROM JSON_TABLE ( <expression> , <json path> COLUMNS ( <column name> FOR ORDINALITY ,
--   NESTED PATH <json path> COLUMNS ( <json table column> ) ) ) AS <alias>
SELECT * FROM JSON_TABLE(j, '$[*]' COLUMNS (rn FOR ORDINALITY, NESTED PATH '$.b[*]' COLUMNS (b INT PATH '$'))) AS jt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                  ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ support.function.mysql
--                      ^ punctuation.section.arguments.begin.sql
--                       ^ meta.column-name.sql
--                        ^ punctuation.separator.arguments.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^^^^^^^ keyword.context.block.mysql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                             ^^^ keyword.other.mysql
--                                                 ^^^^^^^^^^ storage.modifier.sql
--                                                           ^ punctuation.separator.sequence.sql
--                                                             ^^^^^^ keyword.context.resource.mysql
--                                                                    ^^^^ keyword.context.resource.mysql
--                                                                         ^ meta.string.mysql punctuation.definition.string.begin.mysql
--                                                                          ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                                           ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                                            ^ meta.string.mysql meta.json-accessor.mysql variable.other.member.mysql
--                                                                             ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                                              ^ meta.string.mysql meta.json-accessor.mysql
--                                                                               ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                                                ^ meta.string.mysql punctuation.definition.string.end.mysql
--                                                                                  ^^^^^^^ keyword.context.block.mysql
--                                                                                          ^ punctuation.section.group.begin.sql
--                                                                                           ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                             ^^^ storage.type.sql
--                                                                                                 ^^^^ keyword.context.resource.mysql
--                                                                                                      ^ meta.string.mysql punctuation.definition.string.begin.mysql
--                                                                                                       ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                                                                        ^ meta.string.mysql punctuation.definition.string.end.mysql
--                                                                                                         ^ punctuation.section.group.end.sql
--                                                                                                          ^ punctuation.section.group.end.sql
--                                                                                                           ^ punctuation.section.arguments.end.sql
--                                                                                                             ^^ keyword.operator.assignment.as.sql
--                                                                                                                ^^ meta.alias.column.sql
--                                                                                                                  ^ punctuation.terminator.statement.sql

-- SELECT * FROM JSON_TABLE ( <expression> , <json path> COLUMNS (
--   NESTED <json path> COLUMNS ( <json table column> ) ) ) AS <alias>
SELECT * FROM JSON_TABLE(j, '$[*]' COLUMNS (NESTED '$.b[*]' COLUMNS (b INT PATH '$'))) AS jt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                          ^ - meta.statement
--                                          ^^^^^^ keyword.context.resource.mysql
--                                                 ^ meta.string.mysql punctuation.definition.string.begin.mysql
--                                                  ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                   ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                    ^ meta.string.mysql meta.json-accessor.mysql variable.other.member.mysql
--                                                     ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                       ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                        ^ meta.string.mysql punctuation.definition.string.end.mysql
--                                                          ^^^^^^^ keyword.context.block.mysql

-- SELECT * FROM <table name> WHERE MATCH ( <column name> ) AGAINST ( <string literal>
--   IN NATURAL LANGUAGE MODE WITH QUERY EXPANSION ) (split over lines)
SELECT * FROM t WHERE MATCH (a) AGAINST ('x' IN NATURAL
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^ support.function.sql
--                          ^ punctuation.section.arguments.begin.sql
--                           ^ meta.column-name.sql
--                            ^ punctuation.section.arguments.end.sql
--                              ^^^^^^^ support.function.sql
--                                      ^ punctuation.section.arguments.begin.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^^ keyword.other.mysql
--                                              ^^^^^^^ storage.modifier.mysql
LANGUAGE MODE WITH QUERY
-- <- meta.statement.select.sql storage.modifier.mysql - meta.clause.with
-- ^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--            ^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
-- ^^^^^ storage.modifier.mysql
--       ^^^^ storage.modifier.mysql
--            ^^^^ keyword.other.mysql
--                 ^^^^^ storage.modifier.mysql
EXPANSION);
-- <- meta.statement.select.sql meta.clause.with.sql storage.modifier.mysql
-- ^^^^^^ meta.statement.select.sql meta.clause.with.sql
--       ^ meta.statement.select.sql - meta.clause.with
--        ^ - meta.statement
-- ^^^^^^ storage.modifier.mysql
--       ^ punctuation.section.arguments.end.sql
--        ^ punctuation.terminator.statement.sql

-- SELECT * FROM JSON_TABLE ( <expression> , <json path> COLUMNS ( NESTED PATH <json path>
--   COLUMNS ( <json table column> ) ) ) AS <alias> (split over lines)
SELECT * FROM JSON_TABLE(j, '$[*]' COLUMNS (NESTED PATH '$.c' COLUMNS
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ support.function.mysql
--                      ^ punctuation.section.arguments.begin.sql
--                       ^ meta.column-name.sql
--                        ^ punctuation.separator.arguments.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^^^^^^^ keyword.context.block.mysql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^^^^^^ keyword.context.resource.mysql
--                                                 ^^^^ keyword.context.resource.mysql
--                                                      ^ meta.string.mysql punctuation.definition.string.begin.mysql
--                                                       ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                        ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                                                         ^ meta.string.mysql meta.json-accessor.mysql variable.other.member.mysql
--                                                          ^ meta.string.mysql punctuation.definition.string.end.mysql
--                                                            ^^^^^^^ keyword.context.block.mysql
    (c INT PATH '$'))) AS jt;
-- <- meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^ - meta.statement
--  ^^^^^^^^^^^^^^^^ meta.group.table-columns.sql meta.group.table-columns.sql
--  ^ punctuation.section.group.begin.sql
--   ^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^ storage.type.sql
--         ^^^^ keyword.context.resource.mysql
--              ^ meta.string.mysql punctuation.definition.string.begin.mysql
--               ^ meta.string.mysql meta.json-accessor.mysql punctuation.accessor.mysql
--                ^ meta.string.mysql punctuation.definition.string.end.mysql
--                 ^ punctuation.section.group.end.sql
--                  ^ punctuation.section.group.end.sql
--                   ^ punctuation.section.arguments.end.sql
--                     ^^ keyword.operator.assignment.as.sql
--                        ^^ meta.alias.column.sql
--                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SET statements
-- ----------------------------------------------------------------------------

-- <set type> ::= SET ( <string literal> [ , ... ] )
    SET SET('foo', 'bar')
--  ^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^ keyword.other.verb.session.sql
--      ^^^ storage.type.sql
--         ^^^^^^^^^^^^^^ meta.group.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^ meta.string.sql string.quoted.single.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^^^^ meta.string.sql string.quoted.single.sql
--                      ^ punctuation.section.group.end.sql

-- <data type> ::= UUID, <function> ::= UUID ( )
    UUID UUID()
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ storage.type.sql
--       ^^^^ meta.function-call.sql support.function.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ punctuation.section.arguments.end.sql

-- <data type> ::= YEAR, <function> ::= YEAR ( )
    YEAR YEAR()
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ storage.type.sql
--       ^^^^ meta.function-call.sql support.function.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ punctuation.section.arguments.end.sql

-- <numeric type modifier> ::= SIGNED | UNSIGNED | ZEROFILL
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

-- <unit> ::= DAY_HOUR | DAY_MICROSECOND | DAY_MINUTE | DAY_SECOND
    DAY_HOUR DAY_MICROSECOND DAY_MINUTE DAY_SECOND
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^ keyword.other.unit.sql
--           ^^^^^^^^^^^^^^^ keyword.other.unit.sql
--                           ^^^^^^^^^^ keyword.other.unit.sql
--                                      ^^^^^^^^^^ keyword.other.unit.sql

-- <unit> ::= HOUR_MICROSECOND | HOUR_MINUTE | HOUR_SECOND
    HOUR_MICROSECOND HOUR_MINUTE HOUR_SECOND
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^ keyword.other.unit.sql
--                   ^^^^^^^^^^^ keyword.other.unit.sql
--                               ^^^^^^^^^^^ keyword.other.unit.sql

-- <unit> ::= MINUTE_MICROSECOND | MINUTE_SECOND
    MINUTE_MICROSECOND MINUTE_SECOND
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^^^ keyword.other.unit.sql
--                     ^^^^^^^^^^^^^ keyword.other.unit.sql

-- <unit> ::= SECOND_MICROSECOND
    SECOND_MICROSECOND
-- <- meta.statement.set.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^^^ keyword.other.unit.sql

-- SET (incomplete)
SET
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^ meta.statement.set.sql - keyword

-- <set password statement> ::= SET PASSWORD = (incomplete)
SET PASSWORD =
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^ meta.statement.set.sql
-- ^ - keyword
--  ^^^^^^^^ keyword.other.dml.sql
--          ^ - keyword
--           ^ keyword.operator.assignment.sql

-- <set password statement> ::= SET PASSWORD FOR <account name> = (incomplete)
SET PASSWORD FOR user1@localhost =
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
-- ^ - keyword
--  ^^^^^^^^ keyword.other.dml.sql
--          ^ - keyword
--           ^^^ keyword.other.dml.sql
--               ^^^^^^^^^^^^^^^ meta.role-name.sql
--                    ^ punctuation.accessor.at.sql
--                               ^ keyword.operator.assignment.sql

-- <set password statement> ::= SET PASSWORD = PASSWORD ( <string literal> )
SET PASSWORD = PASSWORD('some password')
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^ keyword.other.dml.sql
--           ^ keyword.operator.assignment.sql
--             ^^^^^^^^ meta.function-call - meta.group
--             ^^^^^^^^ support.function.sql
--                     ^^^^^^^^^^^^^^^^^ meta.function-call.sql meta.group.sql
--                     ^ punctuation.section.arguments.begin.sql
--                      ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                     ^ punctuation.section.arguments.end.sql

-- <set password statement> ::= SET PASSWORD = OLD_PASSWORD ( <string literal> )
SET PASSWORD = OLD_PASSWORD('some password');
-- <- meta.statement.set.sql keyword.other.verb.session.sql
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

-- <set password statement> ::= SET PASSWORD FOR <account name> = <string literal>
SET PASSWORD for `user@`@'%' = 'encrypted password';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                                 ^ - meta.statement
--  ^^^^^^^^ keyword.other.dml.sql
--           ^^^ keyword.other.dml.sql
--               ^^^^^^^^^^^ meta.role-name.sql
--               ^ punctuation.definition.identifier.begin.sql
--                     ^ punctuation.definition.identifier.end.sql
--                      ^ punctuation.accessor.at.sql
--                       ^ punctuation.definition.identifier.begin.sql
--                        ^ constant.other.wildcard.percent.sql
--                         ^ punctuation.definition.identifier.end.sql
--                           ^ keyword.operator.assignment.sql
--                             ^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ punctuation.terminator.statement.sql

-- <set role statement> ::= SET ROLE NONE
SET ROLE NONE
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^ constant.language.null.sql

-- <set role statement> ::= SET ROLE <role name>
SET ROLE role
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^ meta.statement.set.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^ meta.role-name.sql

-- <set default role statement> ::= SET DEFAULT ROLE NONE
SET DEFAULT ROLE NONE
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ constant.language.null.sql

-- <set default role statement> ::= SET DEFAULT ROLE <role name>
SET DEFAULT ROLE role
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ meta.role-name.sql

-- <set default role statement> ::= SET DEFAULT ROLE NONE FOR <account name>
SET DEFAULT ROLE NONE FOR user@host
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ constant.language.null.sql
--                    ^^^ keyword.other.dml.sql
--                        ^^^^^^^^^ meta.role-name.sql
--                            ^ punctuation.accessor.at.sql

-- <set default role statement> ::= SET DEFAULT ROLE <role name> FOR <account name>
SET DEFAULT ROLE role FOR user@host
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ meta.role-name.sql
--                    ^^^ keyword.other.dml.sql
--                        ^^^^^^^^^ meta.role-name.sql
--                            ^ punctuation.accessor.at.sql

-- SET SESSION <system variable name> = <expression>
SET SESSION sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                  ^ - meta.statement
--  ^^^^^^^ storage.modifier.mysql
--          ^^^^^^^^ variable.other.member.sql
--                   ^ keyword.operator.assignment.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql
-- SET LOCAL <system variable name> = <expression>
SET LOCAL sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                ^ - meta.statement
--  ^^^^^ storage.modifier.mysql
--        ^^^^^^^^ variable.other.member.sql
--                 ^ keyword.operator.assignment.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.terminator.statement.sql
-- SET @@SESSION. <system variable name> = <expression>
SET @@SESSION.sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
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
-- SET @@LOCAL. <system variable name> = <expression>
SET @@LOCAL.sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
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
-- SET @@ <system variable name> = <expression>
SET @@sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                            ^ - meta.statement
--  ^^ variable.language.sql punctuation.definition.variable.sql
--    ^^^^^^^^ variable.language.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.terminator.statement.sql
-- SET <system variable name> = <expression>
SET sql_mode = 'TRADITIONAL';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                          ^ - meta.statement
--  ^^^^^^^^ variable.other.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.terminator.statement.sql

-- SET PERSIST <system variable name> = <expression>
SET PERSIST max_connections = 1000;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                ^ - meta.statement
--  ^^^^^^^ storage.modifier.mysql
--          ^^^^^^^^^^^^^^^ variable.other.member.sql
--                          ^ keyword.operator.assignment.sql
--                            ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.terminator.statement.sql
-- SET @@PERSIST. <system variable name> = <expression>
SET @@PERSIST.max_connections = 1000;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                  ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^^^ variable.language.mysql
--           ^ punctuation.accessor.dot.mysql
--            ^^^^^^^^^^^^^^^ variable.other.member.sql
--                            ^ keyword.operator.assignment.sql
--                              ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ punctuation.terminator.statement.sql

-- SET PERSIST_ONLY <system variable name> = <expression>
SET PERSIST_ONLY back_log = 100;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                             ^ - meta.statement
--  ^^^^^^^^^^^^ storage.modifier.mysql
--               ^^^^^^^^ variable.other.member.sql
--                        ^ keyword.operator.assignment.sql
--                          ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.terminator.statement.sql
-- SET @@PERSIST_ONLY. <system variable name> = <expression>
SET @@PERSIST_ONLY.back_log = 100;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                               ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^^^^^^^^ variable.language.mysql
--                ^ punctuation.accessor.dot.mysql
--                 ^^^^^^^^ variable.other.member.sql
--                          ^ keyword.operator.assignment.sql
--                            ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.terminator.statement.sql

-- SET @@SESSION. <system variable name> = DEFAULT
SET @@SESSION.max_join_size = DEFAULT;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                   ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^^^ variable.language.mysql
--           ^ punctuation.accessor.dot.mysql
--            ^^^^^^^^^^^^^ variable.other.member.sql
--                          ^ keyword.operator.assignment.sql
--                            ^^^^^^^ constant.language.default.sql
--                                   ^ punctuation.terminator.statement.sql
-- SET @@SESSION. <system variable name> = @@GLOBAL. <system variable name>
SET @@SESSION.max_join_size = @@GLOBAL.max_join_size;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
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

-- SET <system variable name> = <expression>
SET AUTOCOMMIT=0;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^ meta.statement.set.sql
--              ^ - meta.statement
--  ^^^^^^^^^^ variable.other.sql
--            ^ keyword.operator.assignment.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.terminator.statement.sql
-- SET <system variable name> = <expression>
SET foreign_key_checks = 0;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                        ^ - meta.statement
--  ^^^^^^^^^^^^^^^^^^ variable.other.sql
--                     ^ keyword.operator.assignment.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.terminator.statement.sql

-- SET <user variable> = JSON_ARRAY ( <expression> , ... )
SET @ids = JSON_ARRAY(
-- <- meta.statement.set.sql keyword.other.verb.session.sql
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

-- SET PASSWORD = <string literal>
SET PASSWORD = 'new';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                  ^ - meta.statement
--  ^^^^^^^^ keyword.other.dml.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^ meta.string.sql string.quoted.single.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                  ^ punctuation.terminator.statement.sql

-- SET <user variable> = <expression> , <user variable> := <expression>
SET @a = 1, @b := 2;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                 ^ - meta.statement
--  ^ variable.other.sql punctuation.definition.variable.sql
--   ^ variable.other.sql
--     ^ keyword.operator.assignment.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--        ^ punctuation.separator.sequence.sql
--          ^ variable.other.sql punctuation.definition.variable.sql
--           ^ variable.other.sql
--             ^^ keyword.operator.assignment.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.terminator.statement.sql

-- SET @@GLOBAL. <system variable name> = DEFAULT
SET @@GLOBAL.max_connections = DEFAULT;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                    ^ - meta.statement
--  ^^ variable.language.mysql punctuation.definition.variable.mysql
--    ^^^^^^ variable.language.mysql
--          ^ punctuation.accessor.dot.mysql
--           ^^^^^^^^^^^^^^^ variable.other.member.sql
--                           ^ keyword.operator.assignment.sql
--                             ^^^^^^^ constant.language.default.sql
--                                    ^ punctuation.terminator.statement.sql

-- SET TRANSACTION ISOLATION LEVEL READ COMMITTED
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                            ^ - meta.statement
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
--                        ^^^^^ keyword.other.luw.sql
--                              ^^^^ constant.language.transaction.sql
--                                   ^^^^^^^^^ constant.language.transaction.sql
--                                            ^ punctuation.terminator.statement.sql

-- SET GLOBAL <variable> = <expression> , PERSIST <variable> = <expression> , @@SESSION. <variable> = <expression>
SET GLOBAL a = 1, PERSIST b = 2, @@SESSION.c = 3;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                              ^ - meta.statement
--  ^^^^^^ storage.modifier.mysql
--         ^ variable.other.member.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^^^ storage.modifier.mysql
--                        ^ variable.other.sql
--                          ^ keyword.operator.assignment.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^ variable.language.sql punctuation.definition.variable.sql
--                                 ^^^^^^^ variable.language.sql
--                                        ^ variable.other.member.sql punctuation.accessor.dot.sql
--                                         ^ variable.other.member.sql
--                                           ^ keyword.operator.assignment.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.terminator.statement.sql

-- SET PASSWORD FOR <account name> TO RANDOM REPLACE <string literal> RETAIN CURRENT PASSWORD
SET PASSWORD FOR u TO RANDOM REPLACE 'old' RETAIN CURRENT PASSWORD;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                                                ^ - meta.statement
--  ^^^^^^^^ keyword.other.dml.sql
--           ^^^ keyword.other.dml.sql
--               ^ meta.role-name.sql
--                 ^^ keyword.other.dml.sql
--                    ^^^^^^ storage.modifier.mysql
--                           ^^^^^^^ keyword.other.dml.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                    ^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^^^^ keyword.other.dml.sql
--                                                ^^^^^^^ storage.modifier.mysql
--                                                        ^^^^^^^^ storage.modifier.mysql
--                                                                ^ punctuation.terminator.statement.sql

-- SET ROLE ALL EXCEPT <role name> , <role name>
SET ROLE ALL EXCEPT r1, r2;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                        ^ - meta.statement
--  ^^^^ keyword.other.dml.sql
--       ^^^ constant.language.sql
--           ^^^^^^ keyword.other.dml.sql
--                  ^^ meta.role-name.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^ meta.role-name.sql
--                        ^ punctuation.terminator.statement.sql

-- SET ROLE DEFAULT
SET ROLE DEFAULT;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^ meta.statement.set.sql
--              ^ - meta.statement
--  ^^^^ keyword.other.dml.sql
--       ^^^^^^^ constant.language.default.sql
--              ^ punctuation.terminator.statement.sql

-- SET ROLE <role name> , <role name>
SET ROLE r1, r2;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^ meta.statement.set.sql
--             ^ - meta.statement
--  ^^^^ keyword.other.dml.sql
--       ^^ meta.role-name.sql
--         ^ punctuation.separator.sequence.sql
--           ^^ meta.role-name.sql
--             ^ punctuation.terminator.statement.sql

-- SET DEFAULT ROLE ALL TO <account name> , <account name>
SET DEFAULT ROLE ALL TO u1, u2;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                            ^ - meta.statement
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^ constant.language.sql
--                   ^^ keyword.other.dml.sql
--                      ^^ meta.role-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^ meta.role-name.sql
--                            ^ punctuation.terminator.statement.sql

-- SET DEFAULT ROLE <role name> , <role name> TO <account name>
SET DEFAULT ROLE r1, r2 TO u;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                          ^ - meta.statement
--  ^^^^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--               ^^ meta.role-name.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^ meta.role-name.sql
--                      ^^ keyword.other.dml.sql
--                         ^ meta.role-name.sql
--                          ^ punctuation.terminator.statement.sql

-- SET GLOBAL TRANSACTION READ ONLY
SET GLOBAL TRANSACTION READ ONLY;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                              ^ - meta.statement
--  ^^^^^^ storage.modifier.mysql
--         ^^^^^^^^^^^ keyword.other.luw.sql
--                     ^^^^ constant.language.transaction.sql
--                          ^^^^ constant.language.transaction.sql
--                              ^ punctuation.terminator.statement.sql

-- SET DEFAULT ROLE <role name> TO <account name> (split over lines)
SET
-- <- meta.statement.set.sql keyword.other.verb.session.sql
  DEFAULT
-- <- meta.statement.set.sql
-- ^^^^^^ meta.statement.set.sql
-- ^^^^^^ keyword.other.dml.sql
  ROLE r1
-- <- meta.statement.set.sql
-- ^^^^^^ meta.statement.set.sql
-- ^^^ keyword.other.dml.sql
--     ^^ meta.role-name.sql
  TO u;
-- <- meta.statement.set.sql
-- ^^^ meta.statement.set.sql
--    ^ - meta.statement
-- ^ keyword.other.dml.sql
--   ^ meta.role-name.sql
--    ^ punctuation.terminator.statement.sql

-- SET NAMES <character set name> COLLATE <collation name>
SET NAMES utf8mb4 COLLATE utf8mb4_bin;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                   ^ - meta.statement
--  ^^^^^ keyword.other.sql
--        ^^^^^^^ string.unquoted.mysql
--                ^^^^^^^ keyword.other.sql
--                        ^^^^^^^^^^^ string.unquoted.mysql
--                                   ^ punctuation.terminator.statement.sql

-- SET CHARACTER SET DEFAULT
SET CHARACTER SET DEFAULT;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--  ^^^^^^^^^ keyword.other.sql
--            ^^^ keyword.other.sql
--                ^^^^^^^ constant.language.default.sql
--                       ^ punctuation.terminator.statement.sql

-- SET <user variable> = <column name>
SET @a = names;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^ meta.statement.set.sql
--            ^ - meta.statement
--  ^ variable.other.sql punctuation.definition.variable.sql
--   ^ variable.other.sql
--     ^ keyword.operator.assignment.sql
--       ^^^^^ meta.column-name.sql
--            ^ punctuation.terminator.statement.sql

-- SET NAMES <string literal> COLLATE <string literal>
SET NAMES 'utf8mb4' COLLATE 'utf8mb4_bin';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                       ^ - meta.statement
--  ^^^^^ keyword.other.sql
--        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--         ^^^^^^^ meta.string.sql string.quoted.single.sql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                  ^^^^^^^ keyword.other.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.terminator.statement.sql

-- SET PASSWORD = <string literal> REPLACE <string literal> RETAIN CURRENT PASSWORD
SET PASSWORD = 'new' REPLACE 'old' RETAIN CURRENT PASSWORD;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                                        ^ - meta.statement
--  ^^^^^^^^ keyword.other.dml.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^ meta.string.sql string.quoted.single.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^^^^^^ keyword.other.dml.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^^^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^^^^^^ keyword.other.dml.sql
--                                        ^^^^^^^ storage.modifier.mysql
--                                                ^^^^^^^^ storage.modifier.mysql
--                                                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SHOW statements
-- ----------------------------------------------------------------------------

-- <show create event statement> ::= SHOW CREATE EVENT <database name> . <event name>
SHOW CREATE EVENT db_name.event_name
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^^^^^^^^^ meta.event-name.sql

-- <show create user statement> ::= SHOW CREATE USER <account name>
SHOW CREATE USER user_name
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^ keyword.other.ddl.sql
--               ^^^^^^^^^ meta.role-name.sql

-- <show grants statement> ::= SHOW GRANTS
SHOW GRANTS
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.verb.session.sql
--  ^ - keyword
--   ^^^^^^ keyword.other.dml.sql
--         ^ - keyword

-- <show grants statement> ::= SHOW GRANTS FOR <account name>
SHOW GRANTS FOR user@host
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.verb.session.sql
--  ^ - keyword
--   ^^^^^^ keyword.other.dml.sql
--         ^ - keyword
--          ^^^ keyword.other.dml.sql
--              ^^^^^^^^^ meta.role-name.sql
--                  ^ punctuation.accessor.at.sql

-- <show grants statement> ::= SHOW GRANTS FOR <role name>
SHOW GRANTS FOR role
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.show.sql
-- ^ keyword.other.verb.session.sql
--  ^ - keyword
--   ^^^^^^ keyword.other.dml.sql
--         ^ - keyword
--          ^^^ keyword.other.dml.sql
--              ^^^^ meta.role-name.sql

-- <show grants statement> ::= SHOW GRANTS FOR CURRENT_USER
SHOW GRANTS FOR CURRENT_USER;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                          ^ - meta.statement
--   ^^^^^^ keyword.other.dml.sql
--          ^^^ keyword.other.dml.sql
--              ^^^^^^^^^^^^ meta.function-call.sql support.function.user.sql
--                          ^ punctuation.terminator.statement.sql

-- <show grants statement> ::= SHOW GRANTS FOR CURRENT_USER ( )
SHOW GRANTS FOR CURRENT_USER();
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
--   ^^^^^^ keyword.other.dml.sql
--          ^^^ keyword.other.dml.sql
--              ^^^^^^^^^^^^ meta.function-call.sql support.function.user.sql
--                          ^^ meta.function-call.sql meta.group.sql
--                          ^ punctuation.section.arguments.begin.sql
--                           ^ punctuation.section.arguments.end.sql
--                            ^ punctuation.terminator.statement.sql

-- <show columns statement> ::= SHOW EXTENDED COLUMNS FROM <database name> . <table name>
SHOW EXTENDED COLUMNS FROM mydb.mytable;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                     ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^ storage.modifier.mysql
--            ^^^^^^^ keyword.other.mysql
--                    ^^^^ keyword.other.mysql
--                         ^^^^ meta.table-name.sql
--                             ^ meta.table-name.sql punctuation.accessor.dot.sql
--                              ^^^^^^^ meta.table-name.sql
--                                     ^ punctuation.terminator.statement.sql

-- SHOW OPEN TABLES WHERE <expression>
show open tables where in_use>0;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                             ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^ constant.language.mysql
--        ^^^^^^ constant.language.mysql
--               ^^^^^ keyword.other.dml.sql
--                     ^^^^^^ meta.column-name.sql
--                           ^ keyword.operator.comparison.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.terminator.statement.sql
-- SHOW PROCESSLIST
show processlist;
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^ meta.statement.show.sql
--              ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^^^^ constant.language.mysql
--              ^ punctuation.terminator.statement.sql
-- SHOW ENGINE <engine name> STATUS
SHOW ENGINE INNODB STATUS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                       ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--          ^^^^^^ constant.language.mysql
--                 ^^^^^^ constant.language.mysql
--                       ^ punctuation.terminator.statement.sql

-- <show index statement> ::= SHOW INDEX FROM <table name>
SHOW INDEX FROM temporary_table;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                             ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^ keyword.other.dml.mysql
--         ^^^^ keyword.other.mysql
--              ^^^^^^^^^^^^^^^ meta.table-name.sql
--                             ^ punctuation.terminator.statement.sql
-- DROP INDEX <index name> ON <table name>
DROP INDEX `PRIMARY` ON temporary_table;
-- <- meta.statement.drop.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                                     ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.index.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^ meta.index-name.sql
--         ^ punctuation.definition.identifier.begin.sql
--                 ^ punctuation.definition.identifier.end.sql
--                   ^^ keyword.other.sql
--                      ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                     ^ punctuation.terminator.statement.sql
-- DROP INDEX <index name> ON <table name>
DROP INDEX `some_other_index` ON temporary_table;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.index
-- ^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                                              ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.index-name.sql punctuation.definition.identifier.begin.sql
--          ^^^^^^^^^^^^^^^^ meta.index-name.sql
--                          ^ meta.index-name.sql punctuation.definition.identifier.end.sql
--                            ^^ keyword.other.sql
--                               ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                              ^ punctuation.terminator.statement.sql

-- <show columns statement> ::= SHOW COLUMNS FROM <table name>
SHOW COLUMNS FROM target_table;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^ keyword.other.mysql
--           ^^^^ keyword.other.mysql
--                ^^^^^^^^^^^^ meta.table-name.sql
--                            ^ punctuation.terminator.statement.sql
-- INSERT INTO <table name> <query expression> ON DUPLICATE KEY UPDATE <assignment list>
INSERT INTO target_table
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^ meta.table-name.sql
SELECT * FROM temporary_table
-- <- meta.statement.insert.sql meta.statement.select.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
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

-- <show table status statement> ::= SHOW TABLE STATUS WHERE <expression>
show table status where Name = 'another_table';
-- <- meta.statement.show.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                            ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^ keyword.other.ddl.mysql
--         ^^^^^^ constant.language.mysql
--                ^^^^^ keyword.other.dml.sql
--                      ^^^^ meta.column-name.sql
--                           ^ keyword.operator.comparison.sql
--                             ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                             ^ punctuation.definition.string.begin.sql
--                                           ^ punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- SHOW CREATE LIBRARY <database name> . <library name>
SHOW CREATE LIBRARY jslib.lib1;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ meta.other-name.sql
--                       ^ meta.other-name.sql punctuation.accessor.dot.sql
--                        ^^^^ meta.other-name.sql
--                            ^ punctuation.terminator.statement.sql

-- <show create masking policy statement> ::= SHOW CREATE MASKING POLICY <policy name>
SHOW CREATE MASKING POLICY mask_pw;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^^^^^^^ meta.other-name.sql
--                                ^ punctuation.terminator.statement.sql

-- SHOW LIBRARY STATUS LIKE <string literal>
SHOW LIBRARY STATUS LIKE 'my%';
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^ constant.language.mysql
--           ^^^^^^ constant.language.mysql
--                  ^^^^ keyword.operator.comparison.sql
--                       ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^ meta.string.like.sql string.quoted.single.sql
--                          ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                           ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.terminator.statement.sql

-- SHOW BINARY LOG STATUS
SHOW BINARY LOG STATUS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                    ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--          ^^^ constant.language.mysql
--              ^^^^^^ constant.language.mysql
--                    ^ punctuation.terminator.statement.sql

-- SHOW REPLICA STATUS <channel option>
SHOW REPLICA STATUS FOR CHANNEL 'c';
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                 ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^ constant.language.mysql
--           ^^^^^^ constant.language.mysql
--                  ^^^ keyword.other.mysql
--                      ^^^^^^^ keyword.other.mysql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^ punctuation.terminator.statement.sql

-- SHOW FULL PROCESSLIST
SHOW FULL PROCESSLIST;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                   ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^ storage.modifier.mysql
--        ^^^^^^^^^^^ constant.language.mysql
--                   ^ punctuation.terminator.statement.sql

-- SHOW ENGINE <engine name> STATUS
SHOW ENGINE INNODB STATUS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                       ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--          ^^^^^^ constant.language.mysql
--                 ^^^^^^ constant.language.mysql
--                       ^ punctuation.terminator.statement.sql

-- SHOW BINARY LOGS
SHOW BINARY LOGS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^ meta.statement.show.sql
--              ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--          ^^^^ constant.language.mysql
--              ^ punctuation.terminator.statement.sql

-- SHOW BINLOG EVENTS
SHOW BINLOG EVENTS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^ meta.statement.show.sql
--                ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--          ^^^^^^ constant.language.mysql
--                ^ punctuation.terminator.statement.sql

-- SHOW RELAYLOG EVENTS
SHOW RELAYLOG EVENTS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                  ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^ constant.language.mysql
--            ^^^^^^ constant.language.mysql
--                  ^ punctuation.terminator.statement.sql

-- SHOW REPLICA STATUS
SHOW REPLICA STATUS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                 ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^ constant.language.mysql
--           ^^^^^^ constant.language.mysql
--                 ^ punctuation.terminator.statement.sql

-- SHOW REPLICAS
SHOW REPLICAS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^ meta.statement.show.sql
--           ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^ constant.language.mysql
--           ^ punctuation.terminator.statement.sql

-- SHOW FUNCTION STATUS
SHOW FUNCTION STATUS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                  ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^ constant.language.mysql
--            ^^^^^^ constant.language.mysql
--                  ^ punctuation.terminator.statement.sql

-- SHOW PROCEDURE STATUS WHERE <expression>
SHOW PROCEDURE STATUS WHERE Db = 'x';
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                  ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^^ constant.language.mysql
--             ^^^^^^ constant.language.mysql
--                    ^^^^^ keyword.other.dml.sql
--                          ^^ meta.column-name.sql
--                             ^ keyword.operator.comparison.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- SHOW STATUS
SHOW STATUS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^ meta.statement.show.sql
--         ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--         ^ punctuation.terminator.statement.sql

-- SHOW COLUMNS IN <table name>
SHOW COLUMNS IN t;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^ meta.statement.show.sql
--               ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^ keyword.other.mysql
--           ^^ keyword.other.mysql
--              ^ meta.table-name.sql
--               ^ punctuation.terminator.statement.sql

-- SHOW FIELDS FROM <table name> LIKE <string literal>
SHOW FIELDS FROM t LIKE 'a%';
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                          ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.mysql
--          ^^^^ keyword.other.mysql
--               ^ meta.table-name.sql
--                 ^^^^ keyword.operator.comparison.sql
--                      ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^ meta.string.like.sql string.quoted.single.sql
--                        ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                         ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.terminator.statement.sql

-- SHOW CREATE DATABASE <database name>
SHOW CREATE DATABASE d;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                    ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                    ^ punctuation.terminator.statement.sql

-- SHOW CREATE SCHEMA <database name>
SHOW CREATE SCHEMA d;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                  ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^ keyword.other.ddl.sql
--                 ^ meta.other-name.sql
--                  ^ punctuation.terminator.statement.sql

-- SHOW CREATE FUNCTION <function name>
SHOW CREATE FUNCTION f;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                    ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                    ^ punctuation.terminator.statement.sql

-- SHOW CREATE PROCEDURE <procedure name>
SHOW CREATE PROCEDURE p;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                     ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^ keyword.other.ddl.sql
--                    ^ meta.other-name.sql
--                     ^ punctuation.terminator.statement.sql

-- SHOW CREATE TABLE <table name>
SHOW CREATE TABLE t;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                 ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^ keyword.other.ddl.sql
--                ^ meta.other-name.sql
--                 ^ punctuation.terminator.statement.sql

-- SHOW CREATE TRIGGER <trigger name>
SHOW CREATE TRIGGER tr;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                    ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^^^^ keyword.other.ddl.sql
--                  ^^ meta.other-name.sql
--                    ^ punctuation.terminator.statement.sql

-- SHOW CREATE VIEW <view name>
SHOW CREATE VIEW v;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^ meta.statement.show.sql
--                ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^^ keyword.other.ddl.sql
--               ^ meta.other-name.sql
--                ^ punctuation.terminator.statement.sql

-- SHOW TABLE STATUS
SHOW TABLE STATUS;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^ meta.statement.show.sql
--               ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^ keyword.other.ddl.mysql
--         ^^^^^^ constant.language.mysql
--               ^ punctuation.terminator.statement.sql

-- SHOW ENGINE <engine name> MUTEX
SHOW ENGINE INNODB MUTEX;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                      ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--          ^^^^^^ constant.language.mysql
--                 ^^^^^ constant.language.mysql
--                      ^ punctuation.terminator.statement.sql

-- SHOW GLOBAL STATUS LIKE <string literal>
SHOW GLOBAL STATUS LIKE 'x%';
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                          ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ storage.modifier.mysql
--          ^^^^^^ constant.language.mysql
--                 ^^^^ keyword.operator.comparison.sql
--                      ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^ meta.string.like.sql string.quoted.single.sql
--                        ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                         ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.terminator.statement.sql

-- SHOW SESSION VARIABLES WHERE <expression>
SHOW SESSION VARIABLES WHERE a = 1;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^ storage.modifier.mysql
--           ^^^^^^^^^ constant.language.mysql
--                     ^^^^^ keyword.other.dml.sql
--                           ^ meta.column-name.sql
--                             ^ keyword.operator.comparison.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.terminator.statement.sql

-- SHOW EXTENDED FULL FIELDS IN <table name> IN <database name> LIKE <string literal>
SHOW EXTENDED FULL FIELDS IN t IN db LIKE 'a%';
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                            ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^ storage.modifier.mysql
--            ^^^^ storage.modifier.mysql
--                 ^^^^^^ keyword.other.mysql
--                        ^^ keyword.other.mysql
--                           ^ meta.table-name.sql
--                             ^^ keyword.other.mysql
--                                ^^ meta.database-name.sql
--                                   ^^^^ keyword.operator.comparison.sql
--                                        ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                         ^ meta.string.like.sql string.quoted.single.sql
--                                          ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                           ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- SHOW EXTENDED INDEXES IN <table name> IN <database name> WHERE <expression>
SHOW EXTENDED INDEXES IN t IN db WHERE a = 1;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                          ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^ storage.modifier.mysql
--            ^^^^^^^ keyword.other.dml.mysql
--                    ^^ keyword.other.mysql
--                       ^ meta.table-name.sql
--                         ^^ keyword.other.mysql
--                            ^^ meta.database-name.sql
--                               ^^^^^ keyword.other.dml.sql
--                                     ^ meta.column-name.sql
--                                       ^ keyword.operator.comparison.sql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.terminator.statement.sql

-- SHOW KEYS FROM <table name>
SHOW KEYS FROM t;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^ meta.statement.show.sql
--              ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^ keyword.other.dml.mysql
--        ^^^^ keyword.other.mysql
--             ^ meta.table-name.sql
--              ^ punctuation.terminator.statement.sql

-- SHOW OPEN TABLES FROM <database name>
SHOW OPEN TABLES FROM db;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                      ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^ constant.language.mysql
--        ^^^^^^ constant.language.mysql
--               ^^^^ keyword.other.mysql
--                    ^^ meta.database-name.sql
--                      ^ punctuation.terminator.statement.sql

-- SHOW TABLE STATUS FROM <database name>
SHOW TABLE STATUS FROM db;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                       ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^ keyword.other.ddl.mysql
--         ^^^^^^ constant.language.mysql
--                ^^^^ keyword.other.mysql
--                     ^^ meta.database-name.sql
--                       ^ punctuation.terminator.statement.sql

-- SHOW FULL TABLES FROM <database name> LIKE <string literal>
SHOW FULL TABLES FROM db LIKE 'a%';
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^ storage.modifier.mysql
--        ^^^^^^ constant.language.mysql
--               ^^^^ keyword.other.mysql
--                    ^^ meta.database-name.sql
--                       ^^^^ keyword.operator.comparison.sql
--                            ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.like.sql string.quoted.single.sql
--                              ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                               ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.terminator.statement.sql

-- SHOW DATABASES
SHOW DATABASES;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^ meta.statement.show.sql
--            ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^^^ constant.language.mysql
--            ^ punctuation.terminator.statement.sql

-- SHOW GRANTS FOR <account name> USING <role name> , <role name>
SHOW GRANTS FOR u USING r1, r2;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                            ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ keyword.other.dml.sql
--          ^^^ keyword.other.dml.sql
--              ^ meta.role-name.sql
--                ^^^^^ keyword.other.dml.sql
--                      ^^ meta.role-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^ meta.role-name.sql
--                            ^ punctuation.terminator.statement.sql

-- SHOW REPLICA STATUS FOR CHANNEL <channel name>
SHOW REPLICA STATUS FOR CHANNEL c;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                               ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^^ constant.language.mysql
--           ^^^^^^ constant.language.mysql
--                  ^^^ keyword.other.mysql
--                      ^^^^^^^ keyword.other.mysql
--                              ^ meta.other-name.sql
--                               ^ punctuation.terminator.statement.sql

-- SHOW BINLOG EVENTS IN <log name> FROM <position> LIMIT <row count>
SHOW BINLOG EVENTS IN 'f' FROM 4 LIMIT 2;
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.show.sql
--                                      ^ - meta.statement
-- ^ keyword.other.verb.session.sql
--   ^^^^^^ constant.language.mysql
--          ^^^^^^ constant.language.mysql
--                 ^^ keyword.other.mysql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^ meta.string.sql string.quoted.single.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^^^^ keyword.other.mysql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^^^^^ keyword.other.dml.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.terminator.statement.sql

-- SHOW FULL COLUMNS FROM <table name> FROM <database name> (split over lines)
SHOW
-- <- meta.statement.show.sql keyword.other.verb.session.sql
-- ^ meta.statement.show.sql
-- ^ keyword.other.verb.session.sql
  FULL
-- <- meta.statement.show.sql
-- ^^^ meta.statement.show.sql
-- ^^^ storage.modifier.mysql
  COLUMNS
-- <- meta.statement.show.sql
-- ^^^^^^ meta.statement.show.sql
-- ^^^^^^ keyword.other.mysql
  FROM t
-- <- meta.statement.show.sql
-- ^^^^^ meta.statement.show.sql
-- ^^^ keyword.other.mysql
--     ^ meta.table-name.sql
  FROM db;
-- <- meta.statement.show.sql
-- ^^^^^^ meta.statement.show.sql
--       ^ - meta.statement
-- ^^^ keyword.other.mysql
--     ^^ meta.database-name.sql
--       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SHUTDOWN statements
-- ----------------------------------------------------------------------------

-- SHUTDOWN
SHUTDOWN;
-- <- meta.statement.shutdown.sql keyword.other.verb.admin.sql
-- ^^^^^ meta.statement.shutdown.sql
--      ^ - meta.statement
-- ^^^^^ keyword.other.verb.admin.sql
--      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- START statements
-- ----------------------------------------------------------------------------

-- START REPLICA <thread type> <channel option>
START REPLICA IO_THREAD FOR CHANNEL 'c';
-- <- meta.statement.start.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.start.sql
--                                     ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^ keyword.other.mysql
--            ^^^^^^^^^ keyword.other.mysql
--                      ^^^ keyword.other.mysql
--                          ^^^^^^^ keyword.other.mysql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.terminator.statement.sql

-- START TRANSACTION
START TRANSACTION;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^ meta.statement.transaction.sql
--               ^ - meta.statement
-- ^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--               ^ punctuation.terminator.statement.sql

-- START REPLICA
START REPLICA;
-- <- meta.statement.start.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^ meta.statement.start.sql
--           ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^ keyword.other.mysql
--           ^ punctuation.terminator.statement.sql

-- START REPLICA <thread type> , <thread type> <channel option>
START REPLICA SQL_THREAD, IO_THREAD FOR CHANNEL 'c';
-- <- meta.statement.start.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.start.sql
--                                                 ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^ keyword.other.mysql
--            ^^^^^^^^^^ keyword.other.mysql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^^^^^^^ keyword.other.mysql
--                                  ^^^ keyword.other.mysql
--                                      ^^^^^^^ keyword.other.mysql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                               ^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                 ^ punctuation.terminator.statement.sql

-- START GROUP_REPLICATION
START GROUP_REPLICATION;
-- <- meta.statement.start.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^ meta.statement.start.sql
--                     ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^^^^^^^^^^^ keyword.other.mysql
--                     ^ punctuation.terminator.statement.sql

-- START GROUP_REPLICATION USER = <string literal> , PASSWORD = <string literal>
--   , DEFAULT_AUTH = <string literal>
START GROUP_REPLICATION USER = 'rpl', PASSWORD = 'pw', DEFAULT_AUTH = 'caching_sha2_password';
-- <- meta.statement.start.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.start.sql
--                                                                                           ^ - meta.statement
-- ^^ keyword.other.verb.admin.sql
--    ^^^^^^^^^^^^^^^^^ keyword.other.mysql
--                      ^^^^ variable.parameter.replication.mysql
--                           ^ keyword.operator.assignment.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^^^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^^^^^ variable.parameter.replication.mysql
--                                             ^ keyword.operator.assignment.sql
--                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                ^^ meta.string.sql string.quoted.single.sql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^^^^^^^^^^^^ variable.parameter.replication.mysql
--                                                                  ^ keyword.operator.assignment.sql
--                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                     ^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                           ^ punctuation.terminator.statement.sql

-- START TRANSACTION READ ONLY , WITH CONSISTENT SNAPSHOT
START TRANSACTION READ ONLY, WITH CONSISTENT SNAPSHOT;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql - meta.clause.with
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql - meta.clause.with
--                           ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql meta.clause.with.sql
--                                                   ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^^^^ constant.language.transaction.sql
--                     ^^^^ constant.language.transaction.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^^ keyword.other.luw.sql
--                                ^^^^^^^^^^ storage.modifier.mysql
--                                           ^^^^^^^^ storage.modifier.mysql
--                                                   ^ punctuation.terminator.statement.sql

-- START TRANSACTION READ WRITE
START TRANSACTION READ WRITE;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                          ^ - meta.statement
-- ^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^^^^ constant.language.transaction.sql
--                     ^^^^^ constant.language.transaction.sql
--                          ^ punctuation.terminator.statement.sql

-- START TRANSACTION WITH CONSISTENT SNAPSHOT (split over lines)
START TRANSACTION WITH
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql - meta.clause.with
-- ^^^^^^^^^^^^^^^ meta.statement.transaction.sql - meta.clause.with
--                ^^^^ meta.statement.transaction.sql meta.clause.with.sql
-- ^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^^^^ keyword.other.luw.sql
  CONSISTENT
-- <- meta.statement.transaction.sql meta.clause.with.sql
-- ^^^^^^^^^ meta.statement.transaction.sql meta.clause.with.sql
-- ^^^^^^^^^ storage.modifier.mysql
  SNAPSHOT;
-- <- meta.statement.transaction.sql meta.clause.with.sql
-- ^^^^^^^ meta.statement.transaction.sql meta.clause.with.sql
--        ^ - meta.statement - meta.clause.with
-- ^^^^^^^ storage.modifier.mysql
--        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- STOP statements
-- ----------------------------------------------------------------------------

-- STOP REPLICA
STOP REPLICA;
-- <- meta.statement.stop.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^ meta.statement.stop.sql
--          ^ - meta.statement
-- ^ keyword.other.verb.admin.sql
--   ^^^^^^^ keyword.other.mysql
--          ^ punctuation.terminator.statement.sql

-- STOP REPLICA <thread type> , <thread type> <channel option>
STOP REPLICA IO_THREAD, SQL_THREAD FOR CHANNEL 'c';
-- <- meta.statement.stop.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.stop.sql
--                                                ^ - meta.statement
-- ^ keyword.other.verb.admin.sql
--   ^^^^^^^ keyword.other.mysql
--           ^^^^^^^^^ keyword.other.mysql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^^^^^^^ keyword.other.mysql
--                                 ^^^ keyword.other.mysql
--                                     ^^^^^^^ keyword.other.mysql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^ meta.string.sql string.quoted.single.sql
--                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^ punctuation.terminator.statement.sql

-- STOP GROUP_REPLICATION
STOP GROUP_REPLICATION;
-- <- meta.statement.stop.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^ meta.statement.stop.sql
--                    ^ - meta.statement
-- ^ keyword.other.verb.admin.sql
--   ^^^^^^^^^^^^^^^^^ keyword.other.mysql
--                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- TABLE statements
-- ----------------------------------------------------------------------------

-- TABLE <table name> ORDER BY <column name> LIMIT <unsigned integer> <into option>
--   (INTO OUTFILE <file name> <export options>)
TABLE employees ORDER BY lname LIMIT 1000
-- <- meta.statement.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
-- ^^^ - meta.table-name
-- ^^ keyword.other.verb.dml.sql
--    ^^^^^^^^^ meta.table-name.sql
--             ^ - meta.table-name
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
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
--                           ^^^^^^^^^^ storage.modifier.mysql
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
--        ^^^^^^^^^^ keyword.other.dml.mysql
--                   ^^ keyword.other.dml.mysql
--                      ^^^^ meta.string.sql string.quoted.single.sql
--                      ^ punctuation.definition.string.begin.sql
--                       ^^ constant.character.escape.sql
--                         ^ punctuation.definition.string.end.sql
--                          ^ punctuation.terminator.statement.sql

-- TABLE <table name> ORDER BY <column name> DESC LIMIT <unsigned integer>
--   INTO <variable name> , ...
TABLE employees ORDER BY lname DESC LIMIT 1
-- <- meta.statement.table.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
-- ^^ keyword.other.verb.dml.sql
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

-- TABLE <table name>
TABLE t;
-- <- meta.statement.table.sql keyword.other.verb.dml.sql
-- ^^^^ meta.statement.table.sql
--     ^ - meta.statement
-- ^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--     ^ punctuation.terminator.statement.sql

-- TABLE <table name> LIMIT <unsigned integer> OFFSET <unsigned integer>
TABLE t LIMIT 10 OFFSET 5;
-- <- meta.statement.table.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
--                       ^ - meta.statement
-- ^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--      ^^^^^ keyword.other.dml.sql
--            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^^^^^^ keyword.other.dml.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- TABLE <table name> INTO DUMPFILE <file name>
TABLE t INTO DUMPFILE '/tmp/t.bin';
-- <- meta.statement.table.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.table.sql
--                                ^ - meta.statement
-- ^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--      ^^^^ keyword.other.dml.sql
--           ^^^^^^^^ keyword.other.dml.sql
--                    ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                      ^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                         ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                          ^^^^^ meta.filepath.mysql meta.string.sql string.quoted.single.sql
--                               ^ meta.filepath.mysql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- TRUNCATE statements
-- ----------------------------------------------------------------------------

-- TRUNCATE TABLE <table name>
TRUNCATE TABLE t1;
-- <- meta.statement.truncate.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^ meta.statement.truncate.sql
--               ^ - meta.statement
-- ^^^^^ keyword.other.verb.dml.sql
--       ^^^^^ keyword.other.dml.sql
--             ^^ meta.table-name.sql
--               ^ punctuation.terminator.statement.sql

-- TRUNCATE <table name>
TRUNCATE t1;
-- <- meta.statement.truncate.sql keyword.other.verb.dml.sql
-- ^^^^^^^^ meta.statement.truncate.sql
--         ^ - meta.statement
-- ^^^^^ keyword.other.verb.dml.sql
--       ^^ meta.table-name.sql
--         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- UNINSTALL statements
-- ----------------------------------------------------------------------------

-- <uninstall plugin statement> ::= UNINSTALL PLUGIN <plugin name>
UNINSTALL PLUGIN audit_log;
-- <- meta.statement.uninstall.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.uninstall.sql
--                        ^ - meta.statement
-- ^^^^^^ keyword.other.verb.admin.sql
--        ^^^^^^ keyword.other.mysql
--               ^^^^^^^^^ meta.other-name.sql
--                        ^ punctuation.terminator.statement.sql

-- UNINSTALL COMPONENT <component name> , <component name>
UNINSTALL COMPONENT 'file://a', 'file://b';
-- <- meta.statement.uninstall.sql keyword.other.verb.admin.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.uninstall.sql
--                                        ^ - meta.statement
-- ^^^^^^ keyword.other.verb.admin.sql
--        ^^^^^^^^^ keyword.other.mysql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

-- UPDATE <table name> SET <set clause list>
UPDATE t SET a = 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^ meta.statement.update.sql
--                ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ meta.column-name.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.terminator.statement.sql

-- UPDATE <table name> SET <set clause list> WHERE <search condition>
--   ORDER BY <sort specification> LIMIT <unsigned integer>
UPDATE t SET b = b + 1 WHERE c = 1 ORDER BY c LIMIT 10;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                                    ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ meta.column-name.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.column-name.sql
--                 ^ keyword.operator.arithmetic.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^^^^^ keyword.other.dml.sql
--                           ^ meta.column-name.sql
--                             ^ keyword.operator.comparison.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^^^^^ keyword.other.dml.sql
--                                       ^^ keyword.other.dml.sql
--                                          ^ meta.column-name.sql
--                                            ^^^^^ keyword.other.dml.sql
--                                                  ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^ punctuation.terminator.statement.sql

-- UPDATE <table reference> INNER JOIN <table reference> ON <search condition> SET <set clause list>
UPDATE t1 INNER JOIN t2 ON t1.id = t2.id SET t1.a = t2.a;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                                      ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ meta.table-name.sql
--        ^^^^^ keyword.other.dml.sql
--              ^^^^ keyword.other.dml.sql
--                   ^^ meta.table-name.sql
--                      ^^ keyword.control.conditional.sql
--                         ^^ meta.column-name.sql
--                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                            ^^ meta.column-name.sql
--                               ^ keyword.operator.comparison.sql
--                                 ^^ meta.column-name.sql
--                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                    ^^ meta.column-name.sql
--                                       ^^^ keyword.other.dml.sql
--                                           ^^ meta.column-name.sql
--                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                              ^ meta.column-name.sql
--                                                ^ keyword.operator.assignment.sql
--                                                  ^^ meta.column-name.sql
--                                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                     ^ meta.column-name.sql
--                                                      ^ punctuation.terminator.statement.sql

-- UPDATE LOW_PRIORITY IGNORE <table name> SET <assignment list>
UPDATE LOW_PRIORITY IGNORE t SET a = 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                    ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^ storage.modifier.mysql
--                  ^^^^^^ storage.modifier.mysql
--                         ^ meta.table-name.sql
--                           ^^^ keyword.other.dml.sql
--                               ^ meta.column-name.sql
--                                 ^ keyword.operator.assignment.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.terminator.statement.sql

-- UPDATE <table name> , <table name> SET <assignment list> WHERE <expression>
UPDATE t1, t2 SET t1.a = t2.a WHERE t1.id = t2.id;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                               ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^ meta.table-name.sql
--       ^ punctuation.separator.sequence.sql
--         ^^ meta.table-name.sql
--            ^^^ keyword.other.dml.sql
--                ^^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                   ^ meta.column-name.sql
--                     ^ keyword.operator.assignment.sql
--                       ^^ meta.column-name.sql
--                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                          ^ meta.column-name.sql
--                            ^^^^^ keyword.other.dml.sql
--                                  ^^ meta.column-name.sql
--                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                     ^^ meta.column-name.sql
--                                        ^ keyword.operator.comparison.sql
--                                          ^^ meta.column-name.sql
--                                            ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                             ^^ meta.column-name.sql
--                                               ^ punctuation.terminator.statement.sql
