# SYNTAX TEST "Packages/Perl/Perl.sublime-syntax"

=begin sql
# <- comment.block.documentation.perl entity.name.tag.pod.perl
#^^^^^^^^^^ comment.block.documentation.perl
#^^^^^ entity.name.tag.pod.perl
#     ^ - constant - entity
#      ^^^ constant.other.language-name.perl
  SELECT * FROM users
#^^^^^^^^^^^^^^^^^^^^^ comment.block.documentation.perl source.sql.embedded.perl
=end
# <- comment.block.documentation.perl entity.name.tag.pod.perl
#^^^ comment.block.documentation.perl entity.name.tag.pod.perl

=cut

$var = <<SQL;
#      ^^^^^^ meta.string.heredoc.perl
#      ^^ keyword.operator.heredoc.perl
#        ^^^ meta.tag.heredoc.perl entity.name.tag.heredoc.sql.perl
#           ^ punctuation.terminator.statement.perl
#            ^ - source.sql.embedded.perl
  SELECT * FROM users
# ^^^^^^^^^^^^^^^^^^^ meta.string.heredoc.perl source.sql.embedded.perl
SQL
# <- meta.string.heredoc.perl entity.name.tag.heredoc.sql.perl
#^^ meta.string.heredoc.perl entity.name.tag.heredoc.sql.perl

# interpolated variables as names
$q = <<SQL;
  UPDATE $t SET @c = $v WHERE a_${s} = $r->{id}
#        ^^ variable.name.table.sql meta.interpolation.perl
#           ^^^ keyword.other
#               ^^ meta.interpolation.perl
#                    ^^ meta.interpolation.perl
#                       ^^^^^ keyword.other.sql
#                               ^^^^ meta.interpolation.perl
#                                      ^^^^^^^^ meta.interpolation.perl
SQL

# an interpolation behind an operand is no operator
$q = <<"SQL";
  SELECT a @{b} FROM t ORDER BY a $dir
#          ^^^^ meta.interpolation.perl
#               ^^^^ keyword.other.sql
#                                 ^^^^ meta.interpolation.perl - variable.name.column
SQL

# escapes of the heredoc
$q = <<SQL;
  SELECT a\t, 'b\x41' FROM t WHERE c = \$1
#         ^^ constant.character.escape.perl
#               ^^ constant.character.escape
#                     ^^^^ keyword.other.sql
#                                      ^^^ variable.parameter.sql
SQL

# placeholders of a format string
$q = sprintf(<<SQL, @args);
  SELECT %s, %05.1f FROM %1$s WHERE a = '%s' AND b = %d
#        ^^ constant.other.placeholder.perl
#            ^^^^^^ constant.other.placeholder.perl
#                                        ^^ meta.string.sql string.quoted.single.sql constant.other.placeholder.perl
#                                                    ^^ constant.other.placeholder.perl
SQL

# hashes are not interpolated, a percent sign is no placeholder
$q = <<SQL;
  SELECT a % b FROM t WHERE c LIKE '%abc%%'
#          ^ keyword.operator.arithmetic.sql
#            ^ - constant.other.placeholder
#                                   ^^^^ - constant.other.placeholder - meta.interpolation
#                                       ^^ constant.character.escape.perl
SQL

# interpolations, placeholders and escapes within comments and quoted names
$q = <<SQL;
  SELECT t.x AS "$y%s\x41" /* $a %s \t */ FROM t
#                ^^ meta.interpolation.perl
#                  ^^ constant.other.placeholder.perl
#                    ^^^^ constant.character.escape.perl
#                             ^^ comment.block.sql meta.interpolation.perl
#                                ^^ comment.block.sql constant.other.placeholder.perl
#                                   ^^ comment.block.sql constant.character.escape.perl
#                                         ^^^^ keyword.other.sql
SQL

# an indented heredoc is interpolated, too
$q = <<~SQL;
    SELECT $a FROM t
