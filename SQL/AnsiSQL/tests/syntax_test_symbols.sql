-- SYNTAX TEST "Packages/SQL/AnsiSQL.sublime-syntax"

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- <array value constructor by enumeration> ::=
--    ARRAY <left bracket> <array element list> <right bracket>
    ARRAY [ col1, col2 ]
--          @@@@ reference
--                @@@@ reference

-- <char length expression> ::= { CHAR_LENGTH | CHARACTER_LENGTH }
--   ( <character value expression> [ USING <char length units> ] )
    CHAR_LENGTH ( s USING OCTETS ) , CHARACTER_LENGTH ( s USING CHARACTERS )
--  @@@@@@@@@@@ reference
--                @ reference
--                                   @@@@@@@@@@@@@@@@ reference
--                                                      @ reference

-- <character substring function> ::= SUBSTRING ( <character value expression>
--   FROM <start position> FOR <string length> USING <char length units> )
    SUBSTRING ( s FROM 2 FOR 3 USING OCTETS )
--  @@@@@@@@@ reference
--              @ reference

-- <character position expression> ::= POSITION ( <character value expression 1> IN
--   <character value expression 2> USING <char length units> ) , <character overlay function>
    POSITION ( a IN b USING CHARACTERS ) , OVERLAY ( a PLACING b FROM 1 USING OCTETS )
--  @@@@@@@@ reference
--             @ reference
--                  @ reference
--                                         @@@@@@@ reference
--                                                   @ reference
--                                                             @ reference

-- <character transliteration> ::= TRANSLATE ( <character value expression> USING
--   <transliteration name> ) , <transcoding> ::= CONVERT ( <character value expression>
--   USING <transcoding name> )
    TRANSLATE ( s USING latin_to_ascii ) , CONVERT ( s USING utf8_to_latin1 )
--  @@@@@@@@@ reference
--              @ reference
--                      @@@@@@@@@@@@@@ reference
--                                         @@@@@@@ reference
--                                                   @ reference
--                                                           @@@@@@@@@@@@@@ reference

-- <normalize function> ::= NORMALIZE ( <character value expression>
--   [ , <normal form> [ , <normalize function result length> ] ] )
    NORMALIZE ( s ) , NORMALIZE ( s , NFKC ) , NORMALIZE ( nfc , NFD , 10 )
--  @@@@@@@@@ reference
--              @ reference
--                    @@@@@@@@@ reference
--                                @ reference
--                                             @@@@@@@@@ reference
--                                                         @@@ reference

-- SELECT <nth value function> OVER <window name> FROM <table name>
SELECT NTH_VALUE ( a , 2 ) FROM FIRST OVER w FROM t ;
--     @@@@@@@@@ reference
--                 @ reference
--                                         @ reference
--                                                @ reference

-- <general set function> ::= <computational operation> ( <value expression> ) ,
--   <computational operation> ::= EVERY | STDDEV_POP | STDDEV_SAMP | VAR_POP | VAR_SAMP
    EVERY ( b ) , STDDEV_POP ( a ) , STDDEV_SAMP ( a ) , VAR_POP ( a ) , VAR_SAMP ( a )
--  @@@@@ reference
--          @ reference
--                @@@@@@@@@@ reference
--                             @ reference
--                                   @@@@@@@@@@@ reference
--                                                 @ reference
--                                                       @@@@@@@ reference
--                                                                 @ reference
--                                                                       @@@@@@@@ reference
--                                                                                  @ reference

-- <computational operation> ::= COLLECT | FUSION | INTERSECTION ,
--   <binary set function type> ::= COVAR_POP | COVAR_SAMP | CORR
    COLLECT ( m ) , FUSION ( m ) , INTERSECTION ( m ) , COVAR_POP ( a , b ) , COVAR_SAMP ( a , b ) , CORR ( a , b )
--  @@@@@@@ reference
--            @ reference
--                  @@@@@@ reference
--                           @ reference
--                                 @@@@@@@@@@@@ reference
--                                                @ reference
--                                                      @@@@@@@@@ reference
--                                                                  @ reference
--                                                                      @ reference
--                                                                            @@@@@@@@@@ reference
--                                                                                         @ reference
--                                                                                             @ reference
--                                                                                                   @@@@ reference
--                                                                                                          @ reference
--                                                                                                              @ reference

-- <binary set function type> ::= REGR_SLOPE | REGR_INTERCEPT | REGR_COUNT | REGR_R2 | REGR_AVGX | ...
    REGR_SLOPE ( a , b ) , REGR_INTERCEPT ( a , b ) , REGR_COUNT ( a , b ) , REGR_R2 ( a , b ) , REGR_AVGX ( a , b )
--  @@@@@@@@@@ reference
--               @ reference
--                   @ reference
--                         @@@@@@@@@@@@@@ reference
--                                          @ reference
--                                              @ reference
--                                                    @@@@@@@@@@ reference
--                                                                 @ reference
--                                                                     @ reference
--                                                                           @@@@@@@ reference
--                                                                                     @ reference
--                                                                                         @ reference
--                                                                                               @@@@@@@@@ reference
--                                                                                                           @ reference
--                                                                                                               @ reference

-- <binary set function type> ::= ... | REGR_AVGY | REGR_SXX | REGR_SYY | REGR_SXY ,
--   <grouping operation> ::= GROUPING ( <column reference> [ { , <column reference> }... ] )
    REGR_AVGY ( a , b ) , REGR_SXX ( a , b ) , REGR_SYY ( a , b ) , REGR_SXY ( a , b ) , GROUPING ( a , b )
--  @@@@@@@@@ reference
--              @ reference
--                  @ reference
--                        @@@@@@@@ reference
--                                   @ reference
--                                       @ reference
--                                             @@@@@@@@ reference
--                                                        @ reference
--                                                            @ reference
--                                                                  @@@@@@@@ reference
--                                                                             @ reference
--                                                                                 @ reference
--                                                                                       @@@@@@@@ reference
--                                                                                                  @ reference
--                                                                                                      @ reference

-- <hypothetical set function> ::= <rank function type>
--   ( <hypothetical set function value expression list> ) <within group specification> ,
--   <rank function type> ::= RANK | DENSE_RANK | PERCENT_RANK | CUME_DIST
    RANK ( 1 ) WITHIN GROUP ( ORDER BY a ) , DENSE_RANK ( 1 ) WITHIN GROUP ( ORDER BY a DESC ) , PERCENT_RANK ( 1 ) WITHIN GROUP ( ORDER BY a ) , CUME_DIST ( 1 ) WITHIN GROUP ( ORDER BY a )
--  @@@@ reference
--                                     @ reference
--                                           @@@@@@@@@@ reference
--                                                                                    @ reference
--                                                                                               @@@@@@@@@@@@ reference
--                                                                                                                                          @ reference
--                                                                                                                                                @@@@@@@@@ reference
--                                                                                                                                                                                        @ reference

-- <computational operation> ::= ANY | SOME  (aggregate functions, not quantifiers)
    ANY ( b ) , SOME ( b )
--  @@@ reference
--        @ reference
--              @@@@ reference
--                     @ reference

-- <listagg set function> ::= LISTAGG ( DISTINCT <character value expression> , <listagg separator>
--   ON OVERFLOW TRUNCATE WITHOUT COUNT ) , <overflow behavior> ::= ERROR
    LISTAGG ( DISTINCT a , x ON OVERFLOW TRUNCATE WITHOUT COUNT ) , LISTAGG ( a , x ON OVERFLOW ERROR )
--  @@@@@@@ reference
--                     @ reference
--                         @ reference
--                                                                  @@@@@@@ reference
--                                                                            @ reference
--                                                                                @ reference

-- <JSON array aggregate constructor> ::= JSON_ARRAYAGG ( <JSON value expression>
--   <JSON array aggregate order by clause> <JSON constructor null clause> )
    JSON_ARRAYAGG ( a ORDER BY a DESC ABSENT ON NULL )
--  @@@@@@@@@@@@@ reference
--                  @ reference
--                             @ reference

-- <next value expression> ::= NEXT VALUE FOR <sequence generator name>
    NEXT VALUE FOR seq , NEXT VALUE FOR s.seq , next , value
--                 @@@ reference
--                                      @ reference
--                                        @@@ reference
--                                              @@@@ reference

-- <cast specification> ::= CAST ( <cast operand> AS <user-defined type name> ) ,
--   <user-defined type name> ::= <schema name> . <qualified identifier>
    CAST ( a AS s.person ) , TREAT ( a AS s.employee )
--  @@@@ reference
--         @ reference
--              @ reference
--                           @@@@@ reference
--                                   @ reference
--                                        @ reference

-- SELECT <multiset set function> , <multiset element reference> , <cardinality expression> ,
--   <reference resolution> FROM <table name>  (SET is no statement here)
--   <multiset set function> ::= SET ( <multiset value expression> )
SELECT SET ( m ) , ELEMENT ( m ) , CARDINALITY ( m ) , DEREF ( r ) FROM t ;
--     @@@ reference
--           @ reference
--                 @@@@@@@ reference
--                           @ reference
--                                 @@@@@@@@@@@ reference
--                                               @ reference
--                                                     @@@@@ reference
--                                                             @ reference
--                                                                      @ reference

-- <routine invocation> ::= <schema name> . <qualified identifier> <SQL argument list> ,
--   <direct invocation> ::= <value expression primary> . <method name> <SQL argument list>
    s.f ( 1 ) , a.method ( 1 ) , "s"."f" ( 1 ) , s.t.f ( )
--    @ reference
--                @@@@@@ reference
--                                   @@@ reference
--                                                   @ reference

-- <static method invocation> ::= <path-resolved user-defined type name> :: <method name>
--   [ <SQL argument list> ]
    person::create ( 1 ) , person :: m
--          @@@@@@ reference
--                                   @ reference

-- <dereference operation> ::= <reference value expression> -> <attribute name>
    r -> name , r->name
--  @ reference
--       @@@@ reference
--              @ reference
--                 @@@@ reference

-- <datetime factor> ::= <datetime primary> <time zone>
--   <time zone> ::= AT <time zone specifier>
--   <time zone specifier> ::= LOCAL | TIME ZONE <interval primary>
    ts AT LOCAL , ts AT TIME ZONE INTERVAL '+02:00' HOUR TO MINUTE , ts AT TIME ZONE tz
--  @@ reference
--                @@ reference
--                                                                   @@ reference
--                                                                                   @@ reference

-- <interval value expression> ::= ( <datetime value expression> - <datetime term> )
--     <interval qualifier>
    ( a - b ) DAY TO SECOND , ( a - b ) YEAR , ( a ) day_count
--    @ reference
--        @ reference
--                              @ reference
--                                  @ reference
--                                               @ reference
--                                                   @@@@@@@@@ reference

-- <multiset value expression> ::= <multiset value expression> MULTISET { UNION | EXCEPT }
--   [ ALL | DISTINCT ] <multiset term>
--   <multiset term> ::= <multiset term> MULTISET INTERSECT [ ALL | DISTINCT ] <multiset primary>
    a MULTISET UNION ALL b , a MULTISET EXCEPT DISTINCT b , a MULTISET INTERSECT b , MULTISET [ 1 ]
--  @ reference
--                       @ reference
--                           @ reference
--                                                      @ reference
--                                                          @ reference
--                                                                               @ reference

-- <member predicate> ::= <row value predicand> [ NOT ] MEMBER [ OF ] <multiset value expression>
--   <submultiset predicate> ::= <row value predicand> [ NOT ] SUBMULTISET [ OF ]
--     <multiset value expression>
    x MEMBER OF m , x NOT MEMBER m , m SUBMULTISET OF n , m NOT SUBMULTISET n
--  @ reference
--              @ reference
--                  @ reference
--                               @ reference
--                                   @ reference
--                                                    @ reference
--                                                        @ reference
--                                                                          @ reference

-- <datetime value function> , <general value specification> ::= CURRENT_PATH
--   | CURRENT_DEFAULT_TRANSFORM_GROUP
--   | CURRENT_TRANSFORM_GROUP_FOR_TYPE <path-resolved user-defined type name> | SYSTEM_USER | ...
    CURRENT_DATE , CURRENT_TIME , LOCALTIME , LOCALTIMESTAMP , CURRENT_PATH , CURRENT_DEFAULT_TRANSFORM_GROUP
--  @@@@@@@@@@@@ reference
--                 @@@@@@@@@@@@ reference
--                                @@@@@@@@@ reference
--                                            @@@@@@@@@@@@@@ reference
    , CURRENT_TRANSFORM_GROUP_FOR_TYPE s.person , SYSTEM_USER
--                                     @ reference

-- <fold> ::= UPPER ( <character value expression> ) ,
--   <width bucket function> ::= WIDTH_BUCKET ( <operand> , <bound 1> , <bound 2> , <count> ) ,
--   <trim array function> ::= TRIM_ARRAY ( <array value expression> , <numeric value expression> ) ,
--   <window function> ::= ROW_NUMBER ( ) OVER <window specification>
--   | { LEAD | LAG } ( <value expression> ) OVER <window name>
    UPPER ( a ) , WIDTH_BUCKET ( a , 0 , 10 , 5 ) , TRIM_ARRAY ( arr , 1 ) , ROW_NUMBER ( ) OVER ( ) , LAG ( a ) OVER w
--  @@@@@ reference
--          @ reference
--                @@@@@@@@@@@@ reference
--                               @ reference
--                                                  @@@@@@@@@@ reference
--                                                               @@@ reference
--                                                                           @@@@@@@@@@ reference
--                                                                                                     @@@ reference
--                                                                                                           @ reference
--                                                                                                                    @ reference

-- <call statement>: meta.function-call covers the name of the routine only
CALL d.s.p(1);
--       @ reference

-- <new specification>: meta.function-call covers the name of the type only
SELECT NEW d.t(1);
--         @ reference

-- <check constraint definition>: a blank before the arguments of a cast
CREATE DOMAIN d AS integer CHECK (CAST (VALUE AS u) > 0);
--            @ definition
--                                @@@@ reference

-- <like predicate>: the further operands of a composed pattern
SELECT a LIKE CONCAT ('x\%', b) ESCAPE '\';
--     @ reference
--            @@@@@@ reference
--                           @ reference

-- <similar predicate>: the further operands of a composed pattern
SELECT a SIMILAR TO CONCAT ('x^%', b) ESCAPE '^';
--     @ reference
--                  @@@@@@ reference
--                                 @ reference

-- SELECT VALUE_OF(COLLATION FOR(<unsigned literal>.SPECIFICTYPE) AT
-- BEGIN_PARTITION, COLLATION FOR(<unsigned literal>.SPECIFICTYPE))
SELECT VALUE_OF(a AT BEGIN_PARTITION, a);
--     @@@@@@@@ reference
--              @ reference
--                                    @ reference

-- SELECT OCCURRENCES_REGEX(COLLATION FOR(<unsigned literal>.SPECIFICTYPE)
-- FLAG COLLATION FOR(<unsigned literal>.SPECIFICTYPE) IN <regex subject
-- string> FROM COLLATION FOR(<unsigned literal>.SPECIFICTYPE) USING
-- CHARACTERS)
SELECT OCCURRENCES_REGEX(a FLAG a IN 'x' FROM a USING CHARACTERS);
--     @@@@@@@@@@@@@@@@@ reference
--                       @ reference
--                              @ reference
--                                            @ reference

-- SELECT ARRAY_MAX_CARDINALITY (COLLATION FOR (<unsigned
-- literal>.SPECIFICTYPE))
SELECT ARRAY_MAX_CARDINALITY (a);
--     @@@@@@@@@@@@@@@@@@@@@ reference
--                            @ reference

-- SELECT MOD (COLLATION FOR (<unsigned literal>.SPECIFICTYPE), COLLATION
-- FOR (<unsigned literal>.SPECIFICTYPE))
SELECT MOD (a, a);
--     @@@ reference
--          @ reference
--             @ reference

