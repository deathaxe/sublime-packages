# SYNTAX TEST "Packages/Python/Python.sublime-syntax"

########################################################
# SQL is embedded into strings starting with a statement
########################################################

conn.execute("SELECT * FROM foobar")
#              ^ meta.string.python keyword.other

conn.execute('SELECT * FROM foobar')
#              ^ keyword.other

conn.execute(U"SELECT * FROM foobar")
#             ^ meta.string.python string.quoted.double.python punctuation.definition.string.begin.python
#              ^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql
#                                  ^ meta.string.python string.quoted.double.python punctuation.definition.string.end.python
#              ^ keyword.other

conn.execute(U'SELECT * FROM foobar')
#             ^ meta.string.python string.quoted.single.python punctuation.definition.string.begin.python
#              ^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql
#                                  ^ meta.string.python string.quoted.single.python punctuation.definition.string.end.python
#              ^ keyword.other

# In this example, the Python string is not raw, so \t is a python escape
conn.execute(u"SELECT * FROM foobar WHERE foo = '\t'")
#            ^ storage.type.string.python
#             ^ meta.string.python string.quoted.double.python punctuation.definition.string.begin.python
#              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql
#              ^ keyword.other
#                                                 ^ constant.character.escape.python
#                                                   ^ meta.string.python string.quoted.double.python punctuation.definition.string.end.python

conn.execute(u'SELECT * FROM foobar')
#             ^ meta.string.python string.quoted.single.python punctuation.definition.string.begin.python
#              ^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql
#                                  ^ meta.string.python string.quoted.single.python punctuation.definition.string.end.python
#              ^ keyword.other

# In this example, the Python string is raw, so the \b should be a SQL escape
# of an escape string constant
conn.execute(r"SELECT * FROM foobar WHERE baz = E'\b'")
#              ^ meta.string.python keyword.other
#                                                  ^ constant.character.escape.sql

# This tests to ensure the Python placeholder will be highlighted even in a raw SQL string
conn.execute(r'SELECT * FROM foobar WHERE %s')
#              ^ keyword.other
#                                         ^ constant.other.placeholder.python

conn.execute(r"SELECT * FROM foobar")
#              ^ keyword.other

conn.execute(r'SELECT * FROM foobar')
#              ^ keyword.other

conn.execute(r"""SELECT * FROM foobar WHERE %s and foo = E'\t'""")
#                 ^ keyword.other
#                                            ^ constant.other.placeholder.python
#                                                           ^ constant.character.escape.sql

# Capital R prevents all syntax embedding
conn.execute(R'SELECT * FROM foobar')
#              ^ meta.string.python - keyword.other

conn.execute(R"SELECT * FROM foobar")
#              ^ - keyword.other

conn.execute(R"""SELECT * FROM foobar""")
#                ^ - keyword.other

conn.execute(r'''SELECT * FROM foobar''')
#                 ^ keyword.other

conn.execute(u"""SELECT * FROM foobar WHERE %s and foo = '\t'""")
#                 ^ keyword.other
#                                            ^ constant.other.placeholder.python
#                                                          ^ constant.character.escape.python

##############
# String types
##############

# SQL in a double-quoted string
sql = "SELECT a" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^ meta.string.python meta.statement.select.sql
#              ^ meta.string.python - meta.statement
#               ^^^^ - meta.statement - meta.string
#     ^ string.quoted.double.python punctuation.definition.string.begin.python
#      ^^^^^^^^ source.sql.embedded.python
#              ^ string.quoted.double.python punctuation.definition.string.end.python
#                ^^^ - source.sql
#                ^ keyword.operator.arithmetic.python

# SQL in a double-quoted string with prefix u
sql = u"SELECT a" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ meta.string.python - meta.statement
#                ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^ string.quoted.double.python punctuation.definition.string.begin.python
#       ^^^^^^^^ source.sql.embedded.python
#               ^ string.quoted.double.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# SQL in a double-quoted string with prefix U
sql = U"SELECT a" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ meta.string.python - meta.statement
#                ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^ string.quoted.double.python punctuation.definition.string.begin.python
#       ^^^^^^^^ source.sql.embedded.python
#               ^ string.quoted.double.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# SQL in a single-quoted string
sql = 'SELECT a' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^ meta.string.python meta.statement.select.sql
#              ^ meta.string.python - meta.statement
#               ^^^^ - meta.statement - meta.string
#     ^ string.quoted.single.python punctuation.definition.string.begin.python
#      ^^^^^^^^ source.sql.embedded.python
#              ^ string.quoted.single.python punctuation.definition.string.end.python
#                ^^^ - source.sql
#                ^ keyword.operator.arithmetic.python

# SQL in a single-quoted string with prefix u
sql = u'SELECT a' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ meta.string.python - meta.statement
#                ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^ string.quoted.single.python punctuation.definition.string.begin.python
#       ^^^^^^^^ source.sql.embedded.python
#               ^ string.quoted.single.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# SQL in a single-quoted string with prefix U
sql = U'SELECT a' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ meta.string.python - meta.statement
#                ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^ string.quoted.single.python punctuation.definition.string.begin.python
#       ^^^^^^^^ source.sql.embedded.python
#               ^ string.quoted.single.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# SQL in a triple-double-quoted string with prefix u
sql = u"""SELECT a""" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^^^ string.quoted.double.block.python punctuation.definition.string.begin.python
#         ^^^^^^^^ source.sql.embedded.python
#                 ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# SQL in a triple-double-quoted string with prefix U
sql = U"""SELECT a""" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^^^ string.quoted.double.block.python punctuation.definition.string.begin.python
#         ^^^^^^^^ source.sql.embedded.python
#                 ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# SQL in a triple-single-quoted string with prefix u
sql = u'''SELECT a''' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^^^ string.quoted.single.block.python punctuation.definition.string.begin.python
#         ^^^^^^^^ source.sql.embedded.python
#                 ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# SQL in a triple-single-quoted string with prefix U
sql = U'''SELECT a''' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^^^ string.quoted.single.block.python punctuation.definition.string.begin.python
#         ^^^^^^^^ source.sql.embedded.python
#                 ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# SQL in a raw double-quoted string with prefix r
sql = r"SELECT a" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ meta.string.python - meta.statement
#                ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^ string.quoted.double.python punctuation.definition.string.begin.python
#       ^^^^^^^^ source.sql.embedded.python
#               ^ string.quoted.double.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# SQL in a raw double-quoted string with prefix ur
sql = ur"SELECT a" + y
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement
#        ^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ meta.string.python - meta.statement
#                 ^^^^ - meta.statement - meta.string
#     ^^ storage.type.string.python
#       ^ string.quoted.double.python punctuation.definition.string.begin.python
#        ^^^^^^^^ source.sql.embedded.python
#                ^ string.quoted.double.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# SQL in a raw double-quoted string with prefix Ur
sql = Ur"SELECT a" + y
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement
#        ^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ meta.string.python - meta.statement
#                 ^^^^ - meta.statement - meta.string
#     ^^ storage.type.string.python
#       ^ string.quoted.double.python punctuation.definition.string.begin.python
#        ^^^^^^^^ source.sql.embedded.python
#                ^ string.quoted.double.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# SQL in a raw single-quoted string with prefix r
sql = r'SELECT a' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ meta.string.python - meta.statement
#                ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^ string.quoted.single.python punctuation.definition.string.begin.python
#       ^^^^^^^^ source.sql.embedded.python
#               ^ string.quoted.single.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# SQL in a raw single-quoted string with prefix ur
sql = ur'SELECT a' + y
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement
#        ^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ meta.string.python - meta.statement
#                 ^^^^ - meta.statement - meta.string
#     ^^ storage.type.string.python
#       ^ string.quoted.single.python punctuation.definition.string.begin.python
#        ^^^^^^^^ source.sql.embedded.python
#                ^ string.quoted.single.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# SQL in a raw single-quoted string with prefix Ur
sql = Ur'SELECT a' + y
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement
#        ^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ meta.string.python - meta.statement
#                 ^^^^ - meta.statement - meta.string
#     ^^ storage.type.string.python
#       ^ string.quoted.single.python punctuation.definition.string.begin.python
#        ^^^^^^^^ source.sql.embedded.python
#                ^ string.quoted.single.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# SQL in a raw triple-double-quoted string with prefix r
sql = r"""SELECT a""" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^^^ string.quoted.double.block.python punctuation.definition.string.begin.python
#         ^^^^^^^^ source.sql.embedded.python
#                 ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# SQL in a raw triple-double-quoted string with prefix ur
sql = ur"""SELECT a""" + y
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^^^ meta.string.python - meta.statement
#          ^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^^^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#     ^^ storage.type.string.python
#       ^^^ string.quoted.double.block.python punctuation.definition.string.begin.python
#          ^^^^^^^^ source.sql.embedded.python
#                  ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# SQL in a raw triple-double-quoted string with prefix Ur
sql = Ur"""SELECT a""" + y
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^^^ meta.string.python - meta.statement
#          ^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^^^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#     ^^ storage.type.string.python
#       ^^^ string.quoted.double.block.python punctuation.definition.string.begin.python
#          ^^^^^^^^ source.sql.embedded.python
#                  ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# SQL in a raw triple-single-quoted string with prefix r
sql = r'''SELECT a''' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#     ^ storage.type.string.python
#      ^^^ string.quoted.single.block.python punctuation.definition.string.begin.python
#         ^^^^^^^^ source.sql.embedded.python
#                 ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# SQL in a raw triple-single-quoted string with prefix ur
sql = ur'''SELECT a''' + y
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^^^ meta.string.python - meta.statement
#          ^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^^^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#     ^^ storage.type.string.python
#       ^^^ string.quoted.single.block.python punctuation.definition.string.begin.python
#          ^^^^^^^^ source.sql.embedded.python
#                  ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# SQL in a raw triple-single-quoted string with prefix Ur
sql = Ur'''SELECT a''' + y
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^^^ meta.string.python - meta.statement
#          ^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^^^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#     ^^ storage.type.string.python
#       ^^^ string.quoted.single.block.python punctuation.definition.string.begin.python
#          ^^^^^^^^ source.sql.embedded.python
#                  ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# no SQL in bytes
sql = b"SELECT a FROM t"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in bytes with single quotes
sql = b'SELECT a FROM t'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in bytes
sql = B"SELECT a FROM t"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in bytes with single quotes
sql = B'SELECT a FROM t'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw bytes
sql = rb"SELECT a FROM t"
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ meta.string.python meta.mode.basic.regexp - meta.statement
#                       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw bytes with single quotes
sql = rb'SELECT a FROM t'
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ meta.string.python meta.mode.basic.regexp - meta.statement
#                       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw bytes
sql = br"SELECT a FROM t"
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ meta.string.python meta.mode.basic.regexp - meta.statement
#                       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw bytes with single quotes
sql = br'SELECT a FROM t'
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ meta.string.python meta.mode.basic.regexp - meta.statement
#                       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ - source.sql

# no SQL in f-strings
sql = f"SELECT a FROM t"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in f-strings with single quotes
sql = f'SELECT a FROM t'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw f-strings
sql = rf"SELECT a FROM t"
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ meta.string.python meta.mode.basic.regexp - meta.statement
#                       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw f-strings with single quotes
sql = rf'SELECT a FROM t'
# <- - meta.statement - meta.string
# ^^^^^^ - meta.statement - meta.string
#       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ meta.string.python meta.mode.basic.regexp - meta.statement
#                       ^ meta.string.python - meta.statement - meta.mode.basic
#        ^^^^^^^^^^^^^^^ - source.sql

# no SQL in t-strings
sql = t"SELECT a FROM t"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in t-strings with single quotes
sql = t'SELECT a FROM t'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw double-quoted strings with capital R
sql = R"SELECT a FROM t"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw single-quoted strings with capital R
sql = R'SELECT a FROM t'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw triple-double-quoted strings with capital R
sql = R"""SELECT a FROM t"""
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^ - source.sql

# no SQL in raw triple-single-quoted strings with capital R
sql = R'''SELECT a FROM t'''
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^^^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^ - source.sql

##############################
# Unclosed strings end the SQL
##############################

bad_string = 'SELECT * FROM users
#                                ^ invalid.illegal.unclosed-string

