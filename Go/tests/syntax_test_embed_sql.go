// SYNTAX TEST "Packages/Go/Go.sublime-syntax"

package main

// ----------------------------------------------------------------------------
// Format verbs
// ----------------------------------------------------------------------------

// verbs as values, within strings, names and comments
//language=sql
q = `SELECT %s, '%s' FROM %s.%[1]s WHERE c = %d -- %v`
//          ^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql constant.other.placeholder.go
//              ^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql meta.string.sql string.quoted.single.sql
//               ^^ meta.string.sql string.quoted.single.sql constant.other.placeholder.go
//                        ^^ variable.name.table.sql constant.other.placeholder.go
//                           ^^^^^ variable.name.table.sql constant.other.placeholder.go
//                                           ^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql constant.other.placeholder.go
//                                              ^^^^^ comment.line.double-dash.sql
//                                                 ^^ comment.line.double-dash.sql constant.other.placeholder.go

// verbs as parts of names and within block comments
//language=sql
q = `SELECT a_%d FROM t_%s /* %v */`
//          ^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql variable.name.column.sql
//            ^^ variable.name.column.sql constant.other.placeholder.go
//                    ^^^^ variable.name.table.sql
//                      ^^ variable.name.table.sql constant.other.placeholder.go
//                         ^^^^^^^^ comment.block.sql
//                            ^^ comment.block.sql constant.other.placeholder.go

// an escaped percent sign is a wildcard of the <pattern>
//language=sql
q = `SELECT a FROM t WHERE a LIKE '%%x%%'`
//                                ^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql meta.string.like.sql
//                                       ^ meta.string.go - meta.embedded
//                                 ^^ meta.string.like.sql string.quoted.single.sql constant.character.escape.go
//                                    ^^ meta.string.like.sql string.quoted.single.sql constant.character.escape.go

// ----------------------------------------------------------------------------
// SQL injected by a language comment
// ----------------------------------------------------------------------------

// a raw string behind the comment is SQL, quotes are doubled
//language=sql
q := `SELECT a FROM t WHERE b = 'it''s'`
//   ^ meta.string.go - meta.embedded
//    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql - meta.string.sql
//                              ^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql meta.string.sql
//                                     ^ meta.string.go - meta.embedded
//   ^ meta.string.go string.quoted.backtick.go punctuation.definition.string.begin.go
//    ^^^^^^ keyword.other.verb.sql
//           ^ variable.name.column.sql
//             ^^^^ keyword.other.sql
//                  ^ variable.name.table.sql
//                                 ^^ constant.character.escape.sql
//                                     ^ meta.string.go string.quoted.backtick.go punctuation.definition.string.end.go

// prefix and suffix are options of the comment
//language=sql prefix=foo suffix=bar
// <- comment.line.double-slash.go punctuation.definition.comment.go
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.line.double-slash.go
//         ^^^ meta.annotation.parameters.go constant.other.language-name.go
q = `UPDATE t SET a = NULL`
//   ^^^^^^^^^^^^^^^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.update.sql
//                        ^ meta.string.go - meta.embedded
//   ^^^^^^ keyword.other.verb.sql
//                    ^^^^ constant.language.null.sql
//                        ^ meta.string.go string.quoted.backtick.go punctuation.definition.string.end.go

// the next raw string, also behind other arguments and on a later line
// language=sql
some_func_call(
    args_on_next_line, `SELECT min(a) FROM b`, "some value")
//                      ^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql keyword.other.verb.sql
//                             ^^^ support.function
//                                         ^ variable.name.table.sql
//                                             ^^^^^^^^^^^^ meta.string.go - meta.embedded
//                                                         ^ punctuation.section.parens.end.go - invalid

// interpreted strings are not injected, and the hint ends with their line
//language=sql
s = "SELECT a FROM t"
//   ^^^^^^ meta.string.go string.quoted.double.go - source.sql
s = `select not sql`
//   ^^^^^^ meta.string.go string.quoted.backtick.go - source.sql

// only the first raw string behind the comment is SQL
//language=sql
q = `SELECT a`
//   ^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql keyword.other.verb.sql
q = `select not sql`
//^^ - source.sql
//  ^^^^^^^^^^^^^^^^ meta.string.go string.quoted.backtick.go - source.sql

// a raw string spanning lines
//language=sql
q = `SELECT a
    FROM t`
//^^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql
//        ^ meta.string.go - meta.embedded
//  ^^^^ keyword.other.sql
//       ^ variable.name.table.sql
//        ^ meta.string.go string.quoted.backtick.go punctuation.definition.string.end.go

// ----------------------------------------------------------------------------
// T-SQL
// ----------------------------------------------------------------------------