-- SELECT POSITION_REGEX (COLLATION FOR (<unsigned literal>.SPECIFICTYPE)
-- FLAG COLLATION FOR (<unsigned literal>.SPECIFICTYPE) IN <regex subject
-- string> FROM COLLATION FOR (<unsigned literal>.SPECIFICTYPE) USING
-- CHARACTERS OCCURRENCE COLLATION FOR (<unsigned literal>.SPECIFICTYPE)
-- GROUP COLLATION FOR (<unsigned literal>.SPECIFICTYPE))
SELECT POSITION_REGEX (a FLAG a IN 'x' FROM a USING CHARACTERS OCCURRENCE a GROUP a);
--     @@@@@@@@@@@@@@ reference
--                     @ reference
--                            @ reference
--                                          @ reference
--                                                                        @ reference
--                                                                                @ reference

-- SELECT <notation as in the grammar comments of the syntaxes: keyword,
-- <name>, [ optional ], { a | b }, function> [ , ... ]
SELECT CEIL(a), CEILING(a), CLASSIFIER(), EXP(a), FIRST_VALUE(a), LAST_VALUE(a);
--     @@@@ reference
--          @ reference
--              @@@@@@@ reference
--                      @ reference
--                          @@@@@@@@@@ reference
--                                        @@@ reference
--                                            @ reference
--                                                @@@@@@@@@@@ reference
--                                                            @ reference
--                                                                @@@@@@@@@@ reference
--                                                                           @ reference

-- SELECT <notation as in the grammar comments of the syntaxes: keyword,
-- <name>, [ optional ], { a | b }, function> [ , ... ]
SELECT FLOOR(a), LOG(a, a), MATCH_NUMBER(), NTILE(a), POWER(a, a);
--     @@@@@ reference
--           @ reference
--               @@@ reference
--                   @ reference
--                      @ reference
--                          @@@@@@@@@@@@ reference
--                                          @@@@@ reference
--                                                @ reference
--                                                    @@@@@ reference
--                                                          @ reference
--                                                             @ reference

-- SELECT <trigonometric function name> ( <numeric value expression> ) [ ,
-- ... ]
SELECT SIN(a), COS(a), TAN(a), SINH(a), COSH(a), TANH(a), ASIN(a), ACOS(a), ATAN(a);
--     @@@ reference
--         @ reference
--             @@@ reference
--                 @ reference
--                     @@@ reference
--                         @ reference
--                             @@@@ reference
--                                  @ reference
--                                      @@@@ reference
--                                           @ reference
--                                               @@@@ reference
--                                                    @ reference
--                                                        @@@@ reference
--                                                             @ reference
--                                                                 @@@@ reference
--                                                                      @ reference
--                                                                          @@@@ reference
--                                                                               @ reference

-- CASE WHEN <condition> THEN NULL ELSE <result> END
SELECT CASE WHEN a THEN NULL ELSE b END;
--               @ reference
--                                @ reference

-- ----------------------------------------------------------------------------
-- ALLOCATE statements
-- ----------------------------------------------------------------------------

-- ALLOCATE DESCRIPTOR <conventional descriptor name>
ALLOCATE DESCRIPTOR d ;
--                  @ reference

-- ----------------------------------------------------------------------------
-- ALTER ASSERTION statements
-- ----------------------------------------------------------------------------

-- ALTER ASSERTION <constraint name> (no ISO statement)
ALTER ASSERTION x;
--    @@@@@@@@@ reference
--              @ reference

-- ----------------------------------------------------------------------------
-- ALTER CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- ALTER CHARACTER SET <character set name> (no ISO statement)
ALTER CHARACTER SET x;
--                  @ reference

-- ----------------------------------------------------------------------------
-- ALTER COLLATION statements
-- ----------------------------------------------------------------------------

-- ALTER COLLATION <collation name> (no ISO statement)
ALTER COLLATION x;
--    @@@@@@@@@ reference
--              @ reference

-- ----------------------------------------------------------------------------
-- ALTER DOMAIN statements
-- ----------------------------------------------------------------------------

-- ALTER DOMAIN <domain name> DROP CONSTRAINT <constraint name>
ALTER DOMAIN d DROP CONSTRAINT c;
--           @ reference
--                             @ reference

-- ALTER DOMAIN <domain name> ADD CONSTRAINT <constraint name> CHECK ( VALUE ... )
ALTER DOMAIN d ADD CONSTRAINT c CHECK (VALUE * 2 > f(VALUE));
--           @ reference
--                            @ definition
--                                                 @ reference

-- ----------------------------------------------------------------------------
-- ALTER FUNCTION statements
-- ----------------------------------------------------------------------------

-- ALTER FUNCTION <routine name> <alter routine characteristics> RESTRICT
ALTER FUNCTION f LANGUAGE SQL RESTRICT;
--             @ reference

-- ----------------------------------------------------------------------------
-- ALTER INDEX statements
-- ----------------------------------------------------------------------------

-- ALTER INDEX <index name> RENAME TO <new name> (no ISO statement)
ALTER INDEX i RENAME TO j;
--    @@@@@ reference
--          @ reference
--            @@@@@@ reference
--                      @ reference

-- ----------------------------------------------------------------------------
-- ALTER METHOD statements
-- ----------------------------------------------------------------------------

-- ALTER STATIC METHOD <method name> <data type list> FOR <type name> <alter routine characteristics> RESTRICT
ALTER STATIC METHOD s ( ) FOR p NO SQL RESTRICT ;
--                  @ reference

-- ----------------------------------------------------------------------------
-- ALTER PROCEDURE statements
-- ----------------------------------------------------------------------------

-- ALTER SPECIFIC PROCEDURE <specific name> RESTRICT
ALTER SPECIFIC PROCEDURE p RESTRICT;
--                       @ reference

-- ----------------------------------------------------------------------------
-- ALTER PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- ALTER PROPERTY GRAPH <property graph name> ADD VERTEX TABLES ( <vertex table definition> )
ALTER PROPERTY GRAPH g ADD VERTEX TABLES (person KEY (id));
--                   @ reference
--                                        @@@@@@ reference
--                                                    @@ reference

-- ALTER PROPERTY GRAPH <property graph name> ADD EDGE TABLES ( <edge table definition> )
ALTER PROPERTY GRAPH g ADD EDGE TABLES (knows SOURCE person DESTINATION person);
--                   @ reference
--                                      @@@@@ reference
--                                                   @@@@@@ reference
--                                                                      @@@@@@ reference

-- ALTER PROPERTY GRAPH <property graph name> ALTER EDGE TABLE <element table alias>
--   ADD LABEL <label name> PROPERTIES ( <derived property> )
ALTER PROPERTY GRAPH g ALTER EDGE TABLE knows ADD LABEL k PROPERTIES (since);
--                   @ reference
--                                      @@@@@ reference
--                                                      @ definition
--                                                                    @@@@@ reference

-- ALTER PROPERTY GRAPH <property graph name> ALTER VERTEX TABLE <element table alias> DROP LABEL (label name in brackets, invalid)
ALTER PROPERTY GRAPH g ALTER VERTEX TABLE person DROP LABEL (p);
--                   @ reference
--                                        @@@@@@ reference
--                                                           @ reference

-- ----------------------------------------------------------------------------
-- ALTER ROLE statements
-- ----------------------------------------------------------------------------

-- ALTER ROLE <role name> WITH LOGIN (no ISO statement)
ALTER ROLE r WITH LOGIN;
--    @@@@ reference
--         @ reference
--                @@@@@ definition

-- ----------------------------------------------------------------------------
-- ALTER SEQUENCE statements
-- ----------------------------------------------------------------------------

-- ALTER SEQUENCE <sequence generator name> RESTART
ALTER SEQUENCE s RESTART;
--             @ reference

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLE <table name> DROP CONSTRAINT <constraint name> CASCADE
ALTER TABLE t DROP CONSTRAINT c CASCADE;
--          @ reference
--                            @ reference

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> UNIQUE NULLS NOT DISTINCT
--   ( <unique column list> )
ALTER TABLE t ADD CONSTRAINT c UNIQUE NULLS NOT DISTINCT (a);
--          @ reference
--                           @ definition
--                                                        @ reference

-- ALTER TABLE <table name> ADD <column definition>
ALTER TABLE t ADD c integer DEFAULT 0;
--          @ reference
--                @ definition

-- ALTER TABLE <table name> ALTER <column name> SET NOT NULL
ALTER TABLE t ALTER a SET NOT NULL;
--          @ reference
--                  @ reference

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> FOREIGN KEY
--   ( <referencing column list> ) REFERENCES <referenced table and columns>
ALTER TABLE t ADD CONSTRAINT c FOREIGN KEY (a) REFERENCES u (a);
--          @ reference
--                           @ definition
--                                          @ reference
--                                                        @ reference
--                                                           @ reference

-- ALTER TABLE <table name> DROP <column name> CASCADE
ALTER TABLE t DROP c CASCADE;
--          @ reference
--                 @ reference

-- ALTER TABLE <table name> ADD <check constraint definition>
ALTER TABLE t ADD CHECK (a > 0);
--          @ reference
--                       @ reference

-- ALTER TABLE <table name> ADD PERIOD FOR SYSTEM_TIME ( <column name> , <column name> ) ADD COLUMN <column definition> ADD COLUMN <column definition>
ALTER TABLE t ADD PERIOD FOR SYSTEM_TIME (s, e) ADD COLUMN s DATE ADD COLUMN e DATE;
--          @ reference
--                                        @ reference
--                                           @ reference
--                                                         @ definition
--                                                                           @ definition

-- ALTER TABLE <table name> DROP PERIOD FOR <application time period name> CASCADE
ALTER TABLE t DROP PERIOD FOR p CASCADE;
--          @ reference
--                            @ reference

-- ALTER TABLE <table name> DROP PERIOD FOR <application time period name> (split over lines)
ALTER TABLE t DROP PERIOD FOR
--          @ reference
    p CASCADE;
--  @ reference

-- ALTER TABLE <table name> ALTER COLUMN <column name> <add column scope clause>
--   <add column scope clause> ::= ADD SCOPE <table name>
ALTER TABLE t ALTER COLUMN c ADD SCOPE s.u ;
--          @ reference
--                         @ reference
--                                     @ reference
--                                       @ reference

-- ----------------------------------------------------------------------------
-- ALTER TRANSFORM statements
-- ----------------------------------------------------------------------------

-- ALTER TRANSFORM FOR <schema-resolved user-defined type name> <group name>
--   ( ADD ( <to sql> ) , DROP ( <transform kind> <drop behavior> ) )
ALTER TRANSFORM FOR t1 g (ADD (TO SQL WITH FUNCTION f2), DROP (FROM SQL CASCADE));
--                     @ reference
--                                                  @@ reference

-- ----------------------------------------------------------------------------
-- ALTER TRANSLATION statements
-- ----------------------------------------------------------------------------

-- ALTER TRANSLATION <transliteration name> (no ISO statement)
ALTER TRANSLATION x;
--                @ reference

-- ----------------------------------------------------------------------------
-- ALTER TRIGGER statements
-- ----------------------------------------------------------------------------

-- ALTER TRIGGER <trigger name> (no ISO statement)
ALTER TRIGGER x;
--            @ reference

-- ----------------------------------------------------------------------------
-- ALTER TYPE statements
-- ----------------------------------------------------------------------------

-- ALTER TYPE <schema-resolved user-defined type name> DROP ATTRIBUTE <attribute name> RESTRICT
ALTER TYPE addr DROP ATTRIBUTE city RESTRICT;
--         @@@@ reference
--                             @@@@ reference

-- ALTER TYPE <type name> ADD OVERRIDING METHOD <method name> <SQL parameter declaration list> RETURNS <data type>
ALTER TYPE p ADD OVERRIDING METHOD m2 ( ) RETURNS INT ;
--         @ reference
--                                 @@ definition

-- ALTER TYPE <type name> DROP STATIC METHOD <method name> <data type list> RESTRICT
ALTER TYPE p DROP STATIC METHOD s ( INT ) RESTRICT ;
--         @ reference
--                              @ reference

-- ALTER TYPE <user-defined type name> ADD ATTRIBUTE <attribute name> <data type> <column constraint definition>
ALTER TYPE t ADD ATTRIBUTE a addr DEFAULT 1;
--         @ reference
--                         @ definition

-- ----------------------------------------------------------------------------
-- ALTER VIEW statements
-- ----------------------------------------------------------------------------

-- ALTER VIEW <table name> (no ISO statement)
ALTER VIEW x;
--    @@@@ reference
--         @ reference

-- ----------------------------------------------------------------------------
-- BEGIN statements
-- ----------------------------------------------------------------------------

-- <compound statement> beginning with a loop labelled work (no transaction)
    BEGIN
    work: LOOP
--  @@@@ definition
    LEAVE work;
--        @@@@ reference
    END LOOP work;
--           @@@@ reference
    END;

-- <compound statement> with a loop labelled <label name> spelled like WORK
BEGIN work: LOOP LEAVE work; END LOOP work; END;
--    @@@@ definition
--                     @@@@ reference
--                                    @@@@ reference

-- ----------------------------------------------------------------------------
-- CALL statements
-- ----------------------------------------------------------------------------

-- CALL <routine name> ( ) (unterminated) WITH <query name> AS ( <query expression> ) <query expression>
CALL p()
--   @ reference
WITH x AS (SELECT 1) SELECT * FROM x;
--   @ definition
--                                 @ reference

-- ----------------------------------------------------------------------------
-- CLOSE statements
-- ----------------------------------------------------------------------------

-- CLOSE <cursor name>
CLOSE c;
--    @ reference

-- ----------------------------------------------------------------------------
-- COMMIT statements
-- ----------------------------------------------------------------------------

-- <savepoint statement> ; <rollback statement> ; <release savepoint statement> : only the
-- rollback delimits a block
SAVEPOINT sp ;
--        @@ definition
ROLLBACK TO SAVEPOINT sp ;
--                    @@ reference
RELEASE SAVEPOINT sp ;
--                @@ reference

-- <statement> ::= ... COMMIT [ WORK ] ; (COMMIT ends unterminated statements: it is reserved)
SELECT a FROM t
--     @ reference
--            @ reference
COMMIT;
SELECT * FROM
COMMIT WORK;
UPDATE t SET a = 1 WHERE b = 2
--     @ reference
--           @ reference
--                       @ reference
COMMIT;

-- <merge statement> ::= MERGE INTO <target table> ... (ends ahead of COMMIT and ROLLBACK)
MERGE INTO t USING u ON t.a = u.a WHEN MATCHED THEN DELETE
--         @ reference
--                 @ reference
--                      @ reference
--                        @ reference
--                            @ reference
--                              @ reference
COMMIT;
MERGE INTO t
--         @ reference
ROLLBACK;