# the end of a double-quoted string ends an SQL literal
sql = "SELECT 'b" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^ meta.string.python meta.statement.select.sql meta.string.sql
#               ^ meta.string.python - meta.statement
#                ^^^^ - meta.statement - meta.string
#               ^ string.quoted.double.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# the end of a double-quoted string ends an SQL quoted name
sql = "SELECT \"b" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ meta.string.python - meta.statement
#                 ^^^^ - meta.statement - meta.string
#               ^ variable.name.column.sql
#                ^ string.quoted.double.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# the end of a double-quoted string ends an SQL comment
sql = "SELECT a /* b" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                   ^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#                  ^ comment.block.sql
#                   ^ string.quoted.double.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# the end of a double-quoted string ends an SQL group
sql = "SELECT (a" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql - meta.group
#             ^^ meta.string.python meta.statement.select.sql meta.group.sql
#               ^ meta.string.python - meta.statement - meta.group
#                ^^^^ - meta.statement - meta.string
#              ^ variable.name.column.sql
#               ^ string.quoted.double.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# the end of a single-quoted string ends an SQL literal
sql = 'SELECT \'b' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                ^ meta.string.python - meta.statement
#                 ^^^^ - meta.statement - meta.string
#                ^ string.quoted.single.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# the end of a single-quoted string ends an SQL quoted name
sql = 'SELECT "b' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ meta.string.python - meta.statement
#                ^^^^ - meta.statement - meta.string
#              ^ variable.name.column.sql
#               ^ string.quoted.single.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# the end of a single-quoted string ends an SQL comment
sql = 'SELECT a /* b' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                   ^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#                  ^ comment.block.sql
#                   ^ string.quoted.single.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# the end of a single-quoted string ends an SQL group
sql = 'SELECT (a' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql - meta.group
#             ^^ meta.string.python meta.statement.select.sql meta.group.sql
#               ^ meta.string.python - meta.statement - meta.group
#                ^^^^ - meta.statement - meta.string
#              ^ variable.name.column.sql
#               ^ string.quoted.single.python punctuation.definition.string.end.python
#                 ^^^ - source.sql
#                 ^ keyword.operator.arithmetic.python

# the end of a triple-double-quoted string ends an SQL literal
sql = """SELECT 'b""" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^ meta.string.python meta.statement.select.sql meta.string.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#                 ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# the end of a triple-double-quoted string ends an SQL quoted name
sql = """SELECT "b""" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#                ^ variable.name.column.sql
#                 ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# the end of a triple-double-quoted string ends an SQL comment
sql = """SELECT a /* b""" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                     ^^^ meta.string.python - meta.statement
#                        ^^^^ - meta.statement - meta.string
#                    ^ comment.block.sql
#                     ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                         ^^^ - source.sql
#                         ^ keyword.operator.arithmetic.python

# the end of a triple-double-quoted string ends an SQL group
sql = """SELECT (a""" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql - meta.group
#               ^^ meta.string.python meta.statement.select.sql meta.group.sql
#                 ^^^ meta.string.python - meta.statement - meta.group
#                    ^^^^ - meta.statement - meta.string
#                ^ variable.name.column.sql
#                 ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# the end of a triple-single-quoted string ends an SQL literal
sql = '''SELECT 'b''' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^ meta.string.python meta.statement.select.sql meta.string.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#                 ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# the end of a triple-single-quoted string ends an SQL quoted name
sql = '''SELECT "b''' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^^^ meta.string.python - meta.statement
#                    ^^^^ - meta.statement - meta.string
#                ^ variable.name.column.sql
#                 ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# the end of a triple-single-quoted string ends an SQL comment
sql = '''SELECT a /* b''' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                     ^^^ meta.string.python - meta.statement
#                        ^^^^ - meta.statement - meta.string
#                    ^ comment.block.sql
#                     ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                         ^^^ - source.sql
#                         ^ keyword.operator.arithmetic.python

# the end of a triple-single-quoted string ends an SQL group
sql = '''SELECT (a''' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql - meta.group
#               ^^ meta.string.python meta.statement.select.sql meta.group.sql
#                 ^^^ meta.string.python - meta.statement - meta.group
#                    ^^^^ - meta.statement - meta.string
#                ^ variable.name.column.sql
#                 ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                     ^^^ - source.sql
#                     ^ keyword.operator.arithmetic.python

# the end of a raw double-quoted string ends an SQL literal
sql = r"SELECT 'b" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql
#              ^^ meta.string.python meta.statement.select.sql meta.string.sql
#                ^ meta.string.python - meta.statement
#                 ^^^^ - meta.statement - meta.string
#                ^ string.quoted.double.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# the end of a raw double-quoted string ends an SQL comment
sql = r"SELECT a /* b" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                    ^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#                   ^ comment.block.sql
#                    ^ string.quoted.double.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# the end of a raw double-quoted string ends an SQL group
sql = r"SELECT (a" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql - meta.group
#              ^^ meta.string.python meta.statement.select.sql meta.group.sql
#                ^ meta.string.python - meta.statement - meta.group
#                 ^^^^ - meta.statement - meta.string
#               ^ variable.name.column.sql
#                ^ string.quoted.double.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# the end of a raw single-quoted string ends an SQL quoted name
sql = r'SELECT "b' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ meta.string.python - meta.statement
#                 ^^^^ - meta.statement - meta.string
#               ^ variable.name.column.sql
#                ^ string.quoted.single.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# the end of a raw single-quoted string ends an SQL comment
sql = r'SELECT a /* b' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                    ^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#                   ^ comment.block.sql
#                    ^ string.quoted.single.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# the end of a raw single-quoted string ends an SQL group
sql = r'SELECT (a' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql - meta.group
#              ^^ meta.string.python meta.statement.select.sql meta.group.sql
#                ^ meta.string.python - meta.statement - meta.group
#                 ^^^^ - meta.statement - meta.string
#               ^ variable.name.column.sql
#                ^ string.quoted.single.python punctuation.definition.string.end.python
#                  ^^^ - source.sql
#                  ^ keyword.operator.arithmetic.python

# the end of a raw triple-double-quoted string ends an SQL literal
sql = r"""SELECT 'b""" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^ meta.string.python meta.statement.select.sql
#                ^^ meta.string.python meta.statement.select.sql meta.string.sql
#                  ^^^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#                  ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# the end of a raw triple-double-quoted string ends an SQL quoted name
sql = r"""SELECT "b""" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^^^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#                 ^ variable.name.column.sql
#                  ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# the end of a raw triple-double-quoted string ends an SQL comment
sql = r"""SELECT a /* b""" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                      ^^^ meta.string.python - meta.statement
#                         ^^^^ - meta.statement - meta.string
#                     ^ comment.block.sql
#                      ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                          ^^^ - source.sql
#                          ^ keyword.operator.arithmetic.python

# the end of a raw triple-double-quoted string ends an SQL group
sql = r"""SELECT (a""" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^ meta.string.python meta.statement.select.sql - meta.group
#                ^^ meta.string.python meta.statement.select.sql meta.group.sql
#                  ^^^ meta.string.python - meta.statement - meta.group
#                     ^^^^ - meta.statement - meta.string
#                 ^ variable.name.column.sql
#                  ^^^ string.quoted.double.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# the end of a raw triple-single-quoted string ends an SQL literal
sql = r'''SELECT 'b''' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^ meta.string.python meta.statement.select.sql
#                ^^ meta.string.python meta.statement.select.sql meta.string.sql
#                  ^^^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#                  ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# the end of a raw triple-single-quoted string ends an SQL quoted name
sql = r'''SELECT "b''' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^^^ meta.string.python - meta.statement
#                     ^^^^ - meta.statement - meta.string
#                 ^ variable.name.column.sql
#                  ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# the end of a raw triple-single-quoted string ends an SQL comment
sql = r'''SELECT a /* b''' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                      ^^^ meta.string.python - meta.statement
#                         ^^^^ - meta.statement - meta.string
#                     ^ comment.block.sql
#                      ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                          ^^^ - source.sql
#                          ^ keyword.operator.arithmetic.python

# the end of a raw triple-single-quoted string ends an SQL group
sql = r'''SELECT (a''' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^ meta.string.python meta.statement.select.sql - meta.group
#                ^^ meta.string.python meta.statement.select.sql meta.group.sql
#                  ^^^ meta.string.python - meta.statement - meta.group
#                     ^^^^ - meta.statement - meta.string
#                 ^ variable.name.column.sql
#                  ^^^ string.quoted.single.block.python punctuation.definition.string.end.python
#                      ^^^ - source.sql
#                      ^ keyword.operator.arithmetic.python

# unclosed double-quoted string
sql = "SELECT a FROM t
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#      ^^^^^^^^^^^^^^^ source.sql.embedded.python
#                     ^ invalid.illegal.unclosed-string.python

# unclosed single-quoted string
sql = 'SELECT a FROM t
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#      ^^^^^^^^^^^^^^^ source.sql.embedded.python
#                     ^ invalid.illegal.unclosed-string.python

# unclosed raw double-quoted string
sql = r"SELECT a FROM t
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#       ^^^^^^^^^^^^^^^ source.sql.embedded.python
#                      ^ invalid.illegal.unclosed-string.python

# unclosed raw single-quoted string
sql = r'SELECT a FROM t
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#       ^^^^^^^^^^^^^^^ source.sql.embedded.python
#                      ^ invalid.illegal.unclosed-string.python

# an escaped quote does not end a double-quoted string
sql = "SELECT a /* \" b */ FROM t" + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                ^ meta.string.python - meta.statement
#                                 ^^^^ - meta.statement - meta.string
#                     ^ comment.block.sql
#                          ^^^^ keyword.other
#                                  ^ keyword.operator.arithmetic.python

# an escaped quote does not end a single-quoted string
sql = 'SELECT a /* \' b */ FROM t' + y
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                ^ meta.string.python - meta.statement
#                                 ^^^^ - meta.statement - meta.string
#                     ^ comment.block.sql
#                          ^^^^ keyword.other
#                                  ^ keyword.operator.arithmetic.python

# an escaped quote does not end a raw double-quoted string
sql = r"SELECT a /* \" b */ FROM t" + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                 ^ meta.string.python - meta.statement
#                                  ^^^^ - meta.statement - meta.string
#                      ^ comment.block.sql
#                           ^^^^ keyword.other
#                                   ^ keyword.operator.arithmetic.python

# an escaped quote does not end a raw single-quoted string
sql = r'SELECT a /* \' b */ FROM t' + y
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                 ^ meta.string.python - meta.statement
#                                  ^^^^ - meta.statement - meta.string
#                      ^ comment.block.sql
#                           ^^^^ keyword.other
#                                   ^ keyword.operator.arithmetic.python

######################
# Multiline statements
######################

query = \
    """
    SELECT
        (
        SELECT CASE field
            WHEN 1
            THEN -- comment's say that
#                              ^ source.sql comment.line.double-dash
                EXISTS(
                select 1)
            ELSE NULL
        END) as result
    """ + test
#   ^^^ meta.string.python string.quoted.double.block.python punctuation.definition.string.end.python
#       ^ keyword.operator.arithmetic.python
#         ^^^^ variable.other.python - meta.path

query = \
    r"""

    SELECT
        (
        SELECT CASE field
            WHEN 1
            THEN -- comment's say that
#                              ^ source.sql comment.line.double-dash
                EXISTS(
                select 1)
            ELSE NULL
        END) as result
    """

query = \
'''
SELECT
    (
    SELECT CASE field
        WHEN 1
        THEN -- comment's say that
#                              ^ source.sql comment.line.double-dash
            EXISTS(
            select 1)
        ELSE NULL
    END) as result
'''

query = """
    WITH OrderedOrders AS
    (
        SELECT SalesOrderID, OrderDate,
        ROW_NUMBER() OVER (ORDER BY OrderDate) AS "RowNumber"
        FROM Sales.SalesOrderHeader
    )
    SELECT *
    FROM OrderedOrders
    WHERE RowNumber BETWEEN 50 AND 60"""
#   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql - string

query = """
    MERGE INTO some_table
    USING another_table
    ON some_table.id = another_table.id
    WHEN MATCHED THEN
        UPDATE
        SET col1 = another_table.col1"""
# ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql - string

sql = 'SELECT * FROM foo -- bar baz'
#       ^ source.sql
#                            ^ source.sql comment.line.double-dash
#                                  ^ punctuation.definition.string.end.python - source.sql

