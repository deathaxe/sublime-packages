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
//             ^ meta.table-name.sql
//              ^ punctuation.accessor.dot.sql
//               ^^^^ meta.column-name.sql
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
//                              ^^^^^^ meta.string.php source.sql.embedded.php meta.table-name.sql meta.interpolation.php
//                                    ^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - meta.interpolation
//                                           ^ punctuation.section.group.begin.sql
//                                             ^^^^^^^^^^ meta.column-name.sql - variable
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
//             ^ meta.column-name.sql
//               ^^^^^ keyword.other.sql
//                     ^^ meta.column-name.sql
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
//                                             ^^ constant.character.escape.php
//                                                   ^^ constant.character.escape.php
//                                                     ^ meta.string.php string.quoted.single.php punctuation.definition.string.end.php - meta.interpolation - string string

$sql = '
    SELECT * FROM users WHERE first_name = \'Eric\'
//^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.php source.sql.embedded.php - string.quoted.single.php
//  ^ keyword.other.verb.sql
//                                         ^^ constant.character.escape.php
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