-- <label expression> missing (COMMIT is no label name)
SELECT * FROM GRAPH_TABLE (g MATCH (a IS
--            @@@@@@@@@@@ reference
--                         @ reference
COMMIT;

-- ----------------------------------------------------------------------------
-- CONNECT statements
-- ----------------------------------------------------------------------------

-- CONNECT TO <integer> USER <name>
CONNECT TO 1 USER u;
--                @ reference

-- ----------------------------------------------------------------------------
-- COPY DESCRIPTOR statements
-- ----------------------------------------------------------------------------

-- COPY <source descriptor name> VALUE <literal> (NAME) TO <target
-- descriptor name> VALUE <literal>
COPY d VALUE 'x' (NAME) TO d VALUE 'x';
--   @ reference
--                         @ reference

-- ----------------------------------------------------------------------------
-- COPY DESCRRIPTOR statements
-- ----------------------------------------------------------------------------

COPY source TO dest;
--   @@@@@@ reference
--             @@@@ reference

COPY PTF items TO PTF dest;
--       @@@@@ reference
--                    @@@@ reference

COPY ITEMS VALUE (NAME, TYPE) TO ITEMS VALUE (DATA);
--   @@@@@ reference
--                               @@@@@ reference

-- ----------------------------------------------------------------------------
-- CREATE ASSERTION statements
-- ----------------------------------------------------------------------------

-- CREATE ASSERTION <constraint name> CHECK ( <search condition> )
CREATE ASSERTION a CHECK (NOT EXISTS (SELECT * FROM t));
--               @ definition
--                                                  @ reference

-- ----------------------------------------------------------------------------
-- CREATE CAST statements
-- ----------------------------------------------------------------------------

-- CREATE CAST ( <source data type> AS <target data type> ) WITH SPECIFIC FUNCTION <specific name>
--   AS ASSIGNMENT
CREATE CAST (t1 AS t2) WITH SPECIFIC FUNCTION sf AS ASSIGNMENT;
--                                            @@ reference

CREATE CAST (t1 AS t2) WITH CONSTRUCTOR METHOD meth AS ASSIGNMENT;
--                                             @@@@ reference

CREATE CAST (t1 AS t2) WITH INSTANCE METHOD meth AS ASSIGNMENT;
--                                          @@@@ reference

CREATE CAST (t1 AS t2) WITH STATIC METHOD meth FOR me AS ASSIGNMENT;
--                                        @@@@ reference

-- ----------------------------------------------------------------------------
-- CREATE CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- CREATE CHARACTER SET <character set name> AS GET <character set specification>
CREATE CHARACTER SET cs AS GET latin1;
--                   @@ definition
--                             @@@@@@ reference

-- ----------------------------------------------------------------------------
-- CREATE COLLATION statements
-- ----------------------------------------------------------------------------

-- CREATE COLLATION <collation name> FOR <character set name> FROM <existing collation name>
--   PAD SPACE
CREATE COLLATION s.c FOR latin1 FROM c PAD SPACE;
--               @ reference
--                 @ definition
--                       @@@@@@ reference
--                                   @ reference

-- ----------------------------------------------------------------------------
-- CREATE COLUMN statements
-- ----------------------------------------------------------------------------

-- CREATE COLUMN <column name> (no statement: a clause of ALTER TABLE)
CREATE COLUMN x;
--            @ reference

-- ----------------------------------------------------------------------------
-- CREATE CONSTRAINT statements
-- ----------------------------------------------------------------------------

-- CREATE CONSTRAINT <constraint name> (no statement: a clause of ALTER TABLE)
CREATE CONSTRAINT x;
--                @ definition

-- ----------------------------------------------------------------------------
-- CREATE DOMAIN statements
-- ----------------------------------------------------------------------------

-- CREATE DOMAIN <domain name> AS <predefined type> CONSTRAINT <constraint name> <check constraint definition>
CREATE DOMAIN d AS VARCHAR(10) CONSTRAINT c CHECK (VALUE <> '');
--            @ definition
--                                        @ definition

-- CREATE DOMAIN <domain name> AS <user-defined type name> CHECK ( <search condition> )
CREATE DOMAIN d AS s.t CHECK (VALUE > 0);
--            @ definition
--                 @ reference

-- CREATE DOMAIN <domain name> AS <data type> CHECK ( VALUE IN ( <query expression> ) )
CREATE DOMAIN d AS integer CHECK (VALUE IN (SELECT a FROM t)) DEFAULT 1;
--            @ definition
--                                                 @ reference
--                                                        @ reference

-- CREATE DOMAIN <domain name> AS <data type> CHECK ( ( VALUE ... ) <interval qualifier> ... CURRENT_TIMESTAMP ( <precision> ) )
CREATE DOMAIN d AS u CHECK ((VALUE - a) DAY > b AND VALUE < CURRENT_TIMESTAMP(3));
--            @ definition
--                                   @ reference
--                                            @ reference
--                                                          @@@@@@@@@@@@@@@@@ reference

-- CREATE DOMAIN <domain name> AS <data type> CHECK ( VALUE = ANY ( ... ) ... VALUE LIKE ( ... ) ... EXISTS ( ... ) )
CREATE DOMAIN d AS u CHECK (VALUE = ANY (a) OR VALUE LIKE ('a%') OR EXISTS (SELECT 1));
--            @ definition
--                                       @ reference

-- CREATE DOMAIN <domain name> AS <data type> CHECK ( CHAR_LENGTH ( VALUE <char length units clause> ) ... <named argument> ... EXTRACT ( <field> FROM VALUE , ... ) )
CREATE DOMAIN d AS u CHECK (CHAR_LENGTH(VALUE USING CHARACTERS) < f(a => VALUE) AND EXTRACT(YEAR FROM VALUE, 1) > 0);
--            @ definition
--                          @@@@@@@@@@@ reference
--                                                                @ reference
--                                                                                  @@@@@@@ reference

-- ----------------------------------------------------------------------------
-- CREATE FUNCTION statements
-- ----------------------------------------------------------------------------

-- CREATE FUNCTION <schema name> . <qualified identifier> ( <SQL parameter declaration> )
--   RETURNS <returns data type> LANGUAGE SQL RETURN <return value>
CREATE FUNCTION s.f (x INTEGER) RETURNS INTEGER LANGUAGE SQL RETURN x + 1;
--              @ reference
--                @ definition
--                                                                  @ reference

-- CREATE FUNCTION <schema qualified routine name> ( ) RETURNS <returns type> SPECIFIC <specific name> DETERMINISTIC CONTAINS SQL <SQL routine body>
CREATE FUNCTION f () RETURNS INTEGER SPECIFIC f1 DETERMINISTIC CONTAINS SQL RETURN 1;
--              @ definition
--                                            @@ reference

-- CREATE FUNCTION <schema qualified routine name> ( <SQL parameter declaration> )
--   RETURNS <returns data type> BEGIN ATOMIC CASE <case operand>
--   WHEN <when operand list> THEN <SQL statement list> ELSE <SQL statement list> END CASE ; END
CREATE FUNCTION f (x INTEGER) RETURNS INTEGER BEGIN ATOMIC
--              @ definition
    CASE x
--       @ reference
        WHEN 1 THEN
            IF x > 0 THEN RETURN 1; END IF;
--             @ reference
        ELSE
            RETURN 0;
    END CASE;
END;

-- CREATE FUNCTION <routine name> ( ) RETURNS <data type> LANGUAGE JAVA PARAMETER STYLE JAVA EXTERNAL
--   TRANSFORM GROUP <group name>
CREATE FUNCTION f ( ) RETURNS INT LANGUAGE JAVA PARAMETER STYLE JAVA EXTERNAL TRANSFORM GROUP g ;
--              @ definition
--                                                                                            @ reference

-- CREATE FUNCTION <routine name> ( ) RETURNS TABLE ( <column name> <data type> [ , ... ] ) <routine body>
CREATE FUNCTION f ( ) RETURNS TABLE ( a INT , b VARCHAR(10) ) RETURN NULL ;
--              @ definition
--                                    @ definition
--                                            @ definition

-- CREATE FUNCTION <name> ( <reserved word> ... , <parameter name> <data type> <reserved word> ... ) RETURNS TABLE ( <reserved word> ... )
CREATE FUNCTION f(WHERE x int, a int FROM b int) RETURNS TABLE (WHERE c int, d int ON);
--              @ definition
--                                                                    @ definition
--                                                                           @ definition

-- CREATE FUNCTION <name> ( ) RETURNS TABLE ( <column name> <data type> ) <routine body> (comment)
CREATE FUNCTION f () RETURNS TABLE (/* c */ a INT) RETURN TABLE (SELECT a FROM t);
--              @ definition
--                                          @ definition
--                                                                      @ reference
--                                                                             @ reference

-- CREATE FUNCTION <name> ( <table parameter> ) RETURNS ONLY PASS THROUGH FULFILL WITH <routine>
CREATE FUNCTION f (t TABLE) RETURNS ONLY PASS THROUGH FULFILL WITH PROCEDURE p;
--              @ definition
--                                                                           @ reference

-- CREATE FUNCTION ... LANGUAGE M EXTERNAL NAME <external routine name>
CREATE FUNCTION f () RETURNS INT LANGUAGE M EXTERNAL NAME x;
--              @ definition
--                                                        @ reference

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

-- CREATE FULLTEXT INDEX <index name> ON <table name> ( <column name> )  (not ISO)
CREATE FULLTEXT INDEX idx ON tmp (id);
--     @@@@@@@@ reference
--              @@@@@ reference
--                    @@@ reference
--                           @@@ reference
--                                @@ reference

-- CREATE INDEX <index name> ON <table name> ( <column name> )
CREATE INDEX i ON t (a);
--           @ definition
--                @ reference
--                   @ reference

-- ----------------------------------------------------------------------------
-- CREATE METHOD statements
-- ----------------------------------------------------------------------------

-- CREATE INSTANCE METHOD <method name> <SQL parameter declaration list> RETURNS <data type>
--   FOR <schema-resolved user-defined type name> <routine body>
CREATE INSTANCE METHOD m ( x INT ) RETURNS INT FOR s.p RETURN x ;
--                     @ definition
--                                                 @ reference
--                                                            @ reference

-- ----------------------------------------------------------------------------
-- CREATE ORDERING statements
-- ----------------------------------------------------------------------------

-- CREATE ORDERING FOR <user-defined type name> EQUALS ONLY BY STATE <specific name>
CREATE ORDERING FOR t EQUALS ONLY BY STATE sn ;
--                                         @@ reference

-- CREATE ORDERING FOR <user-defined type name> ORDER FULL BY RELATIVE
--   WITH FUNCTION <function name> ( <data type> [ , ... ] )
CREATE ORDERING FOR s.t ORDER FULL BY RELATIVE WITH FUNCTION f ( s.t , s.t ) ;
--                  @ reference
--                                                           @ reference
--                                                               @ reference
--                                                                     @ reference

-- ----------------------------------------------------------------------------
-- CREATE PROCEDURE statements
-- ----------------------------------------------------------------------------

-- IF <search condition> THEN ITERATE <statement label> ;
--   ELSEIF <search condition> THEN LEAVE <statement label> ;
--   ELSE SIGNAL SQLSTATE <character string literal> SET MESSAGE_TEXT = <simple value> ; END IF
        IF i = 5 THEN ITERATE lbl; ELSEIF i > 8 THEN LEAVE lbl; ELSE SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'x'; END IF;
--         @ reference
--                            @@@ reference
--                                        @ reference
--                                                         @@@ reference

-- ELSIF <search condition> THEN (PL/pgSQL, no SQL/PSM keyword; THEN without IF statement keeps its scope)
        ELSIF i > 8 THEN LEAVE lbl;
--      @@@@@ reference
--            @ reference
--                             @@@ reference
    END WHILE lbl;
--            @@@ reference

-- FOR <for loop variable name> AS <cursor specification> DO <SQL statement list> END FOR
    FOR r AS SELECT a FROM t DO INSERT INTO u VALUES (r.a); END FOR;
--                  @ reference
--                         @ reference
--                                          @ reference
--                                                    @ reference
--                                                      @ reference

-- CASE <case operand> WHEN <when operand list> THEN <SQL statement list>
--   ELSE <SQL statement list> END CASE
    CASE i WHEN 0 THEN SET i = 1; ELSE SET i = 2; END CASE;
--       @ reference

-- CREATE PROCEDURE <routine name> ( ) BEGIN SIGNAL SQLSTATE <sqlstate value>
--   SET <condition information item name> = <simple value> [ , ... ] ; END
CREATE PROCEDURE p ()
--               @ definition
BEGIN
  SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'x',
        CLASS_ORIGIN = v;
--                     @ reference
END;

-- CREATE PROCEDURE <schema qualified routine name> ( IN <SQL parameter name> <data type> )
--   BEGIN ATOMIC <SQL statement> ; END
CREATE PROCEDURE p (IN a INTEGER) BEGIN ATOMIC DELETE FROM t WHERE c = a; END;
--               @ definition
--                                                         @ reference
--                                                                 @ reference
--                                                                     @ reference

-- <beginning label> : LOOP <SQL statement list> END LOOP <ending label>
    l1: LOOP LEAVE l1; END LOOP l1;
--  @@ definition
--                 @@ reference
--                              @@ reference

-- <beginning label> : REPEAT <SQL statement list> UNTIL <search condition>
--   END REPEAT <ending label>
    l2: REPEAT SET x = x + 1; UNTIL x > 9 END REPEAT l2;
--  @@ definition
--                     @ reference
--                                  @ reference
--                                                   @@ reference

-- CREATE PROCEDURE <schema qualified routine name> ( ) <call statement>
CREATE PROCEDURE p () CALL q();
--               @ definition
--                         @ reference

-- CREATE PROCEDURE <schema qualified routine name> ( ) <beginning label> : BEGIN <SQL statement list> END <ending label>
CREATE PROCEDURE p () lbl: BEGIN DELETE FROM t; END lbl;
--               @ definition
--                    @@@ definition
--                                           @ reference
--                                                  @@@ reference

-- CREATE PROCEDURE <routine name> ( ... ) <language clause> <external body reference>
--   <external body reference> ::= EXTERNAL [ NAME <external routine name> ] [ <parameter style clause> ]
--   [ TRANSFORM GROUP <group name> FOR TYPE <type name> [ , ... ] ] [ <external security clause> ]
--   <external security clause> ::= EXTERNAL SECURITY { DEFINER | INVOKER | IMPLEMENTATION DEFINED }
CREATE PROCEDURE p ( a INT ) LANGUAGE C EXTERNAL NAME 'lib!p' PARAMETER STYLE GENERAL TRANSFORM GROUP g1 FOR TYPE t1 , g2 FOR TYPE s.t2 EXTERNAL SECURITY IMPLEMENTATION DEFINED ;
--               @ definition
--                                                                                                    @@ reference
--                                                                                                                     @@ reference
--                                                                                                                                 @ reference

-- CREATE PROCEDURE <routine name> ( ) LANGUAGE C EXTERNAL NAME <external routine name>
CREATE PROCEDURE p ( ) LANGUAGE C EXTERNAL NAME p_impl ;
--               @ definition
--                                              @@@@@@ reference

-- CREATE PROCEDURE <procedure name> ( ) BEGIN CASE WHEN <search condition> THEN <expression> ... END CASE ; END (fragments without terminator)
CREATE PROCEDURE p() BEGIN
--               @ definition
  CASE WHEN a THEN foo WHEN b THEN bar ELSE baz END CASE;
--          @ reference
--                 @@@ reference
--                          @ reference
--                                 @@@ reference
--                                          @@@ reference
END;

-- CREATE PROCEDURE <procedure name> ( ) BEGIN WHILE <search condition> DO <statement> ; END WHILE ; END (condition over several lines)
CREATE PROCEDURE p() BEGIN
--               @ definition
  WHILE a
--      @ reference
    AND b
--      @ reference
  DO
    SELECT 1;
  END WHILE;
END;
SELECT 2;

-- CREATE PROCEDURE <procedure name> ( ) BEGIN <beginning label> : FOR <for loop variable name> AS <cursor name> CURSOR FOR <cursor specification> DO FOR <cursor specification> DO <statement> ; END FOR ; END FOR <ending label> ; END
    CREATE PROCEDURE p() BEGIN
--                   @ definition
      f1: FOR r AS c CURSOR FOR SELECT a FROM t DO
--    @@ definition
--                 @ definition
--                                     @ reference
--                                            @ reference
        FOR SELECT b FROM u DO SELECT 1; END FOR;
--                 @ reference
--                        @ reference
      END FOR f1;
--            @@ reference
    END;
    SELECT 2;

-- CREATE FUNCTION <function name> ( ) RETURNS <data type> BEGIN IF <search condition> THEN RETURN <expression> ELSE RETURN <expression> END IF ; RETURN <expression> FETCH <cursor name> INTO <target> ; RETURN <expression> END (missing terminators)
CREATE FUNCTION f() RETURNS INT
--              @ definition
BEGIN
    IF a THEN RETURN 1 ELSE RETURN 2 END IF;
--     @ reference
    RETURN 3
    FETCH c INTO x;
--        @ reference
    RETURN 4
END;

-- CREATE PROCEDURE <routine name> ( ) BEGIN <reserved word> : LOOP ... (no <beginning label>)
CREATE PROCEDURE p () BEGIN select: LOOP; END;
--               @ definition
--                                  @@@@ reference

-- ----------------------------------------------------------------------------
-- CREATE PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- CREATE PROPERTY GRAPH <property graph name>
--   VERTEX TABLES ( <vertex table definition> [ , ... ] )
--   EDGE TABLES ( <edge table definition> [ , ... ] )
CREATE PROPERTY GRAPH g
--                    @ definition

  VERTEX TABLES (person KEY (id) LABEL "P" PROPERTIES (name, age * 2 AS a2),
--               @@@@@@ reference
--                           @@ reference
--                                      @ definition
--                                                     @@@@ reference
--                                                           @@@ reference
--                                                                      @@ reference

    account AS acct DEFAULT LABEL NO PROPERTIES)
--  @@@@@@@ reference
--             @@@@ reference

  EDGE TABLES (ownerof SOURCE KEY (pid) REFERENCES person (id)
--             @@@@@@@ reference
--                                 @@@ reference
--                                                 @@@@@@ reference
--                                                         @@ reference

    DESTINATION acct LABEL owns PROPERTIES ARE ALL COLUMNS EXCEPT (x));
--              @@@@ reference
--                         @@@@ definition
--                                                                 @ reference

-- ----------------------------------------------------------------------------
-- CREATE ROLE statements
-- ----------------------------------------------------------------------------

-- CREATE ROLE <role name>
CREATE ROLE r;
--          @ definition

-- ----------------------------------------------------------------------------
-- CREATE SCHEMA statements
-- ----------------------------------------------------------------------------

-- CREATE SCHEMA <schema name> AUTHORIZATION <role name> DEFAULT CHARACTER SET <character set name> PATH <schema name list>
CREATE SCHEMA s AUTHORIZATION u DEFAULT CHARACTER SET utf8 PATH a, b;
--            @ definition
--                            @ reference
--                                                              @ reference
--                                                                 @ reference

-- CREATE SCHEMA <schema name> PATH <schema name> DEFAULT CHARACTER SET <character set name> <schema element>
CREATE SCHEMA s PATH a DEFAULT CHARACTER SET utf8 CREATE TABLE t (a INT);
--            @ definition
--                   @ reference
--                                                             @ definition
--                                                                @ definition

-- ----------------------------------------------------------------------------
-- CREATE SEQUENCE statements
-- ----------------------------------------------------------------------------

-- CREATE SEQUENCE <sequence generator name>
CREATE SEQUENCE seq;
--              @@@ definition

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE TABLE <table name> ( <column name> <reserved word> , <column name> <data type> ) (a reserved word is no type or column name)
CREATE TABLE t (a JOIN, b int);
--           @ definition
--              @ definition
--                      @ definition

-- <character string type> [ CHARACTER SET <character set specification> ] [ <collate clause> ]
CREATE TABLE t (a varchar(1) CHARACTER SET s.utf8 COLLATE c, b int);
--           @ definition
--              @ definition
--                                         @ reference
--                                                           @ definition
SELECT CAST(a AS character varying(1) CHARACTER SET utf8 COLLATE "c");
--     @@@@ reference
--          @ reference

-- <SQL parameter declaration> ::= <parameter name> <data type> (with CHARACTER SET and COLLATE)
CREATE FUNCTION f (a varchar(1) CHARACTER SET /* x */ utf8 COLLATE c, b int) RETURNS int RETURN 1;
--              @ definition

-- CREATE TABLE <table name> AS <table subquery> WITH NO DATA
CREATE TABLE t2 AS (SELECT * FROM t) WITH NO DATA;
--           @@ definition
--                                @ reference

-- CREATE TABLE <table name> ( <column name> <data type> [ , ... ] )
--   <data type> ::= <array type> | <row type> | <interval type> | <datetime type>
CREATE TABLE p (a integer, b integer ARRAY[10], c ROW (x integer, y integer), d INTERVAL DAY TO SECOND, e TIME WITH TIME ZONE);
--           @ definition
--              @ definition
--                         @ definition
--                                              @ definition
--                                                     @ definition
--                                                                @ definition
--                                                                            @ definition
--                                                                                                      @ definition

-- CREATE TABLE <table name> ( <column definition> ,
--   <system time period start column specification> ,
--   <system time period end column specification> , <system time period specification> )
--   WITH SYSTEM VERSIONING
CREATE TABLE h (a int, s TIMESTAMP GENERATED ALWAYS AS ROW START, e TIMESTAMP GENERATED ALWAYS AS ROW END, PERIOD FOR SYSTEM_TIME (s, e)) WITH SYSTEM VERSIONING;
--           @ definition
--              @ definition
--                     @ definition
--                                                                @ definition
--                                                                                                                                 @ reference
--                                                                                                                                    @ reference

-- CREATE TABLE <table name> ( <column name> <data type> <check constraint definition>
--   <constraint enforcement> , <column name> <data type> <references specification>
--   <constraint check time> [ NOT ] DEFERRABLE )
CREATE TABLE t (a INTEGER CHECK (a > 0) NOT ENFORCED, b INTEGER REFERENCES u (b) INITIALLY DEFERRED DEFERRABLE);
--           @ definition
--              @ definition
--                               @ reference
--                                                    @ definition
--                                                                         @ reference
--                                                                            @ reference

-- CREATE TABLE <table name> ( <column name> <data type> , <column name> <data type>
--   UNIQUE NULLS NOT DISTINCT , UNIQUE NULLS DISTINCT ( <unique column list> ) )
CREATE TABLE t (a VARCHAR, b INT UNIQUE NULLS NOT DISTINCT, UNIQUE NULLS DISTINCT (a, b));
--           @ definition
--              @ definition
--                         @ definition
--                                                                                 @ reference
--                                                                                    @ reference

-- CREATE TABLE <table name> ( <column name> <data type> GENERATED ALWAYS AS IDENTITY
--   , <column name> <data type> GENERATED BY DEFAULT AS IDENTITY
--   , <column name> <data type> GENERATED ALWAYS AS ( <value expression> ) )
CREATE TABLE t (
--           @ definition

    a INTEGER GENERATED ALWAYS AS IDENTITY,
--  @ definition

    b INTEGER GENERATED BY DEFAULT AS IDENTITY,
--  @ definition

    c INTEGER GENERATED ALWAYS AS (a + b)
--  @ definition
--                                 @ reference
--                                     @ reference

);

-- CREATE TABLE <table name> ( <column definition> , PRIMARY KEY ( <column name list> ) ,
--   CONSTRAINT <constraint name> CHECK ( <search condition> ) )
CREATE TABLE t (a INTEGER, b INTEGER, PRIMARY KEY (a, b), CONSTRAINT ck CHECK (a < b));
--           @ definition
--              @ definition
--                         @ definition
--                                                 @ reference
--                                                    @ reference
--                                                                   @@ definition
--                                                                             @ reference
--                                                                                 @ reference

-- CREATE TABLE <table name> ( <column name> <data type> , <column name> <data type> ,
--   PERIOD FOR <application time period name> ( <column name> , <column name> ) )
CREATE TABLE t (s DATE, e DATE, PERIOD FOR p (s, e));
--           @ definition
--              @ definition
--                      @ definition
--                                            @ reference
--                                               @ reference

-- CREATE TABLE <table name> ( <column name> <character string type> , ... )
CREATE TABLE ty (a CHARACTER(10), b CHAR VARYING(10), c CLOB, e NCHAR(5));
--           @@ definition
--               @ definition
--                                @ definition
--                                                    @ definition
--                                                            @ definition

-- CREATE TABLE <table name> ( <column name> <binary string type> , ... )
CREATE TABLE ty (a BINARY(16), b BINARY VARYING(16), c VARBINARY(16), d BINARY LARGE OBJECT, e BLOB);
--           @@ definition
--               @ definition
--                             @ definition
--                                                   @ definition
--                                                                    @ definition
--                                                                                           @ definition

-- CREATE TABLE <table name> ( <column name> <exact numeric type> , ... )
CREATE TABLE ty (a NUMERIC(10, 2), b DECIMAL, c DEC(5), d SMALLINT, e INT, f BIGINT);
--           @@ definition
--               @ definition
--                                 @ definition
--                                            @ definition
--                                                      @ definition
--                                                                  @ definition
--                                                                         @ definition

-- CREATE TABLE <table name> ( <column name> <approximate numeric type> , ... ) ,
--   <decimal floating-point type>
CREATE TABLE ty (a FLOAT(24), b REAL, c DOUBLE PRECISION, d DECFLOAT(16));
--           @@ definition
--               @ definition
--                            @ definition
--                                    @ definition
--                                                        @ definition

-- CREATE TABLE <table name> ( <column name> <boolean type> , <datetime type> , ... )
CREATE TABLE ty (a BOOLEAN, b DATE, c TIME(3), d TIMESTAMP WITHOUT TIME ZONE,
--           @@ definition
--               @ definition
--                          @ definition
--                                  @ definition
--                                             @ definition

                 e TIMESTAMP(6) WITH TIME ZONE);
--               @ definition

-- CREATE TABLE <table name> ( <column name> <interval type> , <multiset type> , <JSON type> )
CREATE TABLE ty (a INTERVAL YEAR TO MONTH, b INTERVAL SECOND, c INTEGER MULTISET, d JSON);
--           @@ definition
--               @ definition
--                                         @ definition
--                                                            @ definition
--                                                                                @ definition

-- CREATE TABLE <table name> ( <column name> <data type> GENERATED BY DEFAULT AS IDENTITY ,
--   <column name> <data type> REFERENCES <table name> ON DELETE NO ACTION ) (split over lines)
CREATE TABLE t (a INT GENERATED BY
--           @ definition
--              @ definition
DEFAULT AS IDENTITY, b INT REFERENCES u ON DELETE NO
--                   @ definition
--                                    @ reference
ACTION);

-- CREATE TABLE <table name> ( <like clause> , <column definition> )
--   <like clause> ::= LIKE <table name> [ { INCLUDING | EXCLUDING } { IDENTITY | DEFAULTS | GENERATION } ... ]
CREATE TABLE t ( LIKE s.u INCLUDING IDENTITY EXCLUDING DEFAULTS INCLUDING GENERATION , a INT ) ;
--           @ definition
--                    @ reference
--                      @ reference
--                                                                                     @ definition

-- CREATE TABLE <table name> <typed table clause>
--   <typed table clause> ::= OF <path-resolved user-defined type name> [ UNDER <supertable name> ]
--   [ ( <typed table element> [ , ... ] ) ]
--   <typed table element> ::= REF IS <self-referencing column name> [ SYSTEM GENERATED | USER GENERATED | DERIVED ]
--   | <column name> WITH OPTIONS [ SCOPE <table name> ] [ <default clause> ] [ <column constraint> ... ]
--   | <table constraint definition>
CREATE TABLE t OF s.person UNDER super ( REF IS oid SYSTEM GENERATED , a WITH OPTIONS SCOPE u DEFAULT 0 NOT NULL , CONSTRAINT c CHECK ( a > 0 ) ) ;
--           @ definition
--                @ reference
--                               @@@@@ reference
--                                              @@@ reference
--                                                                     @ reference
--                                                                                          @ reference
--                                                                                                                            @ definition
--                                                                                                                                      @ reference

-- CREATE TABLE <table name> OF <type name> ( <column name> WITH OPTIONS ( <expression> , <expression> ) , <column options> ) (stray group)
CREATE TABLE t OF u (a WITH OPTIONS (c, d), b WITH OPTIONS DEFAULT 1);
--           @ definition
--                   @ reference
--                                   @ reference
--                                      @ reference
--                                          @ reference

-- CREATE TABLE <table name> ( <column name> <data type> , ... )
--   (non-reserved words of constraints and options as column names)
CREATE TABLE t (key int, enforced int PRIMARY KEY, generated int, initially int);
--           @ definition
--              @@@ definition
--                       @@@@@@@@ definition
--                                                 @@@@@@@@@ definition
--                                                                @@@@@@@@@ definition

-- CREATE TABLE <table name> ( PRIMARY KEY ( <column name> , <application time period name> WITHOUT OVERLAPS ) ,
--   FOREIGN KEY ( <column name> , PERIOD <application time period name> )
--     REFERENCES <table name> ( <column name> , PERIOD <application time period name> ) )
CREATE TABLE t (PRIMARY KEY (a, p WITHOUT OVERLAPS), FOREIGN KEY (a, PERIOD p) REFERENCES u (a, PERIOD p));
--           @ definition
--                           @ reference
--                              @ reference
--                                                                @ reference
--                                                                          @ reference
--                                                                                        @ reference
--                                                                                           @ reference
--                                                                                                     @ reference

-- CREATE TABLE <table name> ( <column definition> <column definition> , ... ) (missing comma)
CREATE TABLE t (a INTEGER NOT NULL b INTEGER ARRAY, c DATE d s.ty NOT NULL);
--           @ definition
--              @ definition
--                                 @ definition
--                                                  @ definition
--                                                         @ definition
--                                                           @ reference

-- CREATE TABLE <table name> ( <column name> <user-defined type name> , ... ) (delimited type names)
CREATE TABLE t (a "T", b s."T" NOT NULL, c "s".t DEFAULT 1);
--           @ definition
--              @ definition
--                     @ definition
--                       @ reference
--                                       @ definition
--                                          @ reference

-- <default option> ::= <static method invocation>
CREATE TABLE t (a INT DEFAULT s.t::m());
--           @ definition
--              @ definition
--                            @ reference
--                                 @ reference

-- CREATE TABLE <table name> ( CONSTRAINT <constraint name> ... ) (reserved words are no constraint names)
CREATE TABLE t (CONSTRAINT abs UNIQUE (a));
--           @ definition
--                                     @ reference

-- CREATE TABLE ... DEFAULT { CURRENT_USER | CURRENT_ROLE | SESSION_USER |
-- SYSTEM_USER }
CREATE TABLE t (a CHAR DEFAULT CURRENT_USER, b CHAR DEFAULT CURRENT_ROLE, c CHAR DEFAULT SESSION_USER, d CHAR DEFAULT SYSTEM_USER);
--           @ definition
--              @ definition
--                                           @ definition
--                                                                        @ definition
--                                                                                                     @ definition

-- CREATE TABLE ... DEFAULT { CURRENT_CATALOG | CURRENT_SCHEMA |
-- CURRENT_PATH }
CREATE TABLE t (a CHAR DEFAULT CURRENT_CATALOG, b CHAR DEFAULT CURRENT_SCHEMA, c CHAR DEFAULT CURRENT_PATH);
--           @ definition
--              @ definition
--                                              @ definition
--                                                                             @ definition

-- CREATE TABLE <table name> ( <column definition> , (unclosed group before ALTER)
CREATE TABLE t (a INT,
--           @ definition
--              @ definition
ALTER TABLE u DROP c;
--          @ reference
--                 @ reference

-- CREATE TABLE <table name> ( <column definition> , (unclosed group before GRANT)
CREATE TABLE t (a INT,
--           @ definition
--              @ definition
GRANT SELECT ON u TO r;
--              @ reference
--                   @ reference

-- ----------------------------------------------------------------------------
-- CREATE TRANSFORM statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSFORMS FOR <schema-resolved user-defined type name> <group name> ( <to sql> )
CREATE TRANSFORMS FOR t1 g (TO SQL WITH FUNCTION f2) ;
--                       @ reference
--                                               @@ reference

-- ----------------------------------------------------------------------------
-- CREATE TRANSLATION statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSLATION <transliteration name> FOR <source character set specification>
--   TO <target character set specification> FROM <existing transliteration name>
CREATE TRANSLATION t FOR a TO b FROM f;
--                 @ definition
--                       @ reference
--                            @ reference
--                                   @ reference

-- CREATE TRANSLATION <transliteration name> FOR <source character set specification>
--   TO <target character set specification> FROM SPECIFIC FUNCTION <specific name>
CREATE TRANSLATION t FOR a TO b FROM SPECIFIC FUNCTION f;
--                 @ definition
--                       @ reference
--                            @ reference
--                                                     @ reference

-- CREATE TRANSLATION <transliteration name> FOR <source character set specification>
--   TO <target character set specification>
--   FROM STATIC METHOD <member name> FOR <user-defined type name>
CREATE TRANSLATION t FOR a TO b FROM STATIC METHOD m FOR u;
--                 @ definition
--                       @ reference
--                            @ reference
--                                                 @ reference
--                                                       @ reference

-- ----------------------------------------------------------------------------
-- CREATE TRIGGER statements
-- ----------------------------------------------------------------------------

-- CREATE TRIGGER <trigger name> AFTER INSERT ON <table name> <triggered SQL statement>
CREATE TRIGGER tr AFTER INSERT ON t DELETE FROM u;
--             @@ definition
--                                @ reference
--                                              @ reference

-- CREATE TRIGGER <schema name> . <trigger name> AFTER UPDATE OF <trigger column list>
--   ON <table name> REFERENCING OLD ROW AS <name> NEW ROW AS <name> FOR EACH ROW
--   WHEN ( <search condition> ) <triggered SQL statement>
CREATE TRIGGER s.tr AFTER UPDATE OF a, b ON s.t REFERENCING OLD ROW AS o NEW ROW AS n FOR EACH ROW WHEN (o.a <> n.a) INSERT INTO aud VALUES (n.a);
--             @ reference
--               @@ definition
--                                  @ reference
--                                     @ reference
--                                          @ reference
--                                            @ reference
--                                                                                                       @ reference
--                                                                                                         @ reference
--                                                                                                              @ reference
--                                                                                                                @ reference
--                                                                                                                               @@@ reference
--                                                                                                                                           @ reference
--                                                                                                                                             @ reference

-- CREATE TRIGGER <trigger name> ... WHEN ( <search condition> <statement> (the group ends before a reserved word)
CREATE TRIGGER t AFTER UPDATE ON u FOR EACH ROW WHEN (a UPDATE b SET c = 1;
--             @ definition
--                               @ reference
--                                                    @ reference
--                                                             @ reference
--                                                                   @ reference

-- ----------------------------------------------------------------------------
-- CREATE TYPE statements
-- ----------------------------------------------------------------------------

-- CREATE TYPE <schema-resolved user-defined type name> AS ( <attribute definition> , ... )
CREATE TYPE addr AS (street VARCHAR(20), zip INTEGER);
--          @@@@ definition
--                   @@@@@@ reference
--                                       @@@ reference

-- CREATE TYPE <type name> AS <predefined type> FINAL CAST ( SOURCE AS DISTINCT ) WITH <cast to distinct identifier>
--   CAST ( DISTINCT AS SOURCE ) WITH <cast to source identifier>
CREATE TYPE money AS DECIMAL(9,2) FINAL CAST ( SOURCE AS DISTINCT ) WITH to_money CAST ( DISTINCT AS SOURCE ) WITH from_money ;
--          @@@@@ definition
--                                                                       @@@@@@@@ reference
--                                                                                                                 @@@@@@@@@@ reference

-- CREATE TYPE <type name> AS <member list> NOT FINAL REF FROM ( <attribute name> [ , ... ] )
CREATE TYPE p AS ( a INT ) NOT FINAL REF FROM ( a ) ;
--          @ definition
--                 @ reference
--                                              @ reference

-- CREATE TYPE <type name> AS <member list> NOT FINAL
--   [ INSTANCE | STATIC | OVERRIDING ] METHOD <method name> <SQL parameter declaration list>
--   RETURNS <data type> [ SELF AS RESULT ] [ <method characteristics> ] [ SPECIFIC <specific method name> ] [ , ... ]
CREATE TYPE p AS ( a INT ) NOT FINAL INSTANCE METHOD m ( x INT ) RETURNS INT SELF AS RESULT LANGUAGE SQL DETERMINISTIC , STATIC METHOD s ( ) RETURNS p SPECIFIC s1 , OVERRIDING METHOD m2 ( ) RETURNS INT ;
--          @ definition
--                 @ reference
--                                                   @ definition
--                                                                                                                                     @ definition
--                                                                                                                                                              @@ reference
--                                                                                                                                                                                     @@ definition

-- CREATE TYPE ... REF USING <type> | REF ( <attributes> )
CREATE TYPE t AS (a INT) REF USING INT REF (b);
--          @ definition
--                @ reference
--                                          @ reference

-- ----------------------------------------------------------------------------
-- CREATE VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE VIEW <table name> AS <with clause> <query expression>
CREATE VIEW w AS WITH c AS (SELECT 1 AS x) SELECT x FROM c;
--          @ definition
--                    @ definition
--                                      @ reference
--                                                @ reference
--                                                       @ reference

-- CREATE RECURSIVE VIEW <table name> ( <view column list> ) AS <query expression>
CREATE RECURSIVE VIEW v (a) AS SELECT a FROM t;
--                    @ definition
--                       @ reference
--                                    @ reference
--                                           @ reference

-- CREATE VIEW <table name> <referenceable view specification> AS <query expression>
--   <referenceable view specification> ::= OF <path-resolved user-defined type name> [ UNDER <table name> ]
--   [ ( <view element> [ , ... ] ) ]
--   <view element> ::= REF IS <self-referencing column name> [ <reference generation> ]
--   | <column name> WITH OPTIONS <scope clause>
CREATE VIEW v OF person UNDER w ( REF IS oid USER GENERATED , a WITH OPTIONS SCOPE u ) AS SELECT 1 ;
--          @ definition
--                            @ reference
--                                       @@@ reference
--                                                            @ reference
--                                                                                 @ reference

-- CREATE VIEW <table name> AS ( <query expression> ) UNION ( <query expression> )
--   ORDER BY <column name> WITH CHECK OPTION
CREATE VIEW v AS (SELECT a FROM t) UNION (SELECT b FROM u) ORDER BY a WITH CHECK OPTION;
--          @ definition
--                       @ reference
--                              @ reference
--                                               @ reference
--                                                      @ reference
--                                                                  @ reference

-- CREATE VIEW <table name> AS TABLE <table name> WITH CHECK OPTION
CREATE VIEW v AS TABLE t WITH CHECK OPTION;
--          @ definition
--                     @ reference

-- ----------------------------------------------------------------------------
-- DEALLOCATE statements
-- ----------------------------------------------------------------------------

-- DEALLOCATE PREPARE <SQL statement name>
DEALLOCATE PREPARE s ;
--                 @ reference

-- ----------------------------------------------------------------------------
-- DECLARE statements
-- ----------------------------------------------------------------------------

-- DECLARE <cursor name> CURSOR FOR <with clause> <query expression>
DECLARE cur CURSOR FOR WITH c AS (SELECT 1) SELECT * FROM c;
--      @@@ definition
--                          @ definition
--                                                        @ reference

-- DECLARE <cursor name> CURSOR FOR <query expression> FOR UPDATE OF <column name list>
DECLARE c CURSOR FOR SELECT a FROM t FOR UPDATE OF a;
--      @ definition
--                          @ reference
--                                 @ reference
--                                                 @ reference

-- DECLARE LOCAL TEMPORARY TABLE <table name> <table element list>
--   ON COMMIT PRESERVE ROWS
DECLARE LOCAL TEMPORARY TABLE tmp ( a INTEGER ) ON COMMIT PRESERVE ROWS ;
--                            @@@ definition
--                                  @ definition

-- <declare cursor> ::= DECLARE <cursor name> CURSOR FOR <explicit table> <order by clause>
--   <updatability clause>
DECLARE c CURSOR FOR TABLE t ORDER BY a FOR UPDATE;
--      @ definition
--                         @ reference
--                                    @ reference

-- ----------------------------------------------------------------------------
-- DELETE statements
-- ----------------------------------------------------------------------------

-- WITH <query name> AS <table subquery> <delete statement: searched>
WITH c AS (SELECT 1 AS a) DELETE FROM t WHERE a IN (SELECT a FROM c);
--   @ definition
--                     @ reference
--                                    @ reference
--                                            @ reference
--                                                         @ reference
--                                                                @ reference

-- WITH <query name> AS <table subquery> <delete statement: searched>  (line breaks)
WITH
    c AS (SELECT 1)
--  @ definition
DELETE FROM t;
--          @ reference

-- DELETE FROM ONLY ( <table name> )
DELETE FROM ONLY (t);
--                @ reference

-- DELETE FROM <target table> FOR PORTION OF <application time period name>
--   FROM <cast specification> TO <datetime value function>
DELETE FROM t FOR PORTION OF p FROM CAST(d AS DATE) TO LOCALTIMESTAMP;
--          @ reference
--                           @ reference
--                                  @@@@ reference
--                                       @ reference
--                                                     @@@@@@@@@@@@@@ reference

-- ----------------------------------------------------------------------------
-- DESCRIBE statements
-- ----------------------------------------------------------------------------

-- DESCRIBE <SQL statement name> USING DESCRIPTOR <descriptor name>
DESCRIBE s USING DESCRIPTOR d ;
--       @ reference
--                          @ reference

-- DESCRIBE INPUT <SQL statement name> USING SQL DESCRIPTOR <descriptor name> WITH NESTING
DESCRIBE INPUT s USING SQL DESCRIPTOR d WITH NESTING ;
--             @ reference
--                                    @ reference

-- DESCRIBE OUTPUT CURSOR <cursor name> STRUCTURE USING DESCRIPTOR <descriptor name> WITHOUT NESTING
DESCRIBE OUTPUT CURSOR c STRUCTURE USING DESCRIPTOR d WITHOUT NESTING ;
--                     @ reference
--                                                  @ reference

-- ----------------------------------------------------------------------------
-- DISCONNECT statements
-- ----------------------------------------------------------------------------

-- DISCONNECT <connection name>
DISCONNECT c1 ;
--         @@ reference

-- ----------------------------------------------------------------------------
-- DROP ASSERTION statements
-- ----------------------------------------------------------------------------

-- DROP ASSERTION <constraint name> RESTRICT
DROP ASSERTION a RESTRICT;
--             @ reference

-- ----------------------------------------------------------------------------
-- DROP CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- DROP CHARACTER SET <character set name>
DROP CHARACTER SET cs;
--                 @@ reference

-- ----------------------------------------------------------------------------
-- DROP COLLATION statements
-- ----------------------------------------------------------------------------

-- DROP COLLATION <collation name> RESTRICT
DROP COLLATION c RESTRICT;
--             @ reference

-- ----------------------------------------------------------------------------
-- DROP CONSTRAINT statements
-- ----------------------------------------------------------------------------

-- DROP CONSTRAINT IF EXISTS <constraint name> CASCADE (no statement: a clause of ALTER TABLE)
DROP CONSTRAINT IF EXISTS x CASCADE;
--                        @ reference

-- ----------------------------------------------------------------------------
-- DROP DOMAIN statements
-- ----------------------------------------------------------------------------

-- DROP DOMAIN <domain name> CASCADE
DROP DOMAIN d CASCADE;
--          @ reference

-- ----------------------------------------------------------------------------
-- DROP FUNCTION statements
-- ----------------------------------------------------------------------------

-- DROP PROCEDURE <member name> RESTRICT
DROP PROCEDURE p RESTRICT;
--             @ reference

-- DROP FUNCTION <member name> - <column name> (an operator ends the member name)
DROP FUNCTION f - a;
--            @ reference
--                @ reference

-- ----------------------------------------------------------------------------
-- DROP METHOD statements
-- ----------------------------------------------------------------------------

-- DROP SPECIFIC METHOD <specific name> RESTRICT
DROP SPECIFIC METHOD sm RESTRICT ;
--                   @@ reference

-- ----------------------------------------------------------------------------
-- DROP PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- DROP PROPERTY GRAPH <property graph name> CASCADE
DROP PROPERTY GRAPH g CASCADE;
--                  @ reference

-- ----------------------------------------------------------------------------
-- DROP ROLE statements
-- ----------------------------------------------------------------------------

-- DROP ROLE <role name>
DROP ROLE r;
--        @ reference

-- ----------------------------------------------------------------------------
-- DROP ROUTINE statements
-- ----------------------------------------------------------------------------

-- DROP ROUTINE <schema qualified routine name> RESTRICT
DROP ROUTINE r RESTRICT;
--           @ reference

-- ----------------------------------------------------------------------------
-- DROP SCHEMA statements
-- ----------------------------------------------------------------------------

-- DROP SCHEMA <schema name> CASCADE
DROP SCHEMA s CASCADE;
--          @ reference

-- ----------------------------------------------------------------------------
-- DROP SEQUENCE statements
-- ----------------------------------------------------------------------------

-- DROP SEQUENCE <sequence generator name> RESTRICT
DROP SEQUENCE seq RESTRICT;
--            @@@ reference

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

-- DROP TABLE <table name> CASCADE
DROP TABLE t CASCADE;
--         @ reference

-- ----------------------------------------------------------------------------
-- DROP TRANSFORM statements
-- ----------------------------------------------------------------------------

-- DROP TRANSFORMS <group name> FOR <type name> RESTRICT
DROP TRANSFORMS g FOR t1 RESTRICT;
--              @ reference

-- ----------------------------------------------------------------------------
-- DROP TRANSLATION statements
-- ----------------------------------------------------------------------------

-- DROP TRANSLATION <transliteration name>
DROP TRANSLATION t;
--               @ reference

-- ----------------------------------------------------------------------------
-- DROP TRIGGER statements
-- ----------------------------------------------------------------------------

-- DROP TRIGGER <trigger name>
DROP TRIGGER tr;
--           @@ reference

-- ----------------------------------------------------------------------------
-- DROP TYPE statements
-- ----------------------------------------------------------------------------

-- DROP TYPE <schema-resolved user-defined type name> CASCADE
DROP TYPE ty CASCADE;
--        @@ reference

-- ----------------------------------------------------------------------------
-- DROP VIEW statements
-- ----------------------------------------------------------------------------

-- DROP VIEW <table name> CASCADE
DROP VIEW v CASCADE;
--        @ reference

-- ----------------------------------------------------------------------------
-- EXECUTE statements
-- ----------------------------------------------------------------------------

-- EXECUTE <SQL statement name> INTO <target specification> , <reserved word> (a reserved word stays a keyword)
EXECUTE s INTO a, JOIN;
--      @ reference
--             @ reference

-- EXECUTE <statement name> USING USER , VALUE , <other name>
EXECUTE s USING USER, VALUE, c;
--      @ reference
--                           @ reference

-- EXECUTE <other name> USING CURRENT_TRANSFORM_GROUP_FOR_TYPE <user-defined type name> , <other name>
EXECUTE s USING CURRENT_TRANSFORM_GROUP_FOR_TYPE a.b, c;
--      @ reference
--                                               @ reference
--                                                    @ reference

-- EXECUTE <SQL statement name> INTO DESCRIPTOR <descriptor name>
--   USING <identifier> INDICATOR <identifier>  (non-reserved words as names)
EXECUTE STMT INTO DESCRIPTOR what USING own INDICATOR own;
--      @@@@ reference
--                           @@@@ reference
--                                      @@@ reference
--                                                    @@@ reference

-- EXECUTE <SQL statement name> USING <datetime value function> [ , ... ]
EXECUTE s USING CURRENT_TIMESTAMP(3), CURRENT_TIME;
--      @ reference
--              @@@@@@@@@@@@@@@@@ reference
--                                    @@@@@@@@@@@@ reference

-- ----------------------------------------------------------------------------
-- FETCH statements
-- ----------------------------------------------------------------------------

-- FETCH <cursor name> INTO <fetch target list>
FETCH c INTO v;
--    @ reference

-- FETCH FROM <cursor name> INTO <fetch target list>
FETCH FROM c INTO v;
--         @ reference

-- ----------------------------------------------------------------------------
-- FOR statements
-- ----------------------------------------------------------------------------

-- FOR <loop variable> AS <cursor name> CURSOR FOR <query> DO END FOR; (a reserved word is no name)
FOR r AS both CURSOR FOR SELECT a FROM t DO END FOR;
--                              @ reference
--                                     @ reference

-- ----------------------------------------------------------------------------
-- GET statements
-- ----------------------------------------------------------------------------

-- GET DESCRIPTOR <descriptor name> <simple target specification> = <header item name>
GET DESCRIPTOR d :n = COUNT ;
--             @ reference

-- GET followed by something else stays one statement
GET x y;
--  @ reference
--    @ reference

-- ----------------------------------------------------------------------------
-- GRANT statements
-- ----------------------------------------------------------------------------

-- GRANT SELECT ( <privilege method list> ) , UPDATE ( <privilege column list> ) ON <table name> TO <grantee>
GRANT SELECT (INSTANCE METHOD m (INT) FOR t, SPECIFIC FUNCTION f), UPDATE (a) ON t TO u;
--                            @ reference
--                                                             @ reference
--                                                                         @ reference
--                                                                               @ reference
--                                                                                    @ reference

-- GRANT SELECT ( <privilege column list> ) , DELETE ON <table name> TO <grantee>
GRANT SELECT (a, b), DELETE ON t TO u;
--            @ reference
--               @ reference
--                             @ reference
--                                  @ reference

-- GRANT INSERT ( <privilege column list> ) , DELETE ON TABLE <table name> TO <grantee>
GRANT INSERT (a, b), DELETE ON TABLE t TO u;
--            @ reference
--               @ reference
--                                   @ reference
--                                        @ reference

-- GRANT USAGE ON DOMAIN <domain name> TO <grantee>
GRANT USAGE ON DOMAIN d TO u;
--                    @ reference
--                         @ reference

-- GRANT UNDER ON TYPE <type name> TO <grantee>
GRANT UNDER ON TYPE t TO u;
--                  @ reference
--                       @ reference

-- GRANT <privileges> ON PROPERTY GRAPH <property graph name> TO <grantee>
GRANT SELECT ON PROPERTY GRAPH g TO u ;
--                             @ reference
--                                  @ reference

-- <role name> ::= <identifier>  (an invalid qualifier does not end the clause)
GRANT r.a TO b;
--    @ reference
--      @ reference
--           @ reference

-- GRANT <privileges> ON ROUTINE <routine name> TO <grantee>
GRANT EXECUTE ON ROUTINE r TO u;
--                       @ reference
--                            @ reference

-- GRANT <privileges> ON SEQUENCE <sequence name> TO <grantee>
GRANT USAGE ON SEQUENCE s TO u;
--                      @ reference
--                           @ reference

-- GRANT USAGE ON CHARACTER SET <name> TO <grantee>
GRANT USAGE ON CHARACTER SET c TO u;
--                           @ reference
--                                @ reference

-- GRANT USAGE ON COLLATION <name> TO <grantee>
GRANT USAGE ON COLLATION c TO u;
--                       @ reference
--                            @ reference

-- GRANT USAGE ON TRANSLATION <name> TO <grantee>
GRANT USAGE ON TRANSLATION c TO u;
--                         @ reference
--                              @ reference

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

-- INSERT INTO <insertion target> <query expression> WHERE <in predicate>
INSERT INTO t SELECT * FROM u WHERE a IN (SELECT a FROM v);
--          @ reference
--                          @ reference
--                                  @ reference
--                                               @ reference
--                                                      @ reference

-- INSERT <comment> INTO <table name> VALUES ( <value> )
insert /*+ SET_VAR(foreign_key_checks=OFF) */ into t2 values(2);
--                                                 @@ reference

-- INSERT INTO <table name> WITH <query name> AS ( <query expression> ) <query expression>
INSERT INTO t WITH x AS (SELECT 1) SELECT * FROM x;
--          @ reference
--                 @ definition
--                                               @ reference

-- INSERT INTO <table name> TABLE <table name>
INSERT INTO u TABLE t;
--          @ reference
--                  @ reference

-- INSERT INTO <table name> VALUES ( <column reference named explain> )
INSERT INTO t VALUES (explain);
--          @ reference
--                    @@@@@@@ reference

-- ----------------------------------------------------------------------------
-- MERGE statements
-- ----------------------------------------------------------------------------

-- WITH <query name> AS <table subquery> <merge statement>
WITH c AS (SELECT 1 AS a) MERGE INTO t USING c ON t.a = c.a WHEN MATCHED THEN DELETE;
--   @ definition
--                     @ reference
--                                   @ reference
--                                           @ reference
--                                                @ reference
--                                                  @ reference
--                                                      @ reference
--                                                        @ reference

-- MERGE INTO <target table> AS <merge correlation name> USING <table reference>
--   ON <search condition>
--   WHEN MATCHED AND <search condition> THEN UPDATE SET <set clause list>
--   WHEN NOT MATCHED THEN INSERT ( <insert column list> ) VALUES <merge insert value list>
MERGE INTO t AS tgt USING s ON tgt.id = s.id WHEN MATCHED AND s.x > 0 THEN UPDATE SET a = s.a WHEN NOT MATCHED THEN INSERT (id, a) VALUES (s.id, s.a);
--         @ reference
--              @@@ reference
--                        @ reference
--                             @@@ reference
--                                 @@ reference
--                                      @ reference
--                                        @@ reference
--                                                            @ reference
--                                                              @ reference
--                                                                                    @ reference
--                                                                                        @ reference
--                                                                                          @ reference
--                                                                                                                          @@ reference
--                                                                                                                              @ reference
--                                                                                                                                         @ reference
--                                                                                                                                           @@ reference
--                                                                                                                                               @ reference
--                                                                                                                                                 @ reference

-- MERGE INTO <target table> USING <table reference> ON <search condition>
--   WHEN MATCHED THEN DELETE (without terminator, ends before the next statement)
MERGE INTO t USING s ON t.id = s.id WHEN MATCHED THEN DELETE
--         @ reference
--                 @ reference
--                      @ reference
--                        @@ reference
--                             @ reference
--                               @@ reference
CREATE TABLE x (a INT);
--           @ definition
--              @ definition

-- MERGE INTO ONLY ( <table name> ) AS <table alias> USING ...
MERGE INTO ONLY (t) AS x USING u ON a = b WHEN MATCHED THEN DELETE;
--               @ reference
--                     @ reference
--                             @ reference
--                                  @ reference
--                                      @ reference

-- ----------------------------------------------------------------------------
-- OPEN statements
-- ----------------------------------------------------------------------------

-- OPEN <cursor name>
OPEN c ;
--   @ reference

-- ----------------------------------------------------------------------------
-- PIPE statements
-- ----------------------------------------------------------------------------

-- PIPE ROW <PTF descriptor name>
PIPE ROW d ;
--       @ reference

-- ----------------------------------------------------------------------------
-- PREPARE statements
-- ----------------------------------------------------------------------------

-- PREPARE <SQL statement name> FROM <SQL statement variable>
PREPARE s FROM 'SELECT 1' ;
--      @ definition

-- ----------------------------------------------------------------------------
-- RELEASE statements
-- ----------------------------------------------------------------------------

-- RELEASE SAVEPOINT <savepoint specifier>
RELEASE SAVEPOINT sp ;
--                @@ reference

-- ----------------------------------------------------------------------------
-- REVOKE statements
-- ----------------------------------------------------------------------------

-- REVOKE <role revoked> FROM <grantee> CASCADE
REVOKE r FROM u CASCADE;
--     @ reference
--            @ reference

-- REVOKE ADMIN OPTION FOR <role revoked> FROM <grantee> RESTRICT
REVOKE ADMIN OPTION FOR r FROM u RESTRICT;
--                      @ reference
--                             @ reference

-- REVOKE <privileges> ON <object name> FROM <grantee> (unterminated), SELECT follows
REVOKE SELECT ON t FROM u
--               @ reference
--                      @ reference
SELECT c FROM t2;
--     @ reference
--            @@ reference

-- ----------------------------------------------------------------------------
-- ROLLBACK statements
-- ----------------------------------------------------------------------------

-- ROLLBACK TO SAVEPOINT <savepoint specifier>
ROLLBACK TO SAVEPOINT sp ;
--                    @@ reference

-- <statement> ::= ... ROLLBACK [ WORK ] ; (ROLLBACK ends unterminated statements)
SELECT a FROM t WHERE
--     @ reference
--            @ reference
ROLLBACK;
INSERT INTO t VALUES (1)
--          @ reference
ROLLBACK WORK;
DELETE FROM t
--          @ reference
ROLLBACK;

-- ----------------------------------------------------------------------------
-- SAVEPOINT statements
-- ----------------------------------------------------------------------------

-- SAVEPOINT <savepoint specifier>
SAVEPOINT sp ;
--        @@ definition

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

-- SELECT <integer> * <integer> , <string> * <column name> , ( <column name> ) * <integer> , NULL * <integer> , CASE ... END * <integer> ,
--   COUNT ( <comment> * ) * <integer> , <comment> * FROM <table name> WHERE <column name> = <integer> * <column name> ;
SELECT 2 * 3, 'a' * b, (c) * 2, NULL * 1, CASE WHEN d THEN 1 END * 2, COUNT(/* c */ *) * 2, /* c */ * FROM t WHERE a = 2 * b;
--                  @ reference
--                      @ reference
--                                                  @ reference
--                                                                    @@@@@ reference
--                                                                                                         @ reference
--                                                                                                                 @ reference
--                                                                                                                         @ reference

-- UPDATE <table name> SET <column name> = <integer> * <function call> , <column name> = ( <column name> ) * <integer> ;
UPDATE t SET a = 2 * f(3 * b, 4 * c), d = (e) * 5;
--     @ reference
--           @ reference
--                   @ reference
--                         @ reference
--                                @ reference
--                                    @ reference
--                                         @ reference

-- SELECT <window function> , <window function> FROM <table name> WINDOW <window definition>
--   <window function> ::= <window function type> OVER <window name or specification>
SELECT SUM(x) OVER (PARTITION BY a ORDER BY b DESC NULLS LAST
--     @@@ reference
--         @ reference
--                               @ reference
--                                          @ reference
                    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
                    EXCLUDE TIES) AS s,
--                                   @ reference
       COUNT(*) OVER w
--     @@@@@ reference
--                   @ reference
FROM t
--   @ reference
WINDOW w AS (ORDER BY a);
--                    @ reference

-- <datetime value function> ::= LOCALTIMESTAMP | CURRENT_DATE
SELECT LOCALTIMESTAMP, CURRENT_DATE;
--     @@@@@@@@@@@@@@ reference
--                     @@@@@@@@@@@@ reference

-- CREATE TABLE <table name> ( <column definition> )
CREATE TABLE x (a int);
--           @ definition
--              @ definition

-- <data change delta table> ::= FINAL TABLE ( <merge statement> ) <correlation name>
SELECT * FROM FINAL TABLE (MERGE INTO t USING s ON t.a = s.a WHEN MATCHED THEN DELETE) m, v;
--                                    @ reference
--                                            @ reference
--                                                 @ reference
--                                                   @ reference
--                                                       @ reference
--                                                         @ reference
--                                                                                     @ reference
--                                                                                        @ reference

-- SELECT <select list> FROM <table name> GROUP BY <grouping sets specification> ,
--   <rollup list> , <cube list>
SELECT a, b, SUM(c) FROM t GROUP BY GROUPING SETS ((a), (b), ()), ROLLUP (a, b), CUBE (a);
--     @ reference
--        @ reference
--           @@@ reference
--               @ reference
--                       @ reference
--                                                  @ reference
--                                                       @ reference
--                                                                        @ reference
--                                                                           @ reference
--                                                                                     @ reference

-- <extract expression> , <character position expression> , <character substring function> ,
--   <trim function> , <character overlay function>
SELECT EXTRACT(YEAR FROM d), POSITION('a' IN s), SUBSTRING(s FROM 2 FOR 3), TRIM(LEADING ' ' FROM s), OVERLAY(s PLACING 'x' FROM 1 FOR 2);
--     @@@@@@@ reference
--                       @ reference
--                           @@@@@@@@ reference
--                                           @ reference
--                                               @@@@@@@@@ reference
--                                                         @ reference
--                                                                          @@@@ reference
--                                                                                                @ reference
--                                                                                                    @@@@@@@ reference
--                                                                                                            @ reference

-- <character position expression> ::= POSITION ( <character value expression 1> IN
--   <character value expression 2> ) , <in predicate>
SELECT POSITION(a IN b), x FROM t WHERE x IN (1, 2);
--     @@@@@@@@ reference
--              @ reference
--                   @ reference
--                       @ reference
--                              @ reference
--                                      @ reference

-- <array value constructor by enumeration> , <row value constructor> ,
--   <multiset value constructor by enumeration> , <cardinality expression> ,
--   <array element reference>
SELECT ARRAY[1, 2], ROW(1, 'a'), MULTISET[1, 2], CARDINALITY(arr), arr[1] FROM t;
--                  @@@ reference
--                                               @@@@@@@@@@@ reference
--                                                           @@@ reference
--                                                                 @@@ reference
--                                                                             @ reference

-- <general value specification> ::= CURRENT_USER | SESSION_USER | CURRENT_ROLE | CURRENT_SCHEMA ...
SELECT CURRENT_USER, SESSION_USER, CURRENT_ROLE, CURRENT_SCHEMA, CURRENT_DATE, LOCALTIMESTAMP;
--                                                               @@@@@@@@@@@@ reference
--                                                                             @@@@@@@@@@@@@@ reference

-- <case abbreviation> ::= NULLIF ( <value expression> , <value expression> ) | COALESCE ( ... ) ,
--   <character string literal> ::= <introducer> <character set specification> <quote> ... <quote>
SELECT NULLIF(a, b), COALESCE(a, b), _utf8'x' FROM t;
--     @@@@@@ reference
--            @ reference
--               @ reference
--                   @@@@@@@@ reference
--                            @ reference
--                               @ reference
--                                                 @ reference

-- FOR SYSTEM_TIME AS OF TIMESTAMP <comment> <function call> <correlation name>
SELECT * FROM h FOR SYSTEM_TIME AS OF TIMESTAMP /* c */ now() u;
--            @ reference
--                                                      @@@ reference
--                                                            @ reference

-- <JSON object constructor> , <JSON array constructor> , <JSON value function> , <JSON query> ,
--   <JSON predicate> , <JSON exists predicate>
SELECT JSON_OBJECT(KEY 'a' VALUE 1, 'b' : 2 ABSENT ON NULL RETURNING VARCHAR(100) FORMAT JSON), JSON_ARRAY(1, 2 NULL ON NULL), JSON_VALUE(doc, '$.a' RETURNING INTEGER DEFAULT 0 ON EMPTY ERROR ON ERROR), JSON_QUERY(doc, 'lax $.b' WITH CONDITIONAL ARRAY WRAPPER KEEP QUOTES), doc IS JSON OBJECT, JSON_EXISTS(doc, '$.c' PASSING 1 AS x) FROM t;
--     @@@@@@@@@@@ reference
--                                                                                              @@@@@@@@@@ reference
--                                                                                                                             @@@@@@@@@@ reference
--                                                                                                                                        @@@ reference
--                                                                                                                                                                                                         @@@@@@@@@@ reference
--                                                                                                                                                                                                                    @@@ reference
--                                                                                                                                                                                                                                                                                @@@ reference
--                                                                                                                                                                                                                                                                                                    @@@@@@@@@@@ reference
--                                                                                                                                                                                                                                                                                                                @@@ reference
--                                                                                                                                                                                                                                                                                                                                        @ reference
--                                                                                                                                                                                                                                                                                                                                                @ reference

-- SELECT * FROM JSON_TABLE ( <JSON API common syntax> <JSON table columns clause> )
--   AS <correlation name>
SELECT * FROM JSON_TABLE(doc, '$.items[*]' COLUMNS (id FOR ORDINALITY, name VARCHAR(10) PATH '$.name', NESTED PATH '$.tags[*]' COLUMNS (tag VARCHAR(10) PATH '$'))) AS jt;
--            @@@@@@@@@@ reference
--                       @@@ reference
--                                                  @@ definition
--                                                                     @@@@ definition
--                                                                                                                                      @@@ definition
--                                                                                                                                                                     @@ reference

-- SELECT * FROM <table name> <row pattern recognition clause> AS <correlation name>
SELECT * FROM ticker MATCH_RECOGNIZE (PARTITION BY symbol ORDER BY tstamp MEASURES FIRST(a.tstamp) AS start_t, LAST(c.tstamp) AS end_t ONE ROW PER MATCH AFTER MATCH SKIP PAST LAST ROW PATTERN (a b+ c*) SUBSET bc = (b, c) DEFINE b AS b.price < PREV(b.price), c AS c.price > PREV(c.price)) AS mr;
--            @@@@@@ reference
--                                                 @@@@@@ reference
--                                                                 @@@@@@ reference
--                                                                                 @@@@@ reference
--                                                                                       @ reference
--                                                                                         @@@@@@ reference
--                                                                                                    @@@@@@@ reference
--                                                                                                             @@@@ reference
--                                                                                                                  @ reference
--                                                                                                                    @@@@@@ reference
--                                                                                                                               @@@@@ reference
--                                                                                                                                                                                                                                       @ reference
--                                                                                                                                                                                                                                         @@@@@ reference
--                                                                                                                                                                                                                                                 @@@@ reference
--                                                                                                                                                                                                                                                      @ reference
--                                                                                                                                                                                                                                                        @@@@@ reference
--                                                                                                                                                                                                                                                                     @ reference
--                                                                                                                                                                                                                                                                       @@@@@ reference
--                                                                                                                                                                                                                                                                               @@@@ reference
--                                                                                                                                                                                                                                                                                    @ reference
--                                                                                                                                                                                                                                                                                      @@@@@ reference
--                                                                                                                                                                                                                                                                                                 @@ reference

-- <JSON query wrapper behavior> , <JSON predicate> <JSON key uniqueness constraint>
SELECT JSON_QUERY(doc, '$.a' WITHOUT ARRAY WRAPPER), JSON_QUERY(doc, '$.b' WITH CONDITIONAL WRAPPER) FROM t WHERE doc IS JSON OBJECT WITHOUT UNIQUE KEYS AND d2 IS NOT JSON WITH UNIQUE;
--     @@@@@@@@@@ reference
--                @@@ reference
--                                                   @@@@@@@@@@ reference
--                                                              @@@ reference
--                                                                                                        @ reference
--                                                                                                                @@@ reference
--                                                                                                                                                           @@ reference

-- SELECT * FROM <table reference> , <table name> AS <correlation name> ,
--   <collection derived table> AS <correlation name> ( <derived column list> )
--   WHERE <search condition>
SELECT * FROM t, u AS v, UNNEST(a) AS w (x) WHERE t.a = u.a;
--            @ reference
--               @ reference
--                    @ reference
--                       @@@@@@ reference
--                              @ reference
--                                    @ reference
--                                       @ reference
--                                                @ reference
--                                                  @ reference
--                                                      @ reference
--                                                        @ reference

-- <normalized predicate> , <JSON predicate> , <boolean test>
SELECT a IS NOT NFKC NORMALIZED, b IS NORMALIZED, c IS NOT JSON SCALAR, d IS NOT TRUE FROM t;
--     @ reference
--                               @ reference
--                                                @ reference
--                                                                      @ reference
--                                                                                         @ reference

-- <JSON parse> , <any value function> , <function call>
SELECT JSON('{"a": 1}' WITH UNIQUE KEYS), any_value(b), greatest(a, 1), lpad(c, 5, '*') FROM t GROUP BY a;
--     @@@@ reference
--                                        @@@@@@@@@ reference
--                                                  @ reference
--                                                      @@@@@@@@ reference
--                                                               @ reference
--                                                                      @@@@ reference
--                                                                           @ reference
--                                                                                           @ reference
--                                                                                                      @ reference

-- <similar predicate> with functions composing the <pattern> of their arguments
SELECT a SIMILAR TO CONCAT('(b|c)%', d, N'e+', ('f*' || g), LOWER('H_')) || 'i?', j SIMILAR TO f('%') FROM t;
--     @ reference
--                  @@@@@@ reference
--                                   @ reference
--                                                      @ reference
--                                                          @@@@@ reference
--                                                                                @ reference
--                                                                                             @ reference
--                                                                                                         @ reference

-- <similar predicate> with a <pattern> other than a string literal
SELECT * FROM t WHERE a SIMILAR TO b AND c = '(d)%' OR e SIMILAR TO '(f)';
--            @ reference
--                    @ reference
--                                 @ reference
--                                       @ reference
--                                                     @ reference

-- <boolean test> ::= <boolean primary> IS FALSE , <boolean factor> ::= NOT <boolean test>
SELECT * FROM t WHERE a IS FALSE OR NOT b;
--            @ reference
--                    @ reference
--                                      @ reference

-- <simple case> ::= CASE <case operand> WHEN <when operand list> THEN <result> ELSE <result> END
SELECT CASE a WHEN 1 THEN 'one' WHEN 2 THEN 'two' ELSE 'many' END FROM t;
--          @ reference
--                                                                     @ reference

-- <trim function> ::= TRIM ( BOTH <trim character> FROM <trim source> ) ,
--   TRIM ( TRAILING FROM <trim source> ) , TRIM ( <trim source> )
SELECT TRIM(BOTH 'x' FROM a), TRIM(TRAILING FROM b), TRIM(c) FROM t;
--     @@@@ reference
--                        @ reference
--                            @@@@ reference
--                                               @ reference
--                                                   @@@@ reference
--                                                        @ reference
--                                                                @ reference

-- SELECT <column name> FROM <table name> ORDER BY <column name> COLLATE <schema name> . <collation name>
SELECT a FROM t ORDER BY a COLLATE s."c 1";
--     @ reference
--            @ reference
--                       @ reference
--                                 @ reference

-- <cast specification> ::= CAST ( NULL AS <data type> )
SELECT CAST(NULL AS INTEGER), CAST(a AS DECIMAL(10, 2)) FROM t;
--     @@@@ reference
--                            @@@@ reference
--                                 @ reference
--                                                           @ reference

-- <general set function> ::= <set function type> ( DISTINCT <value expression> )
SELECT COUNT(DISTINCT a), SUM(b), AVG(c), MIN(d), MAX(e) FROM t;
--     @@@@@ reference
--                    @ reference
--                        @@@ reference
--                            @ reference
--                                @@@ reference
--                                    @ reference
--                                        @@@ reference
--                                            @ reference
--                                                @@@ reference
--                                                    @ reference
--                                                            @ reference

-- <JSON value function> ::= JSON_VALUE ( <JSON API common syntax> RETURNING
--   <schema-resolved user-defined type name> ERROR ON ERROR )
SELECT JSON_VALUE(doc, '$.a' RETURNING s.mytype ERROR ON ERROR) FROM t;
--     @@@@@@@@@@ reference
--                @@@ reference
--                                     @ reference
--                                                                   @ reference

-- <JSON table regular column definition> ::= <column name> <data type>
--   PATH <JSON path specification>
SELECT * FROM JSON_TABLE(d, '$' COLUMNS (a TIMESTAMP WITH TIME ZONE PATH '$.a', b INT ARRAY PATH '$.b'));
--            @@@@@@@@@@ reference
--                       @ reference
--                                       @ definition
--                                                                              @ definition

-- <regular expression substring function> with comments, or a <pattern> other than a string literal
SELECT SUBSTRING(s SIMILAR /**/ '#"a' ESCAPE /**/ '#'), SUBSTRING(s SIMILAR p ESCAPE '#') FROM t;
--     @@@@@@@@@ reference
--               @ reference
--                                                      @@@@@@@@@ reference
--                                                                @ reference
--                                                                          @ reference
--                                                                                             @ reference

-- SELECT * FROM <table name> FOR SYSTEM_TIME AS OF <point in time> , <table name> FOR SYSTEM_TIME FROM <point in time 1> TO <point in time 2> , <table name> ;
SELECT * FROM t FOR SYSTEM_TIME AS OF CURRENT_TIMESTAMP, u FOR SYSTEM_TIME FROM DATE '2024-01-01' TO CURRENT_DATE, v;
--            @ reference
--                                    @@@@@@@@@@@@@@@@@ reference
--                                                       @ reference
--                                                                                                   @@@@@@@@@@@@ reference
--                                                                                                                 @ reference

-- <query expression> ::= <with clause> <table value constructor> <fetch first clause>
WITH w AS (TABLE t) VALUES (1) FETCH FIRST ROW ONLY;
--   @ definition
--               @ reference

-- <only spec> ::= ONLY ( <table or query name> )
SELECT a FROM ONLY (t) AS x;
--     @ reference
--                  @ reference
--                        @ reference

-- SELECT * FROM <table name> WHERE <column name> BETWEEN LEFT ( <column name> , <value> ) + <value>
--   AND <column name> (split over lines)
SELECT * FROM t WHERE a BETWEEN LEFT(b, 1) + 1
--            @ reference
--                    @ reference
--                              @@@@ reference
--                                   @ reference
AND c;
--  @ reference

-- SELECT * FROM <table name> WHERE <period predicate> AND <period predicate> AND <period predicate>
--   <period predicate> ::= <period predicand 1> { OVERLAPS | EQUALS | CONTAINS } <period predicand 2>
--   <period predicand> ::= <period reference> | PERIOD ( <period start value> , <period end value> )
SELECT * FROM t WHERE PERIOD ( a , b ) OVERLAPS PERIOD ( c , d ) AND p CONTAINS q AND p EQUALS q ;
--            @ reference
--                    @@@@@@ reference
--                             @ reference
--                                 @ reference
--                                              @@@@@@ reference
--                                                       @ reference
--                                                           @ reference
--                                                                   @ reference
--                                                                              @ reference
--                                                                                    @ reference
--                                                                                             @ reference

-- SELECT * FROM <table name> WHERE <period predicate> AND ...
--   <period predicate> ::= <period predicand 1> { PRECEDES | SUCCEEDS | IMMEDIATELY PRECEDES
--   | IMMEDIATELY SUCCEEDS } <period predicand 2>
SELECT * FROM t WHERE p PRECEDES q AND p SUCCEEDS q AND p IMMEDIATELY PRECEDES q AND p IMMEDIATELY
--            @ reference
--                    @ reference
--                               @ reference
--                                     @ reference
--                                                @ reference
--                                                      @ reference
--                                                                             @ reference
--                                                                                   @ reference
    SUCCEEDS q ;
--           @ reference

-- SELECT <column name> LIKE_REGEX { <national character string literal> | <character string literal> | <binary string literal> } ...
SELECT a LIKE_REGEX N'^a', a LIKE_REGEX _utf8'b', a LIKE_REGEX X'0a';
--     @ reference
--                         @ reference
--                                                @ reference

-- SELECT * FROM JSON_TABLE ( <JSON API common syntax> COLUMNS ( <JSON table exists column definition> ,
--     <JSON table regular column definition> , <JSON table nested columns> ) ) AS <correlation name>
--   <JSON table exists column definition> ::= <column name> <data type> EXISTS [ PATH <path> ]
--   [ { TRUE | FALSE | UNKNOWN | ERROR } ON ERROR ]
--   <JSON table nested columns> ::= NESTED [ PATH ] <path> [ AS <JSON table nested path name> ]
--     <JSON table columns clause>
SELECT * FROM JSON_TABLE ( j , '$' COLUMNS ( b BOOLEAN EXISTS PATH '$.b' TRUE ON ERROR , c INT PATH '$.c' DEFAULT 0 ON EMPTY ERROR ON ERROR , NESTED PATH '$.n[*]' AS pn COLUMNS ( d INT ) ) ) AS jt ;
--            @@@@@@@@@@ reference
--                         @ reference
--                                           @ definition
--                                                                                       @ definition
--                                                                                                                                                                    @@ reference
--                                                                                                                                                                                 @ definition
--                                                                                                                                                                                                @@ reference

-- SELECT * FROM <PTF derived table> AS <correlation name>
--   <PTF derived table> ::= TABLE ( <routine name> ( <table argument> , <table argument> ,
--     <named argument specification> <copartition clause> ) )
--   <table argument> ::= TABLE ( <table or query name> | <query expression> ) [ AS <correlation name> ]
--   [ PARTITION BY <column reference> ] [ PRUNE | KEEP WHEN EMPTY ] [ ORDER BY <column> ]
--   <named argument specification> ::= <SQL parameter name> => DESCRIPTOR ( <column name> [ , ... ] )
--   <copartition clause> ::= COPARTITION ( <range variable> , <range variable> )
SELECT * FROM TABLE ( f ( TABLE ( t ) AS a PARTITION BY x PRUNE WHEN EMPTY ORDER BY y , TABLE ( SELECT 1 ) KEEP WHEN EMPTY , cols => DESCRIPTOR ( c1 , c2 ) COPARTITION ( a , b ) ) ) AS r ;
--            @@@@@ reference
--                    @ reference
--                                @ reference
--                                       @ reference
--                                                      @ reference
--                                                                                  @ reference
--                                                                                                                                   @@@@@@@@@@ reference
--                                                                                                                                                @@ reference
--                                                                                                                                                     @@ reference
--                                                                                                                                                                        @ reference
--                                                                                                                                                                            @ reference
--                                                                                                                                                                                       @ reference

-- <function call> ( <argument> , <reserved word> ) (a reserved word stays a keyword)
SELECT LISTAGG(a, JOIN), EXTRACT(JOIN), JSON_OBJECT(JOIN), NORMALIZE(JOIN), SUBSTRING_REGEX(JOIN), TRIM(JOIN), TRANSLATE(a USING JOIN);
--     @@@@@@@ reference
--             @ reference
--                       @@@@@@@ reference
--                                      @@@@@@@@@@@ reference
--                                                         @@@@@@@@@ reference
--                                                                          @@@@@@@@@@@@@@@ reference
--                                                                                                 @@@@ reference
--                                                                                                             @@@@@@@@@ reference
--                                                                                                                       @ reference

-- CREATE PROPERTY GRAPH <graph name> VERTEX TABLES ( <table name> PROPERTIES ( <column name> , <reserved word> ) ) (a reserved word stays a keyword)
CREATE PROPERTY GRAPH g VERTEX TABLES (t PROPERTIES (a, JOIN));
--                    @ definition
--                                     @ reference
--                                                   @ reference

-- <regex function> patterns and flags
SELECT SUBSTRING_REGEX('(a|b)+' FLAG 'i' IN s), OCCURRENCES_REGEX(N'c+' IN s) FROM t;
--     @@@@@@@@@@@@@@@ reference
--                                          @ reference
--                                              @@@@@@@@@@@@@@@@@ reference
--                                                                         @ reference
--                                                                                 @ reference
SELECT POSITION_REGEX(START '\w' FLAG 'x' IN s), POSITION_REGEX(p FLAG 'm' IN s) FROM t;
--     @@@@@@@@@@@@@@ reference
--                                           @ reference
--                                               @@@@@@@@@@@@@@ reference
--                                                              @ reference
--                                                                            @ reference
--                                                                                    @ reference
SELECT TRANSLATE_REGEX('(x)' IN s WITH '(y)') FROM t;
--     @@@@@@@@@@@@@@@ reference
--                              @ reference
--                                                 @ reference

-- <regex transliteration> with variables and escapes in the <XQuery replacement string>
SELECT TRANSLATE_REGEX('(a)' IN s WITH '$1\$2\\''$0--' OCCURRENCE ALL), TRANSLATE_REGEX('b' IN s WITH c || N'$1') FROM t;
--     @@@@@@@@@@@@@@@ reference
--                              @ reference
--                                                                      @@@@@@@@@@@@@@@ reference
--                                                                                             @ reference
--                                                                                                    @ reference
--                                                                                                                     @ reference
SELECT TRANSLATE_REGEX('b' IN s WITH), TRANSLATE_REGEX('b' IN s WITH N'x$1' FROM t;
--     @@@@@@@@@@@@@@@ reference
--                            @ reference
--                                     @@@@@@@@@@@@@@@ reference
--                                                            @ reference
--                                                                               @ reference

-- <like predicate> without a <pattern> before THEN, ELSE, WHEN, END, ASC and DESC
SELECT CASE WHEN a LIKE THEN 1 WHEN b THEN c LIKE WHEN d THEN e LIKE ELSE f LIKE END FROM t ORDER BY g LIKE ASC, h SIMILAR TO DESC;
--               @ reference
--                                  @ reference
--                                         @ reference
--                                                     @ reference
--                                                            @ reference
--                                                                        @ reference
--                                                                                        @ reference
--                                                                                                   @ reference
--                                                                                                               @ reference

-- <like predicate> with functions composing the <pattern> of their arguments
SELECT a LIKE COALESCE(b, N'c%') || 'd_', e LIKE CONCAT('%', ('f_' || g), UPPER('h%')), i LIKE concat_ws('_', lower(j), 'k%') FROM t;
--     @ reference
--            @@@@@@@@ reference
--                     @ reference
--                                        @ reference
--                                               @@@@@@ reference
--                                                                    @ reference
--                                                                        @@@@@ reference
--                                                                                      @ reference
--                                                                                             @@@@@@@@@ reference
--                                                                                                            @@@@@ reference
--                                                                                                                  @ reference
--                                                                                                                                 @ reference

-- <like predicate> with functions composing the <pattern>, and an ESCAPE clause
SELECT a LIKE CONCAT('\%_', b) ESCAPE '\', c LIKE UPPER('d_') ESCAPE '!', e LIKE CONCAT('%', REPLACE(f, '%', '!%')) ESCAPE '!' FROM t;
--     @ reference
--            @@@@@@ reference
--                          @ reference
--                                         @ reference
--                                                @@@@@ reference
--                                                                        @ reference
--                                                                               @@@@@@ reference
--                                                                                           @@@@@@@ reference
--                                                                                                   @ reference
--                                                                                                                                  @ reference

-- SELECT * FROM GRAPH_TABLE ( <property graph reference> MATCH <reserved word> = <node pattern> <graph table columns clause> )
SELECT * FROM GRAPH_TABLE (g MATCH where = (a) COLUMNS (a.b));
--            @@@@@@@@@@@ reference
--                         @ reference
--                                          @ reference
--                                                      @ reference
--                                                        @ reference

-- SELECT * FROM <table name> MATCH_RECOGNIZE ( PATTERN ( <row pattern> ) SUBSET <reserved word> = ( <row pattern variable name> )
--   DEFINE <reserved word> AS <search condition> )
SELECT * FROM t MATCH_RECOGNIZE (PATTERN (a) SUBSET where = (a) DEFINE where AS b > 1);
--            @ reference
--                                                           @ reference
--                                                                              @ reference

-- SELECT * FROM <table name> HAVING <search condition>
SELECT * FROM t HAVING count(*) > 1;
--            @ reference
--                     @@@@@ reference

-- SELECT ARRAY_AGG ( <expression> ORDER BY ... ) , JSON_ARRAYAGG ( ... ) , JSON_OBJECTAGG ( ... ) , XMLAGG ( ... )
SELECT ARRAY_AGG(a ORDER BY b), JSON_ARRAYAGG(c ABSENT ON NULL), JSON_OBJECTAGG(k VALUE v), XMLAGG(x);
--     @@@@@@@@@ reference
--               @ reference
--                          @ reference
--                              @@@@@@@@@@@@@ reference
--                                            @ reference
--                                                               @@@@@@@@@@@@@@ reference
--                                                                              @ reference
--                                                                                      @ reference
--                                                                                          @@@@@@ reference
--                                                                                                 @ reference

-- SELECT JSON_OBJECT ( <column name> : <column name> , ... ) , JSON_VALUE ( <column name> , ... ) (named like the keywords)
SELECT JSON_OBJECT(key : value, 'a' : key), JSON_VALUE(value, '$.a'), JSON_ARRAY(key);
--     @@@@@@@@@@@ reference
--                 @@@ reference
--                                    @@@ reference
--                                          @@@@@@@@@@ reference
--                                                                    @@@@@@@@@@ reference
--                                                                               @@@ reference

-- SELECT USER , <function name> ( USER ) , USER AS <alias> , <table name> . <column name> ... WHERE <column name> = USER
SELECT USER, f(USER), user AS u, t.user FROM t WHERE a = USER;
--           @ reference
--                            @ reference
--                               @ reference
--                                 @@@@ reference
--                                           @ reference
--                                                   @ reference

-- <point in time> ::= <datetime value expression> , an operand behind a function without brackets
SELECT a FROM t FOR SYSTEM_TIME AS OF CURRENT_TIMESTAMP - INTERVAL '1' DAY x, u;
--     @ reference
--            @ reference
--                                    @@@@@@@@@@@@@@@@@ reference
--                                                                         @ reference
--                                                                            @ reference

-- SELECT <name> , <name> <alias> FROM <table name> ORDER BY <name> DESC (names spelled like statement verbs)
SELECT x,
--     @ reference
close,
execute y
--      @ reference
FROM t ORDER BY
--   @ reference
start DESC;

-- CREATE PROCEDURE <name> () <statement> (the body begins with any statement verb)
CREATE PROCEDURE p() ALLOCATE DESCRIPTOR d;
--               @ definition
--                                       @ reference
CREATE PROCEDURE p() CLOSE c;
--               @ definition
--                         @ reference
CREATE PROCEDURE p() CONNECT TO DEFAULT;
--               @ definition
CREATE PROCEDURE p() DEALLOCATE PREPARE s;
--               @ definition
--                                      @ reference
CREATE PROCEDURE p() DESCRIBE INPUT s USING SQL DESCRIPTOR d;
--               @ definition
--                                  @ reference
--                                                         @ reference
CREATE PROCEDURE p() DISCONNECT ALL;
--               @ definition
CREATE PROCEDURE p() EXECUTE s;
--               @ definition
--                           @ reference
CREATE PROCEDURE p() FREE LOCATOR a;
--               @ definition
--                                @ reference
CREATE PROCEDURE p() GET DIAGNOSTICS a = NUMBER;
--               @ definition
CREATE PROCEDURE p() HOLD LOCATOR a;
--               @ definition
--                                @ reference
CREATE PROCEDURE p() OPEN c;
--               @ definition
--                        @ reference
CREATE PROCEDURE p() PREPARE s FROM a;
--               @ definition
--                           @ definition
--                                  @ reference
CREATE PROCEDURE p() RELEASE SAVEPOINT s;
--               @ definition
--                                     @ reference
CREATE PROCEDURE p() SAVEPOINT s;
--               @ definition
--                             @ definition
CREATE PROCEDURE p() START TRANSACTION;
--               @ definition

-- SELECT ... FROM <routine name> ( TABLE <table name> <statement> (no closing bracket)
SELECT * FROM f(TABLE t
--            @ reference
--                    @ reference
call p(1);
--   @ reference

-- SELECT LOG10 (COLLATION FOR (<unsigned literal>.SPECIFICTYPE))
SELECT LOG10 (a);
--     @@@@@ reference
--            @ reference

-- SELECT <json table path name> OUTER (<json table path name> UNION <json
-- table path name> UNION <json table path name>)
SELECT p OUTER (p UNION p UNION p);
--     @ reference
--       @@@@@ reference
--              @ reference
--                      @ reference
--                              @ reference

-- SELECT LN (COLLATION FOR (<unsigned literal>.SPECIFICTYPE))
SELECT LN (a);
--     @@ reference
--         @ reference

-- SELECT TRANSLATE_REGEX (COLLATION FOR (<unsigned literal>.SPECIFICTYPE)
-- FLAG COLLATION FOR (<unsigned literal>.SPECIFICTYPE) IN <regex subject
-- string> FROM COLLATION FOR (<unsigned literal>.SPECIFICTYPE) USING
-- CHARACTERS OCCURRENCE COLLATION FOR (<unsigned literal>.SPECIFICTYPE))
SELECT TRANSLATE_REGEX (a FLAG a IN 'x' FROM a USING CHARACTERS OCCURRENCE a);
--     @@@@@@@@@@@@@@@ reference
--                      @ reference
--                             @ reference
--                                           @ reference
--                                                                         @ reference

-- SELECT RUNNING FIRST (COLLATION FOR (<unsigned literal>.SPECIFICTYPE))
SELECT RUNNING FIRST (a);
--             @@@@@ reference
--                    @ reference

-- SELECT SQRT (COLLATION FOR (<unsigned literal>.SPECIFICTYPE))
SELECT SQRT (a);
--     @@@@ reference
--           @ reference

-- SELECT * FROM JSON_TABLE_PRIMITIVE ( <item> , <path> COLUMNS ( <column name>
--   FOR CHAINING , <column name> <data type> PATH <path> ) ERROR ON ERROR )
--   <correlation name>
SELECT * FROM JSON_TABLE_PRIMITIVE(j, '$' COLUMNS (s FOR CHAINING, a INT PATH '$') ERROR ON ERROR) AS r;
--            @@@@@@@@@@@@@@@@@@@@ reference
--                                 @ reference
--                                                 @ definition
--                                                                 @ definition
--                                                                                                    @ reference

-- JSON_TABLE ( ... PLAN ( <path name> INNER ( <path name> CROSS <path
-- name> ) ) )
SELECT * FROM JSON_TABLE(j, '$' AS o COLUMNS (NESTED '$' AS p COLUMNS (b INT), NESTED '$' AS q COLUMNS (c INT)) PLAN (o INNER (p CROSS q))) AS r;
--            @@@@@@@@@@ reference
--                       @ reference
--                                 @ reference
--                                                          @ reference
--                                                                     @ definition
--                                                                                           @ reference
--                                                                                                      @ definition
--                                                                                                                    @ reference
--                                                                                                                             @ reference
--                                                                                                                                     @ reference
--                                                                                                                                             @ reference

-- SELECT OCTET_LENGTH ( <string> ), CAST ( <value> AS NCLOB )
SELECT OCTET_LENGTH(a), CAST(a AS NCLOB);
--     @@@@@@@@@@@@ reference
--                  @ reference
--                      @@@@ reference
--                           @ reference

-- SELECT MODULE . <table> . <column>
SELECT MODULE.t.c FROM t;
--            @ reference
--              @ reference
--                     @ reference

-- SELECT FETCH PTF <cursor name> FROM <cursor>
SELECT FETCH PTF s FROM c;
--               @ reference
--                      @ reference

-- CREATE DOMAIN <domain name> CHECK ( <built-in function> AND <user function> )
CREATE DOMAIN d AS int CHECK (abs(VALUE) > my_check(VALUE));
--            @ definition
--                            @@@ reference
--                                         @@@@@@@@ reference

-- CALL <routine name>
CALL my_proc(1);
--   @@@@@@@ reference

-- ----------------------------------------------------------------------------
-- SET statements
-- ----------------------------------------------------------------------------

-- SET ROLE <role specification>
SET ROLE r;
--       @ reference

-- SET CONSTRAINTS <constraint name> , <constraint name> IMMEDIATE
SET CONSTRAINTS c1, c2 IMMEDIATE;
--              @@ reference
--                  @@ reference

-- SET DESCRIPTOR <descriptor name> <header item name> = <simple value specification>
SET DESCRIPTOR d COUNT = 2 ;
--             @ reference

-- SET DEFAULT TRANSFORM GROUP <value specification>
SET DEFAULT TRANSFORM GROUP g ;
--                          @ reference

-- SET TRANSFORM GROUP FOR TYPE <path-resolved user-defined type name> <value specification>
SET TRANSFORM GROUP FOR TYPE s.t g ;
--                           @ reference
--                               @ reference

-- SET NO COLLATION FOR <character set specification>
SET NO COLLATION FOR cs ;
--                   @@ reference

-- SET CATALOG <expression> (a catalog spelled like the keyword)
SET CATALOG catalog;
--          @@@@@@@ reference

-- SET SCHEMA <expression> (a schema spelled like the keyword)
SET SCHEMA schema;
--         @@@@@@ reference

-- SET NAMES <expression> (a character set spelled like the keyword)
SET NAMES names;
--        @@@@@ reference

-- SET PATH <expression> (a path spelled like the keyword)
SET PATH path;
--       @@@@ reference

-- SET CONNECTION <connection name>
SET CONNECTION c1;
--             @@ reference

-- SET ( <assignment target> (unterminated, a statement follows)
SET (a
UPDATE t SET b = 1;
--     @ reference
--           @ reference

-- ----------------------------------------------------------------------------
-- START statements
-- ----------------------------------------------------------------------------

-- SAVEPOINT <savepoint specifier>
SAVEPOINT sp1;
--        @@@ definition

-- RELEASE SAVEPOINT <savepoint specifier>
RELEASE SAVEPOINT sp1;
--                @@@ reference

-- ----------------------------------------------------------------------------
-- TRUNCATE statements
-- ----------------------------------------------------------------------------

-- TRUNCATE TABLE <target table>
TRUNCATE TABLE t;
--             @ reference

-- TRUNCATE TABLE ONLY ( <table name> ) RESTART IDENTITY
TRUNCATE TABLE ONLY (t) RESTART IDENTITY;
--                   @ reference

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

-- UPDATE <target table> SET <set clause> , <set clause> WHERE <search condition>
UPDATE t SET a = 1, b = NULL WHERE id = 1;
--     @ reference
--           @ reference
--                  @ reference
--                                 @@ reference

-- UPDATE ONLY ( <table name> ) SET <set clause list>
UPDATE ONLY (t) SET a = 1;
--           @ reference
--                  @ reference

-- UPDATE <target table> FOR PORTION OF <application time period name>
--   FROM ( <point in time 1> ) TO <point in time 2> AS <correlation name> SET <set clause list>
UPDATE t FOR PORTION OF p FROM (DATE '2024-01-01') TO CURRENT_DATE + INTERVAL '1' YEAR AS x SET a = 1;
--     @ reference
--                      @ reference
--                                                    @@@@@@@@@@@@ reference
--                                                                                        @ reference
--                                                                                              @ reference

-- UPDATE <table name> SET <column name> = <value> (unterminated) WITH <query name> AS ( <query expression> ) <query expression>
UPDATE t SET a = 1
--     @ reference
--           @ reference
WITH x AS (SELECT 1) SELECT * FROM x;
--   @ definition
--                                 @ reference

-- ----------------------------------------------------------------------------
-- WITH statements
-- ----------------------------------------------------------------------------

-- WITH RECURSIVE <query name> ( <with column list> ) AS ( <query expression> ) ,
--   <query name> AS ( <query expression> ) <query expression>
    WITH RECURSIVE tree (id, parent) AS (
--                 @@@@ definition
--                       @@ reference
--                           @@@@@@ reference
        SELECT id, parent FROM nodes
--             @@ reference
--                 @@@@@@ reference
--                             @@@@@ reference
    )
    , other AS (SELECT 1)
--    @@@@@ definition
    SELECT * FROM tree;
--                @@@@ reference

-- WITH <query name> AS <table subquery> <query expression>  (nested subqueries)
WITH c AS (SELECT * FROM (SELECT 1) AS x) SELECT * FROM c WHERE a IN (SELECT a FROM c);
--   @ definition
--                                     @ reference
--                                                      @ reference
--                                                              @ reference
--                                                                           @ reference
--                                                                                  @ reference

-- WITH RECURSIVE <with list element> <search clause> <cycle clause> <query expression>
WITH RECURSIVE r (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM r) SEARCH DEPTH FIRST BY n SET ord CYCLE n SET is_cycle USING path SELECT * FROM r;
--             @ definition
--                @ reference
--                                                 @ reference
--                                                            @ reference
--                                                                                     @ reference
--                                                                                           @@@ reference
--                                                                                                     @ reference
--                                                                                                           @@@@@@@@ reference
--                                                                                                                          @@@@ reference
--                                                                                                                                             @ reference

-- WITH <query name> AS <table subquery> , <query name> ( <with column list> )
--   AS <table subquery> <query expression>
WITH a AS (SELECT 1), b (x) AS (SELECT 2) SELECT * FROM a, b;
--   @ definition
--                    @ definition
--                       @ reference
--                                                      @ reference
--                                                         @ reference

-- WITH RECURSIVE <query name> AS ( <query expression> ) SEARCH DEPTH FIRST BY <column name> , <column name> SET <sequence column>
--   CYCLE <column name> , <column name> SET <cycle mark column> USING <path column> , <query name> AS ( <query expression> ) SELECT * FROM <table name> ;
WITH RECURSIVE r AS (SELECT 1) SEARCH DEPTH FIRST BY a, b SET o CYCLE c, d SET e USING p, q AS (SELECT 2) SELECT * FROM r;
--             @ definition
--                                                   @ reference
--                                                      @ reference
--                                                            @ reference
--                                                                    @ reference
--                                                                       @ reference
--                                                                             @ reference
--                                                                                     @ reference
--                                                                                        @ definition
--                                                                                                                      @ reference

-- WITH <query name> AS <table subquery> <insert statement>
WITH c AS (SELECT 1 AS a) INSERT INTO t SELECT a FROM c;
--   @ definition
--                     @ reference
--                                    @ reference
--                                             @ reference
--                                                    @ reference

-- CREATE VIEW ... AS <query expression> WITH NO DATA (split over lines)
CREATE TABLE t2 AS SELECT * FROM t WITH
--           @@ definition
--                               @ reference
NO
DATA;

-- UPDATE ... (unterminated) WITH <query name> AS ( <query expression> ) <query expression>
    UPDATE t SET a = 1
--         @ reference
--               @ reference
    WITH
    x AS (SELECT 1)
--  @ definition
    SELECT 2;

-- CREATE VIEW <table name> AS <query expression> WITH CHECK OPTION ends the clause
CREATE VIEW v AS SELECT a FROM t WITH CHECK OPTION data;
--          @ definition
--                      @ reference
--                             @ reference
--                                                 @@@@ reference

-- WITH <query name> AS ( TABLE <table name> ) TABLE <query name>
WITH x AS (TABLE t) TABLE x;
--   @ definition
--               @ reference
--                        @ reference