sql = 'SELECT \'colname\' FROM \"table\" '
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql.embedded.python meta.statement.select.sql
#             ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
#                              ^^^^^^^^^ variable.name.table.sql

sql = "SELECT \"colname\" FROM \"table\" "
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql.embedded.python meta.statement.select.sql
#             ^^^^^^^^^^^ variable.name.column.sql
#                              ^^^^^^^^^ variable.name.table.sql

sql = "SELECT {col:r} FROM {table:s} "
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql.embedded.python meta.statement.select.sql
#             ^^^^^^^ constant.other.placeholder.python
#                          ^^^^^^^^^ constant.other.placeholder.python

sql = "SELECT %(col)s FROM %(table)s "
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql.embedded.python meta.statement.select.sql
#             ^^^^^^^ constant.other.placeholder.python
#                          ^^^^^^^^^ constant.other.placeholder.python

#########################
# Detection of statements
#########################

sql = 'SELECT * FROM users'
#     ^ meta.string.python string.quoted.single.python punctuation.definition.string.begin.python
#      ^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql - string
#                         ^ meta.string.python string.quoted.single.python punctuation.definition.string.end.python

sql = 'DROP TABLE foo'
#     ^ meta.string.python string.quoted.single.python punctuation.definition.string.begin.python
#      ^^^^^^^^^^^^^^ meta.string.python source.sql - string
#                    ^ meta.string.python string.quoted.single.python punctuation.definition.string.end.python

sql = 'UPDATE users'
#     ^ meta.string.python string.quoted.single.python punctuation.definition.string.begin.python
#      ^^^^^^^^^^^^ meta.string.python source.sql - string
#                  ^ meta.string.python string.quoted.single.python punctuation.definition.string.end.python

sql = 'TRUNCATE foo'
#     ^ meta.string.python string.quoted.single.python punctuation.definition.string.begin.python
#      ^^^^^^^^^^^^ meta.string.python source.sql - string
#                  ^ meta.string.python string.quoted.single.python punctuation.definition.string.end.python


sql = "SELECT * FROM users"
#     ^ meta.string.python string.quoted.double.python punctuation.definition.string.begin.python
#      ^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql - string
#                         ^ meta.string.python string.quoted.double.python punctuation.definition.string.end.python

sql = "DROP TABLE foo"
#     ^ meta.string.python string.quoted.double.python punctuation.definition.string.begin.python
#      ^^^^^^^^^^^^^^ meta.string.python source.sql - string
#                    ^ meta.string.python string.quoted.double.python punctuation.definition.string.end.python

sql = "UPDATE users"
#     ^ meta.string.python string.quoted.double.python punctuation.definition.string.begin.python
#      ^^^^^^^^^^^^ meta.string.python source.sql - string
#                  ^ meta.string.python string.quoted.double.python punctuation.definition.string.end.python

sql = "TRUNCATE foo"
#     ^ meta.string.python string.quoted.double.python punctuation.definition.string.begin.python
#      ^^^^^^^^^^^^ meta.string.python source.sql - string
#                  ^ meta.string.python string.quoted.double.python punctuation.definition.string.end.python

sql = "SELECT lastname FROM users \
    WHERE passphrase LIKE 'abc'"
#^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql - string.quoted.double
#                              ^ meta.string.python string.quoted.double.python punctuation.definition.string.end.python

sql = "BEGIN TRANSACTION; \
    DELETE FROM HumanResources.JobCandidate  \
    WHERE JobCandidateID = 13; \
    COMMIT;"
#   ^^^^^^ meta.string.python source.sql - string

sql = "DELETE FROM HumanResources.JobCandidate WHERE JobCandidateID = 13;"
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql - string.quoted

sql = Ur"SELECT lastname FROM users \
    WHERE passphrase LIKE 'abc'"
#^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python source.sql - string.quoted.double
#                              ^ meta.string.python string.quoted.double.python punctuation.definition.string.end.python

# statement starting with INSERT
sql = "INSERT INTO t VALUES (1)"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.insert.sql - meta.group
#                           ^^^ meta.string.python meta.statement.insert.sql meta.group.sql
#                              ^ meta.string.python - meta.statement - meta.group
#      ^^^^^^^^^^^^^^^^^^^^^^^^ source.sql.embedded.python

# statement starting with REPLACE
sql = "REPLACE INTO t VALUES (1)"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#                     ^^^^^^^ meta.string.python meta.statement.values.sql - meta.group
#                            ^^^ meta.string.python meta.statement.values.sql meta.group.sql
#                               ^ meta.string.python - meta.statement - meta.group
#      ^^^^^^^^^^^^^^^^^^^^^^^^^ source.sql.embedded.python

# statement starting with ADD
sql = "ADD COLUMN c int"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^ source.sql.embedded.python

# statement starting with ALTER
sql = "ALTER TABLE t ADD c int"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^ meta.string.python meta.statement.alter.sql - meta.table
#            ^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.alter.sql meta.table.sql
#                             ^ meta.string.python - meta.statement - meta.table
#      ^^^^^^^^^^^^^^^^^^^^^^^ source.sql.embedded.python

# statement starting with DECLARE
sql = "DECLARE c CURSOR FOR SELECT 1"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.declare.sql - meta.statement.select
#                           ^^^^^^^^ meta.string.python meta.statement.declare.sql meta.statement.select.sql
#                                   ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ source.sql.embedded.python

# statement starting with IF EXISTS
sql = "IF EXISTS (SELECT 1)"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^ meta.string.python meta.statement.conditional.if.sql - meta.group
#                ^ meta.string.python meta.statement.conditional.if.sql meta.group.sql - meta.statement.select
#                 ^^^^^^^^ meta.string.python meta.statement.conditional.if.sql meta.group.sql meta.statement.select.sql
#                         ^ meta.string.python meta.statement.conditional.if.sql meta.group.sql - meta.statement.select
#                          ^ meta.string.python - meta.statement - meta.group
#      ^^^^^^^^^^^^^^^^^^^^ source.sql.embedded.python

# statement starting with IF NOT EXISTS
sql = "IF NOT EXISTS (SELECT 1)"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^ meta.string.python meta.statement.conditional.if.sql - meta.group
#                    ^ meta.string.python meta.statement.conditional.if.sql meta.group.sql - meta.statement.select
#                     ^^^^^^^^ meta.string.python meta.statement.conditional.if.sql meta.group.sql meta.statement.select.sql
#                             ^ meta.string.python meta.statement.conditional.if.sql meta.group.sql - meta.statement.select
#                              ^ meta.string.python - meta.statement - meta.group
#      ^^^^^^^^^^^^^^^^^^^^^^^^ source.sql.embedded.python

# leading blanks
sql = "  SELECT a"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ meta.string.python - meta.statement
#      ^^^^^^^^^^ source.sql.embedded.python

# no SQL in a double-quoted string starting with a longer word
sql = "SELECTED rows"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^ - source.sql

# no SQL in a single-quoted string starting with a longer word
sql = 'SELECTED rows'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^ - source.sql

# no SQL in a triple-double-quoted string starting with a longer word
sql = """SELECTED rows"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^ - source.sql

# no SQL in a triple-single-quoted string starting with a longer word
sql = '''SELECTED rows'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^ - source.sql

# no SQL in a double-quoted string starting with a lower case word
sql = "select a"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^ meta.string.python - meta.statement
#      ^^^^^^^^ - source.sql

# no SQL in a double-quoted string starting with a word without a following blank
sql = "SELECT"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^ meta.string.python - meta.statement
#      ^^^^^^ - source.sql

# no SQL in a double-quoted string starting with MERGE without INTO
sql = "MERGE a"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^ meta.string.python - meta.statement
#      ^^^^^^^ - source.sql

# no SQL in a double-quoted string starting with IF without EXISTS
sql = "IF a EXISTS "
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^^^^^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^ - source.sql

# no SQL in a double-quoted string starting with a statement behind other words
sql = "Please SELECT a"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^^^^^^^^^^^^^^^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^ - source.sql

# a raw double-quoted string without SQL is a regular expression
sql = r"SELECTED rows"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement - meta.mode.basic
#       ^^^^^^^^^^^^^ meta.string.python meta.mode.basic.regexp - meta.statement
#                    ^ meta.string.python - meta.statement - meta.mode.basic
#       ^^^^^^^^^^^^^ source.regexp.python - source.sql

# a raw single-quoted string without SQL is a regular expression
sql = r'SELECTED rows'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement - meta.mode.basic
#       ^^^^^^^^^^^^^ meta.string.python meta.mode.basic.regexp - meta.statement
#                    ^ meta.string.python - meta.statement - meta.mode.basic
#       ^^^^^^^^^^^^^ source.regexp.python - source.sql

# a raw triple-double-quoted string without SQL is a regular expression
sql = r"""SELECTED rows"""
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement - meta.mode.extended
#         ^^^^^^^^ meta.string.python meta.mode.extended.regexp - meta.statement - meta.ignored-whitespace
#                 ^ meta.string.python meta.mode.extended.regexp meta.ignored-whitespace.regexp - meta.statement
#                  ^^^^ meta.string.python meta.mode.extended.regexp - meta.statement - meta.ignored-whitespace
#                      ^^^ meta.string.python - meta.statement - meta.mode.extended
#         ^^^^^^^^^^^^^ source.regexp.python - source.sql

# a raw triple-single-quoted string without SQL is a regular expression
sql = r'''SELECTED rows'''
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement - meta.mode.extended
#         ^^^^^^^^ meta.string.python meta.mode.extended.regexp - meta.statement - meta.ignored-whitespace
#                 ^ meta.string.python meta.mode.extended.regexp meta.ignored-whitespace.regexp - meta.statement
#                  ^^^^ meta.string.python meta.mode.extended.regexp - meta.statement - meta.ignored-whitespace
#                      ^^^ meta.string.python - meta.statement - meta.mode.extended
#         ^^^^^^^^^^^^^ source.regexp.python - source.sql

###########
# Escapes #
###########

# a backslash of the SQL in a double-quoted string escapes a quote
sql = "SELECT E'b\\'c', 'd\\', x FROM t"
#             ^^^^^^^^ meta.string.sql
#                     ^^ - meta.string.sql
#                       ^^^^^ meta.string.sql
#                            ^^^^^^^^^^ - meta.string.sql
#                ^^^ constant.character.escape.sql
#                              ^ variable.name.column.sql
#                                ^^^^ keyword.other.sql

# escaped quotes in a double-quoted string are quotes of the SQL
sql = "SELECT \'x\', \"a\" FROM t"
#             ^^ punctuation.definition.string.begin.sql
#                ^^ punctuation.definition.string.end.sql
#                    ^^ punctuation.definition.identifier.begin.sql
#                       ^^ punctuation.definition.identifier.end.sql
#                          ^^^^ keyword.other.sql

# escapes of Python between the words of a double-quoted string
sql = "SELECT a \n\t FROM t /* b\t */"
#               ^^ constant.character.escape.python
#                 ^^ constant.character.escape.python
#                    ^^^^ keyword.other.sql
#                               ^^ comment.block.sql constant.character.escape.python

# escapes of a regular expression and a field behind a backslash in a double-quoted string
sql = "SELECT a FROM t WHERE a ~ '\\(\\d+' AND b = 'c\\{d}'"
#                                 ^^^ constant.character.escape
#                                    ^^^ keyword.control.character-class
#                                          ^^^ keyword.operator.logical.sql
#                                                    ^^ constant.character.escape.python
#                                                      ^^^ constant.other.placeholder.python

# a backslash of the SQL in a single-quoted string escapes a quote
sql = 'SELECT E\'b\\\'c\', \'d\\\', x FROM t'
#             ^^^^^^^^^^^ meta.string.sql
#                        ^^ - meta.string.sql
#                          ^^^^^^^ meta.string.sql
#                                 ^^^^^^^^^^ - meta.string.sql
#                 ^^^^ constant.character.escape.sql
#                                   ^ variable.name.column.sql
#                                     ^^^^ keyword.other.sql

# escaped quotes in a single-quoted string are quotes of the SQL
sql = 'SELECT \'x\', \"a\" FROM t'
#             ^^ punctuation.definition.string.begin.sql
#                ^^ punctuation.definition.string.end.sql
#                    ^^ punctuation.definition.identifier.begin.sql
#                       ^^ punctuation.definition.identifier.end.sql
#                          ^^^^ keyword.other.sql

# escapes of Python between the words of a single-quoted string
sql = 'SELECT a \n\t FROM t /* b\t */'
#               ^^ constant.character.escape.python
#                 ^^ constant.character.escape.python
#                    ^^^^ keyword.other.sql
#                               ^^ comment.block.sql constant.character.escape.python

# escapes of a regular expression and a field behind a backslash in a single-quoted string
sql = 'SELECT a FROM t WHERE a ~ \'\\(\\d+\' AND b = \'c\\{d}\''
#                                  ^^^ constant.character.escape
#                                     ^^^ keyword.control.character-class
#                                            ^^^ keyword.operator.logical.sql
#                                                       ^^ constant.character.escape.python
#                                                         ^^^ constant.other.placeholder.python

# a backslash of the SQL in a triple-double-quoted string escapes a quote
sql = """SELECT E'b\\'c', 'd\\', x FROM t"""
#               ^^^^^^^^ meta.string.sql
#                       ^^ - meta.string.sql
#                         ^^^^^ meta.string.sql
#                              ^^^^^^^^^^ - meta.string.sql
#                  ^^^ constant.character.escape.sql
#                                ^ variable.name.column.sql
#                                  ^^^^ keyword.other.sql

