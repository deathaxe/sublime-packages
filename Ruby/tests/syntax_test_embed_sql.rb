# SYNTAX TEST "Packages/Ruby/Ruby.sublime-syntax"

DB.fetch(<<-SQL, conn).name
#^^^^^^^^^^^^^^^^^^^^^^^^^^ source.ruby
#        ^^^^^^ meta.string.heredoc.ruby
#        ^^^ punctuation.definition.heredoc.ruby
#           ^^^ entity.name.tag.ruby
#              ^^^^^^^^^^^^ - meta.string - string
#              ^ punctuation.separator
#                    ^ punctuation.definition.group.end
SELECT * FROM #$users WHERE name = 'Mr. #$family';
#^^^^^^^^^^^^^ meta.string.heredoc.ruby source.sql.embedded.ruby - meta.interpolation
#             ^^^^^^^ meta.string.heredoc.ruby source.sql.embedded.ruby meta.interpolation.ruby variable.other.readwrite.global
#                    ^^^^^^^^^^^^^^ meta.string.heredoc.ruby source.sql.embedded.ruby - meta.string.sql - meta.interpolation
#                                  ^^^^^ meta.string.heredoc.ruby source.sql.embedded.ruby meta.string.sql string.quoted.single.sql - meta.interpolation
#                                       ^^^^^^^^ meta.string.heredoc.ruby source.sql.embedded.ruby meta.string.sql meta.interpolation.ruby variable.other.readwrite.global.ruby
#                                               ^ meta.string.heredoc.ruby source.sql.embedded.ruby meta.string.sql string.quoted.single.sql - meta.interpolation
-- id: #{id}
#^^^^^^^^^^^ meta.string.heredoc.ruby source.sql.embedded.ruby comment.line.double-dash.sql
#^ punctuation.definition.comment.sql
#      ^^^^^ meta.interpolation.ruby
#      ^^ punctuation.section.interpolation.begin.ruby
#        ^^ source.ruby.embedded.ruby
#          ^ punctuation.section.interpolation.end.ruby
#{no_comment}
# <- meta.string.heredoc.ruby source.sql.embedded.ruby meta.interpolation.ruby punctuation.section.interpolation.begin.ruby
#^^^^^^^^^^^^ meta.string.heredoc.ruby source.sql.embedded.ruby meta.interpolation.ruby
#^ punctuation.section.interpolation.begin.ruby
# ^^^^^^^^^^ source.ruby.embedded.ruby
#           ^ punctuation.section.interpolation.end.ruby
SQL
#^^ meta.string.heredoc.ruby meta.tag.heredoc.ruby entity.name.tag.ruby
#  ^ - meta.string - string.unquoted

_query = <<-SQL
  INSERT INTO items
#^^^^^^^^^^^^^^^^^^ meta.string.heredoc.ruby source.sql.embedded.ruby
# ^^^^^^ keyword.other.verb.sql
#        ^^^^ keyword.other.sql
#             ^^^^^ variable.name.table.sql
  VALUES (1, 2, 3)
SQL

# an interpolation behind an operand is no operator
q = <<~SQL
  SELECT a #{b} FROM t
#          ^^^^ meta.interpolation.ruby
#               ^^^^ keyword.other.sql
SQL

# interpolated variables and expressions as names
q = <<~SQL
  UPDATE #@t SET #{c} = #$v
#        ^^^ variable.name.table.sql meta.interpolation.ruby
#            ^^^ keyword.other
#                ^^^^ variable.name.column.sql meta.interpolation.ruby
#                       ^^^ meta.interpolation.ruby
SQL

# placeholders of a format string
q = format(<<~SQL, a, b)
  SELECT %s, %{n}, %<m>05.1f FROM %s WHERE a = '%s'
