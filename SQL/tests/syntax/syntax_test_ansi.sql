-- SYNTAX TEST "Packages/SQL/AnsiSQL.sublime-syntax"

-- ----------------------------------------------------------------------------
-- Comments
-- ----------------------------------------------------------------------------

-- <simple comment> ::= <simple comment introducer> [ <comment character> ... ] <newline>
-- comment
-- <- comment.line.double-dash.sql punctuation.definition.comment.sql
-- ^^^^^^^^^ comment.line.double-dash.sql

-- <bracketed comment> ::= /* <bracketed comment contents> */
    /* block */
-- ^ - comment
--  ^^ comment.block.sql punctuation.definition.comment.begin.sql
--    ^^^^^^^ comment.block.sql - punctuation
--           ^^ comment.block.sql punctuation.definition.comment.end.sql
--             ^ - comment

-- <bracketed comment> ::= /* <bracketed comment contents> */  (with merge conflict markers)
/*
-- <- comment.block.sql punctuation.definition.comment.begin.sql
<<<<<<< HEAD
-- <- comment.block.sql meta.block.conflict.begin.diff punctuation.section.block.begin.diff
--^^^^^^^^^^ comment.block.sql meta.block.conflict.begin.diff
--^^^^^ punctuation.section.block.begin.diff
--      ^^^^ entity.name.section.diff
=======
-- <- comment.block.sql meta.block.conflict.separator.diff punctuation.section.block.diff
--^^^^^ comment.block.sql meta.block.conflict.separator.diff punctuation.section.block.diff
>>>>>>> master
-- <- comment.block.sql meta.block.conflict.end.diff punctuation.section.block.end.diff
--^^^^^^^^^^^^ comment.block.sql meta.block.conflict.end.diff
--^^^^^ punctuation.section.block.end.diff
--      ^^^^^^ entity.name.section.diff
*/
-- <- comment.block.sql punctuation.definition.comment.end.sql

-- <bracketed comment> ::= /** <bracketed comment contents> */  (with merge conflict markers)
/**
-- <- comment.block.documentation.sql punctuation.definition.comment.begin.sql
<<<<<<< HEAD
-- <- comment.block.documentation.sql meta.block.conflict.begin.diff punctuation.section.block.begin.diff
--^^^^^^^^^^ comment.block.documentation.sql meta.block.conflict.begin.diff
--^^^^^ punctuation.section.block.begin.diff
--      ^^^^ entity.name.section.diff
=======
-- <- comment.block.documentation.sql meta.block.conflict.separator.diff punctuation.section.block.diff
--^^^^^ comment.block.documentation.sql meta.block.conflict.separator.diff punctuation.section.block.diff
>>>>>>> master
-- <- comment.block.documentation.sql meta.block.conflict.end.diff punctuation.section.block.end.diff
--^^^^^^^^^^^^ comment.block.documentation.sql meta.block.conflict.end.diff
--^^^^^ punctuation.section.block.end.diff
--      ^^^^^^ entity.name.section.diff
*/
-- <- comment.block.documentation.sql punctuation.definition.comment.end.sql

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- <empty specification> ::= ARRAY <left bracket or trigraph> <right bracket or trigraph>
    ARRAY[]
--  ^^^^^ keyword.declaration.sql
--       ^^ meta.brackets.sql
--       ^ punctuation.section.brackets.begin.sql
--        ^ punctuation.section.brackets.end.sql

-- <array value constructor by enumeration> ::=
--    ARRAY <left bracket> <array element list> <right bracket>
    ARRAY [ col1, col2 ]
--  ^^^^^ keyword.declaration.sql
--        ^^^^^^^^^^^^^^ meta.brackets.sql
--        ^ punctuation.section.brackets.begin.sql
--          ^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^ meta.column-name.sql
--                     ^ punctuation.section.brackets.end.sql

-- <array value constructor by enumeration> ::=
--    ARRAY <left bracket trigraph> <array element list> <right bracket trigraph>
    ARRAY ??( col1, col2 ??)
--  ^^^^^ keyword.declaration.sql
--        ^^^^^^^^^^^^^^^^^^ meta.brackets.sql
--        ^^^ punctuation.section.brackets.begin.sql
--            ^^^^ meta.column-name.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^ meta.column-name.sql
--                       ^^^ punctuation.section.brackets.end.sql

-- <array value constructor by query> ::= ARRAY <table subquery>
    ARRAY( SELECT 1 )
--  ^^^^^ keyword.declaration.sql
--       ^^^^^^^^^^^^ meta.group.sql
--       ^ punctuation.section.group.begin.sql
--         ^^^^^^^^^ meta.statement.select.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.section.group.end.sql

-- <value expression> <right paren> <right bracket>  (stray brackets)
    1 ) ]
--  ^^^^^ - meta.statement
--  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--    ^ invalid.illegal.stray.sql
--      ^ invalid.illegal.stray.sql

-- <char length expression> ::= { CHAR_LENGTH | CHARACTER_LENGTH }
--   ( <character value expression> [ USING <char length units> ] )
    CHAR_LENGTH ( s USING OCTETS ) , CHARACTER_LENGTH ( s USING CHARACTERS )
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                 ^ - meta.function-call
--                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^^^^^^ support.function.sql
--              ^ punctuation.section.arguments.begin.sql
--                ^ meta.column-name.sql
--                  ^^^^^ keyword.other.sql
--                        ^^^^^^ keyword.other.unit.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^^^^^^^^^^^ support.function.sql
--                                                    ^ punctuation.section.arguments.begin.sql
--                                                      ^ meta.column-name.sql
--                                                        ^^^^^ keyword.other.sql
--                                                              ^^^^^^^^^^ keyword.other.unit.sql
--                                                                         ^ punctuation.section.arguments.end.sql

-- <character substring function> ::= SUBSTRING ( <character value expression>
--   FROM <start position> FOR <string length> USING <char length units> )
    SUBSTRING ( s FROM 2 FOR 3 USING OCTETS )
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--              ^ meta.column-name.sql
--                ^^^^ keyword.other.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^^^ keyword.other.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^^^^ keyword.other.sql
--                                   ^^^^^^ keyword.other.unit.sql
--                                          ^ punctuation.section.arguments.end.sql

-- <character position expression> ::= POSITION ( <character value expression 1> IN
--   <character value expression 2> USING <char length units> ) , <character overlay function>
    POSITION ( a IN b USING CHARACTERS ) , OVERLAY ( a PLACING b FROM 1 USING OCTETS )
--  ^^^^^^^^ support.function.sql
--             ^ meta.column-name.sql
--               ^^ keyword.other.sql
--                  ^ meta.column-name.sql
--                    ^^^^^ keyword.other.sql
--                          ^^^^^^^^^^ keyword.other.unit.sql
--                                         ^^^^^^^ support.function.sql
--                                                   ^ meta.column-name.sql
--                                                     ^^^^^^^ keyword.other.sql
--                                                             ^ meta.column-name.sql
--                                                               ^^^^ keyword.other.sql
--                                                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                      ^^^^^ keyword.other.sql
--                                                                            ^^^^^^ keyword.other.unit.sql

-- <character substring function> ::= SUBSTRING ( <character value expression>
--   FROM <start position> USING <char length units> )  (unit words as column names)
    SUBSTRING ( characters FROM octets USING characters )
--              ^^^^^^^^^^ meta.column-name.sql
--                         ^^^^ keyword.other.sql
--                              ^^^^^^ meta.column-name.sql
--                                     ^^^^^ keyword.other.sql
--                                           ^^^^^^^^^^ keyword.other.unit.sql

-- <character transliteration> ::= TRANSLATE ( <character value expression> USING
--   <transliteration name> ) , <transcoding> ::= CONVERT ( <character value expression>
--   USING <transcoding name> )
    TRANSLATE ( s USING latin_to_ascii ) , CONVERT ( s USING utf8_to_latin1 )
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--              ^ meta.column-name.sql
--                ^^^^^ keyword.other.sql
--                      ^^^^^^^^^^^^^^ meta.other-name.sql
--                                     ^ punctuation.section.arguments.end.sql
--                                         ^^^^^^^ support.function.sql
--                                                 ^ punctuation.section.arguments.begin.sql
--                                                   ^ meta.column-name.sql
--                                                     ^^^^^ keyword.other.sql
--                                                           ^^^^^^^^^^^^^^ meta.other-name.sql
--                                                                          ^ punctuation.section.arguments.end.sql

-- TRANSLATE ( <character value expression> , <character value expression> , ... )  (not ISO)
    TRANSLATE ( s , a , b )
--  ^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^^^^ support.function.sql
--              ^ meta.column-name.sql
--                ^ punctuation.separator.arguments.sql
--                  ^ meta.column-name.sql
--                    ^ punctuation.separator.arguments.sql
--                      ^ meta.column-name.sql

-- <normalize function> ::= NORMALIZE ( <character value expression>
--   [ , <normal form> [ , <normalize function result length> ] ] )
    NORMALIZE ( s ) , NORMALIZE ( s , NFKC ) , NORMALIZE ( nfc , NFD , 10 )
--  ^^^^^^^^^^^^^^^ meta.function-call.sql
--                    ^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^^^^ support.function.sql
--              ^ meta.column-name.sql
--                    ^^^^^^^^^ support.function.sql
--                                ^ meta.column-name.sql
--                                  ^ punctuation.separator.arguments.sql
--                                    ^^^^ constant.language.normal-form.sql
--                                             ^^^^^^^^^ support.function.sql
--                                                         ^^^ meta.column-name.sql
--                                                             ^ punctuation.separator.arguments.sql
--                                                               ^^^ constant.language.normal-form.sql
--                                                                   ^ punctuation.separator.arguments.sql
--                                                                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- <regex substring function> ::= SUBSTRING_REGEX ( <XQuery pattern> FLAG <XQuery option flag>
--   IN <regex subject string> FROM <start position> USING <char length units>
--   OCCURRENCE <regex occurrence> GROUP <regex capture group> )
    SUBSTRING_REGEX ( 'a+' FLAG 'i' IN s FROM 1 USING CHARACTERS OCCURRENCE 2 GROUP 1 )
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^^^^^^^^^^ support.function.sql
--                  ^ punctuation.section.arguments.begin.sql
--                         ^^^^ keyword.other.sql
--                                  ^^ keyword.other.sql
--                                     ^ meta.column-name.sql
--                                       ^^^^ keyword.other.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^^^^^ keyword.other.sql
--                                                    ^^^^^^^^^^ keyword.other.unit.sql
--                                                               ^^^^^^^^^^ keyword.other.sql
--                                                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                            ^^^^^ keyword.other.sql
--                                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                    ^ punctuation.section.arguments.end.sql

-- <regex occurrences function> ::= OCCURRENCES_REGEX ( <XQuery pattern> IN <regex subject string> ) ,
--   <regex position expression> ::= POSITION_REGEX ( [ <regex position start or after> ]
--   <XQuery pattern> [ FLAG <XQuery option flag> ] IN <regex subject string> )
    OCCURRENCES_REGEX ( 'a' IN s ) , POSITION_REGEX ( START 'a' IN s ) , POSITION_REGEX ( AFTER 'a' FLAG 'x' IN s )
--  ^^^^^^^^^^^^^^^^^ support.function.sql
--                          ^^ keyword.other.sql
--                             ^ meta.column-name.sql
--                                   ^^^^^^^^^^^^^^ support.function.sql
--                                                    ^^^^^ keyword.other.sql
--                                                              ^^ keyword.other.sql
--                                                                       ^^^^^^^^^^^^^^ support.function.sql
--                                                                                        ^^^^^ keyword.other.sql
--                                                                                                  ^^^^ keyword.other.sql
--                                                                                                           ^^ keyword.other.sql
--                                                                                                              ^ meta.column-name.sql

-- <regex transliteration> ::= TRANSLATE_REGEX ( <XQuery pattern> IN <regex subject string>
--   WITH <XQuery replacement string> FROM <start position> OCCURRENCE ALL )
    TRANSLATE_REGEX ( 'a' IN s WITH 'b' FROM 1 OCCURRENCE ALL )
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql - meta.clause.with
--  ^^^^^^^^^^^^^^^ support.function.sql
--                        ^^ keyword.other.sql
--                           ^ meta.column-name.sql
--                             ^^^^ keyword.other.sql
--                                      ^^^^ keyword.other.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^^^^^^^^ keyword.other.sql
--                                                        ^^^ keyword.other.sql

-- <regex position expression> ::= POSITION_REGEX ( <XQuery pattern> IN <regex subject string> )
--   (START and AFTER as column names)
    POSITION_REGEX ( 'a' IN after ) , SUBSTRING_REGEX ( 'a' IN start )
--  ^^^^^^^^^^^^^^ support.function.sql
--                       ^^ keyword.other.sql
--                          ^^^^^ meta.column-name.sql
--                                    ^^^^^^^^^^^^^^^ support.function.sql
--                                                          ^^ keyword.other.sql
--                                                             ^^^^^ meta.column-name.sql

-- <nth value function> ::= NTH_VALUE ( <value expression> , <nth row> ) <from first or last>
--   <null treatment> , <from first or last> ::= FROM FIRST | FROM LAST
    NTH_VALUE ( a , 2 ) FROM FIRST IGNORE NULLS OVER w , NTH_VALUE ( a , 2 ) FROM LAST RESPECT NULLS
--  ^^^^^^^^^ support.function.sql
--                      ^^^^ keyword.other.sql
--                           ^^^^^ keyword.other.sql
--                                 ^^^^^^ keyword.other.sql
--                                        ^^^^^ keyword.other.sql
--                                              ^^^^ keyword.other.sql
--                                                   ^ meta.window-name.sql
--                                                       ^^^^^^^^^ support.function.sql
--                                                                           ^^^^ keyword.other.sql
--                                                                                ^^^^ keyword.other.sql
--                                                                                     ^^^^^^^ keyword.other.sql
--                                                                                             ^^^^^ keyword.other.sql

-- SELECT <nth value function> OVER <window name> FROM <table name>
SELECT NTH_VALUE ( a , 2 ) FROM FIRST OVER w FROM t ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ support.function.sql
--                         ^^^^ keyword.other.sql
--                              ^^^^^ keyword.other.sql
--                                    ^^^^ keyword.other.sql
--                                         ^ meta.window-name.sql
--                                           ^^^^ keyword.other.dml.sql
--                                                ^ meta.table-name.sql

-- <general set function> ::= <computational operation> ( <value expression> ) ,
--   <computational operation> ::= EVERY | STDDEV_POP | STDDEV_SAMP | VAR_POP | VAR_SAMP
    EVERY ( b ) , STDDEV_POP ( a ) , STDDEV_SAMP ( a ) , VAR_POP ( a ) , VAR_SAMP ( a )
--  ^^^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--                ^^^^^^^^^^ support.function.aggregate.sql
--                                   ^^^^^^^^^^^ support.function.aggregate.sql
--                                                       ^^^^^^^ support.function.aggregate.sql
--                                                                       ^^^^^^^^ support.function.aggregate.sql

-- <computational operation> ::= COLLECT | FUSION | INTERSECTION ,
--   <binary set function type> ::= COVAR_POP | COVAR_SAMP | CORR
    COLLECT ( m ) , FUSION ( m ) , INTERSECTION ( m ) , COVAR_POP ( a , b ) , COVAR_SAMP ( a , b ) , CORR ( a , b )
--  ^^^^^^^ support.function.aggregate.sql
--                  ^^^^^^ support.function.aggregate.sql
--                                 ^^^^^^^^^^^^ support.function.aggregate.sql
--                                                      ^^^^^^^^^ support.function.aggregate.sql
--                                                                            ^^^^^^^^^^ support.function.aggregate.sql
--                                                                                                   ^^^^ support.function.aggregate.sql

-- <binary set function type> ::= REGR_SLOPE | REGR_INTERCEPT | REGR_COUNT | REGR_R2 | REGR_AVGX | ...
    REGR_SLOPE ( a , b ) , REGR_INTERCEPT ( a , b ) , REGR_COUNT ( a , b ) , REGR_R2 ( a , b ) , REGR_AVGX ( a , b )
--  ^^^^^^^^^^ support.function.aggregate.sql
--                         ^^^^^^^^^^^^^^ support.function.aggregate.sql
--                                                    ^^^^^^^^^^ support.function.aggregate.sql
--                                                                           ^^^^^^^ support.function.aggregate.sql
--                                                                                               ^^^^^^^^^ support.function.aggregate.sql

-- <binary set function type> ::= ... | REGR_AVGY | REGR_SXX | REGR_SYY | REGR_SXY ,
--   <grouping operation> ::= GROUPING ( <column reference> [ { , <column reference> }... ] )
    REGR_AVGY ( a , b ) , REGR_SXX ( a , b ) , REGR_SYY ( a , b ) , REGR_SXY ( a , b ) , GROUPING ( a , b )
--  ^^^^^^^^^ support.function.aggregate.sql
--                        ^^^^^^^^ support.function.aggregate.sql
--                                             ^^^^^^^^ support.function.aggregate.sql
--                                                                  ^^^^^^^^ support.function.aggregate.sql
--                                                                                       ^^^^^^^^ support.function.aggregate.sql

-- <inverse distribution function> ::= PERCENTILE_DISC ( <inverse distribution function argument> )
--   <within group specification>
    PERCENTILE_DISC ( 0.5 ) WITHIN GROUP ( ORDER BY a DESC )
--  ^^^^^^^^^^^^^^^ support.function.aggregate.sql
--                          ^^^^^^ keyword.other.sql
--                                 ^^^^^ keyword.other.sql
--                                         ^^^^^ keyword.other.dml.sql
--                                                    ^^^^ keyword.other.order.sql

-- <hypothetical set function> ::= <rank function type>
--   ( <hypothetical set function value expression list> ) <within group specification> ,
--   <rank function type> ::= RANK | DENSE_RANK | PERCENT_RANK | CUME_DIST
    RANK ( 1 ) WITHIN GROUP ( ORDER BY a ) , DENSE_RANK ( 1 ) WITHIN GROUP ( ORDER BY a DESC ) , PERCENT_RANK ( 1 ) WITHIN GROUP ( ORDER BY a ) , CUME_DIST ( 1 ) WITHIN GROUP ( ORDER BY a )
--  ^^^^ support.function.aggregate.sql
--             ^^^^^^ keyword.other.sql
--                                           ^^^^^^^^^^ support.function.aggregate.sql
--                                                                                      ^^^^ keyword.other.order.sql
--                                                                                               ^^^^^^^^^^^^ support.function.aggregate.sql
--                                                                                                                                                ^^^^^^^^^ support.function.aggregate.sql

-- <rank function> ::= <rank function type> ( ) OVER <window name>
    RANK ( ) OVER w , DENSE_RANK ( ) OVER w , PERCENT_RANK ( ) OVER w , CUME_DIST ( ) OVER w
--  ^^^^ support.function.sql
--                    ^^^^^^^^^^ support.function.sql
--                                            ^^^^^^^^^^^^ support.function.sql
--                                                                      ^^^^^^^^^ support.function.sql

-- <quantified comparison predicate> ::= <row value predicand> <comp op> <quantifier>
--   <table subquery>
    a = ANY ( SELECT b FROM u ) , a < SOME ( SELECT b FROM u ) , a > ALL ( SELECT b FROM u )
--      ^^^ keyword.operator.comparison.sql
--                                    ^^^^ keyword.operator.comparison.sql
--                                                                   ^^^ keyword.operator.comparison.sql

-- <computational operation> ::= ANY | SOME  (aggregate functions, not quantifiers)
    ANY ( b ) , SOME ( b )
--  ^^^ support.function.aggregate.sql
--      ^ punctuation.section.arguments.begin.sql
--              ^^^^ support.function.aggregate.sql

-- <quantified comparison predicate> ::= <row value predicand> <comp op> <quantifier>
--   <table subquery>  (split over lines)
    a =
--  ^ meta.column-name.sql
--    ^ keyword.operator.comparison.sql
    ANY ( SELECT b FROM u )
--  ^^^ keyword.operator.comparison.sql
--      ^ punctuation.section.group.begin.sql

-- <listagg set function> ::= LISTAGG ( <character value expression> , <listagg separator>
--   ON OVERFLOW TRUNCATE <listagg truncation filler> WITH COUNT ) <within group specification>
    LISTAGG ( a , ',' ON OVERFLOW TRUNCATE '...' WITH COUNT ) WITHIN GROUP ( ORDER BY a )
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                               ^^^^^^^^^^ meta.clause.with.sql
--                                                          ^ - meta.clause.with
--  ^^^^^^^ support.function.aggregate.sql
--          ^ punctuation.section.arguments.begin.sql
--            ^ meta.column-name.sql
--                    ^^ keyword.other.sql
--                       ^^^^^^^^ keyword.other.sql
--                                ^^^^^^^^ keyword.other.sql
--                                               ^^^^ keyword.other.sql
--                                                    ^^^^^ storage.modifier.sql
--                                                          ^ punctuation.section.arguments.end.sql
--                                                            ^^^^^^ keyword.other.sql

-- <listagg set function> ::= LISTAGG ( DISTINCT <character value expression> , <listagg separator>
--   ON OVERFLOW TRUNCATE WITHOUT COUNT ) , <overflow behavior> ::= ERROR
    LISTAGG ( DISTINCT a , x ON OVERFLOW TRUNCATE WITHOUT COUNT ) , LISTAGG ( a , x ON OVERFLOW ERROR )
--                                                ^^^^^^^^^^^^^ meta.clause.without.sql
--  ^^^^^^^ support.function.aggregate.sql
--            ^^^^^^^^ keyword.other.dml.sql
--                         ^ meta.column-name.sql
--                           ^^ keyword.other.sql
--                              ^^^^^^^^ keyword.other.sql
--                                       ^^^^^^^^ keyword.other.sql
--                                                ^^^^^^^ keyword.other.sql
--                                                        ^^^^^ storage.modifier.sql
--                                                                  ^^^^^^^ support.function.aggregate.sql
--                                                                                  ^^ keyword.other.sql
--                                                                                     ^^^^^^^^ keyword.other.sql
--                                                                                              ^^^^^ keyword.other.sql

-- <JSON array aggregate constructor> ::= JSON_ARRAYAGG ( <JSON value expression>
--   <JSON array aggregate order by clause> <JSON constructor null clause> )
    JSON_ARRAYAGG ( a ORDER BY a DESC ABSENT ON NULL )
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^^^^^^^^ support.function.sql
--                  ^ meta.column-name.sql
--                    ^^^^^ keyword.other.dml.sql
--                          ^^ keyword.other.dml.sql
--                             ^ meta.column-name.sql
--                               ^^^^ keyword.other.order.sql
--                                    ^^^^^^ keyword.other.json.sql
--                                           ^^ keyword.other.json.sql
--                                              ^^^^ constant.language.null.sql

-- <next value expression> ::= NEXT VALUE FOR <sequence generator name>
    NEXT VALUE FOR seq , NEXT VALUE FOR s.seq , next , value
--  ^^^^ keyword.other.sql
--       ^^^^^ keyword.other.sql
--             ^^^ keyword.other.sql
--                 ^^^ meta.other-name.sql
--                       ^^^^ keyword.other.sql
--                            ^^^^^ keyword.other.sql
--                                  ^^^ keyword.other.sql
--                                      ^ meta.other-name.sql
--                                       ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                        ^^^ meta.other-name.sql
--                                              ^^^^ meta.column-name.sql
--                                                     ^^^^^ meta.column-name.sql

-- <subtype treatment> ::= TREAT ( <subtype operand> AS <target subtype> )
    TREAT ( a AS person )
--  ^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^ support.function.sql
--        ^ punctuation.section.arguments.begin.sql
--          ^ meta.column-name.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^ support.type.sql
--                      ^ punctuation.section.arguments.end.sql

-- <cast specification> ::= CAST ( <cast operand> AS <user-defined type name> ) ,
--   <user-defined type name> ::= <schema name> . <qualified identifier>
    CAST ( a AS s.person ) , TREAT ( a AS s.employee )
--  ^^^^ support.function.sql
--           ^^ keyword.operator.assignment.as.sql
--              ^ support.type.sql
--               ^ support.type.sql punctuation.accessor.dot.sql
--                ^^^^^^ support.type.sql
--                           ^^^^^ support.function.sql
--                                        ^ support.type.sql
--                                         ^ support.type.sql punctuation.accessor.dot.sql
--                                          ^^^^^^^^ support.type.sql

-- SELECT <multiset set function> , <multiset element reference> , <cardinality expression> ,
--   <reference resolution> FROM <table name>  (SET is no statement here)
--   <multiset set function> ::= SET ( <multiset value expression> )
SELECT SET ( m ) , ELEMENT ( m ) , CARDINALITY ( m ) , DEREF ( r ) FROM t ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.set
--                                                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--           ^ meta.column-name.sql
--                 ^^^^^^^ support.function.sql
--                                 ^^^^^^^^^^^ support.function.sql
--                                                     ^^^^^ support.function.sql
--                                                                 ^^^^ keyword.other.dml.sql
--                                                                      ^ meta.table-name.sql

-- <routine invocation> ::= <schema name> . <qualified identifier> <SQL argument list> ,
--   <direct invocation> ::= <value expression primary> . <method name> <SQL argument list>
    s.f ( 1 ) , a.method ( 1 ) , "s"."f" ( 1 ) , s.t.f ( )
--  ^^^^^^^^^ meta.function-call.sql
--              ^^^^^^^^^^^^^^ meta.function-call.sql
--  ^ variable.function.sql
--   ^ variable.function.sql punctuation.accessor.dot.sql
--    ^ variable.function.sql
--      ^ punctuation.section.arguments.begin.sql
--        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.section.arguments.end.sql
--              ^ variable.function.sql
--                ^^^^^^ variable.function.sql
--                               ^^^ variable.function.sql
--                                   ^^^ variable.function.sql
--                                               ^ variable.function.sql
--                                                 ^ variable.function.sql
--                                                   ^ variable.function.sql
--                                                     ^ punctuation.section.arguments.begin.sql

-- <new specification> ::= NEW <path-resolved user-defined type name> <SQL argument list>
    NEW person ( 'x' ) , NEW s.person ( )
--  ^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                       ^^^^^^^^^^^^^^^^ meta.function-call.sql
--  ^^^ keyword.operator.word.new.sql
--      ^^^^^^ support.type.sql
--             ^ punctuation.section.arguments.begin.sql
--                   ^ punctuation.section.arguments.end.sql
--                       ^^^ keyword.operator.word.new.sql
--                           ^ support.type.sql
--                            ^ support.type.sql punctuation.accessor.dot.sql
--                             ^^^^^^ support.type.sql

-- <static method invocation> ::= <path-resolved user-defined type name> :: <method name>
--     [ <SQL argument list> ]
    person::create ( 1 ) , person :: m
--          ^^^^^^^^^^^^ meta.function-call.sql
--  ^^^^^^ support.type.sql - meta.function-call
--        ^^ punctuation.accessor.double-colon.sql - meta.function-call
--          ^^^^^^ support.function.sql
--                 ^ punctuation.section.arguments.begin.sql
--                         ^^^^^^ support.type.sql
--                                ^^ punctuation.accessor.double-colon.sql
--                                   ^ meta.function-call.sql support.function.sql

-- <dereference operation> ::= <reference value expression> -> <attribute name>
    r -> name , r->name
--  ^ meta.column-name.sql
--    ^^ punctuation.accessor.arrow.sql
--       ^^^^ meta.column-name.sql
--              ^ meta.column-name.sql
--               ^^ punctuation.accessor.arrow.sql
--                 ^^^^ meta.column-name.sql

-- <datetime factor> ::= <datetime primary> <time zone>
--   <time zone> ::= AT <time zone specifier>
--   <time zone specifier> ::= LOCAL | TIME ZONE <interval primary>
    ts AT LOCAL , ts AT TIME ZONE INTERVAL '+02:00' HOUR TO MINUTE , ts AT TIME ZONE tz
--  ^^ meta.column-name.sql
--     ^^ keyword.other.sql
--        ^^^^^ storage.modifier.sql
--                ^^ meta.column-name.sql
--                   ^^ keyword.other.sql
--                      ^^^^ storage.modifier.sql
--                           ^^^^ storage.modifier.sql
--                                ^^^^^^^^ storage.type.sql
--                                                                   ^^ meta.column-name.sql
--                                                                      ^^ keyword.other.sql
--                                                                         ^^^^ storage.modifier.sql
--                                                                              ^^^^ storage.modifier.sql
--                                                                                   ^^ meta.column-name.sql

-- <interval value expression> ::= ( <datetime value expression> - <datetime term> )
--     <interval qualifier>
    ( a - b ) DAY TO SECOND , ( a - b ) YEAR , ( a ) day_count
--  ^ meta.group.sql punctuation.section.group.begin.sql
--    ^ meta.column-name.sql
--          ^ meta.group.sql punctuation.section.group.end.sql
--            ^^^^^^^^^^^^^ keyword.other.unit.sql
--                                      ^^^^ keyword.other.unit.sql
--                                                   ^^^^^^^^^ - keyword.other.unit

-- <multiset value expression> ::= <multiset value expression> MULTISET { UNION | EXCEPT }
--     [ ALL | DISTINCT ] <multiset term>
--   <multiset term> ::= <multiset term> MULTISET INTERSECT [ ALL | DISTINCT ] <multiset primary>
    a MULTISET UNION ALL b , a MULTISET EXCEPT DISTINCT b , a MULTISET INTERSECT b , MULTISET [ 1 ]
--  ^ meta.column-name.sql
--    ^^^^^^^^ keyword.operator.word.sql
--             ^^^^^ keyword.operator.word.sql
--                   ^^^ keyword.operator.word.sql
--                       ^ meta.column-name.sql
--                             ^^^^^^^^ keyword.operator.word.sql
--                                      ^^^^^^ keyword.operator.word.sql
--                                             ^^^^^^^^ keyword.operator.word.sql
--                                                            ^^^^^^^^ keyword.operator.word.sql
--                                                                     ^^^^^^^^^ keyword.operator.word.sql
--                                                                               ^ meta.column-name.sql
--                                                                                   ^^^^^^^^ keyword.declaration.sql

-- <member predicate> ::= <row value predicand> [ NOT ] MEMBER [ OF ] <multiset value expression>
--   <submultiset predicate> ::= <row value predicand> [ NOT ] SUBMULTISET [ OF ]
--     <multiset value expression>
    x MEMBER OF m , x NOT MEMBER m , m SUBMULTISET OF n , m NOT SUBMULTISET n
--  ^ meta.column-name.sql
--    ^^^^^^ keyword.operator.comparison.sql
--           ^^ keyword.operator.comparison.sql
--              ^ meta.column-name.sql
--                    ^^^ keyword.operator.logical.sql
--                        ^^^^^^ keyword.operator.comparison.sql
--                               ^ meta.column-name.sql
--                                     ^^^^^^^^^^^ keyword.operator.comparison.sql
--                                                 ^^ keyword.operator.comparison.sql
--                                                    ^ meta.column-name.sql
--                                                          ^^^ keyword.operator.logical.sql
--                                                              ^^^^^^^^^^^ keyword.operator.comparison.sql
--                                                                          ^ meta.column-name.sql

-- <datetime value function> , <general value specification> ::= CURRENT_PATH
--     | CURRENT_DEFAULT_TRANSFORM_GROUP
--     | CURRENT_TRANSFORM_GROUP_FOR_TYPE <path-resolved user-defined type name> | SYSTEM_USER | ...
    CURRENT_DATE , CURRENT_TIME , LOCALTIME , LOCALTIMESTAMP , CURRENT_PATH , CURRENT_DEFAULT_TRANSFORM_GROUP
--  ^^^^^^^^^^^^ support.function.scalar.sql
--                 ^^^^^^^^^^^^ support.function.scalar.sql
--                                ^^^^^^^^^ support.function.scalar.sql
--                                            ^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                             ^^^^^^^^^^^^ support.function.scalar.sql
--                                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ support.function.scalar.sql
    , CURRENT_TRANSFORM_GROUP_FOR_TYPE s.person , SYSTEM_USER
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ support.function.scalar.sql
--                                     ^ support.type.sql
--                                       ^^^^^^ support.type.sql
--                                                ^^^^^^^^^^^ support.function.user.sql

-- <fold> ::= UPPER ( <character value expression> ) ,
--   <width bucket function> ::= WIDTH_BUCKET ( <operand> , <bound 1> , <bound 2> , <count> ) ,
--   <trim array function> ::= TRIM_ARRAY ( <array value expression> , <numeric value expression> ) ,
--   <window function> ::= ROW_NUMBER ( ) OVER <window specification>
--     | { LEAD | LAG } ( <value expression> ) OVER <window name>
    UPPER ( a ) , WIDTH_BUCKET ( a , 0 , 10 , 5 ) , TRIM_ARRAY ( arr , 1 ) , ROW_NUMBER ( ) OVER ( ) , LAG ( a ) OVER w
--  ^^^^^^^^^^^ meta.function-call.sql
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                                  ^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--                                                                           ^^^^^^^^^^^^^^ meta.function-call.sql
--                                                                                                     ^^^^^^^^^ meta.function-call.sql
--  ^^^^^ support.function.sql
--                ^^^^^^^^^^^^ support.function.sql
--                                                  ^^^^^^^^^^ support.function.sql
--                                                                           ^^^^^^^^^^ support.function.sql
--                                                                                          ^^^^ keyword.other.sql
--                                                                                                     ^^^ support.function.sql
--                                                                                                               ^^^^ keyword.other.sql
--                                                                                                                    ^ meta.window-name.sql

-- ----------------------------------------------------------------------------
-- ALTER ASSERTION statements
-- ----------------------------------------------------------------------------

-- ALTER ASSERTION <constraint name> (no ISO statement)
ALTER ASSERTION x;
--    ^^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- ALTER CHARACTER SET <character set name> (no ISO statement)
ALTER CHARACTER SET x;
--              ^^^ - keyword.other.ddl
--                  ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER COLLATION statements
-- ----------------------------------------------------------------------------

-- ALTER COLLATION <collation name> (no ISO statement)
ALTER COLLATION x;
--    ^^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER DOMAIN statements
-- ----------------------------------------------------------------------------

-- ALTER DOMAIN <domain name> ADD CONSTRAINT <constraint name> CHECK ( <search condition> )
ALTER DOMAIN d ADD CONSTRAINT c CHECK (VALUE > 0);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^ meta.statement.alter.sql - meta.domain
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.domain.sql
--                                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^ meta.other-name.sql
--             ^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^ keyword.other.ddl.sql
--                            ^ meta.constraint-name.sql
--                              ^^^^^ keyword.other.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^^^^^ meta.column-name.sql
--                                           ^ keyword.operator.comparison.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.section.group.end.sql
--                                               ^ punctuation.terminator.statement.sql

-- ALTER DOMAIN <domain name> SET DEFAULT <default option>
ALTER DOMAIN d SET DEFAULT 0;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^ meta.statement.alter.sql - meta.domain
--    ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.domain.sql - meta.domain meta.domain
--                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^ meta.other-name.sql
--             ^^^ keyword.other.ddl.sql
--                 ^^^^^^^ keyword.other.ddl.sql
--                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.terminator.statement.sql

-- ALTER DOMAIN <domain name> DROP DEFAULT
ALTER DOMAIN d DROP DEFAULT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^ meta.statement.alter.sql - meta.domain
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.domain.sql
--                         ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^ meta.other-name.sql
--             ^^^^ keyword.other.ddl.sql
--                  ^^^^^^^ keyword.other.ddl.sql
--                         ^ punctuation.terminator.statement.sql

-- ALTER DOMAIN <domain name> DROP CONSTRAINT <constraint name>
ALTER DOMAIN d DROP CONSTRAINT c;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^ meta.statement.alter.sql - meta.domain
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.domain.sql
--                              ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^ meta.other-name.sql
--             ^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^ keyword.other.ddl.sql
--                             ^ meta.constraint-name.sql
--                              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER FUNCTION statements
-- ----------------------------------------------------------------------------

-- ALTER FUNCTION <routine name> <alter routine characteristics> RESTRICT
ALTER FUNCTION f LANGUAGE SQL RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.function
--^^^^ meta.statement.alter.sql - meta.function
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.sql
--                                    ^ - meta.statement - meta.function
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.procedure-name.sql
--               ^^^^^^^^ storage.modifier.sql
--                        ^^^ constant.other.language.sql
--                            ^^^^^^^^ keyword.other.sql
--                                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER INDEX statements
-- ----------------------------------------------------------------------------

-- ALTER INDEX <index name> RENAME TO <new name> (no ISO statement)
ALTER INDEX i RENAME TO j;
--    ^^^^^ - keyword.other.ddl - meta.index
--          ^ - meta.index - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER PROCEDURE statements
-- ----------------------------------------------------------------------------

-- ALTER SPECIFIC PROCEDURE <specific name> RESTRICT
ALTER SPECIFIC PROCEDURE p RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.function
--             ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.sql
--                                 ^ - meta.statement - meta.function
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^^^ keyword.other.ddl.sql
--                       ^ meta.procedure-name.sql
--                         ^^^^^^^^ keyword.other.sql
--                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- ALTER PROPERTY GRAPH <property graph name> ADD NODE TABLES ( <vertex table definition> )
ALTER PROPERTY GRAPH g ADD NODE TABLES (company);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                              ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^ keyword.other.ddl.sql
--                         ^^^^ keyword.other.ddl.sql
--                              ^^^^^^ keyword.other.ddl.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^^^^^^ meta.table-name.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- ALTER PROPERTY GRAPH <property graph name> DROP RELATIONSHIP TABLES ( <element table alias> )
--   <drop behavior>
ALTER PROPERTY GRAPH g DROP RELATIONSHIP TABLES (ownerof) CASCADE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^^ keyword.other.ddl.sql
--                          ^^^^^^^^^^^^ keyword.other.ddl.sql
--                                       ^^^^^^ keyword.other.ddl.sql
--                                              ^ punctuation.section.group.begin.sql
--                                               ^^^^^^^ meta.table-name.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                        ^^^^^^^ keyword.other.sql
--                                                               ^ punctuation.terminator.statement.sql

-- ALTER PROPERTY GRAPH <property graph name> ALTER VERTEX TABLE <element table alias>
--   ALTER LABEL <label name> ADD PROPERTIES ( <derived property> )
ALTER PROPERTY GRAPH g ALTER VERTEX TABLE person ALTER LABEL p ADD PROPERTIES (email);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                                                                   ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^^^ keyword.other.ddl.sql
--                           ^^^^^^ keyword.other.ddl.sql
--                                  ^^^^^ keyword.other.dml.sql
--                                        ^^^^^^ meta.table-name.sql
--                                               ^^^^^ keyword.other.ddl.sql
--                                                     ^^^^^ keyword.other.ddl.sql
--                                                           ^ entity.name.label.sql
--                                                             ^^^ keyword.other.ddl.sql
--                                                                 ^^^^^^^^^^ keyword.other.ddl.sql
--                                                                            ^ punctuation.section.group.begin.sql
--                                                                             ^^^^^ meta.column-name.sql
--                                                                                  ^ punctuation.section.group.end.sql
--                                                                                   ^ punctuation.terminator.statement.sql

-- ALTER PROPERTY GRAPH <property graph name> ADD VERTEX TABLES ( <vertex table definition> )
ALTER PROPERTY GRAPH g ADD VERTEX TABLES (person KEY (id));
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                                        ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^ keyword.other.ddl.sql
--                         ^^^^^^ keyword.other.ddl.sql
--                                ^^^^^^ keyword.other.ddl.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^^^^^^ meta.table-name.sql
--                                               ^^^ storage.modifier.sql
--                                                   ^ punctuation.section.group.begin.sql
--                                                    ^^ meta.column-name.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.section.group.end.sql
--                                                        ^ punctuation.terminator.statement.sql

-- ALTER PROPERTY GRAPH <property graph name> ADD EDGE TABLES ( <edge table definition> )
ALTER PROPERTY GRAPH g ADD EDGE TABLES (knows SOURCE person DESTINATION person);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                                                             ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^ keyword.other.ddl.sql
--                         ^^^^ keyword.other.ddl.sql
--                              ^^^^^^ keyword.other.ddl.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^^^^ meta.table-name.sql
--                                            ^^^^^^ keyword.other.ddl.sql
--                                                   ^^^^^^ meta.table-name.sql
--                                                          ^^^^^^^^^^^ keyword.other.ddl.sql
--                                                                      ^^^^^^ meta.table-name.sql
--                                                                            ^ punctuation.section.group.end.sql
--                                                                             ^ punctuation.terminator.statement.sql

-- ALTER PROPERTY GRAPH <property graph name> DROP VERTEX TABLES ( <element table alias> ) RESTRICT
ALTER PROPERTY GRAPH g DROP VERTEX TABLES (person) RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                                         ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^^ keyword.other.ddl.sql
--                          ^^^^^^ keyword.other.ddl.sql
--                                 ^^^^^^ keyword.other.ddl.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^^^^^^ meta.table-name.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^^^^^^^ keyword.other.sql
--                                                         ^ punctuation.terminator.statement.sql

-- ALTER PROPERTY GRAPH <property graph name> ALTER EDGE TABLE <element table alias>
--   ADD LABEL <label name> PROPERTIES ( <derived property> )
ALTER PROPERTY GRAPH g ALTER EDGE TABLE knows ADD LABEL k PROPERTIES (since);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                                                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^^^ keyword.other.ddl.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^^^ keyword.other.dml.sql
--                                      ^^^^^ meta.table-name.sql
--                                            ^^^ keyword.other.ddl.sql
--                                                ^^^^^ keyword.other.ddl.sql
--                                                      ^ entity.name.label.sql
--                                                        ^^^^^^^^^^ keyword.other.ddl.sql
--                                                                   ^ punctuation.section.group.begin.sql
--                                                                    ^^^^^ meta.column-name.sql
--                                                                         ^ punctuation.section.group.end.sql
--                                                                          ^ punctuation.terminator.statement.sql

-- ALTER PROPERTY GRAPH <property graph name> ALTER NODE TABLE <element table alias>
--   DROP LABEL <label name> CASCADE
ALTER PROPERTY GRAPH g ALTER NODE TABLE person DROP LABEL p CASCADE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                                                 ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^^^ keyword.other.ddl.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^^^ keyword.other.dml.sql
--                                      ^^^^^^ meta.table-name.sql
--                                             ^^^^ keyword.other.ddl.sql
--                                                  ^^^^^ keyword.other.ddl.sql
--                                                        ^ entity.name.label.sql
--                                                          ^^^^^^^ keyword.other.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- ALTER PROPERTY GRAPH <property graph name> ALTER RELATIONSHIP TABLE <element table alias>
--   ALTER LABEL <label name> DROP PROPERTIES ( <property name> ) RESTRICT
ALTER PROPERTY GRAPH g ALTER RELATIONSHIP TABLE knows ALTER LABEL k DROP PROPERTIES (since) RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.graph
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.graph.sql
--                                                                                                  ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^ keyword.other.ddl.sql
--                   ^ meta.other-name.sql
--                     ^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^^^^^^ keyword.other.ddl.sql
--                                        ^^^^^ keyword.other.dml.sql
--                                              ^^^^^ meta.table-name.sql
--                                                    ^^^^^ keyword.other.ddl.sql
--                                                          ^^^^^ keyword.other.ddl.sql
--                                                                ^ entity.name.label.sql
--                                                                  ^^^^ keyword.other.ddl.sql
--                                                                       ^^^^^^^^^^ keyword.other.ddl.sql
--                                                                                  ^ punctuation.section.group.begin.sql
--                                                                                   ^^^^^ meta.column-name.sql
--                                                                                        ^ punctuation.section.group.end.sql
--                                                                                          ^^^^^^^^ keyword.other.sql
--                                                                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER ROLE statements
-- ----------------------------------------------------------------------------

-- ALTER ROLE <role name> WITH LOGIN (no ISO statement)
ALTER ROLE r WITH LOGIN;
--    ^^^^ - keyword.other.ddl - meta.role
--         ^ - meta.role - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER SEQUENCE statements
-- ----------------------------------------------------------------------------

-- ALTER SEQUENCE <sequence generator name> RESTART WITH <sequence generator restart value>
ALTER SEQUENCE s RESTART WITH 10;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^ meta.statement.alter.sql - meta.sequence
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.sequence.sql
--                              ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^^^^ storage.modifier.sql
--                       ^^^^ keyword.other.sql
--                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql

-- ALTER SEQUENCE <sequence generator name> RESTART
ALTER SEQUENCE s RESTART;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^ meta.statement.alter.sql - meta.sequence
--    ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.sequence.sql
--                      ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^^^^ storage.modifier.sql
--                      ^ punctuation.terminator.statement.sql

-- ALTER SEQUENCE <sequence generator name> INCREMENT BY <sequence generator increment>
--   MAXVALUE <sequence generator max value> NO MINVALUE NO CYCLE
ALTER SEQUENCE s INCREMENT BY 2 MAXVALUE 100 NO MINVALUE NO CYCLE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^ meta.statement.alter.sql - meta.sequence
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.sequence.sql
--                                                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^^^^^^ storage.modifier.sql
--                         ^^ storage.modifier.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^^^^^^^^ storage.modifier.sql
--                                       ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^^ storage.modifier.sql
--                                              ^^^^^^^^ storage.modifier.sql
--                                                       ^^ storage.modifier.sql
--                                                          ^^^^^ storage.modifier.sql
--                                                               ^ punctuation.terminator.statement.sql

-- ALTER SEQUENCE <sequence generator name> MINVALUE <sequence generator min value>
--   NO MAXVALUE CYCLE
ALTER SEQUENCE s MINVALUE 0 NO MAXVALUE CYCLE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^ meta.statement.alter.sql - meta.sequence
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.sequence.sql
--                                           ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^^^^^ storage.modifier.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^^ storage.modifier.sql
--                             ^^^^^^^^ storage.modifier.sql
--                                      ^^^^^ storage.modifier.sql
--                                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLE <table name> ALTER COLUMN <column name> SET DEFAULT <default option>
ALTER TABLE t ALTER COLUMN a SET DEFAULT 0;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                        ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^^^^ keyword.other.ddl.sql
--                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> DROP DEFAULT
ALTER TABLE t ALTER COLUMN a DROP DEFAULT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                       ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^^^^^ keyword.other.ddl.sql
--                                       ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> SET DATA TYPE <data type>
ALTER TABLE t ALTER COLUMN a SET DATA TYPE bigint;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^ keyword.other.ddl.sql
--                                    ^^^^ keyword.other.ddl.sql
--                                         ^^^^^^ storage.type.sql
--                                               ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP CONSTRAINT <constraint name> CASCADE
ALTER TABLE t DROP CONSTRAINT c CASCADE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                     ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^ keyword.other.ddl.sql
--                            ^ meta.constraint-name.sql
--                              ^^^^^^^ keyword.other.sql
--                                     ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER CONSTRAINT <constraint name> <constraint enforcement>
ALTER TABLE t ALTER CONSTRAINT c NOT ENFORCED;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                           ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^ keyword.other.ddl.sql
--                             ^ meta.constraint-name.sql
--                               ^^^ keyword.operator.logical.sql
--                                   ^^^^^^^^ storage.modifier.sql
--                                           ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> UNIQUE NULLS NOT DISTINCT
--   ( <unique column list> )
ALTER TABLE t ADD CONSTRAINT c UNIQUE NULLS NOT DISTINCT (a);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^ meta.constraint-name.sql
--                             ^^^^^^ storage.modifier.sql
--                                    ^^^^^ storage.modifier.sql
--                                          ^^^ storage.modifier.sql
--                                              ^^^^^^^^ storage.modifier.sql
--                                                       ^ punctuation.section.group.begin.sql
--                                                        ^ meta.column-name.sql
--                                                         ^ punctuation.section.group.end.sql
--                                                          ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD COLUMN <column definition>
ALTER TABLE t ADD COLUMN c integer NOT NULL;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                         ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^ meta.column-name.sql variable.other.member.declaration.sql
--                         ^^^^^^^ storage.type.sql
--                                 ^^^ keyword.operator.logical.sql
--                                     ^^^^ constant.language.null.sql
--                                         ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD <column definition>
ALTER TABLE t ADD c integer DEFAULT 0;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                   ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^ meta.column-name.sql variable.other.member.declaration.sql
--                  ^^^^^^^ storage.type.sql
--                          ^^^^^^^ keyword.other.ddl.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER <column name> SET NOT NULL
ALTER TABLE t ALTER a SET NOT NULL;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^ meta.column-name.sql
--                    ^^^ keyword.other.ddl.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^ constant.language.null.sql
--                                ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> DROP NOT NULL
ALTER TABLE t ALTER COLUMN a DROP NOT NULL;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                        ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^^^^ constant.language.null.sql
--                                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> DROP IDENTITY
ALTER TABLE t ALTER COLUMN a DROP IDENTITY;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                        ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^^^^^^ keyword.other.ddl.sql
--                                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> DROP EXPRESSION
ALTER TABLE t ALTER COLUMN a DROP EXPRESSION;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^^^^^^^^ keyword.other.ddl.sql
--                                          ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP CONSTRAINT <constraint name> RESTRICT
ALTER TABLE t DROP CONSTRAINT c RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                      ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^ keyword.other.ddl.sql
--                            ^ meta.constraint-name.sql
--                              ^^^^^^^^ keyword.other.sql
--                                      ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER CONSTRAINT <constraint name> ENFORCED
ALTER TABLE t ALTER CONSTRAINT c ENFORCED;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                       ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^ keyword.other.ddl.sql
--                             ^ meta.constraint-name.sql
--                               ^^^^^^^^ storage.modifier.sql
--                                       ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> CHECK ( <search condition> )
ALTER TABLE t ADD CONSTRAINT c CHECK (a > 0);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^ meta.constraint-name.sql
--                             ^^^^^ keyword.other.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^ meta.column-name.sql
--                                      ^ keyword.operator.comparison.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.section.group.end.sql
--                                          ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> FOREIGN KEY
--   ( <referencing column list> ) REFERENCES <referenced table and columns>
ALTER TABLE t ADD CONSTRAINT c FOREIGN KEY (a) REFERENCES u (a);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                             ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^ meta.constraint-name.sql
--                             ^^^^^^^ storage.modifier.sql
--                                     ^^^ storage.modifier.sql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^ meta.column-name.sql
--                                           ^ punctuation.section.group.end.sql
--                                             ^^^^^^^^^^ storage.modifier.sql
--                                                        ^ meta.table-name.sql
--                                                          ^ punctuation.section.group.begin.sql
--                                                           ^ meta.column-name.sql
--                                                            ^ punctuation.section.group.end.sql
--                                                             ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> PRIMARY KEY ( <unique column list> )
ALTER TABLE t ADD CONSTRAINT c PRIMARY KEY (a);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                            ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^ meta.constraint-name.sql
--                             ^^^^^^^ storage.modifier.sql
--                                     ^^^ storage.modifier.sql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^ meta.column-name.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP COLUMN <column name> RESTRICT
ALTER TABLE t DROP COLUMN c RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                  ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^ keyword.other.ddl.sql
--                        ^ meta.column-name.sql
--                          ^^^^^^^^ keyword.other.sql
--                                  ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP <column name> CASCADE
ALTER TABLE t DROP c CASCADE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^ meta.column-name.sql
--                   ^^^^^^^ keyword.other.sql
--                          ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> DROP SCOPE CASCADE
ALTER TABLE t ALTER COLUMN a DROP SCOPE CASCADE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                             ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^^^ keyword.other.ddl.sql
--                                      ^^^^^^^ keyword.other.sql
--                                             ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> SET GENERATED ALWAYS
ALTER TABLE t ALTER COLUMN a SET GENERATED ALWAYS;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^^^^^^ storage.modifier.sql
--                                         ^^^^^^ storage.modifier.sql
--                                               ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> SET GENERATED BY DEFAULT
ALTER TABLE t ALTER COLUMN a SET GENERATED BY DEFAULT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                   ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^^^^^^ storage.modifier.sql
--                                         ^^ storage.modifier.sql
--                                            ^^^^^^^ storage.modifier.sql
--                                                   ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> SET INCREMENT BY <sequence generator increment>
ALTER TABLE t ALTER COLUMN a SET INCREMENT BY 2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                             ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^^^^^^ storage.modifier.sql
--                                         ^^ storage.modifier.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD <check constraint definition>
ALTER TABLE t ADD CHECK (a > 0);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                             ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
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

-- ALTER TABLE <table name> ADD <referential constraint definition>
ALTER TABLE t ADD FOREIGN KEY (a) REFERENCES u (a);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^ storage.modifier.sql
--                        ^^^ storage.modifier.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^^^^^^^^^ storage.modifier.sql
--                                           ^ meta.table-name.sql
--                                             ^ punctuation.section.group.begin.sql
--                                              ^ meta.column-name.sql
--                                               ^ punctuation.section.group.end.sql
--                                                ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD PRIMARY KEY ( <unique column list> )
ALTER TABLE t ADD PRIMARY KEY (a);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^ storage.modifier.sql
--                        ^^^ storage.modifier.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD PERIOD FOR SYSTEM_TIME ( <period begin column name> , <period end column name> )
ALTER TABLE t ADD PERIOD FOR SYSTEM_TIME (s, e);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                             ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^ storage.modifier.sql
--                       ^^^ storage.modifier.sql
--                           ^^^^^^^^^^^ entity.name.period.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^ meta.column-name.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^ meta.column-name.sql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP PERIOD FOR <application time period name> CASCADE
ALTER TABLE t DROP PERIOD FOR p CASCADE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                     ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^ storage.modifier.sql
--                        ^^^ storage.modifier.sql
--                            ^ meta.other-name.sql
--                              ^^^^^^^ keyword.other.sql
--                                     ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD SYSTEM VERSIONING
ALTER TABLE t ADD SYSTEM VERSIONING;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                 ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^ storage.modifier.sql
--                       ^^^^^^^^^^ storage.modifier.sql
--                                 ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP SYSTEM VERSIONING RESTRICT
ALTER TABLE t DROP SYSTEM VERSIONING RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                           ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^ storage.modifier.sql
--                        ^^^^^^^^^^ storage.modifier.sql
--                                   ^^^^^^^^ keyword.other.sql
--                                           ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> SET DATA TYPE <data type> (split over lines)
ALTER TABLE t ALTER COLUMN a SET DATA
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^ keyword.other.ddl.sql
    TYPE INTEGER;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--              ^ - meta.statement
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^^^ storage.type.sql
--              ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> SET GENERATED BY DEFAULT (split over lines)
ALTER TABLE t ALTER COLUMN a SET GENERATED
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^^^^^^ storage.modifier.sql
    BY
-- <- meta.statement.alter.sql meta.table.sql
--^^^^ meta.statement.alter.sql meta.table.sql
--  ^^ storage.modifier.sql
    DEFAULT;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--         ^ - meta.statement
--  ^^^^^^^ storage.modifier.sql
--         ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP PERIOD FOR <application time period name> (split over lines)
ALTER TABLE t DROP PERIOD FOR
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^ storage.modifier.sql
--                        ^^^ storage.modifier.sql
    p CASCADE;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--           ^ - meta.statement
--  ^ meta.other-name.sql
--    ^^^^^^^ keyword.other.sql
--           ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name>
--   RESTART WITH <sequence generator restart value>
ALTER TABLE t ALTER COLUMN c RESTART WITH 10;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^^^^^ storage.modifier.sql
--                                   ^^^^ keyword.other.sql
--                                        ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> <add column scope clause>
--   <add column scope clause> ::= ADD SCOPE <table name>
ALTER TABLE t ALTER COLUMN c ADD SCOPE s.u ;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                         ^ - meta.statement
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^^ keyword.other.ddl.sql
--                                     ^ meta.table-name.sql
--                                       ^ meta.table-name.sql

-- ----------------------------------------------------------------------------
-- ALTER TRANSFORM statements
-- ----------------------------------------------------------------------------

-- ALTER TRANSFORM FOR <schema-resolved user-defined type name> <group name>
--   ( ADD ( <to sql> ) , DROP ( <transform kind> <drop behavior> ) )
ALTER TRANSFORM FOR t1 g (ADD (TO SQL WITH FUNCTION f2), DROP (FROM SQL CASCADE));
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.transform
--^^^ meta.statement.alter.sql - meta.transform
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.transform.sql - meta.clause
--                                    ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.transform.sql meta.clause.with.sql
--                                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.transform.sql - meta.clause
--                                                                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^ support.type.sql
--                     ^ meta.group-name.sql
--                       ^ meta.group.sql punctuation.section.group.begin.sql
--                        ^^^ meta.group.sql keyword.other.ddl.sql
--                            ^ meta.group.sql meta.group.sql punctuation.section.group.begin.sql
--                             ^^ meta.group.sql meta.group.sql keyword.other.ddl.sql
--                                ^^^ meta.group.sql meta.group.sql constant.other.language.sql
--                                    ^^^^ meta.group.sql meta.group.sql keyword.other.ddl.sql
--                                         ^^^^^^^^ meta.group.sql meta.group.sql keyword.other.ddl.sql
--                                                  ^^ meta.group.sql meta.group.sql meta.procedure-name.sql
--                                                    ^ meta.group.sql meta.group.sql punctuation.section.group.end.sql
--                                                     ^ meta.group.sql punctuation.separator.sequence.sql - meta.group meta.group
--                                                       ^^^^ meta.group.sql keyword.other.ddl.sql - meta.group meta.group
--                                                            ^ meta.group.sql meta.group.sql punctuation.section.group.begin.sql
--                                                             ^^^^ meta.group.sql meta.group.sql keyword.other.ddl.sql
--                                                                  ^^^ meta.group.sql meta.group.sql constant.other.language.sql
--                                                                      ^^^^^^^ meta.group.sql meta.group.sql keyword.other.sql
--                                                                             ^ meta.group.sql meta.group.sql punctuation.section.group.end.sql
--                                                                              ^ meta.group.sql punctuation.section.group.end.sql - meta.group meta.group
--                                                                               ^ punctuation.terminator.statement.sql

-- ALTER TRANSFORMS FOR <schema-resolved user-defined type name> <group name>
--   ( DROP ( <transform kind> , <transform kind> <drop behavior> ) )
ALTER TRANSFORMS FOR t1 g (DROP (TO SQL, FROM SQL RESTRICT));
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.transform
--^^^ meta.statement.alter.sql - meta.transform
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.transform.sql
--                                                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^ support.type.sql
--                      ^ meta.group-name.sql
--                        ^ meta.group.sql punctuation.section.group.begin.sql
--                         ^^^^ meta.group.sql keyword.other.ddl.sql
--                              ^ meta.group.sql meta.group.sql punctuation.section.group.begin.sql
--                               ^^ meta.group.sql meta.group.sql keyword.other.ddl.sql
--                                  ^^^ meta.group.sql meta.group.sql constant.other.language.sql
--                                     ^ meta.group.sql meta.group.sql punctuation.separator.sequence.sql
--                                       ^^^^ meta.group.sql meta.group.sql keyword.other.ddl.sql
--                                            ^^^ meta.group.sql meta.group.sql constant.other.language.sql
--                                                ^^^^^^^^ meta.group.sql meta.group.sql keyword.other.sql
--                                                        ^ meta.group.sql meta.group.sql punctuation.section.group.end.sql
--                                                         ^ meta.group.sql punctuation.section.group.end.sql - meta.group meta.group
--                                                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER TRANSLATION statements
-- ----------------------------------------------------------------------------

-- ALTER TRANSLATION <transliteration name> (no ISO statement)
ALTER TRANSLATION x;
--    ^^^^^^^^^^^ - keyword.other.ddl
--                ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER TRIGGER statements
-- ----------------------------------------------------------------------------

-- ALTER TRIGGER <trigger name> (no ISO statement)
ALTER TRIGGER x;
--    ^^^^^^^ - keyword.other.ddl
--            ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER TYPE statements
-- ----------------------------------------------------------------------------

-- ALTER TYPE <schema-resolved user-defined type name> ADD ATTRIBUTE <attribute definition>
ALTER TYPE addr ADD ATTRIBUTE city VARCHAR(20);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                                            ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^ meta.other-name.sql
--              ^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^ keyword.other.ddl.sql
--                            ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                 ^^^^^^^ storage.type.sql
--                                        ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                         ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- ALTER TYPE <schema-resolved user-defined type name> DROP ATTRIBUTE <attribute name> RESTRICT
ALTER TYPE addr DROP ATTRIBUTE city RESTRICT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.type
--^^^^ meta.statement.alter.sql - meta.type
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.type.sql
--                                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^ meta.other-name.sql
--              ^^^^ keyword.other.ddl.sql
--                   ^^^^^^^^^ keyword.other.ddl.sql
--                             ^^^^ meta.column-name.sql
--                                  ^^^^^^^^ keyword.other.sql
--                                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER VIEW statements
-- ----------------------------------------------------------------------------

-- ALTER VIEW <table name> (no ISO statement)
ALTER VIEW x;
--    ^^^^ - keyword.other.ddl
--         ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CALL statements
-- ----------------------------------------------------------------------------

-- CALL <routine name> ( <SQL argument> , ... )
CALL p(1, 'x');
-- <- meta.statement.call.sql keyword.other.verb.control.sql
--^^^^^^^^^^^^ meta.statement.call.sql
--            ^ - meta.statement
--^^ keyword.other.verb.control.sql
--   ^ support.function.sql
--    ^ punctuation.section.arguments.begin.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.separator.arguments.sql
--        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--         ^ meta.string.sql string.quoted.single.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--           ^ punctuation.section.arguments.end.sql
--            ^ punctuation.terminator.statement.sql

-- CALL <routine name> ( )
CALL p();
-- <- meta.statement.call.sql keyword.other.verb.control.sql
--^^^^^^ meta.statement.call.sql
--      ^ - meta.statement
--^^ keyword.other.verb.control.sql
--   ^ support.function.sql
--    ^ punctuation.section.arguments.begin.sql
--     ^ punctuation.section.arguments.end.sql
--      ^ punctuation.terminator.statement.sql

-- CALL <schema name> . <routine name> ( <SQL argument> )
CALL s.p(1);
-- <- meta.statement.call.sql keyword.other.verb.control.sql
--^^^^^^^^^ meta.statement.call.sql
--         ^ - meta.statement
--^^ keyword.other.verb.control.sql
--   ^ - meta.column-name - support
--    ^ punctuation.accessor.dot.sql
--     ^ support.function.sql
--      ^ punctuation.section.arguments.begin.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--        ^ punctuation.section.arguments.end.sql
--         ^ punctuation.terminator.statement.sql

-- CALL <routine name> ( <SQL argument> , ... )  (split over lines)
CALL p
-- <- meta.statement.call.sql keyword.other.verb.control.sql
--^^^^ meta.statement.call.sql
--^^ keyword.other.verb.control.sql
--   ^ support.function.sql
    (1, 2);
-- <- meta.statement.call.sql
--^^^^^^^^ meta.statement.call.sql
--        ^ - meta.statement
--  ^^^^^^ meta.function-call.sql meta.group.sql
--  ^ punctuation.section.arguments.begin.sql
--   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--    ^ punctuation.separator.arguments.sql
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.section.arguments.end.sql - invalid
--        ^ punctuation.terminator.statement.sql

-- CALL <routine name> <comment> ( <argument> )
CALL p /* c */ (1);
-- <- meta.statement.call.sql keyword.other.verb.control.sql
--^^^^^^^^^^^^^^^^ meta.statement.call.sql
--                ^ - meta.statement
--   ^ meta.function-call.sql support.function.sql
--     ^^ comment.block.sql punctuation.definition.comment.begin.sql - meta.function-call
--             ^ meta.function-call.sql meta.group.sql punctuation.section.arguments.begin.sql
--              ^ meta.function-call.sql meta.group.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ meta.function-call.sql meta.group.sql punctuation.section.arguments.end.sql

-- CALL <routine name> ( ) (unterminated) WITH <query name> AS ( <query expression> ) <query expression>
CALL p()
WITH x AS (SELECT 1) SELECT * FROM x;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.call
--^^ meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.call
--  ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.call
--                   ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause - meta.statement.call

-- ----------------------------------------------------------------------------
-- CLOSE statements
-- ----------------------------------------------------------------------------

-- CLOSE <cursor name>
CLOSE c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^ meta.statement.cursor.sql
--     ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^ meta.cursor-name.sql
--     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- COMMIT statements
-- ----------------------------------------------------------------------------

-- COMMIT AND NO CHAIN
COMMIT AND NO CHAIN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                 ^ - meta.statement
--^^^^ keyword.other.verb.tcl.sql
--     ^^^ keyword.other.luw.sql
--         ^^ keyword.other.luw.sql
--            ^^^^^ keyword.other.luw.sql
--                 ^ punctuation.terminator.statement.sql

-- COMMIT
COMMIT;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^ meta.statement.transaction.sql
--    ^ - meta.statement
--^^^^ keyword.other.verb.tcl.sql
--    ^ punctuation.terminator.statement.sql

-- COMMIT WORK AND CHAIN
COMMIT WORK AND CHAIN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                   ^ - meta.statement
--^^^^ keyword.other.verb.tcl.sql
--     ^^^^ keyword.other.luw.sql
--          ^^^ keyword.other.luw.sql
--              ^^^^^ keyword.other.luw.sql
--                   ^ punctuation.terminator.statement.sql

-- COMMIT WORK (split over lines)
COMMIT
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^ meta.statement.transaction.sql
--^^^^ keyword.other.verb.tcl.sql
WORK;
-- <- meta.statement.transaction.sql keyword.other.luw.sql
--^^ meta.statement.transaction.sql
--  ^ - meta.statement
--^^ keyword.other.luw.sql
--  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE ASSERTION statements
-- ----------------------------------------------------------------------------

-- CREATE ASSERTION <constraint name> CHECK ( <search condition> )
CREATE ASSERTION a CHECK (NOT EXISTS (SELECT * FROM t));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.assertion
--^^^^^ meta.statement.create.sql - meta.statement.select - meta.assertion
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.assertion.sql - meta.statement.select
--                                    ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.assertion.sql meta.group.sql meta.group.sql meta.statement.select.sql
--                                                   ^^ meta.statement.create.sql meta.assertion.sql - meta.statement.select
--                                                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.struct.other.sql
--                 ^^^^^ keyword.other.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^^^ keyword.operator.logical.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^^^ keyword.other.verb.dml.sql
--                                           ^ constant.other.wildcard.asterisk.sql
--                                             ^^^^ keyword.other.dml.sql
--                                                  ^ meta.table-name.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                     ^ punctuation.terminator.statement.sql

-- CREATE ASSERTION <constraint name> CHECK ( <search condition> ) INITIALLY DEFERRED
CREATE ASSERTION a CHECK (1 = 1) INITIALLY DEFERRED;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.assertion
--^^^^^ meta.statement.create.sql - meta.assertion
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.assertion.sql
--                                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.struct.other.sql
--                 ^^^^^ keyword.other.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ keyword.operator.comparison.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^^^^^^^^ storage.modifier.sql
--                                         ^^^^^^^^ storage.modifier.sql
--                                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE CAST statements
-- ----------------------------------------------------------------------------

-- CREATE CAST ( <source data type> AS <target data type> ) WITH FUNCTION <function name>
--   ( <data type> ) AS ASSIGNMENT
CREATE CAST (t1 AS t2) WITH FUNCTION f (t1) AS ASSIGNMENT;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.cast
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.cast
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql - meta.clause.with
--                     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.clause.with.sql
--                                         ^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql - meta.clause.with
--                                                       ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ punctuation.section.group.begin.sql
--           ^^ support.type.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^ support.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^ keyword.other.ddl.sql
--                          ^^^^^^^^ keyword.other.ddl.sql
--                                   ^ meta.procedure-name.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^ support.type.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^ keyword.operator.assignment.as.sql
--                                             ^^^^^^^^^^ storage.modifier.sql
--                                                       ^ punctuation.terminator.statement.sql

-- CREATE CAST ( <source data type> AS <target data type> ) WITHOUT FUNCTION
CREATE CAST (t1 AS t2) WITHOUT FUNCTION;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.cast
--^^^^^ meta.statement.create.sql - meta.clause.without - meta.cast
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql - meta.clause.without
--                     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.clause.without.sql
--                                     ^ - meta.statement - meta.clause.without
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ punctuation.section.group.begin.sql
--           ^^ support.type.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^ support.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                             ^^^^^^^^ keyword.other.ddl.sql
--                                     ^ punctuation.terminator.statement.sql

-- CREATE CAST ( <source data type> AS <target data type> ) WITH INOUT AS IMPLICIT
CREATE CAST (t3 AS t4) WITH INOUT AS IMPLICIT;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.cast
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.cast
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql - meta.clause.with
--                     ^^^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.clause.with.sql
--                               ^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql - meta.clause.with
--                                           ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ punctuation.section.group.begin.sql
--           ^^ support.type.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^ support.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^ keyword.other.ddl.sql
--                          ^^^^^ storage.modifier.sql
--                                ^^ keyword.operator.assignment.as.sql
--                                   ^^^^^^^^ storage.modifier.sql
--                                           ^ punctuation.terminator.statement.sql

-- CREATE CAST ( <source data type> AS <target data type> ) WITH FUNCTION <function name>
CREATE CAST (t1 AS t2) WITH FUNCTION f;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.cast
--^^^^^ meta.statement.create.sql - meta.cast
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql
--                     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.clause.with.sql
--                                    ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ punctuation.section.group.begin.sql
--           ^^ support.type.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^ support.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^ keyword.other.ddl.sql
--                          ^^^^^^^^ keyword.other.ddl.sql
--                                   ^ meta.procedure-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- CREATE CAST ( <source data type> AS <target data type> ) WITH SPECIFIC FUNCTION <specific name>
--   AS ASSIGNMENT
CREATE CAST (t1 AS t2) WITH SPECIFIC FUNCTION sf AS ASSIGNMENT;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.cast
--^^^^^ meta.statement.create.sql - meta.cast
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql meta.clause.with.sql
--                                               ^^^^^^^^^^^^^ meta.statement.create.sql meta.cast.sql
--                                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ punctuation.section.group.begin.sql
--           ^^ support.type.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^ support.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^ keyword.other.ddl.sql
--                          ^^^^^^^^ keyword.other.ddl.sql
--                                   ^^^^^^^^ keyword.other.ddl.sql
--                                            ^^ meta.procedure-name.sql
--                                               ^^ keyword.operator.assignment.as.sql
--                                                  ^^^^^^^^^^ storage.modifier.sql
--                                                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- CREATE CHARACTER SET <character set name> AS GET <character set specification>
CREATE CHARACTER SET cs AS GET latin1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.character-set
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.character-set
--               ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.character-set.sql
--                                   ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^ entity.name.struct.other.sql
--                      ^^ keyword.operator.assignment.as.sql
--                         ^^^ keyword.other.ddl.sql
--                             ^^^^^^ meta.other-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- CREATE CHARACTER SET <character set name> GET <character set specification>
--   COLLATE <collation name>
CREATE CHARACTER SET cs GET latin1 COLLATE c;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.character-set
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.character-set
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.character-set.sql
--                                          ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^ entity.name.struct.other.sql
--                      ^^^ keyword.other.ddl.sql
--                          ^^^^^^ meta.other-name.sql
--                                 ^^^^^^^ keyword.other.sql
--                                         ^ support.constant.sql
--                                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE COLLATION statements
-- ----------------------------------------------------------------------------

-- CREATE COLLATION <collation name> FOR <character set name> FROM <existing collation name>
--   NO PAD
CREATE COLLATION c FOR utf8 FROM unicode NO PAD;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.collation
--^^^^^ meta.statement.create.sql - meta.collation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.collation.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.struct.other.sql
--                 ^^^ keyword.other.ddl.sql
--                     ^^^^ meta.other-name.sql
--                          ^^^^ keyword.other.ddl.sql
--                               ^^^^^^^ meta.other-name.sql
--                                       ^^ storage.modifier.sql
--                                          ^^^ storage.modifier.sql
--                                             ^ punctuation.terminator.statement.sql

-- CREATE COLLATION <collation name> FOR <character set name> FROM <existing collation name>
--   PAD SPACE
CREATE COLLATION s.c FOR latin1 FROM c PAD SPACE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.collation
--^^^^^ meta.statement.create.sql - meta.collation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.collation.sql
--                                              ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.struct.other.sql
--                ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^ keyword.other.ddl.sql
--                       ^^^^^^ meta.other-name.sql
--                              ^^^^ keyword.other.ddl.sql
--                                   ^ meta.other-name.sql
--                                     ^^^ storage.modifier.sql
--                                         ^^^^^ storage.modifier.sql
--                                              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE COLUMN statements
-- ----------------------------------------------------------------------------

-- CREATE COLUMN <column name> (no statement: a clause of ALTER TABLE)
CREATE COLUMN x;
--     ^^^^^^ - keyword.other.ddl
--            ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE CONSTRAINT statements
-- ----------------------------------------------------------------------------

-- CREATE CONSTRAINT <constraint name> (no statement: a clause of ALTER TABLE)
CREATE CONSTRAINT x;
--     ^^^^^^^^^^ - keyword.other.ddl
--                ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE DOMAIN statements
-- ----------------------------------------------------------------------------

-- CREATE DOMAIN <domain name> AS <predefined type> CHECK ( <search condition> )
CREATE DOMAIN d AS integer CHECK (VALUE > 0);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^^ meta.statement.create.sql - meta.domain
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.domain.sql
--                                          ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.other.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^^ storage.type.sql
--                         ^^^^^ keyword.other.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^^^^^ meta.column-name.sql
--                                      ^ keyword.operator.comparison.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.section.group.end.sql
--                                          ^ punctuation.terminator.statement.sql

-- CREATE DOMAIN <domain name> <predefined type>
CREATE DOMAIN d integer;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^^ meta.statement.create.sql - meta.domain
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.domain.sql
--                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.other.sql
--              ^^^^^^^ storage.type.sql
--                     ^ punctuation.terminator.statement.sql

-- CREATE DOMAIN <domain name> AS <predefined type> DEFAULT <default option>
--   COLLATE <collation name>
CREATE DOMAIN d AS varchar(10) DEFAULT 'x' COLLATE c1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^^ meta.statement.create.sql - meta.domain
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.domain.sql
--                                                   ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.other.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^^ storage.type.sql
--                        ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                         ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                             ^^^^^^^ keyword.other.ddl.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^^^^^ keyword.other.sql
--                                                 ^^ support.constant.sql
--                                                   ^ punctuation.terminator.statement.sql

-- CREATE DOMAIN <domain name> AS <predefined type> CONSTRAINT <constraint name> <check constraint definition>
CREATE DOMAIN d AS VARCHAR(10) CONSTRAINT c CHECK (VALUE <> '');
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^^ meta.statement.create.sql - meta.domain
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.domain.sql
--                                                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.other.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^^ storage.type.sql
--                        ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                         ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                             ^^^^^^^^^^ storage.modifier.sql
--                                        ^ meta.constraint-name.sql
--                                          ^^^^^ keyword.other.sql
--                                                ^ punctuation.section.group.begin.sql
--                                                 ^^^^^ meta.column-name.sql
--                                                       ^^ keyword.operator.comparison.sql
--                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                            ^ punctuation.section.group.end.sql
--                                                             ^ punctuation.terminator.statement.sql

-- CREATE DOMAIN <domain name> <predefined type> <default clause> <check constraint definition>
CREATE DOMAIN d INTEGER DEFAULT 0 CHECK (VALUE > 0);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.domain
--^^^^^ meta.statement.create.sql - meta.domain
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.domain.sql
--                                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.other.sql
--              ^^^^^^^ storage.type.sql
--                      ^^^^^^^ keyword.other.ddl.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^^^ keyword.other.sql
--                                      ^ punctuation.section.group.begin.sql
--                                       ^^^^^ meta.column-name.sql
--                                             ^ keyword.operator.comparison.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE FUNCTION statements
-- ----------------------------------------------------------------------------

-- CREATE FUNCTION <schema qualified routine name> ( <SQL parameter declaration> )
--   RETURNS <returns data type> RETURN <return value>
CREATE FUNCTION f (x integer) RETURNS integer RETURN x + 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                        ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql
--                   ^^^^^^^ storage.type.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^^^^^^^ storage.type.sql
--                                            ^^^^^^ keyword.control.flow.return.sql
--                                                   ^ meta.column-name.sql
--                                                     ^ keyword.operator.arithmetic.sql
--                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                        ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <schema name> . <qualified identifier> ( <SQL parameter declaration> )
--   RETURNS <returns data type> LANGUAGE SQL RETURN <return value>
CREATE FUNCTION s.f (x INTEGER) RETURNS INTEGER LANGUAGE SQL RETURN x + 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--              ^^^ meta.statement.create.sql meta.function.identifier.sql
--                 ^ meta.statement.create.sql meta.function.sql
--                  ^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                                           ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--               ^ entity.name.function.sql punctuation.accessor.dot.sql
--                ^ entity.name.function.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^ variable.parameter.sql
--                     ^^^^^^^ storage.type.sql
--                            ^ punctuation.section.group.end.sql
--                              ^^^^^^^ keyword.other.ddl.sql
--                                      ^^^^^^^ storage.type.sql
--                                              ^^^^^^^^ storage.modifier.sql
--                                                       ^^^ constant.other.language.sql
--                                                           ^^^^^^ keyword.control.flow.return.sql
--                                                                  ^ meta.column-name.sql
--                                                                    ^ keyword.operator.arithmetic.sql
--                                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                       ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <schema qualified routine name> ( <SQL parameter declaration> )
--   RETURNS <returns data type> BEGIN ATOMIC <SQL procedure statement> ; END
CREATE FUNCTION f (a INTEGER) RETURNS INTEGER BEGIN ATOMIC RETURN a; END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--              ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--               ^ meta.statement.create.sql meta.function.sql - meta.block
--                ^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                           ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                                      ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql
--                   ^^^^^^^ storage.type.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^^^^^^^ storage.type.sql
--                                            ^^^^^ keyword.control.flow.begin.sql
--                                                  ^^^^^^ keyword.control.flow.begin.sql
--                                                         ^^^^^^ keyword.control.flow.return.sql
--                                                                ^ meta.column-name.sql
--                                                                 ^ punctuation.terminator.statement.sql
--                                                                   ^^^ keyword.control.flow.end.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <schema qualified routine name> ( ) RETURNS <returns type> SPECIFIC <specific name> DETERMINISTIC CONTAINS SQL <SQL routine body>
CREATE FUNCTION f () RETURNS INTEGER SPECIFIC f1 DETERMINISTIC CONTAINS SQL RETURN 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.function.parameters
--                                                                          ^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--                                                                                  ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^ storage.type.sql
--                                   ^^^^^^^^ keyword.other.ddl.sql
--                                            ^^ meta.procedure-name.sql
--                                               ^^^^^^^^^^^^^ storage.modifier.sql
--                                                             ^^^^^^^^ storage.modifier.sql
--                                                                      ^^^ storage.modifier.sql
--                                                                          ^^^^^^ keyword.control.flow.return.sql
--                                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                  ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <schema qualified routine name> ( ) RETURNS <returns type> NOT DETERMINISTIC READS SQL DATA PARAMETER STYLE SQL <SQL routine body>
CREATE FUNCTION f () RETURNS INTEGER NOT DETERMINISTIC READS SQL DATA PARAMETER STYLE SQL RETURN 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.function.parameters
--                                                                                        ^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--                                                                                                ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^ storage.type.sql
--                                   ^^^ keyword.operator.logical.sql
--                                       ^^^^^^^^^^^^^ storage.modifier.sql
--                                                     ^^^^^ storage.modifier.sql
--                                                           ^^^ storage.modifier.sql
--                                                               ^^^^ storage.modifier.sql
--                                                                    ^^^^^^^^^ storage.modifier.sql
--                                                                              ^^^^^ storage.modifier.sql
--                                                                                    ^^^ storage.modifier.sql
--                                                                                        ^^^^^^ keyword.control.flow.return.sql
--                                                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <schema qualified routine name> ( ) RETURNS <returns type> RETURNS NULL ON NULL INPUT <SQL routine body>
CREATE FUNCTION f () RETURNS INTEGER RETURNS NULL ON NULL INPUT RETURN 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.function.parameters
--                                                              ^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--                                                                      ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^ storage.type.sql
--                                   ^^^^^^^ keyword.other.ddl.sql
--                                           ^^^^ constant.language.null.sql
--                                                ^^ keyword.other.sql
--                                                   ^^^^ constant.language.null.sql
--                                                        ^^^^^ storage.modifier.sql
--                                                              ^^^^^^ keyword.control.flow.return.sql
--                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <schema qualified routine name> ( ) RETURNS <returns type> CALLED ON NULL INPUT <SQL routine body>
CREATE FUNCTION f () RETURNS INTEGER CALLED ON NULL INPUT RETURN 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.function.parameters
--                                                        ^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--                                                                ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^ storage.type.sql
--                                   ^^^^^^ storage.modifier.sql
--                                          ^^ keyword.other.sql
--                                             ^^^^ constant.language.null.sql
--                                                  ^^^^^ storage.modifier.sql
--                                                        ^^^^^^ keyword.control.flow.return.sql
--                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION ... READS SQL DATA CALLED ON NULL INPUT (split over lines)
CREATE FUNCTION f () RETURNS INTEGER READS
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^^^ storage.type.sql
--                                   ^^^^^ storage.modifier.sql
    SQL
-- <- meta.statement.create.sql meta.function.sql
--^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^ storage.modifier.sql
    DATA CALLED ON
-- <- meta.statement.create.sql meta.function.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^ storage.modifier.sql
--       ^^^^^^ storage.modifier.sql
--              ^^ keyword.other.sql
    NULL INPUT RETURN 1;
-- <- meta.statement.create.sql meta.function.sql - meta.function.body
--^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body
--             ^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--                     ^ - meta.statement - meta.function.body
--  ^^^^ constant.language.null.sql
--       ^^^^^ storage.modifier.sql
--             ^^^^^^ keyword.control.flow.return.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <schema qualified routine name> ( <SQL parameter declaration> )
--   RETURNS <returns data type> BEGIN ATOMIC CASE <case operand>
--   WHEN <when operand list> THEN <SQL statement list> ELSE <SQL statement list> END CASE ; END
CREATE FUNCTION f (x INTEGER) RETURNS INTEGER BEGIN ATOMIC
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--               ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters
--                ^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                           ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                                            ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql
--                   ^^^^^^^ storage.type.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^^^^^^^ storage.type.sql
--                                            ^^^^^ keyword.control.flow.begin.sql
--                                                  ^^^^^^ keyword.control.flow.begin.sql
    CASE x
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^ keyword.control.conditional.case.sql
--       ^ meta.column-name.sql
        WHEN 1 THEN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^ keyword.control.conditional.when.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^^^^ keyword.control.conditional.then.sql
            IF x > 0 THEN RETURN 1; END IF;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--          ^^ keyword.control.conditional.if.sql
--             ^ meta.column-name.sql
--               ^ keyword.operator.comparison.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^^^^ keyword.control.conditional.then.sql
--                        ^^^^^^ keyword.control.flow.return.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.terminator.statement.sql
--                                  ^^^ keyword.control.conditional.endif.sql
--                                      ^^ keyword.control.conditional.endif.sql
--                                        ^ punctuation.terminator.statement.sql
        ELSE
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^ keyword.control.conditional.else.sql
            RETURN 0;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--          ^^^^^^ keyword.control.flow.return.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.terminator.statement.sql
    END CASE;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^ keyword.control.conditional.end.sql
--      ^^^^ keyword.control.conditional.end.sql
--          ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <function name> ( ) RETURNS <data type> RETURN ( <query expression> )
CREATE FUNCTION f() RETURNS INT RETURN (SELECT a FROM t);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql - meta.function.parameters
--               ^^ meta.statement.create.sql meta.function.parameters.sql - meta.function.identifier
--                 ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.function.parameters
--                              ^^^^^^^^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--                                      ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                                     ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--                                                      ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--               ^ punctuation.section.group.begin.sql
--                ^ punctuation.section.group.end.sql
--                  ^^^^^^^ keyword.other.ddl.sql
--                          ^^^ storage.type.sql
--                              ^^^^^^ keyword.control.flow.return.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^^^^^ keyword.other.verb.dml.sql
--                                             ^ meta.column-name.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^ meta.table-name.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                      ^ punctuation.terminator.statement.sql

-- CREATE FUNCTION <routine name> ( <SQL parameter declaration> [ , ... ] ) RETURNS <returns type>
--     <routine characteristics> <SQL routine body>
--   <SQL parameter declaration> ::= <SQL parameter name> <data type> [ AS LOCATOR ] [ RESULT ] [ DEFAULT <value> ]
--   <returns type> ::= <data type> [ AS LOCATOR ] [ CAST FROM <data type> [ AS LOCATOR ] ]
CREATE FUNCTION f ( a INT AS LOCATOR , b INT RESULT , c INT DEFAULT 1 ) RETURNS INT CAST FROM VARCHAR(10) AS LOCATOR LANGUAGE SQL SQL SECURITY INVOKER RETURN 1 ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                                                                                                                                                              ^ - meta.statement
--                  ^ variable.parameter.sql
--                    ^^^ storage.type.sql
--                        ^^ keyword.operator.assignment.as.sql
--                           ^^^^^^^ storage.modifier.sql
--                                     ^ variable.parameter.sql
--                                           ^^^^^^ storage.modifier.sql
--                                                    ^ variable.parameter.sql
--                                                          ^^^^^^^ keyword.other.ddl.sql
--                                                                      ^^^^^^^ keyword.other.ddl.sql
--                                                                              ^^^ storage.type.sql
--                                                                                  ^^^^ keyword.other.ddl.sql
--                                                                                       ^^^^ keyword.other.ddl.sql
--                                                                                            ^^^^^^^ storage.type.sql
--                                                                                                        ^^ keyword.operator.assignment.as.sql - meta.function.body
--                                                                                                           ^^^^^^^ storage.modifier.sql
--                                                                                                                   ^^^^^^^^ storage.modifier.sql
--                                                                                                                            ^^^ constant.other.language.sql
--                                                                                                                                ^^^ storage.modifier.sql
--                                                                                                                                    ^^^^^^^^ storage.modifier.sql
--                                                                                                                                             ^^^^^^^ storage.modifier.sql
--                                                                                                                                                     ^^^^^^ meta.function.body.sql keyword.control.flow.return.sql

-- CREATE FUNCTION <routine name> ( ) RETURNS <data type> AS LOCATOR <SQL routine body>
CREATE FUNCTION f ( ) RETURNS BLOB AS LOCATOR RETURN NULL ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                                                        ^ - meta.statement
--                    ^^^^^^^ keyword.other.ddl.sql
--                            ^^^^ storage.type.sql
--                                 ^^ keyword.operator.assignment.as.sql - meta.function.body
--                                    ^^^^^^^ storage.modifier.sql
--                                            ^^^^^^ meta.function.body.sql keyword.control.flow.return.sql

-- CREATE FUNCTION <routine name> ( ) RETURNS <data type> LANGUAGE JAVA PARAMETER STYLE JAVA EXTERNAL
--     TRANSFORM GROUP <group name>
CREATE FUNCTION f ( ) RETURNS INT LANGUAGE JAVA PARAMETER STYLE JAVA EXTERNAL TRANSFORM GROUP g ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                                                                                              ^ - meta.statement
--                                              ^^^^^^^^^ storage.modifier.sql
--                                                        ^^^^^ storage.modifier.sql
--                                                              ^^^^ storage.modifier.sql
--                                                                   ^^^^^^^^ storage.modifier.sql
--                                                                            ^^^^^^^^^ storage.modifier.sql
--                                                                                      ^^^^^ storage.modifier.sql
--                                                                                            ^ meta.group-name.sql

-- CREATE FUNCTION <routine name> ( ) RETURNS TABLE ( <column definition> ) RETURN <table value constructor by query>
--   <table value constructor by query> ::= TABLE <table subquery>
CREATE FUNCTION f ( ) RETURNS TABLE ( a INT ) RETURN TABLE ( SELECT 1 ) ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                                                           ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.group.sql meta.statement.select.sql
--                                                                      ^ - meta.statement
--                                            ^^^^^^ keyword.control.flow.return.sql
--                                                   ^^^^^ keyword.declaration.sql
--                                                         ^ meta.group.sql punctuation.section.group.begin.sql
--                                                           ^^^^^^ keyword.other.verb.dml.sql
--                                                                    ^ meta.group.sql punctuation.section.group.end.sql

-- CREATE FUNCTION <routine name> ( ) RETURNS TABLE ( <column name> <data type> [ , ... ] ) <routine body>
CREATE FUNCTION f ( ) RETURNS TABLE ( a INT , b VARCHAR(10) ) RETURN NULL ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body
--                                                                        ^ - meta.statement
--                    ^^^^^^^ keyword.other.ddl.sql
--                            ^^^^^ storage.type.sql
--                                  ^ meta.group.sql punctuation.section.group.begin.sql
--                                    ^ meta.group.sql meta.column-name.sql variable.other.member.declaration.sql
--                                      ^^^ meta.group.sql storage.type.sql
--                                          ^ meta.group.sql punctuation.separator.sequence.sql
--                                            ^ meta.group.sql meta.column-name.sql variable.other.member.declaration.sql
--                                              ^^^^^^^ meta.group.sql storage.type.sql
--                                                          ^ meta.group.sql punctuation.section.group.end.sql
--                                                            ^^^^^^ meta.function.body.sql keyword.control.flow.return.sql

-- CREATE FUNCTION <routine name> ( ) RETURNS <data type> NO SQL OLD SAVEPOINT LEVEL <SQL routine body>
CREATE FUNCTION f ( ) RETURNS INT NO SQL OLD SAVEPOINT LEVEL RETURN 1 ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                                                                    ^ - meta.statement
--                                ^^ storage.modifier.sql
--                                   ^^^ storage.modifier.sql
--                                       ^^^ storage.modifier.sql
--                                           ^^^^^^^^^ storage.modifier.sql
--                                                     ^^^^^ storage.modifier.sql
--                                                           ^^^^^^ meta.function.body.sql keyword.control.flow.return.sql

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

-- CREATE UNIQUE INDEX <index name> ON <table name> ( <column name> )
CREATE UNIQUE INDEX idx ON tmp (id);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--            ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^ entity.name.struct.index.sql
--                      ^^ keyword.other.sql
--                         ^^^ meta.table-name.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^ meta.column-name.sql
--                                ^ punctuation.section.group.end.sql
--                                 ^ punctuation.terminator.statement.sql

-- CREATE FULLTEXT INDEX <index name> ON <table name> ( <column name> )  (not ISO)
CREATE FULLTEXT INDEX idx ON tmp (id);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^ meta.statement.create.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ meta.column-name.sql - keyword.other.ddl
--              ^^^^^ meta.column-name.sql
--                    ^^^ meta.column-name.sql
--                         ^ meta.column-name.sql
--                           ^^^ support.function.sql
--                               ^ punctuation.section.arguments.begin.sql
--                                ^^ meta.column-name.sql
--                                  ^ punctuation.section.arguments.end.sql
--                                   ^ punctuation.terminator.statement.sql

-- CREATE UNIQUE INDEX <index name> ON <table name> ( <column name> [ , ... ] )
CREATE UNIQUE INDEX i ON t (a, b);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--            ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^ entity.name.struct.index.sql
--                    ^^ keyword.other.sql
--                       ^ meta.table-name.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <table name> ( <column name> )
CREATE INDEX i ON t (a);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.index.sql keyword.other.ddl.sql
--           ^ meta.index.sql entity.name.struct.index.sql
--             ^^ meta.index.sql keyword.other.sql
--                ^ meta.index.sql meta.table-name.sql
--                  ^ meta.index.sql punctuation.section.group.begin.sql
--                   ^ meta.index.sql meta.column-name.sql
--                    ^ meta.index.sql punctuation.section.group.end.sql
--                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE PROCEDURE statements
-- ----------------------------------------------------------------------------

-- CREATE PROCEDURE <schema qualified routine name> ( ) BEGIN ATOMIC <SQL statement list> END
CREATE PROCEDURE p ()
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN ATOMIC
--^^^^^^^^^^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.begin.sql
--^^^^^^^^^^ meta.statement.create.sql
--^^^ keyword.control.flow.begin.sql
--    ^^^^^^ keyword.control.flow.begin.sql
-- DELETE FROM <target table>
    DELETE FROM t;
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql - meta.statement.delete
--  ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.delete.sql
--               ^ meta.statement.create.sql - meta.statement.delete
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
--               ^ punctuation.terminator.statement.sql
-- INSERT INTO <insertion target> VALUES ( <row value expression> )
    INSERT INTO t VALUES (1);
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql - meta.statement.insert
--  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.insert.sql
--                          ^ meta.statement.create.sql - meta.statement.insert
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
--                ^^^^^^ keyword.other.dml.II.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.section.group.end.sql
--                          ^ punctuation.terminator.statement.sql
END;
--^ meta.block.sql
-- ^ - meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql
-- ^ - meta.statement
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( IN <SQL parameter name> <data type> )
--   BEGIN ATOMIC <local declaration list> <local handler declaration list> <SQL statement list> END
CREATE PROCEDURE p (IN n INTEGER)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^ storage.modifier.sql
--                     ^ variable.parameter.sql
--                       ^^^^^^^ storage.type.sql
--                              ^ punctuation.section.group.end.sql
BEGIN ATOMIC
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.begin.sql
--^^^^^^^^^^ meta.statement.create.sql meta.block.sql
--^^^ keyword.control.flow.begin.sql
--    ^^^^^^ keyword.control.flow.begin.sql
-- DECLARE <SQL variable name> <data type> DEFAULT <default option>
    DECLARE i INTEGER DEFAULT 0;
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql - meta.statement.declare
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.declare.sql
--                             ^ meta.statement.create.sql - meta.statement.declare
--  ^^^^^^^ keyword.declaration.sql
--          ^ variable.other.sql
--            ^^^^^^^ storage.type.sql
--                    ^^^^^^^ keyword.other.ddl.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.terminator.statement.sql
-- DECLARE EXIT HANDLER FOR SQLEXCEPTION <handler action>
    DECLARE EXIT HANDLER FOR SQLEXCEPTION RESIGNAL;
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql - meta.statement.declare
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.declare.sql
--                                                ^ meta.statement.create.sql - meta.statement.declare
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ storage.modifier.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^^^^^ constant.language.condition.sql
--                                        ^^^^^^^^ keyword.control.flow.signal.sql
--                                                ^ punctuation.terminator.statement.sql
-- <beginning label> : WHILE <search condition> DO <SQL statement list> END WHILE <ending label>
    lbl: WHILE i < n DO
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^ entity.name.label.sql
--     ^ punctuation.separator.label.sql
--       ^^^^^ keyword.control.loop.sql
--             ^ meta.column-name.sql
--               ^ keyword.operator.comparison.sql
--                 ^ meta.column-name.sql
--                   ^^ keyword.control.loop.sql
-- SET <assignment target> = <assignment source>
        SET i = i + 1;
-- <- meta.statement.create.sql
--^^^^^^ meta.statement.create.sql - meta.statement.set
--      ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                   ^ meta.statement.create.sql - meta.statement.set
--      ^^^ keyword.other.verb.session.sql
--          ^ variable.other.sql
--            ^ keyword.operator.assignment.sql
--              ^ meta.column-name.sql
--                ^ keyword.operator.arithmetic.sql
--                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^ punctuation.terminator.statement.sql
-- IF <search condition> THEN ITERATE <statement label> ;
--   ELSEIF <search condition> THEN LEAVE <statement label> ;
--   ELSE SIGNAL SQLSTATE <character string literal> SET MESSAGE_TEXT = <simple value> ; END IF
        IF i = 5 THEN ITERATE lbl; ELSEIF i > 8 THEN LEAVE lbl; ELSE SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'x'; END IF;
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--      ^^ keyword.control.conditional.if.sql
--         ^ meta.column-name.sql
--           ^ keyword.operator.comparison.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^^^^ keyword.control.conditional.then.sql
--                    ^^^^^^^ keyword.control.flow.sql
--                            ^^^ meta.label-name.sql
--                               ^ punctuation.terminator.statement.sql
--                                 ^^^^^^ keyword.control.conditional.elseif.sql
--                                        ^ meta.column-name.sql
--                                          ^ keyword.operator.comparison.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^^^^ keyword.control.conditional.then.sql
--                                                   ^^^^^ keyword.control.flow.sql
--                                                         ^^^ meta.label-name.sql
--                                                            ^ punctuation.terminator.statement.sql
--                                                              ^^^^ keyword.control.conditional.else.sql
--                                                                   ^^^^^^ keyword.control.flow.signal.sql
--                                                                          ^^^^^^^^ keyword.other.sql
--                                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                    ^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                           ^^^ keyword.other.dml.sql
--                                                                                               ^^^^^^^^^^^^ variable.language.diagnostics.sql
--                                                                                                            ^ keyword.operator.assignment.sql
--                                                                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                               ^ meta.string.sql string.quoted.single.sql
--                                                                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                 ^ punctuation.terminator.statement.sql
--                                                                                                                   ^^^^^^ keyword.control.conditional.endif.sql
--                                                                                                                         ^ punctuation.terminator.statement.sql
-- ELSIF <search condition> THEN (PL/pgSQL, no SQL/PSM keyword)
        ELSIF i > 8 THEN LEAVE lbl;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^^ meta.column-name.sql - keyword.control
--            ^ meta.column-name.sql
--              ^ keyword.operator.comparison.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^^^^ keyword.control.conditional.then.sql
--                       ^^^^^ keyword.control.flow.sql
--                             ^^^ meta.label-name.sql
--                                ^ punctuation.terminator.statement.sql
    END WHILE lbl;
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ keyword.control.loop.end.sql
--            ^^^ meta.label-name.sql
--               ^ punctuation.terminator.statement.sql
-- REPEAT <SQL statement list> UNTIL <search condition> END REPEAT
    REPEAT SET i = i - 1; UNTIL i = 0 END REPEAT;
-- <- meta.statement.create.sql
--^^^^^^^^^ meta.statement.create.sql - meta.statement.set
--         ^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.set
--  ^^^^^^ keyword.control.loop.sql
--         ^^^ keyword.other.verb.session.sql
--             ^ variable.other.sql
--               ^ keyword.operator.assignment.sql
--                 ^ meta.column-name.sql
--                   ^ keyword.operator.arithmetic.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ punctuation.terminator.statement.sql
--                        ^^^^^ keyword.control.loop.sql
--                              ^ meta.column-name.sql
--                                ^ keyword.operator.comparison.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^^^^^^^^^^ keyword.control.loop.end.sql
--                                              ^ punctuation.terminator.statement.sql
-- FOR <for loop variable name> AS <cursor specification> DO <SQL statement list> END FOR
    FOR r AS SELECT a FROM t DO INSERT INTO u VALUES (r.a); END FOR;
-- <- meta.statement.create.sql
--^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--           ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                           ^^^ meta.statement.create.sql - meta.statement.select - meta.statement.insert
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.insert.sql
--                                                        ^^^^^^^^^^ meta.statement.create.sql - meta.statement.insert
--  ^^^ keyword.control.loop.sql
--      ^ variable.other.sql
--        ^^ keyword.operator.assignment.as.sql
--           ^^^^^^ keyword.other.verb.dml.sql
--                  ^ meta.column-name.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^ meta.table-name.sql
--                           ^^ keyword.control.loop.sql
--                              ^^^^^^ keyword.other.verb.dml.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^ meta.table-name.sql
--                                            ^^^^^^ keyword.other.dml.II.sql
--                                                   ^ punctuation.section.group.begin.sql
--                                                    ^ meta.column-name.sql
--                                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                      ^ meta.column-name.sql
--                                                       ^ punctuation.section.group.end.sql
--                                                        ^ punctuation.terminator.statement.sql
--                                                          ^^^^^^^ keyword.control.loop.end.sql
--                                                                 ^ punctuation.terminator.statement.sql
-- CASE <case operand> WHEN <when operand list> THEN <SQL statement list>
--   ELSE <SQL statement list> END CASE
    CASE i WHEN 0 THEN SET i = 1; ELSE SET i = 2; END CASE;
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.set
--                     ^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                              ^^^^^^^ meta.statement.create.sql - meta.statement.set
--                                     ^^^^^^^^^ meta.statement.create.sql meta.statement.set.sql
--                                              ^^^^^^^^^^^ meta.statement.create.sql - meta.statement.set
--  ^^^^ keyword.control.conditional.case.sql
--       ^ meta.column-name.sql
--         ^^^^ keyword.control.conditional.when.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^^^^ keyword.control.conditional.then.sql
--                     ^^^ keyword.other.verb.session.sql
--                         ^ variable.other.sql
--                           ^ keyword.operator.assignment.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql
--                                ^^^^ keyword.control.conditional.else.sql
--                                     ^^^ keyword.other.verb.session.sql
--                                         ^ variable.other.sql
--                                           ^ keyword.operator.assignment.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.terminator.statement.sql
--                                                ^^^^^^^^ keyword.control.conditional.end.sql
--                                                        ^ punctuation.terminator.statement.sql
-- LOOP <SQL statement list> END LOOP
    LOOP LEAVE lbl; END LOOP;
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^ keyword.control.loop.sql
--       ^^^^^ keyword.control.flow.sql
--             ^^^ meta.label-name.sql
--                ^ punctuation.terminator.statement.sql
--                  ^^^^^^^^ keyword.control.loop.end.sql
--                          ^ punctuation.terminator.statement.sql
END;
--^ meta.block.sql
-- ^ - meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql
-- ^ - meta.statement
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <routine name> ( ) BEGIN SIGNAL SQLSTATE <sqlstate value>
--   SET <condition information item name> = <simple value> [ , ... ] ; END
CREATE PROCEDURE p ()
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql
--^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^ keyword.control.flow.begin.sql
  SIGNAL SQLSTATE '45000'
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^ keyword.control.flow.signal.sql
--       ^^^^^^^^ keyword.other.sql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^^^^^ meta.string.sql string.quoted.single.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    SET MESSAGE_TEXT = 'x',
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^ keyword.other.dml.sql
--      ^^^^^^^^^^^^ variable.language.diagnostics.sql
--                   ^ keyword.operator.assignment.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.separator.sequence.sql
        CLASS_ORIGIN = v;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--      ^^^^^^^^^^^^ variable.language.diagnostics.sql
--                   ^ keyword.operator.assignment.sql
--                     ^ meta.column-name.sql
--                      ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( IN <SQL parameter name> <data type> )
--   BEGIN ATOMIC <SQL statement> ; END
CREATE PROCEDURE p (IN a INTEGER) BEGIN ATOMIC DELETE FROM t WHERE c = a; END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                               ^ meta.statement.create.sql meta.function.sql - meta.block
--                                ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                             ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.delete.sql
--                                                                      ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^ storage.modifier.sql
--                     ^ variable.parameter.sql
--                       ^^^^^^^ storage.type.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^^^^ keyword.control.flow.begin.sql
--                                      ^^^^^^ keyword.control.flow.begin.sql
--                                             ^^^^^^ keyword.other.verb.dml.sql
--                                                    ^^^^ keyword.other.dml.sql
--                                                         ^ meta.table-name.sql
--                                                           ^^^^^ keyword.other.dml.sql
--                                                                 ^ meta.column-name.sql
--                                                                   ^ keyword.operator.comparison.sql
--                                                                     ^ meta.column-name.sql
--                                                                      ^ punctuation.terminator.statement.sql
--                                                                        ^^^ keyword.control.flow.end.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( OUT <SQL parameter name> <data type> ,
--   INOUT <SQL parameter name> <data type> ) BEGIN ATOMIC <SQL procedure statement> ; END
CREATE PROCEDURE p (OUT a INTEGER, INOUT b INTEGER) BEGIN ATOMIC SET a = b; END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                                                 ^ meta.statement.create.sql meta.function.sql - meta.block
--                                                  ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                               ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                                                                        ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ storage.modifier.sql
--                      ^ variable.parameter.sql
--                        ^^^^^^^ storage.type.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^^^^^ storage.modifier.sql
--                                       ^ variable.parameter.sql
--                                         ^^^^^^^ storage.type.sql
--                                                ^ punctuation.section.group.end.sql
--                                                  ^^^^^ keyword.control.flow.begin.sql
--                                                        ^^^^^^ keyword.control.flow.begin.sql
--                                                               ^^^ keyword.other.verb.session.sql
--                                                                   ^ variable.other.sql
--                                                                     ^ keyword.operator.assignment.sql
--                                                                       ^ meta.column-name.sql
--                                                                        ^ punctuation.terminator.statement.sql
--                                                                          ^^^ keyword.control.flow.end.sql
--                                                                             ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( <SQL parameter declaration> )
--   LANGUAGE SQL BEGIN ATOMIC <call statement> ; END
CREATE PROCEDURE p (a INTEGER DEFAULT 1) LANGUAGE SQL BEGIN ATOMIC CALL q(a); END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                                      ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--                                                    ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                                 ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.call.sql
--                                                                          ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                                               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ variable.parameter.sql
--                    ^^^^^^^ storage.type.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.section.group.end.sql
--                                       ^^^^^^^^ storage.modifier.sql
--                                                ^^^ constant.other.language.sql
--                                                    ^^^^^ keyword.control.flow.begin.sql
--                                                          ^^^^^^ keyword.control.flow.begin.sql
--                                                                 ^^^^ keyword.other.verb.control.sql
--                                                                      ^ support.function.sql
--                                                                       ^ punctuation.section.arguments.begin.sql
--                                                                        ^ meta.column-name.sql
--                                                                         ^ punctuation.section.arguments.end.sql
--                                                                          ^ punctuation.terminator.statement.sql
--                                                                            ^^^ keyword.control.flow.end.sql
--                                                                               ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( ) BEGIN NOT ATOMIC <SQL statement list> END
CREATE PROCEDURE p () BEGIN NOT ATOMIC DELETE FROM t; END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block
--                    ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                     ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.delete.sql
--                                                  ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^ keyword.control.flow.begin.sql
--                          ^^^ keyword.control.flow.begin.sql
--                              ^^^^^^ keyword.control.flow.begin.sql
--                                     ^^^^^^ keyword.other.verb.dml.sql
--                                            ^^^^ keyword.other.dml.sql
--                                                 ^ meta.table-name.sql
--                                                  ^ punctuation.terminator.statement.sql
--                                                    ^^^ keyword.control.flow.end.sql
--                                                       ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( ) BEGIN ATOMIC
--   DECLARE <condition name> CONDITION FOR SQLSTATE VALUE <character string literal> ;
--   DECLARE CONTINUE HANDLER FOR SQLWARNING , NOT FOUND <handler action> ;
--   DECLARE UNDO HANDLER FOR SQLSTATE <character string literal> <handler action> ; END
CREATE PROCEDURE p () BEGIN ATOMIC
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block
--                    ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^ keyword.control.flow.begin.sql
--                          ^^^^^^ keyword.control.flow.begin.sql

-- DECLARE <condition name> CONDITION FOR SQLSTATE VALUE <character string literal>
    DECLARE dup CONDITION FOR SQLSTATE VALUE '23000';
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql
--                                                  ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--              ^^^^^^^^^ storage.type.condition.sql
--                        ^^^ keyword.other.sql
--                            ^^^^^^^^ keyword.other.sql
--                                     ^^^^^ keyword.other.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                            ^^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^ punctuation.terminator.statement.sql

-- DECLARE CONTINUE HANDLER FOR SQLWARNING , NOT FOUND <handler action>
    DECLARE CONTINUE HANDLER FOR SQLWARNING, NOT FOUND SET x = 1;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql
--                                                     ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.statement.set.sql
--                                                              ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^^^^^ storage.modifier.handler.sql
--                   ^^^^^^^ storage.type.handler.sql
--                           ^^^ keyword.other.sql
--                               ^^^^^^^^^^ constant.language.condition.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^ constant.language.condition.sql
--                                               ^^^^^ constant.language.condition.sql
--                                                     ^^^ keyword.other.verb.session.sql
--                                                         ^ variable.other.sql
--                                                           ^ keyword.operator.assignment.sql
--                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                              ^ punctuation.terminator.statement.sql

-- DECLARE UNDO HANDLER FOR <sqlstate value> RESIGNAL <sqlstate value>
    DECLARE UNDO HANDLER FOR SQLSTATE '23000' RESIGNAL SQLSTATE '45000';
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql
--                                                                     ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ storage.modifier.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^^^ keyword.other.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^^^^^^^^ keyword.control.flow.signal.sql
--                                                     ^^^^^^^^ keyword.other.sql
--                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                               ^^^^^ meta.string.sql string.quoted.single.sql
--                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                     ^ punctuation.terminator.statement.sql

END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( ) BEGIN ATOMIC
--   DECLARE <SQL variable name> , <SQL variable name> <data type> ;
--   CASE WHEN <search condition> THEN <SQL statement list> END CASE ; END
CREATE PROCEDURE p () BEGIN ATOMIC
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block
--                    ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^ keyword.control.flow.begin.sql
--                          ^^^^^^ keyword.control.flow.begin.sql

-- DECLARE <SQL variable name> , <SQL variable name> <data type>
    DECLARE a, b INTEGER;
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql
--                      ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^ keyword.declaration.sql
--          ^ variable.other.sql
--           ^ punctuation.separator.sequence.sql
--             ^ variable.other.sql
--               ^^^^^^^ storage.type.sql
--                      ^ punctuation.terminator.statement.sql

-- CASE WHEN <search condition> THEN <SQL statement list> ... END CASE
    CASE WHEN a > b THEN SET a = b; WHEN a < b THEN SET b = a; END CASE;
--  ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                       ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                                ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                                                  ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                                                           ^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^ keyword.control.conditional.case.sql
--       ^^^^ keyword.control.conditional.when.sql
--            ^ meta.column-name.sql
--              ^ keyword.operator.comparison.sql
--                ^ meta.column-name.sql
--                  ^^^^ keyword.control.conditional.then.sql
--                       ^^^ keyword.other.verb.session.sql
--                           ^ variable.other.sql
--                             ^ keyword.operator.assignment.sql
--                               ^ meta.column-name.sql
--                                ^ punctuation.terminator.statement.sql
--                                  ^^^^ keyword.control.conditional.when.sql
--                                       ^ meta.column-name.sql
--                                         ^ keyword.operator.comparison.sql
--                                           ^ meta.column-name.sql
--                                             ^^^^ keyword.control.conditional.then.sql
--                                                  ^^^ keyword.other.verb.session.sql
--                                                      ^ variable.other.sql
--                                                        ^ keyword.operator.assignment.sql
--                                                          ^ meta.column-name.sql
--                                                           ^ punctuation.terminator.statement.sql
--                                                             ^^^^^^^^ keyword.control.conditional.end.sql
--                                                                     ^ punctuation.terminator.statement.sql

END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( ) BEGIN ATOMIC
--   <beginning label> : LOOP <SQL statement list> END LOOP <ending label> ;
--   <beginning label> : REPEAT <SQL statement list> UNTIL <search condition>
--   END REPEAT <ending label> ;
--   WHILE <search condition> DO <SQL statement list> END WHILE ; END
CREATE PROCEDURE p () BEGIN ATOMIC
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block
--                    ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^ keyword.control.flow.begin.sql
--                          ^^^^^^ keyword.control.flow.begin.sql

-- <beginning label> : LOOP <SQL statement list> END LOOP <ending label>
    l1: LOOP LEAVE l1; END LOOP l1;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^ entity.name.label.sql
--    ^ punctuation.separator.label.sql
--      ^^^^ keyword.control.loop.sql
--           ^^^^^ keyword.control.flow.sql
--                 ^^ meta.label-name.sql
--                   ^ punctuation.terminator.statement.sql
--                     ^^^^^^^^ keyword.control.loop.end.sql
--                              ^^ meta.label-name.sql
--                                ^ punctuation.terminator.statement.sql

-- <beginning label> : REPEAT <SQL statement list> UNTIL <search condition>
--   END REPEAT <ending label>
    l2: REPEAT SET x = x + 1; UNTIL x > 9 END REPEAT l2;
--  ^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--             ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^ entity.name.label.sql
--    ^ punctuation.separator.label.sql
--      ^^^^^^ keyword.control.loop.sql
--             ^^^ keyword.other.verb.session.sql
--                 ^ variable.other.sql
--                   ^ keyword.operator.assignment.sql
--                     ^ meta.column-name.sql
--                       ^ keyword.operator.arithmetic.sql
--                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.terminator.statement.sql
--                            ^^^^^ keyword.control.loop.sql
--                                  ^ meta.column-name.sql
--                                    ^ keyword.operator.comparison.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^^^^^^^^^^ keyword.control.loop.end.sql
--                                                   ^^ meta.label-name.sql
--                                                     ^ punctuation.terminator.statement.sql

-- WHILE <search condition> DO <SQL statement list> END WHILE
    WHILE x > 0 DO SET x = x - 1; END WHILE;
--  ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--                 ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                              ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^ keyword.control.loop.sql
--        ^ meta.column-name.sql
--          ^ keyword.operator.comparison.sql
--            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^^ keyword.control.loop.sql
--                 ^^^ keyword.other.verb.session.sql
--                     ^ variable.other.sql
--                       ^ keyword.operator.assignment.sql
--                         ^ meta.column-name.sql
--                           ^ keyword.operator.arithmetic.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql
--                                ^^^^^^^^^ keyword.control.loop.end.sql
--                                         ^ punctuation.terminator.statement.sql

END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( ) BEGIN ATOMIC
--   IF <search condition> THEN <SQL statement list> END IF ; END
CREATE PROCEDURE p () BEGIN ATOMIC
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block
--                    ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^ keyword.control.flow.begin.sql
--                          ^^^^^^ keyword.control.flow.begin.sql

-- IF <search condition> THEN SIGNAL <sqlstate value> ; END IF
    IF x IS NULL THEN SIGNAL SQLSTATE '22000'; END IF;
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^ keyword.control.conditional.if.sql
--     ^ meta.column-name.sql
--       ^^ keyword.operator.comparison.sql
--          ^^^^ constant.language.null.sql
--               ^^^^ keyword.control.conditional.then.sql
--                    ^^^^^^ keyword.control.flow.signal.sql
--                           ^^^^^^^^ keyword.other.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^ punctuation.terminator.statement.sql
--                                             ^^^^^^ keyword.control.conditional.endif.sql
--                                                   ^ punctuation.terminator.statement.sql

END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> <SQL parameter declaration list> <assignment statement>
CREATE PROCEDURE p (OUT a INTEGER) SET a = 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                                ^ meta.statement.create.sql meta.function.sql - meta.statement.set - meta.function.body - meta.function.parameters
--                                 ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.set.sql
--                                          ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ storage.modifier.sql
--                      ^ variable.parameter.sql
--                        ^^^^^^^ storage.type.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^ keyword.other.verb.session.sql
--                                     ^ variable.other.sql
--                                       ^ keyword.operator.assignment.sql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( ) <call statement>
CREATE PROCEDURE p () CALL q();
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql
--                   ^ meta.statement.create.sql meta.function.sql - meta.statement.call - meta.function.body - meta.function.parameters
--                    ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.call.sql
--                            ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^ keyword.other.verb.control.sql
--                         ^ support.function.sql
--                          ^ punctuation.section.arguments.begin.sql
--                           ^ punctuation.section.arguments.end.sql
--                            ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( ) <beginning label> : BEGIN <SQL statement list> END <ending label>
CREATE PROCEDURE p () lbl: BEGIN DELETE FROM t; END lbl;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                    ^^^^^ meta.statement.create.sql meta.function.body.sql - meta.block
--                         ^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.delete
--                               ^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.delete.sql
--                                            ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.delete
--                                                 ^^^^ meta.statement.create.sql meta.function.body.sql - meta.block
--                                                     ^ - meta.statement - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^ entity.name.label.sql
--                       ^ punctuation.separator.label.sql
--                         ^^^^^ keyword.control.flow.begin.sql
--                               ^^^^^^ keyword.other.verb.dml.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                            ^ punctuation.terminator.statement.sql
--                                              ^^^ keyword.control.flow.end.sql
--                                                  ^^^ meta.label-name.sql
--                                                     ^ punctuation.terminator.statement.sql

-- DECLARE UNDO HANDLER FOR <condition value list> <handler action>
CREATE PROCEDURE p ()
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql
--^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^ keyword.control.flow.begin.sql
    DECLARE dup CONDITION FOR SQLSTATE '23000';
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare
--^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql
--                                            ^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare
--  ^^^^^^^ keyword.declaration.sql
--          ^^^ variable.other.sql
--              ^^^^^^^^^ storage.type.condition.sql
--                        ^^^ keyword.other.sql
--                            ^^^^^^^^ keyword.other.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql
    DECLARE UNDO HANDLER FOR dup, SQLSTATE VALUE '42000' SET x = 1;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare
--^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql - meta.statement.set
--                                                       ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.declare.sql meta.statement.set.sql
--                                                                ^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.declare - meta.statement.set
--  ^^^^^^^ keyword.declaration.sql
--          ^^^^ storage.modifier.handler.sql
--               ^^^^^^^ storage.type.handler.sql
--                       ^^^ keyword.other.sql
--                           ^^^ variable.other.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^^^^ keyword.other.sql
--                                         ^^^^^ keyword.other.sql
--                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                ^^^^^ meta.string.sql string.quoted.single.sql
--                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                       ^^^ keyword.other.verb.session.sql
--                                                           ^ variable.other.sql
--                                                             ^ keyword.operator.assignment.sql
--                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- SIGNAL <condition name> | RESIGNAL [ <set signal information> ]
CREATE PROCEDURE p ()
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql
--^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^ keyword.control.flow.begin.sql
    SIGNAL dup;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^ keyword.control.flow.signal.sql
--         ^^^ variable.other.sql
--            ^ punctuation.terminator.statement.sql
    RESIGNAL SET MESSAGE_TEXT = 'x';
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^^ keyword.control.flow.signal.sql
--           ^^^ keyword.other.dml.sql
--                            ^ keyword.operator.assignment.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- SET <assignment target list> = <assigned row>
CREATE PROCEDURE p ()
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql
--^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^ keyword.control.flow.begin.sql
    SET (a, b) = (1, 2);
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--  ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                     ^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--  ^^^ keyword.other.verb.session.sql
--      ^ punctuation.section.group.begin.sql
--       ^ variable.other.sql
--        ^ punctuation.separator.sequence.sql
--          ^ variable.other.sql
--           ^ punctuation.section.group.end.sql
--             ^ keyword.operator.assignment.sql
--               ^ punctuation.section.group.begin.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- FOR <for loop variable name> AS <cursor name> CURSOR FOR <cursor specification> DO <SQL statement list> END FOR
CREATE PROCEDURE p ()
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
BEGIN
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql
--^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^ keyword.control.flow.begin.sql
    FOR r AS c CURSOR FOR SELECT a FROM t DO
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--                        ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                        ^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^^ keyword.control.loop.sql
--      ^ variable.other.sql
--        ^^ keyword.operator.assignment.as.sql
--           ^ meta.cursor-name.sql
--             ^^^^^^ storage.type.cursor.sql
--                    ^^^ keyword.other.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ meta.column-name.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                        ^^ keyword.control.loop.sql
        SET x = r.a;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--      ^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                 ^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--      ^^^ keyword.other.verb.session.sql
--          ^ variable.other.sql
--            ^ keyword.operator.assignment.sql
--              ^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.terminator.statement.sql
    END FOR;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^ keyword.control.loop.end.sql
--         ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <schema qualified routine name> ( ) BEGIN NOT ATOMIC
--   BEGIN ATOMIC <SQL statement list> END ; <SQL statement list> END
CREATE PROCEDURE p () BEGIN NOT ATOMIC
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                    ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^ keyword.control.flow.begin.sql
--                          ^^^ keyword.control.flow.begin.sql
--                              ^^^^^^ keyword.control.flow.begin.sql
    BEGIN ATOMIC
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.block.sql
--  ^^^^^ keyword.control.flow.begin.sql
--        ^^^^^^ keyword.control.flow.begin.sql
        SELECT 1;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql meta.block.sql - meta.statement.select
--^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.block.sql - meta.statement.select
--      ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.block.sql meta.statement.select.sql
--              ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.block.sql - meta.statement.select
--      ^^^^^^ keyword.other.verb.dml.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.terminator.statement.sql
    END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql meta.block.sql
--^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.block.sql
--     ^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^ keyword.control.flow.end.sql
--     ^ punctuation.terminator.statement.sql
    SELECT 2;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--          ^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( ) BEGIN IF ( <query expression> ) > <value> THEN
--   RETURN ; END IF ; END
CREATE PROCEDURE p() BEGIN IF (SELECT a FROM t) > 0 THEN RETURN; END IF; END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block - meta.function.identifier
--                  ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                   ^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--                             ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--                                                                          ^ - meta.statement - meta.block - meta.function.body
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^ keyword.control.flow.begin.sql
--                         ^^ keyword.control.conditional.if.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^^^^^ keyword.other.verb.dml.sql
--                                    ^ meta.column-name.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                            ^ punctuation.section.group.end.sql
--                                              ^ keyword.operator.comparison.sql
--                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^^^^ keyword.control.conditional.then.sql
--                                                       ^^^^^^ keyword.control.flow.return.sql
--                                                             ^ punctuation.terminator.statement.sql
--                                                               ^^^ keyword.control.conditional.endif.sql
--                                                                   ^^ keyword.control.conditional.endif.sql
--                                                                     ^ punctuation.terminator.statement.sql
--                                                                       ^^^ keyword.control.flow.end.sql
--                                                                          ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( ) BEGIN WHILE ( <query expression> ) > <value> DO
--   <statement> ; END WHILE ; REPEAT <statement> ; UNTIL ( <query expression> ) > <value>
--   END REPEAT ; END
CREATE PROCEDURE p() BEGIN
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block - meta.function.identifier
--                  ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                   ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^ keyword.control.flow.begin.sql
    WHILE (SELECT a FROM t) > 0 DO SET x = 1; END WHILE;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--         ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                        ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select - meta.statement.set
--                                 ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                                          ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--  ^^^^^ keyword.control.loop.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.column-name.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ meta.table-name.sql
--                        ^ punctuation.section.group.end.sql
--                          ^ keyword.operator.comparison.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^^ keyword.control.loop.sql
--                                 ^^^ keyword.other.verb.session.sql
--                                     ^ variable.other.sql
--                                       ^ keyword.operator.assignment.sql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.terminator.statement.sql
--                                            ^^^ keyword.control.loop.end.sql
--                                                ^^^^^ keyword.control.loop.end.sql
--                                                     ^ punctuation.terminator.statement.sql
    REPEAT SET x = 1; UNTIL (SELECT a FROM t) > 0 END REPEAT;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.set
--         ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.set.sql
--                  ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select - meta.statement.set
--                           ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                          ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^^^^^ keyword.control.loop.sql
--         ^^^ keyword.other.verb.session.sql
--             ^ variable.other.sql
--               ^ keyword.operator.assignment.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.terminator.statement.sql
--                    ^^^^^ keyword.control.loop.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^^^^^ keyword.other.verb.dml.sql
--                                  ^ meta.column-name.sql
--                                    ^^^^ keyword.other.dml.sql
--                                         ^ meta.table-name.sql
--                                          ^ punctuation.section.group.end.sql
--                                            ^ keyword.operator.comparison.sql
--                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^^^ keyword.control.loop.end.sql
--                                                    ^^^^^^ keyword.control.loop.end.sql
--                                                          ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( ) BEGIN IF <condition> THEN ( <query expression> ) UNION
--   ( <query expression> ) ; ELSE ( <query expression> ) UNION ( <query expression> ) ; END IF ;
--   LOOP <query expression> ... ; END LOOP ; WHILE <condition> DO <query expression> ... ;
--   END WHILE ; REPEAT <query expression> ... ; UNTIL <condition> END REPEAT ; END
CREATE PROCEDURE q() BEGIN
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block - meta.function.identifier
--                  ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                   ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^ keyword.control.flow.begin.sql
    IF a THEN (SELECT 1) UNION (SELECT 2); ELSE (SELECT 3) UNION (SELECT 4); END IF;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--            ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--             ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                     ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                              ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                                      ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                       ^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--                                              ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                               ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                                                       ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                                                ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                                                                        ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                                                         ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^ keyword.control.conditional.if.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.control.conditional.then.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.verb.dml.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.section.group.end.sql
--                       ^^^^^ keyword.other.dml.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^^^ keyword.other.verb.dml.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.section.group.end.sql
--                                       ^ punctuation.terminator.statement.sql
--                                         ^^^^ keyword.control.conditional.else.sql
--                                              ^ punctuation.section.group.begin.sql
--                                               ^^^^^^ keyword.other.verb.dml.sql
--                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                       ^ punctuation.section.group.end.sql
--                                                         ^^^^^ keyword.other.dml.sql
--                                                               ^ punctuation.section.group.begin.sql
--                                                                ^^^^^^ keyword.other.verb.dml.sql
--                                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                        ^ punctuation.section.group.end.sql
--                                                                         ^ punctuation.terminator.statement.sql
--                                                                           ^^^ keyword.control.conditional.endif.sql
--                                                                               ^^ keyword.control.conditional.endif.sql
--                                                                                 ^ punctuation.terminator.statement.sql
    LOOP (SELECT 5) UNION (SELECT 6); END LOOP;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--       ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--        ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                         ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                                 ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                  ^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^^^ keyword.control.loop.sql
--       ^ punctuation.section.group.begin.sql
--        ^^^^^^ keyword.other.verb.dml.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.section.group.end.sql
--                  ^^^^^ keyword.other.dml.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql
--                                    ^^^ keyword.control.loop.end.sql
--                                        ^^^^ keyword.control.loop.end.sql
--                                            ^ punctuation.terminator.statement.sql
    WHILE a DO (SELECT 7) UNION (SELECT 8); END WHILE;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--             ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--              ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                      ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                               ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                                       ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                        ^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^^^^ keyword.control.loop.sql
--        ^ meta.column-name.sql
--          ^^ keyword.control.loop.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^^^^ keyword.other.verb.dml.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ punctuation.section.group.end.sql
--                        ^^^^^ keyword.other.dml.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^^^ keyword.other.verb.dml.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                       ^ punctuation.section.group.end.sql
--                                        ^ punctuation.terminator.statement.sql
--                                          ^^^ keyword.control.loop.end.sql
--                                              ^^^^^ keyword.control.loop.end.sql
--                                                   ^ punctuation.terminator.statement.sql
    REPEAT (SELECT 9) UNION (SELECT 10); UNTIL a END REPEAT;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--  ^^^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^^^^^^ keyword.other.verb.dml.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.section.arguments.end.sql
--                    ^^^^^ support.function.sql
--                          ^ punctuation.section.arguments.begin.sql
--                           ^^^^^^ keyword.other.verb.dml.sql
--                                  ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.section.arguments.end.sql
--                                     ^ punctuation.terminator.statement.sql
--                                       ^^^^^ keyword.control.loop.sql
--                                             ^ meta.column-name.sql
--                                               ^^^ keyword.control.loop.end.sql
--                                                   ^^^^^^ keyword.control.loop.end.sql
--                                                         ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> ( ) BEGIN CASE WHEN ( <query expression> ) > <value>
--   THEN <query expression> ... ; ELSE <query expression> ... ; END CASE ; END
CREATE PROCEDURE r() BEGIN
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql - meta.block - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block - meta.function.identifier
--                  ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                   ^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^ keyword.control.flow.begin.sql
    CASE WHEN (SELECT a FROM t) > 0 THEN (SELECT 1) UNION (SELECT 2);
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--             ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                            ^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--                                       ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                        ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                                                ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                                         ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                                                                 ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                                                  ^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^^^ keyword.control.conditional.case.sql
--       ^^^^ keyword.control.conditional.when.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.verb.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                            ^ punctuation.section.group.end.sql
--                              ^ keyword.operator.comparison.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^^^^ keyword.control.conditional.then.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^^^^^^ keyword.other.verb.dml.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^ punctuation.section.group.end.sql
--                                                  ^^^^^ keyword.other.dml.sql
--                                                        ^ punctuation.section.group.begin.sql
--                                                         ^^^^^^ keyword.other.verb.dml.sql
--                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^ punctuation.section.group.end.sql
--                                                                  ^ punctuation.terminator.statement.sql
    ELSE (SELECT 3) UNION (SELECT 4); END CASE;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--       ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--        ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                ^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                         ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql meta.statement.select.sql
--                                 ^ meta.statement.create.sql meta.function.body.sql meta.block.sql meta.statement.select.sql
--                                  ^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql - meta.statement.select
--  ^^^^ keyword.control.conditional.else.sql
--       ^ punctuation.section.group.begin.sql
--        ^^^^^^ keyword.other.verb.dml.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.section.group.end.sql
--                  ^^^^^ keyword.other.dml.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql
--                                    ^^^ keyword.control.conditional.end.sql
--                                        ^^^^ keyword.control.conditional.end.sql
--                                            ^ punctuation.terminator.statement.sql
END;
-- <- meta.statement.create.sql meta.function.body.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql meta.function.body.sql meta.block.sql
-- ^ - meta.statement - meta.block - meta.function.body
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <routine name> ( ... ) <language clause> <external body reference>
--   <external body reference> ::= EXTERNAL [ NAME <external routine name> ] [ <parameter style clause> ]
--     [ TRANSFORM GROUP <group name> FOR TYPE <type name> [ , ... ] ] [ <external security clause> ]
--   <external security clause> ::= EXTERNAL SECURITY { DEFINER | INVOKER | IMPLEMENTATION DEFINED }
CREATE PROCEDURE p ( a INT ) LANGUAGE C EXTERNAL NAME 'lib!p' PARAMETER STYLE GENERAL TRANSFORM GROUP g1 FOR TYPE t1 , g2 FOR TYPE s.t2 EXTERNAL SECURITY IMPLEMENTATION DEFINED ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                                                                                                                                                                               ^ - meta.statement
--                           ^^^^^^^^ storage.modifier.sql
--                                      ^^^^^^^^ storage.modifier.sql
--                                               ^^^^ storage.modifier.sql
--                                                    ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                            ^^^^^^^^^ storage.modifier.sql
--                                                                      ^^^^^ storage.modifier.sql
--                                                                            ^^^^^^^ storage.modifier.sql
--                                                                                    ^^^^^^^^^ storage.modifier.sql
--                                                                                              ^^^^^ storage.modifier.sql
--                                                                                                    ^^ meta.group-name.sql
--                                                                                                       ^^^ keyword.other.ddl.sql
--                                                                                                           ^^^^ keyword.other.ddl.sql
--                                                                                                                ^^ support.type.sql
--                                                                                                                     ^^ meta.group-name.sql
--                                                                                                                        ^^^ keyword.other.ddl.sql
--                                                                                                                            ^^^^ keyword.other.ddl.sql
--                                                                                                                                   ^^ support.type.sql
--                                                                                                                                      ^^^^^^^^ storage.modifier.sql
--                                                                                                                                               ^^^^^^^^ storage.modifier.sql
--                                                                                                                                                        ^^^^^^^^^^^^^^ storage.modifier.sql
--                                                                                                                                                                       ^^^^^^^ storage.modifier.sql

-- CREATE PROCEDURE <routine name> ( ) LANGUAGE C EXTERNAL NAME <external routine name>
CREATE PROCEDURE p ( ) LANGUAGE C EXTERNAL NAME p_impl ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                                                     ^ - meta.statement
--                                ^^^^^^^^ storage.modifier.sql
--                                         ^^^^ storage.modifier.sql
--                                              ^^^^^^ meta.other-name.sql

-- CREATE PROCEDURE <routine name> ( ) MODIFIES SQL DATA DYNAMIC RESULT SETS <maximum returned result sets>
--     NEW SAVEPOINT LEVEL <SQL routine body>
CREATE PROCEDURE p ( ) MODIFIES SQL DATA DYNAMIC RESULT SETS 2 NEW SAVEPOINT LEVEL BEGIN END ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--                                                                                           ^ - meta.statement
--                     ^^^^^^^^ storage.modifier.sql
--                              ^^^ storage.modifier.sql
--                                  ^^^^ storage.modifier.sql
--                                       ^^^^^^^ storage.modifier.sql
--                                               ^^^^^^ storage.modifier.sql
--                                                      ^^^^ storage.modifier.sql
--                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^^^ storage.modifier.sql
--                                                                 ^^^^^^^^^ storage.modifier.sql
--                                                                           ^^^^^ storage.modifier.sql
--                                                                                 ^^^^^ meta.function.body.sql meta.block.sql keyword.control.flow.begin.sql

-- ----------------------------------------------------------------------------
-- CREATE PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- CREATE PROPERTY GRAPH <property graph name>
--   VERTEX TABLES ( <vertex table definition> [ , ... ] )
--   EDGE TABLES ( <edge table definition> [ , ... ] )
CREATE PROPERTY GRAPH g
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.graph
--              ^^^^^^^ meta.statement.create.sql meta.graph.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^ keyword.other.ddl.sql
--                    ^ entity.name.struct.other.sql

  VERTEX TABLES (person KEY (id) LABEL "P" PROPERTIES (name, age * 2 AS a2),
-- <- meta.statement.create.sql meta.graph.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql
--^^^^^^ keyword.other.ddl.sql
--       ^^^^^^ keyword.other.ddl.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^^^ meta.table-name.sql
--                      ^^^ storage.modifier.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^ meta.column-name.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^^^^ keyword.other.ddl.sql
--                                     ^^^ entity.name.label.sql
--                                         ^^^^^^^^^^ keyword.other.ddl.sql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^^^^ meta.column-name.sql
--                                                         ^ punctuation.separator.sequence.sql
--                                                           ^^^ meta.column-name.sql
--                                                               ^ keyword.operator.arithmetic.sql
--                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                   ^^ keyword.operator.assignment.as.sql
--                                                                      ^^ meta.alias.column.sql
--                                                                        ^ punctuation.section.group.end.sql
--                                                                         ^ punctuation.separator.sequence.sql

    account AS acct DEFAULT LABEL NO PROPERTIES)
-- <- meta.statement.create.sql meta.graph.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql
--  ^^^^^^^ meta.table-name.sql
--          ^^ keyword.operator.assignment.as.sql
--             ^^^^ meta.alias.table.sql
--                  ^^^^^^^ keyword.other.ddl.sql
--                          ^^^^^ keyword.other.ddl.sql
--                                ^^ keyword.other.ddl.sql
--                                   ^^^^^^^^^^ keyword.other.ddl.sql
--                                             ^ punctuation.section.group.end.sql

  EDGE TABLES (ownerof SOURCE KEY (pid) REFERENCES person (id)
-- <- meta.statement.create.sql meta.graph.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^^ meta.table-name.sql
--                     ^^^^^^ keyword.other.ddl.sql
--                            ^^^ storage.modifier.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^^^ meta.column-name.sql
--                                    ^ punctuation.section.group.end.sql
--                                      ^^^^^^^^^^ storage.modifier.sql
--                                                 ^^^^^^ meta.table-name.sql
--                                                        ^ punctuation.section.group.begin.sql
--                                                         ^^ meta.column-name.sql
--                                                           ^ punctuation.section.group.end.sql

    DESTINATION acct LABEL owns PROPERTIES ARE ALL COLUMNS EXCEPT (x));
-- <- meta.statement.create.sql meta.graph.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql
--                                                                    ^ - meta.statement
--  ^^^^^^^^^^^ keyword.other.ddl.sql
--              ^^^^ meta.table-name.sql
--                   ^^^^^ keyword.other.ddl.sql
--                         ^^^^ entity.name.label.sql
--                              ^^^^^^^^^^ keyword.other.ddl.sql
--                                         ^^^ storage.modifier.sql
--                                             ^^^ storage.modifier.sql
--                                                 ^^^^^^^ storage.modifier.sql
--                                                         ^^^^^^ keyword.other.ddl.sql
--                                                                ^ punctuation.section.group.begin.sql
--                                                                 ^ meta.column-name.sql
--                                                                  ^ punctuation.section.group.end.sql
--                                                                   ^ punctuation.section.group.end.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- CREATE PROPERTY GRAPH <property graph name> VERTEX TABLES ( <vertex table definition> )
CREATE PROPERTY GRAPH g VERTEX TABLES (person);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.graph
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.graph.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^ keyword.other.ddl.sql
--                    ^ entity.name.struct.other.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^^^^^ keyword.other.ddl.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^^^^^^ meta.table-name.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE ROLE statements
-- ----------------------------------------------------------------------------

-- CREATE ROLE <role name>
CREATE ROLE r;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^ meta.statement.create.sql meta.role.sql
--           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--           ^ punctuation.terminator.statement.sql

-- CREATE ROLE <role name> WITH ADMIN <grantor>
CREATE ROLE r WITH ADMIN CURRENT_USER;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.role
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.role
--     ^^^^^^^ meta.statement.create.sql meta.role.sql - meta.clause.with
--            ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--                                   ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^ storage.modifier.sql
--                       ^^^^^^^^^^^^ support.function.user.sql
--                                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE SCHEMA statements
-- ----------------------------------------------------------------------------

-- CREATE SCHEMA <schema name clause>
CREATE SCHEMA s;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^ meta.statement.create.sql meta.schema.sql
--             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.database.sql
--             ^ punctuation.terminator.statement.sql

-- CREATE SCHEMA <schema name> AUTHORIZATION <schema authorization identifier>
CREATE SCHEMA s AUTHORIZATION u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^ entity.name.struct.database.sql
--              ^^^^^^^^^^^^^ storage.modifier.sql
--                            ^ meta.role-name.sql
--                             ^ punctuation.terminator.statement.sql

-- CREATE SCHEMA AUTHORIZATION <schema authorization identifier>
CREATE SCHEMA AUTHORIZATION u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.schema
--^^^^^ meta.statement.create.sql - meta.schema
--     ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.schema.sql
--                           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^^^^^ storage.modifier.sql
--                          ^ meta.role-name.sql
--                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE SEQUENCE statements
-- ----------------------------------------------------------------------------

-- CREATE SEQUENCE <sequence generator name> START WITH <sequence generator start value>
--   INCREMENT BY <sequence generator increment>
CREATE SEQUENCE seq START WITH 1 INCREMENT BY 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.struct.other.sql
--                  ^^^^^ storage.modifier.sql
--                        ^^^^ keyword.other.sql - meta.clause.with
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^^^^^^^^^ storage.modifier.sql
--                                         ^^ storage.modifier.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.terminator.statement.sql

-- CREATE SEQUENCE <sequence generator name>
CREATE SEQUENCE seq;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.struct.other.sql
--                 ^ punctuation.terminator.statement.sql

-- CREATE SEQUENCE <sequence generator name> AS <data type> MAXVALUE <sequence generator max value>
--   MINVALUE <sequence generator min value> CYCLE
CREATE SEQUENCE seq AS integer MAXVALUE 100 MINVALUE 1 CYCLE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--                                                          ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.struct.other.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^^^^^^^ storage.type.sql
--                             ^^^^^^^^ storage.modifier.sql
--                                      ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^^^^^^ storage.modifier.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                     ^^^^^ storage.modifier.sql
--                                                          ^ punctuation.terminator.statement.sql

-- CREATE SEQUENCE <sequence generator name> NO MAXVALUE NO MINVALUE NO CYCLE
CREATE SEQUENCE seq NO MAXVALUE NO MINVALUE NO CYCLE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.struct.other.sql
--                  ^^ storage.modifier.sql
--                     ^^^^^^^^ storage.modifier.sql
--                              ^^ storage.modifier.sql
--                                 ^^^^^^^^ storage.modifier.sql
--                                          ^^ storage.modifier.sql
--                                             ^^^^^ storage.modifier.sql
--                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE GLOBAL TEMPORARY TABLE <table name> ( <column definition> [ , ... ] )
CREATE GLOBAL TEMPORARY TABLE tmp (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--                      ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^ keyword.other.ddl.sql
--                      ^^^^^ keyword.other.ddl.sql
--                            ^^^ entity.name.struct.table.sql
--                                ^ punctuation.section.group.begin.sql
    id integer PRIMARY KEY,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^^^^^ storage.type.sql
--             ^^^^^^^ storage.modifier.sql
--                     ^^^ storage.modifier.sql
--                        ^ punctuation.separator.sequence.sql
    name character varying(100) NOT NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--                              ^^^ keyword.operator.logical.sql
--                                  ^^^^ constant.language.null.sql
--                                      ^ punctuation.separator.sequence.sql
    price double precision,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--        ^^^^^^^^^^^^^^^^ storage.type.sql
--                        ^ punctuation.separator.sequence.sql
    created timestamp(3) with time zone,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--                       ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                     ^ meta.statement.create.sql meta.table.sql - meta.clause.with
--  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^^^^^^^^^^^^ storage.type.sql
--                       ^^^^ keyword.other.sql
--                            ^^^^ storage.modifier.sql
--                                 ^^^^ storage.modifier.sql
--                                     ^ punctuation.separator.sequence.sql
    doc national character large object,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--                                     ^ punctuation.separator.sequence.sql
    kind enum('a', 'b'),
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^ support.type.sql
--           ^ punctuation.section.group.begin.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^ meta.string.sql string.quoted.single.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--               ^ punctuation.separator.sequence.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^ meta.string.sql string.quoted.single.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.separator.sequence.sql
    parent integer REFERENCES tmp (id) ON DELETE SET NULL
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^^^^^ storage.type.sql
--                 ^^^^^^^^^^ storage.modifier.sql
--                            ^^^ meta.table-name.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^^ meta.column-name.sql
--                                   ^ punctuation.section.group.end.sql
--                                     ^^ keyword.other.sql
--                                        ^^^^^^ keyword.other.sql
--                                               ^^^ keyword.other.sql
--                                                   ^^^^ constant.language.null.sql
);
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql

-- CREATE TABLE <table name> ( <column definition> [ , ... ] , <table constraint definition> )
CREATE TABLE t (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
    id integer PRIMARY KEY,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^ meta.column-name.sql variable.other.member.declaration.sql
--     ^^^^^^^ storage.type.sql
--             ^^^^^^^ storage.modifier.sql
--                     ^^^ storage.modifier.sql
--                        ^ punctuation.separator.sequence.sql
    name varchar(10) NOT NULL DEFAULT 'x',
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^^^^^ storage.type.sql
--              ^ storage.type.sql punctuation.definition.parens.begin.sql
--               ^^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ storage.type.sql punctuation.definition.parens.end.sql
--                   ^^^ keyword.operator.logical.sql
--                       ^^^^ constant.language.null.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.separator.sequence.sql
    CONSTRAINT fk FOREIGN KEY (id) REFERENCES u (id) ON DELETE CASCADE
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ storage.modifier.sql
--             ^^ meta.constraint-name.sql
--                ^^^^^^^ storage.modifier.sql
--                        ^^^ storage.modifier.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^^ meta.column-name.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^^^^^^^^ storage.modifier.sql
--                                            ^ meta.table-name.sql
--                                              ^ punctuation.section.group.begin.sql
--                                               ^^ meta.column-name.sql
--                                                 ^ punctuation.section.group.end.sql
--                                                   ^^ keyword.other.sql
--                                                      ^^^^^^ keyword.other.sql
--                                                             ^^^^^^^ storage.modifier.sql
);
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql

-- CREATE GLOBAL TEMPORARY TABLE <table name> ( <column definition> )
CREATE GLOBAL TEMPORARY TABLE tmp (a integer);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--                      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^ keyword.other.ddl.sql
--                      ^^^^^ keyword.other.ddl.sql
--                            ^^^ entity.name.struct.table.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^ meta.column-name.sql variable.other.member.declaration.sql
--                                   ^^^^^^^ storage.type.sql
--                                          ^ punctuation.section.group.end.sql
--                                           ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> AS <table subquery> WITH NO DATA
CREATE TABLE t2 AS (SELECT * FROM t) WITH NO DATA;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.statement.select - meta.table
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                  ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.statement.select.sql
--                                 ^^ meta.statement.create.sql meta.table.sql - meta.statement.select - meta.clause
--                                   ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                               ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^^ keyword.other.verb.dml.sql
--                         ^ constant.other.wildcard.asterisk.sql
--                           ^^^^ keyword.other.dml.sql
--                                ^ meta.table-name.sql
--                                 ^ punctuation.section.group.end.sql
--                                   ^^^^ keyword.other.sql
--                                        ^^ storage.modifier.sql
--                                           ^^^^ storage.modifier.sql
--                                               ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> [ , ... ] )
--   <data type> ::= <array type> | <row type> | <interval type> | <datetime type>
CREATE TABLE p (a integer, b integer ARRAY[10], c ROW (x integer, y integer), d INTERVAL DAY TO SECOND, e TIME WITH TIME ZONE);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql - meta.clause
--                                                                                                             ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql meta.clause.with.sql
--                                                                                                                           ^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql - meta.clause
--                                                                                                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                           ^^^^^^^ storage.type.sql
--                                   ^^^^^ storage.type.sql
--                                        ^ punctuation.section.brackets.begin.sql
--                                         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^ punctuation.section.brackets.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                ^^^ storage.type.sql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                       ^^^^^^^ storage.type.sql
--                                                              ^ punctuation.separator.sequence.sql
--                                                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                  ^^^^^^^ storage.type.sql
--                                                                         ^ punctuation.section.group.end.sql
--                                                                          ^ punctuation.separator.sequence.sql
--                                                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                              ^^^^^^^^ storage.type.sql
--                                                                                       ^^^ storage.modifier.sql
--                                                                                           ^^ storage.modifier.sql
--                                                                                              ^^^^^^ storage.modifier.sql
--                                                                                                    ^ punctuation.separator.sequence.sql
--                                                                                                      ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                                        ^^^^ storage.type.sql
--                                                                                                             ^^^^ keyword.other.sql
--                                                                                                                  ^^^^ storage.modifier.sql
--                                                                                                                       ^^^^ storage.modifier.sql
--                                                                                                                           ^ punctuation.section.group.end.sql
--                                                                                                                            ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> ,
--   <system time period start column specification> ,
--   <system time period end column specification> , <system time period specification> )
--   WITH SYSTEM VERSIONING
CREATE TABLE h (a int, s TIMESTAMP GENERATED ALWAYS AS ROW START, e TIMESTAMP GENERATED ALWAYS AS ROW END, PERIOD FOR SYSTEM_TIME (s, e)) WITH SYSTEM VERSIONING;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.group
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.table-columns.sql
--                                                                                                                                       ^ meta.statement.create.sql meta.table.sql - meta.group - meta.clause
--                                                                                                                                        ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                                                                                                                                              ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                       ^^^^^^^^^ storage.type.sql
--                                 ^^^^^^^^^ storage.modifier.sql
--                                           ^^^^^^ storage.modifier.sql
--                                                  ^^ keyword.operator.assignment.as.sql
--                                                     ^^^ storage.modifier.sql
--                                                         ^^^^^ storage.modifier.sql
--                                                              ^ punctuation.separator.sequence.sql
--                                                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                  ^^^^^^^^^ storage.type.sql
--                                                                            ^^^^^^^^^ storage.modifier.sql
--                                                                                      ^^^^^^ storage.modifier.sql
--                                                                                             ^^ keyword.operator.assignment.as.sql
--                                                                                                ^^^ storage.modifier.sql
--                                                                                                    ^^^ storage.modifier.sql
--                                                                                                       ^ punctuation.separator.sequence.sql
--                                                                                                         ^^^^^^ storage.modifier.sql
--                                                                                                                ^^^ storage.modifier.sql
--                                                                                                                    ^^^^^^^^^^^ entity.name.period.sql
--                                                                                                                                ^ punctuation.section.group.begin.sql
--                                                                                                                                 ^ meta.column-name.sql
--                                                                                                                                  ^ punctuation.separator.sequence.sql
--                                                                                                                                    ^ meta.column-name.sql
--                                                                                                                                     ^ punctuation.section.group.end.sql
--                                                                                                                                      ^ punctuation.section.group.end.sql
--                                                                                                                                        ^^^^ keyword.other.sql
--                                                                                                                                             ^^^^^^ storage.modifier.sql
--                                                                                                                                                    ^^^^^^^^^^ storage.modifier.sql
--                                                                                                                                                              ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> TIME WITHOUT TIME ZONE )
CREATE TABLE tz (a TIME WITHOUT TIME ZONE);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.clause.without - meta.table
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.without
--                      ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.without.sql
--                                       ^ meta.statement.create.sql meta.table.sql - meta.clause.without
--                                        ^ - meta.statement - meta.clause.without
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^ storage.type.sql
--                      ^^^^^^^ keyword.other.sql
--                              ^^^^ storage.modifier.sql
--                                   ^^^^ storage.modifier.sql
--                                       ^ punctuation.section.group.end.sql
--                                        ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> <check constraint definition>
--   <constraint enforcement> , <column name> <data type> <references specification>
--   <constraint check time> [ NOT ] DEFERRABLE )
CREATE TABLE t (a INTEGER CHECK (a > 0) NOT ENFORCED, b INTEGER REFERENCES u (b) INITIALLY DEFERRED DEFERRABLE);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                        ^^^^^ keyword.other.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^ meta.column-name.sql
--                                 ^ keyword.operator.comparison.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.section.group.end.sql
--                                      ^^^ keyword.operator.logical.sql
--                                          ^^^^^^^^ storage.modifier.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                      ^^^^^^^ storage.type.sql
--                                                              ^^^^^^^^^^ storage.modifier.sql
--                                                                         ^ meta.table-name.sql
--                                                                           ^ punctuation.section.group.begin.sql
--                                                                            ^ meta.column-name.sql
--                                                                             ^ punctuation.section.group.end.sql
--                                                                               ^^^^^^^^^ storage.modifier.sql
--                                                                                         ^^^^^^^^ storage.modifier.sql
--                                                                                                  ^^^^^^^^^^ storage.modifier.sql
--                                                                                                            ^ punctuation.section.group.end.sql
--                                                                                                             ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> , <column name> <data type>
--   UNIQUE NULLS NOT DISTINCT , UNIQUE NULLS DISTINCT ( <unique column list> ) )
CREATE TABLE t (a VARCHAR, b INT UNIQUE NULLS NOT DISTINCT, UNIQUE NULLS DISTINCT (a, b));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                           ^^^ storage.type.sql
--                               ^^^^^^ storage.modifier.sql
--                                      ^^^^^ storage.modifier.sql
--                                            ^^^ storage.modifier.sql
--                                                ^^^^^^^^ storage.modifier.sql
--                                                        ^ punctuation.separator.sequence.sql
--                                                          ^^^^^^ storage.modifier.sql
--                                                                 ^^^^^ storage.modifier.sql
--                                                                       ^^^^^^^^ storage.modifier.sql
--                                                                                ^ punctuation.section.group.begin.sql
--                                                                                 ^ meta.column-name.sql
--                                                                                  ^ punctuation.separator.sequence.sql
--                                                                                    ^ meta.column-name.sql
--                                                                                     ^ punctuation.section.group.end.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name list> ) AS <table subquery> WITH DATA
CREATE TABLE t2 (x, y) AS (SELECT a, b FROM t) WITH DATA;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                         ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.group.sql meta.statement.select.sql
--                                           ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                                                      ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^ punctuation.separator.sequence.sql
--                  ^ meta.column-name.sql variable.other.member.declaration.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^ keyword.operator.assignment.as.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                ^ meta.column-name.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^ meta.column-name.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^ meta.table-name.sql
--                                           ^ punctuation.section.group.end.sql
--                                             ^^^^ keyword.other.sql
--                                                  ^^^^ storage.modifier.sql
--                                                      ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> GENERATED ALWAYS AS IDENTITY
--   , <column name> <data type> GENERATED BY DEFAULT AS IDENTITY
--   , <column name> <data type> GENERATED ALWAYS AS ( <value expression> ) )
CREATE TABLE t (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql

    a INTEGER GENERATED ALWAYS AS IDENTITY,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql
--    ^^^^^^^ storage.type.sql
--            ^^^^^^^^^ storage.modifier.sql
--                      ^^^^^^ storage.modifier.sql
--                             ^^ keyword.operator.assignment.as.sql
--                                ^^^^^^^^ storage.modifier.sql
--                                        ^ punctuation.separator.sequence.sql

    b INTEGER GENERATED BY DEFAULT AS IDENTITY,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql
--    ^^^^^^^ storage.type.sql
--            ^^^^^^^^^ storage.modifier.sql
--                      ^^ storage.modifier.sql
--                         ^^^^^^^ storage.modifier.sql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^^^^^^^^ storage.modifier.sql
--                                            ^ punctuation.separator.sequence.sql

    c INTEGER GENERATED ALWAYS AS (a + b)
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql
--    ^^^^^^^ storage.type.sql
--            ^^^^^^^^^ storage.modifier.sql
--                      ^^^^^^ storage.modifier.sql
--                             ^^ keyword.operator.assignment.as.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^ meta.column-name.sql
--                                   ^ keyword.operator.arithmetic.sql
--                                     ^ meta.column-name.sql
--                                      ^ punctuation.section.group.end.sql

);
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql
--^ - meta.statement

-- CREATE TABLE <table name> ( <column definition> , PRIMARY KEY ( <column name list> ) ,
--   CONSTRAINT <constraint name> CHECK ( <search condition> ) )
CREATE TABLE t (a INTEGER, b INTEGER, PRIMARY KEY (a, b), CONSTRAINT ck CHECK (a < b));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                    ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                           ^^^^^^^ storage.type.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^^^^ storage.modifier.sql
--                                            ^^^ storage.modifier.sql
--                                                ^ punctuation.section.group.begin.sql
--                                                 ^ meta.column-name.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^ meta.column-name.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                      ^ punctuation.separator.sequence.sql
--                                                        ^^^^^^^^^^ storage.modifier.sql
--                                                                   ^^ meta.constraint-name.sql
--                                                                      ^^^^^ keyword.other.sql
--                                                                            ^ punctuation.section.group.begin.sql
--                                                                             ^ meta.column-name.sql
--                                                                               ^ keyword.operator.comparison.sql
--                                                                                 ^ meta.column-name.sql
--                                                                                  ^ punctuation.section.group.end.sql
--                                                                                   ^ punctuation.section.group.end.sql
--                                                                                    ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> , FOREIGN KEY ( <referencing column list> )
--   REFERENCES <referenced table and columns> ON UPDATE NO ACTION ON DELETE RESTRICT )
CREATE TABLE t (a INTEGER, FOREIGN KEY (a) REFERENCES u (a) ON UPDATE NO ACTION ON DELETE RESTRICT);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^^^^ storage.modifier.sql
--                                 ^^^ storage.modifier.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^ meta.column-name.sql
--                                       ^ punctuation.section.group.end.sql
--                                         ^^^^^^^^^^ storage.modifier.sql
--                                                    ^ meta.table-name.sql
--                                                      ^ punctuation.section.group.begin.sql
--                                                       ^ meta.column-name.sql
--                                                        ^ punctuation.section.group.end.sql
--                                                          ^^ keyword.other.sql
--                                                             ^^^^^^ keyword.other.sql
--                                                                    ^^ storage.modifier.sql
--                                                                       ^^^^^^ storage.modifier.sql
--                                                                              ^^ keyword.other.sql
--                                                                                 ^^^^^^ keyword.other.sql
--                                                                                        ^^^^^^^^ storage.modifier.sql
--                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> REFERENCES <table name>
--   ON UPDATE SET DEFAULT ON DELETE NO ACTION )
CREATE TABLE t (a INTEGER REFERENCES u ON UPDATE SET DEFAULT ON DELETE NO ACTION);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                        ^^^^^^^^^^ storage.modifier.sql
--                                   ^ meta.table-name.sql
--                                     ^^ keyword.other.sql
--                                        ^^^^^^ keyword.other.sql
--                                               ^^^ keyword.other.sql
--                                                   ^^^^^^^ constant.language.default.sql
--                                                           ^^ keyword.other.sql
--                                                              ^^^^^^ keyword.other.sql
--                                                                     ^^ storage.modifier.sql
--                                                                        ^^^^^^ storage.modifier.sql
--                                                                              ^ punctuation.section.group.end.sql
--                                                                               ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> NOT NULL CONSTRAINT <constraint name>
--   UNIQUE )
CREATE TABLE t (a INTEGER NOT NULL CONSTRAINT u1 UNIQUE);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                      ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^ constant.language.null.sql
--                                 ^^^^^^^^^^ storage.modifier.sql
--                                            ^^ meta.constraint-name.sql
--                                               ^^^^^^ storage.modifier.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                      ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> PRIMARY KEY INITIALLY IMMEDIATE
--   NOT DEFERRABLE ENFORCED )
CREATE TABLE t (b INTEGER PRIMARY KEY INITIALLY IMMEDIATE NOT DEFERRABLE ENFORCED);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                        ^^^^^^^ storage.modifier.sql
--                                ^^^ storage.modifier.sql
--                                    ^^^^^^^^^ storage.modifier.sql
--                                              ^^^^^^^^^ storage.modifier.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^^^^^^^^^^ storage.modifier.sql
--                                                                       ^^^^^^^^ storage.modifier.sql
--                                                                               ^ punctuation.section.group.end.sql
--                                                                                ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> , <column name> <data type> ,
--   PERIOD FOR <application time period name> ( <column name> , <column name> ) )
CREATE TABLE t (s DATE, e DATE, PERIOD FOR p (s, e));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^ storage.type.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^ meta.column-name.sql variable.other.member.declaration.sql
--                        ^^^^ storage.type.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^ storage.modifier.sql
--                                     ^^^ storage.modifier.sql
--                                         ^ entity.name.period.sql
--                                           ^ punctuation.section.group.begin.sql
--                                            ^ meta.column-name.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^ meta.column-name.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.section.group.end.sql
--                                                  ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <character string type> , ... )
CREATE TABLE ty (a CHARACTER(10), b CHAR VARYING(10), c CLOB, e NCHAR(5));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^^^ storage.type.sql
--                          ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                           ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                  ^^^^ storage.type.sql
--                                       ^^^^^^^ storage.type.sql
--                                              ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                               ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                      ^^^^ storage.type.sql
--                                                          ^ punctuation.separator.sequence.sql
--                                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                              ^^^^^ storage.type.sql
--                                                                   ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                                                    ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                     ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                                      ^ punctuation.section.group.end.sql
--                                                                       ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <binary string type> , ... )
CREATE TABLE ty (a BINARY(16), b BINARY VARYING(16), c VARBINARY(16), d BINARY LARGE OBJECT, e BLOB);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^ storage.type.sql
--                       ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                        ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.column-name.sql variable.other.member.declaration.sql
--                               ^^^^^^ storage.type.sql
--                                      ^^^^^^^ storage.type.sql
--                                             ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                              ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                     ^^^^^^^^^ storage.type.sql
--                                                              ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                                               ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                                  ^ punctuation.separator.sequence.sql
--                                                                    ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                      ^^^^^^ storage.type.sql
--                                                                             ^^^^^ storage.type.sql
--                                                                                   ^^^^^^ storage.type.sql
--                                                                                         ^ punctuation.separator.sequence.sql
--                                                                                           ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                             ^^^^ storage.type.sql
--                                                                                                 ^ punctuation.section.group.end.sql
--                                                                                                  ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <exact numeric type> , ... )
CREATE TABLE ty (a NUMERIC(10, 2), b DECIMAL, c DEC(5), d SMALLINT, e INT, f BIGINT);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^ storage.type.sql
--                        ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                         ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ storage.type.sql meta.parens.sql punctuation.separator.sequence.sql
--                             ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^ meta.column-name.sql variable.other.member.declaration.sql
--                                   ^^^^^^^ storage.type.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                              ^^^ storage.type.sql
--                                                 ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                                  ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                   ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                        ^^^^^^^^ storage.type.sql
--                                                                ^ punctuation.separator.sequence.sql
--                                                                  ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                    ^^^ storage.type.sql
--                                                                       ^ punctuation.separator.sequence.sql
--                                                                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                           ^^^^^^ storage.type.sql
--                                                                                 ^ punctuation.section.group.end.sql
--                                                                                  ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <approximate numeric type> , ... ) ,
--   <decimal floating-point type>
CREATE TABLE ty (a FLOAT(24), b REAL, c DOUBLE PRECISION, d DECFLOAT(16));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^ storage.type.sql
--                      ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                       ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                              ^^^^ storage.type.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^ meta.column-name.sql variable.other.member.declaration.sql
--                                      ^^^^^^ storage.type.sql
--                                             ^^^^^^^^^ storage.type.sql
--                                                      ^ punctuation.separator.sequence.sql
--                                                        ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                          ^^^^^^^^ storage.type.sql
--                                                                  ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                                                   ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                     ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                                      ^ punctuation.section.group.end.sql
--                                                                       ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <boolean type> , <datetime type> , ... )
CREATE TABLE ty (a BOOLEAN, b DATE, c TIME(3), d TIMESTAMP WITHOUT TIME ZONE,
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                         ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.without.sql
--                                                                          ^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^ storage.type.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^ meta.column-name.sql variable.other.member.declaration.sql
--                            ^^^^ storage.type.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^ meta.column-name.sql variable.other.member.declaration.sql
--                                    ^^^^ storage.type.sql
--                                        ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                         ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^ meta.column-name.sql variable.other.member.declaration.sql
--                                               ^^^^^^^^^ storage.type.sql
--                                                         ^^^^^^^ keyword.other.sql
--                                                                 ^^^^ storage.modifier.sql
--                                                                      ^^^^ storage.modifier.sql
--                                                                          ^ punctuation.separator.sequence.sql

                 e TIMESTAMP(6) WITH TIME ZONE);
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                              ^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                            ^ meta.statement.create.sql meta.table.sql
--                                             ^ - meta.statement
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^^^ storage.type.sql
--                          ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                           ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                              ^^^^ keyword.other.sql
--                                   ^^^^ storage.modifier.sql
--                                        ^^^^ storage.modifier.sql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <interval type> , <multiset type> , <JSON type> )
CREATE TABLE ty (a INTERVAL YEAR TO MONTH, b INTERVAL SECOND, c INTEGER MULTISET, d JSON);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^^ storage.type.sql
--                          ^^^^ storage.modifier.sql
--                               ^^ storage.modifier.sql
--                                  ^^^^^ storage.modifier.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                                           ^^^^^^^^ storage.type.sql
--                                                    ^^^^^^ storage.modifier.sql
--                                                          ^ punctuation.separator.sequence.sql
--                                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                              ^^^^^^^ storage.type.sql
--                                                                      ^^^^^^^^ storage.type.sql
--                                                                              ^ punctuation.separator.sequence.sql
--                                                                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                  ^^^^ storage.type.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- CREATE LOCAL TEMPORARY TABLE <table name> <table element list> ON COMMIT PRESERVE ROWS
CREATE LOCAL TEMPORARY TABLE tmp (a INTEGER) ON COMMIT PRESERVE ROWS;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                  ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^ keyword.other.ddl.sql
--                     ^^^^^ keyword.other.ddl.sql
--                           ^^^ entity.name.struct.table.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                  ^^^^^^^ storage.type.sql
--                                         ^ punctuation.section.group.end.sql
--                                           ^^ keyword.other.sql
--                                              ^^^^^^ keyword.other.sql
--                                                     ^^^^^^^^ storage.modifier.sql
--                                                              ^^^^ storage.modifier.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- CREATE GLOBAL TEMPORARY TABLE <table name> <table element list> ON COMMIT DELETE ROWS
CREATE GLOBAL TEMPORARY TABLE tmp (a INTEGER) ON COMMIT DELETE ROWS;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                 ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^ keyword.other.ddl.sql
--                      ^^^^^ keyword.other.ddl.sql
--                            ^^^ entity.name.struct.table.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^ meta.column-name.sql variable.other.member.declaration.sql
--                                   ^^^^^^^ storage.type.sql
--                                          ^ punctuation.section.group.end.sql
--                                            ^^ keyword.other.sql
--                                               ^^^^^^ keyword.other.sql
--                                                      ^^^^^^ keyword.other.verb.dml.sql
--                                                             ^^^^ storage.modifier.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- <identity column specification> ::= GENERATED BY DEFAULT AS IDENTITY ( <common sequence generator options> )
CREATE TABLE t (b INTEGER GENERATED BY DEFAULT AS IDENTITY (START WITH 10 INCREMENT BY 5));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                        ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                        ^^^^^^^^^ storage.modifier.sql
--                                  ^^ storage.modifier.sql
--                                     ^^^^^^^ storage.modifier.sql
--                                             ^^ keyword.operator.assignment.as.sql
--                                                ^^^^^^^^ storage.modifier.sql
--                                                         ^ punctuation.section.group.begin.sql
--                                                          ^^^^^ storage.modifier.sql
--                                                                ^^^^ keyword.other.sql
--                                                                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                        ^^^^^^^^^ storage.modifier.sql
--                                                                                  ^^ storage.modifier.sql
--                                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.section.group.end.sql
--                                                                                        ^ punctuation.terminator.statement.sql

-- <references specification> ::= REFERENCES <referenced table and columns> MATCH <match type> <referential triggered action>
CREATE TABLE t (a INTEGER, FOREIGN KEY (a) REFERENCES u (a) MATCH FULL ON DELETE CASCADE);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                       ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^^^^ storage.modifier.sql
--                                 ^^^ storage.modifier.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^ meta.column-name.sql
--                                       ^ punctuation.section.group.end.sql
--                                         ^^^^^^^^^^ storage.modifier.sql
--                                                    ^ meta.table-name.sql
--                                                      ^ punctuation.section.group.begin.sql
--                                                       ^ meta.column-name.sql
--                                                        ^ punctuation.section.group.end.sql
--                                                          ^^^^^ keyword.other.sql
--                                                                ^^^^ storage.modifier.sql
--                                                                     ^^ keyword.other.sql
--                                                                        ^^^^^^ keyword.other.sql
--                                                                               ^^^^^^^ storage.modifier.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- <character large object type> ( <character large object length> ), <interval type> ::= INTERVAL <interval qualifier>
CREATE TABLE t (c CHARACTER LARGE OBJECT(1M), b INTERVAL SECOND(3));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                 ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^^^^ storage.type.sql
--                          ^^^^^ storage.type.sql
--                                ^^^^^^ storage.type.sql
--                                      ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                       ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                              ^^^^^^^^ storage.type.sql
--                                                       ^^^^^^ storage.modifier.sql
--                                                             ^ storage.modifier.sql
--                                                              ^^ storage.modifier.sql
--                                                                ^ punctuation.section.group.end.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- ON COMMIT PRESERVE ROWS (split over lines)
CREATE LOCAL TEMPORARY TABLE tmp (a INTEGER) ON
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.table
--                     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^ keyword.other.ddl.sql
--                     ^^^^^ keyword.other.ddl.sql
--                           ^^^ entity.name.struct.table.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^ meta.column-name.sql variable.other.member.declaration.sql
--                                  ^^^^^^^ storage.type.sql
--                                         ^ punctuation.section.group.end.sql
--                                           ^^ keyword.other.sql
    COMMIT
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^ keyword.other.sql
    PRESERVE
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ storage.modifier.sql
    ROWS;
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^ meta.statement.create.sql meta.table.sql
--      ^ - meta.statement - meta.table
--  ^^^^ storage.modifier.sql
--      ^ punctuation.terminator.statement.sql

-- FOREIGN KEY ... INITIALLY DEFERRED, GENERATED ALWAYS AS ROW START, START WITH (split over lines)
CREATE TABLE t (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
    a INTEGER GENERATED BY DEFAULT AS IDENTITY (START
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql
--    ^^^^^^^ storage.type.sql
--            ^^^^^^^^^ storage.modifier.sql
--                      ^^ storage.modifier.sql
--                         ^^^^^^^ storage.modifier.sql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^^^^^^^^ storage.modifier.sql
--                                             ^ punctuation.section.group.begin.sql
--                                              ^^^^^ storage.modifier.sql
        WITH 1 INCREMENT
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^ keyword.other.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^^^^^^^^^ storage.modifier.sql
        BY 1),
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^ storage.modifier.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.section.group.end.sql
--           ^ punctuation.separator.sequence.sql
    s TIMESTAMP GENERATED ALWAYS AS ROW
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql
--    ^^^^^^^^^ storage.type.sql
--              ^^^^^^^^^ storage.modifier.sql
--                        ^^^^^^ storage.modifier.sql
--                               ^^ keyword.operator.assignment.as.sql
--                                  ^^^ storage.modifier.sql
        START,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^ storage.modifier.sql
--           ^ punctuation.separator.sequence.sql
    FOREIGN
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^ storage.modifier.sql
        KEY (a) REFERENCES u (a) MATCH
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^ storage.modifier.sql
--          ^ punctuation.section.group.begin.sql
--           ^ meta.column-name.sql
--            ^ punctuation.section.group.end.sql
--              ^^^^^^^^^^ storage.modifier.sql
--                         ^ meta.table-name.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^ meta.column-name.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^^^^ keyword.other.sql
        FULL INITIALLY
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^ storage.modifier.sql
--           ^^^^^^^^^ storage.modifier.sql
        DEFERRED
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^ storage.modifier.sql
);
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql
--^ - meta.statement - meta.table

-- CREATE GLOBAL TEMPORARY TABLE <table name> ( <column definition> ) (split over lines)
CREATE GLOBAL
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
TEMPORARY
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^ meta.statement.create.sql
--^^^^^^^ keyword.other.ddl.sql
TABLE t (a INT);
-- <- meta.statement.create.sql meta.table.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--             ^ - meta.statement - meta.table
--^^^ keyword.other.ddl.sql
--    ^ entity.name.struct.table.sql
--      ^ punctuation.section.group.begin.sql
--       ^ meta.column-name.sql variable.other.member.declaration.sql
--         ^^^ storage.type.sql
--            ^ punctuation.section.group.end.sql
--             ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> GENERATED BY DEFAULT AS IDENTITY ,
--   <column name> <data type> REFERENCES <table name> ON DELETE NO ACTION ) (split over lines)
CREATE TABLE t (a INT GENERATED BY
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^^^ storage.modifier.sql
--                              ^^ storage.modifier.sql
DEFAULT AS IDENTITY, b INT REFERENCES u ON DELETE NO
-- <- meta.statement.create.sql meta.table.sql storage.modifier.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^^ storage.modifier.sql
--      ^^ keyword.operator.assignment.as.sql
--         ^^^^^^^^ storage.modifier.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^ meta.column-name.sql variable.other.member.declaration.sql
--                     ^^^ storage.type.sql
--                         ^^^^^^^^^^ storage.modifier.sql
--                                    ^ meta.table-name.sql
--                                      ^^ keyword.other.sql
--                                         ^^^^^^ keyword.other.sql
--                                                ^^ storage.modifier.sql
ACTION);
-- <- meta.statement.create.sql meta.table.sql storage.modifier.sql
--^^^^^ meta.statement.create.sql meta.table.sql
--     ^ - meta.statement - meta.table
--^^^^ storage.modifier.sql
--    ^ punctuation.section.group.end.sql
--     ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> AS ( ( <query expression> ) UNION ( <query expression> ) ) WITH DATA
CREATE TABLE t2 AS ((SELECT a FROM t) UNION (SELECT b FROM u)) WITH DATA;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                  ^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                   ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql meta.statement.select.sql
--                                  ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                                           ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.statement.select.sql meta.statement.select.sql
--                                                          ^ meta.statement.create.sql meta.table.sql meta.statement.select.sql
--                                                           ^^ meta.statement.create.sql meta.table.sql - meta.statement.select - meta.clause.with
--                                                             ^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                                                      ^ - meta.statement - meta.clause.with - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^ meta.column-name.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                  ^ punctuation.section.group.end.sql
--                                    ^^^^^ keyword.other.dml.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^^^^^^ keyword.other.verb.dml.sql
--                                                  ^ meta.column-name.sql
--                                                    ^^^^ keyword.other.dml.sql
--                                                         ^ meta.table-name.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.section.group.end.sql
--                                                             ^^^^ keyword.other.sql
--                                                                  ^^^^ storage.modifier.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <like clause> , <column definition> )
--   <like clause> ::= LIKE <table name> [ { INCLUDING | EXCLUDING } { IDENTITY | DEFAULTS | GENERATION } ... ]
CREATE TABLE t ( LIKE s.u INCLUDING IDENTITY EXCLUDING DEFAULTS INCLUDING GENERATION , a INT ) ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                             ^ - meta.statement - meta.table
--               ^^^^ meta.group.table-columns.sql keyword.other.ddl.sql
--                    ^ meta.table-name.sql
--                      ^ meta.table-name.sql
--                        ^^^^^^^^^ keyword.other.ddl.sql
--                                  ^^^^^^^^ keyword.other.ddl.sql
--                                           ^^^^^^^^^ keyword.other.ddl.sql
--                                                     ^^^^^^^^ keyword.other.ddl.sql
--                                                              ^^^^^^^^^ keyword.other.ddl.sql
--                                                                        ^^^^^^^^^^ keyword.other.ddl.sql
--                                                                                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                       ^^^ storage.type.sql

-- CREATE TABLE <table name> <typed table clause>
--   <typed table clause> ::= OF <path-resolved user-defined type name> [ UNDER <supertable name> ]
--     [ ( <typed table element> [ , ... ] ) ]
--   <typed table element> ::= REF IS <self-referencing column name> [ SYSTEM GENERATED | USER GENERATED | DERIVED ]
--     | <column name> WITH OPTIONS [ SCOPE <table name> ] [ <default clause> ] [ <column constraint> ... ]
--     | <table constraint definition>
CREATE TABLE t OF s.person UNDER super ( REF IS oid SYSTEM GENERATED , a WITH OPTIONS SCOPE u DEFAULT 0 NOT NULL , CONSTRAINT c CHECK ( a > 0 ) ) ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                                                                                ^ - meta.statement - meta.table
--             ^^ keyword.other.ddl.sql
--                ^ support.type.sql
--                  ^^^^^^ support.type.sql
--                         ^^^^^ keyword.other.ddl.sql
--                               ^^^^^ meta.table-name.sql
--                                     ^ meta.group.table-columns.sql punctuation.section.group.begin.sql
--                                       ^^^ meta.group.table-columns.sql keyword.other.ddl.sql
--                                           ^^ keyword.other.ddl.sql
--                                              ^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                  ^^^^^^ storage.modifier.sql
--                                                         ^^^^^^^^^ storage.modifier.sql
--                                                                     ^ meta.group.table-columns.sql meta.column-name.sql - variable.other.member
--                                                                       ^^^^ meta.clause.with.sql keyword.other.sql
--                                                                            ^^^^^^^ meta.clause.with.sql keyword.other.ddl.sql
--                                                                                    ^^^^^ keyword.other.ddl.sql - meta.clause.with
--                                                                                          ^ meta.table-name.sql
--                                                                                            ^^^^^^^ keyword.other.ddl.sql
--                                                                                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                      ^^^ keyword.operator.logical.sql
--                                                                                                          ^^^^ constant.language.null.sql
--                                                                                                                 ^^^^^^^^^^ storage.modifier.sql
--                                                                                                                              ^^^^^ keyword.other.sql
--                                                                                                                                              ^ meta.group.table-columns.sql punctuation.section.group.end.sql

-- CREATE TABLE <table name> OF <path-resolved user-defined type name>
--     ( <table constraint definition> , <table constraint definition> )
CREATE TABLE t OF person ( CHECK ( a > 0 ) , FOREIGN KEY ( a ) REFERENCES u ( b ) ) ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                  ^ - meta.statement - meta.table
--             ^^ keyword.other.ddl.sql
--                         ^^^^^ keyword.other.sql
--                                           ^^^^^^^ storage.modifier.sql
--                                                   ^^^ storage.modifier.sql
--                                                             ^^^^^^^^^^ storage.modifier.sql
--                                                                        ^ meta.table-name.sql

-- ----------------------------------------------------------------------------
-- CREATE TRANSFORM statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSFORM FOR <schema-resolved user-defined type name> <group name>
--   ( <from sql> , <to sql> )
CREATE TRANSFORM FOR t1 g (FROM SQL WITH FUNCTION f1 (t1), TO SQL WITH FUNCTION f2 (integer));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.transform
--^^^^^ meta.statement.create.sql - meta.clause - meta.transform
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.transform.sql - meta.clause
--                                  ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.transform.sql meta.clause.with.sql
--                                                       ^^^^^^^^^ meta.statement.create.sql meta.transform.sql - meta.clause
--                                                                ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.transform.sql meta.clause.with.sql
--                                                                                          ^ meta.statement.create.sql meta.transform.sql - meta.clause.with
--                                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^ support.type.sql
--                      ^ meta.group-name.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^ keyword.other.ddl.sql
--                              ^^^ constant.other.language.sql
--                                  ^^^^ keyword.other.ddl.sql
--                                       ^^^^^^^^ keyword.other.ddl.sql
--                                                ^^ meta.procedure-name.sql
--                                                   ^ punctuation.section.group.begin.sql
--                                                    ^^ support.type.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^^ keyword.other.ddl.sql
--                                                            ^^^ constant.other.language.sql
--                                                                ^^^^ keyword.other.ddl.sql
--                                                                     ^^^^^^^^ keyword.other.ddl.sql
--                                                                              ^^ meta.procedure-name.sql
--                                                                                 ^ punctuation.section.group.begin.sql
--                                                                                  ^^^^^^^ storage.type.sql
--                                                                                         ^ punctuation.section.group.end.sql
--                                                                                          ^ punctuation.section.group.end.sql
--                                                                                           ^ punctuation.terminator.statement.sql

-- CREATE TRANSFORMS FOR <schema-resolved user-defined type name> <group name> ( <to sql> )
CREATE TRANSFORMS FOR t1 g (TO SQL WITH FUNCTION f2);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.transform
--^^^^^ meta.statement.create.sql - meta.transform
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.transform.sql
--                                 ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.transform.sql meta.clause.with.sql
--                                                 ^ meta.statement.create.sql meta.transform.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^ keyword.other.ddl.sql
--                    ^^ support.type.sql
--                       ^ meta.group-name.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^ keyword.other.ddl.sql
--                             ^^^ constant.other.language.sql
--                                 ^^^^ keyword.other.ddl.sql
--                                      ^^^^^^^^ keyword.other.ddl.sql
--                                               ^^ meta.procedure-name.sql
--                                                 ^ punctuation.section.group.end.sql
--                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TRANSLATION statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSLATION <transliteration name> FOR <source character set specification>
--   TO <target character set specification> FROM <existing transliteration name>
CREATE TRANSLATION t FOR a TO b FROM f;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.translation
--^^^^^ meta.statement.create.sql - meta.translation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.translation.sql
--                                    ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^ keyword.other.ddl.sql
--                       ^ meta.other-name.sql
--                         ^^ keyword.other.ddl.sql
--                            ^ meta.other-name.sql
--                              ^^^^ keyword.other.ddl.sql
--                                   ^ meta.other-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- CREATE TRANSLATION <transliteration name> FOR <source character set specification>
--   TO <target character set specification> FROM SPECIFIC FUNCTION <specific name>
CREATE TRANSLATION t FOR a TO b FROM SPECIFIC FUNCTION f;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.translation
--^^^^^ meta.statement.create.sql - meta.translation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.translation.sql
--                                                      ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^ keyword.other.ddl.sql
--                       ^ meta.other-name.sql
--                         ^^ keyword.other.ddl.sql
--                            ^ meta.other-name.sql
--                              ^^^^ keyword.other.ddl.sql
--                                   ^^^^^^^^ keyword.other.ddl.sql
--                                            ^^^^^^^^ keyword.other.ddl.sql
--                                                     ^ meta.procedure-name.sql
--                                                      ^ punctuation.terminator.statement.sql

-- CREATE TRANSLATION <transliteration name> FOR <source character set specification>
--   TO <target character set specification>
--   FROM STATIC METHOD <member name> FOR <user-defined type name>
CREATE TRANSLATION t FOR a TO b FROM STATIC METHOD m FOR u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.translation
--^^^^^ meta.statement.create.sql - meta.translation
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.translation.sql
--                                                        ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^ keyword.other.ddl.sql
--                       ^ meta.other-name.sql
--                         ^^ keyword.other.ddl.sql
--                            ^ meta.other-name.sql
--                              ^^^^ keyword.other.ddl.sql
--                                   ^^^^^^ keyword.other.ddl.sql
--                                          ^^^^^^ keyword.other.ddl.sql
--                                                 ^ meta.procedure-name.sql
--                                                   ^^^ keyword.other.ddl.sql
--                                                       ^ meta.other-name.sql
--                                                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TRIGGER statements
-- ----------------------------------------------------------------------------

-- CREATE TRIGGER <trigger name> BEFORE UPDATE ON <table name> FOR EACH ROW
--   WHEN ( <search condition> ) <triggered SQL statement>
CREATE TRIGGER tr BEFORE UPDATE ON t FOR EACH ROW WHEN (a > 0) DELETE FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                             ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                          ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^ keyword.other.ddl.sql
--                              ^^ keyword.other.sql
--                                 ^ meta.table-name.sql
--                                   ^^^ keyword.other.ddl.sql
--                                       ^^^^ storage.modifier.sql
--                                            ^^^ storage.modifier.sql
--                                                ^^^^ keyword.other.ddl.sql
--                                                     ^ punctuation.section.group.begin.sql
--                                                      ^ meta.column-name.sql
--                                                        ^ keyword.operator.comparison.sql
--                                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                           ^ punctuation.section.group.end.sql
--                                                             ^^^^^^ keyword.other.verb.dml.sql
--                                                                    ^^^^ keyword.other.dml.sql
--                                                                         ^ meta.table-name.sql
--                                                                          ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> AFTER DELETE ON <table name> FOR EACH STATEMENT
--   BEGIN ATOMIC <SQL procedure statement> ; END
CREATE TRIGGER tr AFTER DELETE ON t FOR EACH STATEMENT
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^ keyword.other.ddl.sql
--                                      ^^^^ storage.modifier.sql
--                                           ^^^^^^^^^ storage.modifier.sql

BEGIN ATOMIC INSERT INTO u VALUES (1); END;
-- <- meta.statement.create.sql meta.trigger.sql meta.block.sql keyword.control.flow.begin.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql
--           ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.insert.sql
--                                   ^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql
--                                        ^ - meta.statement
--^^^ keyword.control.flow.begin.sql
--    ^^^^^^ keyword.control.flow.begin.sql
--           ^^^^^^ keyword.other.verb.dml.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ meta.table-name.sql
--                         ^^^^^^ keyword.other.dml.II.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ punctuation.section.group.end.sql
--                                   ^ punctuation.terminator.statement.sql
--                                     ^^^ keyword.control.flow.end.sql
--                                        ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> INSTEAD OF INSERT ON <table name> FOR EACH ROW
--   <triggered SQL statement>
CREATE TRIGGER tr INSTEAD OF INSERT ON v FOR EACH ROW DELETE FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                    ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^^^ keyword.other.ddl.sql
--                        ^^ keyword.other.ddl.sql
--                           ^^^^^^ keyword.other.ddl.sql
--                                  ^^ keyword.other.sql
--                                     ^ meta.table-name.sql
--                                       ^^^ keyword.other.ddl.sql
--                                           ^^^^ storage.modifier.sql
--                                                ^^^ storage.modifier.sql
--                                                    ^^^^^^ keyword.other.verb.dml.sql
--                                                           ^^^^ keyword.other.dml.sql
--                                                                ^ meta.table-name.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> AFTER INSERT ON <table name> <triggered SQL statement>
CREATE TRIGGER tr AFTER INSERT ON t DELETE FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.delete - meta.trigger
--^^^^^ meta.statement.create.sql - meta.statement.delete - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.delete
--                                  ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^^^^ keyword.other.verb.dml.sql
--                                         ^^^^ keyword.other.dml.sql
--                                              ^ meta.table-name.sql
--                                               ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> BEFORE UPDATE OF <trigger column list> ON <table name> <triggered action>
CREATE TRIGGER tr BEFORE UPDATE OF a, b ON t FOR EACH ROW DELETE FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.delete - meta.trigger
--^^^^^ meta.statement.create.sql - meta.statement.delete - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.delete
--                                                        ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^ keyword.other.ddl.sql
--                              ^^ keyword.other.ddl.sql
--                                 ^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^ meta.column-name.sql
--                                      ^^ keyword.other.sql
--                                         ^ meta.table-name.sql
--                                           ^^^ keyword.other.ddl.sql
--                                               ^^^^ storage.modifier.sql
--                                                    ^^^ storage.modifier.sql
--                                                        ^^^^^^ keyword.other.verb.dml.sql
--                                                               ^^^^ keyword.other.dml.sql
--                                                                    ^ meta.table-name.sql
--                                                                     ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> AFTER DELETE ON <table name> REFERENCING <transition table or variable list> <triggered action>
CREATE TRIGGER tr AFTER DELETE ON t REFERENCING OLD ROW AS o NEW TABLE AS n FOR EACH ROW DELETE FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.delete - meta.trigger
--^^^^^ meta.statement.create.sql - meta.statement.delete - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.delete
--                                                                                       ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                                                    ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^^^^^^^^^ keyword.other.ddl.sql
--                                              ^^^ storage.modifier.sql
--                                                  ^^^ storage.modifier.sql
--                                                      ^^ keyword.operator.assignment.as.sql
--                                                         ^ variable.other.sql
--                                                           ^^^ storage.modifier.sql
--                                                               ^^^^^ storage.modifier.sql
--                                                                     ^^ keyword.operator.assignment.as.sql
--                                                                        ^ variable.other.sql
--                                                                          ^^^ keyword.other.ddl.sql
--                                                                              ^^^^ storage.modifier.sql
--                                                                                   ^^^ storage.modifier.sql
--                                                                                       ^^^^^^ keyword.other.verb.dml.sql
--                                                                                              ^^^^ keyword.other.dml.sql
--                                                                                                   ^ meta.table-name.sql
--                                                                                                    ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER ... FOR EACH ROW (split over lines)
CREATE TRIGGER tr AFTER INSERT ON t FOR EACH
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^ keyword.other.ddl.sql
--                                      ^^^^ storage.modifier.sql
    ROW DELETE FROM u;
-- <- meta.statement.create.sql meta.trigger.sql - meta.statement.delete
--^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.delete
--      ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                   ^ - meta.statement
--  ^^^ storage.modifier.sql
--      ^^^^^^ keyword.other.verb.dml.sql
--             ^^^^ keyword.other.dml.sql
--                  ^ meta.table-name.sql
--                   ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> (without trigger action time)
CREATE TRIGGER tr;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--               ^ punctuation.terminator.statement.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^ meta.statement.select.sql
--      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <schema name> . <trigger name> AFTER UPDATE OF <trigger column list>
--   ON <table name> REFERENCING OLD ROW AS <name> NEW ROW AS <name> FOR EACH ROW
--   WHEN ( <search condition> ) <triggered SQL statement>
CREATE TRIGGER s.tr AFTER UPDATE OF a, b ON s.t REFERENCING OLD ROW AS o NEW ROW AS n FOR EACH ROW WHEN (o.a <> n.a) INSERT INTO log VALUES (n.a);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.insert.sql
--                                                                                                                                               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^ entity.name.struct.other.sql
--              ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--               ^^ entity.name.struct.other.sql
--                  ^^^^^ keyword.other.ddl.sql
--                        ^^^^^^ keyword.other.ddl.sql
--                               ^^ keyword.other.ddl.sql
--                                  ^ meta.column-name.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^ meta.column-name.sql
--                                       ^^ keyword.other.sql
--                                          ^ meta.table-name.sql
--                                           ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                            ^ meta.table-name.sql
--                                              ^^^^^^^^^^^ keyword.other.ddl.sql
--                                                          ^^^ storage.modifier.sql
--                                                              ^^^ storage.modifier.sql
--                                                                  ^^ keyword.operator.assignment.as.sql
--                                                                     ^ variable.other.sql
--                                                                       ^^^ storage.modifier.sql
--                                                                           ^^^ storage.modifier.sql
--                                                                               ^^ keyword.operator.assignment.as.sql
--                                                                                  ^ variable.other.sql
--                                                                                    ^^^ keyword.other.ddl.sql
--                                                                                        ^^^^ storage.modifier.sql
--                                                                                             ^^^ storage.modifier.sql
--                                                                                                 ^^^^ keyword.other.ddl.sql
--                                                                                                      ^ meta.group.sql punctuation.section.group.begin.sql
--                                                                                                       ^ meta.group.sql meta.column-name.sql
--                                                                                                        ^ meta.group.sql meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                         ^ meta.group.sql meta.column-name.sql
--                                                                                                           ^^ meta.group.sql keyword.operator.comparison.sql
--                                                                                                              ^ meta.group.sql meta.column-name.sql
--                                                                                                               ^ meta.group.sql meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                ^ meta.group.sql meta.column-name.sql
--                                                                                                                 ^ meta.group.sql punctuation.section.group.end.sql
--                                                                                                                   ^^^^^^ keyword.other.verb.dml.sql
--                                                                                                                          ^^^^ keyword.other.dml.sql
--                                                                                                                               ^^^ meta.table-name.sql
--                                                                                                                                   ^^^^^^ keyword.other.dml.II.sql
--                                                                                                                                          ^ meta.group.sql punctuation.section.group.begin.sql
--                                                                                                                                           ^ meta.group.sql meta.column-name.sql
--                                                                                                                                            ^ meta.group.sql meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                             ^ meta.group.sql meta.column-name.sql
--                                                                                                                                              ^ meta.group.sql punctuation.section.group.end.sql
--                                                                                                                                               ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> AFTER INSERT ON <table name> REFERENCING NEW TABLE AS <name>
--   FOR EACH STATEMENT BEGIN ATOMIC <SQL procedure statement> ; ... END
CREATE TRIGGER tr AFTER INSERT ON t REFERENCING NEW TABLE AS nt FOR EACH STATEMENT BEGIN ATOMIC DELETE FROM u; INSERT INTO u SELECT * FROM nt; END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                                              ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                                                           ^^ meta.statement.create.sql meta.trigger.sql
--                                                                                                             ^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.insert.sql
--                                                                                                                           ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.insert.sql meta.statement.select.sql
--                                                                                                                                           ^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                                                                                                ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^^^^^^^^^ keyword.other.ddl.sql
--                                              ^^^ storage.modifier.sql
--                                                  ^^^^^ storage.modifier.sql
--                                                        ^^ keyword.operator.assignment.as.sql
--                                                           ^^ variable.other.sql
--                                                              ^^^ keyword.other.ddl.sql
--                                                                  ^^^^ storage.modifier.sql
--                                                                       ^^^^^^^^^ storage.modifier.sql
--                                                                                 ^^^^^ meta.block.sql keyword.control.flow.begin.sql
--                                                                                       ^^^^^^ meta.block.sql keyword.control.flow.begin.sql
--                                                                                              ^^^^^^ meta.block.sql keyword.other.verb.dml.sql
--                                                                                                     ^^^^ meta.block.sql keyword.other.dml.sql
--                                                                                                          ^ meta.block.sql meta.table-name.sql
--                                                                                                           ^ meta.block.sql punctuation.terminator.statement.sql
--                                                                                                             ^^^^^^ meta.block.sql keyword.other.verb.dml.sql
--                                                                                                                    ^^^^ meta.block.sql keyword.other.dml.sql
--                                                                                                                         ^ meta.block.sql meta.table-name.sql
--                                                                                                                           ^^^^^^ meta.block.sql keyword.other.verb.dml.sql
--                                                                                                                                  ^ meta.block.sql constant.other.wildcard.asterisk.sql
--                                                                                                                                    ^^^^ meta.block.sql keyword.other.dml.sql
--                                                                                                                                         ^^ meta.block.sql meta.table-name.sql
--                                                                                                                                           ^ meta.block.sql punctuation.terminator.statement.sql
--                                                                                                                                             ^^^ meta.block.sql keyword.control.flow.end.sql
--                                                                                                                                                ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> BEFORE DELETE ON <table name> REFERENCING OLD <name>
--   FOR EACH ROW WHEN ( <search condition> ) <triggered SQL statement>
CREATE TRIGGER tr BEFORE DELETE ON t REFERENCING OLD o FOR EACH ROW WHEN (o.a > 0) SET o.a = 0;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                                 ^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.set.sql
--                                                                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^^^^^^ keyword.other.ddl.sql
--                              ^^ keyword.other.sql
--                                 ^ meta.table-name.sql
--                                   ^^^^^^^^^^^ keyword.other.ddl.sql
--                                               ^^^ storage.modifier.sql
--                                                   ^ variable.other.sql
--                                                     ^^^ keyword.other.ddl.sql
--                                                         ^^^^ storage.modifier.sql
--                                                              ^^^ storage.modifier.sql
--                                                                  ^^^^ keyword.other.ddl.sql
--                                                                       ^ meta.group.sql punctuation.section.group.begin.sql
--                                                                        ^ meta.group.sql meta.column-name.sql
--                                                                         ^ meta.group.sql meta.column-name.sql punctuation.accessor.dot.sql
--                                                                          ^ meta.group.sql meta.column-name.sql
--                                                                            ^ meta.group.sql keyword.operator.comparison.sql
--                                                                              ^ meta.group.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                               ^ meta.group.sql punctuation.section.group.end.sql
--                                                                                 ^^^ keyword.other.verb.session.sql
--                                                                                     ^ variable.other.sql
--                                                                                      ^ variable.other.sql punctuation.accessor.dot.sql
--                                                                                       ^ variable.other.sql
--                                                                                         ^ keyword.operator.assignment.sql
--                                                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- CREATE TRIGGER <trigger name> AFTER DELETE ON <table name> REFERENCING OLD TABLE <name>
--   FOR EACH STATEMENT <triggered SQL statement>
CREATE TRIGGER tr AFTER DELETE ON t REFERENCING OLD TABLE ot FOR EACH STATEMENT DELETE FROM u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                              ^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^^^^ keyword.other.ddl.sql
--                      ^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^^^^^^^^^ keyword.other.ddl.sql
--                                              ^^^ storage.modifier.sql
--                                                  ^^^^^ storage.modifier.sql
--                                                        ^^ variable.other.sql
--                                                           ^^^ keyword.other.ddl.sql
--                                                               ^^^^ storage.modifier.sql
--                                                                    ^^^^^^^^^ storage.modifier.sql
--                                                                              ^^^^^^ keyword.other.verb.dml.sql
--                                                                                     ^^^^ keyword.other.dml.sql
--                                                                                          ^ meta.table-name.sql
--                                                                                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TYPE statements
-- ----------------------------------------------------------------------------

-- CREATE TYPE <schema-resolved user-defined type name>
CREATE TYPE ty;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^ meta.statement.create.sql meta.type.sql
--            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^ entity.name.type.sql
--            ^ punctuation.terminator.statement.sql

-- CREATE TYPE <schema-resolved user-defined type name> AS <predefined type>
CREATE TYPE money AS DECIMAL(10, 2);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^ entity.name.type.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^^^^^ storage.type.sql
--                          ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                           ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ storage.type.sql meta.parens.sql punctuation.separator.sequence.sql
--                               ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                 ^ punctuation.terminator.statement.sql

-- CREATE TYPE <schema-resolved user-defined type name> AS ( <attribute definition> , ... )
CREATE TYPE addr AS (street VARCHAR(20), zip INTEGER);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
--                                                   ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^ entity.name.type.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^^^^^^ meta.column-name.sql
--                          ^^^^^^^ storage.type.sql
--                                 ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                  ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^ meta.column-name.sql
--                                           ^^^^^^^ storage.type.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                   ^ punctuation.terminator.statement.sql

-- CREATE TYPE <user-defined type name> AS <predefined type> FINAL
CREATE TYPE money AS DECIMAL(10, 2) FINAL;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
--                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^ entity.name.type.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^^^^^ storage.type.sql
--                          ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                           ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ storage.type.sql meta.parens.sql punctuation.separator.sequence.sql
--                               ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                  ^^^^^ storage.modifier.sql
--                                       ^ punctuation.terminator.statement.sql

-- CREATE TYPE <user-defined type name> AS <predefined type> NOT FINAL
CREATE TYPE money AS DECIMAL(10, 2) NOT FINAL;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
--                                           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^ entity.name.type.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^^^^^ storage.type.sql
--                          ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                           ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ storage.type.sql meta.parens.sql punctuation.separator.sequence.sql
--                               ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                  ^^^ keyword.operator.logical.sql
--                                      ^^^^^ storage.modifier.sql
--                                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE VIEW <table name> ( <view column list> ) AS <query expression>
--   WITH CASCADED CHECK OPTION
CREATE VIEW v (a, b) AS SELECT a, b FROM t WITH CASCADED CHECK OPTION;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--            ^^^^^^ meta.statement.create.sql meta.view.sql meta.group.table-columns.sql
--                      ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql - meta.clause.with
--                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.clause.with.sql - meta.statement.select
--                                                                   ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^ keyword.other.verb.dml.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ meta.column-name.sql
--                                  ^^^^ keyword.other.dml.sql
--                                       ^ meta.table-name.sql
--                                         ^^^^ keyword.other.sql
--                                              ^^^^^^^^ storage.modifier.sql
--                                                       ^^^^^ storage.modifier.sql
--                                                             ^^^^^^ storage.modifier.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- CREATE VIEW <table name> AS <with clause> <query expression>
CREATE VIEW w AS WITH c AS (SELECT 1 AS x) SELECT x FROM c;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.clause - meta.statement.select - meta.view
--     ^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.clause - meta.statement.select
--               ^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                          ^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                                       ^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                                         ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql - meta.clause
--                                                        ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^ keyword.other.dml.sql
--                    ^ meta.cte-table-name.sql
--                      ^^ keyword.operator.assignment.as.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^^^^^ keyword.other.verb.dml.sql
--                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^^ keyword.operator.assignment.as.sql
--                                      ^ meta.alias.column.sql
--                                       ^ punctuation.section.group.end.sql
--                                         ^^^^^^ keyword.other.verb.dml.sql
--                                                ^ meta.column-name.sql
--                                                  ^^^^ keyword.other.dml.sql
--                                                       ^ meta.table-name.sql
--                                                        ^ punctuation.terminator.statement.sql

-- CREATE VIEW <table name> AS <query expression>
CREATE VIEW v AS SELECT a FROM t;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--               ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                              ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^ keyword.other.verb.dml.sql
--                      ^ meta.column-name.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql
--                              ^ punctuation.terminator.statement.sql

-- CREATE VIEW <table name> ( <view column list> ) AS <query expression> WITH LOCAL CHECK OPTION
CREATE VIEW v (a) AS SELECT a FROM t WITH LOCAL CHECK OPTION;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--                   ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                   ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.clause.with.sql
--                                                          ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.section.group.end.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^ meta.column-name.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                   ^^^^ keyword.other.sql
--                                        ^^^^^ storage.modifier.sql
--                                              ^^^^^ storage.modifier.sql
--                                                    ^^^^^^ storage.modifier.sql
--                                                          ^ punctuation.terminator.statement.sql

-- CREATE VIEW <table name> AS <query expression> WITH CHECK OPTION
CREATE VIEW v AS SELECT a FROM t WITH CHECK OPTION;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--               ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                               ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.clause.with.sql
--                                                ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^ keyword.other.verb.dml.sql
--                      ^ meta.column-name.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql
--                               ^^^^ keyword.other.sql
--                                    ^^^^^ storage.modifier.sql
--                                          ^^^^^^ storage.modifier.sql
--                                                ^ punctuation.terminator.statement.sql

-- CREATE RECURSIVE VIEW <table name> ( <view column list> ) AS <query expression>
CREATE RECURSIVE VIEW v (a) AS SELECT a FROM t;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.view
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--               ^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--                             ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ storage.modifier.sql
--               ^^^^ keyword.other.ddl.sql
--                    ^ entity.name.struct.other.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^ meta.column-name.sql
--                        ^ punctuation.section.group.end.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^ keyword.other.verb.dml.sql
--                                    ^ meta.column-name.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                            ^ punctuation.terminator.statement.sql

-- CREATE VIEW <table name> <referenceable view specification> AS <query expression>
--   <referenceable view specification> ::= OF <path-resolved user-defined type name> [ UNDER <table name> ]
--     [ ( <view element> [ , ... ] ) ]
--   <view element> ::= REF IS <self-referencing column name> [ <reference generation> ]
--     | <column name> WITH OPTIONS <scope clause>
CREATE VIEW v OF person UNDER w ( REF IS oid USER GENERATED , a WITH OPTIONS SCOPE u ) AS SELECT 1 ;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.view
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--                                                                                                 ^ - meta.statement - meta.view
--            ^^ keyword.other.ddl.sql
--               ^^^^^^ support.type.sql
--                      ^^^^^ keyword.other.ddl.sql
--                            ^ meta.table-name.sql
--                                ^^^ keyword.other.ddl.sql
--                                    ^^ keyword.other.ddl.sql
--                                       ^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                           ^^^^ storage.modifier.sql
--                                                ^^^^^^^^^ storage.modifier.sql
--                                                            ^ meta.column-name.sql
--                                                              ^^^^ keyword.other.sql
--                                                                   ^^^^^^^ keyword.other.ddl.sql
--                                                                           ^^^^^ keyword.other.ddl.sql
--                                                                                 ^ meta.table-name.sql
--                                                                                     ^^ keyword.operator.assignment.as.sql
--                                                                                        ^^^^^^ keyword.other.verb.dml.sql

-- ----------------------------------------------------------------------------
-- DECLARE statements
-- ----------------------------------------------------------------------------

-- DECLARE <cursor name> CURSOR FOR <with clause> <query expression>
DECLARE cur CURSOR FOR WITH c AS (SELECT 1) SELECT * FROM c;
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.statement.select - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select - meta.clause.with
--                     ^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql meta.clause.with.sql
--                                ^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                                        ^^ meta.statement.declare.sql meta.statement.select.sql meta.clause.with.sql
--                                          ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql - meta.clause.with
--                                                         ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^^^ variable.other.sql
--          ^^^^^^ storage.type.cursor.sql
--                 ^^^ keyword.other.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.cte-table-name.sql
--                            ^^ keyword.operator.assignment.as.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^^^^^^ keyword.other.verb.dml.sql
--                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^^^^^ keyword.other.verb.dml.sql
--                                                 ^ constant.other.wildcard.asterisk.sql
--                                                   ^^^^ keyword.other.dml.sql
--                                                        ^ meta.table-name.sql
--                                                         ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> CURSOR WITHOUT HOLD WITH RETURN FOR <cursor specification>
DECLARE c CURSOR WITHOUT HOLD WITH RETURN FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.sql
--^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.clause
--               ^^^^^^^^^^^^ meta.statement.declare.sql meta.clause.without.sql
--                           ^ meta.statement.declare.sql - meta.clause
--                            ^^^^^^^^^^^ meta.statement.declare.sql meta.clause.with.sql
--                                       ^^^^^ meta.statement.declare.sql - meta.statement.select - meta.clause
--                                            ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                                           ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^^^^^ keyword.other.sql
--                       ^^^^ storage.modifier.sql
--                            ^^^^ keyword.other.sql
--                                 ^^^^^^ storage.modifier.sql
--                                        ^^^ keyword.other.sql
--                                            ^^^^^^ keyword.other.verb.dml.sql
--                                                   ^ meta.column-name.sql
--                                                     ^^^^ keyword.other.dml.sql
--                                                          ^ meta.table-name.sql
--                                                           ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> CURSOR WITHOUT FOR <cursor specification>  (incomplete WITHOUT clause)
DECLARE c CURSOR WITHOUT FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.sql
--^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.clause.without
--               ^^^^^^^^ meta.statement.declare.sql meta.clause.without.sql
--                       ^^^^ meta.statement.declare.sql - meta.clause.without - meta.statement.select
--                           ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql - meta.clause.without
--                                          ^ - meta.statement - meta.clause.without
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^^^^^ keyword.other.sql
--                       ^^^ keyword.other.sql
--                           ^^^^^^ keyword.other.verb.dml.sql
--                                  ^ meta.column-name.sql
--                                    ^^^^ keyword.other.dml.sql
--                                         ^ meta.table-name.sql
--                                          ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> CURSOR FOR <cursor specification>
DECLARE c CURSOR FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                   ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                  ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^ keyword.other.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^ meta.column-name.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> ASENSITIVE CURSOR FOR <query expression>
DECLARE c ASENSITIVE CURSOR FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                              ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                             ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^^^^^ storage.modifier.sql
--                   ^^^^^^ storage.type.cursor.sql
--                          ^^^ keyword.other.sql
--                              ^^^^^^ keyword.other.verb.dml.sql
--                                     ^ meta.column-name.sql
--                                       ^^^^ keyword.other.dml.sql
--                                            ^ meta.table-name.sql
--                                             ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> INSENSITIVE SCROLL CURSOR WITH HOLD WITHOUT RETURN
--   FOR <cursor specification>
DECLARE c INSENSITIVE SCROLL CURSOR WITH HOLD WITHOUT RETURN FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                  ^^^^^^^^^ meta.statement.declare.sql meta.clause.with.sql
--                                           ^ meta.statement.declare.sql
--                                            ^^^^^^^^^^^^^^ meta.statement.declare.sql meta.clause.without.sql
--                                                          ^^^^^ meta.statement.declare.sql
--                                                               ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                                                              ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^^^^^^ storage.modifier.sql
--                    ^^^^^^ storage.modifier.sql
--                           ^^^^^^ storage.type.cursor.sql
--                                  ^^^^ keyword.other.sql
--                                       ^^^^ storage.modifier.sql
--                                            ^^^^^^^ keyword.other.sql
--                                                    ^^^^^^ storage.modifier.sql
--                                                           ^^^ keyword.other.sql
--                                                               ^^^^^^ keyword.other.verb.dml.sql
--                                                                      ^ meta.column-name.sql
--                                                                        ^^^^ keyword.other.dml.sql
--                                                                             ^ meta.table-name.sql
--                                                                              ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> SENSITIVE NO SCROLL CURSOR FOR <cursor specification>
DECLARE c SENSITIVE NO SCROLL CURSOR FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                       ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                                      ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^^^^ storage.modifier.sql
--                  ^^ storage.modifier.sql
--                     ^^^^^^ storage.modifier.sql
--                            ^^^^^^ storage.type.cursor.sql
--                                   ^^^ keyword.other.sql
--                                       ^^^^^^ keyword.other.verb.dml.sql
--                                              ^ meta.column-name.sql
--                                                ^^^^ keyword.other.dml.sql
--                                                     ^ meta.table-name.sql
--                                                      ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> CURSOR FOR <query expression> FOR UPDATE
DECLARE c CURSOR FOR SELECT a FROM t FOR UPDATE;
-- <- meta.statement.declare.sql keyword.declaration.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                             ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^ keyword.other.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^ meta.column-name.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                   ^^^ keyword.other.dml.sql
--                                       ^^^^^^ keyword.other.dml.sql
--                                             ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> CURSOR FOR <query expression> FOR READ ONLY
DECLARE c CURSOR FOR SELECT a FROM t FOR READ ONLY;
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                                ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^ keyword.other.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^ meta.column-name.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                   ^^^ keyword.other.dml.sql
--                                       ^^^^ keyword.other.dml.sql
--                                            ^^^^ keyword.other.dml.sql
--                                                ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> CURSOR FOR <query expression> FOR UPDATE OF <column name list>
DECLARE c CURSOR FOR SELECT a FROM t FOR UPDATE OF a;
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                                  ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^ keyword.other.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^ meta.column-name.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                   ^^^ keyword.other.dml.sql
--                                       ^^^^^^ keyword.other.dml.sql
--                                              ^^ keyword.other.dml.sql
--                                                 ^ meta.column-name.sql
--                                                  ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> CURSOR FOR ( <query expression> ) UNION ( <query expression> ) ORDER BY <column name>
DECLARE c CURSOR FOR (SELECT a FROM t) UNION (SELECT b FROM u) ORDER BY a;
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                     ^^^^^ keyword.other.dml.sql
--                                                             ^^^^^ keyword.other.dml.sql
--                                                                        ^ - meta.statement

-- DECLARE <cursor name> CURSOR FOR ( <query expression> )
DECLARE c CURSOR FOR (SELECT a FROM t);
-- <- meta.statement.declare.sql keyword.declaration.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select
--                   ^ meta.statement.declare.sql meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--                    ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                   ^ meta.statement.declare.sql meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--                                    ^ - meta.statement
--^^^^^ keyword.declaration.sql
--      ^ variable.other.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^ keyword.other.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^ keyword.other.verb.dml.sql
--                           ^ meta.column-name.sql
--                             ^^^^ keyword.other.dml.sql
--                                  ^ meta.table-name.sql
--                                   ^ punctuation.section.group.end.sql
--                                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DELETE statements
-- ----------------------------------------------------------------------------

-- WITH <query name> AS <table subquery> <delete statement: searched>
WITH c AS (SELECT 1 AS a) DELETE FROM t WHERE a IN (SELECT a FROM c);
-- <- meta.statement.delete.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.select
--^^^^^^^^^ meta.statement.delete.sql meta.clause.with.sql - meta.statement.select
--         ^^^^^^^^^^^^^ meta.statement.delete.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                      ^^ meta.statement.delete.sql meta.clause.with.sql - meta.statement.select
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql - meta.clause - meta.statement.delete meta.statement.delete
--                                                 ^ meta.statement.delete.sql meta.group.sql - meta.clause - meta.statement.select
--                                                  ^^^^^^^^^^^^^^^ meta.statement.delete.sql meta.group.sql meta.statement.select.sql - meta.clause
--                                                                 ^ meta.statement.delete.sql meta.group.sql - meta.clause - meta.statement.select
--                                                                  ^ - meta.statement
--^^ keyword.other.dml.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^^^^ keyword.other.dml.sql

-- WITH <query name> AS <table subquery> <delete statement: searched>  (line breaks)
WITH
-- <- meta.statement.delete.sql meta.clause.with.sql keyword.other.dml.sql
--^^ meta.statement.delete.sql meta.clause.with.sql keyword.other.dml.sql
    c AS (SELECT 1)
-- <- meta.statement.delete.sql meta.clause.with.sql - meta.statement.select
--^^^^^^^^ meta.statement.delete.sql meta.clause.with.sql - meta.statement.select
--        ^^^^^^^^ meta.statement.delete.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                ^ meta.statement.delete.sql meta.clause.with.sql - meta.statement.select
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql - meta.clause - meta.statement.delete meta.statement.delete
--^^^^^^^^^^^ meta.statement.delete.sql - meta.clause - meta.statement.delete meta.statement.delete
--           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql

-- DELETE FROM <target table>
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^ meta.statement.delete.sql
--           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--           ^ punctuation.terminator.statement.sql

-- DELETE FROM <target table> WHERE <search condition>
DELETE FROM t WHERE a = 1;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.dml.sql
--                  ^ meta.column-name.sql
--                    ^ keyword.operator.comparison.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- DELETE FROM <target table> AS <correlation name> WHERE <search condition>
DELETE FROM t AS x WHERE x.a = 1;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^ meta.alias.table.sql
--                 ^^^^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
--                           ^ keyword.operator.comparison.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.terminator.statement.sql

-- DELETE FROM ONLY ( <table name> )
DELETE FROM ONLY (t);
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^ storage.modifier.sql
--               ^ punctuation.section.group.begin.sql
--                ^ meta.table-name.sql
--                 ^ punctuation.section.group.end.sql
--                  ^ punctuation.terminator.statement.sql

-- DELETE FROM <target table> WHERE CURRENT OF <cursor name>
DELETE FROM t WHERE CURRENT OF c;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.dml.sql
--                  ^^^^^^^ keyword.other.dml.sql
--                          ^^ keyword.other.dml.sql
--                             ^ meta.cursor-name.sql
--                              ^ punctuation.terminator.statement.sql

-- DELETE FROM <target table> FOR PORTION OF <application time period name> FROM <point in time 1> TO <point in time 2>
DELETE FROM t FOR PORTION OF p FROM DATE '2024-01-01' TO DATE '2025-01-01';
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.dml.sql
--                ^^^^^^^ keyword.other.dml.sql
--                        ^^ keyword.other.dml.sql
--                           ^ meta.other-name.sql
--                             ^^^^ keyword.operator.comparison.sql
--                                  ^^^^ storage.type.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^^ keyword.operator.comparison.sql
--                                                       ^^^^ storage.type.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                             ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- DELETE FROM <target table> FOR PORTION OF ... WHERE CURRENT OF <cursor name> (split over lines)
DELETE FROM t FOR
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.delete.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.dml.sql
    PORTION
-- <- meta.statement.delete.sql
--^^^^^^^^^ meta.statement.delete.sql
--  ^^^^^^^ keyword.other.dml.sql
    OF p FROM DATE '2024-01-01' TO DATE '2025-01-01' WHERE CURRENT
-- <- meta.statement.delete.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--  ^^ keyword.other.dml.sql
--     ^ meta.other-name.sql
--       ^^^^ keyword.operator.comparison.sql
--            ^^^^ storage.type.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^^^^ storage.type.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                   ^^^^^ keyword.other.dml.sql
--                                                         ^^^^^^^ keyword.other.dml.sql
    OF c;
-- <- meta.statement.delete.sql
--^^^^^^ meta.statement.delete.sql
--      ^ - meta.statement
--  ^^ keyword.other.dml.sql
--     ^ meta.cursor-name.sql
--      ^ punctuation.terminator.statement.sql

-- DELETE FROM <table name> (split over lines)
DELETE
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^ meta.statement.delete.sql
--^^^^ keyword.other.verb.dml.sql
FROM t;
-- <- meta.statement.delete.sql keyword.other.dml.sql
--^^^^ meta.statement.delete.sql
--    ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql
--    ^ punctuation.terminator.statement.sql

-- DELETE FROM <target table> FOR PORTION OF <application time period name>
--   FROM <cast specification> TO <datetime value function>
DELETE FROM t FOR PORTION OF p FROM CAST(d AS DATE) TO LOCALTIMESTAMP;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^ keyword.other.dml.sql
--                ^^^^^^^ keyword.other.dml.sql
--                        ^^ keyword.other.dml.sql
--                           ^ meta.other-name.sql
--                             ^^^^ keyword.operator.comparison.sql
--                                  ^^^^ support.function.sql
--                                      ^ punctuation.section.arguments.begin.sql
--                                       ^ meta.column-name.sql
--                                         ^^ keyword.operator.assignment.as.sql
--                                            ^^^^ storage.type.sql
--                                                ^ punctuation.section.arguments.end.sql
--                                                  ^^ keyword.operator.comparison.sql
--                                                     ^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- DELETE FROM <table name> (unterminated) WITH <query name> AS ( <query expression> ) <query expression>
DELETE FROM t
WITH x AS (SELECT 1) SELECT * FROM x;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.delete
--^^ meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.delete
--  ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.delete
--                   ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause - meta.statement.delete

-- ----------------------------------------------------------------------------
-- DROP ASSERTION statements
-- ----------------------------------------------------------------------------

-- DROP ASSERTION <constraint name> RESTRICT
DROP ASSERTION a RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.assertion
--^^^ meta.statement.drop.sql - meta.assertion
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.assertion.sql
--               ^^^^^^^^ meta.statement.drop.sql - meta.assertion
--                       ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^^^^^ keyword.other.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP CAST statements
-- ----------------------------------------------------------------------------

-- DROP CAST ( <source data type> AS <target data type> ) CASCADE
DROP CAST (t1 AS INTEGER) CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.cast
--^^^ meta.statement.drop.sql - meta.cast
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.cast.sql
--                       ^^^^^^^^ meta.statement.drop.sql - meta.cast
--                               ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^ punctuation.section.group.begin.sql
--         ^^ support.type.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^^ storage.type.sql
--                      ^ punctuation.section.group.end.sql
--                        ^^^^^^^ keyword.other.sql
--                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- DROP CHARACTER SET <character set name>
DROP CHARACTER SET cs;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.character-set
--^^^^^^^^^^^^^ meta.statement.drop.sql - meta.character-set
--             ^^^^^^ meta.statement.drop.sql meta.character-set.sql
--                   ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^^ keyword.other.ddl.sql
--                 ^^ meta.other-name.sql
--                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP COLLATION statements
-- ----------------------------------------------------------------------------

-- DROP COLLATION <collation name> RESTRICT
DROP COLLATION c RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.collation
--^^^ meta.statement.drop.sql - meta.collation
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.collation.sql
--               ^^^^^^^^ meta.statement.drop.sql - meta.collation
--                       ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^^^^^ keyword.other.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP DOMAIN statements
-- ----------------------------------------------------------------------------

-- DROP DOMAIN <domain name> CASCADE
DROP DOMAIN d CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.domain
--^^^ meta.statement.drop.sql - meta.domain
--   ^^^^^^^^^ meta.statement.drop.sql meta.domain.sql
--            ^^^^^^^ meta.statement.drop.sql - meta.domain
--                   ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^ meta.other-name.sql
--            ^^^^^^^ keyword.other.sql
--                   ^ punctuation.terminator.statement.sql

-- DROP DOMAIN <domain name> RESTRICT
DROP DOMAIN d RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.domain
--^^^ meta.statement.drop.sql - meta.domain
--   ^^^^^^^^^ meta.statement.drop.sql meta.domain.sql
--            ^^^^^^^^ meta.statement.drop.sql - meta.domain
--                    ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^ meta.other-name.sql
--            ^^^^^^^^ keyword.other.sql
--                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP FUNCTION statements
-- ----------------------------------------------------------------------------

-- DROP FUNCTION <member name> CASCADE
DROP FUNCTION f CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--             ^^^^^^^^ meta.statement.drop.sql - meta.function
--                     ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^ meta.procedure-name.sql
--              ^^^^^^^ keyword.other.sql
--                     ^ punctuation.terminator.statement.sql

-- DROP FUNCTION <member name> ( <data type> [ , ... ] ) CASCADE
DROP FUNCTION f (INT, VARCHAR(10) ARRAY) CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql - meta.function.parameters
--              ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.parameters.sql
--                                      ^^^^^^^^ meta.statement.drop.sql - meta.function
--                                              ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^ meta.procedure-name.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^ storage.type.sql
--                  ^ punctuation.separator.sequence.sql
--                    ^^^^^^^ storage.type.sql
--                           ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                            ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                ^^^^^ storage.type.sql
--                                     ^ punctuation.section.group.end.sql
--                                       ^^^^^^^ keyword.other.sql
--                                              ^ punctuation.terminator.statement.sql

-- DROP FUNCTION <member name> ( ) RESTRICT
DROP FUNCTION f
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^ meta.procedure-name.sql
  ()
-- <- meta.statement.drop.sql meta.function.sql - meta.function.parameters
--^^ meta.statement.drop.sql meta.function.parameters.sql
--^ punctuation.section.group.begin.sql
-- ^ punctuation.section.group.end.sql
  RESTRICT;
-- <- meta.statement.drop.sql
--^^^^^^^^ meta.statement.drop.sql
--        ^ - meta.statement
--^^^^^^^^ keyword.other.sql
--        ^ punctuation.terminator.statement.sql

-- DROP PROCEDURE <member name> RESTRICT
DROP PROCEDURE p RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--              ^^^^^^^^^ meta.statement.drop.sql - meta.function
--                       ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.procedure-name.sql
--               ^^^^^^^^ keyword.other.sql
--                       ^ punctuation.terminator.statement.sql

-- DROP SPECIFIC FUNCTION <specific name> RESTRICT
DROP SPECIFIC FUNCTION f1 RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^^^^^^^^ meta.statement.drop.sql - meta.function
--            ^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                       ^^^^^^^^^ meta.statement.drop.sql - meta.function
--                                ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^ keyword.other.ddl.sql
--                     ^^ meta.procedure-name.sql
--                        ^^^^^^^^ keyword.other.sql
--                                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- DROP PROPERTY GRAPH <property graph name> RESTRICT
DROP PROPERTY GRAPH g RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^ meta.statement.drop.sql - meta.graph
--            ^^^^^^^^ meta.statement.drop.sql meta.graph.sql
--                    ^^^^^^^^ meta.statement.drop.sql - meta.graph
--                            ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^ meta.other-name.sql
--                    ^^^^^^^^ keyword.other.sql
--                            ^ punctuation.terminator.statement.sql

-- DROP PROPERTY GRAPH <property graph name> CASCADE
DROP PROPERTY GRAPH g CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.graph
--^^^^^^^^^^^^ meta.statement.drop.sql - meta.graph
--            ^^^^^^^^ meta.statement.drop.sql meta.graph.sql
--                    ^^^^^^^ meta.statement.drop.sql - meta.graph
--                           ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^ meta.other-name.sql
--                    ^^^^^^^ keyword.other.sql
--                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP ROLE statements
-- ----------------------------------------------------------------------------

-- DROP ROLE <role name>
DROP ROLE r;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^ meta.statement.drop.sql meta.role.sql
--         ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^ meta.role-name.sql
--         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP ROUTINE statements
-- ----------------------------------------------------------------------------

-- DROP ROUTINE <schema qualified routine name> RESTRICT
DROP ROUTINE r RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--            ^^^^^^^^^ meta.statement.drop.sql - meta.function
--                     ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^ meta.procedure-name.sql
--             ^^^^^^^^ keyword.other.sql
--                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP SCHEMA statements
-- ----------------------------------------------------------------------------

-- DROP SCHEMA <schema name> CASCADE
DROP SCHEMA s CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.schema
--^^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--            ^^^^^^^ meta.statement.drop.sql - meta.schema
--                   ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^ meta.database-name.sql
--            ^^^^^^^ keyword.other.sql
--                   ^ punctuation.terminator.statement.sql

-- DROP SCHEMA <schema name> RESTRICT
DROP SCHEMA s RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.schema
--^^^ meta.statement.drop.sql - meta.schema
--   ^^^^^^^^^ meta.statement.drop.sql meta.schema.sql
--            ^^^^^^^^ meta.statement.drop.sql - meta.schema
--                    ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^ meta.database-name.sql
--            ^^^^^^^^ keyword.other.sql
--                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP SEQUENCE statements
-- ----------------------------------------------------------------------------

-- DROP SEQUENCE <sequence generator name> RESTRICT
DROP SEQUENCE seq RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--                ^^^^^^^^ meta.statement.drop.sql - meta.sequence
--                        ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^^ meta.other-name.sql
--                ^^^^^^^^ keyword.other.sql
--                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

-- DROP TABLE <table name> CASCADE
DROP TABLE t CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^ meta.statement.drop.sql meta.table.sql
--           ^^^^^^^ meta.statement.drop.sql - meta.table
--                  ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.table-name.sql
--           ^^^^^^^ keyword.other.sql
--                  ^ punctuation.terminator.statement.sql

-- DROP TABLE <table name> RESTRICT
DROP TABLE t RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^ meta.statement.drop.sql meta.table.sql
--           ^^^^^^^^ meta.statement.drop.sql - meta.table
--                   ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.table-name.sql
--           ^^^^^^^^ keyword.other.sql
--                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TRANSFORM statements
-- ----------------------------------------------------------------------------

-- DROP TRANSFORM ALL FOR <type name> CASCADE
DROP TRANSFORM ALL FOR t1 CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.transform
--^^^ meta.statement.drop.sql - meta.transform
--   ^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.transform.sql
--                        ^^^^^^^ meta.statement.drop.sql - meta.transform
--                               ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^^ constant.language.sql
--                 ^^^ keyword.other.ddl.sql
--                     ^^ support.type.sql
--                        ^^^^^^^ keyword.other.sql
--                               ^ punctuation.terminator.statement.sql

-- DROP TRANSFORMS <group name> FOR <type name> RESTRICT
DROP TRANSFORMS g FOR t1 RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.transform
--^^^ meta.statement.drop.sql - meta.transform
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.transform.sql
--                       ^^^^^^^^ meta.statement.drop.sql - meta.transform
--                               ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^^ keyword.other.ddl.sql
--              ^ meta.group-name.sql
--                ^^^ keyword.other.ddl.sql
--                    ^^ support.type.sql
--                       ^^^^^^^^ keyword.other.sql
--                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TRANSLATION statements
-- ----------------------------------------------------------------------------

-- DROP TRANSLATION <transliteration name>
DROP TRANSLATION t;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.translation
--^^^ meta.statement.drop.sql - meta.translation
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.translation.sql
--                ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^^^ keyword.other.ddl.sql
--               ^ meta.other-name.sql
--                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TRIGGER statements
-- ----------------------------------------------------------------------------

-- DROP TRIGGER <trigger name>
DROP TRIGGER tr;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--             ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ meta.other-name.sql
--             ^ punctuation.terminator.statement.sql

-- DROP TRIGGER <schema name> . <trigger name>
DROP TRIGGER s.tr;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--               ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^ meta.other-name.sql
--            ^ meta.other-name.sql punctuation.accessor.dot.sql
--             ^^ meta.other-name.sql
--               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TYPE statements
-- ----------------------------------------------------------------------------

-- DROP TYPE <schema-resolved user-defined type name> CASCADE
DROP TYPE ty CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^^ meta.statement.drop.sql meta.type.sql
--           ^^^^^^^ meta.statement.drop.sql - meta.type
--                  ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^ meta.other-name.sql
--           ^^^^^^^ keyword.other.sql
--                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP VIEW statements
-- ----------------------------------------------------------------------------

-- DROP VIEW <table name> RESTRICT
DROP VIEW v RESTRICT;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^ meta.statement.drop.sql meta.view.sql
--          ^^^^^^^^ meta.statement.drop.sql - meta.view
--                  ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^ meta.other-name.sql
--          ^^^^^^^^ keyword.other.sql
--                  ^ punctuation.terminator.statement.sql

-- DROP VIEW <table name> CASCADE
DROP VIEW v CASCADE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^ meta.statement.drop.sql meta.view.sql
--          ^^^^^^^ meta.statement.drop.sql - meta.view
--                 ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^ meta.other-name.sql
--          ^^^^^^^ keyword.other.sql
--                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- EXECUTE statements
-- ----------------------------------------------------------------------------

-- EXECUTE <SQL statement name>
EXECUTE statement ;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^^^^^^ meta.other-name.sql
--                ^ punctuation.terminator.statement.sql

-- EXECUTE <SQL statement name> INTO USING  (clauses without arguments)
EXECUTE any.statement INTO USING ;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^^^^^^^^^^ meta.other-name.sql
--         ^ punctuation.accessor.dot.sql
--                    ^^^^ keyword.other.sql
--                         ^^^^^ keyword.other.sql
--                               ^ punctuation.terminator.statement.sql

-- EXECUTE <SQL statement name> INTO DESCRIPTOR <descriptor name>
--   USING DESCRIPTOR <descriptor name>  (non-reserved words as names)
EXECUTE INTO INTO DESCRIPTOR USING USING DESCRIPTOR USING;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^ meta.other-name.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^^ meta.other-name.sql
--                                 ^^^^^ keyword.other.sql
--                                       ^^^^^^^^^^ keyword.other.ddl.sql
--                                                  ^^^^^ meta.other-name.sql
--                                                       ^ punctuation.terminator.statement.sql

-- EXECUTE <SQL statement name> INTO SQL DESCRIPTOR <descriptor name>
--   USING SQL DESCRIPTOR <descriptor name>
EXECUTE INTO INTO SQL DESCRIPTOR USING USING SQL DESCRIPTOR USING;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^ meta.other-name.sql
--           ^^^^ keyword.other.sql
--                ^^^ keyword.other.ddl.sql
--                    ^^^^^^^^^^ keyword.other.ddl.sql
--                               ^^^^^ meta.other-name.sql
--                                     ^^^^^ keyword.other.sql
--                                           ^^^ keyword.other.ddl.sql
--                                               ^^^^^^^^^^ keyword.other.ddl.sql
--                                                          ^^^^^ meta.other-name.sql
--                                                               ^ punctuation.terminator.statement.sql

-- EXECUTE <SQL statement name> INTO DESCRIPTOR <descriptor name>
--   USING <general value specification>
EXECUTE INTO INTO DESCRIPTOR what USING CURRENT_CATALOG;
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^ meta.other-name.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^ meta.other-name.sql
--                                ^^^^^ keyword.other.sql
--                                      ^^^^^^^^^^^^^^^ constant.language.sql
--                                                     ^ punctuation.terminator.statement.sql

-- EXECUTE <SQL statement name> INTO DESCRIPTOR <descriptor name>
--   USING <current collation specification>
EXECUTE INTO INTO DESCRIPTOR what USING COLLATION FOR ('values');
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^ meta.other-name.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^ meta.other-name.sql
--                                ^^^^^ keyword.other.sql
--                                      ^^^^^^^^^ keyword.other.ddl.sql
--                                                ^^^ keyword.other.sql
--                                                    ^^^^^^^^^^ meta.group.sql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                     ^ punctuation.definition.string.begin.sql
--                                                            ^ punctuation.definition.string.end.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                              ^ punctuation.terminator.statement.sql

-- EXECUTE <SQL statement name> INTO DESCRIPTOR <descriptor name>
--   USING <dynamic parameter specification>
EXECUTE INTO INTO DESCRIPTOR what USING ?;
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^ meta.other-name.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^ meta.other-name.sql
--                                ^^^^^ keyword.other.sql
--                                      ^ constant.other.wildcard.questionmark.sql
--                                       ^ punctuation.terminator.statement.sql

-- EXECUTE <SQL statement name> INTO DESCRIPTOR <descriptor name>
--   USING <host parameter name> INDICATOR <host parameter name>
EXECUTE INTO INTO DESCRIPTOR what USING :host INDICATOR :param;
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^ meta.other-name.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^ meta.other-name.sql
--                                ^^^^^ keyword.other.sql
--                                      ^ punctuation.definition.variable.sql
--                                       ^^^^ variable.other.sql
--                                            ^^^^^^^^^ keyword.other.sql
--                                                      ^ punctuation.definition.variable.sql
--                                                       ^^^^^ variable.other.sql
--                                                            ^ punctuation.terminator.statement.sql

-- EXECUTE <SQL statement name> INTO DESCRIPTOR <descriptor name>
--   USING <identifier> INDICATOR <identifier>  (non-reserved words as names)
EXECUTE INTO INTO DESCRIPTOR what USING sql INDICATOR sql;
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^^^ meta.other-name.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^^^ keyword.other.ddl.sql
--                           ^^^^ meta.other-name.sql
--                                ^^^^^ keyword.other.sql
--                                      ^^^ meta.other-name.sql
--                                          ^^^^^^^^^ keyword.other.sql
--                                                    ^^^ meta.other-name.sql
--                                                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- FETCH statements
-- ----------------------------------------------------------------------------

-- FETCH NEXT FROM <cursor name> INTO <fetch target list>
FETCH NEXT FROM c INTO v1, v2;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                           ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.sql
--         ^^^^ keyword.other.sql
--              ^ meta.cursor-name.sql
--                ^^^^ keyword.other.sql
--                     ^^ variable.other.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^ variable.other.sql
--                           ^ punctuation.terminator.statement.sql

-- FETCH <cursor name> INTO <fetch target list>
FETCH c INTO v;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^ meta.statement.cursor.sql
--            ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^ meta.cursor-name.sql
--      ^^^^ keyword.other.sql
--           ^ variable.other.sql
--            ^ punctuation.terminator.statement.sql

-- FETCH FROM <cursor name> INTO <fetch target list>
FETCH FROM c INTO v;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                 ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.sql
--         ^ meta.cursor-name.sql
--           ^^^^ keyword.other.sql
--                ^ variable.other.sql
--                 ^ punctuation.terminator.statement.sql

-- FETCH PRIOR FROM <cursor name> INTO <fetch target list>
FETCH PRIOR FROM c INTO v;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                       ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^^ keyword.other.sql
--          ^^^^ keyword.other.sql
--               ^ meta.cursor-name.sql
--                 ^^^^ keyword.other.sql
--                      ^ variable.other.sql
--                       ^ punctuation.terminator.statement.sql

-- FETCH FIRST FROM <cursor name> INTO <fetch target list>
FETCH FIRST FROM c INTO v;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                       ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^^ keyword.other.sql
--          ^^^^ keyword.other.sql
--               ^ meta.cursor-name.sql
--                 ^^^^ keyword.other.sql
--                      ^ variable.other.sql
--                       ^ punctuation.terminator.statement.sql

-- FETCH LAST FROM <cursor name> INTO <fetch target list>
FETCH LAST FROM c INTO v;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                      ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.sql
--         ^^^^ keyword.other.sql
--              ^ meta.cursor-name.sql
--                ^^^^ keyword.other.sql
--                     ^ variable.other.sql
--                      ^ punctuation.terminator.statement.sql

-- FETCH ABSOLUTE <simple value specification> FROM <cursor name> INTO <fetch target list>
FETCH ABSOLUTE 5 FROM c INTO v;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                            ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^^^^^ keyword.other.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^^^^ keyword.other.sql
--                    ^ meta.cursor-name.sql
--                      ^^^^ keyword.other.sql
--                           ^ variable.other.sql
--                            ^ punctuation.terminator.statement.sql

-- FETCH RELATIVE <simple value specification> FROM <cursor name> INTO <fetch target list>
FETCH RELATIVE -1 FROM c INTO v;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                             ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^^^^^ keyword.other.sql
--             ^ keyword.operator.arithmetic.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^^^^ keyword.other.sql
--                     ^ meta.cursor-name.sql
--                       ^^^^ keyword.other.sql
--                            ^ variable.other.sql
--                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- GRANT statements
-- ----------------------------------------------------------------------------

-- GRANT <role granted> TO <grantee> WITH ADMIN OPTION
GRANT r TO u WITH ADMIN OPTION;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^ meta.statement.grant.sql - meta.clause
--           ^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                            ^ - meta.statement - meta.clause.with
--^^^ keyword.other.verb.dcl.sql
--    ^ meta.other-name.sql
--      ^^ keyword.context.sql
--         ^ meta.role-name.sql
--           ^^^^ keyword.other.sql
--                ^^^^^ storage.modifier.sql
--                      ^^^^^^ storage.modifier.sql
--                            ^ punctuation.terminator.statement.sql

-- GRANT SELECT , UPDATE ( <privilege column list> ) ON TABLE <table name> TO PUBLIC
GRANT SELECT, UPDATE (a) ON TABLE t TO PUBLIC;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                           ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--          ^ punctuation.separator.sequence.sql
--            ^^^^^^ keyword.other.verb.dml.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^ meta.column-name.sql
--                     ^ punctuation.section.group.end.sql
--                       ^^ keyword.other.sql
--                          ^^^^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^ keyword.context.sql
--                                     ^^^^^^ constant.language.public.sql
--                                           ^ punctuation.terminator.statement.sql

-- GRANT EXECUTE ON SPECIFIC FUNCTION <specific name> TO <grantee>
GRANT EXECUTE ON SPECIFIC FUNCTION f1 TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                        ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ keyword.other.verb.control.sql
--            ^^ keyword.other.sql
--               ^^^^^^^^ keyword.other.sql
--                        ^^^^^^^^ keyword.other.sql
--                                 ^^ meta.other-name.sql
--                                    ^^ keyword.context.sql
--                                       ^ meta.role-name.sql
--                                        ^ punctuation.terminator.statement.sql

-- GRANT ALL PRIVILEGES ON <table name> TO <grantee> WITH GRANT OPTION
GRANT ALL PRIVILEGES ON t TO u WITH GRANT OPTION;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                             ^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                              ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^ constant.language.sql
--        ^^^^^^^^^^ constant.language.sql
--                   ^^ keyword.other.sql
--                      ^ meta.table-name.sql
--                        ^^ keyword.context.sql
--                           ^ meta.role-name.sql
--                             ^^^^ keyword.other.sql
--                                  ^^^^^ storage.modifier.sql
--                                        ^^^^^^ storage.modifier.sql
--                                              ^ punctuation.terminator.statement.sql

-- GRANT INSERT ( <privilege column list> ) , DELETE ON TABLE <table name> TO <grantee>
GRANT INSERT (a, b), DELETE ON TABLE t TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                         ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^ punctuation.section.group.begin.sql
--            ^ meta.column-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^ meta.column-name.sql
--                ^ punctuation.section.group.end.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^^ keyword.other.sql
--                             ^^^^^ keyword.other.sql
--                                   ^ meta.table-name.sql
--                                     ^^ keyword.context.sql
--                                        ^ meta.role-name.sql
--                                         ^ punctuation.terminator.statement.sql

-- GRANT <role granted> , <role granted> TO <grantee>
GRANT r1, r2 TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^ meta.statement.grant.sql
--               ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^ meta.other-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^^ meta.other-name.sql
--           ^^ keyword.context.sql
--              ^ meta.role-name.sql
--               ^ punctuation.terminator.statement.sql

-- GRANT ALL PRIVILEGES ON <object name> TO <grantee> , <grantee>
GRANT ALL PRIVILEGES ON t TO u1, u2;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                 ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^ constant.language.sql
--        ^^^^^^^^^^ constant.language.sql
--                   ^^ keyword.other.sql
--                      ^ meta.table-name.sql
--                        ^^ keyword.context.sql
--                           ^^ meta.role-name.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^ meta.role-name.sql
--                                 ^ punctuation.terminator.statement.sql

-- GRANT USAGE ON DOMAIN <domain name> TO <grantee>
GRANT USAGE ON DOMAIN d TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                          ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^ constant.language.sql
--          ^^ keyword.other.sql
--             ^^^^^^ keyword.other.sql
--                    ^ meta.other-name.sql
--                      ^^ keyword.context.sql
--                         ^ meta.role-name.sql
--                          ^ punctuation.terminator.statement.sql

-- GRANT REFERENCES ON <object name> TO PUBLIC
GRANT REFERENCES ON t TO u, PUBLIC;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^^^^^ constant.language.sql
--               ^^ keyword.other.sql
--                  ^ meta.table-name.sql
--                    ^^ keyword.context.sql
--                       ^ meta.role-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^^^^^ constant.language.public.sql
--                                ^ punctuation.terminator.statement.sql

-- GRANT <role granted> , <role granted> TO <grantee> GRANTED BY <grantor>
GRANT r1, r2 TO u GRANTED BY CURRENT_USER;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                       ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^ meta.other-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^^ meta.other-name.sql
--           ^^ keyword.context.sql
--              ^ meta.role-name.sql
--                ^^^^^^^ keyword.other.sql
--                        ^^ keyword.other.sql
--                           ^^^^^^^^^^^^ support.function.user.sql
--                                       ^ punctuation.terminator.statement.sql

-- GRANT <role granted> TO <grantee> GRANTED BY <grantor> (split over lines)
GRANT r TO u GRANTED
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--^^^ keyword.other.verb.dcl.sql
--    ^ meta.other-name.sql
--      ^^ keyword.context.sql
--         ^ meta.role-name.sql
--           ^^^^^^^ keyword.other.sql
    BY CURRENT_USER;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                 ^ - meta.statement
--  ^^ keyword.other.sql
--     ^^^^^^^^^^^^ support.function.user.sql
--                 ^ punctuation.terminator.statement.sql

-- GRANT ALL PRIVILEGES ON <table name> TO <grantee> WITH GRANT OPTION (split over lines)
GRANT ALL
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^ meta.statement.grant.sql
--^^^ keyword.other.verb.dcl.sql
--    ^^^ constant.language.sql
PRIVILEGES ON t TO u WITH GRANT
-- <- meta.statement.grant.sql constant.language.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.clause.with
--                   ^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--^^^^^^^^ constant.language.sql
--         ^^ keyword.other.sql
--            ^ meta.table-name.sql
--              ^^ keyword.context.sql
--                 ^ meta.role-name.sql
--                   ^^^^ keyword.other.sql
--                        ^^^^^ storage.modifier.sql
OPTION;
-- <- meta.statement.grant.sql meta.clause.with.sql storage.modifier.sql
--^^^^ meta.statement.grant.sql meta.clause.with.sql
--    ^ - meta.statement - meta.clause.with
--^^^^ storage.modifier.sql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

-- INSERT INTO <insertion target> <query expression>
INSERT INTO t SELECT * FROM u;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql - meta.statement.select
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.select
--            ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql - meta.statement.select meta.statement.select
--                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.verb.dml.sql
--                   ^ constant.other.wildcard.asterisk.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.table-name.sql
--                           ^ punctuation.terminator.statement.sql

-- INSERT INTO <insertion target> <query expression> WHERE <in predicate>
INSERT INTO t SELECT * FROM u WHERE a IN (SELECT a FROM v);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql - meta.statement.select
--^^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.select
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql - meta.statement.select meta.statement.select
--                                        ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                       ^ meta.statement.insert.sql meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.verb.dml.sql
--                   ^ constant.other.wildcard.asterisk.sql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.table-name.sql
--                            ^^^^^ keyword.other.dml.sql
--                                  ^ meta.column-name.sql
--                                    ^^ keyword.operator.comparison.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^^^^^^ keyword.other.verb.dml.sql
--                                               ^ meta.column-name.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                      ^ meta.table-name.sql
--                                                       ^ punctuation.section.group.end.sql
--                                                        ^ punctuation.terminator.statement.sql

-- INSERT INTO <insertion target> VALUES ( <row value expression> ) , ( <row value expression> )
INSERT INTO t VALUES (1, 'a'), (2, 'b');
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.insert meta.statement.insert
--                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^ keyword.other.dml.II.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.section.group.end.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ meta.string.sql string.quoted.single.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                    ^ punctuation.section.group.end.sql
--                                     ^ punctuation.terminator.statement.sql

-- INSERT INTO <insertion target> DEFAULT VALUES
INSERT INTO t DEFAULT VALUES;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^^ keyword.other.dml.II.sql
--                    ^^^^^^ keyword.other.dml.II.sql
--                          ^ punctuation.terminator.statement.sql

-- INSERT INTO <insertion target> ( <insert column list> ) <query expression>
INSERT INTO t (a) SELECT a FROM u;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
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

-- INSERT INTO <insertion target> ( <insert column list> ) VALUES <contextually typed row value constructor>
INSERT INTO t (a, b) VALUES (1, DEFAULT);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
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
--                              ^^^^^^^ constant.language.default.sql
--                                     ^ punctuation.section.group.end.sql
--                                      ^ punctuation.terminator.statement.sql

-- INSERT INTO <insertion target> ( <insert column list> ) OVERRIDING SYSTEM VALUE <contextually typed table value constructor>
INSERT INTO t (id) OVERRIDING SYSTEM VALUE VALUES (1);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^ punctuation.section.group.begin.sql
--             ^^ meta.column-name.sql
--               ^ punctuation.section.group.end.sql
--                 ^^^^^^^^^^ keyword.other.dml.sql
--                            ^^^^^^ storage.modifier.sql
--                                   ^^^^^ storage.modifier.sql
--                                         ^^^^^^ keyword.other.dml.II.sql
--                                                ^ punctuation.section.group.begin.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                   ^ punctuation.terminator.statement.sql

-- INSERT INTO <insertion target> ( <insert column list> ) OVERRIDING USER VALUE <query expression>
INSERT INTO t (id) OVERRIDING USER VALUE SELECT a FROM u;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.select
--                                       ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                                                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^ punctuation.section.group.begin.sql
--             ^^ meta.column-name.sql
--               ^ punctuation.section.group.end.sql
--                 ^^^^^^^^^^ keyword.other.dml.sql
--                            ^^^^ storage.modifier.sql
--                                 ^^^^^ storage.modifier.sql
--                                       ^^^^^^ keyword.other.verb.dml.sql
--                                              ^ meta.column-name.sql
--                                                ^^^^ keyword.other.dml.sql
--                                                     ^ meta.table-name.sql
--                                                      ^ punctuation.terminator.statement.sql

-- INSERT INTO ... OVERRIDING SYSTEM VALUE (split over lines)
INSERT INTO t (id) OVERRIDING
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^ punctuation.section.group.begin.sql
--             ^^ meta.column-name.sql
--               ^ punctuation.section.group.end.sql
--                 ^^^^^^^^^^ keyword.other.dml.sql
    SYSTEM
-- <- meta.statement.insert.sql
--^^^^^^^^ meta.statement.insert.sql
--  ^^^^^^ storage.modifier.sql
    VALUE VALUES (1);
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                  ^ - meta.statement
--  ^^^^^ storage.modifier.sql
--        ^^^^^^ keyword.other.dml.II.sql
--               ^ punctuation.section.group.begin.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.section.group.end.sql
--                  ^ punctuation.terminator.statement.sql

-- INSERT <comment> INTO <table name> VALUES ( <value> )
insert /*+ SET_VAR(foreign_key_checks=OFF) */ into t2 values(2);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.block.sql
--     ^^ punctuation.definition.comment.begin.sql
--                                         ^^ punctuation.definition.comment.end.sql
--                                            ^^^^ keyword.other.dml.sql
--                                                 ^^ meta.table-name.sql
--                                                    ^^^^^^ keyword.other.dml.II.sql
--                                                          ^ punctuation.section.group.begin.sql
--                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                            ^ punctuation.section.group.end.sql
--                                                             ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> VALUES ( <value> ) (split over lines)
INSERT
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
INTO t2 VALUES(2);
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.insert.sql
--               ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^ meta.table-name.sql
--      ^^^^^^ keyword.other.dml.II.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.section.group.end.sql
--               ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> DEFAULT VALUES (split over lines)
INSERT INTO t DEFAULT
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^^ keyword.other.dml.II.sql
VALUES;
-- <- meta.statement.insert.sql keyword.other.dml.II.sql
--^^^^ meta.statement.insert.sql
--    ^ - meta.statement
--^^^^ keyword.other.dml.II.sql
--    ^ punctuation.terminator.statement.sql

-- INSERT INTO <table name> VALUES ( <value> ) (unterminated) WITH <query name> AS ( <query expression> ) <query expression>
INSERT INTO t VALUES (1)
WITH x AS (SELECT 1) SELECT * FROM x;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.insert
--^^ meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.insert
--  ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.insert
--                   ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause - meta.statement.insert

-- INSERT INTO <table name> WITH <query name> AS ( <query expression> ) <query expression>
INSERT INTO t WITH x AS (SELECT 1) SELECT * FROM x;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--            ^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql meta.clause.with.sql
--                                 ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql - meta.clause

-- ----------------------------------------------------------------------------
-- MERGE statements
-- ----------------------------------------------------------------------------

-- WITH <query name> AS <table subquery> <merge statement>
WITH c AS (SELECT 1 AS a) MERGE INTO t USING c ON t.a = c.a WHEN MATCHED THEN DELETE;
-- <- meta.statement.merge.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.select
--^^^^^^^^^ meta.statement.merge.sql meta.clause.with.sql - meta.statement.select
--         ^^^^^^^^^^^^^ meta.statement.merge.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                      ^^ meta.statement.merge.sql meta.clause.with.sql - meta.statement.select
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.clause - meta.statement.merge meta.statement.merge
--                                                                                  ^ - meta.statement
--^^ keyword.other.dml.sql
--                        ^^^^^ keyword.other.verb.dml.sql
--                              ^^^^ keyword.other.dml.sql

-- MERGE INTO <target table> AS <merge correlation name> USING <table reference>
--   ON <search condition>
--   WHEN MATCHED AND <search condition> THEN UPDATE SET <set clause list>
--   WHEN NOT MATCHED THEN INSERT ( <insert column list> ) VALUES <merge insert value list>
MERGE INTO t AS tgt USING s ON tgt.id = s.id WHEN MATCHED AND s.x > 0 THEN UPDATE SET a = s.a WHEN NOT MATCHED THEN INSERT (id, a) VALUES (s.id, s.a);
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                                                                                                                   ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--           ^^ keyword.operator.assignment.as.sql
--              ^^^ meta.alias.table.sql
--                  ^^^^^ keyword.other.dml.sql
--                        ^ meta.table-name.sql
--                          ^^ keyword.control.conditional.sql
--                             ^^^ meta.column-name.sql
--                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                 ^^ meta.column-name.sql
--                                    ^ keyword.operator.comparison.sql
--                                      ^ meta.column-name.sql
--                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                        ^^ meta.column-name.sql
--                                           ^^^^ keyword.control.conditional.sql
--                                                ^^^^^^^ keyword.control.conditional.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^ meta.column-name.sql
--                                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                              ^ meta.column-name.sql
--                                                                ^ keyword.operator.comparison.sql
--                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                    ^^^^ keyword.control.conditional.sql
--                                                                         ^^^^^^ keyword.other.dml.sql
--                                                                                ^^^ keyword.other.dml.sql
--                                                                                    ^ meta.column-name.sql
--                                                                                      ^ keyword.operator.assignment.sql
--                                                                                        ^ meta.column-name.sql
--                                                                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                          ^ meta.column-name.sql
--                                                                                            ^^^^ keyword.control.conditional.sql
--                                                                                                 ^^^ keyword.control.conditional.sql
--                                                                                                     ^^^^^^^ keyword.control.conditional.sql
--                                                                                                             ^^^^ keyword.control.conditional.sql
--                                                                                                                  ^^^^^^ keyword.other.dml.sql
--                                                                                                                         ^ punctuation.section.group.begin.sql
--                                                                                                                          ^^ meta.column-name.sql
--                                                                                                                            ^ punctuation.separator.sequence.sql
--                                                                                                                              ^ meta.column-name.sql
--                                                                                                                               ^ punctuation.section.group.end.sql
--                                                                                                                                 ^^^^^^ keyword.other.dml.II.sql
--                                                                                                                                        ^ punctuation.section.group.begin.sql
--                                                                                                                                         ^ meta.column-name.sql
--                                                                                                                                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                           ^^ meta.column-name.sql
--                                                                                                                                             ^ punctuation.separator.sequence.sql
--                                                                                                                                               ^ meta.column-name.sql
--                                                                                                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                                 ^ meta.column-name.sql
--                                                                                                                                                  ^ punctuation.section.group.end.sql
--                                                                                                                                                   ^ punctuation.terminator.statement.sql

-- MERGE INTO <target table> USING <table reference> ON <search condition>
--   WHEN MATCHED THEN DELETE
MERGE INTO t USING s ON t.id = s.id WHEN MATCHED THEN DELETE;
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                          ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--           ^^^^^ keyword.other.dml.sql
--                 ^ meta.table-name.sql
--                   ^^ keyword.control.conditional.sql
--                      ^ meta.column-name.sql
--                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                        ^^ meta.column-name.sql
--                           ^ keyword.operator.comparison.sql
--                             ^ meta.column-name.sql
--                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                               ^^ meta.column-name.sql
--                                  ^^^^ keyword.control.conditional.sql
--                                       ^^^^^^^ keyword.control.conditional.sql
--                                               ^^^^ keyword.control.conditional.sql
--                                                    ^^^^^^ keyword.other.dml.sql
--                                                          ^ punctuation.terminator.statement.sql

-- MERGE INTO <target table> <merge correlation name> USING <table reference> ON <search condition>
--   WHEN NOT MATCHED AND <search condition> THEN INSERT VALUES ( <merge insert value list> )
MERGE INTO t x USING s ON x.id = s.id WHEN NOT MATCHED AND s.a > 0 THEN INSERT VALUES (s.id);
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                                                          ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--           ^ meta.alias.table.sql
--             ^^^^^ keyword.other.dml.sql
--                   ^ meta.table-name.sql
--                     ^^ keyword.control.conditional.sql
--                        ^ meta.column-name.sql
--                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                          ^^ meta.column-name.sql
--                             ^ keyword.operator.comparison.sql
--                               ^ meta.column-name.sql
--                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                 ^^ meta.column-name.sql
--                                    ^^^^ keyword.control.conditional.sql
--                                         ^^^ keyword.control.conditional.sql
--                                             ^^^^^^^ keyword.control.conditional.sql
--                                                     ^^^ keyword.operator.logical.sql
--                                                         ^ meta.column-name.sql
--                                                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                           ^ meta.column-name.sql
--                                                             ^ keyword.operator.comparison.sql
--                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^^^^ keyword.control.conditional.sql
--                                                                      ^^^^^^ keyword.other.dml.sql
--                                                                             ^^^^^^ keyword.other.dml.II.sql
--                                                                                    ^ punctuation.section.group.begin.sql
--                                                                                     ^ meta.column-name.sql
--                                                                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                       ^^ meta.column-name.sql
--                                                                                         ^ punctuation.section.group.end.sql
--                                                                                          ^ punctuation.terminator.statement.sql

-- MERGE INTO <table name> USING <table name> ON <search condition>
--   WHEN NOT MATCHED THEN INSERT VALUES ( <value> ) (split over lines)
MERGE
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
INTO t USING s ON t.a = s.a WHEN
-- <- meta.statement.merge.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql
--     ^^^^^ keyword.other.dml.sql
--           ^ meta.table-name.sql
--             ^^ keyword.control.conditional.sql
--                ^ meta.column-name.sql
--                 ^ meta.column-name.sql punctuation.accessor.dot.sql
--                  ^ meta.column-name.sql
--                    ^ keyword.operator.comparison.sql
--                      ^ meta.column-name.sql
--                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                        ^ meta.column-name.sql
--                          ^^^^ keyword.control.conditional.sql
NOT
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^ meta.statement.merge.sql
--^ keyword.control.conditional.sql
MATCHED THEN INSERT VALUES (1);
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                            ^ - meta.statement
--^^^^^ keyword.control.conditional.sql
--      ^^^^ keyword.control.conditional.sql
--           ^^^^^^ keyword.other.dml.sql
--                  ^^^^^^ keyword.other.dml.II.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.section.group.end.sql
--                            ^ punctuation.terminator.statement.sql

-- MERGE INTO <target table> USING <table reference> ON <search condition>
--   WHEN MATCHED THEN DELETE (without terminator, ends before the next statement)
MERGE INTO t USING s ON t.id = s.id WHEN MATCHED THEN DELETE
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--           ^^^^^ keyword.other.dml.sql
--                 ^ meta.table-name.sql
--                   ^^ keyword.control.conditional.sql
--                      ^ meta.column-name.sql
--                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                        ^^ meta.column-name.sql
--                           ^ keyword.operator.comparison.sql
--                             ^ meta.column-name.sql
--                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                               ^^ meta.column-name.sql
--                                  ^^^^ keyword.control.conditional.sql
--                                       ^^^^^^^ keyword.control.conditional.sql
--                                               ^^^^ keyword.control.conditional.sql
--                                                    ^^^^^^ keyword.other.dml.sql
CREATE TABLE x (a INT);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table - meta.statement.merge
--^^^^^ meta.statement.create.sql - meta.table - meta.statement.merge
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.merge
--                    ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                    ^ punctuation.terminator.statement.sql

-- MERGE INTO <target table> USING <table reference> ON <search condition>
--   WHEN NOT MATCHED THEN INSERT ( <insert column list> ) OVERRIDING SYSTEM VALUE
--   VALUES ( <value expression> , DEFAULT )
MERGE INTO t USING s ON t.a = s.a
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--           ^^^^^ keyword.other.dml.sql
--                 ^ meta.table-name.sql
--                   ^^ keyword.control.conditional.sql
--                      ^ meta.column-name.sql
--                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                        ^ meta.column-name.sql
--                          ^ keyword.operator.comparison.sql
--                            ^ meta.column-name.sql
--                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                              ^ meta.column-name.sql
WHEN NOT MATCHED THEN INSERT (a, b) OVERRIDING SYSTEM VALUE VALUES (s.a, DEFAULT);
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                                               ^ - meta.statement
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^^^ keyword.control.conditional.sql
--                    ^^^^^^ keyword.other.dml.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^ meta.column-name.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ meta.column-name.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^^^^^^^^^ keyword.other.dml.sql
--                                             ^^^^^^ storage.modifier.sql
--                                                    ^^^^^ storage.modifier.sql
--                                                          ^^^^^^ keyword.other.dml.II.sql
--                                                                 ^ punctuation.section.group.begin.sql
--                                                                  ^ meta.column-name.sql
--                                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                    ^ meta.column-name.sql
--                                                                     ^ punctuation.separator.sequence.sql
--                                                                       ^^^^^^^ constant.language.default.sql
--                                                                              ^ punctuation.section.group.end.sql
--                                                                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- OPEN statements
-- ----------------------------------------------------------------------------

-- OPEN <cursor name>
OPEN c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^ meta.statement.cursor.sql
--    ^ - meta.statement
--^^ keyword.other.verb.dml.sql
--   ^ meta.cursor-name.sql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- RELEASE statements
-- ----------------------------------------------------------------------------

-- RELEASE SAVEPOINT <savepoint specifier>
RELEASE SAVEPOINT sp;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                  ^ - meta.statement
--^^^^^ keyword.other.verb.tcl.sql
--      ^^^^^^^^^ keyword.other.luw.sql
--                ^^ meta.savepoint-name.sql
--                  ^ punctuation.terminator.statement.sql

-- RELEASE SAVEPOINT <savepoint name> (split over lines)
RELEASE
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^ meta.statement.transaction.sql
--^^^^^ keyword.other.verb.tcl.sql
SAVEPOINT sp;
-- <- meta.statement.transaction.sql keyword.other.luw.sql
--^^^^^^^^^^ meta.statement.transaction.sql
--          ^ - meta.statement
--^^^^^^^ keyword.other.luw.sql
--        ^^ meta.savepoint-name.sql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- REVOKE statements
-- ----------------------------------------------------------------------------

-- REVOKE GRANT OPTION FOR <privileges> FROM <grantee> CASCADE
REVOKE GRANT OPTION FOR SELECT ON t FROM u CASCADE;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                                ^ - meta.statement
--^^^^ keyword.other.verb.dcl.sql
--     ^^^^^ keyword.other.sql
--           ^^^^^^ keyword.other.sql
--                  ^^^ keyword.other.sql
--                      ^^^^^^ keyword.other.verb.dml.sql
--                             ^^ keyword.other.sql
--                                ^ meta.table-name.sql
--                                  ^^^^ keyword.context.sql
--                                       ^ meta.role-name.sql
--                                         ^^^^^^^ keyword.other.sql
--                                                ^ punctuation.terminator.statement.sql

-- REVOKE <privileges> FROM <grantee> RESTRICT
REVOKE SELECT ON t FROM u RESTRICT;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                ^ - meta.statement
--^^^^ keyword.other.verb.dcl.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^^ keyword.other.sql
--               ^ meta.table-name.sql
--                 ^^^^ keyword.context.sql
--                      ^ meta.role-name.sql
--                        ^^^^^^^^ keyword.other.sql
--                                ^ punctuation.terminator.statement.sql

-- REVOKE <role revoked> FROM <grantee> CASCADE
REVOKE r FROM u CASCADE;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                     ^ - meta.statement
--^^^^ keyword.other.verb.dcl.sql
--     ^ meta.other-name.sql
--       ^^^^ keyword.context.sql
--            ^ meta.role-name.sql
--              ^^^^^^^ keyword.other.sql
--                     ^ punctuation.terminator.statement.sql

-- REVOKE ADMIN OPTION FOR <role revoked> FROM <grantee> RESTRICT
REVOKE ADMIN OPTION FOR r FROM u RESTRICT;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                       ^ - meta.statement
--^^^^ keyword.other.verb.dcl.sql
--     ^^^^^ keyword.other.sql
--           ^^^^^^ keyword.other.sql
--                  ^^^ keyword.other.sql
--                      ^ meta.other-name.sql
--                        ^^^^ keyword.context.sql
--                             ^ meta.role-name.sql
--                               ^^^^^^^^ keyword.other.sql
--                                       ^ punctuation.terminator.statement.sql

-- REVOKE HIERARCHY OPTION FOR <privileges> FROM <grantee> CASCADE
REVOKE HIERARCHY OPTION FOR SELECT ON t FROM u CASCADE;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                                    ^ - meta.statement
--^^^^ keyword.other.verb.dcl.sql
--     ^^^^^^^^^ keyword.other.sql
--               ^^^^^^ keyword.other.sql
--                      ^^^ keyword.other.sql
--                          ^^^^^^ keyword.other.verb.dml.sql
--                                 ^^ keyword.other.sql
--                                    ^ meta.table-name.sql
--                                      ^^^^ keyword.context.sql
--                                           ^ meta.role-name.sql
--                                             ^^^^^^^ keyword.other.sql
--                                                    ^ punctuation.terminator.statement.sql

-- REVOKE <role revoked> FROM <grantee> , <grantee> GRANTED BY <grantor> CASCADE
REVOKE r FROM u1, u2 GRANTED BY CURRENT_ROLE CASCADE;
-- <- meta.statement.revoke.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.revoke.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dcl.sql
--     ^ meta.other-name.sql
--       ^^^^ keyword.context.sql
--            ^^ meta.role-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^^ meta.role-name.sql
--                   ^^^^^^^ keyword.other.sql
--                           ^^ keyword.other.sql
--                              ^^^^^^^^^^^^ support.function.user.sql
--                                           ^^^^^^^ keyword.other.sql
--                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ROLLBACK statements
-- ----------------------------------------------------------------------------

-- ROLLBACK
ROLLBACK;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^ meta.statement.transaction.sql
--      ^ - meta.statement
--^^^^^^ keyword.other.verb.tcl.sql
--      ^ punctuation.terminator.statement.sql

-- ROLLBACK TO SAVEPOINT <savepoint specifier>
ROLLBACK TO SAVEPOINT sp;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                      ^ - meta.statement
--^^^^^^ keyword.other.verb.tcl.sql
--       ^^ keyword.other.luw.sql
--          ^^^^^^^^^ keyword.other.luw.sql
--                    ^^ meta.savepoint-name.sql
--                      ^ punctuation.terminator.statement.sql

-- ROLLBACK AND NO CHAIN
ROLLBACK AND NO CHAIN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                   ^ - meta.statement
--^^^^^^ keyword.other.verb.tcl.sql
--       ^^^ keyword.other.luw.sql
--           ^^ keyword.other.luw.sql
--              ^^^^^ keyword.other.luw.sql
--                   ^ punctuation.terminator.statement.sql

-- ROLLBACK WORK AND CHAIN
ROLLBACK WORK AND CHAIN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                     ^ - meta.statement
--^^^^^^ keyword.other.verb.tcl.sql
--       ^^^^ keyword.other.luw.sql
--            ^^^ keyword.other.luw.sql
--                ^^^^^ keyword.other.luw.sql
--                     ^ punctuation.terminator.statement.sql

-- ROLLBACK AND NO CHAIN (split over lines)
ROLLBACK AND
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^ meta.statement.transaction.sql
--^^^^^^ keyword.other.verb.tcl.sql
--       ^^^ keyword.other.luw.sql
    NO
-- <- meta.statement.transaction.sql
--^^^^ meta.statement.transaction.sql
--  ^^ keyword.other.luw.sql
    CHAIN;
-- <- meta.statement.transaction.sql
--^^^^^^^ meta.statement.transaction.sql
--       ^ - meta.statement
--  ^^^^^ keyword.other.luw.sql
--       ^ punctuation.terminator.statement.sql

-- ROLLBACK TO SAVEPOINT <savepoint name> (split over lines)
ROLLBACK TO
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^ meta.statement.transaction.sql
--^^^^^^ keyword.other.verb.tcl.sql
--       ^^ keyword.other.luw.sql
SAVEPOINT sp;
-- <- meta.statement.transaction.sql keyword.other.luw.sql
--^^^^^^^^^^ meta.statement.transaction.sql
--          ^ - meta.statement
--^^^^^^^ keyword.other.luw.sql
--        ^^ meta.savepoint-name.sql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SAVEPOINT statements
-- ----------------------------------------------------------------------------

-- SAVEPOINT <savepoint specifier>
SAVEPOINT sp;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^ meta.statement.transaction.sql
--          ^ - meta.statement
--^^^^^^^ keyword.other.verb.tcl.sql
--        ^^ meta.savepoint-name.sql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

-- <delimited identifier> ::= <double quote> <delimited identifier body> <double quote>
SELECT "Quoted Column", plain FROM "My Table";
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^^^ meta.column-name.sql
--     ^ punctuation.definition.identifier.begin.sql
--                   ^ punctuation.definition.identifier.end.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^^ meta.column-name.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^^^^^^^^^^ meta.table-name.sql
--                                           ^ punctuation.terminator.statement.sql

-- SELECT <backquoted identifier> FROM <table name>  (not ISO)
SELECT `col` FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ - punctuation.definition.identifier
--      ^^^ meta.column-name.sql
--         ^ - punctuation.definition.identifier
--           ^^^^ keyword.other.dml.sql
--                ^ meta.table-name.sql
--                 ^ punctuation.terminator.statement.sql

-- <character string literal> ::= <quote> [ <character representation> ... ] <quote>
SELECT 'it''s', 'C:\path\';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.string.sql string.quoted.single.sql
--        ^^ constant.character.escape.sql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                 ^^ - constant.character.escape
--                       ^ punctuation.definition.string.end.sql
--                        ^ punctuation.terminator.statement.sql

-- <national character string literal> , <Unicode character string literal> ,
--   <binary string literal> ::= X <quote> [ <hexit> ... ] <quote>
SELECT N'national', U&'unicode', X'0aFf', X'0g';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--     ^^ punctuation.definition.string.begin.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                  ^^^ punctuation.definition.string.begin.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^^^^ - invalid
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ invalid.illegal.not-a-hex-digit.sql
--                                             ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> = <delimited identifier>
SELECT * FROM t WHERE c = "x";
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^^^ meta.column-name.sql - string
--                           ^ punctuation.terminator.statement.sql

-- <exact numeric literal> , <approximate numeric literal> ::= <mantissa> E <exponent>
SELECT 1, 1.5, .5, 1E10, 1.5e-3, .5E+2;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.separator.sequence.sql
--        ^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--           ^ punctuation.separator.sequence.sql
--             ^^ meta.number.float.decimal.sql constant.numeric.value.sql
--             ^ punctuation.separator.decimal.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.terminator.statement.sql

-- <concatenation> ::= <character value expression> || <character factor> , <comp op>
SELECT a || b, a <> b, a <= b, a <=> b;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^ keyword.operator.concatenation.sql
--          ^ meta.column-name.sql
--           ^ punctuation.separator.sequence.sql
--             ^ meta.column-name.sql
--               ^^ keyword.operator.comparison.sql
--                  ^ meta.column-name.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql
--                       ^^ keyword.operator.comparison.sql
--                          ^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.column-name.sql
--                               ^^ keyword.operator.comparison.sql
--                                 ^ keyword.operator.comparison.sql
--                                   ^ meta.column-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- <query expression body> UNION ALL <query term> INTERSECT <query primary>
--   EXCEPT DISTINCT <query term>
SELECT a FROM t UNION ALL SELECT a FROM u INTERSECT SELECT a FROM v EXCEPT DISTINCT SELECT a FROM w;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^ keyword.other.dml.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ meta.column-name.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                        ^^^^^^^^^ keyword.other.dml.sql
--                                                  ^^^^^^ keyword.other.verb.dml.sql
--                                                         ^ meta.column-name.sql
--                                                           ^^^^ keyword.other.dml.sql
--                                                                ^ meta.table-name.sql
--                                                                  ^^^^^^ keyword.other.dml.sql
--                                                                         ^^^^^^^^ keyword.other.dml.sql
--                                                                                  ^^^^^^ keyword.other.verb.dml.sql
--                                                                                         ^ meta.column-name.sql
--                                                                                           ^^^^ keyword.other.dml.sql
--                                                                                                ^ meta.table-name.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- SELECT <window function> , <window function> FROM <table name> WINDOW <window definition>
--   <window function> ::= <window function type> OVER <window name or specification>
SELECT SUM(x) OVER (PARTITION BY a ORDER BY b DESC NULLS LAST
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^^^^^ keyword.other.sql
--                            ^^ keyword.other.sql
--                               ^ meta.column-name.sql
--                                 ^^^^^ keyword.other.sql
--                                       ^^ keyword.other.sql
--                                          ^ meta.column-name.sql
--                                            ^^^^ keyword.other.order.sql
--                                                 ^^^^^ keyword.other.order.sql
--                                                       ^^^^ keyword.other.order.sql
                    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^^^^ keyword.other.sql
--                       ^^^^^^^ keyword.other.sql
--                               ^^^^^^^^^ keyword.other.sql
--                                         ^^^^^^^^^ keyword.other.sql
--                                                   ^^^ keyword.operator.logical.sql
--                                                       ^^^^^^^ keyword.other.sql
--                                                               ^^^ keyword.other.sql
                    EXCLUDE TIES) AS s,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^^^^^^^ keyword.other.sql
--                          ^^^^ keyword.other.sql
--                              ^ punctuation.section.group.end.sql
--                                ^^ keyword.operator.assignment.as.sql
--                                   ^ meta.alias.column.sql
--                                    ^ punctuation.separator.sequence.sql
       COUNT(*) OVER w
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^^ support.function.aggregate.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^ constant.other.wildcard.asterisk.sql
--            ^ punctuation.section.arguments.end.sql
--              ^^^^ keyword.other.sql
--                   ^ meta.window-name.sql
FROM t
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql
WINDOW w AS (ORDER BY a);
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ entity.name.window.sql
--       ^^ keyword.operator.assignment.as.sql
--          ^^^^^^^^^^^^ meta.group.sql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^ keyword.other.sql
--                 ^^ keyword.other.sql
--                    ^ meta.column-name.sql
--                     ^ punctuation.section.group.end.sql
--                      ^ punctuation.terminator.statement.sql

-- <aggregate function> ::= COUNT ( * ) <filter clause>
SELECT COUNT(*) FILTER (WHERE a > 1) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ meta.function-call.sql
--     ^^^^^ support.function.aggregate.sql
--          ^^^ meta.group.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^ constant.other.wildcard.asterisk.sql
--            ^ punctuation.section.arguments.end.sql
--              ^^^^^^ keyword.other.dml.sql
--                     ^^^^^^^^^^^^^ meta.aggregate-filter.sql meta.group.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^^^^^ keyword.other.dml.sql
--                            ^ meta.column-name.sql
--                              ^ keyword.operator.comparison.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                   ^^^^ keyword.other.dml.sql
--                                        ^ meta.table-name.sql
--                                         ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name>  (non-reserved word as column name)
SELECT filter FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^ meta.column-name.sql
--            ^^^^ keyword.other.dml.sql
--                 ^ meta.table-name.sql
--                  ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> ORDER BY <sort specification> NULLS FIRST
--   OFFSET <offset row count> ROWS FETCH FIRST <fetch first quantity> ROWS ONLY
SELECT a FROM t ORDER BY a NULLS FIRST OFFSET 10 ROWS FETCH FIRST 5 ROWS ONLY;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^^ keyword.other.order.sql
--                               ^^^^^ keyword.other.order.sql
--                                     ^^^^^^ keyword.other.dml.sql
--                                            ^^ constant.numeric.value.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^^^^^ keyword.other.dml.sql
--                                                          ^^^^^ keyword.other.dml.sql
--                                                                ^ constant.numeric.value.sql
--                                                                  ^^^^ keyword.other.dml.sql
--                                                                       ^^^^ keyword.other.dml.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> FETCH NEXT ROW WITH TIES
SELECT a FROM t FETCH NEXT ROW WITH TIES;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                             ^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                      ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^^^ keyword.other.dml.sql
--                             ^^^^ keyword.other.dml.sql
--                                  ^^^^ storage.modifier.sql
--                                      ^ punctuation.terminator.statement.sql

-- <cast specification> ::= CAST ( <cast operand> AS <cast target> ) , <distinct predicate>
SELECT CAST(a AS character varying(10)), a IS NOT DISTINCT FROM b;
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call.sql
--     ^^^^ support.function.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.column-name.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^^^^^^^^^^^^^^^^ storage.type.sql
--                                ^^^^ meta.parens.sql
--                                ^ punctuation.definition.parens.begin.sql
--                                 ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^ punctuation.definition.parens.end.sql
--                                    ^ punctuation.section.arguments.end.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^ meta.column-name.sql
--                                         ^^ keyword.operator.comparison.sql
--                                            ^^^ keyword.operator.logical.sql
--                                                ^^^^^^^^ keyword.operator.comparison.sql
--                                                         ^^^^ keyword.operator.comparison.sql
--                                                              ^ meta.column-name.sql
--                                                               ^ punctuation.terminator.statement.sql

-- <datetime value function> ::= LOCALTIMESTAMP | CURRENT_DATE
SELECT LOCALTIMESTAMP, CURRENT_DATE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^^ support.function.scalar.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^^^^^^ support.function.scalar.sql
--                                 ^ punctuation.terminator.statement.sql

-- <unsigned numeric literal> ::= . <unsigned integer> [ E <exponent> ]
-- leading-dot numbers must not follow identifiers
SELECT t.5, x + .5e2;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ punctuation.accessor.dot.sql
--       ^ meta.column-name.sql - constant.numeric
--        ^ punctuation.separator.sequence.sql
--          ^ meta.column-name.sql
--            ^ keyword.operator.arithmetic.sql
--              ^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> WHERE <search condition> ORDER BY <sort specification>
SELECT a FROM t WHERE b = 1 ORDER BY a;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^^^^^ keyword.other.dml.sql
--                                ^^ keyword.other.dml.sql
--                                   ^ meta.column-name.sql
--                                    ^ punctuation.terminator.statement.sql

-- <query expression body> UNION ALL <query term> EXCEPT <query term>
SELECT 1 UNION ALL SELECT 2 EXCEPT SELECT 3;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^^^^^ keyword.other.dml.sql
--             ^^^ keyword.other.dml.sql
--                 ^^^^^^ keyword.other.verb.dml.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^^^^^^ keyword.other.dml.sql
--                                 ^^^^^^ keyword.other.verb.dml.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.terminator.statement.sql

-- SELECT * FROM <derived table> AS <correlation name>
SELECT * FROM (SELECT a FROM t) AS x;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.statement.select meta.statement.select
--            ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--             ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                            ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--                             ^^^^^ meta.statement.select.sql - meta.group - meta.statement.select meta.statement.select
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.verb.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                            ^ punctuation.section.group.end.sql
--                              ^^ keyword.operator.assignment.as.sql
--                                 ^ meta.alias.table.sql
--                                  ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> WHERE <in predicate>  (multi-line)
SELECT a
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
  FROM t
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ meta.table-name.sql
 WHERE x IN (SELECT y FROM u)
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^ meta.statement.select.sql - meta.group - meta.statement.select meta.statement.select
--          ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--           ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                          ^ meta.statement.select.sql meta.group.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^ keyword.operator.comparison.sql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^ keyword.other.verb.dml.sql
--                  ^ meta.column-name.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^ meta.table-name.sql
--                          ^ punctuation.section.group.end.sql
;
-- <- punctuation.terminator.statement.sql - meta.statement

-- SELECT <select list>  (unterminated, ends before next statement)
SELECT 1
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
-- CREATE TABLE <table name> ( <column definition> )
CREATE TABLE x (a int);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.table
--^^^^^ meta.statement.create.sql - meta.statement.select - meta.table
--     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.statement.select
--                    ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                    ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> FOR UPDATE NOWAIT  (not ISO)
SELECT * FROM t FOR UPDATE NOWAIT;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^ keyword.other.dml.sql
--                         ^^^^^^ keyword.other.dml.sql
--                               ^ punctuation.terminator.statement.sql

-- SELECT <select list> , <scalar subquery> AS <column name> FROM <table name>
SELECT a, (SELECT max(b) FROM u WHERE u.id = t.id) AS m FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                               ^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^^^ support.function.aggregate.sql
--                   ^ punctuation.section.arguments.begin.sql
--                    ^ meta.column-name.sql
--                     ^ punctuation.section.arguments.end.sql
--                       ^^^^ keyword.other.dml.sql
--                            ^ meta.table-name.sql
--                              ^^^^^ keyword.other.dml.sql
--                                    ^ meta.column-name.sql
--                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                      ^^ meta.column-name.sql
--                                         ^ keyword.operator.comparison.sql
--                                           ^ meta.column-name.sql
--                                            ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                             ^^ meta.column-name.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^ keyword.operator.assignment.as.sql
--                                                    ^ meta.alias.column.sql
--                                                      ^^^^ keyword.other.dml.sql
--                                                           ^ meta.table-name.sql
--                                                            ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <exists predicate>
SELECT * FROM t WHERE EXISTS (SELECT 1 FROM u WHERE u.id IN (SELECT id FROM v));
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                           ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select meta.statement.select
--                                                                           ^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                                            ^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^ keyword.other.verb.dml.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^ meta.table-name.sql
--                                            ^^^^^ keyword.other.dml.sql
--                                                  ^ meta.column-name.sql
--                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                    ^^ meta.column-name.sql
--                                                       ^^ keyword.operator.comparison.sql
--                                                          ^ punctuation.section.group.begin.sql
--                                                           ^^^^^^ keyword.other.verb.dml.sql
--                                                                  ^^ meta.column-name.sql
--                                                                     ^^^^ keyword.other.dml.sql
--                                                                          ^ meta.table-name.sql
--                                                                           ^ punctuation.section.group.end.sql
--                                                                            ^ punctuation.section.group.end.sql
--                                                                             ^ punctuation.terminator.statement.sql

-- SELECT * FROM <derived table> AS <correlation name>  (nested derived tables)
SELECT * FROM (SELECT * FROM (SELECT 1 AS a) AS x) AS y;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--             ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                            ^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select meta.statement.select
--                                         ^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                               ^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.verb.dml.sql
--                    ^ constant.other.wildcard.asterisk.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^ keyword.other.verb.dml.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^^ keyword.operator.assignment.as.sql
--                                        ^ meta.alias.column.sql
--                                         ^ punctuation.section.group.end.sql
--                                           ^^ keyword.operator.assignment.as.sql
--                                              ^ meta.alias.table.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^ keyword.operator.assignment.as.sql
--                                                    ^ meta.alias.table.sql
--                                                     ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> JOIN <derived table> AS <correlation name> ON <search condition>
SELECT * FROM t JOIN (SELECT id FROM u) AS s ON s.id = t.id;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                    ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^ keyword.other.verb.dml.sql
--                           ^^ meta.column-name.sql
--                              ^^^^ keyword.other.dml.sql
--                                   ^ meta.table-name.sql
--                                    ^ punctuation.section.group.end.sql
--                                      ^^ keyword.operator.assignment.as.sql
--                                         ^ meta.alias.table.sql
--                                           ^^ keyword.control.conditional.sql
--                                              ^ meta.column-name.sql
--                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                ^^ meta.column-name.sql
--                                                   ^ keyword.operator.comparison.sql
--                                                     ^ meta.column-name.sql
--                                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                       ^^ meta.column-name.sql
--                                                         ^ punctuation.terminator.statement.sql

-- SELECT <searched case> FROM <table name>
SELECT CASE WHEN a > (SELECT 1) THEN (SELECT 2) ELSE 0 END FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^ meta.statement.select.sql - meta.statement.conditional - meta.statement.select meta.statement.select
--     ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql - meta.statement.select meta.statement.select
--                    ^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                            ^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql - meta.statement.select meta.statement.select
--                                    ^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                            ^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql - meta.statement.select meta.statement.select
--                                                        ^^^^^^^ meta.statement.select.sql - meta.statement.conditional - meta.statement.select meta.statement.select
--                                                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.control.conditional.case.sql
--          ^^^^ keyword.control.conditional.when.sql
--               ^ meta.column-name.sql
--                 ^ keyword.operator.comparison.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^ keyword.other.verb.dml.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.section.group.end.sql
--                              ^^^^ keyword.control.conditional.then.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^^^ keyword.other.verb.dml.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.section.group.end.sql
--                                              ^^^^ keyword.control.conditional.else.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                     ^^^ keyword.control.conditional.end.sql
--                                                         ^^^^ keyword.other.dml.sql
--                                                              ^ meta.table-name.sql
--                                                               ^ punctuation.terminator.statement.sql

-- SELECT COALESCE ( <scalar subquery> , <value expression> ) FROM <table name>
SELECT COALESCE((SELECT a FROM u FETCH FIRST 1 ROW ONLY), 0) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql meta.group.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                     ^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ support.function.sql
--             ^ punctuation.section.arguments.begin.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^^^ keyword.other.verb.dml.sql
--                      ^ meta.column-name.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql
--                               ^^^^^ keyword.other.dml.sql
--                                     ^^^^^ keyword.other.dml.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^ keyword.other.dml.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                      ^ punctuation.separator.arguments.sql
--                                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^ punctuation.section.arguments.end.sql
--                                                           ^^^^ keyword.other.dml.sql
--                                                                ^ meta.table-name.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <in predicate> ORDER BY <sort specification>
SELECT * FROM t WHERE a IN (SELECT a FROM u UNION SELECT a FROM v) ORDER BY a;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                               ^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^^^^^ keyword.other.verb.dml.sql
--                                 ^ meta.column-name.sql
--                                   ^^^^ keyword.other.dml.sql
--                                        ^ meta.table-name.sql
--                                          ^^^^^ keyword.other.dml.sql
--                                                ^^^^^^ keyword.other.verb.dml.sql
--                                                       ^ meta.column-name.sql
--                                                         ^^^^ keyword.other.dml.sql
--                                                              ^ meta.table-name.sql
--                                                               ^ punctuation.section.group.end.sql
--                                                                 ^^^^^ keyword.other.dml.sql
--                                                                       ^^ keyword.other.dml.sql
--                                                                          ^ meta.column-name.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- SELECT * FROM <derived table> AS <correlation name>  (subquery with OFFSET)
SELECT * FROM (SELECT a FROM t ORDER BY a OFFSET 1 ROWS) AS x;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                     ^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^ keyword.other.verb.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                             ^^^^^ keyword.other.dml.sql
--                                   ^^ keyword.other.dml.sql
--                                      ^ meta.column-name.sql
--                                        ^^^^^^ keyword.other.dml.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                       ^^ keyword.operator.assignment.as.sql
--                                                          ^ meta.alias.table.sql
--                                                           ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> WHERE <column name> = <scalar subquery>
--   ORDER BY <sort specification>  (multi-line)
SELECT a
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
  FROM t
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ meta.table-name.sql
 WHERE a = (
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^ keyword.operator.comparison.sql
--         ^ punctuation.section.group.begin.sql
       SELECT max(a)
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--     ^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^^^ support.function.aggregate.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.section.arguments.end.sql
         FROM u
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
        WHERE b IN (SELECT b FROM v)
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                  ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select meta.statement.select
--                                 ^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--      ^^^^^ keyword.other.dml.sql
--            ^ meta.column-name.sql
--              ^^ keyword.operator.comparison.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^^ keyword.other.verb.dml.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.dml.sql
--                                ^ meta.table-name.sql
--                                 ^ punctuation.section.group.end.sql
       )
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--     ^ meta.statement.select.sql - meta.statement.select meta.statement.select
--     ^ punctuation.section.group.end.sql
 ORDER BY a
-- <- meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^^ keyword.other.dml.sql
--        ^ meta.column-name.sql
;
-- <- punctuation.terminator.statement.sql - meta.statement

-- SELECT * FROM <table name> WHERE <quantified comparison predicate> AND
--   <quantified comparison predicate> ::= <row value predicand> <comp op> <quantifier>
--   <table subquery>
SELECT * FROM t WHERE a > ALL (SELECT a FROM u) AND b = SOME (SELECT b FROM v);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                             ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                            ^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                            ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                                           ^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                                                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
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
--                                            ^ punctuation.section.group.end.sql
--                                              ^^^ keyword.operator.logical.sql
--                                                  ^ meta.column-name.sql
--                                                    ^ keyword.operator.comparison.sql
--                                                      ^^^^ keyword.operator.comparison.sql
--                                                           ^ punctuation.section.group.begin.sql
--                                                            ^^^^^^ keyword.other.verb.dml.sql
--                                                                   ^ meta.column-name.sql
--                                                                     ^^^^ keyword.other.dml.sql
--                                                                          ^ meta.table-name.sql
--                                                                           ^ punctuation.section.group.end.sql
--                                                                            ^ punctuation.terminator.statement.sql

-- SELECT * FROM <natural join> <qualified join> USING ( <join column list> )
--   FULL OUTER JOIN <table factor> ON <search condition> CROSS JOIN <table factor>
SELECT * FROM a NATURAL JOIN b JOIN c USING (id) FULL OUTER JOIN d ON d.x = a.x CROSS JOIN e;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^ keyword.other.dml.sql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                             ^^^^ keyword.other.dml.sql
--                                  ^ meta.table-name.sql
--                                    ^^^^^ keyword.other.dml.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^^ meta.column-name.sql
--                                             ^ punctuation.section.group.end.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^^^^^ keyword.other.dml.sql
--                                                          ^^^^ keyword.other.dml.sql
--                                                               ^ meta.table-name.sql
--                                                                 ^^ keyword.control.conditional.sql
--                                                                    ^ meta.column-name.sql
--                                                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                      ^ meta.column-name.sql
--                                                                        ^ keyword.operator.comparison.sql
--                                                                          ^ meta.column-name.sql
--                                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                            ^ meta.column-name.sql
--                                                                              ^^^^^ keyword.other.dml.sql
--                                                                                    ^^^^ keyword.other.dml.sql
--                                                                                         ^ meta.table-name.sql
--                                                                                          ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> , <lateral derived table> AS <correlation name>
SELECT * FROM t, LATERAL (SELECT * FROM u WHERE u.id = t.id) AS l;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                         ^^^^^^ meta.statement.select.sql
--                                                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^^^^^^^ keyword.other.dml.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ constant.other.wildcard.asterisk.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                        ^^^^^ keyword.other.dml.sql
--                                              ^ meta.column-name.sql
--                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                ^^ meta.column-name.sql
--                                                   ^ keyword.operator.comparison.sql
--                                                     ^ meta.column-name.sql
--                                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                       ^^ meta.column-name.sql
--                                                         ^ punctuation.section.group.end.sql
--                                                           ^^ keyword.operator.assignment.as.sql
--                                                              ^ meta.alias.table.sql
--                                                               ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> TABLESAMPLE BERNOULLI ( <sample percentage> )
--   REPEATABLE ( <repeat argument> )
SELECT * FROM t TABLESAMPLE BERNOULLI (10) REPEATABLE (1);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^^^^^ keyword.other.dml.sql
--                          ^^^^^^^^^ support.constant.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                       ^ punctuation.section.group.end.sql
--                                         ^^^^^^^^^^ keyword.other.dml.sql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM UNNEST ( <collection value expression> ) WITH ORDINALITY
--   AS <correlation name> ( <derived column list> )
SELECT * FROM UNNEST(ARRAY[1, 2]) WITH ORDINALITY AS x (v, n);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                               ^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                                           ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^ meta.function-call.sql support.function.sql
--                  ^ punctuation.section.arguments.begin.sql
--                   ^^^^^ keyword.declaration.sql
--                        ^ punctuation.section.brackets.begin.sql
--                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.section.brackets.end.sql
--                              ^ punctuation.section.arguments.end.sql
--                                ^^^^ keyword.other.dml.sql
--                                     ^^^^^^^^^^ storage.modifier.sql
--                                                ^^ keyword.operator.assignment.as.sql
--                                                   ^ meta.alias.table.sql
--                                                     ^ punctuation.section.group.begin.sql
--                                                      ^ meta.column-name.sql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^ meta.column-name.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> GROUP BY <grouping sets specification> ,
--   <rollup list> , <cube list>
SELECT a, b, SUM(c) FROM t GROUP BY GROUPING SETS ((a), (b), ()), ROLLUP (a, b), CUBE (a);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^ meta.column-name.sql
--         ^ punctuation.separator.sequence.sql
--           ^^^ support.function.aggregate.sql
--              ^ punctuation.section.arguments.begin.sql
--               ^ meta.column-name.sql
--                ^ punctuation.section.arguments.end.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ meta.table-name.sql
--                         ^^^^^ keyword.other.dml.sql
--                               ^^ keyword.other.dml.sql
--                                  ^^^^^^^^ keyword.other.dml.sql
--                                           ^^^^ keyword.other.dml.sql
--                                                ^ punctuation.section.group.begin.sql
--                                                 ^ punctuation.section.group.begin.sql
--                                                  ^ meta.column-name.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^ punctuation.section.group.begin.sql
--                                                       ^ meta.column-name.sql
--                                                        ^ punctuation.section.group.end.sql
--                                                         ^ punctuation.separator.sequence.sql
--                                                           ^ punctuation.section.group.begin.sql
--                                                            ^ punctuation.section.group.end.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                              ^ punctuation.separator.sequence.sql
--                                                                ^^^^^^ keyword.other.dml.sql
--                                                                       ^ punctuation.section.group.begin.sql
--                                                                        ^ meta.column-name.sql
--                                                                         ^ punctuation.separator.sequence.sql
--                                                                           ^ meta.column-name.sql
--                                                                            ^ punctuation.section.group.end.sql
--                                                                             ^ punctuation.separator.sequence.sql
--                                                                               ^^^^ keyword.other.dml.sql
--                                                                                    ^ punctuation.section.group.begin.sql
--                                                                                     ^ meta.column-name.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- <datetime literal> ::= <date literal> | <time literal> | <timestamp literal> , <interval literal>
SELECT DATE '2024-01-01', TIME '12:00:00', TIMESTAMP '2024-01-01 12:00:00', INTERVAL '1' DAY, INTERVAL '1:30' HOUR TO MINUTE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ storage.type.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--           ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^^ storage.type.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^^ storage.type.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                               ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                        ^ punctuation.separator.sequence.sql
--                                                                          ^^^^^^^^ storage.type.sql
--                                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                    ^ meta.string.sql string.quoted.single.sql
--                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                       ^^^ keyword.other.unit.sql
--                                                                                          ^ punctuation.separator.sequence.sql
--                                                                                            ^^^^^^^^ storage.type.sql
--                                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                      ^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                            ^^^^ keyword.other.unit.sql
--                                                                                                                 ^^ keyword.other.unit.sql
--                                                                                                                    ^^^^^^ keyword.other.unit.sql
--                                                                                                                          ^ punctuation.terminator.statement.sql

-- <extract expression> , <character position expression> , <character substring function> ,
--   <trim function> , <character overlay function>
SELECT EXTRACT(YEAR FROM d), POSITION('a' IN s), SUBSTRING(s FROM 2 FOR 3), TRIM(LEADING ' ' FROM s), OVERLAY(s PLACING 'x' FROM 1 FOR 2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^^^^ keyword.other.unit.sql
--                  ^^^^ keyword.other.sql
--                       ^ meta.column-name.sql
--                        ^ punctuation.section.arguments.end.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^^^^^^ support.function.sql
--                                   ^ punctuation.section.arguments.begin.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^^ keyword.other.sql
--                                           ^ meta.column-name.sql
--                                            ^ punctuation.section.arguments.end.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^^^^ support.function.sql
--                                                        ^ punctuation.section.arguments.begin.sql
--                                                         ^ meta.column-name.sql
--                                                           ^^^^ keyword.other.sql
--                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^^^ keyword.other.sql
--                                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                       ^ punctuation.section.arguments.end.sql
--                                                                        ^ punctuation.separator.sequence.sql
--                                                                          ^^^^ support.function.sql
--                                                                              ^ punctuation.section.arguments.begin.sql
--                                                                               ^^^^^^^ keyword.other.sql
--                                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                           ^^^^ keyword.other.sql
--                                                                                                ^ meta.column-name.sql
--                                                                                                 ^ punctuation.section.arguments.end.sql
--                                                                                                  ^ punctuation.separator.sequence.sql
--                                                                                                    ^^^^^^^ support.function.sql
--                                                                                                           ^ punctuation.section.arguments.begin.sql
--                                                                                                            ^ meta.column-name.sql
--                                                                                                              ^^^^^^^ keyword.other.sql
--                                                                                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                       ^ meta.string.sql string.quoted.single.sql
--                                                                                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                          ^^^^ keyword.other.sql
--                                                                                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                 ^^^ keyword.other.sql
--                                                                                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                      ^ punctuation.section.arguments.end.sql
--                                                                                                                                       ^ punctuation.terminator.statement.sql

-- <character position expression> ::= POSITION ( <character value expression 1> IN
--   <character value expression 2> ) , <in predicate>
SELECT POSITION(a IN b), x FROM t WHERE x IN (1, 2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^ meta.statement.select.sql - meta.function-call
--     ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.function-call.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.function-call
--                                                 ^ - meta.statement
--     ^^^^^^^^ support.function.sql
--             ^ punctuation.section.arguments.begin.sql
--              ^ meta.column-name.sql
--                ^^ keyword.other.sql
--                   ^ meta.column-name.sql
--                    ^ punctuation.section.arguments.end.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ meta.column-name.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^ meta.table-name.sql
--                                ^^^^^ keyword.other.dml.sql
--                                      ^ meta.column-name.sql
--                                        ^^ keyword.operator.comparison.sql
--                                           ^ punctuation.section.group.begin.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.terminator.statement.sql

-- <inverse distribution function> , <listagg set function>
--   <within group specification> ::= WITHIN GROUP ( ORDER BY <sort specification list> )
SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY x), LISTAGG(n, ',') WITHIN GROUP (ORDER BY n) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^^^ support.function.aggregate.sql
--                    ^ punctuation.section.arguments.begin.sql
--                     ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                      ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                       ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.section.arguments.end.sql
--                          ^^^^^^ keyword.other.sql
--                                 ^^^^^ keyword.other.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^^^^^ keyword.other.dml.sql
--                                              ^^ keyword.other.dml.sql
--                                                 ^ meta.column-name.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^^^^^^^ support.function.aggregate.sql
--                                                            ^ punctuation.section.arguments.begin.sql
--                                                             ^ meta.column-name.sql
--                                                              ^ punctuation.separator.arguments.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                 ^ meta.string.sql string.quoted.single.sql
--                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                   ^ punctuation.section.arguments.end.sql
--                                                                     ^^^^^^ keyword.other.sql
--                                                                            ^^^^^ keyword.other.sql
--                                                                                  ^ punctuation.section.group.begin.sql
--                                                                                   ^^^^^ keyword.other.dml.sql
--                                                                                         ^^ keyword.other.dml.sql
--                                                                                            ^ meta.column-name.sql
--                                                                                             ^ punctuation.section.group.end.sql
--                                                                                               ^^^^ keyword.other.dml.sql
--                                                                                                    ^ meta.table-name.sql
--                                                                                                     ^ punctuation.terminator.statement.sql

-- <between predicate> ::= <row value predicand> BETWEEN SYMMETRIC <row value predicand> AND
--   <row value predicand> , <boolean test> , <overlaps predicate>
SELECT * FROM t WHERE a BETWEEN SYMMETRIC 1 AND 5 AND b IS NOT TRUE AND c IS UNKNOWN AND (d1, d2) OVERLAPS (e1, e2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^^^^^^^^^ keyword.operator.comparison.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^ keyword.operator.comparison.sql
--                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^^^ keyword.operator.logical.sql
--                                                    ^ meta.column-name.sql
--                                                      ^^ keyword.operator.comparison.sql
--                                                         ^^^ keyword.operator.logical.sql
--                                                             ^^^^ constant.language.boolean.true.sql
--                                                                  ^^^ keyword.operator.logical.sql
--                                                                      ^ meta.column-name.sql
--                                                                        ^^ keyword.operator.comparison.sql
--                                                                           ^^^^^^^ constant.language.boolean.unknown.sql
--                                                                                   ^^^ keyword.operator.logical.sql
--                                                                                       ^ punctuation.section.group.begin.sql
--                                                                                        ^^ meta.column-name.sql
--                                                                                          ^ punctuation.separator.sequence.sql
--                                                                                            ^^ meta.column-name.sql
--                                                                                              ^ punctuation.section.group.end.sql
--                                                                                                ^^^^^^^^ keyword.operator.comparison.sql
--                                                                                                         ^ punctuation.section.group.begin.sql
--                                                                                                          ^^ meta.column-name.sql
--                                                                                                            ^ punctuation.separator.sequence.sql
--                                                                                                              ^^ meta.column-name.sql
--                                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                                 ^ punctuation.terminator.statement.sql

-- <unique predicate> ::= UNIQUE <table subquery> , <regex like predicate>
SELECT * FROM t WHERE UNIQUE (SELECT a FROM u) AND s LIKE_REGEX '^a';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                            ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                           ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^^ keyword.operator.logical.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^ keyword.other.verb.dml.sql
--                                   ^ meta.column-name.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^ meta.table-name.sql
--                                           ^ punctuation.section.group.end.sql
--                                             ^^^ keyword.operator.logical.sql
--                                                 ^ meta.column-name.sql
--                                                   ^^^^^^^^^^ keyword.operator.comparison.sql
--                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                               ^^ meta.string.sql string.quoted.single.sql
--                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- <array value constructor by enumeration> , <row value constructor> ,
--   <multiset value constructor by enumeration> , <cardinality expression> ,
--   <array element reference>
SELECT ARRAY[1, 2], ROW(1, 'a'), MULTISET[1, 2], CARDINALITY(arr), arr[1] FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^ keyword.declaration.sql
--          ^ punctuation.section.brackets.begin.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.separator.sequence.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^ punctuation.section.brackets.end.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^ support.function.sql
--                     ^ punctuation.section.arguments.begin.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.separator.arguments.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.section.arguments.end.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^^^^^ keyword.declaration.sql
--                                       ^ punctuation.section.brackets.begin.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.section.brackets.end.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^^^^^^ support.function.sql
--                                                          ^ punctuation.section.arguments.begin.sql
--                                                           ^^^ meta.column-name.sql
--                                                              ^ punctuation.section.arguments.end.sql
--                                                               ^ punctuation.separator.sequence.sql
--                                                                 ^^^ meta.column-name.sql
--                                                                    ^ punctuation.section.brackets.begin.sql
--                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                      ^ punctuation.section.brackets.end.sql
--                                                                        ^^^^ keyword.other.dml.sql
--                                                                             ^ meta.table-name.sql
--                                                                              ^ punctuation.terminator.statement.sql

-- <general value specification> ::= CURRENT_USER | SESSION_USER | CURRENT_ROLE | CURRENT_SCHEMA ...
SELECT CURRENT_USER, SESSION_USER, CURRENT_ROLE, CURRENT_SCHEMA, CURRENT_DATE, LOCALTIMESTAMP;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^ support.function.user.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^^^^^^^^^^^ support.function.user.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^^^^^^^^^^^^ support.function.user.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                             ^ punctuation.separator.sequence.sql
--                                                               ^^^^^^^^^^^^ support.function.scalar.sql
--                                                                           ^ punctuation.separator.sequence.sql
--                                                                             ^^^^^^^^^^^^^^ support.function.scalar.sql
--                                                                                           ^ punctuation.terminator.statement.sql

-- <case abbreviation> ::= NULLIF ( <value expression> , <value expression> ) | COALESCE ( ... ) ,
--   <character string literal> ::= <introducer> <character set specification> <quote> ... <quote>
SELECT NULLIF(a, b), COALESCE(a, b), _utf8'x' FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^ support.function.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ meta.column-name.sql
--             ^ punctuation.separator.arguments.sql
--               ^ meta.column-name.sql
--                ^ punctuation.section.arguments.end.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^^^^^^^ support.function.sql
--                           ^ punctuation.section.arguments.begin.sql
--                            ^ meta.column-name.sql
--                             ^ punctuation.separator.arguments.sql
--                               ^ meta.column-name.sql
--                                ^ punctuation.section.arguments.end.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^ meta.string.sql string.quoted.single.sql storage.modifier.charset.sql
--                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                         ^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^^^^ keyword.other.dml.sql
--                                                 ^ meta.table-name.sql
--                                                  ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> <query system time period specification> ::=
--   FOR SYSTEM_TIME AS OF <point in time 1>
SELECT * FROM h FOR SYSTEM_TIME AS OF TIMESTAMP '2024-01-01';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^^ keyword.other.dml.sql
--                              ^^ keyword.operator.assignment.as.sql
--                                 ^^ keyword.operator.comparison.sql
--                                    ^^^^^^^^^ storage.type.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                               ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                          ^ punctuation.terminator.statement.sql

-- <array aggregate function> , <extract expression> , <cast specification>
SELECT ARRAY_AGG(x ORDER BY y DESC NULLS LAST), EXTRACT(TIMEZONE_HOUR FROM ts), CAST(a AS INTERVAL YEAR TO MONTH) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ support.function.sql
--              ^ punctuation.section.arguments.begin.sql
--               ^ meta.column-name.sql
--                 ^^^^^ keyword.other.dml.sql
--                       ^^ keyword.other.dml.sql
--                          ^ meta.column-name.sql
--                            ^^^^ keyword.other.order.sql
--                                 ^^^^^ keyword.other.order.sql
--                                       ^^^^ keyword.other.order.sql
--                                           ^ punctuation.section.arguments.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^^^^^ support.function.sql
--                                                     ^ punctuation.section.arguments.begin.sql
--                                                      ^^^^^^^^^^^^^ keyword.other.unit.sql
--                                                                    ^^^^ keyword.other.sql
--                                                                         ^^ meta.column-name.sql
--                                                                           ^ punctuation.section.arguments.end.sql
--                                                                            ^ punctuation.separator.sequence.sql
--                                                                              ^^^^ support.function.sql
--                                                                                  ^ punctuation.section.arguments.begin.sql
--                                                                                   ^ meta.column-name.sql
--                                                                                     ^^ keyword.operator.assignment.as.sql
--                                                                                        ^^^^^^^^ storage.type.sql
--                                                                                                 ^^^^ storage.modifier.sql
--                                                                                                      ^^ storage.modifier.sql
--                                                                                                         ^^^^^ storage.modifier.sql
--                                                                                                              ^ punctuation.section.arguments.end.sql
--                                                                                                                ^^^^ keyword.other.dml.sql
--                                                                                                                     ^ meta.table-name.sql
--                                                                                                                      ^ punctuation.terminator.statement.sql

-- <JSON object constructor> , <JSON array constructor> , <JSON value function> , <JSON query> ,
--   <JSON predicate> , <JSON exists predicate>
SELECT JSON_OBJECT(KEY 'a' VALUE 1, 'b' : 2 ABSENT ON NULL RETURNING VARCHAR(100) FORMAT JSON), JSON_ARRAY(1, 2 NULL ON NULL), JSON_VALUE(doc, '$.a' RETURNING INTEGER DEFAULT 0 ON EMPTY ERROR ON ERROR), JSON_QUERY(doc, 'lax $.b' WITH CONDITIONAL ARRAY WRAPPER KEEP QUOTES), doc IS JSON OBJECT, JSON_EXISTS(doc, '$.c' PASSING 1 AS x) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                                                                                                                                                                                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                                                                                                                                                                                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                                                                                                                                                                                                                                                                                                                                 ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^ support.function.sql
--                ^ punctuation.section.arguments.begin.sql
--                 ^^^ keyword.other.json.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^^^^^ keyword.other.json.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.separator.arguments.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                      ^ punctuation.separator.key-value.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^^^^ keyword.other.json.sql
--                                                 ^^ keyword.other.json.sql
--                                                    ^^^^ constant.language.null.sql
--                                                         ^^^^^^^^^ keyword.other.json.sql
--                                                                   ^^^^^^^ storage.type.sql
--                                                                          ^ storage.type.sql punctuation.definition.parens.begin.sql
--                                                                           ^^^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                              ^ storage.type.sql punctuation.definition.parens.end.sql
--                                                                                ^^^^^^ keyword.other.json.sql
--                                                                                       ^^^^ keyword.other.json.sql
--                                                                                           ^ punctuation.section.arguments.end.sql
--                                                                                            ^ punctuation.separator.sequence.sql
--                                                                                              ^^^^^^^^^^ support.function.sql
--                                                                                                        ^ punctuation.section.arguments.begin.sql
--                                                                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                          ^ punctuation.separator.arguments.sql
--                                                                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                              ^^^^ constant.language.null.sql
--                                                                                                                   ^^ keyword.other.json.sql
--                                                                                                                      ^^^^ constant.language.null.sql
--                                                                                                                          ^ punctuation.section.arguments.end.sql
--                                                                                                                           ^ punctuation.separator.sequence.sql
--                                                                                                                             ^^^^^^^^^^ support.function.sql
--                                                                                                                                       ^ punctuation.section.arguments.begin.sql
--                                                                                                                                        ^^^ meta.column-name.sql
--                                                                                                                                           ^ punctuation.separator.arguments.sql
--                                                                                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                                              ^^^ meta.string.sql string.quoted.single.sql
--                                                                                                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                                                   ^^^^^^^^^ keyword.other.json.sql
--                                                                                                                                                             ^^^^^^^ storage.type.sql
--                                                                                                                                                                     ^^^^^^^ keyword.other.ddl.sql
--                                                                                                                                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                                                               ^^ keyword.other.json.sql
--                                                                                                                                                                                  ^^^^^ keyword.other.json.sql
--                                                                                                                                                                                        ^^^^^ keyword.other.json.sql
--                                                                                                                                                                                              ^^ keyword.other.json.sql
--                                                                                                                                                                                                 ^^^^^ keyword.other.json.sql
--                                                                                                                                                                                                      ^ punctuation.section.arguments.end.sql
--                                                                                                                                                                                                       ^ punctuation.separator.sequence.sql
--                                                                                                                                                                                                         ^^^^^^^^^^ support.function.sql
--                                                                                                                                                                                                                   ^ punctuation.section.arguments.begin.sql
--                                                                                                                                                                                                                    ^^^ meta.column-name.sql
--                                                                                                                                                                                                                       ^ punctuation.separator.arguments.sql
--                                                                                                                                                                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                                                                                                                          ^^^ meta.string.sql string.quoted.single.sql
--                                                                                                                                                                                                                              ^^^ meta.string.sql string.quoted.single.sql
--                                                                                                                                                                                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                                                                                                                                   ^^^^ keyword.other.json.sql
--                                                                                                                                                                                                                                        ^^^^^^^^^^^ storage.modifier.sql
--                                                                                                                                                                                                                                                    ^^^^^ storage.modifier.sql
--                                                                                                                                                                                                                                                          ^^^^^^^ storage.modifier.sql
--                                                                                                                                                                                                                                                                  ^^^^ keyword.other.json.sql
--                                                                                                                                                                                                                                                                       ^^^^^^ keyword.other.json.sql
--                                                                                                                                                                                                                                                                             ^ punctuation.section.arguments.end.sql
--                                                                                                                                                                                                                                                                              ^ punctuation.separator.sequence.sql
--                                                                                                                                                                                                                                                                                ^^^ meta.column-name.sql
--                                                                                                                                                                                                                                                                                    ^^ keyword.operator.comparison.sql
--                                                                                                                                                                                                                                                                                       ^^^^ support.type.json.sql
--                                                                                                                                                                                                                                                                                            ^^^^^^ support.type.json.sql
--                                                                                                                                                                                                                                                                                                  ^ punctuation.separator.sequence.sql
--                                                                                                                                                                                                                                                                                                    ^^^^^^^^^^^ support.function.sql
--                                                                                                                                                                                                                                                                                                               ^ punctuation.section.arguments.begin.sql
--                                                                                                                                                                                                                                                                                                                ^^^ meta.column-name.sql
--                                                                                                                                                                                                                                                                                                                   ^ punctuation.separator.arguments.sql
--                                                                                                                                                                                                                                                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                                                                                                                                                                                                                      ^^^ meta.string.sql string.quoted.single.sql
--                                                                                                                                                                                                                                                                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                                                                                                                                                                                                                           ^^^^^^^ keyword.other.json.sql
--                                                                                                                                                                                                                                                                                                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                                                                                                                                                                                                                     ^^ keyword.operator.assignment.as.sql
--                                                                                                                                                                                                                                                                                                                                        ^ meta.alias.column.sql
--                                                                                                                                                                                                                                                                                                                                         ^ punctuation.section.arguments.end.sql
--                                                                                                                                                                                                                                                                                                                                           ^^^^ keyword.other.dml.sql
--                                                                                                                                                                                                                                                                                                                                                ^ meta.table-name.sql
--                                                                                                                                                                                                                                                                                                                                                 ^ punctuation.terminator.statement.sql

-- SELECT * FROM JSON_TABLE ( <JSON API common syntax> <JSON table columns clause> )
--   AS <correlation name>
SELECT * FROM JSON_TABLE(doc, '$.items[*]' COLUMNS (id FOR ORDINALITY, name VARCHAR(10) PATH '$.name', NESTED PATH '$.tags[*]' COLUMNS (tag VARCHAR(10) PATH '$'))) AS jt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ support.function.sql
--                      ^ punctuation.section.arguments.begin.sql
--                       ^^^ meta.column-name.sql
--                          ^ punctuation.separator.arguments.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^^^^^^^ keyword.other.json.sql
--                                                 ^ punctuation.section.group.begin.sql
--                                                  ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                     ^^^ keyword.other.json.sql
--                                                         ^^^^^^^^^^ keyword.other.json.sql
--                                                                   ^ punctuation.separator.sequence.sql
--                                                                     ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                          ^^^^^^^ storage.type.sql
--                                                                                 ^ storage.type.sql punctuation.definition.parens.begin.sql
--                                                                                  ^^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                    ^ storage.type.sql punctuation.definition.parens.end.sql
--                                                                                      ^^^^ keyword.other.json.sql
--                                                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                            ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                   ^ punctuation.separator.sequence.sql
--                                                                                                     ^^^^^^ keyword.other.json.sql
--                                                                                                            ^^^^ keyword.other.json.sql
--                                                                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                  ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                             ^^^^^^^ keyword.other.json.sql
--                                                                                                                                     ^ punctuation.section.group.begin.sql
--                                                                                                                                      ^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                                                                          ^^^^^^^ storage.type.sql
--                                                                                                                                                 ^ storage.type.sql punctuation.definition.parens.begin.sql
--                                                                                                                                                  ^^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                                    ^ storage.type.sql punctuation.definition.parens.end.sql
--                                                                                                                                                      ^^^^ keyword.other.json.sql
--                                                                                                                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                                                            ^ meta.string.sql string.quoted.single.sql
--                                                                                                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                                                              ^ punctuation.section.group.end.sql
--                                                                                                                                                               ^ punctuation.section.group.end.sql
--                                                                                                                                                                ^ punctuation.section.arguments.end.sql
--                                                                                                                                                                  ^^ keyword.operator.assignment.as.sql
--                                                                                                                                                                     ^^ meta.alias.table.sql
--                                                                                                                                                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> <row pattern recognition clause> AS <correlation name>
SELECT * FROM ticker MATCH_RECOGNIZE (PARTITION BY symbol ORDER BY tstamp MEASURES FIRST(a.tstamp) AS start_t, LAST(c.tstamp) AS end_t ONE ROW PER MATCH AFTER MATCH SKIP PAST LAST ROW PATTERN (a b+ c*) SUBSET bc = (b, c) DEFINE b AS b.price < PREV(b.price), c AS c.price > PREV(c.price)) AS mr;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                                                                                                                                                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^ meta.table-name.sql
--                   ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^^^^^^ keyword.other.dml.sql
--                                              ^^ keyword.other.dml.sql
--                                                 ^^^^^^ meta.column-name.sql
--                                                        ^^^^^ keyword.other.dml.sql
--                                                              ^^ keyword.other.dml.sql
--                                                                 ^^^^^^ meta.column-name.sql
--                                                                        ^^^^^^^^ keyword.other.dml.sql
--                                                                                 ^^^^^ support.function.sql
--                                                                                      ^ punctuation.section.arguments.begin.sql
--                                                                                       ^ meta.column-name.sql
--                                                                                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                         ^^^^^^ meta.column-name.sql
--                                                                                               ^ punctuation.section.arguments.end.sql
--                                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                                    ^^^^^^^ meta.alias.column.sql
--                                                                                                           ^ punctuation.separator.sequence.sql
--                                                                                                             ^^^^ support.function.sql
--                                                                                                                 ^ punctuation.section.arguments.begin.sql
--                                                                                                                  ^ meta.column-name.sql
--                                                                                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                    ^^^^^^ meta.column-name.sql
--                                                                                                                          ^ punctuation.section.arguments.end.sql
--                                                                                                                            ^^ keyword.operator.assignment.as.sql
--                                                                                                                               ^^^^^ meta.alias.column.sql
--                                                                                                                                     ^^^ keyword.other.dml.sql
--                                                                                                                                         ^^^ keyword.other.dml.sql
--                                                                                                                                             ^^^ keyword.other.dml.sql
--                                                                                                                                                 ^^^^^ keyword.other.dml.sql
--                                                                                                                                                       ^^^^^ keyword.other.dml.sql
--                                                                                                                                                             ^^^^^ keyword.other.dml.sql
--                                                                                                                                                                   ^^^^ keyword.other.dml.sql
--                                                                                                                                                                        ^^^^ keyword.other.dml.sql
--                                                                                                                                                                             ^^^^ keyword.other.dml.sql
--                                                                                                                                                                                  ^^^ keyword.other.dml.sql
--                                                                                                                                                                                      ^^^^^^^ keyword.other.dml.sql
--                                                                                                                                                                                              ^ punctuation.section.group.begin.sql
--                                                                                                                                                                                               ^ variable.other.pattern.sql
--                                                                                                                                                                                                 ^ variable.other.pattern.sql
--                                                                                                                                                                                                  ^ keyword.operator.quantifier.sql
--                                                                                                                                                                                                    ^ variable.other.pattern.sql
--                                                                                                                                                                                                     ^ keyword.operator.quantifier.sql
--                                                                                                                                                                                                      ^ punctuation.section.group.end.sql
--                                                                                                                                                                                                        ^^^^^^ keyword.other.dml.sql
--                                                                                                                                                                                                               ^^ variable.other.pattern.sql
--                                                                                                                                                                                                                  ^ keyword.operator.assignment.sql
--                                                                                                                                                                                                                    ^ punctuation.section.group.begin.sql
--                                                                                                                                                                                                                     ^ variable.other.pattern.sql
--                                                                                                                                                                                                                      ^ punctuation.separator.sequence.sql
--                                                                                                                                                                                                                        ^ variable.other.pattern.sql
--                                                                                                                                                                                                                         ^ punctuation.section.group.end.sql
--                                                                                                                                                                                                                           ^^^^^^ keyword.other.dml.sql
--                                                                                                                                                                                                                                  ^ variable.other.pattern.sql
--                                                                                                                                                                                                                                    ^^ keyword.operator.assignment.as.sql
--                                                                                                                                                                                                                                       ^ meta.column-name.sql
--                                                                                                                                                                                                                                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                                                                                                                         ^^^^^ meta.column-name.sql
--                                                                                                                                                                                                                                               ^ keyword.operator.comparison.sql
--                                                                                                                                                                                                                                                 ^^^^ support.function.sql
--                                                                                                                                                                                                                                                     ^ punctuation.section.arguments.begin.sql
--                                                                                                                                                                                                                                                      ^ meta.column-name.sql
--                                                                                                                                                                                                                                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                                                                                                                                        ^^^^^ meta.column-name.sql
--                                                                                                                                                                                                                                                             ^ punctuation.section.arguments.end.sql
--                                                                                                                                                                                                                                                              ^ punctuation.separator.sequence.sql
--                                                                                                                                                                                                                                                                ^ variable.other.pattern.sql
--                                                                                                                                                                                                                                                                  ^^ keyword.operator.assignment.as.sql
--                                                                                                                                                                                                                                                                     ^ meta.column-name.sql
--                                                                                                                                                                                                                                                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                                                                                                                                                       ^^^^^ meta.column-name.sql
--                                                                                                                                                                                                                                                                             ^ keyword.operator.comparison.sql
--                                                                                                                                                                                                                                                                               ^^^^ support.function.sql
--                                                                                                                                                                                                                                                                                   ^ punctuation.section.arguments.begin.sql
--                                                                                                                                                                                                                                                                                    ^ meta.column-name.sql
--                                                                                                                                                                                                                                                                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                                                                                                                                                                      ^^^^^ meta.column-name.sql
--                                                                                                                                                                                                                                                                                           ^ punctuation.section.arguments.end.sql
--                                                                                                                                                                                                                                                                                            ^ punctuation.section.group.end.sql
--                                                                                                                                                                                                                                                                                              ^^ keyword.operator.assignment.as.sql
--                                                                                                                                                                                                                                                                                                 ^^ meta.alias.table.sql
--                                                                                                                                                                                                                                                                                                   ^ punctuation.terminator.statement.sql

-- <JSON query wrapper behavior> , <JSON predicate> <JSON key uniqueness constraint>
SELECT JSON_QUERY(doc, '$.a' WITHOUT ARRAY WRAPPER), JSON_QUERY(doc, '$.b' WITH CONDITIONAL WRAPPER) FROM t WHERE doc IS JSON OBJECT WITHOUT UNIQUE KEYS AND d2 IS NOT JSON WITH UNIQUE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.without
--                           ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.without.sql
--                                                ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.without - meta.clause.with
--                                                                         ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.clause.without
--                                                                                                                                   ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.without.sql
--                                                                                                                                                      ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.without - meta.clause.with
--                                                                                                                                                                          ^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.clause.without
--                                                                                                                                                                                     ^ - meta.statement - meta.clause.with - meta.clause.without
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^ meta.column-name.sql
--                   ^ punctuation.separator.arguments.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^^^^^^^ keyword.other.json.sql
--                                   ^^^^^ storage.modifier.sql
--                                         ^^^^^^^ storage.modifier.sql
--                                                ^ punctuation.section.arguments.end.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^^^^^^^^^^ support.function.sql
--                                                             ^ punctuation.section.arguments.begin.sql
--                                                              ^^^ meta.column-name.sql
--                                                                 ^ punctuation.separator.arguments.sql
--                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                    ^^^ meta.string.sql string.quoted.single.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                         ^^^^ keyword.other.json.sql
--                                                                              ^^^^^^^^^^^ storage.modifier.sql
--                                                                                          ^^^^^^^ storage.modifier.sql
--                                                                                                 ^ punctuation.section.arguments.end.sql
--                                                                                                   ^^^^ keyword.other.dml.sql
--                                                                                                        ^ meta.table-name.sql
--                                                                                                          ^^^^^ keyword.other.dml.sql
--                                                                                                                ^^^ meta.column-name.sql
--                                                                                                                    ^^ keyword.operator.comparison.sql
--                                                                                                                       ^^^^ support.type.json.sql
--                                                                                                                            ^^^^^^ support.type.json.sql
--                                                                                                                                   ^^^^^^^ keyword.other.sql
--                                                                                                                                           ^^^^^^ storage.modifier.sql
--                                                                                                                                                  ^^^^ storage.modifier.sql
--                                                                                                                                                       ^^^ keyword.operator.logical.sql
--                                                                                                                                                           ^^ meta.column-name.sql
--                                                                                                                                                              ^^ keyword.operator.comparison.sql
--                                                                                                                                                                 ^^^ keyword.operator.logical.sql
--                                                                                                                                                                     ^^^^ support.type.json.sql
--                                                                                                                                                                          ^^^^ keyword.other.sql
--                                                                                                                                                                               ^^^^^^ storage.modifier.sql
--                                                                                                                                                                                     ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> AS <correlation name> TABLESAMPLE BERNOULLI ( <sample percentage> )
--   REPEATABLE ( <repeat argument> ) WHERE <search condition>
SELECT * FROM t AS x TABLESAMPLE BERNOULLI (10) REPEATABLE (1) WHERE x.a = 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^ meta.alias.table.sql
--                   ^^^^^^^^^^^ keyword.other.dml.sql
--                               ^^^^^^^^^ support.constant.sql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.section.group.end.sql
--                                              ^^^^^^^^^^ keyword.other.dml.sql
--                                                         ^ punctuation.section.group.begin.sql
--                                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                           ^ punctuation.section.group.end.sql
--                                                             ^^^^^ keyword.other.dml.sql
--                                                                   ^ meta.column-name.sql
--                                                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                     ^ meta.column-name.sql
--                                                                       ^ keyword.operator.comparison.sql
--                                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                          ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table function derived table> AS <correlation name> ( <derived column list> )
SELECT * FROM TABLE(arr) AS t (v);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.function-call.sql support.function.sql
--                 ^ punctuation.section.arguments.begin.sql
--                  ^^^ meta.column-name.sql
--                     ^ punctuation.section.arguments.end.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^ meta.alias.table.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> , <table name> AS <correlation name> ,
--   <collection derived table> AS <correlation name> ( <derived column list> )
--   WHERE <search condition>
SELECT * FROM t, u AS v, UNNEST(a) AS w (x) WHERE t.a = u.a;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^ meta.table-name.sql
--                 ^^ keyword.operator.assignment.as.sql
--                    ^ meta.alias.table.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^ support.function.sql
--                             ^ punctuation.section.arguments.begin.sql
--                              ^ meta.column-name.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^ meta.alias.table.sql
--                                      ^ punctuation.section.group.begin.sql
--                                       ^ meta.column-name.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^^^^ keyword.other.dml.sql
--                                                ^ meta.column-name.sql
--                                                 ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                  ^ meta.column-name.sql
--                                                    ^ keyword.operator.comparison.sql
--                                                      ^ meta.column-name.sql
--                                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                        ^ meta.column-name.sql
--                                                         ^ punctuation.terminator.statement.sql

-- SELECT * FROM <qualified join> , <qualified join> , <derived table> AS <correlation name>
SELECT * FROM a JOIN b ON a.x = b.x, c LEFT JOIN d ON c.y = d.y, (SELECT 1) AS e;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                ^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                                        ^^^^^^ meta.statement.select.sql
--                                                                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ meta.table-name.sql
--                     ^^ keyword.control.conditional.sql
--                        ^ meta.column-name.sql
--                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                          ^ meta.column-name.sql
--                            ^ keyword.operator.comparison.sql
--                              ^ meta.column-name.sql
--                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                ^ meta.column-name.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^ meta.table-name.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^^^^ keyword.other.dml.sql
--                                               ^ meta.table-name.sql
--                                                 ^^ keyword.control.conditional.sql
--                                                    ^ meta.column-name.sql
--                                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                      ^ meta.column-name.sql
--                                                        ^ keyword.operator.comparison.sql
--                                                          ^ meta.column-name.sql
--                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                            ^ meta.column-name.sql
--                                                             ^ punctuation.separator.sequence.sql
--                                                               ^ punctuation.section.group.begin.sql
--                                                                ^^^^^^ keyword.other.verb.dml.sql
--                                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                        ^ punctuation.section.group.end.sql
--                                                                          ^^ keyword.operator.assignment.as.sql
--                                                                             ^ meta.alias.table.sql
--                                                                              ^ punctuation.terminator.statement.sql

-- <normalized predicate> , <JSON predicate> , <boolean test>
SELECT a IS NOT NFKC NORMALIZED, b IS NORMALIZED, c IS NOT JSON SCALAR, d IS NOT TRUE FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                          ^^ - meta.statement
--     ^ meta.column-name.sql
--       ^^ keyword.operator.comparison.sql
--          ^^^ keyword.operator.logical.sql
--              ^^^^ constant.language.normal-form.sql
--                   ^^^^^^^^^^ constant.language.normalized.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ meta.column-name.sql
--                                 ^^ keyword.operator.comparison.sql
--                                    ^^^^^^^^^^ constant.language.normalized.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^ meta.column-name.sql
--                                                  ^^ keyword.operator.comparison.sql
--                                                     ^^^ keyword.operator.logical.sql
--                                                         ^^^^ support.type.json.sql
--                                                              ^^^^^^ support.type.json.sql
--                                                                    ^ punctuation.separator.sequence.sql
--                                                                      ^ meta.column-name.sql
--                                                                        ^^ keyword.operator.comparison.sql
--                                                                           ^^^ keyword.operator.logical.sql
--                                                                               ^^^^ constant.language.boolean.true.sql
--                                                                                    ^^^^ keyword.other.dml.sql
--                                                                                         ^ meta.table-name.sql
--                                                                                          ^ punctuation.terminator.statement.sql

-- <window function> ::= <lead or lag function> <null treatment> OVER <window specification> ,
--   <nth value function> <null treatment> OVER <window name>
SELECT lead(a, 1) IGNORE NULLS OVER (ORDER BY b), nth_value(a, 2) RESPECT NULLS OVER w FROM t WINDOW w AS (ORDER BY b);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.column-name.sql
--           ^ punctuation.separator.arguments.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.section.arguments.end.sql
--                ^^^^^^ keyword.other.sql
--                       ^^^^^ keyword.other.sql
--                             ^^^^ keyword.other.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^^^^ keyword.other.sql
--                                         ^^ keyword.other.sql
--                                            ^ meta.column-name.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^^^^^^^ support.function.sql
--                                                         ^ punctuation.section.arguments.begin.sql
--                                                          ^ meta.column-name.sql
--                                                           ^ punctuation.separator.arguments.sql
--                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                              ^ punctuation.section.arguments.end.sql
--                                                                ^^^^^^^ keyword.other.sql
--                                                                        ^^^^^ keyword.other.sql
--                                                                              ^^^^ keyword.other.sql
--                                                                                   ^ meta.window-name.sql
--                                                                                     ^^^^ keyword.other.dml.sql
--                                                                                          ^ meta.table-name.sql
--                                                                                            ^^^^^^ keyword.other.dml.sql
--                                                                                                   ^ entity.name.window.sql
--                                                                                                     ^^ keyword.operator.assignment.as.sql
--                                                                                                        ^ punctuation.section.group.begin.sql
--                                                                                                         ^^^^^ keyword.other.sql
--                                                                                                               ^^ keyword.other.sql
--                                                                                                                  ^ meta.column-name.sql
--                                                                                                                   ^ punctuation.section.group.end.sql
--                                                                                                                    ^ punctuation.terminator.statement.sql

-- <hexadecimal integer> , <octal integer> , <binary integer> ,
--   <digits> ::= <digit> [ { [ _ ] <digit> }... ]
SELECT 0xFF, 0X_1f, 0o755, 0b1010_0101, 1_000_000, 1.618_034, .5_0, 6.02_2e2_3;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^ meta.number.integer.hexadecimal.sql constant.numeric.base.sql
--       ^^ meta.number.integer.hexadecimal.sql constant.numeric.value.sql
--         ^ punctuation.separator.sequence.sql
--           ^^ meta.number.integer.hexadecimal.sql constant.numeric.base.sql
--             ^^^ meta.number.integer.hexadecimal.sql constant.numeric.value.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^ meta.number.integer.octal.sql constant.numeric.base.sql
--                    ^^^ meta.number.integer.octal.sql constant.numeric.value.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^ meta.number.integer.binary.sql constant.numeric.base.sql
--                           ^^^^^^^^^ meta.number.integer.binary.sql constant.numeric.value.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^^^^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                                  ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                                   ^^^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                                          ^ punctuation.separator.sequence.sql
--                                                            ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                                             ^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                                                ^ punctuation.separator.sequence.sql
--                                                                  ^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                                                   ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                                                    ^^^^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                                                            ^ punctuation.terminator.statement.sql

-- <digits> (invalid underscores and digits)
SELECT 1__0, 1_, 0x_, 0o8;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ - constant.numeric
--         ^ punctuation.separator.sequence.sql
--           ^^ - constant.numeric
--             ^ punctuation.separator.sequence.sql
--               ^^^ - constant.numeric
--                  ^ punctuation.separator.sequence.sql
--                    ^^^ - constant.numeric
--                       ^ punctuation.terminator.statement.sql

-- <JSON parse> , <any value function> , <function call>
SELECT JSON('{"a": 1}' WITH UNIQUE KEYS), any_value(b), greatest(a, 1), lpad(c, 5, '*') FROM t GROUP BY a;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--           ^^^^^ meta.string.sql string.quoted.single.sql
--                 ^^ meta.string.sql string.quoted.single.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^^^^ keyword.other.json.sql
--                          ^^^^^^ storage.modifier.sql
--                                 ^^^^ storage.modifier.sql
--                                     ^ punctuation.section.arguments.end.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^^^^ support.function.aggregate.sql
--                                                 ^ punctuation.section.arguments.begin.sql
--                                                  ^ meta.column-name.sql
--                                                   ^ punctuation.section.arguments.end.sql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^^^^^^^^ support.function.sql
--                                                              ^ punctuation.section.arguments.begin.sql
--                                                               ^ meta.column-name.sql
--                                                                ^ punctuation.separator.arguments.sql
--                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                   ^ punctuation.section.arguments.end.sql
--                                                                    ^ punctuation.separator.sequence.sql
--                                                                      ^^^^ support.function.sql
--                                                                          ^ punctuation.section.arguments.begin.sql
--                                                                           ^ meta.column-name.sql
--                                                                            ^ punctuation.separator.arguments.sql
--                                                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                               ^ punctuation.separator.arguments.sql
--                                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                  ^ meta.string.sql string.quoted.single.sql
--                                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                    ^ punctuation.section.arguments.end.sql
--                                                                                      ^^^^ keyword.other.dml.sql
--                                                                                           ^ meta.table-name.sql
--                                                                                             ^^^^^ keyword.other.dml.sql
--                                                                                                   ^^ keyword.other.dml.sql
--                                                                                                      ^ meta.column-name.sql
--                                                                                                       ^ punctuation.terminator.statement.sql

-- <JSON simplified accessor> ::= <value expression primary> . <JSON member> [ <array element> ]
SELECT t.j.foo.bar[2] FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^ meta.column-name.sql
--        ^ meta.column-name.sql punctuation.accessor.dot.sql
--         ^^^ meta.column-name.sql
--            ^ meta.column-name.sql punctuation.accessor.dot.sql
--             ^^^ meta.column-name.sql
--                ^ meta.brackets.sql punctuation.section.brackets.begin.sql
--                 ^ meta.brackets.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ meta.brackets.sql punctuation.section.brackets.end.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^ meta.table-name.sql
--                          ^ punctuation.terminator.statement.sql

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH <graph pattern>
--   <graph pattern where clause> <graph table columns clause> ) AS <correlation name>
SELECT * FROM GRAPH_TABLE (g
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.other-name.sql

  MATCH p = ANY SHORTEST (a IS person WHERE a.name = 'Alice') -[:ownerof]-> (:account)
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^^ keyword.other.graph.sql
--      ^ variable.other.graph.sql
--        ^ keyword.operator.assignment.sql
--          ^^^ storage.modifier.sql
--              ^^^^^^^^ storage.modifier.sql
--                       ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                        ^ meta.graph.vertex.sql variable.other.graph.sql
--                          ^^ meta.graph.vertex.sql keyword.operator.comparison.sql
--                             ^^^^^^ meta.graph.vertex.sql storage.type.label.sql
--                                    ^^^^^ meta.graph.vertex.sql keyword.other.dml.sql
--                                          ^ meta.graph.vertex.sql meta.column-name.sql
--                                           ^ meta.graph.vertex.sql meta.column-name.sql punctuation.accessor.dot.sql
--                                            ^^^^ meta.graph.vertex.sql meta.column-name.sql
--                                                 ^ meta.graph.vertex.sql keyword.operator.comparison.sql
--                                                   ^ meta.graph.vertex.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^^^^^ meta.graph.vertex.sql meta.string.sql string.quoted.single.sql
--                                                         ^ meta.graph.vertex.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                          ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                            ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                             ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                                              ^ meta.graph.edge.sql punctuation.separator.label.sql
--                                                               ^^^^^^^ meta.graph.edge.sql storage.type.label.sql
--                                                                      ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                                                       ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                                          ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                                                           ^ meta.graph.vertex.sql punctuation.separator.label.sql
--                                                                            ^^^^^^^ meta.graph.vertex.sql storage.type.label.sql
--                                                                                   ^ meta.graph.vertex.sql punctuation.section.group.end.sql

    -[t IS transaction|transfer]- (x) <-[]- (o:person|!company&%)
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^ meta.graph.edge.sql keyword.operator.edge.sql
--   ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--    ^ meta.graph.edge.sql variable.other.graph.sql
--      ^^ meta.graph.edge.sql keyword.operator.comparison.sql
--         ^^^^^^^^^^^ meta.graph.edge.sql storage.type.label.sql
--                    ^ meta.graph.edge.sql keyword.operator.logical.sql
--                     ^^^^^^^^ meta.graph.edge.sql storage.type.label.sql
--                             ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                              ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                 ^ meta.graph.vertex.sql variable.other.graph.sql
--                                  ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                    ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                      ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                       ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                        ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                          ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                           ^ meta.graph.vertex.sql variable.other.graph.sql
--                                            ^ meta.graph.vertex.sql punctuation.separator.label.sql
--                                             ^^^^^^ meta.graph.vertex.sql storage.type.label.sql
--                                                   ^ meta.graph.vertex.sql keyword.operator.logical.sql
--                                                    ^ meta.graph.vertex.sql keyword.operator.logical.sql
--                                                     ^^^^^^^ meta.graph.vertex.sql storage.type.label.sql
--                                                            ^ meta.graph.vertex.sql keyword.operator.logical.sql
--                                                             ^ meta.graph.vertex.sql constant.other.wildcard.percent.sql
--                                                              ^ meta.graph.vertex.sql punctuation.section.group.end.sql

  WHERE a.id <> o.id
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^^ keyword.other.dml.sql
--      ^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^^ meta.column-name.sql
--           ^^ keyword.operator.comparison.sql
--              ^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                ^^ meta.column-name.sql

  COLUMNS (o.name AS owner_name, t.amount)) AS ft;
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                               ^ - meta.statement
--^^^^^^^ keyword.other.graph.sql
--        ^ punctuation.section.group.begin.sql
--         ^ meta.column-name.sql
--          ^ meta.column-name.sql punctuation.accessor.dot.sql
--           ^^^^ meta.column-name.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^^^^^^^^ meta.alias.column.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ meta.column-name.sql
--                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                 ^^^^^^ meta.column-name.sql
--                                       ^ punctuation.section.group.end.sql
--                                        ^ punctuation.section.arguments.end.sql
--                                          ^^ keyword.operator.assignment.as.sql
--                                             ^^ meta.alias.table.sql
--                                               ^ punctuation.terminator.statement.sql

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH <path pattern list>
--   <graph table rows clause> <graph table columns clause> ) WHERE <source predicate> AND
--   <labeled predicate>
SELECT * FROM GRAPH_TABLE (g MATCH (a) (-[e]-> (x) WHERE x.h > 1){1,3} (b)
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.other-name.sql
--                           ^^^^^ keyword.other.graph.sql
--                                 ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                  ^ meta.graph.vertex.sql variable.other.graph.sql
--                                   ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                       ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                        ^ meta.graph.edge.sql variable.other.graph.sql
--                                         ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                          ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                             ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                              ^ meta.graph.vertex.sql variable.other.graph.sql
--                                               ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                 ^^^^^ keyword.other.dml.sql
--                                                       ^ meta.column-name.sql
--                                                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                         ^ meta.column-name.sql
--                                                           ^ keyword.operator.comparison.sql
--                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                              ^ punctuation.section.group.end.sql
--                                                               ^^^^^ keyword.operator.quantifier.sql
--                                                                     ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                                                      ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                                       ^ meta.graph.vertex.sql punctuation.section.group.end.sql

  , (a)->(c)<-(d)~(e)<->(f)-(g) <~[]~ (h) ~[]~> (i) ONE ROW PER VERTEX (v) COLUMNS (b.*))
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^ punctuation.separator.sequence.sql
--  ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--   ^ meta.graph.vertex.sql variable.other.graph.sql
--    ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--     ^^ keyword.operator.edge.sql
--       ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--        ^ meta.graph.vertex.sql variable.other.graph.sql
--         ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--          ^^ keyword.operator.edge.sql
--            ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--             ^ meta.graph.vertex.sql variable.other.graph.sql
--              ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--               ^ keyword.operator.edge.sql
--                ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                 ^ meta.graph.vertex.sql variable.other.graph.sql
--                  ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                   ^^^ keyword.operator.edge.sql
--                      ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                       ^ meta.graph.vertex.sql variable.other.graph.sql
--                        ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                         ^ keyword.operator.edge.sql
--                          ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                           ^ meta.graph.vertex.sql variable.other.graph.sql
--                            ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                              ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                 ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                  ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                    ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                     ^ meta.graph.vertex.sql variable.other.graph.sql
--                                      ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                        ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                         ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                          ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                           ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                              ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                               ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                  ^^^ keyword.other.graph.sql
--                                                      ^^^ keyword.other.graph.sql
--                                                          ^^^ keyword.other.graph.sql
--                                                              ^^^^^^ keyword.other.graph.sql
--                                                                     ^ punctuation.section.group.begin.sql
--                                                                      ^ meta.column-name.sql
--                                                                       ^ punctuation.section.group.end.sql
--                                                                         ^^^^^^^ keyword.other.graph.sql
--                                                                                 ^ punctuation.section.group.begin.sql
--                                                                                  ^ meta.column-name.sql
--                                                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                    ^ meta.column-name.sql constant.other.wildcard.asterisk.sql
--                                                                                     ^ punctuation.section.group.end.sql
--                                                                                      ^ punctuation.section.arguments.end.sql

WHERE x IS SOURCE OF e AND y IS NOT LABELED person|company;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                        ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^ meta.column-name.sql
--      ^^ keyword.operator.comparison.sql
--         ^^^^^^ keyword.operator.comparison.sql
--                ^^ keyword.operator.comparison.sql
--                   ^ meta.column-name.sql
--                     ^^^ keyword.operator.logical.sql
--                         ^ meta.column-name.sql
--                           ^^ keyword.operator.comparison.sql
--                              ^^^ keyword.operator.logical.sql
--                                  ^^^^^^^ keyword.operator.comparison.sql
--                                          ^^^^^^ storage.type.label.sql
--                                                ^ keyword.operator.logical.sql
--                                                 ^^^^^^^ storage.type.label.sql
--                                                        ^ punctuation.terminator.statement.sql

-- <destination predicate> ::= <node reference> IS DESTINATION OF <edge reference>
SELECT 1 FROM t WHERE x IS DESTINATION OF e;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^^^^^^^^^^^ keyword.operator.comparison.sql
--                                     ^^ keyword.operator.comparison.sql
--                                        ^ meta.column-name.sql
--                                         ^ punctuation.terminator.statement.sql

-- SELECT DISTINCT <select list> FROM <table name>
SELECT DISTINCT a, b FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ keyword.other.dml.sql
--              ^ meta.column-name.sql
--               ^ punctuation.separator.sequence.sql
--                 ^ meta.column-name.sql
--                   ^^^^ keyword.other.dml.sql
--                        ^ meta.table-name.sql
--                         ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> GROUP BY DISTINCT <grouping element list>
--   ORDER BY <sort specification> ASC
SELECT a, COUNT(*) FROM t GROUP BY DISTINCT a ORDER BY a ASC;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ punctuation.separator.sequence.sql
--        ^^^^^ support.function.aggregate.sql
--             ^ punctuation.section.arguments.begin.sql
--              ^ constant.other.wildcard.asterisk.sql
--               ^ punctuation.section.arguments.end.sql
--                 ^^^^ keyword.other.dml.sql
--                      ^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
--                              ^^ keyword.other.dml.sql
--                                 ^^^^^^^^ keyword.other.dml.sql
--                                          ^ meta.column-name.sql
--                                            ^^^^^ keyword.other.dml.sql
--                                                  ^^ keyword.other.dml.sql
--                                                     ^ meta.column-name.sql
--                                                       ^^^ keyword.other.order.sql
--                                                          ^ punctuation.terminator.statement.sql

-- <query expression body> UNION DISTINCT <query term> INTERSECT ALL <query primary>
SELECT a FROM t UNION DISTINCT SELECT a FROM u INTERSECT ALL SELECT a FROM v;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^^^^ keyword.other.dml.sql
--                             ^^^^^^ keyword.other.verb.dml.sql
--                                    ^ meta.column-name.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                             ^^^^^^^^^ keyword.other.dml.sql
--                                                       ^^^ keyword.other.dml.sql
--                                                           ^^^^^^ keyword.other.verb.dml.sql
--                                                                  ^ meta.column-name.sql
--                                                                    ^^^^ keyword.other.dml.sql
--                                                                         ^ meta.table-name.sql
--                                                                          ^ punctuation.terminator.statement.sql

-- <like predicate> ::= <row value predicand> [ NOT ] LIKE <pattern> ESCAPE <escape character>
SELECT * FROM t WHERE a LIKE 'x%' AND b NOT LIKE 'y\_%' ESCAPE '\';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^ keyword.operator.comparison.sql
--                           ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^ meta.string.like.sql string.quoted.single.sql
--                             ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                              ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^ meta.column-name.sql
--                                      ^^^ keyword.operator.logical.sql
--                                          ^^^^ keyword.operator.comparison.sql
--                                               ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                ^ meta.string.like.sql string.quoted.single.sql
--                                                 ^^ meta.string.like.sql string.quoted.single.sql constant.character.escape.sql
--                                                   ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                                    ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                      ^^^^^^ keyword.operator.word.sql
--                                                             ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                              ^ meta.string.escape.sql string.quoted.single.sql constant.character.escape.sql
--                                                               ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                ^ punctuation.terminator.statement.sql

-- <similar predicate> ::= <row value predicand> [ NOT ] SIMILAR TO <pattern>
SELECT * FROM t WHERE a SIMILAR TO '(x|y)%' AND b NOT SIMILAR TO 'z%';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ meta.string.like.sql string.quoted.single.sql
--                                   ^^^^ meta.string.like.sql string.quoted.single.sql
--                                       ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                        ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^^^ keyword.operator.logical.sql
--                                              ^ meta.column-name.sql
--                                                ^^^ keyword.operator.logical.sql
--                                                    ^^^^^^^ keyword.operator.comparison.sql
--                                                            ^^ keyword.operator.comparison.sql
--                                                               ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                ^ meta.string.like.sql string.quoted.single.sql
--                                                                 ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                                                  ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- <null predicate> ::= <row value predicand> IS [ NOT ] NULL
SELECT * FROM t WHERE a IS NULL AND b IS NOT NULL;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^^^^ constant.language.null.sql
--                              ^^^ keyword.operator.logical.sql
--                                  ^ meta.column-name.sql
--                                    ^^ keyword.operator.comparison.sql
--                                       ^^^ keyword.operator.logical.sql
--                                           ^^^^ constant.language.null.sql
--                                               ^ punctuation.terminator.statement.sql

-- <between predicate> ::= <row value predicand> NOT BETWEEN ASYMMETRIC <row value predicand>
--   AND <row value predicand> ,
--   <in predicate> ::= <row value predicand> NOT IN <in predicate value>
SELECT * FROM t WHERE a NOT BETWEEN ASYMMETRIC 1 AND 5 AND b NOT IN (1, 2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^ keyword.operator.logical.sql
--                          ^^^^^^^ keyword.operator.comparison.sql
--                                  ^^^^^^^^^^ keyword.operator.comparison.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                               ^^^ keyword.operator.comparison.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                     ^^^ keyword.operator.logical.sql
--                                                         ^ meta.column-name.sql
--                                                           ^^^ keyword.operator.logical.sql
--                                                               ^^ keyword.operator.comparison.sql
--                                                                  ^ punctuation.section.group.begin.sql
--                                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                    ^ punctuation.separator.sequence.sql
--                                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                       ^ punctuation.section.group.end.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- <match predicate> ::= <row value predicand> MATCH UNIQUE SIMPLE <table subquery>
SELECT * FROM t WHERE a MATCH UNIQUE SIMPLE (SELECT a FROM u);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                           ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                          ^ meta.statement.select.sql
--                                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^ keyword.operator.logical.sql
--                            ^^^^^^ keyword.operator.logical.sql
--                                   ^^^^^^ keyword.operator.logical.sql
--                                          ^ punctuation.section.group.begin.sql
--                                           ^^^^^^ keyword.other.verb.dml.sql
--                                                  ^ meta.column-name.sql
--                                                    ^^^^ keyword.other.dml.sql
--                                                         ^ meta.table-name.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.terminator.statement.sql

-- <match predicate> ::= <row value predicand> MATCH PARTIAL | FULL <table subquery>
SELECT * FROM t WHERE a MATCH PARTIAL (SELECT a FROM u) OR b MATCH FULL (SELECT b FROM u);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                     ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                    ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                       ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                                                      ^ meta.statement.select.sql
--                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^ keyword.operator.logical.sql
--                            ^^^^^^^ keyword.operator.logical.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^^^^^^ keyword.other.verb.dml.sql
--                                            ^ meta.column-name.sql
--                                              ^^^^ keyword.other.dml.sql
--                                                   ^ meta.table-name.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                      ^^ keyword.operator.logical.sql
--                                                         ^ meta.column-name.sql
--                                                           ^^^^^ keyword.operator.logical.sql
--                                                                 ^^^^ keyword.operator.logical.sql
--                                                                      ^ punctuation.section.group.begin.sql
--                                                                       ^^^^^^ keyword.other.verb.dml.sql
--                                                                              ^ meta.column-name.sql
--                                                                                ^^^^ keyword.other.dml.sql
--                                                                                     ^ meta.table-name.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- <quantified comparison predicate> ::= <row value predicand> <comp op> ANY <table subquery>
SELECT * FROM t WHERE a = ANY (SELECT a FROM u);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                             ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                            ^ meta.statement.select.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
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
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.terminator.statement.sql

-- <boolean test> ::= <boolean primary> IS FALSE , <boolean factor> ::= NOT <boolean test>
SELECT * FROM t WHERE a IS FALSE OR NOT b;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^^^^^ constant.language.boolean.false.sql
--                               ^^ keyword.operator.logical.sql
--                                  ^^^ keyword.operator.logical.sql
--                                      ^ meta.column-name.sql
--                                       ^ punctuation.terminator.statement.sql

-- <simple case> ::= CASE <case operand> WHEN <when operand list> THEN <result> ELSE <result> END
SELECT CASE a WHEN 1 THEN 'one' WHEN 2 THEN 'two' ELSE 'many' END FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^ meta.statement.select.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql
--                                                               ^^^^^^^ meta.statement.select.sql
--                                                                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.control.conditional.case.sql
--          ^ meta.column-name.sql
--            ^^^^ keyword.control.conditional.when.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^^^^ keyword.control.conditional.then.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                         ^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                              ^^^^ keyword.control.conditional.when.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^^^^ keyword.control.conditional.then.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                           ^^^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^^^^ keyword.control.conditional.else.sql
--                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                      ^^^^ meta.string.sql string.quoted.single.sql
--                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                            ^^^ keyword.control.conditional.end.sql
--                                                                ^^^^ keyword.other.dml.sql
--                                                                     ^ meta.table-name.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- <trim function> ::= TRIM ( BOTH <trim character> FROM <trim source> ) ,
--   TRIM ( TRAILING FROM <trim source> ) , TRIM ( <trim source> )
SELECT TRIM(BOTH 'x' FROM a), TRIM(TRAILING FROM b), TRIM(c) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^^^^ keyword.other.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^ meta.string.sql string.quoted.single.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^^^ keyword.other.sql
--                        ^ meta.column-name.sql
--                         ^ punctuation.section.arguments.end.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^ support.function.sql
--                                ^ punctuation.section.arguments.begin.sql
--                                 ^^^^^^^^ keyword.other.sql
--                                          ^^^^ keyword.other.sql
--                                               ^ meta.column-name.sql
--                                                ^ punctuation.section.arguments.end.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^^^^ support.function.sql
--                                                       ^ punctuation.section.arguments.begin.sql
--                                                        ^ meta.column-name.sql
--                                                         ^ punctuation.section.arguments.end.sql
--                                                           ^^^^ keyword.other.dml.sql
--                                                                ^ meta.table-name.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- <character substring function> ::= SUBSTRING ( <character value expression>
--   FROM <start position> )
SELECT SUBSTRING(a FROM 2) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ support.function.sql
--              ^ punctuation.section.arguments.begin.sql
--               ^ meta.column-name.sql
--                 ^^^^ keyword.other.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.section.arguments.end.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^ meta.table-name.sql
--                               ^ punctuation.terminator.statement.sql

-- <collate clause> ::= COLLATE <collation name>
SELECT a FROM t ORDER BY a COLLATE c1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^^^^ keyword.other.sql
--                                 ^^ support.constant.sql
--                                   ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> ORDER BY <column name> COLLATE <schema name> . <collation name>
SELECT a FROM t ORDER BY a COLLATE s."c 1";
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^^^^ keyword.other.sql
--                                 ^ support.constant.sql
--                                  ^ support.constant.sql punctuation.accessor.dot.sql
--                                   ^ support.constant.sql punctuation.definition.identifier.begin.sql
--                                    ^ support.constant.sql
--                                      ^ support.constant.sql
--                                       ^ support.constant.sql punctuation.definition.identifier.end.sql
--                                        ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> TABLESAMPLE SYSTEM ( <sample percentage> )
SELECT * FROM t TABLESAMPLE SYSTEM (5);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^^^^^ keyword.other.dml.sql
--                          ^^^^^^ support.constant.sql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^ punctuation.section.group.end.sql
--                                    ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> INNER JOIN <table reference> ON <search condition>
--   LEFT OUTER JOIN <table reference> ON <search condition>
SELECT * FROM a INNER JOIN b ON a.x = b.x LEFT OUTER JOIN c ON b.y = c.y;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^ meta.table-name.sql
--                           ^^ keyword.control.conditional.sql
--                              ^ meta.column-name.sql
--                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                ^ meta.column-name.sql
--                                  ^ keyword.operator.comparison.sql
--                                    ^ meta.column-name.sql
--                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                      ^ meta.column-name.sql
--                                        ^^^^ keyword.other.dml.sql
--                                             ^^^^^ keyword.other.dml.sql
--                                                   ^^^^ keyword.other.dml.sql
--                                                        ^ meta.table-name.sql
--                                                          ^^ keyword.control.conditional.sql
--                                                             ^ meta.column-name.sql
--                                                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                               ^ meta.column-name.sql
--                                                                 ^ keyword.operator.comparison.sql
--                                                                   ^ meta.column-name.sql
--                                                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                     ^ meta.column-name.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table reference> RIGHT JOIN <table reference> USING ( <join column list> )
--   NATURAL LEFT JOIN <table factor>
SELECT * FROM a RIGHT JOIN b USING (x) NATURAL LEFT JOIN c;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^ meta.table-name.sql
--                           ^^^^^ keyword.other.dml.sql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^ meta.column-name.sql
--                                   ^ punctuation.section.group.end.sql
--                                     ^^^^^^^ keyword.other.dml.sql
--                                             ^^^^ keyword.other.dml.sql
--                                                  ^^^^ keyword.other.dml.sql
--                                                       ^ meta.table-name.sql
--                                                        ^ punctuation.terminator.statement.sql

-- <window frame clause> ::= RANGE BETWEEN <unsigned value specification> PRECEDING
--   AND <unsigned value specification> FOLLOWING EXCLUDE CURRENT ROW
SELECT SUM(x) OVER (ORDER BY a RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING EXCLUDE CURRENT ROW) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--            ^^^^ keyword.other.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^ keyword.other.sql
--                        ^^ keyword.other.sql
--                           ^ meta.column-name.sql
--                             ^^^^^ keyword.other.sql
--                                   ^^^^^^^ keyword.other.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^^^^^^^^^ keyword.other.sql
--                                                       ^^^ keyword.operator.logical.sql
--                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^^^^^^^^^ keyword.other.sql
--                                                                       ^^^^^^^ keyword.other.sql
--                                                                               ^^^^^^^ keyword.other.sql
--                                                                                       ^^^ keyword.other.sql
--                                                                                          ^ punctuation.section.group.end.sql
--                                                                                            ^^^^ keyword.other.dml.sql
--                                                                                                 ^ meta.table-name.sql
--                                                                                                  ^ punctuation.terminator.statement.sql

-- <window frame clause> ::= GROUPS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING EXCLUDE GROUP
SELECT SUM(x) OVER (ORDER BY a GROUPS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING EXCLUDE GROUP) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--            ^^^^ keyword.other.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^ keyword.other.sql
--                        ^^ keyword.other.sql
--                           ^ meta.column-name.sql
--                             ^^^^^^ keyword.other.sql
--                                    ^^^^^^^ keyword.other.sql
--                                            ^^^^^^^ keyword.other.sql
--                                                    ^^^ keyword.other.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^^^^^^^^^ keyword.other.sql
--                                                                      ^^^^^^^^^ keyword.other.sql
--                                                                                ^^^^^^^ keyword.other.sql
--                                                                                        ^^^^^ keyword.other.sql
--                                                                                             ^ punctuation.section.group.end.sql
--                                                                                               ^^^^ keyword.other.dml.sql
--                                                                                                    ^ meta.table-name.sql
--                                                                                                     ^ punctuation.terminator.statement.sql

-- <window frame clause> ::= ROWS UNBOUNDED PRECEDING EXCLUDE NO OTHERS
SELECT SUM(x) OVER (ORDER BY a ROWS UNBOUNDED PRECEDING EXCLUDE NO OTHERS) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--            ^^^^ keyword.other.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^ keyword.other.sql
--                        ^^ keyword.other.sql
--                           ^ meta.column-name.sql
--                             ^^^^ keyword.other.sql
--                                  ^^^^^^^^^ keyword.other.sql
--                                            ^^^^^^^^^ keyword.other.sql
--                                                      ^^^^^^^ keyword.other.sql
--                                                              ^^ keyword.other.sql
--                                                                 ^^^^^^ keyword.other.sql
--                                                                       ^ punctuation.section.group.end.sql
--                                                                         ^^^^ keyword.other.dml.sql
--                                                                              ^ meta.table-name.sql
--                                                                               ^ punctuation.terminator.statement.sql

-- <window specification> ::= ( <existing window name> <window order clause> )
--   <window clause> ::= WINDOW <new window name> AS ( <window partition clause> )
SELECT SUM(x) OVER (w1 ORDER BY b) FROM t WINDOW w1 AS (PARTITION BY a);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--            ^^^^ keyword.other.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^ meta.window-name.sql
--                     ^^^^^ keyword.other.sql
--                           ^^ keyword.other.sql
--                              ^ meta.column-name.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                        ^^^^^^ keyword.other.dml.sql
--                                               ^^ entity.name.window.sql
--                                                  ^^ keyword.operator.assignment.as.sql
--                                                     ^ punctuation.section.group.begin.sql
--                                                      ^^^^^^^^^ keyword.other.sql
--                                                                ^^ keyword.other.sql
--                                                                   ^ meta.column-name.sql
--                                                                    ^ punctuation.section.group.end.sql
--                                                                     ^ punctuation.terminator.statement.sql

-- <result offset clause> ::= OFFSET <offset row count> ROW
SELECT a FROM t OFFSET 1 ROW;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^^^ keyword.other.dml.sql
--                          ^ punctuation.terminator.statement.sql

-- <cast specification> ::= CAST ( NULL AS <data type> )
SELECT CAST(NULL AS INTEGER), CAST(a AS DECIMAL(10, 2)) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^^^^ constant.language.null.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^^^^^^^ storage.type.sql
--                         ^ punctuation.section.arguments.end.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^ support.function.sql
--                                ^ punctuation.section.arguments.begin.sql
--                                 ^ meta.column-name.sql
--                                   ^^ keyword.operator.assignment.as.sql
--                                      ^^^^^^^ storage.type.sql
--                                             ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                              ^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^ storage.type.sql meta.parens.sql punctuation.separator.sequence.sql
--                                                  ^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                   ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                    ^ punctuation.section.arguments.end.sql
--                                                      ^^^^ keyword.other.dml.sql
--                                                           ^ meta.table-name.sql
--                                                            ^ punctuation.terminator.statement.sql

-- <array value constructor by query> ::= ARRAY ( <query expression> ) ,
--   <multiset value constructor by query> ::= MULTISET ( <query expression> )
SELECT ARRAY(SELECT a FROM u), MULTISET(SELECT b FROM u) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^ meta.statement.select.sql
--           ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                          ^^^^^^^^^^^^ meta.statement.select.sql
--                                      ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                     ^^^^^^^^ meta.statement.select.sql
--                                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^ keyword.declaration.sql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^ keyword.other.verb.dml.sql
--                  ^ meta.column-name.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^ meta.table-name.sql
--                          ^ punctuation.section.group.end.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^^^^^ keyword.declaration.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^^^^^ keyword.other.verb.dml.sql
--                                             ^ meta.column-name.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^ meta.table-name.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                       ^^^^ keyword.other.dml.sql
--                                                            ^ meta.table-name.sql
--                                                             ^ punctuation.terminator.statement.sql

-- <general set function> ::= <set function type> ( DISTINCT <value expression> )
SELECT COUNT(DISTINCT a), SUM(b), AVG(c), MIN(d), MAX(e) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^ support.function.aggregate.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^^^^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                     ^ punctuation.section.arguments.end.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^ support.function.aggregate.sql
--                           ^ punctuation.section.arguments.begin.sql
--                            ^ meta.column-name.sql
--                             ^ punctuation.section.arguments.end.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^ support.function.aggregate.sql
--                                   ^ punctuation.section.arguments.begin.sql
--                                    ^ meta.column-name.sql
--                                     ^ punctuation.section.arguments.end.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^ support.function.aggregate.sql
--                                           ^ punctuation.section.arguments.begin.sql
--                                            ^ meta.column-name.sql
--                                             ^ punctuation.section.arguments.end.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^ support.function.aggregate.sql
--                                                   ^ punctuation.section.arguments.begin.sql
--                                                    ^ meta.column-name.sql
--                                                     ^ punctuation.section.arguments.end.sql
--                                                       ^^^^ keyword.other.dml.sql
--                                                            ^ meta.table-name.sql
--                                                             ^ punctuation.terminator.statement.sql

-- <JSON object constructor> ::= JSON_OBJECT ( ) , <JSON array constructor> ::= JSON_ARRAY ( )
SELECT JSON_OBJECT(), JSON_ARRAY() FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^ support.function.sql
--                ^ punctuation.section.arguments.begin.sql
--                 ^ punctuation.section.arguments.end.sql
--                  ^ punctuation.separator.sequence.sql
--                    ^^^^^^^^^^ support.function.sql
--                              ^ punctuation.section.arguments.begin.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                       ^ punctuation.terminator.statement.sql

-- <JSON object constructor> ::= JSON_OBJECT ( <JSON name> VALUE <JSON value expression>
--   NULL ON NULL WITH UNIQUE KEYS )
SELECT JSON_OBJECT('a' VALUE 1 NULL ON NULL WITH UNIQUE KEYS) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                          ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                          ^^^^^^^^ meta.statement.select.sql
--                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^ support.function.sql
--                ^ punctuation.section.arguments.begin.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^ meta.string.sql string.quoted.single.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^^^^^ keyword.other.json.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^^^ constant.language.null.sql
--                                  ^^ keyword.other.json.sql
--                                     ^^^^ constant.language.null.sql
--                                          ^^^^ keyword.other.json.sql
--                                               ^^^^^^ storage.modifier.sql
--                                                      ^^^^ storage.modifier.sql
--                                                          ^ punctuation.section.arguments.end.sql
--                                                            ^^^^ keyword.other.dml.sql
--                                                                 ^ meta.table-name.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- <JSON value function> ::= JSON_VALUE ( <JSON API common syntax> NULL ON EMPTY
--   DEFAULT <value expression> ON ERROR )
SELECT JSON_VALUE(doc, '$.a' NULL ON EMPTY DEFAULT 0 ON ERROR) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^ meta.column-name.sql
--                   ^ punctuation.separator.arguments.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^^^^ constant.language.null.sql
--                                ^^ keyword.other.json.sql
--                                   ^^^^^ keyword.other.json.sql
--                                         ^^^^^^^ constant.language.default.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                   ^^ keyword.other.json.sql
--                                                      ^^^^^ keyword.other.json.sql
--                                                           ^ punctuation.section.arguments.end.sql
--                                                             ^^^^ keyword.other.dml.sql
--                                                                  ^ meta.table-name.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- <JSON query> ::= JSON_QUERY ( <JSON API common syntax> RETURNING <data type>
--   FORMAT JSON ENCODING UTF8 WITH UNCONDITIONAL WRAPPER OMIT QUOTES ON SCALAR STRING )
SELECT JSON_QUERY(doc, '$.a' RETURNING VARCHAR(100) FORMAT JSON ENCODING UTF8
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^ meta.column-name.sql
--                   ^ punctuation.separator.arguments.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^^^^^^^^^ keyword.other.json.sql
--                                     ^^^^^^^ storage.type.sql
--                                            ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                             ^^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                  ^^^^^^ keyword.other.json.sql
--                                                         ^^^^ keyword.other.json.sql
--                                                              ^^^^^^^^ keyword.other.json.sql
--                                                                       ^^^^ keyword.other.json.sql

       WITH UNCONDITIONAL WRAPPER OMIT QUOTES ON SCALAR STRING) FROM t;
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                    ^ - meta.statement
--     ^^^^ keyword.other.json.sql
--          ^^^^^^^^^^^^^ storage.modifier.sql
--                        ^^^^^^^ storage.modifier.sql
--                                ^^^^ keyword.other.json.sql
--                                     ^^^^^^ keyword.other.json.sql
--                                            ^^ keyword.other.json.sql
--                                               ^^^^^^ keyword.other.json.sql
--                                                      ^^^^^^ keyword.other.json.sql
--                                                            ^ punctuation.section.arguments.end.sql
--                                                              ^^^^ keyword.other.dml.sql
--                                                                   ^ meta.table-name.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- <JSON query> ::= JSON_QUERY ( <JSON API common syntax> EMPTY ARRAY ON EMPTY
--   EMPTY OBJECT ON ERROR )
SELECT JSON_QUERY(doc, '$.a' EMPTY ARRAY ON EMPTY EMPTY OBJECT ON ERROR) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^ meta.column-name.sql
--                   ^ punctuation.separator.arguments.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^^^^^ keyword.other.json.sql
--                                 ^^^^^ keyword.other.json.sql
--                                       ^^ keyword.other.json.sql
--                                          ^^^^^ keyword.other.json.sql
--                                                ^^^^^ keyword.other.json.sql
--                                                      ^^^^^^ keyword.other.json.sql
--                                                             ^^ keyword.other.json.sql
--                                                                ^^^^^ keyword.other.json.sql
--                                                                     ^ punctuation.section.arguments.end.sql
--                                                                       ^^^^ keyword.other.dml.sql
--                                                                            ^ meta.table-name.sql
--                                                                             ^ punctuation.terminator.statement.sql

-- <JSON exists predicate> ::= JSON_EXISTS ( <JSON API common syntax> FALSE ON ERROR )
SELECT * FROM t WHERE JSON_EXISTS(doc, 'strict $.a' FALSE ON ERROR);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^^^^^^^ support.function.sql
--                               ^ punctuation.section.arguments.begin.sql
--                                ^^^ meta.column-name.sql
--                                   ^ punctuation.separator.arguments.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^^^^^^ meta.string.sql string.quoted.single.sql
--                                             ^^^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^^^^^ constant.language.boolean.false.sql
--                                                        ^^ keyword.other.json.sql
--                                                           ^^^^^ keyword.other.json.sql
--                                                                ^ punctuation.section.arguments.end.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- <JSON predicate> ::= <string value expression> IS JSON VALUE
SELECT * FROM t WHERE doc IS JSON VALUE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^ meta.column-name.sql
--                        ^^ keyword.operator.comparison.sql
--                           ^^^^ support.type.json.sql
--                                ^^^^^ support.type.json.sql
--                                     ^ punctuation.terminator.statement.sql

-- <JSON table> ::= JSON_TABLE ( <JSON API common syntax> <JSON table columns clause>
--   ERROR ON ERROR )
SELECT * FROM JSON_TABLE(doc, '$' COLUMNS (a INTEGER PATH '$.a') ERROR ON ERROR) AS jt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ support.function.sql
--                      ^ punctuation.section.arguments.begin.sql
--                       ^^^ meta.column-name.sql
--                          ^ punctuation.separator.arguments.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^^^^^ keyword.other.json.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                                           ^^^^^^^ storage.type.sql
--                                                   ^^^^ keyword.other.json.sql
--                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                         ^^^ meta.string.sql string.quoted.single.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                               ^^^^^ keyword.other.json.sql
--                                                                     ^^ keyword.other.json.sql
--                                                                        ^^^^^ keyword.other.json.sql
--                                                                             ^ punctuation.section.arguments.end.sql
--                                                                               ^^ keyword.operator.assignment.as.sql
--                                                                                  ^^ meta.alias.table.sql
--                                                                                    ^ punctuation.terminator.statement.sql

-- <JSON table formatted column definition> ::= <column name> <data type> FORMAT JSON
--   PATH <JSON table column path specification>
SELECT * FROM JSON_TABLE(doc, '$' COLUMNS (j VARCHAR(100) FORMAT JSON PATH '$.j')) AS jt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ support.function.sql
--                      ^ punctuation.section.arguments.begin.sql
--                       ^^^ meta.column-name.sql
--                          ^ punctuation.separator.arguments.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^^^^^ keyword.other.json.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                                           ^^^^^^^ storage.type.sql
--                                                  ^ storage.type.sql meta.parens.sql punctuation.definition.parens.begin.sql
--                                                   ^^^ storage.type.sql meta.parens.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ storage.type.sql meta.parens.sql punctuation.definition.parens.end.sql
--                                                        ^^^^^^ keyword.other.json.sql
--                                                               ^^^^ keyword.other.json.sql
--                                                                    ^^^^ keyword.other.json.sql
--                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                          ^^^ meta.string.sql string.quoted.single.sql
--                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                              ^ punctuation.section.group.end.sql
--                                                                               ^ punctuation.section.arguments.end.sql
--                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                    ^^ meta.alias.table.sql
--                                                                                      ^ punctuation.terminator.statement.sql

-- <regular expression substring function> ::= SUBSTRING ( <character value expression>
--   SIMILAR <character value expression> ESCAPE <escape character> )
SELECT SUBSTRING(a SIMILAR '%#"x#"%' ESCAPE '#') FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ support.function.sql
--              ^ punctuation.section.arguments.begin.sql
--               ^ meta.column-name.sql
--                 ^^^^^^^ keyword.other.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^^^^^^ keyword.other.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                           ^ meta.string.sql string.quoted.single.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                             ^ punctuation.section.arguments.end.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^ meta.table-name.sql
--                                                     ^ punctuation.terminator.statement.sql

-- <query system time period specification> ::= FOR SYSTEM_TIME BETWEEN <point in time 1>
--   AND <point in time 2>
SELECT * FROM h FOR SYSTEM_TIME BETWEEN TIMESTAMP '2024-01-01' AND TIMESTAMP '2025-01-01';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^^ keyword.other.dml.sql
--                              ^^^^^^^ keyword.operator.comparison.sql
--                                      ^^^^^^^^^ storage.type.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                 ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                             ^^^ keyword.operator.comparison.sql
--                                                                 ^^^^^^^^^ storage.type.sql
--                                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                            ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- <query system time period specification> ::= FOR SYSTEM_TIME FROM <point in time 1>
--   TO <point in time 2>
SELECT * FROM h FOR SYSTEM_TIME FROM TIMESTAMP '2024-01-01' TO TIMESTAMP '2025-01-01';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^^ keyword.other.dml.sql
--                              ^^^^ keyword.operator.comparison.sql
--                                   ^^^^^^^^^ storage.type.sql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                          ^^ keyword.operator.comparison.sql
--                                                             ^^^^^^^^^ storage.type.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                        ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                   ^ punctuation.terminator.statement.sql

-- <row pattern recognition clause> ::= MATCH_RECOGNIZE ( ALL ROWS PER MATCH
--   AFTER MATCH SKIP TO NEXT ROW PATTERN ( <row pattern> ) DEFINE <row pattern definition> )
SELECT * FROM t MATCH_RECOGNIZE (ALL ROWS PER MATCH AFTER MATCH SKIP TO NEXT ROW
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^ keyword.other.dml.sql
--                                   ^^^^ keyword.other.dml.sql
--                                        ^^^ keyword.other.dml.sql
--                                            ^^^^^ keyword.other.dml.sql
--                                                  ^^^^^ keyword.other.dml.sql
--                                                        ^^^^^ keyword.other.dml.sql
--                                                              ^^^^ keyword.other.dml.sql
--                                                                   ^^ keyword.other.dml.sql
--                                                                      ^^^^ keyword.other.dml.sql
--                                                                           ^^^ keyword.other.dml.sql

       PATTERN (a | b{2,3}) DEFINE a AS a.x > 0, b AS b.x < 0) AS mr;
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                  ^ - meta.statement
--     ^^^^^^^ keyword.other.dml.sql
--             ^ punctuation.section.group.begin.sql
--              ^ variable.other.pattern.sql
--                ^ keyword.operator.sql
--                  ^ variable.other.pattern.sql
--                   ^^^^^ keyword.operator.quantifier.sql
--                        ^ punctuation.section.group.end.sql
--                          ^^^^^^ keyword.other.dml.sql
--                                 ^ variable.other.pattern.sql
--                                   ^^ keyword.operator.assignment.as.sql
--                                      ^ meta.column-name.sql
--                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                        ^ meta.column-name.sql
--                                          ^ keyword.operator.comparison.sql
--                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^ variable.other.pattern.sql
--                                                 ^^ keyword.operator.assignment.as.sql
--                                                    ^ meta.column-name.sql
--                                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                      ^ meta.column-name.sql
--                                                        ^ keyword.operator.comparison.sql
--                                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                           ^ punctuation.section.group.end.sql
--                                                             ^^ keyword.operator.assignment.as.sql
--                                                                ^^ meta.alias.table.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH <path pattern prefix>
--   <path pattern expression> <graph table columns clause> )
SELECT * FROM GRAPH_TABLE (g MATCH ALL SHORTEST (a)-[e]->+(b) COLUMNS (a.id)) AS gt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.other-name.sql
--                           ^^^^^ keyword.other.graph.sql
--                                 ^^^ storage.modifier.sql
--                                     ^^^^^^^^ storage.modifier.sql
--                                              ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                               ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                 ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                  ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                                   ^ meta.graph.edge.sql variable.other.graph.sql
--                                                    ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                                     ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                       ^ keyword.operator.quantifier.sql
--                                                        ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                                         ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                          ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                            ^^^^^^^ keyword.other.graph.sql
--                                                                    ^ punctuation.section.group.begin.sql
--                                                                     ^ meta.column-name.sql
--                                                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                       ^^ meta.column-name.sql
--                                                                         ^ punctuation.section.group.end.sql
--                                                                          ^ punctuation.section.arguments.end.sql
--                                                                            ^^ keyword.operator.assignment.as.sql
--                                                                               ^^ meta.alias.table.sql
--                                                                                 ^ punctuation.terminator.statement.sql

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH TRAIL PATH
--   <path pattern expression> KEEP SIMPLE <graph table columns clause> )
SELECT * FROM GRAPH_TABLE (g MATCH TRAIL PATH (a)-[e]->*(b) KEEP SIMPLE COLUMNS (a.id)) AS gt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.other-name.sql
--                           ^^^^^ keyword.other.graph.sql
--                                 ^^^^^ storage.modifier.sql
--                                       ^^^^ storage.modifier.sql
--                                            ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                             ^ meta.graph.vertex.sql variable.other.graph.sql
--                                              ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                               ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                                 ^ meta.graph.edge.sql variable.other.graph.sql
--                                                  ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                                   ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                     ^ keyword.operator.quantifier.sql
--                                                      ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                                       ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                        ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                          ^^^^ keyword.other.graph.sql
--                                                               ^^^^^^ storage.modifier.sql
--                                                                      ^^^^^^^ keyword.other.graph.sql
--                                                                              ^ punctuation.section.group.begin.sql
--                                                                               ^ meta.column-name.sql
--                                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                 ^^ meta.column-name.sql
--                                                                                   ^ punctuation.section.group.end.sql
--                                                                                    ^ punctuation.section.arguments.end.sql
--                                                                                      ^^ keyword.operator.assignment.as.sql
--                                                                                         ^^ meta.alias.table.sql
--                                                                                           ^ punctuation.terminator.statement.sql

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH ACYCLIC
--   <path pattern expression> ONE ROW PER MATCH <graph table columns clause> )
SELECT * FROM GRAPH_TABLE (g MATCH ACYCLIC (a)-[e]->?(b) ONE ROW PER MATCH COLUMNS (a.id)) AS gt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.other-name.sql
--                           ^^^^^ keyword.other.graph.sql
--                                 ^^^^^^^ storage.modifier.sql
--                                         ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                          ^ meta.graph.vertex.sql variable.other.graph.sql
--                                           ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                            ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                             ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                              ^ meta.graph.edge.sql variable.other.graph.sql
--                                               ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                                ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                  ^ keyword.operator.quantifier.sql
--                                                   ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                                    ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                     ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                       ^^^ keyword.other.graph.sql
--                                                           ^^^ keyword.other.graph.sql
--                                                               ^^^ keyword.other.graph.sql
--                                                                   ^^^^^ keyword.other.graph.sql
--                                                                         ^^^^^^^ keyword.other.graph.sql
--                                                                                 ^ punctuation.section.group.begin.sql
--                                                                                  ^ meta.column-name.sql
--                                                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                    ^^ meta.column-name.sql
--                                                                                      ^ punctuation.section.group.end.sql
--                                                                                       ^ punctuation.section.arguments.end.sql
--                                                                                         ^^ keyword.operator.assignment.as.sql
--                                                                                            ^^ meta.alias.table.sql
--                                                                                              ^ punctuation.terminator.statement.sql

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH ANY <number of paths>
--   <path pattern expression> ONE ROW PER STEP ( <element variable> , ... )
--   <graph table columns clause> )
SELECT * FROM GRAPH_TABLE (g MATCH ANY 2 (a)-[e]->{2}(b) ONE ROW PER STEP (v, e, w) COLUMNS (a.id)) AS gt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.other-name.sql
--                           ^^^^^ keyword.other.graph.sql
--                                 ^^^ storage.modifier.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                       ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                        ^ meta.graph.vertex.sql variable.other.graph.sql
--                                         ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                          ^ meta.graph.edge.sql keyword.operator.edge.sql
--                                           ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                            ^ meta.graph.edge.sql variable.other.graph.sql
--                                             ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                              ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                ^^^ keyword.operator.quantifier.sql
--                                                   ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                                    ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                     ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                       ^^^ keyword.other.graph.sql
--                                                           ^^^ keyword.other.graph.sql
--                                                               ^^^ keyword.other.graph.sql
--                                                                   ^^^^ keyword.other.graph.sql
--                                                                        ^ punctuation.section.group.begin.sql
--                                                                         ^ meta.column-name.sql
--                                                                          ^ punctuation.separator.sequence.sql
--                                                                            ^ meta.column-name.sql
--                                                                             ^ punctuation.separator.sequence.sql
--                                                                               ^ meta.column-name.sql
--                                                                                ^ punctuation.section.group.end.sql
--                                                                                  ^^^^^^^ keyword.other.graph.sql
--                                                                                          ^ punctuation.section.group.begin.sql
--                                                                                           ^ meta.column-name.sql
--                                                                                            ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                             ^^ meta.column-name.sql
--                                                                                               ^ punctuation.section.group.end.sql
--                                                                                                ^ punctuation.section.arguments.end.sql
--                                                                                                  ^^ keyword.operator.assignment.as.sql
--                                                                                                     ^^ meta.alias.table.sql
--                                                                                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH SHORTEST <number of paths>
--   GROUPS <path pattern expression> <graph table columns clause> )
SELECT * FROM GRAPH_TABLE (g MATCH SHORTEST 3 GROUPS (a)<-[e]->(b) COLUMNS (a.id)) AS gt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.other-name.sql
--                           ^^^^^ keyword.other.graph.sql
--                                 ^^^^^^^^ storage.modifier.sql
--                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^^^^^^ storage.modifier.sql
--                                                   ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                                    ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                     ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                      ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                        ^ meta.graph.edge.sql punctuation.section.brackets.begin.sql
--                                                         ^ meta.graph.edge.sql variable.other.graph.sql
--                                                          ^ meta.graph.edge.sql punctuation.section.brackets.end.sql
--                                                           ^^ meta.graph.edge.sql keyword.operator.edge.sql
--                                                             ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                                              ^ meta.graph.vertex.sql variable.other.graph.sql
--                                                               ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                                 ^^^^^^^ keyword.other.graph.sql
--                                                                         ^ punctuation.section.group.begin.sql
--                                                                          ^ meta.column-name.sql
--                                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                            ^^ meta.column-name.sql
--                                                                              ^ punctuation.section.group.end.sql
--                                                                               ^ punctuation.section.arguments.end.sql
--                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                    ^^ meta.alias.table.sql
--                                                                                      ^ punctuation.terminator.statement.sql

-- <boolean literal> ::= TRUE | FALSE | UNKNOWN , <null specification> ::= NULL
SELECT TRUE, FALSE, UNKNOWN, NULL;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ constant.language.boolean.true.sql
--         ^ punctuation.separator.sequence.sql
--           ^^^^^ constant.language.boolean.false.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^^^^ constant.language.boolean.unknown.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^^ constant.language.null.sql
--                               ^ punctuation.terminator.statement.sql

-- <interval literal> ::= INTERVAL <interval string> <interval qualifier>
SELECT INTERVAL '2-6' YEAR TO MONTH, INTERVAL '10.5' SECOND;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ storage.type.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--               ^^^ meta.string.sql string.quoted.single.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                    ^^^^ keyword.other.unit.sql
--                         ^^ keyword.other.unit.sql
--                            ^^^^^ keyword.other.unit.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^^^ storage.type.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                             ^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                   ^^^^^^ keyword.other.unit.sql
--                                                         ^ punctuation.terminator.statement.sql

-- <character string literal> ::= <quote> ... <quote> <separator> <quote> ... <quote>
SELECT 'abc'
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--      ^^^ meta.string.sql string.quoted.single.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql

       'def';
--     ^^^^^ meta.statement.select.sql
--          ^ - meta.statement
--     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--      ^^^ meta.string.sql string.quoted.single.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--          ^ punctuation.terminator.statement.sql

-- <JSON predicate> ::= <string value expression> IS JSON ARRAY
SELECT * FROM t WHERE doc IS JSON ARRAY;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^ meta.column-name.sql
--                        ^^ keyword.operator.comparison.sql
--                           ^^^^ support.type.json.sql
--                                ^^^^^ support.type.json.sql
--                                     ^ punctuation.terminator.statement.sql

-- <normalized predicate> ::= <row value predicand> IS [ NOT ] <normal form> NORMALIZED
SELECT a IS NFC NORMALIZED, b IS NFD NORMALIZED, c IS NOT NFKD NORMALIZED FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^ keyword.operator.comparison.sql
--          ^^^ constant.language.normal-form.sql
--              ^^^^^^^^^^ constant.language.normalized.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^ meta.column-name.sql
--                            ^^ keyword.operator.comparison.sql
--                               ^^^ constant.language.normal-form.sql
--                                   ^^^^^^^^^^ constant.language.normalized.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^ meta.column-name.sql
--                                                 ^^ keyword.operator.comparison.sql
--                                                    ^^^ keyword.operator.logical.sql
--                                                        ^^^^ constant.language.normal-form.sql
--                                                             ^^^^^^^^^^ constant.language.normalized.sql
--                                                                        ^^^^ keyword.other.dml.sql
--                                                                             ^ meta.table-name.sql
--                                                                              ^ punctuation.terminator.statement.sql

-- SELECT ALL <select list> <table expression>
SELECT ALL a FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.sql
--         ^ meta.column-name.sql
--           ^^^^ keyword.other.dml.sql
--                ^ meta.table-name.sql
--                 ^ punctuation.terminator.statement.sql

-- <general set function> ::= <set function type> ( ALL <value expression> )
SELECT SUM(ALL b) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^^^ keyword.other.dml.sql
--             ^ meta.column-name.sql
--              ^ punctuation.section.arguments.end.sql
--                ^^^^ keyword.other.dml.sql
--                     ^ meta.table-name.sql
--                      ^ punctuation.terminator.statement.sql

-- <having clause> ::= HAVING <search condition>
SELECT a FROM t GROUP BY a HAVING COUNT(*) > 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^^^ keyword.other.dml.sql
--                                ^^^^^ support.function.aggregate.sql
--                                     ^ punctuation.section.arguments.begin.sql
--                                      ^ constant.other.wildcard.asterisk.sql
--                                       ^ punctuation.section.arguments.end.sql
--                                         ^ keyword.operator.comparison.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.terminator.statement.sql

-- <fetch first clause> ::= FETCH FIRST <fetch first percentage> ROWS ONLY
SELECT a FROM t FETCH FIRST 10 PERCENT ROWS ONLY;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^ keyword.other.dml.sql
--                          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^^^^^^^ keyword.other.dml.sql
--                                     ^^^^ keyword.other.dml.sql
--                                          ^^^^ keyword.other.dml.sql
--                                              ^ punctuation.terminator.statement.sql

-- <fetch first clause> ::= FETCH FIRST ROW ONLY
SELECT a FROM t FETCH FIRST ROW ONLY;
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.cursor
--                                  ^ - meta.statement
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^ keyword.other.dml.sql
--                          ^^^ keyword.other.dml.sql
--                              ^^^^ keyword.other.dml.sql
--                                  ^ punctuation.terminator.statement.sql

-- <fetch first clause> ::= FETCH NEXT <fetch first row count> ROWS ONLY  (across lines)
SELECT a FROM t
FETCH NEXT
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.cursor
--^^^^^^^^ meta.statement.select.sql - meta.statement.cursor
--    ^^^^ keyword.other.dml.sql
  (10) ROWS ONLY;
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.cursor
--              ^ - meta.statement
--^^^^ meta.group.sql
-- ^^ constant.numeric.value.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^ keyword.other.dml.sql
--              ^ punctuation.terminator.statement.sql

-- ( <query expression> ) FETCH FIRST <fetch first row count> ROW ONLY
(SELECT a FROM t) FETCH FIRST 1 ROW ONLY;
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--              ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                      ^ - meta.statement
--^^^^^ keyword.other.verb.dml.sql
--      ^ meta.column-name.sql
--        ^^^^ keyword.other.dml.sql
--             ^ meta.table-name.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^ keyword.other.dml.sql
--                      ^^^^^ keyword.other.dml.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^^^ keyword.other.dml.sql
--                                  ^^^^ keyword.other.dml.sql
--                                      ^ punctuation.terminator.statement.sql

-- ( <query expression> ) UNION ( <query expression> ) ORDER BY <sort key> DESC
--   OFFSET <offset row count> ROWS FETCH NEXT <fetch first row count> ROWS ONLY
(SELECT a FROM t) UNION (SELECT b FROM u) ORDER BY a DESC OFFSET 1 ROWS FETCH NEXT 2 ROWS ONLY;
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--              ^^^^^^^^^ meta.statement.select.sql
--                       ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                            ^ - meta.statement
--^^^^^ keyword.other.verb.dml.sql
--      ^ meta.column-name.sql
--        ^^^^ keyword.other.dml.sql
--             ^ meta.table-name.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^ keyword.other.dml.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^^^^ keyword.other.verb.dml.sql
--                              ^ meta.column-name.sql
--                                ^^^^ keyword.other.dml.sql
--                                     ^ meta.table-name.sql
--                                      ^ punctuation.section.group.end.sql
--                                        ^^^^^ keyword.other.dml.sql
--                                              ^^ keyword.other.dml.sql
--                                                 ^ meta.column-name.sql
--                                                   ^^^^ keyword.other.order.sql
--                                                        ^^^^^^ keyword.other.dml.sql
--                                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^^^^ keyword.other.dml.sql
--                                                                      ^^^^^ keyword.other.dml.sql
--                                                                            ^^^^ keyword.other.dml.sql
--                                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                   ^^^^ keyword.other.dml.sql
--                                                                                        ^^^^ keyword.other.dml.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- ( ( <query expression> ) UNION ( <query expression> ) ) ORDER BY <sort key>
((SELECT a FROM t) UNION (SELECT b FROM u)) ORDER BY a;
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql meta.statement.select.sql
--               ^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                        ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql meta.statement.select.sql
--                                       ^ meta.statement.select.sql meta.statement.select.sql
--                                        ^^^^^^^^^^^^ meta.statement.select.sql
--                                                    ^ - meta.statement
--^^^^^^ keyword.other.verb.dml.sql
--       ^ meta.column-name.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
--               ^ punctuation.section.group.end.sql
--                 ^^^^^ keyword.other.dml.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ meta.column-name.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                       ^ punctuation.section.group.end.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^^^^ keyword.other.dml.sql
--                                                ^^ keyword.other.dml.sql
--                                                   ^ meta.column-name.sql
--                                                    ^ punctuation.terminator.statement.sql

-- SELECT * FROM ( ( <query expression> ) UNION ( <query expression> ) ) <correlation name>
SELECT * FROM ((SELECT a FROM t) UNION (SELECT b FROM u)) x;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--             ^ meta.statement.select.sql meta.statement.select.sql
--              ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql meta.statement.select.sql
--                             ^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                      ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql meta.statement.select.sql
--                                                     ^ meta.statement.select.sql meta.statement.select.sql
--                                                      ^^^ meta.statement.select.sql
--                                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ punctuation.section.group.begin.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^^^^ keyword.other.verb.dml.sql
--                     ^ meta.column-name.sql
--                       ^^^^ keyword.other.dml.sql
--                            ^ meta.table-name.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^^^^ keyword.other.dml.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^^^^^ keyword.other.verb.dml.sql
--                                             ^ meta.column-name.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^ meta.table-name.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                        ^ meta.alias.table.sql
--                                                         ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> WHERE <column name> IN
--   ( ( <query expression> ) UNION ( <query expression> ) )
SELECT a FROM t WHERE a IN ((SELECT a FROM t) UNION (SELECT b FROM u));
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^ meta.statement.select.sql meta.statement.select.sql
--                           ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql meta.statement.select.sql
--                                          ^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                   ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql meta.statement.select.sql
--                                                                  ^ meta.statement.select.sql meta.statement.select.sql
--                                                                   ^ meta.statement.select.sql
--                                                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^^^^^ keyword.other.verb.dml.sql
--                                  ^ meta.column-name.sql
--                                    ^^^^ keyword.other.dml.sql
--                                         ^ meta.table-name.sql
--                                          ^ punctuation.section.group.end.sql
--                                            ^^^^^ keyword.other.dml.sql
--                                                  ^ punctuation.section.group.begin.sql
--                                                   ^^^^^^ keyword.other.verb.dml.sql
--                                                          ^ meta.column-name.sql
--                                                            ^^^^ keyword.other.dml.sql
--                                                                 ^ meta.table-name.sql
--                                                                  ^ punctuation.section.group.end.sql
--                                                                   ^ punctuation.section.group.end.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- SELECT ( ( <value expression> ) * <value expression> ) FROM <table name>  (no query)
SELECT ((a + 1) * 2) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ punctuation.section.group.begin.sql
--      ^ punctuation.section.group.begin.sql
--       ^ meta.column-name.sql
--         ^ keyword.operator.arithmetic.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.section.group.end.sql
--              ^ constant.other.wildcard.asterisk.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^ keyword.other.dml.sql
--                        ^ meta.table-name.sql
--                         ^ punctuation.terminator.statement.sql

-- ( <query expression> ) UNION ( <query expression> )  (across lines)
(
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
  SELECT a FROM t
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--^^^^^^ keyword.other.verb.dml.sql
--       ^ meta.column-name.sql
--         ^^^^ keyword.other.dml.sql
--              ^ meta.table-name.sql
)
-- <- meta.statement.select.sql punctuation.section.group.end.sql
UNION
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
(SELECT b FROM u);
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--              ^ meta.statement.select.sql
--               ^ - meta.statement
--^^^^^ keyword.other.verb.dml.sql
--      ^ meta.column-name.sql
--        ^^^^ keyword.other.dml.sql
--             ^ meta.table-name.sql
--              ^ punctuation.section.group.end.sql
--               ^ punctuation.terminator.statement.sql

-- <window clause> ::= WINDOW <window definition> , <window definition>
SELECT SUM(x) OVER w2 FROM t WINDOW w1 AS (PARTITION BY a), w2 AS (w1 ORDER BY b);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--            ^^^^ keyword.other.sql
--                 ^^ meta.window-name.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^ meta.table-name.sql
--                           ^^^^^^ keyword.other.dml.sql
--                                  ^^ entity.name.window.sql
--                                     ^^ keyword.operator.assignment.as.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^^^^^^^^^ keyword.other.sql
--                                                   ^^ keyword.other.sql
--                                                      ^ meta.column-name.sql
--                                                       ^ punctuation.section.group.end.sql
--                                                        ^ punctuation.separator.sequence.sql
--                                                          ^^ entity.name.window.sql
--                                                             ^^ keyword.operator.assignment.as.sql
--                                                                ^ punctuation.section.group.begin.sql
--                                                                 ^^ meta.window-name.sql
--                                                                    ^^^^^ keyword.other.sql
--                                                                          ^^ keyword.other.sql
--                                                                             ^ meta.column-name.sql
--                                                                              ^ punctuation.section.group.end.sql
--                                                                               ^ punctuation.terminator.statement.sql

-- <JSON array constructor by query> ::= JSON_ARRAY ( <query expression> )
SELECT JSON_ARRAY(SELECT a FROM u) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                               ^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^^^^ keyword.other.verb.dml.sql
--                       ^ meta.column-name.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^ meta.table-name.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                       ^ punctuation.terminator.statement.sql

-- <JSON predicate> ::= <string value expression> FORMAT JSON IS JSON ARRAY
SELECT * FROM t WHERE doc FORMAT JSON IS JSON ARRAY;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^ meta.column-name.sql
--                        ^^^^^^ keyword.other.json.sql
--                               ^^^^ keyword.other.json.sql
--                                    ^^ keyword.operator.comparison.sql
--                                       ^^^^ support.type.json.sql
--                                            ^^^^^ support.type.json.sql
--                                                 ^ punctuation.terminator.statement.sql

-- <JSON table regular column definition> ::= <column name> <data type> PATH <path> NULL ON EMPTY
SELECT * FROM JSON_TABLE(doc, '$' COLUMNS (a INTEGER PATH '$.a' NULL ON EMPTY)) AS jt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ support.function.sql
--                      ^ punctuation.section.arguments.begin.sql
--                       ^^^ meta.column-name.sql
--                          ^ punctuation.separator.arguments.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^^^^^^^ keyword.other.json.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                                           ^^^^^^^ storage.type.sql
--                                                   ^^^^ keyword.other.json.sql
--                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                         ^^^ meta.string.sql string.quoted.single.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                              ^^^^ constant.language.null.sql
--                                                                   ^^ keyword.other.json.sql
--                                                                      ^^^^^ keyword.other.json.sql
--                                                                           ^ punctuation.section.group.end.sql
--                                                                            ^ punctuation.section.arguments.end.sql
--                                                                              ^^ keyword.operator.assignment.as.sql
--                                                                                 ^^ meta.alias.table.sql
--                                                                                   ^ punctuation.terminator.statement.sql

-- <interval literal> ::= INTERVAL <sign> <interval string> <interval qualifier>
SELECT INTERVAL -'5' MINUTE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ storage.type.sql
--              ^ keyword.operator.arithmetic.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^ meta.string.sql string.quoted.single.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^^^^^ keyword.other.unit.sql
--                         ^ punctuation.terminator.statement.sql

-- <only spec> ::= ONLY ( <table or query name> )
SELECT a FROM ONLY (t) AS x;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^ storage.modifier.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ meta.table-name.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^ keyword.operator.assignment.as.sql
--                        ^ meta.alias.table.sql
--                         ^ punctuation.terminator.statement.sql

-- GROUP BY, ORDER BY, NULLS FIRST, PARTITION BY, RESPECT NULLS, WITHIN GROUP, IS DISTINCT FROM (split over lines)
SELECT lead(a) RESPECT
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.column-name.sql
--           ^ punctuation.section.arguments.end.sql
--             ^^^^^^^ keyword.other.sql
    NULLS OVER (PARTITION
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^ keyword.other.sql
--        ^^^^ keyword.other.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^^^^^^^ keyword.other.sql
    BY a ORDER
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--  ^^ keyword.other.sql
--     ^ meta.column-name.sql
--       ^^^^^ keyword.other.sql
    BY b), LISTAGG(a) WITHIN
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^ keyword.other.sql
--     ^ meta.column-name.sql
--      ^ punctuation.section.group.end.sql
--       ^ punctuation.separator.sequence.sql
--         ^^^^^^^ support.function.aggregate.sql
--                ^ punctuation.section.arguments.begin.sql
--                 ^ meta.column-name.sql
--                  ^ punctuation.section.arguments.end.sql
--                    ^^^^^^ keyword.other.sql
    GROUP (ORDER BY a)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^ keyword.other.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^ keyword.other.dml.sql
--               ^^ keyword.other.dml.sql
--                  ^ meta.column-name.sql
--                   ^ punctuation.section.group.end.sql
FROM t WHERE a IS DISTINCT
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql
--     ^^^^^ keyword.other.dml.sql
--           ^ meta.column-name.sql
--             ^^ keyword.operator.comparison.sql
--                ^^^^^^^^ keyword.operator.comparison.sql
    FROM b GROUP
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^ keyword.operator.comparison.sql
--       ^ meta.column-name.sql
--         ^^^^^ keyword.other.dml.sql
    BY a ORDER
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--  ^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^^^^ keyword.other.dml.sql
    BY a NULLS
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--  ^^ keyword.other.dml.sql
--     ^ meta.column-name.sql
--       ^^^^^ keyword.other.order.sql
    FIRST;
-- <- meta.statement.select.sql
--^^^^^^^ meta.statement.select.sql
--       ^ - meta.statement
--  ^^^^^ keyword.other.order.sql
--       ^ punctuation.terminator.statement.sql

-- <query expression> UNION ALL <query term> (split over lines)
SELECT a FROM t UNION
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
ALL SELECT b FROM u;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement
--^ keyword.other.dml.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.column-name.sql
--           ^^^^ keyword.other.dml.sql
--                ^ meta.table-name.sql
--                 ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> LEFT OUTER JOIN <table name> ON <search condition> (split over lines)
SELECT * FROM t LEFT
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
OUTER
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
JOIN u ON t.a = u.a;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql
--     ^^ keyword.control.conditional.sql
--        ^ meta.column-name.sql
--         ^ meta.column-name.sql punctuation.accessor.dot.sql
--          ^ meta.column-name.sql
--            ^ keyword.operator.comparison.sql
--              ^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM <table name> GROUP BY GROUPING SETS ( ( <column name> ) ) (split over lines)
SELECT a FROM t GROUP BY GROUPING
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^ keyword.other.dml.sql
--                       ^^^^^^^^ keyword.other.dml.sql
SETS ((a));
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^ meta.statement.select.sql
--        ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^ punctuation.section.group.begin.sql
--    ^ punctuation.section.group.begin.sql
--     ^ meta.column-name.sql
--      ^ punctuation.section.group.end.sql
--       ^ punctuation.section.group.end.sql
--        ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> BETWEEN SYMMETRIC <value> AND <value>
--   AND <column name> SIMILAR TO <pattern> (split over lines)
SELECT * FROM t WHERE a BETWEEN
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
SYMMETRIC 1 AND 2 AND b SIMILAR TO 'x%';
-- <- meta.statement.select.sql keyword.operator.comparison.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                     ^ - meta.statement
--^^^^^^^ keyword.operator.comparison.sql
--        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^^^ keyword.operator.comparison.sql
--              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^^^ keyword.operator.logical.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ meta.string.like.sql string.quoted.single.sql
--                                   ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                    ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> BETWEEN <column name> AND <column name> + <value>
--   AND <column name>
SELECT * FROM t WHERE a BETWEEN b AND c + 1 AND d;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^ meta.column-name.sql
--                                ^^^ keyword.operator.comparison.sql
--                                    ^ meta.column-name.sql
--                                      ^ keyword.operator.arithmetic.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^ keyword.operator.logical.sql
--                                              ^ meta.column-name.sql
--                                               ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> BETWEEN LEFT ( <column name> , <value> ) + <value>
--   AND <column name> (split over lines)
SELECT * FROM t WHERE a BETWEEN LEFT(b, 1) + 1
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^^^^ support.function.sql
--                                  ^ punctuation.section.arguments.begin.sql
--                                   ^ meta.column-name.sql
--                                    ^ punctuation.separator.arguments.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                       ^ punctuation.section.arguments.end.sql
--                                         ^ keyword.operator.arithmetic.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
AND c;
-- <- meta.statement.select.sql keyword.operator.comparison.sql
--^^^ meta.statement.select.sql
--   ^ - meta.statement
--^ keyword.operator.comparison.sql
--  ^ meta.column-name.sql
--   ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <column name> BETWEEN <value> ORDER BY <column name> (missing AND)
SELECT * FROM t WHERE a BETWEEN 1 ORDER BY a;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^^^ keyword.other.dml.sql
--                                      ^^ keyword.other.dml.sql
--                                         ^ meta.column-name.sql
--                                          ^ punctuation.terminator.statement.sql

-- SELECT SUM ( <column name> ) OVER ( ORDER BY <column name> ROWS BETWEEN UNBOUNDED PRECEDING
--   AND CURRENT ROW EXCLUDE NO OTHERS ) FROM <table name> (split over lines)
SELECT SUM(a) OVER (ORDER BY a ROWS
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--            ^^^^ keyword.other.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^ keyword.other.sql
--                        ^^ keyword.other.sql
--                           ^ meta.column-name.sql
--                             ^^^^ keyword.other.sql
BETWEEN UNBOUNDED PRECEDING AND CURRENT
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^^ keyword.other.sql
--      ^^^^^^^^^ keyword.other.sql
--                ^^^^^^^^^ keyword.other.sql
--                          ^^^ keyword.operator.logical.sql
--                              ^^^^^^^ keyword.other.sql
ROW EXCLUDE NO
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^ keyword.other.sql
--  ^^^^^^^ keyword.other.sql
--          ^^ keyword.other.sql
OTHERS) FROM t;
-- <- meta.statement.select.sql keyword.other.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--            ^ - meta.statement
--^^^^ keyword.other.sql
--    ^ punctuation.section.group.end.sql
--      ^^^^ keyword.other.dml.sql
--           ^ meta.table-name.sql
--            ^ punctuation.terminator.statement.sql

-- SELECT JSON_QUERY ( <JSON context item> , <JSON path> OMIT QUOTES ON SCALAR STRING )
--   FROM <table name> (split over lines)
SELECT JSON_QUERY(doc, '$.a' OMIT
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^ meta.column-name.sql
--                   ^ punctuation.separator.arguments.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^^^^ keyword.other.json.sql
QUOTES ON
-- <- meta.statement.select.sql keyword.other.json.sql
--^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.json.sql
--     ^^ keyword.other.json.sql
SCALAR STRING) FROM t;
-- <- meta.statement.select.sql keyword.other.json.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--^^^^ keyword.other.json.sql
--     ^^^^^^ keyword.other.json.sql
--           ^ punctuation.section.arguments.end.sql
--             ^^^^ keyword.other.dml.sql
--                  ^ meta.table-name.sql
--                   ^ punctuation.terminator.statement.sql

-- SELECT CASE WHEN <search condition> THEN CASE WHEN <search condition> THEN <result> END
--   ELSE <result> END AS <column alias> FROM <table name>
SELECT CASE WHEN a = 1 THEN CASE WHEN b = 2 THEN 3 END ELSE 4 END AS c FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.conditional.case
--^^^^^ meta.statement.select.sql - meta.statement.conditional.case
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql meta.statement.conditional.case.sql
--                                                    ^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql
--                                                               ^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.conditional.case
--                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.control.conditional.case.sql
--          ^^^^ keyword.control.conditional.when.sql
--               ^ meta.column-name.sql
--                 ^ keyword.operator.comparison.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^^^^ keyword.control.conditional.then.sql
--                          ^^^^ keyword.control.conditional.case.sql
--                               ^^^^ keyword.control.conditional.when.sql
--                                    ^ meta.column-name.sql
--                                      ^ keyword.operator.comparison.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^^ keyword.control.conditional.then.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^^^ keyword.control.conditional.end.sql
--                                                     ^^^^ keyword.control.conditional.else.sql
--                                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                            ^^^ keyword.control.conditional.end.sql
--                                                                ^^ keyword.operator.assignment.as.sql
--                                                                   ^ meta.alias.column.sql
--                                                                     ^^^^ keyword.other.dml.sql
--                                                                          ^ meta.table-name.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- SELECT CASE WHEN <search condition> THEN <result> FROM <table name> (CASE missing its END)
SELECT CASE WHEN a = 1 THEN 2 FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.conditional.case
--^^^^^ meta.statement.select.sql - meta.statement.conditional.case
--     ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql
--                            ^^^^^^ meta.statement.select.sql - meta.statement.conditional.case
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.control.conditional.case.sql
--          ^^^^ keyword.control.conditional.when.sql
--               ^ meta.column-name.sql
--                 ^ keyword.operator.comparison.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^^^^ keyword.control.conditional.then.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table reference> UNION ALL ( <query expression> )
SELECT a FROM t UNION ALL (SELECT b FROM u);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                         ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                        ^ meta.statement.select.sql
--                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^ keyword.other.dml.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                ^ meta.column-name.sql
--                                  ^^^^ keyword.other.dml.sql
--                                       ^ meta.table-name.sql
--                                        ^ punctuation.section.group.end.sql
--                                         ^ punctuation.terminator.statement.sql

-- SELECT ARRAY <table subquery> AS <column name> , MULTISET <table subquery> AS <column name>
SELECT ARRAY (SELECT 1) AS a, MULTISET (SELECT 2) AS b;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--            ^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                    ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                      ^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                              ^^^^^^ meta.statement.select.sql
--                                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^ keyword.declaration.sql
--           ^ punctuation.section.group.begin.sql
--            ^^^^^^ keyword.other.verb.dml.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.section.group.end.sql
--                      ^^ keyword.operator.assignment.as.sql
--                         ^ meta.alias.column.sql - meta.alias.table
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^^^^ keyword.declaration.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^^^^^ keyword.other.verb.dml.sql
--                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                              ^ punctuation.section.group.end.sql
--                                                ^^ keyword.operator.assignment.as.sql
--                                                   ^ meta.alias.column.sql - meta.alias.table
--                                                    ^ punctuation.terminator.statement.sql

-- SELECT ... WHERE <row value predicand> SIMILAR TO <pattern> ESCAPE '\'
SELECT * FROM t WHERE a SIMILAR TO 'x\_%' ESCAPE '\';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ meta.string.like.sql string.quoted.single.sql
--                                   ^^ meta.string.like.sql string.quoted.single.sql constant.character.escape.sql
--                                     ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                      ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^^^^^^ keyword.operator.word.sql
--                                               ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                ^ meta.string.escape.sql string.quoted.single.sql constant.character.escape.sql
--                                                 ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^ punctuation.terminator.statement.sql

-- SELECT ... WHERE <row value predicand> SIMILAR TO <pattern> ESCAPE '^'
SELECT * FROM t WHERE a SIMILAR TO 'x^_%' ESCAPE '^';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ meta.string.like.sql string.quoted.single.sql
--                                   ^^ meta.string.like.sql string.quoted.single.sql constant.character.escape.sql
--                                     ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                      ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^^^^^^ keyword.operator.word.sql
--                                               ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                ^ meta.string.escape.sql string.quoted.single.sql constant.character.escape.sql
--                                                 ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^ punctuation.terminator.statement.sql

-- SELECT ... WHERE <row value predicand> SIMILAR TO <pattern> ESCAPE '#'
SELECT * FROM t WHERE a SIMILAR TO 'x#_%' ESCAPE '#';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ meta.string.like.sql string.quoted.single.sql
--                                   ^^ meta.string.like.sql string.quoted.single.sql constant.character.escape.sql
--                                     ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                      ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^^^^^^ keyword.operator.word.sql
--                                               ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                ^ meta.string.escape.sql string.quoted.single.sql constant.character.escape.sql
--                                                 ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^ punctuation.terminator.statement.sql

-- SELECT ... WHERE <row value predicand> SIMILAR TO <pattern> ESCAPE '!'
SELECT * FROM t WHERE a SIMILAR TO 'x!_%' ESCAPE '!';
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^ keyword.operator.comparison.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^^ meta.string.like.sql string.quoted.single.sql
--                                    ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.underscore.sql
--                                     ^ meta.string.like.sql string.quoted.single.sql constant.other.wildcard.percent.sql
--                                      ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^^^^^^ keyword.operator.word.sql
--                                               ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                ^ meta.string.escape.sql string.quoted.single.sql constant.character.escape.sql
--                                                 ^ meta.string.escape.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^ punctuation.terminator.statement.sql

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH ( <element variable>
--   IS ( <label expression> ) & ! <label name> ) COLUMNS ( <graph table column definition> ) )
SELECT * FROM GRAPH_TABLE (g MATCH (a IS (person|company)&!blocked) COLUMNS (a.id)) AS gt;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                       ^ - meta.statement
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.graph.vertex.sql
--                                       ^^^^^^^^^^^^^^^^ meta.graph.vertex.sql meta.group.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.other-name.sql
--                           ^^^^^ keyword.other.graph.sql
--                                 ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                  ^ meta.graph.vertex.sql variable.other.graph.sql
--                                    ^^ meta.graph.vertex.sql keyword.operator.comparison.sql
--                                       ^ meta.graph.vertex.sql punctuation.section.group.begin.sql
--                                        ^^^^^^ meta.graph.vertex.sql storage.type.label.sql
--                                              ^ meta.graph.vertex.sql keyword.operator.logical.sql
--                                               ^^^^^^^ meta.graph.vertex.sql storage.type.label.sql
--                                                      ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                       ^ meta.graph.vertex.sql keyword.operator.logical.sql
--                                                        ^ meta.graph.vertex.sql keyword.operator.logical.sql
--                                                         ^^^^^^^ meta.graph.vertex.sql storage.type.label.sql
--                                                                ^ meta.graph.vertex.sql punctuation.section.group.end.sql
--                                                                  ^^^^^^^ keyword.other.graph.sql
--                                                                          ^ punctuation.section.group.begin.sql
--                                                                           ^ meta.column-name.sql
--                                                                            ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                             ^^ meta.column-name.sql
--                                                                               ^ punctuation.section.group.end.sql
--                                                                                ^ punctuation.section.arguments.end.sql
--                                                                                  ^^ keyword.operator.assignment.as.sql
--                                                                                     ^^ meta.alias.table.sql
--                                                                                       ^ punctuation.terminator.statement.sql

-- <row pattern recognition clause> ::= MATCH_RECOGNIZE ( ORDER BY <sort specification list>
--   ALL ROWS PER MATCH WITH UNMATCHED ROWS PATTERN ( ( <row pattern> {- <row pattern> -} ) +
--   | PERMUTE ( <row pattern> , <row pattern> ) ) DEFINE <row pattern definition> )
SELECT * FROM t MATCH_RECOGNIZE (ORDER BY ts DESC ALL ROWS PER MATCH WITH UNMATCHED ROWS
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                                                   ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.match-recognize.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^^ keyword.other.dml.sql
--                                     ^^ keyword.other.dml.sql
--                                        ^^ meta.column-name.sql
--                                           ^^^^ keyword.other.order.sql
--                                                ^^^ keyword.other.dml.sql
--                                                    ^^^^ keyword.other.dml.sql
--                                                         ^^^ keyword.other.dml.sql
--                                                             ^^^^^ keyword.other.dml.sql
--                                                                   ^^^^ keyword.other.dml.sql
--                                                                        ^^^^^^^^^ storage.modifier.sql
--                                                                                  ^^^^ storage.modifier.sql
    PATTERN ((a {- b -})+ | PERMUTE (c, d)) DEFINE a AS a.x > 0) AS mr;
-- <- meta.statement.select.sql meta.group.match-recognize.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                    ^ - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.match-recognize.sql
--                                                              ^^^^^ - meta.group
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.row-pattern.sql
--           ^^^^^^^^^^^ meta.group.row-pattern.sql meta.group.row-pattern.sql
--                                  ^^^^^^ meta.group.row-pattern.sql meta.group.row-pattern.sql
--  ^^^^^^^ keyword.other.dml.sql
--          ^ punctuation.section.group.begin.sql
--           ^ punctuation.section.group.begin.sql
--            ^ variable.other.pattern.sql
--              ^^ punctuation.section.braces.sql
--                 ^ variable.other.pattern.sql
--                   ^^ punctuation.section.braces.sql
--                     ^ punctuation.section.group.end.sql
--                      ^ keyword.operator.quantifier.sql
--                        ^ keyword.operator.sql
--                          ^^^^^^^ support.function.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^ variable.other.pattern.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^ variable.other.pattern.sql
--                                       ^ punctuation.section.group.end.sql
--                                        ^ punctuation.section.group.end.sql
--                                          ^^^^^^ keyword.other.dml.sql
--                                                 ^ variable.other.pattern.sql
--                                                   ^^ keyword.operator.assignment.as.sql
--                                                      ^ meta.column-name.sql
--                                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                        ^ meta.column-name.sql
--                                                          ^ keyword.operator.comparison.sql
--                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                               ^^ keyword.operator.assignment.as.sql
--                                                                  ^^ meta.alias.table.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- SELECT CURRENT_USER <comment> FROM <table name>
SELECT CURRENT_USER -- who
--     ^^^^^^^^^^^^ meta.function-call.sql support.function.user.sql
--                  ^^^^^^^ comment.line.double-dash.sql - meta.function-call
FROM t;
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.function-call

-- SELECT LOCALTIMESTAMP <comment> ( <precision> )
SELECT LOCALTIMESTAMP -- c
--     ^^^^^^^^^^^^^^ meta.function-call.sql support.function.scalar.sql
--                    ^^^^^ comment.line.double-dash.sql - meta.function-call
  (3);
--^ meta.function-call.sql meta.group.sql punctuation.section.arguments.begin.sql
-- ^ meta.function-call.sql meta.group.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--  ^ meta.function-call.sql meta.group.sql punctuation.section.arguments.end.sql
--   ^ punctuation.terminator.statement.sql - meta.function-call

-- SELECT <column name> FROM <table name> (unterminated) WITH <query name> AS ( <query expression> ) <query expression>
SELECT a FROM t
WITH x AS (SELECT 1) SELECT * FROM x;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
--^^ meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
--  ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select meta.clause.with
--                   ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause - meta.statement.select meta.statement.select

-- SELECT * FROM <table name> WHERE <set predicate> AND <set predicate>
--   <set predicate> ::= <row value predicand> IS [ NOT ] A SET
SELECT * FROM t WHERE m IS A SET AND m IS NOT A SET ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.set
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^ keyword.operator.comparison.sql
--                           ^^^ keyword.operator.comparison.sql
--                               ^^^ keyword.operator.logical.sql
--                                     ^^ keyword.operator.comparison.sql
--                                        ^^^ keyword.operator.logical.sql
--                                            ^ keyword.operator.comparison.sql
--                                              ^^^ keyword.operator.comparison.sql

-- SELECT * FROM <table name> WHERE <type predicate> AND <type predicate>
--   <type predicate> ::= <row value predicand> IS [ NOT ] OF ( [ ONLY ] <user-defined type name> [ , ... ] )
SELECT * FROM t WHERE p IS OF ( ONLY s.person , emp ) AND p IS NOT OF ( person ) ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                               ^ - meta.statement
--                    ^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^^ keyword.operator.comparison.sql
--                            ^ meta.group.sql punctuation.section.group.begin.sql
--                              ^^^^ meta.group.sql storage.modifier.sql
--                                   ^ meta.group.sql support.type.sql
--                                    ^ support.type.sql punctuation.accessor.dot.sql
--                                     ^^^^^^ support.type.sql
--                                            ^ meta.group.sql punctuation.separator.sequence.sql
--                                              ^^^ meta.group.sql support.type.sql
--                                                  ^ meta.group.sql punctuation.section.group.end.sql
--                                                             ^^^ keyword.operator.logical.sql
--                                                                 ^^ keyword.operator.comparison.sql
--                                                                      ^^^^^^ support.type.sql
--                                                                             ^ punctuation.section.group.end.sql

-- SELECT * FROM <table name> WHERE <period predicate> AND <period predicate> AND <period predicate>
--   <period predicate> ::= <period predicand 1> { OVERLAPS | EQUALS | CONTAINS } <period predicand 2>
--   <period predicand> ::= <period reference> | PERIOD ( <period start value> , <period end value> )
SELECT * FROM t WHERE PERIOD ( a , b ) OVERLAPS PERIOD ( c , d ) AND p CONTAINS q AND p EQUALS q ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                               ^ - meta.statement
--                    ^^^^^^ meta.function-call.sql support.function.sql
--                             ^ meta.column-name.sql
--                                     ^^^^^^^^ keyword.operator.comparison.sql
--                                              ^^^^^^ meta.function-call.sql support.function.sql
--                                                                   ^ meta.column-name.sql
--                                                                     ^^^^^^^^ keyword.operator.comparison.sql
--                                                                              ^ meta.column-name.sql
--                                                                                      ^^^^^^ keyword.operator.comparison.sql
--                                                                                             ^ meta.column-name.sql

-- SELECT * FROM <table name> WHERE <period predicate> AND ...
--   <period predicate> ::= <period predicand 1> { PRECEDES | SUCCEEDS | IMMEDIATELY PRECEDES
--     | IMMEDIATELY SUCCEEDS } <period predicand 2>
SELECT * FROM t WHERE p PRECEDES q AND p SUCCEEDS q AND p IMMEDIATELY PRECEDES q AND p IMMEDIATELY
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                    ^ meta.column-name.sql
--                      ^^^^^^^^ keyword.operator.comparison.sql
--                               ^ meta.column-name.sql
--                                       ^^^^^^^^ keyword.operator.comparison.sql
--                                                        ^^^^^^^^^^^ keyword.operator.comparison.sql
--                                                                    ^^^^^^^^ keyword.operator.comparison.sql
--                                                                                     ^^^^^^^^^^^ keyword.operator.comparison.sql
    SUCCEEDS q ;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--             ^ - meta.statement
--  ^^^^^^^^ keyword.operator.comparison.sql
--           ^ meta.column-name.sql

-- SELECT <Unicode delimited identifier> , <Unicode character string literal> FROM <table name>
--   <Unicode delimited identifier> ::= U & " <Unicode delimiter body> " [ UESCAPE ' <escape character> ' ]
--   <Unicode character string literal> ::= U & ' ... ' [ UESCAPE ' <escape character> ' ]
SELECT U&"d\0061t" UESCAPE '!' , U&'x' UESCAPE '#' FROM U&"t" ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--        ^^^^^^^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                 ^^^^^^^ meta.column-name.sql keyword.other.sql
--                         ^^^ meta.column-name.sql meta.string.sql string.quoted.single.sql
--                               ^^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^^^^^^^ keyword.other.sql - meta.column-name
--                                             ^^^ meta.string.sql string.quoted.single.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                      ^^^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                                                         ^ meta.table-name.sql

-- SELECT * FROM JSON_TABLE ( <JSON API common syntax> COLUMNS ( <JSON table exists column definition> ,
--     <JSON table regular column definition> , <JSON table nested columns> ) ) AS <correlation name>
--   <JSON table exists column definition> ::= <column name> <data type> EXISTS [ PATH <path> ]
--     [ { TRUE | FALSE | UNKNOWN | ERROR } ON ERROR ]
--   <JSON table nested columns> ::= NESTED [ PATH ] <path> [ AS <JSON table nested path name> ]
--     <JSON table columns clause>
SELECT * FROM JSON_TABLE ( j , '$' COLUMNS ( b BOOLEAN EXISTS PATH '$.b' TRUE ON ERROR , c INT PATH '$.c' DEFAULT 0 ON EMPTY ERROR ON ERROR , NESTED PATH '$.n[*]' AS pn COLUMNS ( d INT ) ) ) AS jt ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                                                                                                   ^ - meta.statement
--                                           ^ meta.column-name.sql variable.other.member.declaration.sql
--                                             ^^^^^^^ storage.type.sql
--                                                     ^^^^^^ keyword.other.json.sql
--                                                            ^^^^ keyword.other.json.sql
--                                                                       ^^^^ constant.language.boolean.true.sql
--                                                                            ^^ keyword.other.json.sql
--                                                                               ^^^^^ keyword.other.json.sql
--                                                                                     ^ punctuation.separator.sequence.sql
--                                                                                       ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                         ^^^ storage.type.sql
--                                                                                                        ^^^^^^^ constant.language.default.sql
--                                                                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                  ^^ keyword.other.json.sql
--                                                                                                                     ^^^^^ keyword.other.json.sql
--                                                                                                                           ^^^^^ keyword.other.json.sql
--                                                                                                                                 ^^ keyword.other.json.sql
--                                                                                                                                    ^^^^^ keyword.other.json.sql
--                                                                                                                                            ^^^^^^ keyword.other.json.sql
--                                                                                                                                                   ^^^^ keyword.other.json.sql
--                                                                                                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                                                                                                    ^^ meta.other-name.sql
--                                                                                                                                                                       ^^^^^^^ keyword.other.json.sql
--                                                                                                                                                                                 ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                                                                                                                                   ^^^ storage.type.sql
--                                                                                                                                                                                                ^^ meta.alias.table.sql

-- SELECT * FROM JSON_TABLE ( <JSON API common syntax> COLUMNS ( ... ) <JSON table specific plan> ) AS jt
--   <JSON table specific plan> ::= PLAN ( <JSON table plan> )
--   <JSON table plan> ::= <JSON table path name> { OUTER | INNER } <JSON table plan primary>
--     | <JSON table plan primary> { UNION | CROSS } <JSON table plan primary>
SELECT * FROM JSON_TABLE ( j , '$' AS p COLUMNS ( NESTED '$.a' AS pa COLUMNS ( a INT ) , NESTED '$.b' AS pb COLUMNS ( b INT ) ) PLAN ( p OUTER ( pa UNION pb ) ) ) AS jt ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                                                                       ^ - meta.statement
--                                                                                                                              ^^^^ keyword.other.json.sql
--                                                                                                                                   ^ meta.group.sql punctuation.section.group.begin.sql
--                                                                                                                                     ^ meta.group.sql meta.other-name.sql
--                                                                                                                                       ^^^^^ meta.group.sql keyword.other.json.sql
--                                                                                                                                             ^ meta.group.sql meta.group.sql punctuation.section.group.begin.sql
--                                                                                                                                               ^^ meta.group.sql meta.group.sql meta.other-name.sql
--                                                                                                                                                  ^^^^^ meta.group.sql meta.group.sql keyword.other.json.sql
--                                                                                                                                                        ^^ meta.group.sql meta.group.sql meta.other-name.sql
--                                                                                                                                                           ^ meta.group.sql meta.group.sql punctuation.section.group.end.sql
--                                                                                                                                                             ^ meta.group.sql punctuation.section.group.end.sql
--                                                                                                                                                               ^ punctuation.section.arguments.end.sql

-- SELECT * FROM JSON_TABLE ( <JSON API common syntax> COLUMNS ( ... ) <JSON table default plan> ) AS jt
--   <JSON table default plan> ::= PLAN DEFAULT ( { INNER | OUTER } [ , { UNION | CROSS } ] )
SELECT * FROM JSON_TABLE ( j , '$' COLUMNS ( NESTED '$.a' COLUMNS ( a INT ) ) PLAN DEFAULT ( INNER , CROSS ) ) AS jt ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                   ^ - meta.statement
--                                                                            ^^^^ keyword.other.json.sql
--                                                                                 ^^^^^^^ keyword.other.json.sql
--                                                                                         ^ meta.group.sql punctuation.section.group.begin.sql
--                                                                                           ^^^^^ meta.group.sql keyword.other.json.sql
--                                                                                                 ^ meta.group.sql punctuation.separator.sequence.sql
--                                                                                                   ^^^^^ meta.group.sql keyword.other.json.sql
--                                                                                                         ^ meta.group.sql punctuation.section.group.end.sql

-- SELECT * FROM <table name> WHERE <regex like predicate> AND <regex like predicate>
--   <regex like predicate> ::= <row value predicand> [ NOT ] LIKE_REGEX <XQuery pattern>
--     [ FLAG <XQuery option flag> ]
SELECT * FROM t WHERE a LIKE_REGEX 'x_%' FLAG 'i' AND a NOT LIKE_REGEX 'y' ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                         ^ - meta.statement
--                      ^^^^^^^^^^ keyword.operator.comparison.sql
--                                 ^^^^^ meta.string.sql string.quoted.single.sql - meta.string.like - constant.other.wildcard
--                                       ^^^^ keyword.operator.word.sql
--                                            ^^^ meta.string.sql string.quoted.single.sql
--                                                      ^^^ keyword.operator.logical.sql
--                                                          ^^^^^^^^^^ keyword.operator.comparison.sql
--                                                                     ^^^ meta.string.sql string.quoted.single.sql - meta.string.like

-- SELECT <column name> [ , ... ] FROM <table name>  (non-reserved words are names)
SELECT ordering , flag , overflow , descriptor , plan , nested , uescape , octets , ordinality , path FROM t ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                           ^ - meta.statement
--     ^^^^^^^^ meta.column-name.sql
--                ^^^^ meta.column-name.sql
--                       ^^^^^^^^ meta.column-name.sql
--                                  ^^^^^^^^^^ meta.column-name.sql
--                                               ^^^^ meta.column-name.sql
--                                                      ^^^^^^ meta.column-name.sql
--                                                               ^^^^^^^ meta.column-name.sql
--                                                                         ^^^^^^ meta.column-name.sql
--                                                                                  ^^^^^^^^^^ meta.column-name.sql
--                                                                                               ^^^^ meta.column-name.sql

-- <query expression body> UNION ALL <corresponding spec> <query term>
--     EXCEPT <corresponding spec> <query term>
--   <corresponding spec> ::= CORRESPONDING [ BY ( <corresponding column list> ) ]
SELECT a , b FROM t UNION ALL CORRESPONDING BY ( a , b ) SELECT a , b FROM u EXCEPT CORRESPONDING SELECT a FROM v ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                ^ - meta.statement
--                  ^^^^^ keyword.other.dml.sql
--                        ^^^ keyword.other.dml.sql
--                            ^^^^^^^^^^^^^ keyword.other.dml.sql
--                                          ^^ keyword.other.dml.sql
--                                             ^ meta.group.table-columns.sql punctuation.section.group.begin.sql
--                                               ^ meta.group.table-columns.sql meta.column-name.sql
--                                                   ^ meta.group.table-columns.sql meta.column-name.sql
--                                                     ^ meta.group.table-columns.sql punctuation.section.group.end.sql
--                                                       ^^^^^^ keyword.other.verb.dml.sql
--                                                                           ^^^^^^ keyword.other.dml.sql
--                                                                                  ^^^^^^^^^^^^^ keyword.other.dml.sql
--                                                                                                ^^^^^^ keyword.other.verb.dml.sql

-- SELECT * FROM <PTF derived table> AS <correlation name>
--   <PTF derived table> ::= TABLE ( <routine name> ( <table argument> , <table argument> ,
--     <named argument specification> <copartition clause> ) )
--   <table argument> ::= TABLE ( <table or query name> | <query expression> ) [ AS <correlation name> ]
--     [ PARTITION BY <column reference> ] [ PRUNE | KEEP WHEN EMPTY ] [ ORDER BY <column> ]
--   <named argument specification> ::= <SQL parameter name> => DESCRIPTOR ( <column name> [ , ... ] )
--   <copartition clause> ::= COPARTITION ( <range variable> , <range variable> )
SELECT * FROM TABLE ( f ( TABLE ( t ) AS a PARTITION BY x PRUNE WHEN EMPTY ORDER BY y , TABLE ( SELECT 1 ) KEEP WHEN EMPTY , cols => DESCRIPTOR ( c1 , c2 ) COPARTITION ( a , b ) ) ) AS r ;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                              ^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                                                                                                                                                         ^ - meta.statement
--                        ^^^^^ keyword.other.dml.sql
--                              ^ meta.group.sql punctuation.section.group.begin.sql
--                                ^ meta.table-name.sql
--                                  ^ meta.group.sql punctuation.section.group.end.sql
--                                    ^^ keyword.operator.assignment.as.sql
--                                       ^ meta.alias.table.sql
--                                         ^^^^^^^^^ keyword.other.dml.sql
--                                                   ^^ keyword.other.dml.sql
--                                                      ^ meta.column-name.sql
--                                                        ^^^^^ keyword.other.dml.sql
--                                                              ^^^^ keyword.other.dml.sql
--                                                                   ^^^^^ keyword.other.dml.sql
--                                                                         ^^^^^ keyword.other.dml.sql
--                                                                               ^^ keyword.other.dml.sql
--                                                                                  ^ meta.column-name.sql
--                                                                                      ^^^^^ keyword.other.dml.sql
--                                                                                              ^^^^^^ keyword.other.verb.dml.sql
--                                                                                                         ^^^^ keyword.other.dml.sql
--                                                                                                              ^^^^ keyword.other.dml.sql
--                                                                                                                   ^^^^^ keyword.other.dml.sql
--                                                                                                                           ^^^^ meta.column-name.sql
--                                                                                                                                ^^ keyword.operator.assignment.sql
--                                                                                                                                   ^^^^^^^^^^ support.function.sql
--                                                                                                                                                ^^ meta.column-name.sql
--                                                                                                                                                          ^^^^^^^^^^^ keyword.other.dml.sql

-- ----------------------------------------------------------------------------
-- SET statements
-- ----------------------------------------------------------------------------

-- SET TRANSACTION ISOLATION LEVEL SERIALIZABLE , READ ONLY
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE, READ ONLY;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                                     ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
--                        ^^^^^ keyword.other.luw.sql
--                              ^^^^^^^^^^^^ constant.language.transaction.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^^^^ constant.language.transaction.sql
--                                                 ^^^^ constant.language.transaction.sql
--                                                     ^ punctuation.terminator.statement.sql

-- SET SCHEMA <value specification>
SET SCHEMA 'app';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^ meta.statement.set.sql
--              ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^ keyword.other.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^^^ meta.string.sql string.quoted.single.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--              ^ punctuation.terminator.statement.sql

-- SET ROLE <role specification>
SET ROLE r;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^ meta.statement.set.sql
--        ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^ keyword.other.sql
--       ^ meta.role-name.sql
--        ^ punctuation.terminator.statement.sql

-- SET SESSION AUTHORIZATION <value specification>
SET SESSION AUTHORIZATION 'u';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                           ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^ keyword.other.sql
--          ^^^^^^^^^^^^^ keyword.other.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                         ^ meta.string.sql string.quoted.single.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^ punctuation.terminator.statement.sql

-- SET TIME ZONE LOCAL
SET TIME ZONE LOCAL;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                 ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^ keyword.other.sql
--       ^^^^ keyword.other.sql
--            ^^^^^ constant.language.sql
--                 ^ punctuation.terminator.statement.sql

-- SET LOCAL TRANSACTION READ WRITE
SET LOCAL TRANSACTION READ WRITE;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                              ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^ keyword.other.luw.sql
--        ^^^^^^^^^^^ keyword.other.luw.sql
--                    ^^^^ constant.language.transaction.sql
--                         ^^^^^ constant.language.transaction.sql
--                              ^ punctuation.terminator.statement.sql

-- SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                              ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
--                        ^^^^^ keyword.other.luw.sql
--                              ^^^^ constant.language.transaction.sql
--                                   ^^^^^^^^^^^ constant.language.transaction.sql
--                                              ^ punctuation.terminator.statement.sql

-- SET SESSION CHARACTERISTICS AS TRANSACTION ISOLATION LEVEL REPEATABLE READ
SET SESSION CHARACTERISTICS AS TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                                                        ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^ keyword.other.sql
--          ^^^^^^^^^^^^^^^ keyword.other.luw.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^^^^^^ keyword.other.luw.sql
--                                         ^^^^^^^^^ keyword.other.luw.sql
--                                                   ^^^^^ keyword.other.luw.sql
--                                                         ^^^^^^^^^^ constant.language.transaction.sql
--                                                                    ^^^^ constant.language.transaction.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- SET CATALOG <value specification>
SET CATALOG 'cat';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^ meta.statement.set.sql
--               ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^ keyword.other.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--           ^^^ meta.string.sql string.quoted.single.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--               ^ punctuation.terminator.statement.sql

-- SET NAMES <value specification>
SET NAMES 'utf8';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^ meta.statement.set.sql
--              ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^ keyword.other.sql
--        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--         ^^^^ meta.string.sql string.quoted.single.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--              ^ punctuation.terminator.statement.sql

-- SET PATH <value specification>
SET PATH 's1, s2';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^ meta.statement.set.sql
--               ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^ keyword.other.sql
--       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--        ^^^ meta.string.sql string.quoted.single.sql
--            ^^ meta.string.sql string.quoted.single.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--               ^ punctuation.terminator.statement.sql

-- SET TIME ZONE <interval value expression>
SET TIME ZONE INTERVAL '+02:00' HOUR TO MINUTE;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                            ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^ keyword.other.sql
--       ^^^^ keyword.other.sql
--            ^^^^^^^^ storage.type.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                              ^^^^ keyword.other.unit.sql
--                                   ^^ keyword.other.unit.sql
--                                      ^^^^^^ keyword.other.unit.sql
--                                            ^ punctuation.terminator.statement.sql

-- SET CONSTRAINTS ALL DEFERRED
SET CONSTRAINTS ALL DEFERRED;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                          ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.sql
--              ^^^ constant.language.sql
--                  ^^^^^^^^ storage.modifier.sql
--                          ^ punctuation.terminator.statement.sql

-- SET CONSTRAINTS <constraint name> , <constraint name> IMMEDIATE
SET CONSTRAINTS c1, c2 IMMEDIATE;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                              ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.sql
--              ^^ meta.constraint-name.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^ meta.constraint-name.sql
--                     ^^^^^^^^^ storage.modifier.sql
--                              ^ punctuation.terminator.statement.sql

-- SET ROLE NONE
SET ROLE NONE;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^ meta.statement.set.sql
--           ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^ keyword.other.sql
--       ^^^^ constant.language.sql
--           ^ punctuation.terminator.statement.sql

-- SET TIME ZONE LOCAL, SET TRANSACTION ISOLATION LEVEL (split over lines)
SET TIME
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^ keyword.other.sql
    ZONE LOCAL;
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--            ^ - meta.statement
--  ^^^^ keyword.other.sql
--       ^^^^^ constant.language.sql
--            ^ punctuation.terminator.statement.sql
SET TRANSACTION ISOLATION
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
    LEVEL SERIALIZABLE;
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                    ^ - meta.statement
--  ^^^^^ keyword.other.luw.sql
--        ^^^^^^^^^^^^ constant.language.transaction.sql
--                    ^ punctuation.terminator.statement.sql

-- SET SESSION CHARACTERISTICS AS TRANSACTION ISOLATION LEVEL READ COMMITTED (split over lines)
SET SESSION
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^^^ keyword.other.sql
CHARACTERISTICS AS TRANSACTION ISOLATION LEVEL READ
-- <- meta.statement.set.sql keyword.other.luw.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^^^^^^^^^^^^^ keyword.other.luw.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^^^^^^ keyword.other.luw.sql
--                             ^^^^^^^^^ keyword.other.luw.sql
--                                       ^^^^^ keyword.other.luw.sql
--                                             ^^^^ constant.language.transaction.sql
COMMITTED;
-- <- meta.statement.set.sql constant.language.transaction.sql
--^^^^^^^ meta.statement.set.sql
--       ^ - meta.statement
--^^^^^^^ constant.language.transaction.sql
--       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- START statements
-- ----------------------------------------------------------------------------

-- START TRANSACTION
START TRANSACTION;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--               ^ - meta.statement
-- ^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--               ^ punctuation.terminator.statement.sql
-- SAVEPOINT <savepoint specifier>
SAVEPOINT sp1;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^ meta.statement.transaction.sql
--           ^ - meta.statement
--        ^^^ meta.savepoint-name.sql
--           ^ punctuation.terminator.statement.sql
-- ROLLBACK WORK TO SAVEPOINT <savepoint specifier>
ROLLBACK WORK TO SAVEPOINT sp1;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                            ^ - meta.statement
-- ^^^^^ keyword.other.verb.tcl.sql
--       ^^^^ keyword.other.luw.sql
--            ^^ keyword.other.luw.sql
--               ^^^^^^^^^ keyword.other.luw.sql
--                         ^^^ meta.savepoint-name.sql
--                            ^ punctuation.terminator.statement.sql
-- RELEASE SAVEPOINT <savepoint specifier>
RELEASE SAVEPOINT sp1;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                   ^ - meta.statement
--      ^^^^^^^^^ keyword.other.luw.sql
--                ^^^ meta.savepoint-name.sql
--                   ^ punctuation.terminator.statement.sql
-- COMMIT WORK
COMMIT WORK;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^ meta.statement.transaction.sql
--         ^ - meta.statement
-- ^^^ keyword.other.verb.tcl.sql
--     ^^^^ keyword.other.luw.sql
--         ^ punctuation.terminator.statement.sql

-- START TRANSACTION ISOLATION LEVEL READ COMMITTED , READ WRITE
START TRANSACTION ISOLATION LEVEL READ COMMITTED, READ WRITE;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                                                          ^ - meta.statement
--^^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^^^^^^^^^ keyword.other.luw.sql
--                          ^^^^^ keyword.other.luw.sql
--                                ^^^^ constant.language.transaction.sql
--                                     ^^^^^^^^^ constant.language.transaction.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^^ constant.language.transaction.sql
--                                                     ^^^^^ constant.language.transaction.sql
--                                                          ^ punctuation.terminator.statement.sql

-- START TRANSACTION ISOLATION LEVEL REPEATABLE READ , DIAGNOSTICS SIZE <number of conditions>
START TRANSACTION ISOLATION LEVEL REPEATABLE READ, DIAGNOSTICS SIZE 5;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                                                                   ^ - meta.statement
--^^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^^^^^^^^^ keyword.other.luw.sql
--                          ^^^^^ keyword.other.luw.sql
--                                ^^^^^^^^^^ constant.language.transaction.sql
--                                           ^^^^ constant.language.transaction.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^^^^^^^^ constant.language.transaction.sql
--                                                             ^^^^ constant.language.transaction.sql
--                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- START TRANSACTION ISOLATION LEVEL READ UNCOMMITTED
START TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                                                ^ - meta.statement
--^^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^^^^^^^^^ keyword.other.luw.sql
--                          ^^^^^ keyword.other.luw.sql
--                                ^^^^ constant.language.transaction.sql
--                                     ^^^^^^^^^^^ constant.language.transaction.sql
--                                                ^ punctuation.terminator.statement.sql

-- START TRANSACTION (split over lines)
START
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^ meta.statement.transaction.sql
--^^^ keyword.other.verb.tcl.sql
TRANSACTION;
-- <- meta.statement.transaction.sql keyword.other.luw.sql
--^^^^^^^^^ meta.statement.transaction.sql
--         ^ - meta.statement
--^^^^^^^^^ keyword.other.luw.sql
--         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- TRUNCATE statements
-- ----------------------------------------------------------------------------

-- TRUNCATE TABLE <target table>
TRUNCATE TABLE t;
-- <- meta.statement.truncate.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^ meta.statement.truncate.sql
--              ^ - meta.statement
--^^^^^^ keyword.other.verb.dml.sql
--       ^^^^^ keyword.other.dml.sql
--             ^ meta.table-name.sql
--              ^ punctuation.terminator.statement.sql

-- TRUNCATE TABLE <target table> CONTINUE IDENTITY
TRUNCATE TABLE t CONTINUE IDENTITY;
-- <- meta.statement.truncate.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql
--                                ^ - meta.statement
--^^^^^^ keyword.other.verb.dml.sql
--       ^^^^^ keyword.other.dml.sql
--             ^ meta.table-name.sql
--               ^^^^^^^^ storage.modifier.sql
--                        ^^^^^^^^ storage.modifier.sql
--                                ^ punctuation.terminator.statement.sql

-- TRUNCATE TABLE ONLY ( <table name> ) RESTART IDENTITY
TRUNCATE TABLE ONLY (t) RESTART IDENTITY;
-- <- meta.statement.truncate.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql
--                                      ^ - meta.statement
--^^^^^^ keyword.other.verb.dml.sql
--       ^^^^^ keyword.other.dml.sql
--             ^^^^ storage.modifier.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^ meta.table-name.sql
--                    ^ punctuation.section.group.end.sql
--                      ^^^^^^^ storage.modifier.sql
--                              ^^^^^^^^ storage.modifier.sql
--                                      ^ punctuation.terminator.statement.sql

-- TRUNCATE TABLE <target table> RESTART IDENTITY (split over lines)
TRUNCATE TABLE t RESTART
-- <- meta.statement.truncate.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql
--^^^^^^ keyword.other.verb.dml.sql
--       ^^^^^ keyword.other.dml.sql
--             ^ meta.table-name.sql
--               ^^^^^^^ storage.modifier.sql
    IDENTITY;
-- <- meta.statement.truncate.sql
--^^^^^^^^^^ meta.statement.truncate.sql
--          ^ - meta.statement
--  ^^^^^^^^ storage.modifier.sql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

-- WITH <query name> AS <table subquery> <update statement: searched>
WITH c AS (SELECT 1 AS a) UPDATE t SET a = 1;
-- <- meta.statement.update.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.select
--^^^^^^^^^ meta.statement.update.sql meta.clause.with.sql - meta.statement.select
--         ^^^^^^^^^^^^^ meta.statement.update.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                      ^^ meta.statement.update.sql meta.clause.with.sql - meta.statement.select
--                        ^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.clause - meta.statement.update meta.statement.update
--                                          ^ - meta.statement
--^^ keyword.other.dml.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                                 ^^^ keyword.other.dml.sql

-- UPDATE <target table> SET <set clause>
UPDATE t SET a = 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ meta.column-name.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.terminator.statement.sql

-- UPDATE <target table> SET ( <set target list> ) = ( <assigned row> )
UPDATE t SET (a, b) = (1, 2);
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ punctuation.section.group.begin.sql
--            ^ meta.column-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^ meta.column-name.sql
--                ^ punctuation.section.group.end.sql
--                  ^ keyword.operator.assignment.sql
--                    ^ punctuation.section.group.begin.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.section.group.end.sql
--                          ^ punctuation.terminator.statement.sql

-- UPDATE <target table> SET <set clause> , <set clause> WHERE <search condition>
UPDATE t SET a = 1, b = NULL WHERE id = 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ meta.column-name.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.separator.sequence.sql
--                  ^ meta.column-name.sql
--                    ^ keyword.operator.assignment.sql
--                      ^^^^ constant.language.null.sql
--                           ^^^^^ keyword.other.dml.sql
--                                 ^^ meta.column-name.sql
--                                    ^ keyword.operator.comparison.sql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                       ^ punctuation.terminator.statement.sql

-- UPDATE <target table> AS <correlation name> SET <set clause list>
UPDATE t AS x SET a = DEFAULT;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^ keyword.operator.assignment.as.sql
--          ^ meta.alias.table.sql
--            ^^^ keyword.other.dml.sql
--                ^ meta.column-name.sql
--                  ^ keyword.operator.assignment.sql
--                    ^^^^^^^ constant.language.default.sql
--                           ^ punctuation.terminator.statement.sql

-- UPDATE ONLY ( <table name> ) SET <set clause list>
UPDATE ONLY (t) SET a = 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ storage.modifier.sql
--          ^ punctuation.section.group.begin.sql
--           ^ meta.table-name.sql
--            ^ punctuation.section.group.end.sql
--              ^^^ keyword.other.dml.sql
--                  ^ meta.column-name.sql
--                    ^ keyword.operator.assignment.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- UPDATE <target table> SET <set clause list> WHERE CURRENT OF <cursor name>
UPDATE t SET a = 1 WHERE CURRENT OF c;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ meta.column-name.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^^^^^ keyword.other.dml.sql
--                       ^^^^^^^ keyword.other.dml.sql
--                               ^^ keyword.other.dml.sql
--                                  ^ meta.cursor-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- UPDATE <target table> FOR PORTION OF <application time period name> FROM <point in time 1> TO <point in time 2> AS <correlation name> SET <set clause list>
UPDATE t FOR PORTION OF p FROM DATE '2024-01-01' TO DATE '2025-01-01' AS x SET a = 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^^^^^^^ keyword.other.dml.sql
--                   ^^ keyword.other.dml.sql
--                      ^ meta.other-name.sql
--                        ^^^^ keyword.operator.comparison.sql
--                             ^^^^ storage.type.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                               ^^ keyword.operator.comparison.sql
--                                                  ^^^^ storage.type.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                        ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                    ^^ keyword.operator.assignment.as.sql
--                                                                       ^ meta.alias.table.sql
--                                                                         ^^^ keyword.other.dml.sql
--                                                                             ^ meta.column-name.sql
--                                                                               ^ keyword.operator.assignment.sql
--                                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                  ^ punctuation.terminator.statement.sql

-- UPDATE <target table> FOR PORTION OF <application time period name>
--   FROM ( <point in time 1> ) TO <point in time 2> AS <correlation name> SET <set clause list>
UPDATE t FOR PORTION OF p FROM (DATE '2024-01-01') TO CURRENT_DATE + INTERVAL '1' YEAR AS x SET a = 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^^^^^^^ keyword.other.dml.sql
--                   ^^ keyword.other.dml.sql
--                      ^ meta.other-name.sql
--                        ^^^^ keyword.operator.comparison.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^ storage.type.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                    ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^ keyword.operator.comparison.sql
--                                                    ^^^^^^^^^^^^ support.function.scalar.sql
--                                                                 ^ keyword.operator.arithmetic.sql
--                                                                   ^^^^^^^^ storage.type.sql
--                                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                             ^ meta.string.sql string.quoted.single.sql
--                                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                ^^^^ keyword.other.unit.sql
--                                                                                     ^^ keyword.operator.assignment.as.sql
--                                                                                        ^ meta.alias.table.sql
--                                                                                          ^^^ keyword.other.dml.sql
--                                                                                              ^ meta.column-name.sql
--                                                                                                ^ keyword.operator.assignment.sql
--                                                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                   ^ punctuation.terminator.statement.sql

-- UPDATE <table name> SET <column name> = <value> (unterminated) WITH <query name> AS ( <query expression> ) <query expression>
UPDATE t SET a = 1
WITH x AS (SELECT 1) SELECT * FROM x;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.update
--^^ meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.update
--  ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.update
--                   ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause - meta.statement.update

-- ----------------------------------------------------------------------------
-- VALUES statements
-- ----------------------------------------------------------------------------

-- VALUES <row value expression list>
VALUES (1, 'a'), (2, 'b');
-- <- meta.statement.values.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.values.sql
--                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ punctuation.section.group.begin.sql
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.separator.sequence.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^ meta.string.sql string.quoted.single.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--            ^ punctuation.section.group.end.sql
--             ^ punctuation.separator.sequence.sql
--               ^ punctuation.section.group.begin.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                      ^ punctuation.section.group.end.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- WITH statements
-- ----------------------------------------------------------------------------

-- WITH RECURSIVE <query name> ( <with column list> ) AS ( <query expression> ) ,
--   <query name> AS ( <query expression> ) <query expression>
WITH RECURSIVE tree (id, parent) AS (
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--   ^^^^^^^^^ storage.modifier.sql
--             ^^^^ meta.cte-table-name.sql
--                  ^^^^^^^^^^^^ meta.group
--                  ^ punctuation.section.group.begin.sql
--                   ^^ meta.column-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^ meta.column-name.sql
--                             ^ punctuation.section.group.end.sql
--                               ^^ keyword.operator.assignment.as.sql
--                                  ^ punctuation.section.group.begin.sql
    SELECT id, parent FROM nodes
-- <- meta.statement.select.sql meta.clause.with.sql
--^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^ meta.column-name.sql
--           ^ punctuation.separator.sequence.sql
--             ^^^^^^ meta.column-name.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^^^^^ meta.table-name.sql
)
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.section.group.end.sql
, other AS (SELECT 1)
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.separator.sequence.cte.sql
--^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--          ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                  ^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--^^^^^ meta.cte-table-name.sql
--      ^^ keyword.operator.assignment.as.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^ keyword.other.verb.dml.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.section.group.end.sql
SELECT * FROM tree;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                ^ - meta.statement
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^ meta.table-name.sql
--                ^ punctuation.terminator.statement.sql

-- WITH <query name> AS <table subquery> <query expression>
WITH c AS (SELECT 1) SELECT * FROM c;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--         ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                 ^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                   ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--                                  ^ - meta.statement - meta.clause.with
--^^ keyword.other.dml.sql
--   ^ meta.cte-table-name.sql
--     ^^ keyword.operator.assignment.as.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^ constant.other.wildcard.asterisk.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- WITH <query name> AS <table subquery> <query expression>  (nested subqueries)
WITH c AS (SELECT * FROM (SELECT 1) AS x) SELECT * FROM c WHERE a IN (SELECT a FROM c);
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--         ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql - meta.group meta.statement.select meta.group meta.statement.select
--                        ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                ^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql - meta.group meta.statement.select meta.group meta.statement.select
--                                      ^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--                                                                    ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.clause.with
--                                                                                   ^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--^^ keyword.other.dml.sql
--   ^ meta.cte-table-name.sql
--     ^^ keyword.operator.assignment.as.sql
--        ^^^^^^^^^^^^^^^ meta.group.sql - meta.group meta.group
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ constant.other.wildcard.asterisk.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^^^^^^^^^^ meta.group.sql meta.group.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.section.group.end.sql
--                                 ^^^^^^ meta.group.sql - meta.group meta.group
--                                  ^^ keyword.operator.assignment.as.sql
--                                     ^ meta.alias.table.sql
--                                      ^ punctuation.section.group.end.sql
--                                        ^^^^^^ keyword.other.verb.dml.sql
--                                               ^ constant.other.wildcard.asterisk.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                      ^ meta.table-name.sql
--                                                        ^^^^^ keyword.other.dml.sql
--                                                              ^ meta.column-name.sql
--                                                                ^^ keyword.operator.comparison.sql
--                                                                   ^^^^^^^^^^^^^^^^^ meta.group.sql
--                                                                   ^ punctuation.section.group.begin.sql
--                                                                    ^^^^^^ keyword.other.verb.dml.sql
--                                                                           ^ meta.column-name.sql
--                                                                             ^^^^ keyword.other.dml.sql
--                                                                                  ^ meta.table-name.sql
--                                                                                   ^ punctuation.section.group.end.sql
--                                                                                    ^ punctuation.terminator.statement.sql

-- WITH RECURSIVE <with list element> <search clause> <cycle clause> <query expression>
WITH RECURSIVE r (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM r) SEARCH DEPTH FIRST BY n SET ord CYCLE n SET is_cycle USING path SELECT * FROM r;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                                                                                                                               ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                                                                                                                              ^ - meta.statement - meta.clause
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ storage.modifier.sql
--             ^ meta.cte-table-name.sql
--               ^ punctuation.section.group.begin.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^^^^ keyword.other.verb.dml.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^^^ keyword.other.dml.sql
--                                      ^^^ keyword.other.dml.sql
--                                          ^^^^^^ keyword.other.verb.dml.sql
--                                                 ^ meta.column-name.sql
--                                                   ^ keyword.operator.arithmetic.sql
--                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                       ^^^^ keyword.other.dml.sql
--                                                            ^ meta.table-name.sql
--                                                             ^ punctuation.section.group.end.sql
--                                                               ^^^^^^ keyword.other.dml.sql
--                                                                      ^^^^^ keyword.other.dml.sql
--                                                                            ^^^^^ keyword.other.dml.sql
--                                                                                  ^^ keyword.other.dml.sql
--                                                                                     ^ meta.column-name.sql
--                                                                                       ^^^ keyword.other.dml.sql
--                                                                                           ^^^ meta.column-name.sql
--                                                                                               ^^^^^ keyword.other.dml.sql
--                                                                                                     ^ meta.column-name.sql
--                                                                                                       ^^^ keyword.other.dml.sql
--                                                                                                           ^^^^^^^^ meta.column-name.sql
--                                                                                                                    ^^^^^ keyword.other.dml.sql
--                                                                                                                          ^^^^ meta.column-name.sql
--                                                                                                                               ^^^^^^ keyword.other.verb.dml.sql
--                                                                                                                                      ^ constant.other.wildcard.asterisk.sql
--                                                                                                                                        ^^^^ keyword.other.dml.sql
--                                                                                                                                             ^ meta.table-name.sql
--                                                                                                                                              ^ punctuation.terminator.statement.sql

-- WITH RECURSIVE <with list element> <cycle clause> ::= CYCLE <cycle column list>
--   SET <cycle mark column> USING <path column> <query expression>
WITH RECURSIVE r (id) AS (SELECT 1) CYCLE id SET is_cycle USING path SELECT * FROM r;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                        ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                                   ^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                  ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ storage.modifier.sql
--             ^ meta.cte-table-name.sql
--               ^ punctuation.section.group.begin.sql
--                ^^ meta.column-name.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^ keyword.operator.assignment.as.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^^^^ keyword.other.dml.sql
--                                        ^^ meta.column-name.sql
--                                           ^^^ keyword.other.dml.sql
--                                               ^^^^^^^^ meta.column-name.sql
--                                                        ^^^^^ keyword.other.dml.sql
--                                                              ^^^^ meta.column-name.sql
--                                                                   ^^^^^^ keyword.other.verb.dml.sql
--                                                                          ^ constant.other.wildcard.asterisk.sql
--                                                                            ^^^^ keyword.other.dml.sql
--                                                                                 ^ meta.table-name.sql
--                                                                                  ^ punctuation.terminator.statement.sql

-- WITH <query name> AS <table subquery> , <query name> ( <with column list> )
--   AS <table subquery> <query expression>
WITH a AS (SELECT 1), b (x) AS (SELECT 2) SELECT * FROM a, b;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--         ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                 ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                              ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                                      ^^ meta.statement.select.sql meta.clause.with.sql
--                                        ^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                          ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^ meta.cte-table-name.sql
--     ^^ keyword.operator.assignment.as.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.section.group.end.sql
--                  ^ punctuation.separator.sequence.cte.sql
--                    ^ meta.cte-table-name.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^ meta.column-name.sql
--                        ^ punctuation.section.group.end.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^^^ keyword.other.verb.dml.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.section.group.end.sql
--                                        ^^^^^^ keyword.other.verb.dml.sql
--                                               ^ constant.other.wildcard.asterisk.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                      ^ meta.table-name.sql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^ meta.table-name.sql
--                                                          ^ punctuation.terminator.statement.sql

-- WITH RECURSIVE <with list element> SEARCH BREADTH FIRST BY <column name list>
--   SET <sequence column> <query expression>
WITH RECURSIVE r (n) AS (SELECT 1) SEARCH BREADTH FIRST BY n SET ord SELECT * FROM r;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                       ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                                   ^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                  ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ storage.modifier.sql
--             ^ meta.cte-table-name.sql
--               ^ punctuation.section.group.begin.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^^^^ keyword.other.verb.dml.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^^^^ keyword.other.dml.sql
--                                        ^^^^^^^ keyword.other.dml.sql
--                                                ^^^^^ keyword.other.dml.sql
--                                                      ^^ keyword.other.dml.sql
--                                                         ^ meta.column-name.sql
--                                                           ^^^ keyword.other.dml.sql
--                                                               ^^^ meta.column-name.sql
--                                                                   ^^^^^^ keyword.other.verb.dml.sql
--                                                                          ^ constant.other.wildcard.asterisk.sql
--                                                                            ^^^^ keyword.other.dml.sql
--                                                                                 ^ meta.table-name.sql
--                                                                                  ^ punctuation.terminator.statement.sql

-- WITH RECURSIVE <with list element> CYCLE <cycle column list> SET <cycle mark column>
--   TO <cycle mark value> DEFAULT <non-cycle mark value> USING <path column>
--   <query expression>
WITH RECURSIVE r (id) AS (SELECT 1) CYCLE id SET c TO 'Y' DEFAULT 'N' USING p SELECT * FROM r;
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                        ^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                                            ^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                           ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ storage.modifier.sql
--             ^ meta.cte-table-name.sql
--               ^ punctuation.section.group.begin.sql
--                ^^ meta.column-name.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^ keyword.operator.assignment.as.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.section.group.end.sql
--                                  ^^^^^ keyword.other.dml.sql
--                                        ^^ meta.column-name.sql
--                                           ^^^ keyword.other.dml.sql
--                                               ^ meta.column-name.sql
--                                                 ^^ keyword.other.dml.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                     ^ meta.string.sql string.quoted.single.sql
--                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^^^^^^^ keyword.other.dml.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                 ^ meta.string.sql string.quoted.single.sql
--                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                    ^^^^^ keyword.other.dml.sql
--                                                                          ^ meta.column-name.sql
--                                                                            ^^^^^^ keyword.other.verb.dml.sql
--                                                                                   ^ constant.other.wildcard.asterisk.sql
--                                                                                     ^^^^ keyword.other.dml.sql
--                                                                                          ^ meta.table-name.sql
--                                                                                           ^ punctuation.terminator.statement.sql

-- WITH <query name> AS <table subquery> <insert statement>
WITH c AS (SELECT 1 AS a) INSERT INTO t SELECT a FROM c;
-- <- meta.statement.insert.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^ meta.statement.insert.sql meta.clause.with.sql
--         ^^^^^^^^^^^^^ meta.statement.insert.sql meta.clause.with.sql meta.statement.select.sql
--                      ^^ meta.statement.insert.sql meta.clause.with.sql
--                        ^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                      ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                                                     ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^ meta.cte-table-name.sql
--     ^^ keyword.operator.assignment.as.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^ meta.alias.column.sql
--                      ^ punctuation.section.group.end.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^^^^ keyword.other.dml.sql
--                                    ^ meta.table-name.sql
--                                      ^^^^^^ keyword.other.verb.dml.sql
--                                             ^ meta.column-name.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^ meta.table-name.sql
--                                                     ^ punctuation.terminator.statement.sql

-- WITH <query name>  (incomplete, no <with clause>)
WITH c;
-- <- meta.clause.with.sql keyword.other.dml.sql - meta.statement
--^^ meta.clause.with.sql keyword.other.dml.sql - meta.statement
--   ^^ - meta.clause.with - meta.statement - meta.cte-table-name

-- WITH <query name> AS <table subquery>  (incomplete)
WITH c AS (SELECT 1);
-- <- meta.clause.with.sql - meta.statement.select
--^^^^^^^^^ meta.clause.with.sql - meta.statement.select
--         ^^^^^^^^ meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                 ^ meta.clause.with.sql - meta.statement.select
--                  ^ - meta.statement
--   ^ meta.cte-table-name.sql
--     ^^ keyword.operator.assignment.as.sql

-- WITH <query name> AS <table subquery> <query expression body>  (line breaks)
WITH c
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.with
--^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.with
--   ^ meta.cte-table-name.sql
    AS (SELECT 1)
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--  ^^ keyword.operator.assignment.as.sql
SELECT * FROM c;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.clause
--^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause - meta.statement.select meta.statement.select
--             ^ - meta.statement