# escaped quotes in a triple-double-quoted string are quotes of the SQL
sql = """SELECT \'x\', \"a\" FROM t"""
#               ^^ punctuation.definition.string.begin.sql
#                  ^^ punctuation.definition.string.end.sql
#                      ^^ punctuation.definition.identifier.begin.sql
#                         ^^ punctuation.definition.identifier.end.sql
#                            ^^^^ keyword.other.sql

# escapes of Python between the words of a triple-double-quoted string
sql = """SELECT a \n\t FROM t /* b\t */"""
#                 ^^ constant.character.escape.python
#                   ^^ constant.character.escape.python
#                      ^^^^ keyword.other.sql
#                                 ^^ comment.block.sql constant.character.escape.python

# escapes of a regular expression and a field behind a backslash in a triple-double-quoted string
sql = """SELECT a FROM t WHERE a ~ '\\(\\d+' AND b = 'c\\{d}'"""
#                                   ^^^ constant.character.escape
#                                      ^^^ keyword.control.character-class
#                                            ^^^ keyword.operator.logical.sql
#                                                      ^^ constant.character.escape.python
#                                                        ^^^ constant.other.placeholder.python

# a backslash of the SQL in a triple-single-quoted string escapes a quote
sql = '''SELECT E'b\\'c', 'd\\', x FROM t'''
#               ^^^^^^^^ meta.string.sql
#                       ^^ - meta.string.sql
#                         ^^^^^ meta.string.sql
#                              ^^^^^^^^^^ - meta.string.sql
#                  ^^^ constant.character.escape.sql
#                                ^ variable.name.column.sql
#                                  ^^^^ keyword.other.sql

# escaped quotes in a triple-single-quoted string are quotes of the SQL
sql = '''SELECT \'x\', \"a\" FROM t'''
#               ^^ punctuation.definition.string.begin.sql
#                  ^^ punctuation.definition.string.end.sql
#                      ^^ punctuation.definition.identifier.begin.sql
#                         ^^ punctuation.definition.identifier.end.sql
#                            ^^^^ keyword.other.sql

# escapes of Python between the words of a triple-single-quoted string
sql = '''SELECT a \n\t FROM t /* b\t */'''
#                 ^^ constant.character.escape.python
#                   ^^ constant.character.escape.python
#                      ^^^^ keyword.other.sql
#                                 ^^ comment.block.sql constant.character.escape.python

# escapes of a regular expression and a field behind a backslash in a triple-single-quoted string
sql = '''SELECT a FROM t WHERE a ~ '\\(\\d+' AND b = 'c\\{d}' '''
#                                   ^^^ constant.character.escape
#                                      ^^^ keyword.control.character-class
#                                            ^^^ keyword.operator.logical.sql
#                                                      ^^ constant.character.escape.python
#                                                        ^^^ constant.other.placeholder.python

# escapes of Python within an SQL literal and an SQL comment
sql = "SELECT 'say \"x\" \x41 \101 \d' FROM t -- \" \x41"
#                  ^^ constant.character.escape.python
#                     ^^ constant.character.escape.python
#                        ^^^^ constant.character.escape.hex.python
#                             ^^^^ constant.character.escape.octal.python
#                                  ^^ invalid.deprecated.character.escape.python
#                                      ^^^^ keyword.other.sql
#                                                ^^ comment.line.double-dash.sql constant.character.escape.python
#                                                   ^^^^ comment.line.double-dash.sql constant.character.escape.hex.python

# an escape of Python within a quoted name in a double-quoted string
sql = "SELECT a AS \"b\x41c\" FROM t"
#                     ^^^^ constant.character.escape.hex.python
#                             ^^^^ keyword.other.sql

# an escape of Python within a quoted name in a single-quoted string
sql = 'SELECT a AS "b\x41c" FROM t'
#                    ^^^^ constant.character.escape.hex.python
#                           ^^^^ keyword.other.sql

# an escape of Python within a quoted name in a triple-double-quoted string
sql = """SELECT a AS "b\x41c" FROM t"""
#                      ^^^^ constant.character.escape.hex.python
#                             ^^^^ keyword.other.sql

# an escape of Python within a quoted name in a triple-single-quoted string
sql = '''SELECT a AS "b\x41c" FROM t'''
#                      ^^^^ constant.character.escape.hex.python
#                             ^^^^ keyword.other.sql

# escapes of Python within SQL code of a double-quoted string
sql = "SELECT \x41 \101 \n \u0041 \U00000041 \N{BULLET} FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                             ^ meta.string.python - meta.statement
#             ^^^^ constant.character.escape.hex.python
#                  ^^^^ constant.character.escape.octal.python
#                       ^^ constant.character.escape.python
#                          ^^^^^^ constant.character.escape.unicode.16bit.python
#                                 ^^^^^^^^^^ constant.character.escape.unicode.32bit.python
#                                            ^^^^^^^^^^ constant.character.escape.unicode.name.python
#                                                       ^^^^ keyword.other

# escapes of Python within an SQL literal of a double-quoted string
sql = "SELECT '\x41 \101 \n \u0041 \U00000041 \N{BULLET}' FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                                        ^^^^^^^ meta.string.python meta.statement.select.sql
#                                                               ^ meta.string.python - meta.statement
#              ^^^^ string.quoted.single.sql constant.character.escape.hex.python
#                   ^^^^ string.quoted.single.sql constant.character.escape.octal.python
#                        ^^ string.quoted.single.sql constant.character.escape.python
#                           ^^^^^^ string.quoted.single.sql constant.character.escape.unicode.16bit.python
#                                  ^^^^^^^^^^ string.quoted.single.sql constant.character.escape.unicode.32bit.python
#                                             ^^^^^^^^^^ string.quoted.single.sql constant.character.escape.unicode.name.python
#                                                         ^^^^ keyword.other

# escapes of Python within a quoted name of a double-quoted string
sql = "SELECT \"\x41 \101 \n \u0041 \U00000041 \N{BULLET}\" FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                 ^ meta.string.python - meta.statement
#               ^^^^ variable.name.column.sql constant.character.escape.hex.python
#                    ^^^^ variable.name.column.sql constant.character.escape.octal.python
#                         ^^ variable.name.column.sql constant.character.escape.python
#                            ^^^^^^ variable.name.column.sql constant.character.escape.unicode.16bit.python
#                                   ^^^^^^^^^^ variable.name.column.sql constant.character.escape.unicode.32bit.python
#                                              ^^^^^^^^^^ variable.name.column.sql constant.character.escape.unicode.name.python
#                                                           ^^^^ keyword.other

# escapes of Python within a block comment of a double-quoted string
sql = "SELECT /* \x41 \101 \n \u0041 \U00000041 \N{BULLET} */ 1 FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                     ^ meta.string.python - meta.statement
#                ^^^^ comment.block.sql constant.character.escape.hex.python
#                     ^^^^ comment.block.sql constant.character.escape.octal.python
#                          ^^ comment.block.sql constant.character.escape.python
#                             ^^^^^^ comment.block.sql constant.character.escape.unicode.16bit.python
#                                    ^^^^^^^^^^ comment.block.sql constant.character.escape.unicode.32bit.python
#                                               ^^^^^^^^^^ comment.block.sql constant.character.escape.unicode.name.python
#                                                               ^^^^ keyword.other

# escapes of Python within a line comment of a double-quoted string
sql = "SELECT 1 FROM t -- \x41 \101 \n \u0041 \U00000041 \N{BULLET}"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                  ^ meta.string.python - meta.statement
#                         ^^^^ comment.line.double-dash.sql constant.character.escape.hex.python
#                              ^^^^ comment.line.double-dash.sql constant.character.escape.octal.python
#                                   ^^ comment.line.double-dash.sql constant.character.escape.python
#                                      ^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.16bit.python
#                                             ^^^^^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.32bit.python
#                                                        ^^^^^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.name.python

# an escaped backslash of SQL and an unknown escape of a double-quoted string
sql = "SELECT 'a\\\\b\qc' FROM t /* \\\\ */"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                        ^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                          ^ meta.string.python - meta.statement
#               ^^^^ string.quoted.single.sql constant.character.escape.python
#                    ^^ string.quoted.single.sql invalid.deprecated.character.escape.python
#                         ^^^^ keyword.other
#                                   ^^^^ comment.block.sql constant.character.escape.python

# escapes of Python within SQL code of a single-quoted string
sql = 'SELECT \x41 \101 \n \u0041 \U00000041 \N{BULLET} FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                             ^ meta.string.python - meta.statement
#             ^^^^ constant.character.escape.hex.python
#                  ^^^^ constant.character.escape.octal.python
#                       ^^ constant.character.escape.python
#                          ^^^^^^ constant.character.escape.unicode.16bit.python
#                                 ^^^^^^^^^^ constant.character.escape.unicode.32bit.python
#                                            ^^^^^^^^^^ constant.character.escape.unicode.name.python
#                                                       ^^^^ keyword.other

# escapes of Python within an SQL literal of a single-quoted string
sql = 'SELECT \'\x41 \101 \n \u0041 \U00000041 \N{BULLET}\' FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                                          ^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                 ^ meta.string.python - meta.statement
#               ^^^^ string.quoted.single.sql constant.character.escape.hex.python
#                    ^^^^ string.quoted.single.sql constant.character.escape.octal.python
#                         ^^ string.quoted.single.sql constant.character.escape.python
#                            ^^^^^^ string.quoted.single.sql constant.character.escape.unicode.16bit.python
#                                   ^^^^^^^^^^ string.quoted.single.sql constant.character.escape.unicode.32bit.python
#                                              ^^^^^^^^^^ string.quoted.single.sql constant.character.escape.unicode.name.python
#                                                           ^^^^ keyword.other

# escapes of Python within a quoted name of a single-quoted string
sql = 'SELECT "\x41 \101 \n \u0041 \U00000041 \N{BULLET}" FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                               ^ meta.string.python - meta.statement
#              ^^^^ variable.name.column.sql constant.character.escape.hex.python
#                   ^^^^ variable.name.column.sql constant.character.escape.octal.python
#                        ^^ variable.name.column.sql constant.character.escape.python
#                           ^^^^^^ variable.name.column.sql constant.character.escape.unicode.16bit.python
#                                  ^^^^^^^^^^ variable.name.column.sql constant.character.escape.unicode.32bit.python
#                                             ^^^^^^^^^^ variable.name.column.sql constant.character.escape.unicode.name.python
#                                                         ^^^^ keyword.other

# escapes of Python within a block comment of a single-quoted string
sql = 'SELECT /* \x41 \101 \n \u0041 \U00000041 \N{BULLET} */ 1 FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                     ^ meta.string.python - meta.statement
#                ^^^^ comment.block.sql constant.character.escape.hex.python
#                     ^^^^ comment.block.sql constant.character.escape.octal.python
#                          ^^ comment.block.sql constant.character.escape.python
#                             ^^^^^^ comment.block.sql constant.character.escape.unicode.16bit.python
#                                    ^^^^^^^^^^ comment.block.sql constant.character.escape.unicode.32bit.python
#                                               ^^^^^^^^^^ comment.block.sql constant.character.escape.unicode.name.python
#                                                               ^^^^ keyword.other

