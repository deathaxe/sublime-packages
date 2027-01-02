// SYNTAX TEST "Packages/PHP/PHP.sublime-syntax"
<?php

/******************************************************************************
 * Interpolation SQL String Tests
 *****************************************************************************/

$non_sql = "NO SELECT HIGHLIGHTING!";
//         ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php string.quoted.double.php - meta.interpolation - string string
//         ^ punctuation.definition.string.begin
//             ^ - source.sql
//                                 ^ punctuation.definition.string.end

$sql = "CREATE TABLE version";
//     ^ meta.string.php string.quoted.double.php punctuation.definition.string.begin.php - meta.interpolation - string string
//      ^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - string.quoted.double.php
//                          ^ meta.string.php string.quoted.double.php punctuation.definition.string.end.php - meta.interpolation - string string
//      ^^^^^^ keyword.other.verb.sql

$sql = "
    CREATE TABLE version...
// ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - string.quoted.double.php
//  ^^^^^^ keyword.other.verb.sql
";

// Do not highlight plain SQL indicator as SQL
$sql = "SELECT";
//      ^^^^^^ - keyword.other.verb

$sql = "
    SELECT
//  ^^^^^^ keyword.other.verb.sql
    *
    FROM users
    WHERE first_name = 'Eric'
";

$sql = "SELECT * FROM users WHERE first_name = 'Eric'";
//     ^ meta.string.php string.quoted.double.php punctuation.definition.string.begin.php - meta.interpolation - string string
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - string.quoted.double.php
//      ^ keyword.other.verb.sql
//                                             ^^^^^^ string.quoted.single.sql
//                                                   ^ meta.string.php string.quoted.double.php punctuation.definition.string.end.php - meta.interpolation - string string

// Ensure we properly exist from SQL when hitting PHP end-of-string
$sql = "SELECT * FROM users WHERE first_name = 'Eric";
//     ^ meta.string.php string.quoted.double.php punctuation.definition.string.begin.php - meta.interpolation - string string
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - string.quoted.double.php
//      ^ keyword.other.verb.sql
//                                             ^^^^^ string.quoted.single.sql
//                                                  ^ meta.string.php string.quoted.double.php punctuation.definition.string.end.php - meta.interpolation - string string

$sql = "
    SELECT * FROM users WHERE first_name = 'Eric'
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - string.quoted.double.php
//  ^ keyword.other.verb.sql
//                      ^^^^^ keyword.other.sql
//                                         ^^^^^^ string.quoted.single.sql
";
// <- meta.string.php string.quoted.double.php punctuation.definition.string.end.php - meta.interpolation - string string

$sql = "SELECT t.$col FROM 'my$table--name'";
//             ^ variable.name.table.sql
//              ^ punctuation.accessor.dot.sql
//               ^^^^ variable.name.column.sql
//               ^^^^ meta.interpolation.php variable.other.php
//                    ^^^^ keyword.other.sql
//                         ^^^ meta.string.sql string.quoted.single.sql
//                                  ^^^^^^^ meta.string.sql string.quoted.single.sql
//                         ^ punctuation.definition.string.begin.sql
//                            ^^^^^^ meta.interpolation.php variable.other.php
//                                        ^ punctuation.definition.string.end.sql

$sql = "SELECT * FROM users where first_name = $user_name";
//     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php - meta.interpolation
//                                             ^^^^^^^^^^ meta.string.php meta.interpolation.php variable.other.php - string.quoted.double
//                                                       ^ meta.string.php - meta.interpolation

$sql = "SELECT * FROM users where first_name = '$user_name'";
//     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php - meta.interpolation
//                                              ^^^^^^^^^^ meta.string.php meta.interpolation.php variable.other.php - string.quoted
//                                                        ^ meta.string.php - meta.interpolation

$sql = "SELECT * FROM users where first_name = %r{^$user_name}";
//     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php - meta.interpolation
//                                                 ^^^^^^^^^^ meta.string.php meta.interpolation.php variable.other.php - string
//                                                           ^^ meta.string.php - meta.interpolation

$sql = "SELECT * FROM users where first_name LIKE $user_name";
//     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php - meta.interpolation
//                                                ^^^^^^^^^^ meta.string.php meta.interpolation.php variable.other.php - string
//                                                          ^ meta.string.php - meta.interpolation