// a raw string behind language=t-sql is T-SQL
//language=t-sql
//^^^^^^^^^^^^^^ comment.line.double-slash.go
//         ^^^^^ meta.annotation.parameters.go constant.other.language-name.go
q = `SELECT id FROM ##global_temp_table`
//   ^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql keyword.other.verb.sql
//                  ^^ punctuation.definition.variable

// variables and delimited identifiers of T-SQL
//language=tsql
q = `SELECT [a] FROM t WHERE c = @p1 AND d = '%s'`
//          ^ punctuation.definition.identifier.begin.sql
//                               ^ punctuation.definition.variable

// verbs and actions within T-SQL strings, delimited names and comments
//language=t-sql
q = `SELECT '%s', '{{.a}}' FROM [%s] /* {{.b}} */`
//           ^^ meta.string.sql string.quoted.single.sql constant.other.placeholder.go
//                 ^^^^^^ meta.string.sql meta.interpolation.go
//                               ^^ constant.other.placeholder.go
//                                      ^^^^^^ comment.block.sql meta.interpolation.go

// verbs and actions as names of T-SQL column definitions
//language=t-sql
q = `CREATE TABLE {{.t}} (%s int, {{.c}} int)`
//                ^^^^^^ meta.interpolation.go
//                        ^^ entity.name.column.sql constant.other.placeholder.go
//                           ^^^ storage.type.sql
//                                ^^^^^^ entity.name.column.sql meta.interpolation.go

// ----------------------------------------------------------------------------
// Templates
// ----------------------------------------------------------------------------

// actions as values, within strings, names and comments
//language=sql
q = `SELECT {{.a}}, '{{.b}}' FROM x_{{.c}} /* {{.d}} */ -- {{.e}}`
//   ^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql - meta.interpolation
//          ^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql meta.interpolation.go
//                ^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql - meta.interpolation
//                  ^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql meta.string.sql - meta.interpolation
//                   ^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql meta.string.sql meta.interpolation.go
//                         ^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql meta.string.sql - meta.interpolation
//                           ^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql - meta.interpolation
//                                  ^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql variable.name.table.sql meta.interpolation.go
//                                         ^^^^^^^^^^^^^^^^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql - variable.name.table
//            ^ punctuation.accessor.dot.go
//             ^ variable.other.member.go
//                                ^^ variable.name.table.sql
//                                         ^^^^^^^^^^^^ comment.block.sql
//                                               ^ comment.block.sql meta.interpolation.go
//                                                            ^ comment.line.double-dash.sql meta.interpolation.go

// actions as names of tables and columns
//language=sql
q = `SELECT count(*) FROM schema.{{.site.table}} ORDER BY {{.order}}`
//          ^^^^^ support.function
//                        ^^^^^^ variable.name.database.sql
//                               ^^^^^^^^^^^^^^^ variable.name.table.sql meta.interpolation.go
//                                                        ^^^^^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.select.sql meta.interpolation.go

// actions and verbs of an <insert statement>
//language=sql
q = `INSERT INTO {{.t}} (a, %s) VALUES ({{.v}}, 'x')`
//   ^^^^^^ meta.string.go meta.embedded.go source.sql.embedded.go meta.statement.insert.sql keyword.other.verb.sql
//               ^^^^^^ variable.name.table.sql meta.interpolation.go
//                       ^ variable.name.column.sql
//                          ^^ constant.other.placeholder.go
//                                      ^^^^^^ meta.interpolation.go
//                                              ^^^ meta.string.sql string.quoted.single.sql

// the parentheses of Go calls close behind the string
//language=sql
require.Equal(t, 1, db.QueryInt(env, `SELECT count(*) FROM s.{{.table}} ORDER BY {{.order}}`))
//                                                           ^^^^^^^^^^ variable.name.table.sql meta.interpolation.go
//                                                                                         ^ meta.string.go string.quoted.backtick.go punctuation.definition.string.end.go
//                                                                                          ^ punctuation.section.parens.end.go - invalid
//                                                                                           ^ punctuation.section.parens.end.go - invalid

// an action starting a table name
//language=sql
q = `SELECT count(*) FROM {{.t}} WHERE a = 1`
//                        ^^^^^^ variable.name.table.sql meta.interpolation.go
//language=sql
q = `DROP TABLE IF EXISTS {{.t}}`
//                        ^^^^^^ variable.name.table.sql meta.interpolation.go

// verbs and actions as names of column definitions
//language=sql
q = `CREATE TABLE {{.t}} (%s int, {{.c}} int)`
//                        ^^ entity.name.column.sql constant.other.placeholder.go
//                           ^^^ storage.type.sql
//                                ^^^^^^ entity.name.column.sql meta.interpolation.go
//                                       ^^^ storage.type.sql