# escapes of Python within a line comment of a single-quoted string
sql = 'SELECT 1 FROM t -- \x41 \101 \n \u0041 \U00000041 \N{BULLET}'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                  ^ meta.string.python - meta.statement
#                         ^^^^ comment.line.double-dash.sql constant.character.escape.hex.python
#                              ^^^^ comment.line.double-dash.sql constant.character.escape.octal.python
#                                   ^^ comment.line.double-dash.sql constant.character.escape.python
#                                      ^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.16bit.python
#                                             ^^^^^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.32bit.python
#                                                        ^^^^^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.name.python

# an escaped backslash of SQL and an unknown escape of a single-quoted string
sql = 'SELECT \'a\\\\b\qc\' FROM t /* \\\\ */'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                          ^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                            ^ meta.string.python - meta.statement
#                ^^^^ string.quoted.single.sql constant.character.escape.python
#                     ^^ string.quoted.single.sql invalid.deprecated.character.escape.python
#                           ^^^^ keyword.other
#                                     ^^^^ comment.block.sql constant.character.escape.python

# escapes of Python within SQL code of a triple-double-quoted string
sql = """SELECT \x41 \101 \n \u0041 \U00000041 \N{BULLET} FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                               ^^^ meta.string.python - meta.statement
#               ^^^^ constant.character.escape.hex.python
#                    ^^^^ constant.character.escape.octal.python
#                         ^^ constant.character.escape.python
#                            ^^^^^^ constant.character.escape.unicode.16bit.python
#                                   ^^^^^^^^^^ constant.character.escape.unicode.32bit.python
#                                              ^^^^^^^^^^ constant.character.escape.unicode.name.python
#                                                         ^^^^ keyword.other

# escapes of Python within an SQL literal of a triple-double-quoted string
sql = """SELECT '\x41 \101 \n \u0041 \U00000041 \N{BULLET}' FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                                          ^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                 ^^^ meta.string.python - meta.statement
#                ^^^^ string.quoted.single.sql constant.character.escape.hex.python
#                     ^^^^ string.quoted.single.sql constant.character.escape.octal.python
#                          ^^ string.quoted.single.sql constant.character.escape.python
#                             ^^^^^^ string.quoted.single.sql constant.character.escape.unicode.16bit.python
#                                    ^^^^^^^^^^ string.quoted.single.sql constant.character.escape.unicode.32bit.python
#                                               ^^^^^^^^^^ string.quoted.single.sql constant.character.escape.unicode.name.python
#                                                           ^^^^ keyword.other

# escapes of Python within a quoted name of a triple-double-quoted string
sql = """SELECT "\x41 \101 \n \u0041 \U00000041 \N{BULLET}" FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                 ^^^ meta.string.python - meta.statement
#                ^^^^ variable.name.column.sql constant.character.escape.hex.python
#                     ^^^^ variable.name.column.sql constant.character.escape.octal.python
#                          ^^ variable.name.column.sql constant.character.escape.python
#                             ^^^^^^ variable.name.column.sql constant.character.escape.unicode.16bit.python
#                                    ^^^^^^^^^^ variable.name.column.sql constant.character.escape.unicode.32bit.python
#                                               ^^^^^^^^^^ variable.name.column.sql constant.character.escape.unicode.name.python
#                                                           ^^^^ keyword.other

# escapes of Python within a block comment of a triple-double-quoted string
sql = """SELECT /* \x41 \101 \n \u0041 \U00000041 \N{BULLET} */ 1 FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                       ^^^ meta.string.python - meta.statement
#                  ^^^^ comment.block.sql constant.character.escape.hex.python
#                       ^^^^ comment.block.sql constant.character.escape.octal.python
#                            ^^ comment.block.sql constant.character.escape.python
#                               ^^^^^^ comment.block.sql constant.character.escape.unicode.16bit.python
#                                      ^^^^^^^^^^ comment.block.sql constant.character.escape.unicode.32bit.python
#                                                 ^^^^^^^^^^ comment.block.sql constant.character.escape.unicode.name.python
#                                                                 ^^^^ keyword.other

# escapes of Python within a line comment of a triple-double-quoted string
sql = """SELECT 1 FROM t -- \x41 \101 \n \u0041 \U00000041 \N{BULLET}"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                    ^^^ meta.string.python - meta.statement
#                           ^^^^ comment.line.double-dash.sql constant.character.escape.hex.python
#                                ^^^^ comment.line.double-dash.sql constant.character.escape.octal.python
#                                     ^^ comment.line.double-dash.sql constant.character.escape.python
#                                        ^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.16bit.python
#                                               ^^^^^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.32bit.python
#                                                          ^^^^^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.name.python

# an escaped backslash of SQL and an unknown escape of a triple-double-quoted string
sql = """SELECT 'a\\\\b\qc' FROM t /* \\\\ */"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                          ^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                            ^^^ meta.string.python - meta.statement
#                 ^^^^ string.quoted.single.sql constant.character.escape.python
#                      ^^ string.quoted.single.sql invalid.deprecated.character.escape.python
#                           ^^^^ keyword.other
#                                     ^^^^ comment.block.sql constant.character.escape.python

# escapes of Python within SQL code of a triple-single-quoted string
sql = '''SELECT \x41 \101 \n \u0041 \U00000041 \N{BULLET} FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                               ^^^ meta.string.python - meta.statement
#               ^^^^ constant.character.escape.hex.python
#                    ^^^^ constant.character.escape.octal.python
#                         ^^ constant.character.escape.python
#                            ^^^^^^ constant.character.escape.unicode.16bit.python
#                                   ^^^^^^^^^^ constant.character.escape.unicode.32bit.python
#                                              ^^^^^^^^^^ constant.character.escape.unicode.name.python
#                                                         ^^^^ keyword.other

# escapes of Python within an SQL literal of a triple-single-quoted string
sql = '''SELECT '\x41 \101 \n \u0041 \U00000041 \N{BULLET}' FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                                          ^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                 ^^^ meta.string.python - meta.statement
#                ^^^^ string.quoted.single.sql constant.character.escape.hex.python
#                     ^^^^ string.quoted.single.sql constant.character.escape.octal.python
#                          ^^ string.quoted.single.sql constant.character.escape.python
#                             ^^^^^^ string.quoted.single.sql constant.character.escape.unicode.16bit.python
#                                    ^^^^^^^^^^ string.quoted.single.sql constant.character.escape.unicode.32bit.python
#                                               ^^^^^^^^^^ string.quoted.single.sql constant.character.escape.unicode.name.python
#                                                           ^^^^ keyword.other

# escapes of Python within a quoted name of a triple-single-quoted string
sql = '''SELECT "\x41 \101 \n \u0041 \U00000041 \N{BULLET}" FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                 ^^^ meta.string.python - meta.statement
#                ^^^^ variable.name.column.sql constant.character.escape.hex.python
#                     ^^^^ variable.name.column.sql constant.character.escape.octal.python
#                          ^^ variable.name.column.sql constant.character.escape.python
#                             ^^^^^^ variable.name.column.sql constant.character.escape.unicode.16bit.python
#                                    ^^^^^^^^^^ variable.name.column.sql constant.character.escape.unicode.32bit.python
#                                               ^^^^^^^^^^ variable.name.column.sql constant.character.escape.unicode.name.python
#                                                           ^^^^ keyword.other

# escapes of Python within a block comment of a triple-single-quoted string
sql = '''SELECT /* \x41 \101 \n \u0041 \U00000041 \N{BULLET} */ 1 FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                       ^^^ meta.string.python - meta.statement
#                  ^^^^ comment.block.sql constant.character.escape.hex.python
#                       ^^^^ comment.block.sql constant.character.escape.octal.python
#                            ^^ comment.block.sql constant.character.escape.python
#                               ^^^^^^ comment.block.sql constant.character.escape.unicode.16bit.python
#                                      ^^^^^^^^^^ comment.block.sql constant.character.escape.unicode.32bit.python
#                                                 ^^^^^^^^^^ comment.block.sql constant.character.escape.unicode.name.python
#                                                                 ^^^^ keyword.other

# escapes of Python within a line comment of a triple-single-quoted string
sql = '''SELECT 1 FROM t -- \x41 \101 \n \u0041 \U00000041 \N{BULLET}'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                    ^^^ meta.string.python - meta.statement
#                           ^^^^ comment.line.double-dash.sql constant.character.escape.hex.python
#                                ^^^^ comment.line.double-dash.sql constant.character.escape.octal.python
#                                     ^^ comment.line.double-dash.sql constant.character.escape.python
#                                        ^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.16bit.python
#                                               ^^^^^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.32bit.python
#                                                          ^^^^^^^^^^ comment.line.double-dash.sql constant.character.escape.unicode.name.python

# an escaped backslash of SQL and an unknown escape of a triple-single-quoted string
sql = '''SELECT 'a\\\\b\qc' FROM t /* \\\\ */'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                          ^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                            ^^^ meta.string.python - meta.statement
#                 ^^^^ string.quoted.single.sql constant.character.escape.python
#                      ^^ string.quoted.single.sql invalid.deprecated.character.escape.python
#                           ^^^^ keyword.other
#                                     ^^^^ comment.block.sql constant.character.escape.python

# no escapes of Python within an SQL literal of a raw double-quoted string
sql = r"SELECT '\x41 \101 \n \u0041' FROM t"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql
#              ^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                   ^^^^^^^ meta.string.python meta.statement.select.sql
#                                          ^ meta.string.python - meta.statement
#               ^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql - constant.character.escape.python
#                                    ^^^^ keyword.other

# no escapes of Python within a comment of a raw double-quoted string
sql = r"SELECT /* \x41 \101 \n \u0041 */ 1 FROM t"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                ^ meta.string.python - meta.statement
#                 ^^^^^^^^^^^^^^^^^^^ comment.block.sql - constant.character.escape.python
#                                          ^^^^ keyword.other

# no escapes of Python within an SQL literal of a raw single-quoted string
sql = r'SELECT $$\x41 \101 \n \u0041$$ FROM t'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql
#              ^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                     ^^^^^^^ meta.string.python meta.statement.select.sql
#                                            ^ meta.string.python - meta.statement
#                ^^^^^^^^^^^^^^^^^^^ - constant.character.escape.python
#                                      ^^^^ keyword.other

# no escapes of Python within a quoted name of a raw single-quoted string
sql = r'SELECT "\x41 \101 \n \u0041" FROM t'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                          ^ meta.string.python - meta.statement
#               ^^^^^^^^^^^^^^^^^^^ variable.name.column.sql - constant.character.escape.python
#                                    ^^^^ keyword.other

# no escapes of Python within a comment of a raw single-quoted string
sql = r'SELECT /* \x41 \101 \n \u0041 */ 1 FROM t'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                ^ meta.string.python - meta.statement
#                 ^^^^^^^^^^^^^^^^^^^ comment.block.sql - constant.character.escape.python
#                                          ^^^^ keyword.other

# no escapes of Python within an SQL literal of a raw triple-double-quoted string
sql = r"""SELECT '\x41 \101 \n \u0041' FROM t"""
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^ meta.string.python meta.statement.select.sql
#                ^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                     ^^^^^^^ meta.string.python meta.statement.select.sql
#                                            ^^^ meta.string.python - meta.statement
#                 ^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql - constant.character.escape.python
#                                      ^^^^ keyword.other

# no escapes of Python within a quoted name of a raw triple-double-quoted string
sql = r"""SELECT "\x41 \101 \n \u0041" FROM t"""
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                            ^^^ meta.string.python - meta.statement
#                 ^^^^^^^^^^^^^^^^^^^ variable.name.column.sql - constant.character.escape.python
#                                      ^^^^ keyword.other

# no escapes of Python within a comment of a raw triple-double-quoted string
sql = r"""SELECT /* \x41 \101 \n \u0041 */ 1 FROM t"""
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                  ^^^ meta.string.python - meta.statement
#                   ^^^^^^^^^^^^^^^^^^^ comment.block.sql - constant.character.escape.python
#                                            ^^^^ keyword.other

