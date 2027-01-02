/* SYNTAX TEST "Packages/JavaScript/JavaScript.sublime-syntax" */

/* ---------------------------------------------------------------------------- */
/* Escapes */
/* ---------------------------------------------------------------------------- */

/* escapes of the template are JavaScript, also within SQL strings */
var sql = sql`SELECT 'a\nb\x41\u00e9\`' FROM t`
/*                     ^^ meta.string.sql string.quoted.single.sql constant.character.escape.js */
/*                        ^^^^ meta.string.sql string.quoted.single.sql constant.character.escape.js */
/*                            ^^^^^^ meta.string.sql string.quoted.single.sql constant.character.escape.js */
/*                                  ^^ meta.string.sql string.quoted.single.sql constant.character.escape.js */
/*                                      ^^^^ keyword.other.sql */
/*                                            ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* between the words of a statement and in comments */
var sql = sql`SELECT a\n\t FROM t /* b\t */`
/*                    ^^ constant.character.escape.js */
/*                      ^^ constant.character.escape.js */
/*                         ^^^^ keyword.other.sql */
/*                                    ^^ comment.block.sql constant.character.escape.js */

/* an escaped quote is a quote of the SQL, as the host removes the backslash */
var sql = sql`SELECT \'x\', 'it\'\'s' FROM t`
/*                   ^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql meta.string.sql */
/*                        ^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.string.sql */
/*                          ^^^^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql meta.string.sql */
/*                                    ^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.string.sql */
/*                   ^^ punctuation.definition.string.begin.sql */
/*                      ^^ punctuation.definition.string.end.sql */
/*                             ^^^^ constant.character.escape.sql */
/*                                    ^^^^ keyword.other.sql */
var sql = sql`SELECT 'don\'t, SELECT 1`
/*                                    ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* an escaped dollar starts no interpolation */
var sql = sql`SELECT '\${x}' FROM t`
/*            ^^^^^^^^^^^^^^^^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.interpolation */
/*                    ^^ meta.string.sql string.quoted.single.sql constant.character.escape.js */

/* escaped double quotes and backslashes of the SQL */
var sql = sql`SELECT \"a\" FROM t WHERE b = '\\\\' AND c = 1`
/*                   ^^ punctuation.definition */
/*                      ^^ punctuation.definition */
/*                                           ^^^^ constant.character.escape */
/*                                                 ^^^ keyword.operator.logical.sql */
/*                                                          ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* escapes ahead of names and backticks within comments */
var sql = sql`SELECT a FROM \n t /* \` */ WHERE b = 1`
/*                          ^^ constant.character.escape.js */
/*                             ^ variable.name.table.sql */
/*                                  ^^ comment.block.sql constant.character.escape.js */
/*                                        ^^^^^ keyword.other.sql */
/*                                                   ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* an escape between two statements */
var sql = sql`SELECT 1;\t\x0a SELECT 2`
/*                     ^^ constant.character.escape.js */
/*                       ^^^^ constant.character.escape.js */
/*                            ^^^^^^ keyword.other.verb.sql */

/* an escape within a name in escaped double quotes */
var sql = sql`SELECT a AS \"b\u00e9c\" FROM t`
/*                           ^^^^^^ constant.character.escape.js */
/*                                     ^^^^ keyword.other.sql */

/* a line continuation of the template */
var sql = sql`SELECT a \
/*                     ^ constant.character.escape.newline.js */
FROM t`
/*^^ keyword.other.sql
/*    ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* a backslash of the SQL, doubled for JavaScript, escapes a quote of the SQL */
var sql = sql`SELECT E'b\\'c', 'd\\', x FROM t`
/*                   ^^^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql meta.string.sql */
/*                           ^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.string.sql */
/*                             ^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql meta.string.sql */
/*                                  ^^^^^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.string.sql */
/*                      ^^^ constant.character.escape.sql */
/*                                    ^ variable.name.column.sql */
/*                                      ^^^^ keyword.other.sql */
/*                                            ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* escapes of a regular expression of the SQL */
var sql = sql`SELECT a FROM t WHERE a ~ '\\(\\d+' AND b = 1`
/*                                       ^^^ constant.character.escape */
/*                                          ^^^ keyword.control.character-class */
/*                                                ^^^ keyword.operator.logical.sql */
/*                                                         ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* a backslash of the SQL ahead of an interpolation */
var sql = sql`SELECT a FROM t WHERE b = 'c\\${d}' AND e = 1`
/*                                        ^^ constant.character.escape.js */
/*                                          ^^^^ meta.interpolation.js */
/*                                                ^^^ keyword.operator.logical.sql */
/*                                                         ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* ---------------------------------------------------------------------------- */
/* Interpolation */
/* ---------------------------------------------------------------------------- */