$sql = "SELECT * FROM users where first_name LIKE '$user_name'";
//     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php - meta.interpolation
//                                                 ^^^^^^^^^^ meta.string.php meta.interpolation.php variable.other.php - string
//                                                           ^ meta.string.php - meta.interpolation

$sql = "SELECT " . $col . "FROM $table WHERE ( first_name =" . $name . ")" ; . "GROUP BY" ;
//     ^ meta.string.php - meta.interpolation
//      ^^^^^^^ meta.string.php source.sql.embedded.php
//             ^ meta.string.php - meta.interpolation
//              ^^^^^^^^^^ - meta.string
//                        ^ meta.string.php - meta.interpolation
//                         ^^^^^ meta.string.php source.sql.embedded.php - meta.interpolation
//                              ^^^^^^ meta.string.php source.sql.embedded.php variable.name.table.sql meta.interpolation.php
//                                    ^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - meta.interpolation
//                                           ^ punctuation.section.group.begin.sql
//                                             ^^^^^^^^^^ variable.name.column.sql - variable.other
//                                                        ^ keyword.operator.comparison.sql
//                                                         ^ string.quoted.double.php punctuation.definition.string.end.php
//                                                           ^ keyword.operator.concatenation.php
//                                                             ^^^^^ variable.other.php
//                                                                   ^ keyword.operator.concatenation.php
//                                                                     ^ string.quoted.double.php punctuation.definition.string.begin.php
//                                                                       ^ string.quoted.double.php punctuation.definition.string.end.php
//                                                                         ^ punctuation.terminator.statement.php
//                                                                           ^ keyword.operator.concatenation.php
//                                                                                        ^ punctuation.terminator.statement.php

$sql = "SELECT a WHERE id = $id -- id: $id";
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ text.html.php meta.embedded.php source.php.embedded.html
//^^ variable.other.php
//   ^ keyword.operator.assignment.php
//     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php
//     ^ string.quoted.double.php punctuation.definition.string.begin.php
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.sql.embedded.php
//      ^^^^^^ keyword.other.verb.sql
//             ^ variable.name.column.sql
//               ^^^^^ keyword.other.sql
//                     ^^ variable.name.column.sql
//                        ^ keyword.operator.comparison.sql
//                          ^^^ meta.interpolation.php variable.other.php
//                          ^ punctuation.definition.variable.php
//                              ^^^^^^^^^^ comment.line.double-dash.sql
//                              ^^ punctuation.definition.comment.sql
//                                     ^^^ meta.interpolation.php variable.other.php
//                                     ^ punctuation.definition.variable.php
//                                        ^ string.quoted.double.php punctuation.definition.string.end.php
//                                         ^ punctuation.terminator.statement.php

$sql = "DROP TABLE foo";
//     ^ meta.string.php string.quoted.double.php punctuation.definition.string.begin.php
//      ^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php
//                    ^ meta.string.php string.quoted.double.php punctuation.definition.string.end.php

$sql = "IF NOT EXISTS CREATE TABLE foo";
//     ^ meta.string.php string.quoted.double.php punctuation.definition.string.begin.php
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php
//                                    ^ meta.string.php string.quoted.double.php punctuation.definition.string.end.php

$sql = "WITH RECURSION SELECT *";
//     ^ meta.string.php string.quoted.double.php punctuation.definition.string.begin.php
//      ^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php
//                             ^ meta.string.php string.quoted.double.php punctuation.definition.string.end.php

$sql = "MERGE INTO ";
//      ^^^^^^^^^^^ source.sql.embedded.php
//                 ^ punctuation.definition.string.end.php
$sql = "BEGIN ";
//      ^^^^^^ source.sql.embedded.php
//             ^ punctuation.terminator.statement.php

/******************************************************************************
 * SQL String Tests without interpolation
 *****************************************************************************/

$non_sql = 'NO SELECT HIGHLIGHTING!';
//         ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php string.quoted.single.php - meta.interpolation - string string
//         ^ punctuation.definition.string.begin
//             ^ - source.sql
//                                 ^ punctuation.definition.string.end