# no escapes of Python within an SQL literal of a raw triple-single-quoted string
sql = r'''SELECT '\x41 \101 \n \u0041' FROM t'''
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^ meta.string.python meta.statement.select.sql
#                ^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                     ^^^^^^^ meta.string.python meta.statement.select.sql
#                                            ^^^ meta.string.python - meta.statement
#                 ^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql - constant.character.escape.python
#                                      ^^^^ keyword.other

# no escapes of Python within a quoted name of a raw triple-single-quoted string
sql = r'''SELECT "\x41 \101 \n \u0041" FROM t'''
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                            ^^^ meta.string.python - meta.statement
#                 ^^^^^^^^^^^^^^^^^^^ variable.name.column.sql - constant.character.escape.python
#                                      ^^^^ keyword.other

# no escapes of Python within a comment of a raw triple-single-quoted string
sql = r'''SELECT /* \x41 \101 \n \u0041 */ 1 FROM t'''
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                  ^^^ meta.string.python - meta.statement
#                   ^^^^^^^^^^^^^^^^^^^ comment.block.sql - constant.character.escape.python
#                                            ^^^^ keyword.other

# escaped backslashes are not split within an SQL literal of a double-quoted string
sql = "SELECT '\\d \\n \\101 \\x41 \\u0041 \\q' FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                              ^^^^^^^ meta.string.python meta.statement.select.sql
#                                                     ^ meta.string.python - meta.statement
#              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql - constant - invalid
#                                               ^^^^ keyword.other

# escaped backslashes are not split within a quoted name of a double-quoted string
sql = "SELECT \"\\d \\n \\101 \\x41 \\u0041 \\q\" FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                       ^ meta.string.python - meta.statement
#             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.name.column.sql - constant - invalid
#                                                 ^^^^ keyword.other

# escaped backslashes are not split within a block comment of a double-quoted string
sql = "SELECT /* \\d \\n \\101 \\x41 \\u0041 \\q */ 1 FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                           ^ meta.string.python - meta.statement
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.block.sql - constant - invalid
#                                                     ^^^^ keyword.other

# an escaped backslash ends an SQL literal of a double-quoted string
sql = "SELECT 'C:\\' AS a FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                   ^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                               ^ meta.string.python - meta.statement
#                    ^^ keyword.operator.assignment.as.sql
#                         ^^^^ keyword.other

# an escaped backslash before a doubled brace of a double-quoted string
sql = "SELECT 'a\\{{b' FROM t"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                     ^^^^^^^ meta.string.python meta.statement.select.sql
#                            ^ meta.string.python - meta.statement
#               ^^ constant.character.escape.python - invalid
#                 ^^ constant.character.escape.python - invalid
#                      ^^^^ keyword.other

# escaped backslashes are not split within an SQL literal of a single-quoted string
sql = 'SELECT \'\\d \\n \\101 \\x41 \\u0041 \\q\' FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                                ^^^^^^^ meta.string.python meta.statement.select.sql
#                                                       ^ meta.string.python - meta.statement
#             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql - constant - invalid
#                                                 ^^^^ keyword.other

# escaped backslashes are not split within a quoted name of a single-quoted string
sql = 'SELECT "\\d \\n \\101 \\x41 \\u0041 \\q" FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                     ^ meta.string.python - meta.statement
#              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.name.column.sql - constant - invalid
#                                               ^^^^ keyword.other

# escaped backslashes are not split within a block comment of a single-quoted string
sql = 'SELECT /* \\d \\n \\101 \\x41 \\u0041 \\q */ 1 FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                           ^ meta.string.python - meta.statement
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.block.sql - constant - invalid
#                                                     ^^^^ keyword.other

# an escaped backslash ends an SQL literal of a single-quoted string
sql = 'SELECT \'C:\\\' AS a FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                     ^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                 ^ meta.string.python - meta.statement
#                      ^^ keyword.operator.assignment.as.sql
#                           ^^^^ keyword.other

# an escaped backslash before a doubled brace of a single-quoted string
sql = 'SELECT \'a\\{{b\' FROM t'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                       ^^^^^^^ meta.string.python meta.statement.select.sql
#                              ^ meta.string.python - meta.statement
#                ^^ constant.character.escape.python - invalid
#                  ^^ constant.character.escape.python - invalid
#                        ^^^^ keyword.other

# escaped backslashes are not split within an SQL literal of a triple-double-quoted string
sql = """SELECT '\\d \\n \\101 \\x41 \\u0041 \\q' FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                                ^^^^^^^ meta.string.python meta.statement.select.sql
#                                                       ^^^ meta.string.python - meta.statement
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql - constant - invalid
#                                                 ^^^^ keyword.other

# escaped backslashes are not split within a quoted name of a triple-double-quoted string
sql = """SELECT "\\d \\n \\101 \\x41 \\u0041 \\q" FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                       ^^^ meta.string.python - meta.statement
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.name.column.sql - constant - invalid
#                                                 ^^^^ keyword.other

# escaped backslashes are not split within a block comment of a triple-double-quoted string
sql = """SELECT /* \\d \\n \\101 \\x41 \\u0041 \\q */ 1 FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                             ^^^ meta.string.python - meta.statement
#                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.block.sql - constant - invalid
#                                                       ^^^^ keyword.other

# an escaped backslash ends an SQL literal of a triple-double-quoted string
sql = """SELECT 'C:\\' AS a FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                     ^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                 ^^^ meta.string.python - meta.statement
#                      ^^ keyword.operator.assignment.as.sql
#                           ^^^^ keyword.other

# an escaped backslash before a doubled brace of a triple-double-quoted string
sql = """SELECT 'a\\{{b' FROM t"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                       ^^^^^^^ meta.string.python meta.statement.select.sql
#                              ^^^ meta.string.python - meta.statement
#                 ^^ constant.character.escape.python - invalid
#                   ^^ constant.character.escape.python - invalid
#                        ^^^^ keyword.other

# escaped backslashes are not split within an SQL literal of a triple-single-quoted string
sql = '''SELECT '\\d \\n \\101 \\x41 \\u0041 \\q' FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                                                ^^^^^^^ meta.string.python meta.statement.select.sql
#                                                       ^^^ meta.string.python - meta.statement
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single.sql - constant - invalid
#                                                 ^^^^ keyword.other

# escaped backslashes are not split within a quoted name of a triple-single-quoted string
sql = '''SELECT "\\d \\n \\101 \\x41 \\u0041 \\q" FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                       ^^^ meta.string.python - meta.statement
#                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ variable.name.column.sql - constant - invalid
#                                                 ^^^^ keyword.other

# escaped backslashes are not split within a block comment of a triple-single-quoted string
sql = '''SELECT /* \\d \\n \\101 \\x41 \\u0041 \\q */ 1 FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                             ^^^ meta.string.python - meta.statement
#                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.block.sql - constant - invalid
#                                                       ^^^^ keyword.other

# an escaped backslash ends an SQL literal of a triple-single-quoted string
sql = '''SELECT 'C:\\' AS a FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                     ^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                 ^^^ meta.string.python - meta.statement
#                      ^^ keyword.operator.assignment.as.sql
#                           ^^^^ keyword.other

# an escaped backslash before a doubled brace of a triple-single-quoted string
sql = '''SELECT 'a\\{{b' FROM t'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                       ^^^^^^^ meta.string.python meta.statement.select.sql
#                              ^^^ meta.string.python - meta.statement
#                 ^^ constant.character.escape.python - invalid
#                   ^^ constant.character.escape.python - invalid
#                        ^^^^ keyword.other

################
# Placeholders #
################

# replacement fields stand for names and printf placeholders end operators in a double-quoted string
sql = "WITH {w!s} AS (SELECT a::{t.x}) SELECT {c} FROM {w} WHERE b<%i AND c=%r"
#           ^^^^^ entity.name.cte-table.sql constant.other.placeholder.python
#                               ^^^^^ support.type.sql constant.other.placeholder.python
#                                             ^^^ constant.other.placeholder.python
#                                                      ^^^ variable.name.table.sql constant.other.placeholder.python
#                                                                 ^ keyword.operator.comparison.sql
#                                                                  ^^ constant.other.placeholder.python
#                                                                          ^ keyword.operator.comparison.sql
#                                                                           ^^ constant.other.placeholder.python

# replacement fields stand for names and printf placeholders end operators in a single-quoted string
sql = 'WITH {w!s} AS (SELECT a::{t.x}) SELECT {c} FROM {w} WHERE b<%i AND c=%r'
#           ^^^^^ entity.name.cte-table.sql constant.other.placeholder.python
#                               ^^^^^ support.type.sql constant.other.placeholder.python
#                                             ^^^ constant.other.placeholder.python
#                                                      ^^^ variable.name.table.sql constant.other.placeholder.python
#                                                                 ^ keyword.operator.comparison.sql
#                                                                  ^^ constant.other.placeholder.python
#                                                                          ^ keyword.operator.comparison.sql
#                                                                           ^^ constant.other.placeholder.python

# replacement fields stand for names and printf placeholders end operators in a triple-double-quoted string
sql = """WITH {w!s} AS (SELECT a::{t.x}) SELECT {c} FROM {w} WHERE b<%i AND c=%r"""
#             ^^^^^ entity.name.cte-table.sql constant.other.placeholder.python
#                                 ^^^^^ support.type.sql constant.other.placeholder.python
#                                               ^^^ constant.other.placeholder.python
#                                                        ^^^ variable.name.table.sql constant.other.placeholder.python
#                                                                   ^ keyword.operator.comparison.sql
#                                                                    ^^ constant.other.placeholder.python
#                                                                            ^ keyword.operator.comparison.sql
#                                                                             ^^ constant.other.placeholder.python

# replacement fields stand for names and printf placeholders end operators in a triple-single-quoted string
sql = '''WITH {w!s} AS (SELECT a::{t.x}) SELECT {c} FROM {w} WHERE b<%i AND c=%r'''
#             ^^^^^ entity.name.cte-table.sql constant.other.placeholder.python
#                                 ^^^^^ support.type.sql constant.other.placeholder.python
#                                               ^^^ constant.other.placeholder.python
#                                                        ^^^ variable.name.table.sql constant.other.placeholder.python
#                                                                   ^ keyword.operator.comparison.sql
#                                                                    ^^ constant.other.placeholder.python
#                                                                            ^ keyword.operator.comparison.sql
#                                                                             ^^ constant.other.placeholder.python

# a replacement field declares a column in a string
sql = "CREATE TABLE {t} ({col} int)"
#                   ^^^ meta.table.sql entity.name.table.sql
#                        ^^^^^ entity.name.column.sql
#                              ^^^ storage.type.sql

# replacement fields stand for names and printf placeholders end operators in a raw double-quoted string
sql = r"WITH {w!s} AS (SELECT a::{t.x}) SELECT {c} FROM {w} WHERE b<%i AND c=%r"
#            ^^^^^ entity.name.cte-table.sql constant.other.placeholder.python
#                                ^^^^^ support.type.sql constant.other.placeholder.python
#                                              ^^^ constant.other.placeholder.python
#                                                       ^^^ variable.name.table.sql constant.other.placeholder.python
#                                                                  ^ keyword.operator.comparison.sql
#                                                                   ^^ constant.other.placeholder.python
#                                                                           ^ keyword.operator.comparison.sql
#                                                                            ^^ constant.other.placeholder.python

# replacement fields stand for names and printf placeholders end operators in a raw single-quoted string
sql = r'WITH {w!s} AS (SELECT a::{t.x}) SELECT {c} FROM {w} WHERE b<%i AND c=%r'
#            ^^^^^ entity.name.cte-table.sql constant.other.placeholder.python
#                                ^^^^^ support.type.sql constant.other.placeholder.python
#                                              ^^^ constant.other.placeholder.python
#                                                       ^^^ variable.name.table.sql constant.other.placeholder.python
#                                                                  ^ keyword.operator.comparison.sql
#                                                                   ^^ constant.other.placeholder.python
#                                                                           ^ keyword.operator.comparison.sql
#                                                                            ^^ constant.other.placeholder.python

# replacement fields stand for names and printf placeholders end operators in a raw triple-double-quoted string
sql = r"""WITH {w!s} AS (SELECT a::{t.x}) SELECT {c} FROM {w} WHERE b<%i AND c=%r"""
#              ^^^^^ entity.name.cte-table.sql constant.other.placeholder.python
#                                  ^^^^^ support.type.sql constant.other.placeholder.python
#                                                ^^^ constant.other.placeholder.python
#                                                         ^^^ variable.name.table.sql constant.other.placeholder.python
#                                                                    ^ keyword.operator.comparison.sql
#                                                                     ^^ constant.other.placeholder.python
#                                                                             ^ keyword.operator.comparison.sql
#                                                                              ^^ constant.other.placeholder.python

# replacement fields stand for names and printf placeholders end operators in a raw triple-single-quoted string
sql = r'''WITH {w!s} AS (SELECT a::{t.x}) SELECT {c} FROM {w} WHERE b<%i AND c=%r'''
#              ^^^^^ entity.name.cte-table.sql constant.other.placeholder.python
#                                  ^^^^^ support.type.sql constant.other.placeholder.python
#                                                ^^^ constant.other.placeholder.python
#                                                         ^^^ variable.name.table.sql constant.other.placeholder.python
#                                                                    ^ keyword.operator.comparison.sql
#                                                                     ^^ constant.other.placeholder.python
#                                                                             ^ keyword.operator.comparison.sql
#                                                                              ^^ constant.other.placeholder.python

# a replacement field declares a column in a raw string
sql = r"CREATE TABLE {t} ({col} int)"
#                    ^^^ meta.table.sql entity.name.table.sql
#                         ^^^^^ entity.name.column.sql
#                               ^^^ storage.type.sql

# fields and placeholders within SQL literals, names and comments of a double-quoted string
sql = "SELECT '{a} %s', \"{b} %(c)d\" /* {d} %s */ FROM t -- {e} %i"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                  ^ meta.string.python - meta.statement
#              ^^^ constant.other.placeholder.python
#                  ^^ constant.other.placeholder.python
#                         ^^^ variable.name.column.sql constant.other.placeholder.python
#                             ^^^^^ variable.name.column.sql constant.other.placeholder.python
#                                        ^^^ comment.block.sql constant.other.placeholder.python
#                                            ^^ comment.block.sql constant.other.placeholder.python
#                                                  ^^^^ keyword.other
#                                                            ^^^ comment.line.double-dash.sql constant.other.placeholder.python
#                                                                ^^ comment.line.double-dash.sql constant.other.placeholder.python

# fields and placeholders within SQL literals, names and comments of a single-quoted string
sql = 'SELECT \'{a} %s\', "{b} %(c)d" /* {d} %s */ FROM t -- {e} %i'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                  ^ meta.string.python - meta.statement
#               ^^^ constant.other.placeholder.python
#                   ^^ constant.other.placeholder.python
#                          ^^^ variable.name.column.sql constant.other.placeholder.python
#                              ^^^^^ variable.name.column.sql constant.other.placeholder.python
#                                        ^^^ comment.block.sql constant.other.placeholder.python
#                                            ^^ comment.block.sql constant.other.placeholder.python
#                                                  ^^^^ keyword.other
#                                                            ^^^ comment.line.double-dash.sql constant.other.placeholder.python
#                                                                ^^ comment.line.double-dash.sql constant.other.placeholder.python

# fields and placeholders within SQL literals, names and comments of a triple-double-quoted string
sql = """SELECT '{a} %s', "{b} %(c)d" /* {d} %s */ FROM t -- {e} %i"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                  ^^^ meta.string.python - meta.statement
#                ^^^ constant.other.placeholder.python
#                    ^^ constant.other.placeholder.python
#                          ^^^ variable.name.column.sql constant.other.placeholder.python
#                              ^^^^^ variable.name.column.sql constant.other.placeholder.python
#                                        ^^^ comment.block.sql constant.other.placeholder.python
#                                            ^^ comment.block.sql constant.other.placeholder.python
#                                                  ^^^^ keyword.other
#                                                            ^^^ comment.line.double-dash.sql constant.other.placeholder.python
#                                                                ^^ comment.line.double-dash.sql constant.other.placeholder.python