/* an expression as a value and as a name */
var sql = sql`SELECT ${a} FROM ${users};`
/*            ^^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.interpolation */
/*                   ^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql meta.interpolation.js */
/*                        ^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.interpolation */
/*                             ^^^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql variable.name.table.sql meta.interpolation.js */
/*                                     ^ meta.string.template.js source.sql.embedded.js - meta.interpolation */
/*                    ^ punctuation.section.interpolation.begin.js */
/*                     ^ variable.other.readwrite.js */
/*                      ^ punctuation.section.interpolation.end.js */
/*                                     ^ punctuation.terminator.statement.sql */
/*                                      ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* within a string, and as part of a qualified name */
var sql = sql`SELECT '${v}' FROM ${t}_log WHERE ${t}.c = ${d}`
/*                   ^^^^^^ meta.string.sql */
/*                    ^^^^ meta.interpolation.js */
/*                               ^^^^ variable.name.table.sql meta.interpolation.js */
/*                                   ^^^^ variable.name.table.sql */
/*                                              ^^^^ meta.interpolation.js */
/*                                                  ^ punctuation.accessor.dot.sql */
/*                                                   ^ variable.name.column.sql */
/*                                                       ^^^^ meta.interpolation.js */

/* within a quoted name or string in double quotes */
var sql = SQL`"${this.tableName}"."createdAt" <= '${values.length}'`
/*             ^^^^^^^^^^^^^^^^^ meta.interpolation.js */
/*               ^^^^ variable.language.this.js */
/*                                               ^^^^^^^^^^^^^^^^^^ meta.string.sql */
/*                                                ^^^^^^^^^^^^^^^^ meta.interpolation.js */
/*                                                                 ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* within comments */
var sql = sql`SELECT a -- ${c}
/*                     ^^ comment.line.double-dash.sql punctuation.definition.comment.sql */
/*                        ^^^^ comment.line.double-dash.sql meta.interpolation.js */
FROM t /* ${x} */`
/*        ^^^^ comment.block.sql meta.interpolation.js */
/*               ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* an expression as a name of a column definition */
var sql = sql`CREATE TABLE ${t} (${c} int, d ${ty})`
/*                         ^^^^ meta.table.sql meta.interpolation.js */
/*                               ^^^^ entity.name.column.sql meta.interpolation.js */
/*                                    ^^^ storage.type.sql */
/*                                           ^^^^^ meta.interpolation.js */

/* ---------------------------------------------------------------------------- */
/* Tagged templates */
/* ---------------------------------------------------------------------------- */

/* a template is SQL behind a comment naming the language */
var sql = /* sql */ `SELECT * FROM foo;`
/*                  ^ meta.string.template.js */
/*                   ^^^^^^^^^^^^^^^^^^ source.sql.embedded.js */
/*                  ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.begin.js - source.sql.embedded */
/*                   ^^^^^^ keyword.other.verb.sql */
/*                                 ^^^ variable.name.table.sql */
/*                                     ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* or behind a tag named sql */
var sql = sql`SELECT * FROM foo;`
/*            ^^^^^^^^^^^^^^^^^^ source.sql.embedded.js */
/*        ^^^ variable.function.tagged-template.js */
/*           ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.begin.js - source.sql.embedded */
/*                              ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */
var sql = SQL`SELECT * FROM foo;`
/*        ^^^ variable.function.tagged-template.js */
/*            ^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql keyword.other.verb.sql */
/*                              ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */

/* a template spanning lines */
var sql = sql`
/*           ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.begin.js */
SELECT  *,
/*^^^^ keyword.other.verb.sql
/*      ^ constant.other.wildcard.asterisk.sql */
        f.id AS database_id
/*           ^^ keyword.operator.assignment.as.sql */
FROM    foo AS f
WHERE   f.a IS NULL
/*^^^ keyword.other.sql
/*          ^^ keyword.operator.comparison.sql */
/*             ^^^^ constant.language.null.sql */
        AND f.b = 'it''s'
/*      ^^^ keyword.operator.logical.sql */
/*                   ^^ constant.character.escape.sql */
    `
/* <- meta.string.template.js string.quoted.other.js - source.sql.embedded */
/*  ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */
/*   ^ - meta.string.sql */

/* ---------------------------------------------------------------------------- */
/* Template end */
/* ---------------------------------------------------------------------------- */

/* a template closed on a line of its own, behind an operand */
var q = sql`SELECT a
`;
/* <- meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */
/*^ - meta.string */

/* behind a keyword of an unfinished statement */
var q = sql`LOCK
`;
/* <- meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */
/*^ - meta.string */

/* within an unclosed group */
var q = sql`CREATE TABLE t (
`;
/* <- meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */
/*^ - meta.string */

/* behind the <set clause list> of a <merge when clause> */
var q = sql`MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN UPDATE SET b = s.b
`;
/* <- meta.string.template.js string.quoted.other.js punctuation.definition.string.end.js - source.sql.embedded */
/*^ - meta.string */