$sql = 'SELECT * FROM users WHERE first_name = \'Eric\'';
//     ^ meta.string.php string.quoted.single.php punctuation.definition.string.begin.php - meta.interpolation - string string
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - string.quoted.single.php
//      ^ keyword.other.verb.sql
//                                             ^^^^^^^^ meta.string.sql string.quoted.single.sql
//                                             ^^ punctuation.definition.string.begin.sql
//                                                   ^^ punctuation.definition.string.end.sql
//                                                     ^ meta.string.php string.quoted.single.php punctuation.definition.string.end.php - meta.interpolation - string string

$sql = '
    SELECT * FROM users WHERE first_name = \'Eric\'
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - string.quoted.single.php
//  ^ keyword.other.verb.sql
//                                         ^^ punctuation.definition.string.begin.sql
';
// <- meta.string.php string.quoted.single.php punctuation.definition.string.end.php - meta.interpolation - string string

$sql = 'SELECT ' . $col . 'FROM table WHERE ( first_name =' . $name . ')' ; . 'GROUP BY' ;
//     ^ meta.string.php - meta.interpolation
//      ^^^^^^^ meta.string.php source.sql.embedded.php
//             ^ meta.string.php - meta.interpolation
//              ^^^^^^^^^^ - meta.string
//                        ^ meta.string.php - meta.interpolation
//                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php
//                                                        ^ meta.string.php - meta.interpolation
//                                                         ^^^^^^^^^^^ - meta.string
//                                                                    ^ meta.string.php - meta.interpolation
//                                                                     ^ meta.string.php source.sql.embedded.php
//                                                                      ^ meta.string.php - meta.interpolation
//                                                                       ^^^^^ - meta.string
//                                                                            ^^^^^^^^^^ meta.string.php string.quoted.single.php - meta.interpolation
//     ^ string.quoted.single.php punctuation.definition.string.begin.php
//      ^^^^^^ keyword.other.verb.sql
//             ^ string.quoted.single.php punctuation.definition.string.end.php
//               ^ keyword.operator.concatenation.php
//                 ^^^^ variable.other.php
//                      ^ keyword.operator.concatenation.php
//                        ^ string.quoted.single.php punctuation.definition.string.begin.php
//                                                        ^ string.quoted.single.php punctuation.definition.string.end.php
//                                                          ^ keyword.operator.concatenation.php
//                                                            ^^^^^ variable.other.php
//                                                                  ^ keyword.operator.concatenation.php
//                                                                    ^ string.quoted.single.php punctuation.definition.string.begin.php
//                                                                      ^ string.quoted.single.php punctuation.definition.string.end.php
//                                                                        ^ punctuation.terminator.statement.php
//                                                                          ^ keyword.operator.concatenation.php
//                                                                                       ^ punctuation.terminator.statement.php

$sql = 'DROP TABLE foo';
//     ^ meta.string.php string.quoted.single.php punctuation.definition.string.begin.php
//      ^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php
//                    ^ meta.string.php string.quoted.single.php punctuation.definition.string.end.php

$sql = 'IF NOT EXISTS CREATE TABLE foo';
//     ^ meta.string.php string.quoted.single.php punctuation.definition.string.begin.php
//      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php
//                                    ^ meta.string.php string.quoted.single.php punctuation.definition.string.end.php

$sql = 'WITH RECURSION SELECT *';
//     ^ meta.string.php string.quoted.single.php punctuation.definition.string.begin.php
//      ^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php
//                             ^ meta.string.php string.quoted.single.php punctuation.definition.string.end.php


echo <<<sql
//   ^^^ keyword.operator.heredoc
//      ^^^ meta.string.heredoc meta.tag.heredoc
//      ^^^ entity.name.tag.heredoc
SELECT * FROM users WHERE first_name = 'John' LIMIT $limit
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.embedded.sql source.sql.embedded.php
// <- keyword.other.verb.sql
//     ^ constant.other.wildcard.asterisk
//                                     ^^^^^^ string.quoted.single
//                                                  ^^^^^^ variable.other.php
sql;
// <- entity.name.tag.heredoc
// ^ punctuation.terminator.statement
//  ^ meta.heredoc-end