#        ^^ constant.other.placeholder.ruby
#            ^^^^ constant.other.placeholder.ruby
#                  ^^^^^^^^^ constant.other.placeholder.ruby
#                            ^^^^ keyword.other.sql
#                                 ^^ variable.name.table.sql constant.other.placeholder.ruby
#                                               ^^ meta.string.sql string.quoted.single.sql constant.other.placeholder.ruby
SQL

# a percent sign which is no placeholder
q = <<~SQL
  SELECT a % b FROM t WHERE c LIKE '%abc%%'
#          ^ keyword.operator.arithmetic.sql
#            ^ - constant.other.placeholder
#                                   ^^^^ - constant.other.placeholder
#                                       ^^ constant.other.placeholder.ruby
SQL

# placeholders and escapes within comments
q = <<~SQL
  SELECT 1 /* %s \t */
#             ^^ comment.block.sql constant.other.placeholder.ruby
#                ^^ comment.block.sql constant.character.escape.ruby
SQL

# placeholders and escapes within quoted names
q = <<~SQL
  SELECT t.a AS "%s\x41" FROM t
#                ^^ constant.other.placeholder.ruby
#                  ^^^^ constant.character.escape.ruby
#                        ^^^^ keyword.other.sql
SQL

# escapes in code and in strings
q = <<~SQL
  SELECT a\t FROM t WHERE b = 'c\td'
#         ^^ constant.character.escape.ruby
#            ^^^^ keyword.other.sql
#                               ^^ meta.string.sql string.quoted.single.sql constant.character.escape.ruby
SQL

# an interpolated clause behind a literal
q = <<~SQL
  SELECT a FROM t WHERE b = 1 #{c} ORDER BY d
#                             ^^^^ meta.interpolation.ruby - comment
#                                  ^^^^^ keyword.other
SQL

# escapes and interpolations between the keywords and operands of a statement
q = <<~SQL
  CREATE #{t} TABLE x (a int DEFAULT 1\t)
#        ^^^^ meta.interpolation.ruby - variable.name.column
#             ^^^^^ meta.table.sql keyword.other
#                                     ^^ constant.character.escape.ruby
SQL

# a backslash of the SQL, doubled for Ruby, escapes a quote of the SQL
q = <<~SQL
  SELECT E'b\\'c', 'd\\', x FROM t
#        ^^^^^^^^ meta.string.sql
#                ^^ - meta.string.sql
#                  ^^^^^ meta.string.sql
#                       ^^^^^^^^^^ - meta.string.sql
#           ^^^ constant.character.escape.sql
#                         ^ variable.name.column.sql
#                           ^^^^ keyword.other.sql
SQL

# escapes of a regular expression of the SQL
q = <<~SQL
  SELECT a FROM t WHERE a ~ '\\(\\d+' AND b = 1
#                            ^^^ constant.character.escape
#                               ^^^ keyword.control.character-class
#                                     ^^^ keyword.operator.logical.sql
SQL

# a backslash of the SQL ahead of an interpolation
q = <<~SQL
  SELECT a FROM t WHERE b = 'c\\#{d}' AND e = 1
#                             ^^ constant.character.escape.ruby
#                               ^^^^ meta.interpolation.ruby
#                                     ^^^ keyword.operator.logical.sql
SQL

# an escaped quote is a quote of the SQL, as Ruby removes the backslash
q = <<~SQL
  SELECT \'x\', e FROM t
#        ^^^^^ meta.string.sql
#             ^^^^^^^^^^ - meta.string.sql
#        ^^ punctuation.definition.string.begin.sql
#           ^^ punctuation.definition.string.end.sql
#                 ^^^^ keyword.other.sql
SQL

# escaped double quotes and control characters
q = <<~SQL
  SELECT \"a\", '\C-\M-x' FROM t
#        ^^^^^ variable.name.column.sql
#        ^^ punctuation.definition.identifier.begin.sql
#           ^^ punctuation.definition.identifier.end.sql
#                ^^^^^^^ constant.character.escape.ruby
#                         ^^^^ keyword.other.sql
SQL