# fields and placeholders within SQL literals, names and comments of a triple-single-quoted string
sql = '''SELECT '{a} %s', "{b} %(c)d" /* {d} %s */ FROM t -- {e} %i'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                  ^^^ meta.string.python - meta.statement
#                ^^^ constant.other.placeholder.python
#                    ^^ constant.other.placeholder.python
#                          ^^^ variable.name.column.sql constant.other.placeholder.python
#                              ^^^^^ variable.name.column.sql constant.other.placeholder.python
#                                        ^^^ comment.block.sql constant.other.placeholder.python
#                                            ^^ comment.block.sql constant.other.placeholder.python
#                                                  ^^^^ keyword.other
#                                                            ^^^ comment.line.double-dash.sql constant.other.placeholder.python
#                                                                ^^ comment.line.double-dash.sql constant.other.placeholder.python

# fields and placeholders within SQL literals, names and comments of a raw double-quoted string
sql = r"SELECT '{a} %s' /* {d} %s */ FROM t -- {e} %i"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql
#              ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                    ^ meta.string.python - meta.statement
#               ^^^ constant.other.placeholder.python
#                   ^^ constant.other.placeholder.python
#                          ^^^ comment.block.sql constant.other.placeholder.python
#                              ^^ comment.block.sql constant.other.placeholder.python
#                                    ^^^^ keyword.other
#                                              ^^^ comment.line.double-dash.sql constant.other.placeholder.python
#                                                  ^^ comment.line.double-dash.sql constant.other.placeholder.python

# fields and placeholders within SQL literals, names and comments of a raw single-quoted string
sql = r'SELECT $${a} %s$$, "{b} %(c)d" /* {d} %s */ FROM t -- {e} %i'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql
#              ^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                   ^ meta.string.python - meta.statement
#                ^^^ constant.other.placeholder.python
#                    ^^ constant.other.placeholder.python
#                           ^^^ variable.name.column.sql constant.other.placeholder.python
#                               ^^^^^ variable.name.column.sql constant.other.placeholder.python
#                                         ^^^ comment.block.sql constant.other.placeholder.python
#                                             ^^ comment.block.sql constant.other.placeholder.python
#                                                   ^^^^ keyword.other
#                                                             ^^^ comment.line.double-dash.sql constant.other.placeholder.python
#                                                                 ^^ comment.line.double-dash.sql constant.other.placeholder.python

# fields and placeholders within SQL literals, names and comments of a raw triple-double-quoted string
sql = r"""SELECT '{a} %s', "{b} %(c)d" /* {d} %s */ FROM t -- {e} %i"""
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^ meta.string.python meta.statement.select.sql
#                ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                   ^^^ meta.string.python - meta.statement
#                 ^^^ constant.other.placeholder.python
#                     ^^ constant.other.placeholder.python
#                           ^^^ variable.name.column.sql constant.other.placeholder.python
#                               ^^^^^ variable.name.column.sql constant.other.placeholder.python
#                                         ^^^ comment.block.sql constant.other.placeholder.python
#                                             ^^ comment.block.sql constant.other.placeholder.python
#                                                   ^^^^ keyword.other
#                                                             ^^^ comment.line.double-dash.sql constant.other.placeholder.python
#                                                                 ^^ comment.line.double-dash.sql constant.other.placeholder.python

# fields and placeholders within SQL literals, names and comments of a raw triple-single-quoted string
sql = r'''SELECT '{a} %s', "{b} %(c)d" /* {d} %s */ FROM t -- {e} %i'''
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^ meta.string.python meta.statement.select.sql
#                ^^^^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                                                   ^^^ meta.string.python - meta.statement
#                 ^^^ constant.other.placeholder.python
#                     ^^ constant.other.placeholder.python
#                           ^^^ variable.name.column.sql constant.other.placeholder.python
#                               ^^^^^ variable.name.column.sql constant.other.placeholder.python
#                                         ^^^ comment.block.sql constant.other.placeholder.python
#                                             ^^ comment.block.sql constant.other.placeholder.python
#                                                   ^^^^ keyword.other
#                                                             ^^^ comment.line.double-dash.sql constant.other.placeholder.python
#                                                                 ^^ comment.line.double-dash.sql constant.other.placeholder.python

# doubled braces of a double-quoted string
sql = "SELECT {{a}} FROM t -- {{b}}"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                  ^ meta.string.python - meta.statement
#             ^^ constant.character.escape.python
#                ^^ constant.character.escape.python
#                   ^^^^ keyword.other
#                             ^^ comment.line.double-dash.sql constant.character.escape.python
#                                ^^ comment.line.double-dash.sql constant.character.escape.python

# doubled braces of a single-quoted string
sql = 'SELECT {{a}} FROM t -- {{b}}'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                  ^ meta.string.python - meta.statement
#             ^^ constant.character.escape.python
#                ^^ constant.character.escape.python
#                   ^^^^ keyword.other
#                             ^^ comment.line.double-dash.sql constant.character.escape.python
#                                ^^ comment.line.double-dash.sql constant.character.escape.python

# doubled braces of a triple-double-quoted string
sql = """SELECT {{a}} FROM t -- {{b}}"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                    ^^^ meta.string.python - meta.statement
#               ^^ constant.character.escape.python
#                  ^^ constant.character.escape.python
#                     ^^^^ keyword.other
#                               ^^ comment.line.double-dash.sql constant.character.escape.python
#                                  ^^ comment.line.double-dash.sql constant.character.escape.python

# doubled braces of a triple-single-quoted string
sql = '''SELECT {{a}} FROM t -- {{b}}'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                    ^^^ meta.string.python - meta.statement
#               ^^ constant.character.escape.python
#                  ^^ constant.character.escape.python
#                     ^^^^ keyword.other
#                               ^^ comment.line.double-dash.sql constant.character.escape.python
#                                  ^^ comment.line.double-dash.sql constant.character.escape.python

# doubled braces of a raw double-quoted string
sql = r"SELECT {{a}} FROM t -- {{b}}"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                   ^ meta.string.python - meta.statement
#              ^^ constant.character.escape.python
#                 ^^ constant.character.escape.python
#                    ^^^^ keyword.other
#                              ^^ comment.line.double-dash.sql constant.character.escape.python
#                                 ^^ comment.line.double-dash.sql constant.character.escape.python

# doubled braces of a raw single-quoted string
sql = r'SELECT {{a}} FROM t -- {{b}}'
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                   ^ meta.string.python - meta.statement
#              ^^ constant.character.escape.python
#                 ^^ constant.character.escape.python
#                    ^^^^ keyword.other
#                              ^^ comment.line.double-dash.sql constant.character.escape.python
#                                 ^^ comment.line.double-dash.sql constant.character.escape.python

# doubled braces of a raw triple-double-quoted string
sql = r"""SELECT {{a}} FROM t -- {{b}}"""
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                     ^^^ meta.string.python - meta.statement
#                ^^ constant.character.escape.python
#                   ^^ constant.character.escape.python
#                      ^^^^ keyword.other
#                                ^^ comment.line.double-dash.sql constant.character.escape.python
#                                   ^^ comment.line.double-dash.sql constant.character.escape.python

# doubled braces of a raw triple-single-quoted string
sql = r'''SELECT {{a}} FROM t -- {{b}}'''
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                     ^^^ meta.string.python - meta.statement
#                ^^ constant.character.escape.python
#                   ^^ constant.character.escape.python
#                      ^^^^ keyword.other
#                                ^^ comment.line.double-dash.sql constant.character.escape.python
#                                   ^^ comment.line.double-dash.sql constant.character.escape.python

# an array literal of LIKE ANY with doubled braces in a double-quoted string
sql = "SELECT a FROM t WHERE b LIKE ANY ('{{x%, y}}')"
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                       ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                        ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.group.sql meta.string.like.sql
#                                                   ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                                    ^ meta.string.python - meta.statement
#                                         ^^ constant.character.escape.python
#                                            ^ constant.other.wildcard.percent.sql
#                                             ^ punctuation.separator.sequence.sql
#                                                ^^ constant.character.escape.python

# an array literal of LIKE ANY with doubled braces in a single-quoted string
sql = 'SELECT a FROM t WHERE b LIKE ANY (\'{{x%, y}}\')'
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                       ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                        ^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.group.sql meta.string.like.sql
#                                                     ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                                      ^ meta.string.python - meta.statement
#                                          ^^ constant.character.escape.python
#                                             ^ constant.other.wildcard.percent.sql
#                                              ^ punctuation.separator.sequence.sql
#                                                 ^^ constant.character.escape.python