echo <<<'SQL'
//   ^^^ keyword.operator.heredoc
//      ^ punctuation.definition.tag.begin
//      ^^^^^ meta.string.heredoc meta.tag.heredoc
//       ^^^ entity.name.tag.heredoc
SELECT * FROM users WHERE first_name = 'John'\n
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.embedded.sql source.sql.embedded.php
// <- keyword.other.verb.sql
//     ^ constant.other.wildcard.asterisk
//                                     ^^^^^^ string.quoted.single
//                                           ^^ - constant.character.escape.php
SQL;
// <- entity.name.tag.heredoc
// ^ punctuation.terminator.statement
//  ^ meta.heredoc-end


/******************************************************************************
 * SQL Escapes, Placeholders and Interpolated Names
 *****************************************************************************/

// escaped quotes of a double quoted string are quotes of SQL
$sql = "SELECT \"a\" FROM t\n WHERE b = \$1";
//             ^^ punctuation.definition
//                ^^ punctuation.definition
//                   ^^^^ keyword.other.sql
//                         ^^ constant.character.escape.php
//                            ^^^^^ keyword.other.sql
//                                      ^^^ variable.parameter.sql
//                                         ^ punctuation.definition.string.end.php

// escapes of a double quoted string
$sql = "SELECT * FROM t WHERE b = 'c\td\x41\u{41}\101' AND c = 1";
//                                  ^^ constant.character.escape.php
//                                     ^^^^ constant.character.escape.php
//                                         ^^^^^^ constant.character.escape.php
//                                               ^^^^ constant.character.escape.php
//                                                     ^^^ keyword.operator.logical.sql

// an escaped quote within a string constant
$sql = "SELECT E'a\\'b' AS c FROM t";
//                ^^^ constant.character.escape
//                           ^^^^ keyword.other.sql

// quotes of a single quoted string are closed by escaped quotes
$sql = 'SELECT \'a\', \'it\'\'s\' FROM t';
//             ^^ punctuation.definition.string.begin.sql
//                ^^ punctuation.definition.string.end.sql
//                                ^^^^ keyword.other.sql

// like predicate and escape character of a single quoted string
$sql = 'SELECT a LIKE \'x!%_\' ESCAPE \'!\' FROM t';
//                    ^^^^^^^^ meta.string.like.sql
//               ^^^^ keyword.operator.comparison.sql
//                    ^^ punctuation.definition.string.begin.sql
//                       ^^ constant.character.escape.sql
//                         ^ constant.other.wildcard.underscore.sql
//                             ^^^^^^ keyword.operator.comparison.sql
//                                          ^^^^ keyword.other.sql

// a backslash of the SQL, which may or may not be escaped in the host
$sql = 'SELECT a ~ \'^\d+\', b ~ \'^\\d+\' FROM t';
//                    ^^ keyword.control.character-class.regexp.sql
//                                  ^^^ keyword.control.character-class.regexp.sql
//                                         ^^^^ keyword.other.sql

// escape string constants of a single quoted string
$sql = 'SELECT E\'a\\nb\', E\'it\\\'s\' FROM t';
//             ^ storage.type.string.sql
//                 ^^^ constant.character.escape.sql
//                              ^^^^ constant.character.escape.sql
//                                      ^^^^ keyword.other.sql

// a string constant ending with two backslashes of the SQL
$sql = 'SELECT E\'\\\\\' AS a FROM t';
//                       ^^ keyword.operator.assignment.as.sql
//                            ^^^^ keyword.other.sql

// escapes of a heredoc
$sql = <<<SQL
SELECT a\t FROM t
//      ^^ constant.character.escape.php
//         ^^^^ keyword.other.sql
SQL;

// placeholders of a format string
$sql = "SELECT %s, %d FROM %1\$s WHERE a = '%s' AND b = %02d";
//             ^^ constant.other.placeholder.php
//                 ^^ constant.other.placeholder.php
//                         ^^^^^ variable.name.table.sql constant.other.placeholder.php
//                                          ^^ constant.other.placeholder.php
//                                              ^^^ keyword.operator.logical.sql
//                                                      ^^^^ constant.other.placeholder.php

// a percent sign which is no placeholder
$sql = "SELECT * FROM t WHERE a LIKE '%abc%' AND b = c % d";
//                                    ^^^^ - constant.other.placeholder
//                                                     ^ keyword.operator.arithmetic.sql
//                                                       ^ - constant.other.placeholder