#          ^^ meta.interpolation.perl
    SQL

# a single quoted heredoc is not
$q = <<'SQL';
  SELECT a\t, '$b' FROM t
#         ^^ - constant.character.escape.perl
#              ^^ - meta.interpolation
#                  ^^^^ keyword.other.sql
SQL

# an escaped double quote is a quote of SQL
$q = <<SQL;
  SELECT \"a\" FROM t
#        ^^ punctuation.definition
#           ^^ punctuation.definition
#              ^^^^ keyword.other.sql
SQL

# interpolations within a string constant
$q = <<SQL;
  SELECT a FROM t WHERE b = '$v' AND c = 'x $r->{id} y'
#                            ^^ meta.string.sql meta.interpolation.perl
#                                           ^^^^^^^^ meta.string.sql meta.interpolation.perl
#                                             ^^ punctuation.accessor.arrow.perl
#                                                    ^ string.quoted.single.sql - meta.interpolation
SQL
#^^ meta.tag.heredoc.perl entity.name.tag.heredoc.sql.perl

# a placeholder as a name, an interpolated variable in a quoted name
$q = <<SQL;
  SELECT a FROM %s WHERE b = 1
#               ^^ variable.name.table.sql constant.other.placeholder.perl
SQL
#^^ meta.tag.heredoc.perl entity.name.tag.heredoc.sql.perl

# an indented heredoc in double quotes
$q = <<~"SQL";
    SELECT $a FROM t
#^^^^^^^^^^^^^^^^^^^ meta.string.heredoc.perl source.sql.embedded.perl
#          ^^ meta.interpolation.perl
    SQL
#   ^^^ meta.tag.heredoc.perl entity.name.tag.heredoc.sql.perl

# an indented heredoc in single quotes is not interpolated
$q = <<~'SQL';
    SELECT '$a' FROM t
#^^^^^^^^^^^^^^^^^^^^^ meta.string.heredoc.perl source.sql.embedded.perl
#           ^^ - meta.interpolation
#               ^^^^ keyword.other.sql
    SQL
#   ^^^ meta.tag.heredoc.perl entity.name.tag.heredoc.sql.perl

# a backslash of the SQL ahead of an interpolation
$dbh->do(<<SQL);
  SELECT a FROM t WHERE b = 'c\\$d' AND e = 1
#                             ^^ constant.character.escape.perl
#                               ^^ meta.interpolation.perl
#                                   ^^^ keyword.operator.logical.sql
SQL

# dollar quoted strings and positional parameters need escaped dollar signs
$dbh->do(<<SQL);
  DO \$\$ BEGIN NULL; END \$\$;
#    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.psql
#    ^^^^ punctuation.section.block.begin.psql
#         ^^^^^ keyword.other.verb.begin.sql
#                         ^^^^ punctuation.section.block.end.psql
  SELECT \$t\$b\$t\$, \$1 FROM t
#        ^^^^^^^^^^^ meta.string.sql
#        ^^^^^ punctuation.definition.string.begin.sql
#              ^^^^^ punctuation.definition.string.end.sql
#                     ^^^ variable.parameter.sql
#                         ^^^^ keyword.other.sql
SQL

# a bare pair of dollar signs is the process id
$q = <<SQL;
  SELECT $$ FROM t
#        ^^ meta.interpolation.perl
#           ^^^^ keyword.other.sql
SQL

# escaped dollar signs which belong to no dollar quote of the SQL
$q = <<SQL;
  SELECT '\$a\$' /* \$b\$ */ , \$c\$d\$c\$
#         ^^ constant.character.escape.perl
#            ^^ constant.character.escape.perl
#                   ^^ constant.character.escape.perl
#                      ^^ constant.character.escape.perl
#                              ^^^^^ punctuation.definition.string.begin.sql
#                                    ^^^^^ punctuation.definition.string.end.sql
SQL