# an array literal of LIKE ANY with doubled braces in a triple-double-quoted string
sql = """SELECT a FROM t WHERE b LIKE ANY ('{{x%, y}}')"""
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                         ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                          ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.group.sql meta.string.like.sql
#                                                     ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                                      ^^^ meta.string.python - meta.statement
#                                           ^^ constant.character.escape.python
#                                              ^ constant.other.wildcard.percent.sql
#                                               ^ punctuation.separator.sequence.sql
#                                                  ^^ constant.character.escape.python

# an array literal of LIKE ANY with doubled braces in a triple-single-quoted string
sql = '''SELECT a FROM t WHERE b LIKE ANY ('{{x%, y}}')'''
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                         ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                          ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.group.sql meta.string.like.sql
#                                                     ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                                      ^^^ meta.string.python - meta.statement
#                                           ^^ constant.character.escape.python
#                                              ^ constant.other.wildcard.percent.sql
#                                               ^ punctuation.separator.sequence.sql
#                                                  ^^ constant.character.escape.python

# an array literal of LIKE ANY with doubled braces in a raw double-quoted string
sql = r"SELECT a FROM t WHERE b LIKE ANY ('{{x%, y}}')"
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                        ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                         ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.group.sql meta.string.like.sql
#                                                    ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                                     ^ meta.string.python - meta.statement
#                                          ^^ constant.character.escape.python
#                                             ^ constant.other.wildcard.percent.sql
#                                              ^ punctuation.separator.sequence.sql
#                                                 ^^ constant.character.escape.python

# an array literal of LIKE ANY with doubled braces in a raw triple-double-quoted string
sql = r"""SELECT a FROM t WHERE b LIKE ANY ('{{x%, y}}')"""
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                          ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                           ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.group.sql meta.string.like.sql
#                                                      ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                                       ^^^ meta.string.python - meta.statement
#                                            ^^ constant.character.escape.python
#                                               ^ constant.other.wildcard.percent.sql
#                                                ^ punctuation.separator.sequence.sql
#                                                   ^^ constant.character.escape.python

# an array literal of LIKE ANY with doubled braces in a raw triple-single-quoted string
sql = r'''SELECT a FROM t WHERE b LIKE ANY ('{{x%, y}}')'''
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                                          ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                           ^^^^^^^^^^^ meta.string.python meta.statement.select.sql meta.group.sql meta.string.like.sql
#                                                      ^ meta.string.python meta.statement.select.sql meta.group.sql
#                                                       ^^^ meta.string.python - meta.statement
#                                            ^^ constant.character.escape.python
#                                               ^ constant.other.wildcard.percent.sql
#                                                ^ punctuation.separator.sequence.sql
#                                                   ^^ constant.character.escape.python

####################
# Line continuations
####################

# line continuation within SQL code of a double-quoted string
sql = "SELECT a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ punctuation.separator.continuation.line.python

# line continuation within an SQL literal of a double-quoted string
sql = "SELECT 'a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                ^ string.quoted.single.sql punctuation.separator.continuation.line.python

# line continuation within a quoted name of a double-quoted string
sql = "SELECT \"a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^ variable.name.column.sql punctuation.separator.continuation.line.python

# line continuation within a block comment of a double-quoted string
sql = "SELECT 1 /* a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                    ^ comment.block.sql punctuation.separator.continuation.line.python

# line continuation within a line comment of a double-quoted string
sql = "SELECT 1 -- a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                    ^ comment.line.double-dash.sql punctuation.separator.continuation.line.python

# a continued line of a double-quoted string continues the SQL comment
sql = "SELECT a -- b \
c " + y
# <- meta.string.python source.sql.embedded.python comment.line.double-dash.sql
# ^ punctuation.definition.string.end.python
#   ^ keyword.operator.arithmetic.python - source.sql

# line continuation within SQL code of a single-quoted string
sql = 'SELECT a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#               ^ punctuation.separator.continuation.line.python

# line continuation within an SQL literal of a single-quoted string
sql = 'SELECT \'a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^ meta.string.python meta.statement.select.sql
#             ^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                 ^ string.quoted.single.sql punctuation.separator.continuation.line.python

# line continuation within a quoted name of a single-quoted string
sql = 'SELECT "a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ variable.name.column.sql punctuation.separator.continuation.line.python

# line continuation within a block comment of a single-quoted string
sql = 'SELECT 1 /* a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                    ^ comment.block.sql punctuation.separator.continuation.line.python

# line continuation within a line comment of a single-quoted string
sql = 'SELECT 1 -- a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^ meta.string.python - meta.statement
#      ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                    ^ comment.line.double-dash.sql punctuation.separator.continuation.line.python

# a continued line of a single-quoted string continues the SQL comment
sql = 'SELECT a -- b \
c ' + y
# <- meta.string.python source.sql.embedded.python comment.line.double-dash.sql
# ^ punctuation.definition.string.end.python
#   ^ keyword.operator.arithmetic.python - source.sql

# line continuation within SQL code of a raw double-quoted string
sql = r"SELECT a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ punctuation.separator.continuation.line.python

# line continuation within an SQL literal of a raw double-quoted string
sql = r"SELECT 'a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql
#              ^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                 ^ string.quoted.single.sql punctuation.separator.continuation.line.python

# line continuation within a block comment of a raw double-quoted string
sql = r"SELECT 1 /* a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                     ^ comment.block.sql punctuation.separator.continuation.line.python

# line continuation within a line comment of a raw double-quoted string
sql = r"SELECT 1 -- a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                     ^ comment.line.double-dash.sql punctuation.separator.continuation.line.python

# a continued line of a raw double-quoted string continues the SQL comment
sql = r"SELECT a -- b \
c " + y
# <- meta.string.python source.sql.embedded.python comment.line.double-dash.sql
# ^ punctuation.definition.string.end.python
#   ^ keyword.operator.arithmetic.python - source.sql

# line continuation within SQL code of a raw single-quoted string
sql = r'SELECT a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                ^ punctuation.separator.continuation.line.python

# line continuation within an SQL literal of a raw single-quoted string
sql = r'SELECT $$a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^ meta.string.python meta.statement.select.sql
#              ^^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                  ^ punctuation.separator.continuation.line.python

# line continuation within a quoted name of a raw single-quoted string
sql = r'SELECT "a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                 ^ variable.name.column.sql punctuation.separator.continuation.line.python

# line continuation within a block comment of a raw single-quoted string
sql = r'SELECT 1 /* a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                     ^ comment.block.sql punctuation.separator.continuation.line.python

# line continuation within a line comment of a raw single-quoted string
sql = r'SELECT 1 -- a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^ meta.string.python - meta.statement
#       ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                     ^ comment.line.double-dash.sql punctuation.separator.continuation.line.python

# a continued line of a raw single-quoted string continues the SQL comment
sql = r'SELECT a -- b \
c ' + y
# <- meta.string.python source.sql.embedded.python comment.line.double-dash.sql
# ^ punctuation.definition.string.end.python
#   ^ keyword.operator.arithmetic.python - source.sql

# line continuation within SQL code of a triple-double-quoted string
sql = """SELECT a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^ meta.string.python
#        ^^^^^^^^^^^ source.sql.embedded.python
#                 ^ punctuation.separator.continuation.line.python
FROM t """
# <- meta.string.python meta.statement.select.sql
# ^^^^^ meta.string.python meta.statement.select.sql
#      ^^^ meta.string.python - meta.statement

# line continuation within SQL code of a triple-single-quoted string
sql = '''SELECT a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^ meta.string.python
#        ^^^^^^^^^^^ source.sql.embedded.python
#                 ^ punctuation.separator.continuation.line.python
FROM t '''
# <- meta.string.python meta.statement.select.sql
# ^^^^^ meta.string.python meta.statement.select.sql
#      ^^^ meta.string.python - meta.statement

# a backslash at the end of a line of a raw triple-double-quoted string is part of the SQL
sql = r"""SELECT a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^ - punctuation.separator.continuation.line.python
FROM t """
# <- meta.string.python meta.statement.select.sql
# ^^^^^ meta.string.python meta.statement.select.sql
#      ^^^ meta.string.python - meta.statement

# a backslash at the end of a line of a raw triple-single-quoted string is part of the SQL
sql = r'''SELECT a \
# <- - meta.statement - meta.string
# ^^^^^ - meta.statement - meta.string
#      ^^^ meta.string.python - meta.statement
#         ^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^ - punctuation.separator.continuation.line.python
FROM t '''
# <- meta.string.python meta.statement.select.sql
# ^^^^^ meta.string.python meta.statement.select.sql
#      ^^^ meta.string.python - meta.statement

# an escaped backslash does not continue an SQL comment of a triple-double-quoted string
sql = """SELECT a -- C:\\
FROM t """
# <- meta.string.python source.sql.embedded.python meta.statement.select.sql keyword.other - comment
# ^^^^^ meta.string.python meta.statement.select.sql
#      ^^^ meta.string.python - meta.statement

# line continuation within an SQL literal of a triple-double-quoted string
sql = """SELECT 'a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                  ^ string.quoted.single.sql punctuation.separator.continuation.line.python
b """
# <- meta.string.python meta.statement.select.sql meta.string.sql
# ^^^ meta.string.python - meta.statement

# line continuation within a quoted name of a triple-double-quoted string
sql = """SELECT "a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^ variable.name.column.sql punctuation.separator.continuation.line.python
b """
# <- meta.string.python meta.statement.select.sql
# ^^^ meta.string.python - meta.statement

# line continuation within a block comment of a triple-double-quoted string
sql = """SELECT 1 /* a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                      ^ comment.block.sql punctuation.separator.continuation.line.python
b """
# <- meta.string.python meta.statement.select.sql
# ^^^ meta.string.python - meta.statement

# line continuation within a line comment of a triple-double-quoted string
sql = """SELECT 1 -- a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                      ^ comment.line.double-dash.sql punctuation.separator.continuation.line.python
b """
# <- meta.string.python meta.statement.select.sql
# ^^^ meta.string.python - meta.statement

# a continued line of a triple-double-quoted string continues the SQL comment
sql = """SELECT a -- b \
c """
# <- meta.string.python source.sql.embedded.python comment.line.double-dash.sql

# an escaped backslash does not continue an SQL comment of a triple-single-quoted string
sql = '''SELECT a -- C:\\
FROM t '''
# <- meta.string.python source.sql.embedded.python meta.statement.select.sql keyword.other - comment
# ^^^^^ meta.string.python meta.statement.select.sql
#      ^^^ meta.string.python - meta.statement

# line continuation within an SQL literal of a triple-single-quoted string
sql = '''SELECT 'a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^ meta.string.python meta.statement.select.sql
#               ^^^^ meta.string.python meta.statement.select.sql meta.string.sql
#                  ^ string.quoted.single.sql punctuation.separator.continuation.line.python
b '''
# <- meta.string.python meta.statement.select.sql meta.string.sql
# ^^^ meta.string.python - meta.statement

# line continuation within a quoted name of a triple-single-quoted string
sql = '''SELECT "a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                  ^ variable.name.column.sql punctuation.separator.continuation.line.python
b '''
# <- meta.string.python meta.statement.select.sql
# ^^^ meta.string.python - meta.statement

# line continuation within a block comment of a triple-single-quoted string
sql = '''SELECT 1 /* a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                      ^ comment.block.sql punctuation.separator.continuation.line.python
b '''
# <- meta.string.python meta.statement.select.sql
# ^^^ meta.string.python - meta.statement

# line continuation within a line comment of a triple-single-quoted string
sql = '''SELECT 1 -- a \
# <- - meta.statement - meta.string
# ^^^^ - meta.statement - meta.string
#     ^^^ meta.string.python - meta.statement
#        ^^^^^^^^^^^^^^^ meta.string.python meta.statement.select.sql
#                      ^ comment.line.double-dash.sql punctuation.separator.continuation.line.python
b '''
# <- meta.string.python meta.statement.select.sql
# ^^^ meta.string.python - meta.statement

# a continued line of a triple-single-quoted string continues the SQL comment
sql = '''SELECT a -- b \
c '''
# <- meta.string.python source.sql.embedded.python comment.line.double-dash.sql