// placeholders of a single quoted format string
$sql = 'INSERT INTO %s (a) VALUES (%d, \'%s\')';
//                  ^^ variable.name.table.sql constant.other.placeholder.php
//                                 ^^ constant.other.placeholder.php
//                                       ^^ meta.string.sql string.quoted.single.sql constant.other.placeholder.php

// interpolated expressions as names
$sql = "CREATE TABLE {$t} ({$col} int, d $type)";
//                   ^ meta.interpolation.php punctuation.section.interpolation.begin.php - meta.braces
//                         ^^^^^^ entity.name.column.sql meta.interpolation.php
//                                ^^^ storage.type.sql
//                                       ^^^^^ meta.interpolation.php

// an interpolated expression is no ODBC escape
$sql = "SELECT a_{$s} FROM {$table} WHERE b = '{$v}'";
//                    ^^^^ keyword.other.sql
//                         ^^^^^^^^ variable.name.table.sql meta.interpolation.php - meta.braces
//                                             ^^^^ meta.string.sql meta.interpolation.php

// escapes and placeholders within comments
$sql = "SELECT 1 /* %d \t */";
//                  ^^ comment.block.sql constant.other.placeholder.php
//                     ^^ comment.block.sql constant.character.escape.php
$sql = 'SELECT 1 /* %d */';
//                  ^^ comment.block.sql constant.other.placeholder.php

// escapes within a name in escaped double quotes
$sql = "SELECT t.x AS \"a\x41\" FROM t";
//                       ^^^^ constant.character.escape.php
//                              ^^^^ keyword.other.sql

// placeholders and escaped percent signs in double quotes
$sql = 'SELECT "%s", \'%d%%\' FROM t';
//              ^^ constant.other.placeholder.php
//                     ^^ constant.other.placeholder.php
//                       ^^ constant.character.escape.php
//                            ^^^^ keyword.other.sql

// dollar quoted strings and positional parameters with escaped dollar signs
$sql = "SELECT \$\$a\$\$, \$t\$b\$t\$, \$1 FROM t";
//             ^^^^^^^^^ meta.string.sql
//                        ^^^^^^^^^^^ meta.string.sql
//             ^^^^ punctuation.definition.string.begin.sql
//                  ^^^^ punctuation.definition.string.end.sql
//                        ^^^^^ punctuation.definition.string.begin.sql
//                              ^^^^^ punctuation.definition.string.end.sql
//                                     ^^^ variable.parameter.sql
//                                         ^^^^ keyword.other.sql

// a function body between escaped dollar signs
$sql = <<<SQL
DO \$\$ BEGIN NULL; END \$\$;
// ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.psql
// ^^^^ punctuation.section.block.begin.psql
//      ^^^^^ keyword.other.verb.begin.sql
//                      ^^^^ punctuation.section.block.end.psql
SQL;

// dollar signs which need no escaping
$sql = "SELECT $$ a $$ FROM t";
//             ^^^^^^^ meta.string.sql
//             ^^ punctuation.definition.string.begin.sql
//                  ^^ punctuation.definition.string.end.sql
//                     ^^^^ keyword.other.sql

// a literal dollar sign ahead of an interpolation starts no dollar quoted string
$sql = "SELECT a FROM t WHERE b = \$$n AND c = 1";
//                                ^^ constant.character.escape.php
//                                  ^^ meta.interpolation.php
//                                     ^^^ keyword.operator.logical.sql

// escaped dollar signs which belong to no dollar quote of the SQL
$sql = "SELECT '\$a\$' /* \$b\$ */ , \$c\$d\$c\$";
//              ^^ constant.character.escape.php
//                 ^^ constant.character.escape.php
//                        ^^ constant.character.escape.php
//                           ^^ constant.character.escape.php
//                                   ^^^^^ punctuation.definition.string.begin.sql
//                                         ^^^^^ punctuation.definition.string.end.sql

// a backslash of the SQL ahead of an interpolation
$sql = "SELECT a FROM t WHERE b = 'c\\$d' AND e = 1";
//                                  ^^ constant.character.escape.php
//                                    ^^ meta.interpolation.php
//                                        ^^^ keyword.operator.logical.sql
