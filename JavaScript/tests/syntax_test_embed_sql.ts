/* SYNTAX TEST "Packages/JavaScript/TypeScript.sublime-syntax" */

/* ---------------------------------------------------------------------------- */
/* Interpolation */
/* ---------------------------------------------------------------------------- */

/* an expression as a value and as a name */
var sql = sql`SELECT ${a} FROM ${users};`
/*            ^^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.interpolation */
/*                   ^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql meta.interpolation.js */
/*                        ^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql - meta.interpolation */
/*                             ^^^^^^^^ meta.string.template.js source.sql.embedded.js meta.statement.select.sql meta.table-name.sql meta.interpolation.js */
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
/*                               ^^^^ meta.table-name.sql meta.interpolation.js */
/*                                   ^^^^ meta.table-name.sql */
/*                                              ^^^^ meta.interpolation.js */
/*                                                  ^ punctuation.accessor.dot.sql */
/*                                                   ^ meta.column-name.sql */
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

/* ---------------------------------------------------------------------------- */
/* Tagged templates */
/* ---------------------------------------------------------------------------- */

/* a template is SQL behind a comment naming the language */
var sql = /* sql */ `SELECT * FROM foo;`
/*                  ^ meta.string.template.js */
/*                   ^^^^^^^^^^^^^^^^^^ source.sql.embedded.js */
/*                  ^ meta.string.template.js string.quoted.other.js punctuation.definition.string.begin.js - source.sql.embedded */
/*                   ^^^^^^ keyword.other.verb.sql */
/*                                 ^^^ meta.table-name.sql */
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
/*   ^ - meta.string */
