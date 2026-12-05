-- SYNTAX TEST "Packages/SQL/TSQL.sublime-syntax"

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- <joined table>: JOIN <table name> AS (incomplete, no <table alias>)
-- Test incomplete table alias assignment
JOIN table AS WHERE
-- <- keyword.other.dml.sql
--^^ keyword.other.dml.sql
--   ^^^^^ meta.table-name.sql
--         ^^ keyword.operator.assignment.as.sql
--            ^^^^^ keyword.other.dml.sql

--------

-- USE <database name> ;
USE AdventureWorks2012;
-- <- meta.statement.use.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.use.sql
--                    ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^^^^ meta.database-name.sql
--                    ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- DECLARE <table variable name> TABLE ( <column definition> [ , ... ] , <table constraint> ) ;
DECLARE @MyTableVar table(
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                  ^^^^^ storage.type.sql
--                       ^ punctuation.section.group.begin.sql
    EmpID INT NOT NULL,
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--        ^^^ storage.type.sql
--            ^^^ keyword.operator.logical.sql
--                ^^^^ constant.language.null.sql
--                    ^ punctuation.separator.sequence.sql
    OldVacationHours INT,
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                   ^^^ storage.type.sql
--                      ^ punctuation.separator.sequence.sql
    NewVacationHours INT,
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                   ^^^ storage.type.sql
--                      ^ punctuation.separator.sequence.sql
    ModifiedDate datetime,
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--               ^^^^^^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
    Primary Key (EmpID));
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                      ^ - meta.statement
--  ^^^^^^^ storage.modifier.sql
--          ^^^ storage.modifier.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^^ meta.column-name.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.section.group.end.sql
--                      ^ punctuation.terminator.statement.sql
-- UPDATE TOP ( <expression> ) <table or view name> SET <set clause>
--   OUTPUT <dml select list> INTO <table variable> ;
UPDATE TOP (10) HumanResources.Employee
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^ punctuation.section.group.begin.sql
--          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.section.group.end.sql
--              ^^^^^^^^^^^^^^ meta.table-name.sql
--                            ^ meta.table-name.sql punctuation.accessor.dot.sql
--                             ^^^^^^^^ meta.table-name.sql
SET VacationHours = VacationHours * 1.25
-- <- meta.statement.update.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^ keyword.other.dml.sql
--  ^^^^^^^^^^^^^ meta.column-name.sql
--                ^ keyword.operator.assignment.sql
--                  ^^^^^^^^^^^^^ meta.column-name.sql
--                                ^ keyword.operator.arithmetic
--                                  ^^^^ meta.number.float.decimal constant.numeric.value
OUTPUT INSERTED.BusinessEntityID,
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ storage.modifier.output
--     ^^^^^^^^^ meta.column-name constant.language.table
--             ^ meta.column-name constant.language.table punctuation.accessor.dot
--              ^^^^^^^^^^^^^^^^ meta.column-name
--                              ^ punctuation.separator.sequence
       DELETED.VacationHours,
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--     ^^^^^^^^ meta.column-name constant.language.table
--            ^ meta.column-name constant.language.table punctuation.accessor.dot
--             ^^^^^^^^^^^^^ meta.column-name
--                          ^ punctuation.separator.sequence
       INSERTED.VacationHours,
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--     ^^^^^^^^ meta.column-name.sql constant.language.table.tsql
--             ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--              ^^^^^^^^^^^^^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
       INSERTED.ModifiedDate
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--     ^^^^^^^^ meta.column-name.sql constant.language.table.tsql
--             ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--              ^^^^^^^^^^^^ meta.column-name.sql
INTO @MyTableVar;
-- <- meta.statement.update.sql keyword.other.tsql
--^^^^^^^^^^^^^^ meta.statement.update.sql
--              ^ - meta.statement
--^^ keyword.other.tsql
--   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^^^^^^^^^^ variable.other.readwrite.sql
--              ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table variable> ;
--Display the result set of the table variable.
SELECT EmpID, OldVacationHours, NewVacationHours, ModifiedDate
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^ meta.column-name.sql
--          ^ punctuation.separator.sequence.sql
--            ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^^^^^^^^^^ meta.column-name.sql
FROM @MyTableVar;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
--              ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^^^^^^^^^^ meta.table-name.sql variable.other.readwrite.sql
--              ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- SELECT TOP <expression> PERCENT <select list> FROM <table name> ;
--Display the result set of the table.
--Note that ModifiedDate reflects the value generated by an
--AFTER UPDATE trigger.
SELECT TOP 10 percent BusinessEntityID, VacationHours, ModifiedDate
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^^^^^^^ keyword.other.dml.tsql
--                    ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^^^^^^^^^^^^^ meta.column-name.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^^^^^^^^^^^^ meta.column-name.sql
FROM HumanResources.Employee;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^ meta.table-name.sql
--                          ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
----------------
-- DECLARE <local variable> <data type>
DECLARE @XmlDocumentHandle int
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                         ^^^ storage.type.sql
-- DECLARE <local variable> <data type> ( <length> )
DECLARE @XmlDocument nvarchar(1000)
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                   ^^^^^^^^ storage.type.sql
--                           ^ storage.type.sql punctuation.section.group.begin.tsql
--                            ^^^^ storage.type.sql constant.numeric.sql
--                                ^ storage.type.sql punctuation.section.group.end.tsql
-- SET <local variable> = N'<string>'
SET @XmlDocument = N'<ROOT>
<Customer>
   <CustomerID>VINET</CustomerID>
   <ContactName>Paul Henriot</ContactName>
   <Order OrderID="10248" CustomerID="VINET" EmployeeID="5" OrderDate="1996-07-04T00:00:00">
      <OrderDetail ProductID="11" Quantity="12"/>
      <OrderDetail ProductID="42" Quantity="10"/>
   </Order>
</Customer>
<Customer>
   <CustomerID>LILAS</CustomerID>
   <ContactName>Carlos Gonzlez</ContactName>
   <Order OrderID="10283" CustomerID="LILAS" EmployeeID="3" OrderDate="1996-08-16T00:00:00">
      <OrderDetail ProductID="72" Quantity="3"/>
   </Order>
</Customer>
</ROOT>'
-- <- meta.statement.set.sql meta.string.sql string.quoted.single.sql
--^^^^^^ meta.statement.set.sql
--^^^^^ meta.string.sql string.quoted.single.sql
--     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
-- EXEC <module name> <variable> OUTPUT , <variable>
-- Create an internal representation of the XML document.
EXEC sp_xml_preparedocument @XmlDocumentHandle OUTPUT, @XmlDocument
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^ keyword.other.verb.dynamic.sql
--   ^^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name.sql
--                          ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                           ^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                                             ^^^^^^ storage.modifier.output.tsql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                      ^^^^^^^^^^^ variable.other.readwrite.sql
-- SELECT * FROM OPENXML ( <idoc> , <rowpattern> , <flags> ) WITH ( <schema declaration> )
-- Execute a SELECT statement using OPENXML rowset provider.
SELECT    *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--        ^ constant.other.wildcard.asterisk.sql
FROM      OPENXML (@XmlDocumentHandle, '/ROOT/Customer',2) -- TODO: apply xpath highlighting to the string
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml
--        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call
--        ^^^^^^^ meta.function-call support.function
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--                ^ punctuation.section.arguments.begin
--                 ^^^^^^^^^^^^^^^^^^ variable.other.readwrite
--                                   ^ punctuation.separator.arguments.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^ meta.string.sql string.quoted.single.sql
--                                       ^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql
--                                            ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.separator.arguments.sql
--                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                       ^ punctuation.section.arguments.end.sql
--                                                        ^ - meta.function-call
           WITH (CustomerID  varchar(10),
-- <- meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--         ^^^^ keyword.other
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns
--              ^ punctuation.section.group.begin
--               ^^^^^^^^^^ meta.column-name
--                           ^^^^^^^^^^^ storage.type
--                                      ^ punctuation.separator.sequence
                 ContactName varchar(20))
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns
--               ^^^^^^^^^^^ meta.column-name
--                           ^^^^^^^^^^^ storage.type
--                                      ^ punctuation.section.group.end
--                                       ^ - meta.group
-- EXEC <module name> <variable>
EXEC sp_xml_removedocument @XmlDocumentHandle
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--  ^ - meta.procedure-name
--   ^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name
--                        ^ - meta.procedure-name
--                         ^ variable.other.readwrite punctuation.definition.variable
--                          ^^^^^^^^^^^^^^^^^ variable.other.readwrite - punctuation

-- EXEC <module name> <variable> OUTPUT , <variable> ;
--Create an internal representation of the XML document.
EXEC sp_xml_preparedocument @idoc OUTPUT, @doc;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                                            ^ - meta.statement
--  ^ - meta.procedure-name
--   ^^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name
--                         ^ - meta.procedure-name
--                          ^ variable.other.readwrite punctuation.definition.variable
--                           ^^^^ variable.other.readwrite.sql
--                               ^ - variable
--                                ^^^^^^ storage.modifier.output.tsql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^ variable.other.readwrite.sql
--                                            ^ punctuation.terminator.statement.sql

-- <niladic user function> ::= CURRENT_USER | SESSION_USER | SYSTEM_USER | USER
    CURRENT_USER SESSION_USER SYSTEM_USER USER
--  ^^^^^^^^^^^^ support.function.user.sql
--               ^^^^^^^^^^^^ support.function.user.sql
--                            ^^^^^^^^^^^ support.function.user.sql
--                                        ^^^^ support.function.user.sql

-- ----------------------------------------------------------------------------
-- ALTER AGGREGATE statements
-- ----------------------------------------------------------------------------

-- ALTER AGGREGATE <aggregate name> (no T-SQL statement)
ALTER AGGREGATE x;
--    ^^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER ASSEMBLY statements
-- ----------------------------------------------------------------------------

-- ALTER ASSEMBLY <assembly name> WITH PERMISSION_SET = SAFE
ALTER ASSEMBLY a WITH PERMISSION_SET = SAFE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.assembly
--^^^^ meta.statement.alter.sql - meta.assembly
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.assembly.sql
--                                         ^ - meta.statement
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^ meta.other-name.sql
--               ^^^^ meta.clause.with.sql keyword.other.tsql
--                    ^^^^^^^^^^^^^^ meta.clause.with.sql constant.language.with.tsql
--                                   ^ meta.clause.with.sql keyword.operator.assignment.tsql
--                                     ^^^^ meta.clause.with.sql string.unquoted.sql
--                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER AUTHORIZATION statements
-- ----------------------------------------------------------------------------

-- ALTER AUTHORIZATION ON <class type> :: <entity name> TO <principal name> ;
ALTER AUTHORIZATION ON SCHEMA::s TO u;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                   ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^ keyword.context.resource.tsql
--                     ^^^^^^ storage.type.tsql
--                           ^^ punctuation.accessor.double-colon.tsql
--                             ^ meta.database-name.sql
--                               ^^ keyword.context.sql
--                                  ^ meta.role-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER CERTIFICATE statements
-- ----------------------------------------------------------------------------

-- ALTER CERTIFICATE <certificate name> WITH ACTIVE FOR BEGIN_DIALOG = ON
ALTER CERTIFICATE c WITH ACTIVE FOR BEGIN_DIALOG = ON;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.certificate
--^^^^ meta.statement.alter.sql - meta.certificate
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.certificate.sql
--                                                   ^ - meta.statement
--    ^^^^^^^^^^^ keyword.other.ddl.sql
--                ^ meta.other-name.sql
--                  ^^^^ meta.clause.with.sql keyword.other.tsql
--                       ^^^^^^ meta.clause.with.sql constant.language.with.tsql
--                              ^^^ meta.clause.with.sql constant.language.with.tsql
--                                  ^^^^^^^^^^^^ meta.clause.with.sql constant.language.with.tsql
--                                               ^ meta.clause.with.sql keyword.operator.assignment.tsql
--                                                 ^^ meta.clause.with.sql constant.language.boolean.sql
--                                                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER CREDENTIAL statements
-- ----------------------------------------------------------------------------

-- ALTER CREDENTIAL <credential name> WITH IDENTITY = '<identity name>'
ALTER CREDENTIAL c WITH IDENTITY = 'i';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                    ^ - meta.statement
--    ^^^^^^^^^^ keyword.other.ddl.sql
--               ^ meta.other-name.sql
--                 ^^^^ meta.clause.with.sql keyword.other.tsql
--                      ^^^^^^^^ meta.clause.with.sql constant.language.with.tsql
--                               ^ meta.clause.with.sql keyword.operator.assignment.tsql
--                                 ^ meta.clause.with.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^ meta.clause.with.sql meta.string.sql string.quoted.single.sql
--                                   ^ meta.clause.with.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER DOMAIN statements
-- ----------------------------------------------------------------------------

-- ALTER DOMAIN <domain name> DROP DEFAULT (no T-SQL statement)
ALTER DOMAIN d DROP DEFAULT;
--    ^^^^^^ - keyword.other.ddl - meta.domain
--           ^ - meta.domain - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER FULLTEXT CATALOG statements
-- ----------------------------------------------------------------------------

-- ALTER FULLTEXT CATALOG <catalog name> REBUILD
ALTER FULLTEXT CATALOG c REBUILD;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.catalog
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.catalog
--             ^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.catalog.sql
--                              ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ keyword.other.ddl.sql
--                     ^ meta.other-name.sql
--                       ^^^^^^^ keyword.other.ddl.tsql
--                              ^ punctuation.terminator.statement.sql

-- ALTER FULLTEXT CATALOG <catalog name> REBUILD WITH ACCENT_SENSITIVITY = ON
ALTER FULLTEXT CATALOG c REBUILD WITH ACCENT_SENSITIVITY = ON;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.catalog
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.catalog
--             ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.catalog.sql
--                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.catalog.sql meta.clause.with.sql
--                                                           ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ keyword.other.ddl.sql
--                     ^ meta.other-name.sql
--                       ^^^^^^^ keyword.other.ddl.tsql
--                               ^^^^ keyword.other.sql
--                                    ^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                       ^ keyword.operator.assignment.tsql
--                                                         ^^ constant.language.boolean.sql
--                                                           ^ punctuation.terminator.statement.sql

-- ALTER FULLTEXT CATALOG <catalog name> REORGANIZE
ALTER FULLTEXT CATALOG c REORGANIZE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.catalog
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.catalog
--             ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.catalog.sql
--                                 ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ keyword.other.ddl.sql
--                     ^ meta.other-name.sql
--                       ^^^^^^^^^^ keyword.other.ddl.tsql
--                                 ^ punctuation.terminator.statement.sql

-- ALTER FULLTEXT CATALOG <catalog name> AS DEFAULT
ALTER FULLTEXT CATALOG c AS DEFAULT;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.catalog
--^^^^^^^^^^^^^ meta.statement.alter.sql - meta.catalog
--             ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.catalog.sql
--                                 ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^ keyword.other.ddl.sql
--                     ^ meta.other-name.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^^^^^^^ keyword.other.ddl.sql
--                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER INDEX statements
-- ----------------------------------------------------------------------------

-- ALTER INDEX ALL ON <object> REBUILD WITH ( <rebuild index option> ) ;
ALTER INDEX ALL ON dbo.t REBUILD WITH (ONLINE = ON);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.index
--^^^^ meta.statement.alter.sql - meta.clause.with - meta.index
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.index.sql - meta.clause.with
--                               ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.index.sql meta.clause.with.sql
--                                                 ^ - meta.statement - meta.clause.with
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^ constant.language.all.tsql
--              ^^ keyword.other.sql
--                 ^^^ meta.table-name.sql
--                    ^ meta.table-name.sql punctuation.accessor.dot.sql
--                     ^ meta.table-name.sql
--                       ^^^^^^^ keyword.other.ddl.tsql
--                               ^^^^ keyword.other.tsql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^^^^^^ constant.language.with.tsql
--                                            ^ keyword.operator.assignment.tsql
--                                              ^^ constant.language.boolean.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.terminator.statement.sql

-- ALTER INDEX <index name> ON <object> REORGANIZE PARTITION = <partition number> ;
ALTER INDEX ix ON t REORGANIZE PARTITION = 2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.index
--^^^^ meta.statement.alter.sql - meta.index
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.index.sql
--                                          ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^ meta.index-name.sql
--             ^^ keyword.other.sql
--                ^ meta.table-name.sql
--                  ^^^^^^^^^^ keyword.other.ddl.tsql
--                             ^^^^^^^^^ keyword.other.ddl.tsql
--                                       ^ keyword.operator.assignment.sql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.terminator.statement.sql

-- ALTER INDEX <index name> ON <object> REBUILD PARTITION = ALL ;
ALTER INDEX ix ON t REBUILD PARTITION = ALL;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.index
--^^^^ meta.statement.alter.sql - meta.index
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.index.sql
--                                         ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^ meta.index-name.sql
--             ^^ keyword.other.sql
--                ^ meta.table-name.sql
--                  ^^^^^^^ keyword.other.ddl.tsql
--                          ^^^^^^^^^ keyword.other.ddl.tsql
--                                    ^ keyword.operator.assignment.sql
--                                      ^^^ constant.language.all.tsql
--                                         ^ punctuation.terminator.statement.sql

-- ALTER INDEX <index name> ON <object> SET ( <set index option> ) ;
ALTER INDEX ix ON t SET (ALLOW_PAGE_LOCKS = OFF);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.index
--^^^^ meta.statement.alter.sql - meta.index
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.index.sql
--                                              ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^ meta.index-name.sql
--             ^^ keyword.other.sql
--                ^ meta.table-name.sql
--                  ^^^ keyword.other.ddl.tsql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                        ^ keyword.operator.assignment.tsql
--                                          ^^^ constant.language.boolean.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- ALTER INDEX <index name> ON <object> DISABLE ;
ALTER INDEX ix
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.index
--^^^^ meta.statement.alter.sql - meta.index
--    ^^^^^^^^ meta.statement.alter.sql meta.index.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^ meta.index-name.sql
ON t
-- <- meta.statement.alter.sql meta.index.sql keyword.other.sql
--^^ meta.statement.alter.sql meta.index.sql
-- ^ meta.table-name.sql
DISABLE;
-- <- meta.statement.alter.sql meta.index.sql keyword.other.ddl.tsql
--^^^^^ meta.statement.alter.sql meta.index.sql
--     ^ - meta.statement
--^^^^^ keyword.other.ddl.tsql
--     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER LOGIN statements
-- ----------------------------------------------------------------------------

-- ALTER LOGIN <login name> ENABLE ;
ALTER LOGIN l ENABLE;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                  ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.role-name.sql
--            ^^^^^^ keyword.other.ddl.tsql
--                  ^ punctuation.terminator.statement.sql

-- ALTER LOGIN <login name> WITH PASSWORD = '<password>' ;
ALTER LOGIN l WITH PASSWORD = 'p';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^ meta.statement.alter.sql meta.role.sql
--            ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql meta.clause.with.sql
--                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.role-name.sql
--            ^^^^ keyword.other.tsql
--                 ^^^^^^^^ constant.language.with.tsql
--                          ^ keyword.operator.assignment.tsql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER MASTER KEY statements
-- ----------------------------------------------------------------------------

-- ALTER MASTER KEY ADD ENCRYPTION BY SERVICE MASTER KEY ;
ALTER MASTER KEY ADD ENCRYPTION BY SERVICE MASTER KEY;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^^ meta.statement.alter.sql - meta.key
--           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.key.sql
--                                                   ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.tsql
--                   ^^^^^^^^^^ keyword.other.tsql
--                              ^^ keyword.other.tsql
--                                 ^^^^^^^ storage.modifier.tsql
--                                         ^^^^^^ storage.modifier.tsql
--                                                ^^^ storage.type.tsql
--                                                   ^ punctuation.terminator.statement.sql

-- ALTER MASTER KEY FORCE REGENERATE WITH ENCRYPTION BY PASSWORD = '<password>' ;
ALTER MASTER KEY FORCE REGENERATE WITH ENCRYPTION BY PASSWORD = 'p';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.key
--^^^^^^^^^^^ meta.statement.alter.sql - meta.clause.with - meta.key
--           ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.key.sql - meta.clause.with
--                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.key.sql meta.clause.with.sql
--                                                                 ^ - meta.statement - meta.clause.with
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^^^ keyword.other.ddl.sql
--               ^^^^^ keyword.other.ddl.tsql
--                     ^^^^^^^^^^ keyword.other.ddl.tsql
--                                ^^^^ keyword.other.tsql
--                                     ^^^^^^^^^^ keyword.other.tsql
--                                                ^^ keyword.other.tsql
--                                                   ^^^^^^^^ storage.type.tsql
--                                                            ^ keyword.operator.assignment.tsql
--                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                               ^ meta.string.sql string.quoted.single.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER PARTITION FUNCTION statements
-- ----------------------------------------------------------------------------

-- ALTER PARTITION FUNCTION <partition function name> ( ) SPLIT RANGE ( <boundary value> ) ;
ALTER PARTITION FUNCTION pf () SPLIT RANGE (500);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.partition-function
--^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.partition-function
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.partition-function.sql
--                                              ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^^ keyword.other.ddl.sql
--                       ^^ meta.other-name.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^ punctuation.section.group.end.sql
--                             ^^^^^ keyword.other.ddl.tsql
--                                   ^^^^^ keyword.other.ddl.tsql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER PARTITION SCHEME statements
-- ----------------------------------------------------------------------------

-- ALTER PARTITION SCHEME <partition scheme name> NEXT USED <filegroup name> ;
ALTER PARTITION SCHEME ps NEXT USED fg3;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.partition-scheme
--^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.partition-scheme
--              ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.partition-scheme.sql
--                                     ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^ keyword.other.ddl.sql
--                     ^^ meta.other-name.sql
--                        ^^^^ keyword.other.ddl.tsql
--                             ^^^^ keyword.other.ddl.tsql
--                                  ^^^ meta.filegroup-name.tsql
--                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER PROCEDURE statements
-- ----------------------------------------------------------------------------

---------------
-- ALTER PROC <procedure name> <procedure parameter> , <procedure parameter> OUTPUT
--   AS BEGIN END
ALTER PROC CreateOrAlterDemo
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl
--         ^^^^^^^^^^^^^^^^^ meta.procedure-name
 @Count SMALLINT
-- <- meta.statement.alter.sql meta.function.sql
--^^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.parameters.sql
--^^^^^ variable.parameter.sql
--      ^^^^^^^^ storage.type.sql
,@Other INT OUTPUT
-- <- meta.statement.alter.sql meta.function.parameters.sql punctuation.separator.sequence.sql
--^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.function.parameters.sql
--^^^^^ variable.parameter.sql
--      ^^^ storage.type.sql
--          ^^^^^^ storage.modifier.tsql
AS
-- <- meta.statement.alter.sql keyword.operator.assignment.as.sql
BEGIN
--^^^ meta.block.sql
-- <- meta.statement.alter.sql meta.block.sql keyword.control.flow.begin
--^^^ meta.statement.alter.sql
END
--^ meta.block.sql
-- <- meta.statement.alter.sql meta.block.sql keyword.control.flow.end
--^ meta.statement.alter.sql
---

-- ----------------------------------------------------------------------------
-- ALTER PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- ALTER PROPERTY GRAPH <property graph name> ADD VERTEX TABLES ( <table name> ) (no T-SQL statement)
ALTER PROPERTY GRAPH g ADD VERTEX TABLES (t);
--             ^^^^^ - keyword.other.ddl - meta.graph
--                   ^ - meta.graph - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER ROLE statements
-- ----------------------------------------------------------------------------

-- ALTER ROLE <role name> WITH NAME = <new name> ;
ALTER ROLE buyers WITH NAME = purchasing;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.clause.with - meta.role
--    ^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.clause.with
--                ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql meta.clause.with.sql
--                                      ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^ meta.role-name.sql
--                ^^^^ keyword.other.tsql
--                     ^^^^ constant.language.with.tsql
--                          ^ keyword.operator.assignment.tsql
--                            ^^^^^^^^^^ string.unquoted.sql
--                                      ^ punctuation.terminator.statement.sql

-- ALTER ROLE <role name> WITH NAME = <new name> (ends before GO)
ALTER ROLE r WITH NAME = n
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.role
--^^^^ meta.statement.alter.sql - meta.clause.with - meta.role
--    ^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.clause.with
--           ^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql meta.clause.with.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^ meta.role-name.sql
--           ^^^^ keyword.other.tsql
--                ^^^^ constant.language.with.tsql
--                     ^ keyword.operator.assignment.tsql
--                       ^ string.unquoted.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement - meta.clause.with

-- BEGIN ALTER ROLE <role name> WITH NAME = <new name> END (ends before END)
BEGIN
    ALTER ROLE r WITH NAME = n
-- <- meta.block.sql - meta.statement
--^^ meta.block.sql - meta.statement
--  ^^^^^^ meta.block.sql meta.statement.alter.sql - meta.clause.with - meta.role
--        ^^^^^^^ meta.block.sql meta.statement.alter.sql meta.role.sql - meta.clause.with
--               ^^^^^^^^^^^^^ meta.block.sql meta.statement.alter.sql meta.role.sql meta.clause.with.sql
END;
-- <- meta.block.sql keyword.control.flow.end.sql - meta.statement - meta.clause.with
--^ meta.block.sql keyword.control.flow.end.sql - meta.statement - meta.clause.with
-- ^ punctuation.terminator.statement.sql - meta.block - meta.statement

-- ALTER ROLE <role name> ADD MEMBER <database principal> ;
ALTER ROLE Sales ADD MEMBER Barry;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                               ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^ meta.role-name.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^^^^^ keyword.other.ddl.sql
--                          ^^^^^ meta.role-name.sql
--                               ^ punctuation.terminator.statement.sql
-- ALTER ROLE <role name> DROP MEMBER <database principal> ;
ALTER ROLE Sales DROP MEMBER Barry;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^ meta.role-name.sql
--               ^^^^ keyword.other.ddl.sql
--                    ^^^^^^ keyword.other.ddl.sql
--                           ^^^^^ meta.role-name.sql
--                                ^ punctuation.terminator.statement.sql

-- ALTER ROLE <role name> DROP MEMBER <database principal> ;
ALTER ROLE r DROP MEMBER u;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                        ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^ meta.role-name.sql
--           ^^^^ keyword.other.ddl.sql
--                ^^^^^^ keyword.other.ddl.sql
--                       ^ meta.role-name.sql
--                        ^ punctuation.terminator.statement.sql
-- ALTER ROLE <role name> ADD MEMBER <database principal>
ALTER ROLE r
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^ meta.statement.alter.sql meta.role.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^ meta.role-name.sql
    ADD
-- <- meta.statement.alter.sql meta.role.sql
--^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^ keyword.other.ddl.sql
    MEMBER
-- <- meta.statement.alter.sql meta.role.sql
--^^^^^^^^ meta.statement.alter.sql meta.role.sql
--  ^^^^^^ keyword.other.ddl.sql
    u;
-- <- meta.statement.alter.sql meta.role.sql
--^^^ meta.statement.alter.sql meta.role.sql
--   ^ - meta.statement
--  ^ meta.role-name.sql
--   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER RULE statements
-- ----------------------------------------------------------------------------

-- ALTER RULE <rule name> (no T-SQL statement)
ALTER RULE x;
--    ^^^^ - keyword.other.ddl
--         ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER SCHEMA statements
-- ----------------------------------------------------------------------------

-- ALTER SCHEMA <schema name> TRANSFER <entity type> :: <securable name> ;
ALTER SCHEMA s TRANSFER OBJECT::dbo.t;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                   ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^ meta.database-name.sql
--             ^^^^^^^^ keyword.other.ddl.tsql
--                      ^^^^^^ storage.type.tsql
--                            ^^ punctuation.accessor.double-colon.tsql
--                              ^^^ meta.table-name.sql
--                                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                  ^ meta.table-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- ALTER SCHEMA <schema name> TRANSFER TYPE :: <type name> ;
ALTER SCHEMA s TRANSFER TYPE::dbo.t;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.schema
--^^^^ meta.statement.alter.sql - meta.schema
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.schema.sql
--                                 ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^ keyword.other.ddl.sql
--           ^ meta.database-name.sql
--             ^^^^^^^^ keyword.other.ddl.tsql
--                      ^^^^ storage.type.tsql - meta.other-name
--                          ^^ punctuation.accessor.double-colon.tsql - meta.other-name
--                            ^^^ meta.other-name.sql
--                               ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                ^ meta.other-name.sql
--                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER SEQUENCE statements
-- ----------------------------------------------------------------------------

-- ALTER SEQUENCE <schema name> . <sequence name> RESTART WITH <integer>
ALTER SEQUENCE dbo.s RESTART WITH 1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^ meta.statement.alter.sql - meta.sequence
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.sequence.sql
--                                 ^ - meta.statement
--    ^^^^^^^^ keyword.other.ddl.sql
--             ^^^ meta.other-name.sql
--                ^ meta.other-name.sql punctuation.accessor.dot.sql
--                 ^ meta.other-name.sql
--                   ^^^^^^^ storage.modifier.sql
--                           ^^^^ keyword.other.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER STATISTICS statements
-- ----------------------------------------------------------------------------

-- ALTER STATISTICS <statistics name> (no T-SQL statement)
ALTER STATISTICS x;
--    ^^^^^^^^^^ - keyword.other.ddl
--               ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER SYMMETRIC KEY statements
-- ----------------------------------------------------------------------------

-- ALTER SYMMETRIC KEY <key name> ADD ENCRYPTION BY PASSWORD = '<password>' ;
ALTER SYMMETRIC KEY k ADD ENCRYPTION BY PASSWORD = 'p';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.key
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.key.sql
--                                                    ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^ meta.other-name.sql
--                    ^^^ keyword.other.ddl.sql
--                        ^^^^^^^^^^ keyword.other.tsql
--                                   ^^ keyword.other.tsql
--                                      ^^^^^^^^ storage.type.tsql
--                                               ^ keyword.operator.assignment.tsql
--                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                  ^ meta.string.sql string.quoted.single.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER SYNONYM statements
-- ----------------------------------------------------------------------------

-- ALTER SYNONYM <synonym name> (no T-SQL statement)
ALTER SYNONYM x;
--    ^^^^^^^ - keyword.other.ddl
--            ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

-- ALTER TABLE <table name> ADD <column name> <data type>
alter table foo
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--          ^^^ meta.statement.alter meta.table.sql meta.table-name
-- ^^ keyword.other.verb.ddl.sql
--   ^ - keyword
--    ^^^^^ keyword.other.ddl.sql
--         ^ - keyword
add bar uniqueidentifier
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^ keyword.other.ddl.sql
--  ^^^ meta.column-name
--      ^^^^^^^^^^^^^^^^ storage.type

-- ALTER TABLE <table name> ALTER COLUMN <column name> <data type> NOT NULL
alter table foo
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.verb.ddl.sql
--   ^ - keyword
--    ^^^^^ keyword.other.ddl.sql
--         ^ - keyword
--          ^^^ meta.table-name
alter column bar uniqueidentifier not null
-- <- meta.statement.alter.sql meta.table.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
-- ^^ keyword.other.ddl.sql
--   ^ - keyword
--    ^^^^^^ keyword.other.ddl.sql
--          ^ - keyword
--           ^^^ meta.column-name
--               ^^^^^^^^^^^^^^^^ storage.type
--                                ^^^ keyword.operator.logical
--                                    ^^^^ constant.language.null

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> FOREIGN KEY ( <column name> )
--   REFERENCES <table name> ( <column name> ) ON DELETE CASCADE ;
ALTER TABLE inventory
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^ meta.table-name.sql
ADD CONSTRAINT fk_inv_product_id
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^ keyword.other.ddl.sql
-- ^ - keyword
--  ^^^^^^^^^^ keyword.other.ddl.sql
--            ^ - keyword
--             ^^^^^^^^^^^^^^^^^ meta.constraint-name
    FOREIGN KEY (product_id)
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^^ storage.modifier
--          ^^^ storage.modifier
--              ^ punctuation.section.group.begin
--               ^^^^^^^^^^ meta.column-name
--                         ^ punctuation.section.group.end.sql
    REFERENCES products (product_id)
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^^^^^ storage.modifier
--                      ^ punctuation.section.group.begin
--                       ^^^^^^^^^^ meta.column-name
--                                 ^ punctuation.section.group.end
    ON DELETE CASCADE;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                   ^ - meta.statement
--  ^^ keyword.other.sql
--     ^^^^^^ keyword.other.sql
--            ^^^^^^^ storage.modifier.sql
--                   ^ punctuation.terminator.statement

-- ALTER TABLE <table name> WITH CHECK ADD CONSTRAINT <constraint name>
--   FOREIGN KEY ( <column name> ) REFERENCES <table name> ( <column name> ) ;
ALTER TABLE a.b WITH CHECK
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.clause.with - meta.table
--    ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.clause.with
--              ^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.clause.with.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--           ^ meta.table-name.sql punctuation.accessor.dot.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.tsql
--                   ^^^^^ constant.language.with.tsql
    ADD CONSTRAINT fk_b_c
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^ meta.constraint-name.sql
    FOREIGN KEY (some_id) REFERENCES a.c (some_id);
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                ^ - meta.statement
--  ^^^^^^^ storage.modifier.sql
--          ^^^ storage.modifier.sql
--              ^^^^^^^^^ meta.group.table-columns.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^^^^ meta.column-name.sql
--                      ^ punctuation.section.group.end.sql
--                        ^^^^^^^^^^ storage.modifier.sql
--                                   ^ meta.table-name.sql
--                                    ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                     ^ meta.table-name.sql
--                                       ^^^^^^^^^ meta.group.table-columns.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^^^^^^^ meta.column-name.sql
--                                               ^ punctuation.section.group.end.sql
--                                                ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> WITH NOCHECK ADD CONSTRAINT <constraint name>
--   FOREIGN KEY ( <column name> ) REFERENCES <table name> ( <column name> ) ;
ALTER TABLE t WITH NOCHECK ADD CONSTRAINT fk FOREIGN KEY (a) REFERENCES u (a);
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^ meta.statement.alter.sql meta.table.sql
--            ^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.clause.with.sql
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                                                           ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.tsql
--                 ^^^^^^^ constant.language.with.tsql
--                         ^^^ keyword.other.ddl.sql
--                             ^^^^^^^^^^ keyword.other.ddl.sql
--                                        ^^ meta.constraint-name.sql
--                                           ^^^^^^^ storage.modifier.sql
--                                                   ^^^ storage.modifier.sql
--                                                       ^ punctuation.section.group.begin.sql
--                                                        ^ meta.column-name.sql
--                                                         ^ punctuation.section.group.end.sql
--                                                           ^^^^^^^^^^ storage.modifier.sql
--                                                                      ^ meta.table-name.sql
--                                                                        ^ punctuation.section.group.begin.sql
--                                                                         ^ meta.column-name.sql
--                                                                          ^ punctuation.section.group.end.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD CONSTRAINT <constraint name> PRIMARY KEY CLUSTERED
--   ( <column name> ) WITH ( <index option> ) ON <filegroup> ;
ALTER TABLE t ADD CONSTRAINT pk PRIMARY KEY CLUSTERED (a) WITH (FILLFACTOR = 80) ON [PRIMARY];
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.clause.with - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.clause.with
--                                                        ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql meta.clause.with.sql
--                                                                              ^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql - meta.clause.with
--                                                                                           ^ - meta.statement
--                                                        ^^^^ keyword.other.tsql
--                                                             ^ meta.group.sql punctuation.section.group.begin.sql
--                                                              ^^^^^^^^^^ meta.group.sql constant.language.with.tsql
--                                                                             ^ meta.group.sql punctuation.section.group.end.sql
--                                                                               ^^ keyword.other.tsql
--                                                                                  ^ meta.filegroup-name.tsql punctuation.definition.identifier.begin.sql
--                                                                                   ^^^^^^^ meta.filegroup-name.tsql
--                                                                                          ^ meta.filegroup-name.tsql punctuation.definition.identifier.end.sql
--                                                                                           ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD <column name> <data type> NOT NULL ;
ALTER TABLE schema.table
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^ meta.table-name.sql
--                ^ meta.table-name.sql punctuation.accessor.dot.sql
--                 ^^^^^ meta.table-name.sql
    ADD sequence smallint NOT NULL;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                ^ - meta.statement
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^ meta.column-name.sql
--               ^^^^^^^^ storage.type.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^ constant.language.null.sql
--                                ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ADD <column name> <data type> ;
ALTER TABLE schema.table
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^ meta.table-name.sql
--                ^ meta.table-name.sql punctuation.accessor.dot.sql
--                 ^^^^^ meta.table-name.sql
    ADD constraint_not bit;
-- <- meta.statement.alter.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                        ^ - meta.statement
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^^^^^ meta.column-name.sql
--                     ^^^ storage.type.sql
--                        ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> ALTER COLUMN <column name> <data type> NULL ;
ALTER TABLE t ALTER COLUMN c INT NULL;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                                   ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.ddl.sql
--                  ^^^^^^ keyword.other.ddl.sql
--                         ^ meta.column-name.sql
--                           ^^^ storage.type.sql
--                               ^^^^ constant.language.null.sql
--                                   ^ punctuation.terminator.statement.sql

-- ALTER TABLE <table name> DROP CONSTRAINT <constraint name> ;
ALTER TABLE t DROP CONSTRAINT c;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.table
--^^^^ meta.statement.alter.sql - meta.table
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.table.sql
--                             ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^ keyword.other.ddl.sql
--                            ^ meta.constraint-name.sql
--                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER TRANSFORM statements
-- ----------------------------------------------------------------------------

-- ALTER TRANSFORM FOR <type name> <group name> ( DROP ( <transform kind> ) ) (no T-SQL statement)
ALTER TRANSFORM FOR t g (DROP (TO SQL));
--    ^^^^^^^^^ - keyword.other.ddl - meta.transform
--                  ^ - meta.transform - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER TRIGGER statements
-- ----------------------------------------------------------------------------

-- ALTER TRIGGER <trigger name> ON <table name> AFTER INSERT AS <sql statement> ;
ALTER TRIGGER tr ON dbo.t AFTER INSERT AS SELECT 1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.trigger
--^^^^ meta.statement.alter.sql - meta.statement.select - meta.trigger
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.trigger.sql - meta.statement.select
--                                        ^^^^^^^^ meta.statement.alter.sql meta.trigger.sql meta.statement.select.sql
--                                                ^ meta.statement.alter.sql meta.trigger.sql - meta.statement.select
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^ keyword.other.ddl.sql
--            ^^ meta.other-name.sql
--               ^^ keyword.other.sql
--                  ^^^ meta.table-name.sql
--                     ^ meta.table-name.sql punctuation.accessor.dot.sql
--                      ^ meta.table-name.sql
--                        ^^^^^ keyword.other.ddl.sql
--                              ^^^^^^ keyword.other.ddl.sql
--                                     ^^ keyword.operator.assignment.as.sql
--                                        ^^^^^^ keyword.other.verb.dml.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- ALTER TRIGGER <schema name> . <trigger name> ON <table name> WITH ENCRYPTION
--   INSTEAD OF INSERT AS <sql statement> ;
ALTER TRIGGER s.tr ON t WITH ENCRYPTION INSTEAD OF INSERT AS SELECT 1;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^ meta.statement.alter.sql - meta.trigger
--    ^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.trigger.sql
--                      ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.trigger.sql meta.clause.with.sql
--                                      ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.trigger.sql
--                                                           ^^^^^^^^ meta.statement.alter.sql meta.trigger.sql meta.statement.select.sql
--                                                                   ^ meta.statement.alter.sql meta.trigger.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^ keyword.other.ddl.sql
--            ^ meta.other-name.sql
--             ^ meta.other-name.sql punctuation.accessor.dot.sql
--              ^^ meta.other-name.sql
--                 ^^ keyword.other.sql
--                    ^ meta.table-name.sql
--                      ^^^^ keyword.other.tsql
--                           ^^^^^^^^^^ constant.language.with.tsql
--                                      ^^^^^^^ keyword.other.ddl.sql
--                                              ^^ keyword.other.ddl.sql
--                                                 ^^^^^^ keyword.other.ddl.sql
--                                                        ^^ keyword.operator.assignment.as.sql
--                                                           ^^^^^^ keyword.other.verb.dml.sql
--                                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                   ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ALTER TRIGGER <trigger name> ON DATABASE FOR <event type> AS <sql statement> ;
ALTER TRIGGER tr ON DATABASE FOR DROP_TABLE AS PRINT 'x';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^ meta.statement.alter.sql - meta.trigger
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.trigger.sql
--                                             ^^^^^^^^^ meta.statement.alter.sql meta.trigger.sql meta.statement.print.sql
--                                                      ^ meta.statement.alter.sql meta.trigger.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^ keyword.other.ddl.sql
--            ^^ meta.other-name.sql
--               ^^ keyword.other.sql
--                  ^^^^^^^^ storage.type.tsql
--                           ^^^ keyword.other.ddl.sql
--                               ^^^^^^^^^^ constant.language.event.tsql
--                                          ^^ keyword.operator.assignment.as.sql
--                                             ^^^^^ support.function.tsql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^ meta.string.sql string.quoted.single.sql
--                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                      ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ALTER TRIGGER <trigger name> ON ALL SERVER FOR LOGON AS <sql statement> ;
ALTER TRIGGER tr ON ALL SERVER FOR LOGON AS PRINT 'x';
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^ meta.statement.alter.sql - meta.trigger
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.trigger.sql
--                                          ^^^^^^^^^ meta.statement.alter.sql meta.trigger.sql meta.statement.print.sql
--                                                   ^ meta.statement.alter.sql meta.trigger.sql
--^^^ keyword.other.verb.ddl.sql
--    ^^^^^^^ keyword.other.ddl.sql
--            ^^ meta.other-name.sql
--               ^^ keyword.other.sql
--                  ^^^ storage.modifier.tsql
--                      ^^^^^^ storage.type.tsql
--                             ^^^ keyword.other.ddl.sql
--                                 ^^^^^ constant.language.event.tsql
--                                       ^^ keyword.operator.assignment.as.sql
--                                          ^^^^^ support.function.tsql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                 ^ meta.string.sql string.quoted.single.sql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                   ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ----------------------------------------------------------------------------
-- ALTER TYPE statements
-- ----------------------------------------------------------------------------

-- ALTER TYPE <type name> ADD ATTRIBUTE <attribute definition> (no T-SQL statement)
ALTER TYPE t ADD ATTRIBUTE a int;
--    ^^^^ - keyword.other.ddl - meta.type
--         ^ - meta.type - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- ALTER VIEW statements
-- ----------------------------------------------------------------------------

-- ALTER VIEW <view name> WITH <view attribute> AS <select statement>
ALTER VIEW v WITH SCHEMABINDING AS SELECT a FROM dbo.t;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.view
--^^^ meta.statement.alter.sql - meta.clause.with - meta.view
--    ^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.clause.with
--           ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.clause.with.sql - meta.statement.select
--                              ^^^ meta.statement.alter.sql meta.view.sql - meta.clause.with - meta.statement.select
--                                 ^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql - meta.clause.with
--                                                    ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^ meta.other-name.sql
--           ^^^^ keyword.other.sql
--                ^^^^^^^^^^^^^ constant.language.with.tsql
--                              ^^ keyword.operator.assignment.as.sql
--                                 ^^^^^^ keyword.other.verb.dml.sql
--                                        ^ meta.column-name.sql
--                                          ^^^^ keyword.other.dml.sql
--                                               ^^^ meta.table-name.sql
--                                                    ^ punctuation.terminator.statement.sql

-- ALTER VIEW <view name> ( <column name> [ , ... ] ) AS <select statement>
ALTER VIEW dbo.v (a, b) AS SELECT 1, 2;
-- <- meta.statement.alter.sql keyword.other.verb.ddl.sql - meta.view
--^^^ meta.statement.alter.sql - meta.view
--    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql - meta.statement.select
--                         ^^^^^^^^^^^ meta.statement.alter.sql meta.view.sql meta.statement.select.sql
--                                    ^ - meta.statement
--^^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^ meta.other-name.sql
--               ^ meta.group.table-columns.sql punctuation.section.group.begin.sql
--                ^ meta.group.table-columns.sql meta.column-name.sql
--                      ^^ keyword.operator.assignment.as.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- BACKUP statements
-- ----------------------------------------------------------------------------

-- BACKUP DATABASE <database name var> TO DISK = '<physical device name>' ;
BACKUP DATABASE @db TO DISK = 'C:\b.bak';
-- <- meta.statement.backup.sql keyword.other.verb.admin.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.backup.sql
--                                      ^ - meta.statement
--^^^^ keyword.other.verb.admin.sql
--     ^^^^^^^^ keyword.other.tsql
--              ^ meta.database-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--               ^^ meta.database-name.sql variable.other.readwrite.sql
--                  ^^ keyword.other.tsql
--                     ^^^^ keyword.other.tsql
--                          ^ keyword.operator.assignment.tsql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                      ^ punctuation.terminator.statement.sql

-- BACKUP DATABASE <database name var> TO DISK = <physical device name var> ,
--   URL = <physical device name var> ;
BACKUP DATABASE @db TO DISK = @f, URL = @g;
-- <- meta.statement.backup.sql keyword.other.verb.admin.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.backup.sql
--                                        ^ - meta.statement
--^^^^ keyword.other.verb.admin.sql
--     ^^^^^^^^ keyword.other.tsql
--              ^ meta.database-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--               ^^ meta.database-name.sql variable.other.readwrite.sql
--                  ^^ keyword.other.tsql
--                     ^^^^ keyword.other.tsql
--                          ^ keyword.operator.assignment.tsql
--                            ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                             ^ variable.other.readwrite.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^ keyword.other.tsql
--                                    ^ keyword.operator.assignment.tsql
--                                      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                       ^ variable.other.readwrite.sql
--                                        ^ punctuation.terminator.statement.sql

-- BACKUP DATABASE <database name> TO DISK = '<physical device name>'
--   WITH DIFFERENTIAL , NAME = '<name>' ;
BACKUP DATABASE db TO DISK = 'x' WITH DIFFERENTIAL, NAME = 'n';
-- <- meta.statement.backup.sql keyword.other.verb.admin.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.backup.sql - meta.clause.with
--                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.backup.sql meta.clause.with.sql
--                                                            ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.admin.sql
--     ^^^^^^^^ keyword.other.tsql
--              ^^ meta.database-name.sql
--                 ^^ keyword.other.tsql
--                    ^^^^ keyword.other.tsql
--                         ^ keyword.operator.assignment.tsql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^ meta.string.sql string.quoted.single.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^^^^ keyword.other.tsql
--                                    ^^^^^^^^^^^^ constant.language.with.tsql
--                                                ^ punctuation.separator.sequence.sql
--                                                  ^^^^ constant.language.with.tsql
--                                                       ^ keyword.operator.assignment.tsql
--                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                          ^ meta.string.sql string.quoted.single.sql
--                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                            ^ punctuation.terminator.statement.sql
-- BACKUP LOG <database name var> TO DISK = '<physical device name>'
BACKUP LOG @db TO DISK = 'x'
-- <- meta.statement.backup.sql keyword.other.verb.admin.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.backup.sql
--^^^^ keyword.other.verb.admin.sql
--     ^^^ keyword.other.tsql
--         ^ meta.database-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--          ^^ meta.database-name.sql variable.other.readwrite.sql
--             ^^ keyword.other.tsql
--                ^^^^ keyword.other.tsql
--                     ^ keyword.operator.assignment.tsql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
SELECT 1
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
-- BACKUP DATABASE <database name> TO DISK = '<physical device name>' WITH <option>
BACKUP
-- <- meta.statement.backup.sql keyword.other.verb.admin.sql
--^^^^ meta.statement.backup.sql
--^^^^ keyword.other.verb.admin.sql
    DATABASE
-- <- meta.statement.backup.sql
--^^^^^^^^^^ meta.statement.backup.sql
--  ^^^^^^^^ keyword.other.tsql
    db
-- <- meta.statement.backup.sql
--^^^^ meta.statement.backup.sql
--  ^^ meta.database-name.sql
    TO DISK = 'x'
-- <- meta.statement.backup.sql
--^^^^^^^^^^^^^^^ meta.statement.backup.sql
--  ^^ keyword.other.tsql
--     ^^^^ keyword.other.tsql
--          ^ keyword.operator.assignment.tsql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^ meta.string.sql string.quoted.single.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    WITH
-- <- meta.statement.backup.sql - meta.clause.with
--^^ meta.statement.backup.sql - meta.clause.with
--  ^^^^ meta.statement.backup.sql meta.clause.with.sql
--  ^^^^ keyword.other.tsql
    INIT;
-- <- meta.statement.backup.sql meta.clause.with.sql
--^^^^^^ meta.statement.backup.sql meta.clause.with.sql
--      ^ - meta.statement - meta.clause.with
--  ^^^^ constant.language.with.tsql
--      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- BEGIN statements
-- ----------------------------------------------------------------------------

-- <try catch statement> ::= BEGIN TRY <sql statement> END TRY BEGIN CATCH <sql statement> END CATCH
BEGIN TRY
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^^^ meta.block.sql - meta.statement
--^^^ keyword.control.exception.tsql
--    ^^^ keyword.control.exception.tsql
    -- Generate divide-by-zero error.
    SELECT 1/0;
--  ^^^^^^^^^^ meta.statement.select.sql
--            ^ - meta.statement
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ keyword.operator.arithmetic.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.terminator.statement.sql
END TRY
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^ meta.block.sql - meta.statement
--^ keyword.control.exception.tsql
--  ^^^ keyword.control.exception.tsql
BEGIN CATCH
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^^^^^ meta.block.sql - meta.statement
--^^^ keyword.control.exception.tsql
--    ^^^^^ keyword.control.exception.tsql
    -- Execute error retrieval routine.
    EXECUTE usp_GetErrorInfo;
--  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                          ^ - meta.statement
--  ^^^^^^^ keyword.other.verb.dynamic.sql
--          ^^^^^^^^^^^^^^^^ meta.procedure-name.sql
--                          ^ punctuation.terminator.statement.sql
END CATCH;
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^^^ meta.block.sql - meta.statement
--       ^ - meta.statement - meta.block
--^ keyword.control.exception.tsql
--  ^^^^^ keyword.control.exception.tsql
--       ^ punctuation.terminator.statement.sql

-- <try catch statement> ::= BEGIN TRY <sql statement> END TRY BEGIN CATCH END CATCH (empty CATCH)
BEGIN TRY SELECT 1; END TRY BEGIN CATCH END CATCH;
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^^^^ meta.block.sql - meta.statement
--        ^^^^^^^^ meta.block.sql meta.statement.select.sql
--                ^^^^^^^^^ meta.block.sql - meta.statement
--                         ^ - meta.statement - meta.block
--                          ^^^^^^^^^^^^^^^^^^^^^ meta.block.sql - meta.statement
--                                               ^ - meta.statement - meta.block
--^^^ keyword.control.exception.tsql
--    ^^^ keyword.control.exception.tsql
--        ^^^^^^ keyword.other.verb.dml.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.terminator.statement.sql
--                  ^^^ keyword.control.exception.tsql
--                      ^^^ keyword.control.exception.tsql
--                          ^^^^^ keyword.control.exception.tsql
--                                ^^^^^ keyword.control.exception.tsql
--                                      ^^^ keyword.control.exception.tsql
--                                          ^^^^^ keyword.control.exception.tsql
--                                               ^ punctuation.terminator.statement.sql

-- <begin end block> ::= BEGIN <sql statement> ... END
BEGIN
--^^^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.begin
-- WAITFOR DELAY '<time to pass>' ;
    WAITFOR DELAY '02:00';
--  ^^^^^^^ keyword.control.flow.waitfor
--          ^^^^^ storage.type
--                ^^^^^^^ meta.string string.quoted.single
--                       ^ punctuation.terminator.statement
    EXECUTE sp_helpdb;
--  ^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                   ^ - meta.statement
--  ^^^^^^^ keyword.other.verb.dynamic.sql
--          ^^^^^^^^^ meta.procedure-name
--                   ^ punctuation.terminator.statement.sql
END;
--^ meta.block.sql
-- ^ - meta.block.sql
-- <- meta.block.sql keyword.control.flow.end.sql
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- <begin end block> ::= BEGIN <sql statement> ... END
BEGIN
--^^^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.begin
-- WAITFOR TIME '<time to execute>' ;
    WAITFOR TIME '22:20';
--  ^^^^^^^ keyword.control.flow.waitfor
--          ^^^^ storage.type
--               ^^^^^^^ meta.string string.quoted.single
--                      ^ punctuation.terminator.statement
    EXECUTE sp_helpdb;
--  ^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                   ^ - meta.statement
--  ^^^^^^^ keyword.other.verb.dynamic.sql
--          ^^^^^^^^^ meta.procedure-name
--                   ^ punctuation.terminator.statement.sql
END;
--^ meta.block.sql
-- ^ - meta.block.sql
-- <- meta.block.sql keyword.control.flow.end.sql
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- BEGIN TRAN ;
BEGIN TRAN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^ meta.statement.transaction.sql
--        ^ - meta.statement
--^^^ keyword.other.verb.tcl.sql
--    ^^^^ keyword.other.luw.sql
--        ^ punctuation.terminator.statement.sql

-- BEGIN TRANSACTION <tran name variable> ;
BEGIN TRANSACTION @t;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                  ^ - meta.statement
--^^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^ meta.transaction-name.tsql variable.other.readwrite.sql punctuation.definition.variable.sql
--                 ^ meta.transaction-name.tsql variable.other.readwrite.sql
--                  ^ punctuation.terminator.statement.sql

-- BEGIN TRANSACTION <transaction name> WITH MARK '<description>' ;
BEGIN TRANSACTION t WITH MARK 'd';
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql - meta.clause.with
--                  ^^^^^^^^^^^^^ meta.statement.transaction.sql meta.clause.with.sql
--                               ^ - meta.statement - meta.clause.with
--^^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^ meta.transaction-name.tsql
--                  ^^^^ keyword.other.tsql
--                       ^^^^ constant.language.with.tsql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.terminator.statement.sql
-- BEGIN TRANSACTION <transaction name> WITH MARK '<description>'
BEGIN TRANSACTION t
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--^^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ keyword.other.luw.sql
--                ^ meta.transaction-name.tsql
    WITH
-- <- meta.statement.transaction.sql - meta.clause.with
--^^ meta.statement.transaction.sql - meta.clause.with
--  ^^^^ meta.statement.transaction.sql meta.clause.with.sql
--  ^^^^ keyword.other.tsql
    MARK
-- <- meta.statement.transaction.sql meta.clause.with.sql
--^^^^^^ meta.statement.transaction.sql meta.clause.with.sql
--  ^^^^ constant.language.with.tsql
    'd';
-- <- meta.statement.transaction.sql meta.clause.with.sql
--^^^^^ meta.statement.transaction.sql meta.clause.with.sql
--     ^ - meta.statement - meta.clause.with
--  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--   ^ meta.string.sql string.quoted.single.sql
--    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--     ^ punctuation.terminator.statement.sql
-- BEGIN DISTRIBUTED TRAN ;
BEGIN DISTRIBUTED TRAN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                    ^ - meta.statement
--^^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ storage.modifier.tsql
--                ^^^^ keyword.other.luw.sql
--                    ^ punctuation.terminator.statement.sql
-- BEGIN DISTRIBUTED TRANSACTION <transaction name>
BEGIN DISTRIBUTED
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--^^^ keyword.other.verb.tcl.sql
--    ^^^^^^^^^^^ storage.modifier.tsql
    TRANSACTION
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^ meta.statement.transaction.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
    t;
-- <- meta.statement.transaction.sql
--^^^ meta.statement.transaction.sql
--   ^ - meta.statement
--  ^ meta.transaction-name.tsql
--   ^ punctuation.terminator.statement.sql

-- BEGIN TRY <sql statement> END TRY BEGIN CATCH <sql statement> END CATCH
BEGIN TRY
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^^^ meta.block.sql - meta.statement
--^^^ keyword.control.exception.tsql
--    ^^^ keyword.control.exception.tsql
    SELECT 1;
-- <- meta.block.sql - meta.statement
--^^ meta.block.sql - meta.statement
--  ^^^^^^^^ meta.block.sql meta.statement.select.sql
--          ^ meta.block.sql - meta.statement
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.terminator.statement.sql
END TRY
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^ meta.block.sql - meta.statement
--^ keyword.control.exception.tsql
--  ^^^ keyword.control.exception.tsql
BEGIN CATCH
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^^^^^ meta.block.sql - meta.statement
--^^^ keyword.control.exception.tsql
--    ^^^^^ keyword.control.exception.tsql
    SELECT 2;
-- <- meta.block.sql - meta.statement
--^^ meta.block.sql - meta.statement
--  ^^^^^^^^ meta.block.sql meta.statement.select.sql
--          ^ meta.block.sql - meta.statement
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.terminator.statement.sql
END CATCH
-- <- meta.block.sql keyword.control.exception.tsql - meta.statement
--^^^^^^^ meta.block.sql - meta.statement
--^ keyword.control.exception.tsql
--  ^^^^^ keyword.control.exception.tsql

-- <begin end block> ::= BEGIN <sql statement> (missing END, ends before GO)
BEGIN
-- <- meta.block.sql keyword.control.flow.begin.sql
--^^^ meta.block.sql keyword.control.flow.begin.sql
    SELECT 1;
-- <- meta.block.sql - meta.statement
--^^ meta.block.sql - meta.statement
--  ^^^^^^^^ meta.block.sql meta.statement.select.sql
--          ^ meta.block.sql - meta.statement
GO
-- <- keyword.control.flow.go.tsql - meta.block

-- <try catch statement> ::= BEGIN TRY <sql statement> (missing END TRY, ends before GO)
BEGIN TRY
-- <- meta.block.sql keyword.control.exception.tsql
--^^^^^^^ meta.block.sql
--^^^ keyword.control.exception.tsql
--    ^^^ keyword.control.exception.tsql
    SELECT 1;
-- <- meta.block.sql - meta.statement
--^^ meta.block.sql - meta.statement
--  ^^^^^^^^ meta.block.sql meta.statement.select.sql
--          ^ meta.block.sql - meta.statement
GO
-- <- keyword.control.flow.go.tsql - meta.block

-- END TRY (without BEGIN TRY)
END TRY
-- <- keyword.control.exception.tsql - meta.block
--^^^^^ - meta.block
--^ keyword.control.exception.tsql
--  ^^^ keyword.control.exception.tsql

-- ----------------------------------------------------------------------------
-- CHECKPOINT statements
-- ----------------------------------------------------------------------------

-- CHECKPOINT ;
CHECKPOINT;
-- <- meta.statement.checkpoint.sql keyword.other.verb.admin.sql
--^^^^^^^^ meta.statement.checkpoint.sql
--        ^ - meta.statement
--^^^^^^^^ keyword.other.verb.admin.sql
--        ^ punctuation.terminator.statement.sql

-- CHECKPOINT <checkpoint duration> ;
CHECKPOINT 10;
-- <- meta.statement.checkpoint.sql keyword.other.verb.admin.sql
--^^^^^^^^^^^ meta.statement.checkpoint.sql
--           ^ - meta.statement
--^^^^^^^^ keyword.other.verb.admin.sql
--         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CLOSE statements
-- ----------------------------------------------------------------------------

-- CLOSE <cursor name>
CLOSE db_cursor
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^^ keyword.other
--    ^^^^^^^^^ meta.cursor-name
-- DEALLOCATE <cursor name>
DEALLOCATE db_cursor
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^^^^^^^ keyword.other
--         ^^^^^^^^^ meta.cursor-name
GO
-- <- keyword.control.flow.go.tsql
-------

-- CLOSE <cursor variable name> ;
CLOSE @c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^ meta.statement.cursor.sql
--      ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^ meta.cursor-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^ meta.cursor-name.sql variable.other.readwrite.sql
--      ^ punctuation.terminator.statement.sql

-- CLOSE GLOBAL <cursor name>
CLOSE GLOBAL c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^ meta.statement.cursor.sql
--            ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^^^ storage.modifier.tsql
--           ^ meta.cursor-name.sql
--            ^ punctuation.terminator.statement.sql

-- CLOSE SYMMETRIC KEY <key name> ;
CLOSE SYMMETRIC KEY k;
-- <- meta.statement.close.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.close.sql
--                   ^ - meta.statement
--^^^ keyword.other.verb.session.sql
--    ^^^^^^^^^ storage.modifier.tsql
--              ^^^ storage.type.tsql
--                  ^ meta.other-name.sql
--                   ^ punctuation.terminator.statement.sql

-- CLOSE ALL SYMMETRIC KEYS ;
CLOSE ALL SYMMETRIC KEYS;
-- <- meta.statement.close.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.close.sql
--                      ^ - meta.statement
--^^^ keyword.other.verb.session.sql
--    ^^^ storage.modifier.tsql
--        ^^^^^^^^^ storage.modifier.tsql
--                  ^^^^ storage.type.tsql
--                      ^ punctuation.terminator.statement.sql

-- CLOSE MASTER KEY ;
CLOSE MASTER KEY;
-- <- meta.statement.close.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^ meta.statement.close.sql
--              ^ - meta.statement
--^^^ keyword.other.verb.session.sql
--    ^^^^^^ storage.modifier.tsql
--           ^^^ storage.type.tsql
--              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- COMMIT statements
-- ----------------------------------------------------------------------------

-- COMMIT ;
COMMIT;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^ meta.statement.transaction.sql
--    ^ - meta.statement
--^^^^ keyword.other.verb.tcl.sql
--    ^ punctuation.terminator.statement.sql

-- COMMIT TRAN ;
COMMIT TRAN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^ meta.statement.transaction.sql
--         ^ - meta.statement
--^^^^ keyword.other.verb.tcl.sql
--     ^^^^ keyword.other.luw.sql
--         ^ punctuation.terminator.statement.sql

-- COMMIT TRANSACTION <tran name variable> ;
COMMIT TRANSACTION @t;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                   ^ - meta.statement
--^^^^ keyword.other.verb.tcl.sql
--     ^^^^^^^^^^^ keyword.other.luw.sql
--                 ^ meta.transaction-name.tsql variable.other.readwrite.sql punctuation.definition.variable.sql
--                  ^ meta.transaction-name.tsql variable.other.readwrite.sql
--                   ^ punctuation.terminator.statement.sql

-- COMMIT TRANSACTION <transaction name> WITH ( DELAYED_DURABILITY = ON ) ;
COMMIT TRANSACTION t WITH (DELAYED_DURABILITY = ON);
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql - meta.clause.with
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql meta.clause.with.sql
--                                                 ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.tcl.sql
--     ^^^^^^^^^^^ keyword.other.luw.sql
--                 ^ meta.transaction-name.tsql
--                   ^^^^ keyword.other.tsql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                            ^ keyword.operator.assignment.tsql
--                                              ^^ constant.language.boolean.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.terminator.statement.sql
-- COMMIT WITH ( DELAYED_DURABILITY = OFF ) ;
COMMIT WITH (DELAYED_DURABILITY = OFF);
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql - meta.clause.with
--^^^^^ meta.statement.transaction.sql - meta.clause.with
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql meta.clause.with.sql
--                                    ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.tcl.sql
--     ^^^^ keyword.other.tsql
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                              ^ keyword.operator.assignment.tsql
--                                ^^^ constant.language.boolean.sql
--                                   ^ punctuation.section.group.end.sql
--                                    ^ punctuation.terminator.statement.sql
-- COMMIT TRANSACTION <transaction name>
COMMIT
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^ meta.statement.transaction.sql
--^^^^ keyword.other.verb.tcl.sql
    TRANSACTION
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^ meta.statement.transaction.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
    t;
-- <- meta.statement.transaction.sql
--^^^ meta.statement.transaction.sql
--   ^ - meta.statement
--  ^ meta.transaction-name.tsql
--   ^ punctuation.terminator.statement.sql

-- COMMIT TRAN <open statement>
COMMIT TRAN
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^ meta.statement.transaction.sql
--^^^^ keyword.other.verb.tcl.sql
--     ^^^^ keyword.other.luw.sql
OPEN c;
-- <- meta.statement.transaction.sql meta.transaction-name.tsql
--^^^ meta.statement.transaction.sql
--   ^^ - meta.statement
--^^ meta.transaction-name.tsql
--   ^ meta.column-name.sql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE AGGREGATE statements
-- ----------------------------------------------------------------------------

-- CREATE AGGREGATE <aggregate name> ( @<param name> <input type> ) RETURNS <return type>
--   EXTERNAL NAME <assembly name> . <class name>
CREATE AGGREGATE dbo.a (@v int) RETURNS int EXTERNAL NAME asm.cls;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                    ^ meta.statement.create.sql meta.function.sql
--                     ^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                                               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ entity.name.function.sql
--                  ^ entity.name.function.sql punctuation.accessor.dot.sql
--                   ^ entity.name.function.sql
--                     ^ meta.group.sql punctuation.section.group.begin.sql
--                      ^ meta.group.sql variable.parameter.sql punctuation.definition.variable.tsql
--                       ^ meta.group.sql variable.parameter.sql
--                         ^^^ meta.group.sql storage.type.sql
--                            ^ meta.group.sql punctuation.section.group.end.sql
--                              ^^^^^^^ keyword.other.ddl.sql
--                                      ^^^ storage.type.sql
--                                          ^^^^^^^^ keyword.other.tsql
--                                                   ^^^^ keyword.other.tsql
--                                                        ^^^ meta.other-name.sql
--                                                           ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                                            ^^^ meta.other-name.sql
--                                                               ^ punctuation.terminator.statement.sql

-- CREATE AGGREGATE <aggregate name> ( @<param name> <input type> , @<param name> <input type> )
--   RETURNS <return type> EXTERNAL NAME <assembly name>
CREATE AGGREGATE a (@v nvarchar(4000), @d nvarchar(4)) RETURNS nvarchar(max) EXTERNAL NAME asm;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                                                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                                                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ meta.group.sql punctuation.section.group.begin.sql
--                  ^ meta.group.sql variable.parameter.sql punctuation.definition.variable.tsql
--                   ^ meta.group.sql variable.parameter.sql
--                     ^^^^^^^^ meta.group.sql storage.type.sql
--                             ^ meta.group.sql storage.type.sql punctuation.section.group.begin.tsql
--                              ^^^^ meta.group.sql storage.type.sql constant.numeric.sql
--                                  ^ meta.group.sql storage.type.sql punctuation.section.group.end.tsql
--                                   ^ meta.group.sql punctuation.separator.sequence.sql
--                                     ^ meta.group.sql variable.parameter.sql punctuation.definition.variable.tsql
--                                      ^ meta.group.sql variable.parameter.sql
--                                        ^^^^^^^^ meta.group.sql storage.type.sql
--                                                ^ meta.group.sql storage.type.sql punctuation.section.group.begin.tsql
--                                                 ^ meta.group.sql storage.type.sql constant.numeric.sql
--                                                  ^ meta.group.sql storage.type.sql punctuation.section.group.end.tsql
--                                                   ^ meta.group.sql punctuation.section.group.end.sql
--                                                     ^^^^^^^ keyword.other.ddl.sql
--                                                             ^^^^^^^^ storage.type.sql
--                                                                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                                                                      ^^^ storage.type.sql constant.language.max.sql
--                                                                         ^ storage.type.sql punctuation.section.group.end.tsql
--                                                                           ^^^^^^^^ keyword.other.tsql
--                                                                                    ^^^^ keyword.other.tsql
--                                                                                         ^^^ meta.other-name.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE ASSEMBLY statements
-- ----------------------------------------------------------------------------

-- CREATE ASSEMBLY <assembly name> AUTHORIZATION <owner name> FROM '<path>'
CREATE ASSEMBLY a AUTHORIZATION dbo FROM 'a.dll';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.assembly
--^^^^^ meta.statement.create.sql - meta.assembly
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.assembly.sql
--                                              ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
--                ^^^^^^^^^^^^^ storage.modifier.sql
--                              ^^^ meta.role-name.sql
--                                  ^^^^ keyword.other.ddl.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^^^^^ meta.string.sql string.quoted.single.sql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- CREATE ASSEMBLY <assembly name> FROM <assembly bits> , '<path>'
--   WITH PERMISSION_SET = SAFE
CREATE ASSEMBLY a FROM 0x4D5A, 'b.dll' WITH PERMISSION_SET = SAFE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.assembly
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.assembly
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.assembly.sql - meta.clause.with
--                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.assembly.sql meta.clause.with.sql
--                                                               ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
--                ^^^^ keyword.other.ddl.sql
--                     ^^ meta.number.integer.hexadecimal.tsql constant.numeric.base.tsql
--                       ^^^^ meta.number.integer.hexadecimal.tsql constant.numeric.value.tsql
--                           ^ punctuation.separator.sequence.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^^^^ keyword.other.sql
--                                          ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                         ^ keyword.operator.assignment.tsql
--                                                           ^^^^ string.unquoted.sql
--                                                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE ASSERTION statements
-- ----------------------------------------------------------------------------

-- CREATE ASSERTION <constraint name> CHECK ( <search condition> ) (no T-SQL statement)
CREATE ASSERTION a CHECK (1 = 1);
--     ^^^^^^^^^ - keyword.other.ddl
--               ^ - entity.name

-- ----------------------------------------------------------------------------
-- CREATE ASYMMETRIC KEY statements
-- ----------------------------------------------------------------------------

-- CREATE ASYMMETRIC KEY <asym key name> FROM FILE = '<path>' ;
CREATE ASYMMETRIC KEY k FROM FILE = 'k.snk';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.key
--                ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.key.sql
--                                         ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^ keyword.other.ddl.sql
--                    ^ entity.name.struct.other.sql
--                      ^^^^ keyword.other.ddl.sql
--                           ^^^^ storage.type.tsql
--                                ^ keyword.operator.assignment.tsql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^^^^^ meta.string.sql string.quoted.single.sql
--                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                         ^ punctuation.terminator.statement.sql

-- CREATE ASYMMETRIC KEY <asym key name> AUTHORIZATION <owner name> FROM PROVIDER <provider name>
CREATE ASYMMETRIC KEY k AUTHORIZATION dbo FROM PROVIDER p;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.key
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.key.sql
--                                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^ keyword.other.ddl.sql
--                    ^ entity.name.struct.other.sql
--                      ^^^^^^^^^^^^^ storage.modifier.sql
--                                    ^^^ meta.role-name.sql
--                                        ^^^^ keyword.other.ddl.sql
--                                             ^^^^^^^^ storage.type.tsql
--                                                      ^ meta.other-name.sql
--                                                       ^ punctuation.terminator.statement.sql

-- CREATE ASYMMETRIC KEY <asym key name> FROM FILE = '<path>' ENCRYPTION BY PASSWORD = '<password>'
CREATE ASYMMETRIC KEY k FROM FILE = 'k.snk' ENCRYPTION BY PASSWORD = 'p';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.key
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.key.sql
--                                                                      ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^^ keyword.other.ddl.sql
--                    ^ entity.name.struct.other.sql
--                      ^^^^ keyword.other.ddl.sql
--                           ^^^^ storage.type.tsql
--                                ^ keyword.operator.assignment.tsql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^^^^^ meta.string.sql string.quoted.single.sql
--                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^^^^^^^^^^ keyword.other.tsql
--                                                     ^^ keyword.other.tsql
--                                                        ^^^^^^^^ storage.type.tsql
--                                                                 ^ keyword.operator.assignment.tsql
--                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                    ^ meta.string.sql string.quoted.single.sql
--                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE CAST statements
-- ----------------------------------------------------------------------------

-- CREATE CAST ( <source data type> AS <target data type> ) WITH FUNCTION <function name> ( <data type> ) (no T-SQL statement)
CREATE CAST (int AS text) WITH FUNCTION f (int);
--     ^^^^ - keyword.other.ddl - meta.cast

-- ----------------------------------------------------------------------------
-- CREATE CERTIFICATE statements
-- ----------------------------------------------------------------------------

-- CREATE CERTIFICATE <certificate name> ENCRYPTION BY PASSWORD = '<password>'
--   WITH SUBJECT = '<subject>' ;
CREATE CERTIFICATE c ENCRYPTION BY PASSWORD = 'p' WITH SUBJECT = 's';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.certificate
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.certificate
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.certificate.sql - meta.clause.with
--                                                ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.certificate.sql meta.clause.with.sql
--                                                                  ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^^^^^^^^ keyword.other.tsql
--                              ^^ keyword.other.tsql
--                                 ^^^^^^^^ storage.type.tsql
--                                          ^ keyword.operator.assignment.tsql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                             ^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^^^^ keyword.other.sql
--                                                     ^^^^^^^ constant.language.with.tsql
--                                                             ^ keyword.operator.assignment.tsql
--                                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                ^ meta.string.sql string.quoted.single.sql
--                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- CREATE CERTIFICATE <certificate name> FROM EXECUTABLE FILE = '<path>' ;
CREATE CERTIFICATE c FROM EXECUTABLE FILE = 'c.dll';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.certificate
--^^^^^ meta.statement.create.sql - meta.certificate
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.certificate.sql
--                                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^^ keyword.other.ddl.sql
--                        ^^^^^^^^^^ storage.modifier.tsql
--                                   ^^^^ storage.type.tsql
--                                        ^ keyword.operator.assignment.tsql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                           ^^^^^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                 ^ punctuation.terminator.statement.sql

-- CREATE CERTIFICATE <certificate name> FROM ASSEMBLY <assembly name> ;
CREATE CERTIFICATE c FROM ASSEMBLY a;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.certificate
--^^^^^ meta.statement.create.sql - meta.certificate
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.certificate.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^^ keyword.other.ddl.sql
--                        ^^^^^^^^ storage.type.tsql
--                                 ^ meta.other-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- CREATE CERTIFICATE <certificate name> AUTHORIZATION <user name> FROM FILE = '<path>'
CREATE CERTIFICATE c AUTHORIZATION dbo FROM FILE = 'c.cer';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.certificate
--^^^^^ meta.statement.create.sql - meta.certificate
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.certificate.sql
--                                                        ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^ keyword.other.ddl.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^^^^^^^^^^^ storage.modifier.sql
--                                 ^^^ meta.role-name.sql
--                                     ^^^^ keyword.other.ddl.sql
--                                          ^^^^ storage.type.tsql
--                                               ^ keyword.operator.assignment.tsql
--                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                  ^^^^^ meta.string.sql string.quoted.single.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- CREATE CHARACTER SET <character set name> (no T-SQL statement)
CREATE CHARACTER SET x;
--     ^^^^^^^^^^^^^ - keyword.other.ddl - meta.character-set
--                   ^ - meta.other-name - entity.name - meta.character-set

-- ----------------------------------------------------------------------------
-- CREATE COLLATION statements
-- ----------------------------------------------------------------------------

-- CREATE COLLATION <collation name> FROM <existing collation name> (no T-SQL statement)
CREATE COLLATION c FROM "C";
--     ^^^^^^^^^ - keyword.other.ddl - meta.collation
--               ^ - meta.collation - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE CONVERSION statements
-- ----------------------------------------------------------------------------

-- CREATE CONVERSION <conversion name> (no T-SQL statement)
CREATE CONVERSION x;
--     ^^^^^^^^^^ - keyword.other.ddl
--                ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE CREDENTIAL statements
-- ----------------------------------------------------------------------------

-- CREATE CREDENTIAL <credential name> WITH IDENTITY = '<identity name>' , SECRET = '<secret>' ;
CREATE CREDENTIAL c WITH IDENTITY = 'i', SECRET = 's';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                   ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^ entity.name.struct.other.sql
--                  ^^^^ keyword.other.sql
--                       ^^^^^^^^ constant.language.with.tsql
--                                ^ keyword.operator.assignment.tsql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^^^^ constant.language.with.tsql
--                                              ^ keyword.operator.assignment.tsql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                 ^ meta.string.sql string.quoted.single.sql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE DOMAIN statements
-- ----------------------------------------------------------------------------

-- CREATE DOMAIN <domain name> AS <data type> (no T-SQL statement)
CREATE DOMAIN d AS int;
--     ^^^^^^ - keyword.other.ddl - meta.domain
--            ^ - meta.domain - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE FULLTEXT CATALOG statements
-- ----------------------------------------------------------------------------

-- CREATE FULLTEXT CATALOG <catalog name> AS DEFAULT ;
CREATE FULLTEXT CATALOG ftc AS DEFAULT;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.catalog
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.catalog
--              ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.catalog.sql
--                                    ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^ keyword.other.ddl.sql
--                      ^^^ entity.name.struct.other.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^^ keyword.other.ddl.sql
--                                    ^ punctuation.terminator.statement.sql

-- CREATE FULLTEXT CATALOG <catalog name> AS DEFAULT AUTHORIZATION <owner name>
CREATE FULLTEXT CATALOG ftc AS DEFAULT AUTHORIZATION dbo;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.catalog
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.catalog
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.catalog.sql
--                                                      ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^ keyword.other.ddl.sql
--                      ^^^ entity.name.struct.other.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^^^^^ keyword.other.ddl.sql
--                                     ^^^^^^^^^^^^^ storage.modifier.sql
--                                                   ^^^ meta.role-name.sql
--                                                      ^ punctuation.terminator.statement.sql

-- CREATE FULLTEXT CATALOG <catalog name> WITH <catalog option>
CREATE FULLTEXT CATALOG ftc WITH ACCENT_SENSITIVITY = ON;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.catalog
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with - meta.catalog
--              ^^^^^^^^^^^^ meta.statement.create.sql meta.catalog.sql - meta.clause.with
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.catalog.sql meta.clause.with.sql
--                                                      ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^ keyword.other.ddl.sql
--                      ^^^ entity.name.struct.other.sql
--                          ^^^^ keyword.other.sql
--                               ^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                  ^ keyword.operator.assignment.tsql
--                                                    ^^ constant.language.boolean.sql
--                                                      ^ punctuation.terminator.statement.sql

-- CREATE FULLTEXT CATALOG <catalog name> WITH <catalog option> AS DEFAULT
CREATE FULLTEXT CATALOG ftc WITH ACCENT_SENSITIVITY = OFF AS DEFAULT;
--              ^^^^^^^^^^^^ meta.statement.create.sql meta.catalog.sql - meta.clause.with
--                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.catalog.sql meta.clause.with.sql
--                                                        ^^^^^^^^^^ meta.statement.create.sql meta.catalog.sql - meta.clause.with
--                                                                  ^ - meta.statement
--                                                        ^^ keyword.operator.assignment.as.sql
--                                                           ^^^^^^^ keyword.other.ddl.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- CREATE FULLTEXT CATALOG <catalog name> ON FILEGROUP <filegroup> IN PATH '<rootpath>'
--   AUTHORIZATION <owner name>
CREATE FULLTEXT CATALOG ftc ON FILEGROUP fg IN PATH 'c:\x' AUTHORIZATION dbo;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.catalog
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.catalog
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.catalog.sql
--                                                                          ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^^^^ keyword.other.ddl.sql
--                      ^^^ entity.name.struct.other.sql
--                          ^^ keyword.other.tsql
--                             ^^^^^^^^^ keyword.other.tsql
--                                       ^^ meta.filegroup-name.tsql
--                                          ^^ keyword.other.tsql
--                                             ^^^^ keyword.other.tsql
--                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                   ^^^^ meta.string.sql string.quoted.single.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                         ^^^^^^^^^^^^^ storage.modifier.sql
--                                                                       ^^^ meta.role-name.sql
--                                                                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE FUNCTION statements
-- ----------------------------------------------------------------------------

-- CREATE FUNCTION <schema name> . <function name> ( <function parameter> AS <data type> )
--   RETURNS TABLE AS RETURN ( <select statement> )
CREATE FUNCTION dbo.fn_GetAllEmployeeOfADepartment(@DeptID AS INT)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.group
--                                                ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^ entity.name.function.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ entity.name.function.sql
--                                                ^ punctuation.section.group.begin.sql
--                                                 ^^^^^^^ variable.parameter.sql
--                                                         ^^ keyword.operator.assignment.as.sql
--                                                            ^^^ storage.type.sql
--                                                               ^ punctuation.section.group.end.sql
RETURNS TABLE
-- <- meta.statement.create.sql meta.function.sql keyword.other.ddl.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--^^^^^ keyword.other.ddl.sql
--      ^^^^^ storage.type.sql
AS
-- <- meta.statement.create.sql keyword.operator.assignment.as.sql
RETURN
-- <- meta.statement.create.sql
--^^^^ meta.statement.create.sql
-- ^^^ keyword.control.flow.return
   (
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql
-- ^ punctuation.section.group.begin.sql
   SELECT * FROM Employee E
-- <- meta.statement.create.sql
--^ meta.statement.create.sql - meta.statement.select
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^ keyword.other.verb.dml.sql
--        ^ constant.other.wildcard.asterisk.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^^^^^ meta.table-name.sql
--                        ^ meta.alias.table.sql
   WHERE E.DepartmentID = @DeptID
-- <- meta.statement.create.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql meta.statement.select.sql
-- ^^^^^ keyword.other.dml.sql
--       ^ meta.column-name.sql
--        ^ meta.column-name.sql punctuation.accessor.dot.sql
--         ^^^^^^^^^^^^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                         ^^^^^^ variable.other.readwrite.sql
   )
-- <- meta.statement.create.sql meta.group.sql meta.statement.select.sql
--^ meta.statement.create.sql meta.group.sql meta.statement.select.sql
-- ^ meta.statement.create.sql - meta.statement.select
-- ^ punctuation.section.group.end.sql
GO
-- <- keyword.control.flow.go.tsql

-- CREATE FUNCTION <function name> ( ) RETURNS <local variable> (incomplete)
CREATE FUNCTION foo() RETURNS @MyType
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^^^ meta.statement.create.sql meta.function.identifier.sql - meta.function.parameters
--                 ^^ meta.statement.create.sql meta.function.parameters.sql - meta.function.identifier
--                   ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^^^ keyword.other.ddl.sql
--                            ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--                             ^^^^^^ variable.other.readwrite.declaration.tsql

-- CREATE FUNCTION <function name> ( ) RETURNS <data type> (invalid name with @)
CREATE FUNCTION foo() RETURNS My@TypeName
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^^ meta.group.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^^^ keyword.other.ddl.sql
--                            ^^ support.type.sql - variable
--                              ^^^^^^^^^ support.type.sql variable.other.readwrite.sql

-- CREATE FUNCTION <schema name> . <function name> ( <function parameter> READONLY )
--   RETURNS TABLE RETURN <select statement>
CREATE FUNCTION dbo.select_something (@input some_type READONLY) RETURNS TABLE
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                                  ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                                                              ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^ entity.name.function.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^^^^^^^ entity.name.function.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^ variable.parameter.sql punctuation.definition.variable.tsql
--                                     ^^^^^ variable.parameter.sql
--                                           ^^^^^^^^^ support.type.sql
--                                                     ^^^^^^^^ storage.modifier.tsql
--                                                             ^ punctuation.section.group.end.sql
--                                                               ^^^^^^^ keyword.other.ddl.sql
--                                                                       ^^^^^ storage.type.sql
    RETURN SELECT * FROM @input
-- <- meta.statement.create.sql meta.function.sql - meta.function.body
--^^ meta.statement.create.sql meta.function.sql - meta.function.body
--  ^^^^^^^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--         ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--  ^^^^^^ keyword.control.flow.return.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ constant.other.wildcard.asterisk.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                        ^^^^^ meta.table-name.sql variable.other.readwrite.sql
;
-- <- meta.statement.create.sql punctuation.terminator.statement.sql


-- CREATE FUNCTION <schema name> . <function name> ( <function parameter> , <function parameter> )
--   RETURNS TABLE RETURN <select statement>
CREATE FUNCTION dbo.select_something_else (@input int, @another_input char(2)) RETURNS TABLE
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                                       ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                                                                            ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.parameters
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^ entity.name.function.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^^^^^^^^^^^^ entity.name.function.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^ variable.parameter.sql punctuation.definition.variable.tsql
--                                          ^^^^^ variable.parameter.sql
--                                                ^^^ storage.type.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^ variable.parameter.sql punctuation.definition.variable.tsql
--                                                      ^^^^^^^^^^^^^ variable.parameter.sql
--                                                                    ^^^^ storage.type.sql
--                                                                        ^ storage.type.sql punctuation.section.group.begin.tsql
--                                                                         ^ storage.type.sql constant.numeric.sql
--                                                                          ^ storage.type.sql punctuation.section.group.end.tsql
--                                                                           ^ punctuation.section.group.end.sql
--                                                                             ^^^^^^^ keyword.other.ddl.sql
--                                                                                     ^^^^^ storage.type.sql
    RETURN SELECT @input, @another_input
-- <- meta.statement.create.sql meta.function.sql - meta.function.body
--^^ meta.statement.create.sql meta.function.sql - meta.function.body
--  ^^^^^^^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--  ^^^^^^ keyword.control.flow.return.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                 ^^^^^ variable.other.readwrite.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                         ^^^^^^^^^^^^^ variable.other.readwrite.sql
;
-- <- meta.statement.create.sql punctuation.terminator.statement.sql

-- SELECT * FROM <table name> <table alias> CROSS APPLY <function call> AS <table alias>
SELECT * FROM Department D
-- <- meta.statement.create.sql meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ meta.table-name.sql
--                       ^ meta.alias.table.sql
CROSS APPLY dbo.fn_GetAllEmployeeOfADepartment(D.DepartmentID) AS func_call_results_table
-- <- meta.statement.create.sql meta.function.body.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^ support.function.sql
--             ^ support.function.sql punctuation.accessor.dot.sql
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ support.function.sql
--                                            ^ punctuation.section.arguments.begin.sql
--                                             ^ meta.column-name.sql
--                                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                               ^^^^^^^^^^^^ meta.column-name.sql
--                                                           ^ punctuation.section.arguments.end.sql
--                                                             ^^ keyword.operator.assignment.as.sql
--                                                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.alias.table.sql
GO
-- <- keyword.control.flow.go.tsql

-- CREATE FUNCTION <function name> ( <function parameter> ) RETURNS TABLE AS RETURN ( <query> )
CREATE FUNCTION f (@x INT) RETURNS TABLE AS RETURN (SELECT @x AS x)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                ^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                        ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.body - meta.function.parameters
--                                          ^^^^^^^^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--                                                  ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                                                ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql punctuation.definition.variable.tsql
--                  ^ variable.parameter.sql
--                    ^^^ storage.type.sql
--                       ^ punctuation.section.group.end.sql
--                         ^^^^^^^ keyword.other.ddl.sql
--                                 ^^^^^ storage.type.sql
--                                       ^^ keyword.operator.assignment.as.sql
--                                          ^^^^^^ keyword.control.flow.return.sql
--                                                 ^ punctuation.section.group.begin.sql
--                                                  ^^^^^^ keyword.other.verb.dml.sql
--                                                         ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                          ^ variable.other.readwrite.sql
--                                                            ^^ keyword.operator.assignment.as.sql
--                                                               ^ meta.alias.column.sql
--                                                                ^ punctuation.section.group.end.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE FUNCTION <schema name> . <function name> ( <function parameter> ) RETURNS <data type>
--   AS BEGIN RETURN <expression> END
CREATE FUNCTION dbo.f (@a INT) RETURNS INT AS BEGIN RETURN @a END
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--              ^^^^^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                   ^ meta.statement.create.sql meta.function.sql - meta.block
--                    ^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                            ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--                                            ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^ entity.name.function.sql punctuation.accessor.dot.sql
--                  ^ entity.name.function.sql
--                    ^ punctuation.section.group.begin.sql
--                     ^ variable.parameter.sql punctuation.definition.variable.tsql
--                      ^ variable.parameter.sql
--                        ^^^ storage.type.sql
--                           ^ punctuation.section.group.end.sql
--                             ^^^^^^^ keyword.other.ddl.sql
--                                     ^^^ storage.type.sql
--                                         ^^ keyword.operator.assignment.as.sql
--                                            ^^^^^ keyword.control.flow.begin.sql
--                                                  ^^^^^^ keyword.control.flow.return.sql
--                                                         ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                          ^ variable.other.readwrite.sql
--                                                            ^^^ keyword.control.flow.end.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE OR ALTER FUNCTION <function name> ( ) RETURNS <data type> AS BEGIN RETURN <expression> END
CREATE OR ALTER FUNCTION f () RETURNS INT AS BEGIN RETURN 1 END
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.function - meta.block
--              ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--                       ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--                        ^ meta.statement.create.sql meta.function.sql - meta.block
--                         ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                           ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block
--                                           ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^ keyword.other.verb.ddl.sql
--              ^^^^^^^^ keyword.other.ddl.sql
--                       ^ entity.name.function.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^^^ keyword.other.ddl.sql
--                                    ^^^ storage.type.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^^^^^ keyword.control.flow.begin.sql
--                                                 ^^^^^^ keyword.control.flow.return.sql
--                                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                          ^^^ keyword.control.flow.end.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE FUNCTION <function name> ( <parameter name> <data type> = <default>
--   , <parameter name> <data type> NULL
--   , <parameter name> AS <type schema name> . <data type> READONLY )
--   RETURNS <data type> AS BEGIN RETURN <expression> END
CREATE FUNCTION f (@a INT = 0, @b INT NULL, @c AS dbo.tt READONLY) RETURNS INT AS BEGIN RETURN 1 END
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--               ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters
--                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                                                                ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.body - meta.function.parameters
--                                                                                ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ variable.parameter.sql punctuation.definition.variable.tsql
--                  ^ variable.parameter.sql
--                    ^^^ storage.type.sql
--                        ^ keyword.operator.assignment.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ variable.parameter.sql punctuation.definition.variable.tsql
--                              ^ variable.parameter.sql
--                                ^^^ storage.type.sql
--                                    ^^^^ constant.language.null.sql
--                                        ^ punctuation.separator.sequence.sql
--                                          ^ variable.parameter.sql punctuation.definition.variable.tsql
--                                           ^ variable.parameter.sql
--                                             ^^ keyword.operator.assignment.as.sql
--                                                ^^^ support.type.sql
--                                                   ^ support.type.sql punctuation.accessor.dot.sql
--                                                    ^^ support.type.sql
--                                                       ^^^^^^^^ storage.modifier.tsql
--                                                               ^ punctuation.section.group.end.sql
--                                                                 ^^^^^^^ keyword.other.ddl.sql
--                                                                         ^^^ storage.type.sql
--                                                                             ^^ keyword.operator.assignment.as.sql
--                                                                                ^^^^^ keyword.control.flow.begin.sql
--                                                                                      ^^^^^^ keyword.control.flow.return.sql
--                                                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                               ^^^ keyword.control.flow.end.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement
-- CREATE FUNCTION <function name> ( ) RETURNS <return variable> TABLE ( <column definition> )
--   WITH SCHEMABINDING AS BEGIN RETURN END
CREATE FUNCTION f () RETURNS @t TABLE (a INT) WITH SCHEMABINDING AS BEGIN RETURN END
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function - meta.block
--^^^^^ meta.statement.create.sql - meta.function - meta.block
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier
--              ^ meta.statement.create.sql meta.function.identifier.sql - meta.block
--               ^ meta.statement.create.sql meta.function.sql - meta.block - meta.function.identifier - meta.function.parameters
--                ^^ meta.statement.create.sql meta.function.parameters.sql - meta.block
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.clause.with - meta.function.parameters
--                                            ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql meta.clause.with.sql - meta.block
--                                                               ^^^ meta.statement.create.sql meta.function.sql - meta.block - meta.clause.with - meta.function.body
--                                                                  ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.block.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ punctuation.section.group.begin.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^^ keyword.other.ddl.sql
--                           ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--                            ^ variable.other.readwrite.declaration.tsql
--                              ^^^^^ storage.type.sql
--                                    ^ punctuation.section.group.begin.sql
--                                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                                       ^^^ storage.type.sql
--                                          ^ punctuation.section.group.end.sql
--                                            ^^^^ keyword.other.tsql
--                                                 ^^^^^^^^^^^^^ constant.language.with.tsql
--                                                               ^^ keyword.operator.assignment.as.sql
--                                                                  ^^^^^ keyword.control.flow.begin.sql
--                                                                        ^^^^^^ keyword.control.flow.return.sql
--                                                                               ^^^ keyword.control.flow.end.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE FUNCTION <function name> ( <parameter> ) RETURNS <data type>
--   AS EXTERNAL NAME <assembly name> . <class name> . <method name> ;
CREATE FUNCTION f (@a int) RETURNS int AS EXTERNAL NAME a.c.m;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^ meta.statement.create.sql meta.function.sql
--              ^ meta.statement.create.sql meta.function.identifier.sql
--               ^ meta.statement.create.sql meta.function.sql
--                ^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                        ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--                                        ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.function.sql
--                ^ meta.group.sql punctuation.section.group.begin.sql
--                 ^ meta.group.sql variable.parameter.sql punctuation.definition.variable.tsql
--                  ^ meta.group.sql variable.parameter.sql
--                    ^^^ meta.group.sql storage.type.sql
--                       ^ meta.group.sql punctuation.section.group.end.sql
--                         ^^^^^^^ keyword.other.ddl.sql
--                                 ^^^ storage.type.sql
--                                     ^^ keyword.operator.assignment.as.sql
--                                        ^^^^^^^^ keyword.other.tsql
--                                                 ^^^^ keyword.other.tsql
--                                                      ^ meta.other-name.sql
--                                                       ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                                        ^ meta.other-name.sql
--                                                         ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                                          ^ meta.other-name.sql
--                                                           ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ----------------------------------------------------------------------------
-- CREATE GROUP statements
-- ----------------------------------------------------------------------------

-- CREATE GROUP <group name> (no T-SQL statement)
CREATE GROUP x;
--     ^^^^^ - keyword.other.ddl
--           ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

-- CREATE NONCLUSTERED INDEX <index name> ON <object> ( <column name> )
--   INCLUDE ( <column name> [ , ... ] ) WHERE <filter predicate>
CREATE NONCLUSTERED INDEX IX_Address_PostalCode
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ keyword.other.ddl.sql
--                        ^^^^^^^^^^^^^^^^^^^^^ entity.name.struct.index.sql
ON Person.Address (PostalCode)
-- <- meta.statement.create.sql meta.index.sql keyword.other
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^^^^^^^^^^^^ meta.table-name
--                ^ punctuation.section.group.begin
--                 ^^^^^^^^^^ meta.column-name
--                           ^ punctuation.section.group.end
INCLUDE (AddressLine1, AddressLine2, City, StateProvinceID)
-- <- meta.statement.create.sql meta.index.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^^ keyword.other - meta.function-call - support.function
--      ^ punctuation.section.group.begin
--       ^^^^^^^^^^^^ meta.column-name
--                   ^ punctuation.separator.sequence
--                     ^^^^^^^^^^^^ meta.column-name.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^ meta.column-name.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                        ^ punctuation.section.group.end.sql
WHERE CountryCode = 'FR'
-- <- meta.statement.create.sql meta.index.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--^^^ keyword.other.dml.sql
--    ^^^^^^^^^^^ meta.column-name.sql
--                ^ keyword.operator.comparison.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql

-- <block comment> ::= /* ... */
  /**/
-- <- meta.statement.create.sql meta.index.sql
--^^^^ comment.block - comment.block.documentation
--^^ punctuation.definition.comment.begin
--  ^^ punctuation.definition.comment.end

-- <documentation comment> ::= /** ... */
  /***/
-- <- meta.statement.create.sql meta.index.sql
--^^^ comment.block.documentation punctuation.definition.comment.begin
--   ^^ comment.block.documentation punctuation.definition.comment.end

-- <documentation comment> ::= /** ... */
  /****/
-- <- meta.statement.create.sql meta.index.sql
--^^^^ comment.block.documentation punctuation.definition.comment.begin
--    ^^ comment.block.documentation punctuation.definition.comment.end

-- <documentation comment> ::= /** <comment line> ... */
  /***
   ***
-- ^ comment.block.documentation punctuation.definition.comment
    ^^ - punctuation
   ***/
-- ^^^^ comment.block.documentation punctuation.definition.comment.end

-- CREATE CLUSTERED INDEX <index name> ON <object> ( <column name> , <column name> ) ;
CREATE CLUSTERED INDEX ix_some_table_some_field_another_field ON dbo.some_table (some_field, another_field);
-- <- meta.statement.create.sql - meta.index
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                                                                         ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^ meta.index.sql keyword.other.ddl.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.index.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ entity.name.struct.index.sql
--                                                            ^^ keyword.other.sql
--                                                               ^^^^^^^^^^^^^^ meta.table-name.sql
--                                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
--                                                                              ^ punctuation.section.group.begin.sql
--                                                                               ^^^^^^^^^^ meta.column-name.sql
--                                                                                         ^ punctuation.separator.sequence.sql
--                                                                                           ^^^^^^^^^^^^^ meta.column-name.sql
--                                                                                                        ^ punctuation.section.group.end.sql
--                                                                                                         ^ punctuation.terminator.statement.sql

-- CREATE NONCLUSTERED INDEX <index name> ON <object> ( <column name> )
--   INCLUDE ( <column name> ) WHERE <filter predicate>
CREATE NONCLUSTERED INDEX i ON t (a) INCLUDE (b) WHERE a > 0
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ keyword.other.ddl.sql
--                        ^ entity.name.struct.index.sql
--                          ^^ keyword.other.sql
--                             ^ meta.table-name.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^ meta.column-name.sql
--                                 ^ punctuation.section.group.end.sql
--                                   ^^^^^^^ keyword.other.sql
--                                           ^ punctuation.section.group.begin.sql
--                                            ^ meta.column-name.sql
--                                             ^ punctuation.section.group.end.sql
--                                               ^^^^^ keyword.other.dml.sql
--                                                     ^ meta.column-name.sql
--                                                       ^ keyword.operator.comparison.sql
--                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE INDEX <index name> ON <object> ( <column name> ) ;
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

-- CREATE UNIQUE CLUSTERED INDEX <index name> ON <object> ( <column name> DESC )
--   WITH ( <relational index option> , <relational index option> ) ON <filegroup> ;
CREATE UNIQUE CLUSTERED INDEX i ON t (a DESC) WITH (FILLFACTOR = 80, ONLINE = ON) ON [PRIMARY];
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--                      ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.clause.with.sql
--                                                                               ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^^^ keyword.other.ddl.sql
--                      ^^^^^ meta.index.sql keyword.other.ddl.sql
--                            ^ meta.index.sql entity.name.struct.index.sql
--                              ^^ meta.index.sql keyword.other.sql
--                                 ^ meta.index.sql meta.table-name.sql
--                                   ^ meta.index.sql punctuation.section.group.begin.sql
--                                    ^ meta.index.sql meta.column-name.sql
--                                      ^^^^ meta.index.sql keyword.other.order.sql
--                                          ^ meta.index.sql punctuation.section.group.end.sql
--                                            ^^^^ meta.index.sql keyword.other.dml.sql
--                                                 ^ meta.index.sql punctuation.section.group.begin.sql
--                                                  ^^^^^^^^^^ meta.index.sql constant.language.with.tsql
--                                                             ^ meta.index.sql keyword.operator.assignment.tsql
--                                                               ^^ meta.index.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^ meta.index.sql punctuation.separator.sequence.sql
--                                                                   ^^^^^^ meta.index.sql constant.language.with.tsql
--                                                                          ^ meta.index.sql keyword.operator.assignment.tsql
--                                                                            ^^ meta.index.sql constant.language.boolean.sql
--                                                                              ^ meta.index.sql punctuation.section.group.end.sql
--                                                                                ^^ meta.index.sql keyword.other.tsql
--                                                                                   ^ meta.index.sql meta.filegroup-name.tsql punctuation.definition.identifier.begin.sql
--                                                                                    ^^^^^^^ meta.index.sql meta.filegroup-name.tsql
--                                                                                           ^ meta.index.sql meta.filegroup-name.tsql punctuation.definition.identifier.end.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <object> ( <column name> ) WITH ( <relational index option> )
--   ON <filegroup> ;  (line breaks)
CREATE INDEX i ON t (a) WITH
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.index
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.clause.with
--                      ^^^^^ meta.statement.create.sql meta.index.sql meta.clause.with.sql
--                      ^^^^ meta.index.sql keyword.other.dml.sql
    (ONLINE = ON) ON [PRIMARY];
-- <- meta.statement.create.sql meta.index.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.clause.with.sql
--               ^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql - meta.clause.with
--                            ^ - meta.statement
--  ^ meta.index.sql punctuation.section.group.begin.sql
--   ^^^^^^ meta.index.sql constant.language.with.tsql
--          ^ meta.index.sql keyword.operator.assignment.tsql
--            ^^ meta.index.sql constant.language.boolean.sql
--              ^ meta.index.sql punctuation.section.group.end.sql
--                ^^ meta.index.sql keyword.other.tsql
--                   ^ meta.index.sql meta.filegroup-name.tsql punctuation.definition.identifier.begin.sql
--                    ^^^^^^^ meta.index.sql meta.filegroup-name.tsql
--                           ^ meta.index.sql meta.filegroup-name.tsql punctuation.definition.identifier.end.sql
--                            ^ punctuation.terminator.statement.sql

-- CREATE INDEX <index name> ON <object> ( <column name> ) INCLUDE ( <column name> )
--   WITH ( <relational index option> ) ON <partition scheme name> ( <column name> ) ;
CREATE INDEX i ON t (a) INCLUDE (b) WITH (ONLINE = ON) ON ps (a);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^ meta.statement.create.sql - meta.index
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                  ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql meta.clause.with.sql
--                                                    ^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                              ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ meta.index.sql keyword.other.ddl.sql
--           ^ meta.index.sql entity.name.struct.index.sql
--             ^^ meta.index.sql keyword.other.sql
--                ^ meta.index.sql meta.table-name.sql
--                  ^ meta.index.sql punctuation.section.group.begin.sql
--                   ^ meta.index.sql meta.column-name.sql
--                    ^ meta.index.sql punctuation.section.group.end.sql
--                      ^^^^^^^ meta.index.sql keyword.other.sql
--                              ^ meta.index.sql punctuation.section.group.begin.sql
--                               ^ meta.index.sql meta.column-name.sql
--                                ^ meta.index.sql punctuation.section.group.end.sql
--                                  ^^^^ meta.index.sql keyword.other.dml.sql
--                                       ^ meta.index.sql punctuation.section.group.begin.sql
--                                        ^^^^^^ meta.index.sql constant.language.with.tsql
--                                               ^ meta.index.sql keyword.operator.assignment.tsql
--                                                 ^^ meta.index.sql constant.language.boolean.sql
--                                                   ^ meta.index.sql punctuation.section.group.end.sql
--                                                     ^^ meta.index.sql keyword.other.tsql
--                                                        ^^ meta.index.sql meta.filegroup-name.tsql
--                                                           ^ meta.index.sql punctuation.section.group.begin.sql
--                                                            ^ meta.index.sql meta.column-name.sql
--                                                             ^ meta.index.sql punctuation.section.group.end.sql
--                                                              ^ punctuation.terminator.statement.sql

-- CREATE NONCLUSTERED COLUMNSTORE INDEX <index name> ON <table name> ( <column name> ) ;
CREATE NONCLUSTERED COLUMNSTORE INDEX ix ON dbo.t (a);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--                              ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                                   ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^^ keyword.other.ddl.sql
--                              ^^^^^ meta.index.sql keyword.other.ddl.sql
--                                    ^^ meta.index.sql entity.name.struct.index.sql
--                                       ^^ meta.index.sql keyword.other.sql
--                                          ^^^ meta.index.sql meta.table-name.sql
--                                             ^ meta.index.sql meta.table-name.sql punctuation.accessor.dot.sql
--                                              ^ meta.index.sql meta.table-name.sql
--                                                ^ meta.index.sql punctuation.section.group.begin.sql
--                                                 ^ meta.index.sql meta.column-name.sql
--                                                  ^ meta.index.sql punctuation.section.group.end.sql
--                                                   ^ punctuation.terminator.statement.sql

-- CREATE PRIMARY XML INDEX <index name> ON <table name> ( <xml column name> ) ;
CREATE PRIMARY XML INDEX ix ON t (x);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.index
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--                 ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^ keyword.other.ddl.sql
--                 ^^^^^ meta.index.sql keyword.other.ddl.sql
--                       ^^ meta.index.sql entity.name.struct.index.sql
--                          ^^ meta.index.sql keyword.other.sql
--                             ^ meta.index.sql meta.table-name.sql
--                               ^ meta.index.sql punctuation.section.group.begin.sql
--                                ^ meta.index.sql meta.column-name.sql
--                                 ^ meta.index.sql punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE LANGUAGE statements
-- ----------------------------------------------------------------------------

-- CREATE LANGUAGE <language name> (no T-SQL statement)
CREATE LANGUAGE x;
--     ^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE LOGIN statements
-- ----------------------------------------------------------------------------

-- CREATE LOGIN <login name> WITH PASSWORD = '<password>' MUST_CHANGE , <option> = <value> ;
CREATE LOGIN l WITH PASSWORD = 'p' MUST_CHANGE, CHECK_EXPIRATION = ON;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^ meta.statement.create.sql meta.role.sql
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.role.sql
--             ^^^^ keyword.other.sql
--                  ^^^^^^^^ constant.language.with.tsql
--                           ^ keyword.operator.assignment.tsql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^^^^^^^^^^^ constant.language.with.tsql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                               ^ keyword.operator.assignment.tsql
--                                                                 ^^ constant.language.boolean.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- CREATE LOGIN <login name> FROM WINDOWS ;
CREATE LOGIN [dom\u] FROM WINDOWS;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.role.sql punctuation.definition.identifier.begin.sql
--            ^^^^^ entity.name.role.sql
--                 ^ entity.name.role.sql punctuation.definition.identifier.end.sql
--                   ^^^^ keyword.other.ddl.sql
--                        ^^^^^^^ storage.type.tsql
--                               ^ punctuation.terminator.statement.sql

-- CREATE LOGIN <login name> FROM CERTIFICATE <certificate name> ;
CREATE LOGIN l FROM CERTIFICATE c;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.role.sql
--             ^^^^ keyword.other.ddl.sql
--                  ^^^^^^^^^^^ storage.type.tsql
--                              ^ meta.other-name.sql
--                               ^ punctuation.terminator.statement.sql

-- CREATE LOGIN <login name> WITH PASSWORD = '<password>' (without terminator)
CREATE LOGIN l WITH PASSWORD = 'p'
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^ meta.statement.create.sql meta.role.sql
--             ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.role.sql
--             ^^^^ keyword.other.sql
--                  ^^^^^^^^ constant.language.with.tsql
--                           ^ keyword.operator.assignment.tsql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.role
--^^^^^^ meta.statement.select.sql - meta.role
--      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE MASTER KEY statements
-- ----------------------------------------------------------------------------

-- CREATE MASTER KEY ENCRYPTION BY PASSWORD = '<password>' ;
CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'p';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^^^ meta.statement.create.sql - meta.key
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.key.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other.ddl.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^ keyword.other.tsql
--                           ^^ keyword.other.tsql
--                              ^^^^^^^^ storage.type.tsql
--                                       ^ keyword.operator.assignment.tsql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                          ^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE MEMBER statements
-- ----------------------------------------------------------------------------

-- CREATE MEMBER <member name> (no T-SQL statement)
CREATE MEMBER x;
--     ^^^^^^ - keyword.other.ddl
--            ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE OPERATOR statements
-- ----------------------------------------------------------------------------

-- CREATE OPERATOR <operator name> (no T-SQL statement)
CREATE OPERATOR x;
--     ^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE PARTITION FUNCTION statements
-- ----------------------------------------------------------------------------

-- CREATE PARTITION FUNCTION <partition function name> ( <input parameter type> )
--   AS RANGE LEFT FOR VALUES ( <boundary value> , ... ) ;
CREATE PARTITION FUNCTION pf (int) AS RANGE LEFT FOR VALUES (1, 100);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.partition-function
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.partition-function
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.partition-function.sql
--                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^^^^ keyword.other.ddl.sql
--                        ^^ entity.name.struct.other.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^ storage.type.sql
--                               ^ punctuation.section.group.end.sql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^^^^^ keyword.other.ddl.tsql
--                                          ^^^^ storage.modifier.tsql
--                                               ^^^ keyword.other.ddl.tsql
--                                                   ^^^^^^ keyword.other.ddl.tsql
--                                                          ^ punctuation.section.group.begin.sql
--                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                            ^ punctuation.separator.sequence.sql
--                                                              ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                 ^ punctuation.section.group.end.sql
--                                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE PARTITION SCHEME statements
-- ----------------------------------------------------------------------------

-- CREATE PARTITION SCHEME <partition scheme name> AS PARTITION <partition function name>
--   TO ( [ PRIMARY ] , <file group name> ) ;
CREATE PARTITION SCHEME ps AS PARTITION pf TO ([PRIMARY], fg2);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.partition-scheme
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.partition-scheme
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.partition-scheme.sql
--                                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^^ keyword.other.ddl.sql
--                      ^^ entity.name.struct.other.sql
--                         ^^ keyword.operator.assignment.as.sql
--                            ^^^^^^^^^ keyword.other.ddl.tsql
--                                      ^^ meta.other-name.sql
--                                         ^^ keyword.other.ddl.tsql
--                                            ^ punctuation.section.group.begin.sql
--                                             ^ meta.filegroup-name.tsql punctuation.definition.identifier.begin.sql
--                                              ^^^^^^^ meta.filegroup-name.tsql
--                                                     ^ meta.filegroup-name.tsql punctuation.definition.identifier.end.sql
--                                                      ^ punctuation.separator.sequence.sql
--                                                        ^^^ meta.filegroup-name.tsql
--                                                           ^ punctuation.section.group.end.sql
--                                                            ^ punctuation.terminator.statement.sql

-- CREATE PARTITION SCHEME <partition scheme name> AS PARTITION <partition function name>
--   ALL TO ( [ PRIMARY ] ) ;
CREATE PARTITION SCHEME ps
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.partition-scheme
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.partition-scheme
--               ^^^^^^^^^ meta.statement.create.sql meta.partition-scheme.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^^^^ keyword.other.ddl.sql
--                      ^^ entity.name.struct.other.sql
AS PARTITION pf
-- <- meta.statement.create.sql meta.partition-scheme.sql keyword.operator.assignment.as.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.partition-scheme.sql
-- ^^^^^^^^^ keyword.other.ddl.tsql
--           ^^ meta.other-name.sql
ALL TO ([PRIMARY]);
-- <- meta.statement.create.sql meta.partition-scheme.sql storage.modifier.tsql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.partition-scheme.sql
--                ^ - meta.statement
--^ storage.modifier.tsql
--  ^^ keyword.other.ddl.tsql
--     ^ punctuation.section.group.begin.sql
--      ^ meta.filegroup-name.tsql punctuation.definition.identifier.begin.sql
--       ^^^^^^^ meta.filegroup-name.tsql
--              ^ meta.filegroup-name.tsql punctuation.definition.identifier.end.sql
--               ^ punctuation.section.group.end.sql
--                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE PROCEDURE statements
-- ----------------------------------------------------------------------------

-- CREATE OR ALTER PROC <procedure name> <procedure parameter> , <procedure parameter> OUTPUT
--   AS BEGIN <sql statement> END
CREATE OR ALTER PROC CreateOrAlterDemo
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl
--        ^^^^^ keyword.other.verb.ddl.sql
--              ^^^^ keyword.other
--                   ^^^^^^^^^^^^^^^^^ entity.name.function.sql
 @Count SMALLINT
-- <- meta.statement.create.sql meta.function.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--^^^^^ variable.parameter.sql
--      ^^^^^^^^ storage.type.sql
,@Other INT OUTPUT
-- <- meta.statement.create.sql meta.function.parameters.sql punctuation.separator.sequence.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--^^^^^ variable.parameter.sql
--      ^^^ storage.type.sql
--          ^^^^^^ storage.modifier.tsql
AS
-- <- meta.statement.create.sql keyword.operator.assignment.as.sql
BEGIN
--^^^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.begin
--^^^ meta.statement.create.sql
   SELECT TOP (@Count) * FROM [dbo].[CountryInfoNew]
-- <- meta.statement.create.sql
--^ meta.statement.create.sql - meta.statement.select
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
-- ^^^^^^ keyword.other.verb.dml.sql
--        ^^^ keyword.other.dml
--            ^ meta.group punctuation.section.group.begin
--             ^ meta.group variable.other.readwrite punctuation.definition.variable
--              ^^^^^ meta.group variable.other.readwrite
--                   ^ meta.group punctuation.section.group.end
--                     ^ constant.other.wildcard.asterisk
--                       ^^^^ keyword.other.dml
--                            ^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
--                            ^ punctuation.definition.identifier.begin
--                                ^ punctuation.definition.identifier.end
--                                 ^ punctuation.accessor.dot
--                                  ^ punctuation.definition.identifier.begin
--                                                 ^ punctuation.definition.identifier.end

END
--^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end
--^ meta.statement.create.sql
GO
-- <- keyword.control.flow.go

-- CREATE PROCEDURE <schema name> . <procedure name> <procedure parameter> , <procedure parameter>
--   AS <with clause> <update statement>
CREATE PROCEDURE [blah].[test]
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql punctuation.definition.identifier.begin.sql
--                ^^^^ entity.name.function.sql
--                    ^ entity.name.function.sql punctuation.definition.identifier.end.sql
--                     ^ entity.name.function.sql punctuation.accessor.dot.sql
--                      ^ entity.name.function.sql punctuation.definition.identifier.begin.sql
--                       ^^^^ entity.name.function.sql
--                           ^ entity.name.function.sql punctuation.definition.identifier.end.sql
    @input1 INT,
-- <- meta.statement.create.sql meta.function.sql - meta.function.parameters
--^^ meta.statement.create.sql meta.function.sql - meta.function.parameters
--  ^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--  ^ variable.parameter.sql punctuation.definition.variable.tsql
--   ^^^^^^ variable.parameter.sql
--          ^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    @input2 [VARCHAR]( MAX )
-- <- meta.statement.create.sql meta.function.parameters.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--  ^ variable.parameter.sql punctuation.definition.variable.tsql
--   ^^^^^^ variable.parameter.sql
--          ^ storage.type.sql
--           ^^^^^^^^ storage.type.sql
--                   ^ storage.type.sql punctuation.section.group.begin.tsql
--                     ^^^ storage.type.sql constant.language.max.sql
--                         ^ storage.type.sql punctuation.section.group.end.tsql
AS
-- <- meta.statement.create.sql keyword.operator.assignment.as.sql
;WITH CTE AS (SELECT @input1 AS Input1) UPDATE Blah SET X = CTE.Input1 FROM CTE JOIN X ON X.Nonsense = 12.6
-- <- meta.statement.create.sql punctuation.terminator.statement
--^^^^^^^^^^^^ meta.statement.create.sql meta.statement.update.sql meta.clause.with.sql - meta.statement.select
--            ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.update.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                                    ^^ meta.statement.create.sql meta.statement.update.sql meta.clause.with.sql - meta.statement.select - meta.statement.update meta.statement.update
--                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.update.sql - meta.clause.with
--^^^ keyword.other.dml
--    ^^^ meta.cte-table-name
--        ^^ keyword.operator.assignment.as
--           ^ punctuation.section.group.begin.sql
--            ^^^^^^ keyword.other.verb.dml.sql
--                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                    ^^^^^^ variable.other.readwrite.sql
--                           ^^ keyword.operator.assignment.as.sql
--                              ^^^^^^ meta.alias.column.sql
--                                    ^ punctuation.section.group.end.sql
--                                      ^^^^^^ keyword.other.verb.dml.sql
--                                             ^^^^ meta.table-name
--                                                  ^^^ keyword.other.dml
--                                                      ^ meta.column-name.sql
--                                                        ^ keyword.operator.assignment.sql
--                                                          ^^^ meta.column-name.sql
--                                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                              ^^^^^^ meta.column-name.sql
--                                                                     ^^^^ keyword.other.dml.sql
--                                                                          ^^^ meta.table-name.sql
--                                                                              ^^^^ keyword.other.dml.sql
--                                                                                   ^ meta.table-name.sql
--                                                                                     ^^ keyword.control.conditional.sql
--                                                                                        ^ meta.column-name.sql
--                                                                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                          ^^^^^^^^ meta.column-name.sql
--                                                                                                   ^ keyword.operator.comparison.sql
--                                                                                                     ^^^^ meta.number.float.decimal constant.numeric.value
--                                                                                                       ^ punctuation.separator.decimal

-- IF <boolean expression> <sql statement>
IF OBJECT_ID('tempdb..import') IS NOT NULL
-- <- meta.statement.create.sql keyword.control.conditional.if.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^ support.function.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^ punctuation.section.arguments.end.sql
--                             ^^ keyword.operator.comparison.sql
--                                ^^^ keyword.operator.logical.sql
--                                    ^^^^ constant.language.null.sql
    DROP TABLE tempdb..import
-- <- meta.statement.create.sql - meta.table
--^^ meta.statement.create.sql - meta.statement.drop - meta.table
--  ^^^^^ meta.statement.create.sql meta.statement.drop.sql - meta.table
--       ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.drop.sql meta.table.sql
--  ^^^^ keyword.other.verb.ddl.sql
--       ^^^^^ keyword.other.ddl.sql
    --         ^^^^^^^^^^^^^^ meta.table-name
    --               ^^ punctuation.accessor.dot
GO
-- <- keyword.control.flow.go.tsql
-- CREATE TABLE <multipart name> ( <column definition> , <column definition> NULL )
CREATE TABLE tempdb..[import] (a varchar(10), b varchar(20) null)
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^ entity.name.struct.table.sql
--                 ^^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--                   ^ entity.name.struct.table.sql punctuation.definition.identifier.begin.sql
--                    ^^^^^^ entity.name.struct.table.sql
--                          ^ entity.name.struct.table.sql punctuation.definition.identifier.end.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.column-name.sql variable.other.member.declaration.sql
--                               ^^^^^^^ storage.type.sql
--                                      ^ storage.type.sql punctuation.section.group.begin.tsql
--                                       ^^ storage.type.sql constant.numeric.sql
--                                         ^ storage.type.sql punctuation.section.group.end.tsql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                              ^^^^^^^ storage.type.sql
--                                                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                                                      ^^ storage.type.sql constant.numeric.sql
--                                                        ^ storage.type.sql punctuation.section.group.end.tsql
--                                                          ^^^^ constant.language.null.sql
--                                                              ^ punctuation.section.group.end.sql
GO
-- <- keyword.control.flow.go.tsql
-- RAISERROR ( <msg str> , <severity> , <state> ) WITH NOWAIT
RAISERROR ('importing file...', 0, 1) WITH NOWAIT
-- <- meta.statement.raiserror.sql support.function.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql - meta.clause.with
--                                    ^^^^^^^^^^^ meta.statement.raiserror.sql meta.clause.with.sql
--^^^^^^^ support.function.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                    ^^^^^^^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.separator.arguments.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.arguments.sql
--                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ punctuation.section.arguments.end.sql
--                                    ^^^^ keyword.other.tsql
--                                         ^^^^^^ constant.language.with.tsql
-- BULK INSERT <table or view name> FROM '<data file>' WITH ( <bulk insert option> [ , ... ] )
-- import file
BULK INSERT
-- <- meta.statement.bulk-insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^ meta.statement.bulk-insert.sql
--^^ keyword.other.verb.dml.sql
--   ^^^^^^ keyword.other.verb.dml.sql
    tempdb..import
-- <- meta.statement.bulk-insert.sql
--^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql
--  ^^^^^^ meta.table-name.sql
--        ^^ meta.table-name.sql punctuation.accessor.dot.sql
--          ^^^^^^ meta.table-name.sql
FROM
-- <- meta.statement.bulk-insert.sql keyword.other.dml.tsql
--^^ meta.statement.bulk-insert.sql
--^^ keyword.other.dml.tsql
    'C:\temp_folder\filename.txt'
-- <- meta.statement.bulk-insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql
--  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
WITH (
-- <- meta.statement.bulk-insert.sql meta.clause.with.sql keyword.other.tsql
--^^^^ meta.statement.bulk-insert.sql meta.clause.with.sql
--^^ keyword.other.tsql
--   ^ punctuation.section.group.begin.sql
    FIRSTROW        = 1,
-- <- meta.statement.bulk-insert.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql meta.clause.with.sql
--  ^^^^^^^^ constant.language.with
--                  ^ keyword.operator.assignment
--                    ^ meta.number.integer.decimal constant.numeric.value
--                     ^ punctuation.separator.sequence
    FIELDTERMINATOR = ';',
-- <- meta.statement.bulk-insert.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql meta.clause.with.sql
--  ^^^^^^^^^^^^^^^ constant.language.with.tsql
--                  ^ keyword.operator.assignment.tsql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^ meta.string.sql string.quoted.single.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                       ^ punctuation.separator.sequence.sql
    ROWTERMINATOR   = '\n',
-- <- meta.statement.bulk-insert.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql meta.clause.with.sql
--  ^^^^^^^^^^^^^ constant.language.with
--                  ^ keyword.operator.assignment
--                    ^^^^ string.quoted.single
--                        ^ punctuation.separator.sequence
    CODEPAGE        = '1257',
-- <- meta.statement.bulk-insert.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql meta.clause.with.sql
--  ^^^^^^^^ constant.language.with.tsql
--                  ^ keyword.operator.assignment.tsql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^^^^ meta.string.sql string.quoted.single.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                          ^ punctuation.separator.sequence.sql
    TABLOCK
-- <- meta.statement.bulk-insert.sql meta.clause.with.sql
--^^^^^^^^^ meta.statement.bulk-insert.sql meta.clause.with.sql
--  ^^^^^^^ constant.language.with
)
-- <- meta.statement.bulk-insert.sql meta.clause.with.sql punctuation.section.group.end
-- IF <boolean expression> <update statement>
IF @@ERROR != 0
-- <- keyword.control.conditional
-- ^^^^^^^ support.variable.global
--         ^^ keyword.operator.comparison
--            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    UPDATE tempdb..continue_script SET proceed = 0
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^^^ meta.table-name.sql
--               ^^ meta.table-name.sql punctuation.accessor.dot.sql
--                 ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                 ^^^ keyword.other.dml.sql
--                                     ^^^^^^^ meta.column-name.sql
--                                             ^ keyword.operator.assignment.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
GO
-- <- keyword.control.flow.go.tsql
-- IF EXISTS ( <query> ) RETURN
IF EXISTS (SELECT proceed FROM tempdb..continue_script WHERE proceed = 0)
--^^^^^^^^^ - meta.statement
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                      ^ - meta.statement
-- <- keyword.control.conditional.if.sql - meta.statement
-- ^^^^^^ keyword.operator.logical.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^^^^^^^ meta.column-name.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^^^^^^ meta.table-name.sql
--                                   ^^ meta.table-name.sql punctuation.accessor.dot.sql
--                                     ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                                     ^^^^^ keyword.other.dml.sql
--                                                           ^^^^^^^ meta.column-name.sql
--                                                                   ^ keyword.operator.comparison.sql
--                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                      ^ punctuation.section.group.end.sql
    RETURN
--  ^^^^^^ keyword.control.flow.return.sql
-- RAISERROR ( <msg str> , <severity> , <state> ) WITH NOWAIT
RAISERROR ('file imported', 0, 1) WITH NOWAIT
-- <- meta.statement.raiserror.sql support.function.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql - meta.clause.with
--                                ^^^^^^^^^^^ meta.statement.raiserror.sql meta.clause.with.sql
--^^^^^^^ support.function.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^^^^ meta.string.sql string.quoted.single.sql
--               ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.separator.arguments.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.arguments.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.section.arguments.end.sql
--                                ^^^^ keyword.other.tsql
--                                     ^^^^^^ constant.language.with.tsql

---------

-- SELECT <select list> FROM <table name> FOR XML RAW , ELEMENTS ;
SELECT [EmpID]
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[FirstName]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[LastName]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^ meta.column-name.sql
--              ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[Education]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[Occupation]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^ meta.column-name.sql
--                ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[YearlyIncome]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[Sales]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[HireDate]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^ meta.column-name.sql
--              ^ meta.column-name.sql punctuation.definition.identifier.end.sql
  FROM [NewEmployee]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.definition.identifier.end.sql
  FOR XML RAW, ELEMENTS;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^^ keyword.other.dml.tsql
--        ^^^ storage.modifier.tsql
--           ^ punctuation.separator.sequence.sql
--             ^^^^^^^^ storage.modifier.tsql
--                     ^ punctuation.terminator.statement.sql

-- CREATE PROCEDURE <procedure name> <procedure parameter> AS BEGIN <sql statement> END
CREATE PROCEDURE p @x INT
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ variable.parameter.sql punctuation.definition.variable.tsql
--                  ^ variable.parameter.sql
--                    ^^^ storage.type.sql
AS
-- <- meta.statement.create.sql keyword.operator.assignment.as.sql
BEGIN
--^^^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.begin.sql
--^^^ meta.statement.create.sql
--^^^ keyword.control.flow.begin.sql
    SELECT @x;
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql - meta.statement.select
--  ^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--           ^ meta.statement.create.sql - meta.statement.select
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--          ^ variable.other.readwrite.sql
--           ^ punctuation.terminator.statement.sql
END
--^ meta.block.sql
-- <- meta.statement.create.sql meta.block.sql keyword.control.flow.end.sql
--^ meta.statement.create.sql
--^ keyword.control.flow.end.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE PROCEDURE <schema name> . <procedure name> <procedure parameter> , <procedure parameter>
--   AS <select statement>
CREATE PROCEDURE dbo.p @a INT, @b INT AS SELECT @a + @b
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                    ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                                    ^^^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.function.body - meta.function.parameters
--                                       ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ entity.name.function.sql
--                  ^ entity.name.function.sql punctuation.accessor.dot.sql
--                   ^ entity.name.function.sql
--                     ^ variable.parameter.sql punctuation.definition.variable.tsql
--                      ^ variable.parameter.sql
--                        ^^^ storage.type.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ variable.parameter.sql punctuation.definition.variable.tsql
--                              ^ variable.parameter.sql
--                                ^^^ storage.type.sql
--                                    ^^ keyword.operator.assignment.as.sql
--                                       ^^^^^^ keyword.other.verb.dml.sql
--                                              ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                               ^ variable.other.readwrite.sql
--                                                 ^ keyword.operator.arithmetic.sql
--                                                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                    ^ variable.other.readwrite.sql

GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE PROCEDURE <procedure name> AS <sql statement>
CREATE PROCEDURE p AS SELECT 1
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^^^^ meta.statement.create.sql meta.function.sql
--                    ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^^ keyword.operator.assignment.as.sql
--                    ^^^^^^ keyword.other.verb.dml.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE PROCEDURE <procedure name> <parameter name> <data type> = <default>
--   , <parameter name> <data type> OUT
--   , <parameter name> CURSOR VARYING OUTPUT WITH RECOMPILE AS <sql statement> ;
CREATE PROCEDURE p @a INT = 1, @b INT OUT, @c CURSOR VARYING OUTPUT WITH RECOMPILE AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.function.identifier - meta.function.parameters
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql - meta.clause.with
--                                                                  ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql meta.clause.with.sql - meta.function.parameters
--                                                                                 ^^^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.clause.with - meta.function.body
--                                                                                    ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                                                                            ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ variable.parameter.sql punctuation.definition.variable.tsql
--                  ^ variable.parameter.sql
--                    ^^^ storage.type.sql
--                        ^ keyword.operator.assignment.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ variable.parameter.sql punctuation.definition.variable.tsql
--                              ^ variable.parameter.sql
--                                ^^^ storage.type.sql
--                                    ^^^ storage.modifier.tsql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^ variable.parameter.sql punctuation.definition.variable.tsql
--                                          ^ variable.parameter.sql
--                                            ^^^^^^ support.type.sql
--                                                   ^^^^^^^ storage.modifier.tsql
--                                                           ^^^^^^ storage.modifier.tsql
--                                                                  ^^^^ keyword.other.tsql
--                                                                       ^^^^^^^^^ constant.language.with.tsql
--                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                    ^^^^^^ keyword.other.verb.dml.sql
--                                                                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                            ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement
-- CREATE PROCEDURE <procedure name> <parameter name> <data type> = <default> OUTPUT
--   WITH ENCRYPTION , RECOMPILE AS <sql statement> ;
CREATE PROCEDURE p
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
    @a INT = NULL OUTPUT
-- <- meta.statement.create.sql meta.function.sql - meta.function.parameters
--^^ meta.statement.create.sql meta.function.sql - meta.function.parameters
--  ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--  ^ variable.parameter.sql punctuation.definition.variable.tsql
--   ^ variable.parameter.sql
--     ^^^ storage.type.sql
--         ^ keyword.operator.assignment.sql
--           ^^^^ constant.language.null.sql
--                ^^^^^^ storage.modifier.tsql
    WITH
-- <- meta.statement.create.sql meta.function.parameters.sql - meta.clause.with
--^^ meta.statement.create.sql meta.function.parameters.sql - meta.clause.with
--  ^^^^ meta.statement.create.sql meta.function.sql meta.clause.with.sql - meta.function.parameters
--  ^^^^ keyword.other.tsql
    ENCRYPTION, RECOMPILE
-- <- meta.statement.create.sql meta.function.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql meta.clause.with.sql
--  ^^^^^^^^^^ constant.language.with.tsql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^^^^^ constant.language.with.tsql
    AS SELECT 1;
-- <- meta.statement.create.sql meta.function.sql meta.clause.with.sql
--^^ meta.statement.create.sql meta.function.sql meta.clause.with.sql
--  ^^^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.clause.with - meta.function.body
--     ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--             ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--  ^^ keyword.operator.assignment.as.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement
-- CREATE PROCEDURE <procedure name> FOR REPLICATION AS <sql statement> ;
CREATE PROCEDURE p FOR REPLICATION AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.function.body - meta.function.identifier
--                                    ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                            ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^^^ keyword.other.ddl.tsql
--                     ^^^^^^^^^^^ storage.modifier.tsql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^^^^^^ keyword.other.verb.dml.sql
--                                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement
-- CREATE PROCEDURE <procedure name> FOR REPLICATION AS <sql statement> ;
CREATE PROCEDURE p
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
    FOR
-- <- meta.statement.create.sql meta.function.sql
--^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^ keyword.other.ddl.tsql
    REPLICATION
-- <- meta.statement.create.sql meta.function.sql
--^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--  ^^^^^^^^^^^ storage.modifier.tsql
    AS SELECT 1;
-- <- meta.statement.create.sql meta.function.sql - meta.statement.select - meta.function.body
--^^^^^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.function.body
--     ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--             ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--  ^^ keyword.operator.assignment.as.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement
-- CREATE PROC <schema name> . <procedure name> ; <number> AS <sql statement> ;
CREATE PROC dbo.p;1 AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--          ^^^^^ meta.statement.create.sql meta.function.identifier.sql
--               ^^^^^^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.function.body - meta.function.identifier
--                     ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                             ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^ entity.name.function.sql
--             ^ entity.name.function.sql punctuation.accessor.dot.sql
--              ^ entity.name.function.sql
--               ^ punctuation.separator.sequence.tsql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^^^^^^ keyword.other.verb.dml.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE PROCEDURE <procedure name> WITH EXECUTE AS OWNER AS <sql statement> ;
CREATE PROCEDURE p WITH EXECUTE AS OWNER AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.clause.with - meta.function.identifier
--                 ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql meta.clause.with.sql
--                                       ^^^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.clause.with - meta.function.body
--                                          ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                                  ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^^^^ keyword.other.tsql
--                      ^^^^^^^ constant.language.with.tsql
--                              ^^ keyword.operator.assignment.as.sql
--                                 ^^^^^ constant.language.tsql
--                                       ^^ keyword.operator.assignment.as.sql
--                                          ^^^^^^ keyword.other.verb.dml.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE PROCEDURE <procedure name> WITH RECOMPILE , EXECUTE AS '<user name>' AS <sql statement> ;
CREATE PROCEDURE p WITH RECOMPILE, EXECUTE AS 'u' AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql - meta.function.identifier
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^ meta.statement.create.sql meta.function.sql - meta.clause.with - meta.function.identifier
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.sql meta.clause.with.sql
--                                                ^^^ meta.statement.create.sql meta.function.sql - meta.statement.select - meta.clause.with - meta.function.body
--                                                   ^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                                           ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^^^^ keyword.other.tsql
--                      ^^^^^^^^^ constant.language.with.tsql
--                               ^ punctuation.separator.sequence.sql
--                                 ^^^^^^^ constant.language.with.tsql
--                                         ^^ keyword.operator.assignment.as.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                             ^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^^ keyword.operator.assignment.as.sql
--                                                   ^^^^^^ keyword.other.verb.dml.sql
--                                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                           ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE PROCEDURE <procedure name>
--   AS EXTERNAL NAME <assembly name> . <class name> . <method name> ;
CREATE PROCEDURE p AS EXTERNAL NAME a.c.m;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^ meta.statement.create.sql meta.function.identifier.sql
--                ^^^^ meta.statement.create.sql meta.function.sql
--                    ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^^ keyword.operator.assignment.as.sql
--                    ^^^^^^^^ keyword.other.tsql
--                             ^^^^ keyword.other.tsql
--                                  ^ meta.other-name.sql
--                                   ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                    ^ meta.other-name.sql
--                                     ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                      ^ meta.other-name.sql
--                                       ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ----------------------------------------------------------------------------
-- CREATE PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- CREATE PROPERTY GRAPH <property graph name> VERTEX TABLES ( <table name> ) (no T-SQL statement)
CREATE PROPERTY GRAPH g VERTEX TABLES (t);
--              ^^^^^ - keyword.other.ddl - meta.graph
--                    ^ - meta.graph - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE ROLE statements
-- ----------------------------------------------------------------------------

-- CREATE ROLE <role name> AUTHORIZATION <owner name>
CREATE ROLE r AUTHORIZATION dbo;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--            ^^^^^^^^^^^^^ storage.modifier.sql
--                          ^^^ meta.role-name.sql
--                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE RULE statements
-- ----------------------------------------------------------------------------

-- CREATE RULE <rule name> AS <condition expression>
CREATE RULE r AS @v > 0;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.rule
--^^^^^ meta.statement.create.sql - meta.rule
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.rule.sql
--                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^ variable.other.readwrite.sql punctuation.definition.variable.sql - meta.alias
--                ^ variable.other.readwrite.sql - meta.alias
--                  ^ keyword.operator.comparison.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.terminator.statement.sql

-- CREATE RULE <schema name> . <rule name> AS <condition expression> AND <condition expression>
CREATE RULE dbo.r AS @v > 0 AND @v < 10;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.rule
--^^^^^ meta.statement.create.sql - meta.rule
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.rule.sql
--                                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^ entity.name.struct.other.sql
--             ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--              ^ entity.name.struct.other.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql - meta.alias
--                    ^ variable.other.readwrite.sql - meta.alias
--                      ^ keyword.operator.comparison.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^^^ keyword.operator.logical.sql
--                              ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                               ^ variable.other.readwrite.sql
--                                 ^ keyword.operator.comparison.sql
--                                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE SEQUENCE statements
-- ----------------------------------------------------------------------------

-- CREATE SEQUENCE <sequence name> AS <data type> START WITH <constant> INCREMENT BY <constant> ;
CREATE SEQUENCE s AS INT START WITH 1 INCREMENT BY 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^ storage.type.sql
--                       ^^^^^ storage.modifier.sql
--                             ^^^^ keyword.other.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^^^^^^^^^ storage.modifier.sql
--                                              ^^ storage.modifier.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql

-- CREATE SEQUENCE <sequence name> ;
CREATE SEQUENCE s;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--               ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
--               ^ punctuation.terminator.statement.sql

-- CREATE SEQUENCE <schema name> . <sequence name> NO MINVALUE NO MAXVALUE NO CYCLE NO CACHE ;
CREATE SEQUENCE dbo.s NO MINVALUE NO MAXVALUE NO CYCLE NO CACHE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--                                                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.struct.other.sql
--                 ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                  ^ entity.name.struct.other.sql
--                    ^^ storage.modifier.sql
--                       ^^^^^^^^ storage.modifier.sql
--                                ^^ storage.modifier.sql
--                                   ^^^^^^^^ storage.modifier.sql
--                                            ^^ storage.modifier.sql
--                                               ^^^^^ storage.modifier.sql
--                                                     ^^ storage.modifier.sql
--                                                        ^^^^^ storage.modifier.tsql
--                                                             ^ punctuation.terminator.statement.sql

-- CREATE SEQUENCE <sequence name> MINVALUE MAXVALUE CACHE ;
CREATE SEQUENCE s MINVALUE MAXVALUE CACHE;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--                                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
--                ^^^^^^^^ storage.modifier.sql
--                         ^^^^^^^^ storage.modifier.sql
--                                  ^^^^^ storage.modifier.tsql
--                                       ^ punctuation.terminator.statement.sql

-- CREATE SEQUENCE <sequence name> START WITH <constant> INCREMENT BY <constant> CACHE <constant>
CREATE SEQUENCE s
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
    START
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^^^^ storage.modifier.sql
    WITH 1
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^^^ keyword.other.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    INCREMENT
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^^^^^^^^ storage.modifier.sql
    BY 1
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^ storage.modifier.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    CACHE 10;
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--          ^ - meta.statement
--  ^^^^^ storage.modifier.tsql
--        ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE STATISTICS statements
-- ----------------------------------------------------------------------------

-- CREATE STATISTICS <statistics name> ON <table name> ( <column name> , ... ) WITH FULLSCAN ;
CREATE STATISTICS st ON dbo.t (a, b) WITH FULLSCAN;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.statistics
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.statistics
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statistics.sql - meta.clause.with
--                            ^^^^^^ meta.statement.create.sql meta.statistics.sql meta.group.table-columns.sql
--                                   ^^^^^^^^^^^^^ meta.statement.create.sql meta.statistics.sql meta.clause.with.sql
--                                                ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^^ keyword.other.ddl.sql
--                ^^ entity.name.struct.other.sql
--                   ^^ keyword.other.sql
--                      ^^^ meta.table-name.sql
--                         ^ meta.table-name.sql punctuation.accessor.dot.sql
--                          ^ meta.table-name.sql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ meta.column-name.sql
--                                 ^ punctuation.section.group.end.sql
--                                   ^^^^ keyword.other.sql
--                                        ^^^^^^^^ constant.language.with.tsql
--                                                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE SYMMETRIC KEY statements
-- ----------------------------------------------------------------------------

-- CREATE SYMMETRIC KEY <key name> WITH ALGORITHM = <algorithm>
--   ENCRYPTION BY CERTIFICATE <certificate name> ;
CREATE SYMMETRIC KEY k WITH ALGORITHM = AES_256 ENCRYPTION BY CERTIFICATE c;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.key
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with - meta.key
--               ^^^^^^ meta.statement.create.sql meta.key.sql - meta.clause.with
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.key.sql meta.clause.with.sql
--                                                                         ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ keyword.other.ddl.sql
--                   ^ entity.name.struct.other.sql
--                     ^^^^ keyword.other.sql
--                          ^^^^^^^^^ constant.language.with.tsql
--                                    ^ keyword.operator.assignment.tsql
--                                      ^^^^^^^ string.unquoted.sql
--                                              ^^^^^^^^^^ constant.language.with.tsql
--                                                         ^^ keyword.other.tsql
--                                                            ^^^^^^^^^^^ storage.type.tsql
--                                                                        ^ meta.other-name.sql
--                                                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE SYNONYM statements
-- ----------------------------------------------------------------------------

-- CREATE SYNONYM <schema name> . <synonym name> FOR <server name> . <database name>
--   . <schema name> . <object name> ;
CREATE SYNONYM dbo.s FOR srv.db.dbo.t;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.synonym
--^^^^^ meta.statement.create.sql - meta.synonym
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.synonym.sql
--                                   ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^ entity.name.struct.other.sql
--                ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                 ^ entity.name.struct.other.sql
--                   ^^^ keyword.other.ddl.sql
--                       ^^^ meta.table-name.sql
--                          ^ meta.table-name.sql punctuation.accessor.dot.sql
--                           ^^ meta.table-name.sql
--                             ^ meta.table-name.sql punctuation.accessor.dot.sql
--                              ^^^ meta.table-name.sql
--                                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                  ^ meta.table-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

-- CREATE TABLE <table name> ( <column name> <data type> IDENTITY , <column definition> ) ;
CREATE TABLE dbo.T1 ( column_1 int IDENTITY, column_2 VARCHAR(30));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--              ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--               ^^ entity.name.struct.table.sql
--                  ^ punctuation.section.group.begin.sql
--                    ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                             ^^^ storage.type.sql
--                                 ^^^^^^^^ storage.modifier.tsql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                                    ^^^^^^^ storage.type.sql
--                                                           ^ storage.type.sql punctuation.section.group.begin.tsql
--                                                            ^^ storage.type.sql constant.numeric.sql
--                                                              ^ storage.type.sql punctuation.section.group.end.tsql
--                                                               ^ punctuation.section.group.end.sql
--                                                                ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- INSERT <object> VALUES ( <expression> ) ;
INSERT T1 VALUES ('Row #1');
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^ meta.table-name
--        ^^^^^^ keyword.other.dml.II
--               ^ punctuation.section.group.begin.sql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^^^ meta.string.sql string.quoted.single.sql
--                     ^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.section.group.end.sql
--                         ^ punctuation.terminator.statement.sql
-- INSERT <object> ( <column list> ) VALUES ( <expression> ) ;
INSERT T1 (column_2) VALUES ('Row #2');
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^ meta.table-name.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
--                   ^^^^^^ keyword.other.dml.II.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^^^ meta.string.sql string.quoted.single.sql
--                                ^^ meta.string.sql string.quoted.single.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^ punctuation.section.group.end.sql
--                                    ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- SET IDENTITY_INSERT <table name> ON ;
SET IDENTITY_INSERT T1 ON;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--  ^^^^^^^^^^^^^^^ constant.language.switch
--                  ^^ meta.table-name
--                     ^^ constant.language.boolean
--                       ^ punctuation.terminator.statement
GO
-- <- keyword.control.flow.go.tsql
-- INSERT INTO <object> ( <column list> ) VALUES ( <expression> , <expression> ) ;
INSERT INTO T1 (column_1,column_2)
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^ meta.table-name.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^^^^^^ meta.column-name.sql
--                      ^ punctuation.separator.sequence.sql
--                       ^^^^^^^^ meta.column-name.sql
--                               ^ punctuation.section.group.end.sql
    VALUES (-99, 'Explicit identity value');
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                         ^ - meta.statement
--  ^^^^^^ keyword.other.dml.II.sql
--         ^ punctuation.section.group.begin.sql
--          ^ keyword.operator.arithmetic.sql
--           ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^ punctuation.separator.sequence.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                         ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                  ^^^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^ punctuation.section.group.end.sql
--                                         ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- SELECT <select list> FROM <table name> ;
SELECT column_1, column_2
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ meta.column-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^^^^^^^^ meta.column-name.sql
FROM T1;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^ meta.statement.select.sql
--     ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^ meta.table-name.sql
--     ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql

-- CREATE TABLE <table name> ( <computed column definition> ,
--   <column definition> CONSTRAINT <constraint name> DEFAULT ( <expression> ) , ... ) ;
CREATE TABLE dbo.T1
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--              ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--               ^^ entity.name.struct.table.sql
(
-- <- meta.statement.create.sql meta.table.sql meta.group.table-columns punctuation.section.group.begin
    column_1 AS 'Computed column ' + column_2,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ meta.column-name
--           ^^ keyword.operator.assignment.as.sql
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.computed-column-definition
--              ^^^^^^^^^^^^^^^^^^ string.quoted.single
--                                 ^ keyword.operator.arithmetic
--                                   ^^^^^^^^ meta.column-name
--                                           ^ punctuation.separator.sequence - meta.computed-column-definition
    column_2 varchar(30)
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ meta.column-name
--           ^^^^^^^^^^^ storage.type
        CONSTRAINT default_name DEFAULT ('my column default'),
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^ storage.modifier
--                ^ - meta.constraint-name
--                 ^^^^^^^^^^^^ meta.constraint-name
--                             ^ - meta.constraint-name
--                              ^^^^^^^ keyword.other.ddl.sql
--                                      ^ punctuation.section.group.begin
--                                       ^^^^^^^^^^^^^^^^^^^ string.quoted.single
--                                                          ^ punctuation.section.group.end
--                                                           ^ punctuation.separator.sequence
    column_3 rowversion,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^ - meta.column-name
--  ^^^^^^^^ meta.column-name
--          ^ - meta.column-name
--           ^^^^^^^^^^ storage.type
--                     ^ punctuation.separator.sequence.sql
    column_4 varchar(40) NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^ - meta.column-name
--  ^^^^^^^^ meta.column-name
--          ^ - meta.column-name
--           ^^^^^^^^^^^ storage.type
--                       ^^^^ constant.language.null
--                           ^ punctuation.separator.sequence
    column_5 as 'last computed' + column_2
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^ - meta.column-name
--  ^^^^^^^^ meta.column-name
--          ^^^ - meta.column-name - meta.computed-column-definition
--           ^^ keyword.operator.assignment.as.sql
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.computed-column-definition
--              ^^^^^^^^^^^^^^^ string.quoted.single
--                              ^ keyword.operator.arithmetic
--                                ^^^^^^^^ meta.column-name.sql
);
-- <- meta.statement.create.sql meta.table.sql meta.group.table-columns punctuation.section.group.end
-- INSERT INTO <object> DEFAULT VALUES ;
INSERT INTO T1 DEFAULT VALUES;
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                           ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml
--          ^^ meta.table-name
--             ^^^^^^^ keyword.other.dml.II
--                     ^^^^^^ keyword.other.dml.II
--                           ^ punctuation.terminator.statement

-- CREATE TABLE <table name> ( <column definition> <encrypted with clause> ,
--   <column definition> COLLATE <collation name> <encrypted with clause> , ... ) ;
CREATE TABLE Customers (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^ entity.name.struct.table.sql
--                     ^ punctuation.section.group.begin.sql
    CustName NVARCHAR(60)
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^^^^^^^^ storage.type.sql
--                   ^ storage.type.sql punctuation.section.group.begin.tsql
--                    ^^ storage.type.sql constant.numeric.sql
--                      ^ storage.type.sql punctuation.section.group.end.tsql
        ENCRYPTED WITH (
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--                ^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--      ^^^^^^^^^ storage.modifier.tsql
--                ^^^^ keyword.other.tsql
--                     ^ punctuation.section.group.begin.sql
            COLUMN_ENCRYPTION_KEY = MyCEK,
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--          ^^^^^^^^^^^^^^^^^^^^^ constant.language.with
--                                ^ keyword.operator.assignment.tsql
--                                  ^^^^^ string.unquoted.sql
--                                       ^ punctuation.separator.sequence.sql
            ENCRYPTION_TYPE = RANDOMIZED,
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--          ^^^^^^^^^^^^^^^ constant.language.with
--                          ^ keyword.operator.assignment.tsql
--                            ^^^^^^^^^^ string.unquoted.sql
--                                      ^ punctuation.separator.sequence.sql
            ALGORITHM = 'AEAD_AES_256_CBC_HMAC_SHA_256'
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--          ^^^^^^^^^ constant.language.with
--                    ^ keyword.operator.assignment
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single
        ),
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql
--^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--       ^ meta.statement.create.sql meta.table.sql - meta.clause.with
--      ^ punctuation.section.group.end
--       ^ punctuation.separator.sequence
    SSN VARCHAR(11) COLLATE Latin1_General_BIN2
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^ variable.other.member.declaration
--      ^^^^^^^^^^^ storage.type
--                  ^^^^^^^ keyword.other
--                          ^^^^^^^^^^^^^^^^^^^ support.constant
        ENCRYPTED WITH (
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--                ^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--      ^^^^^^^^^ storage.modifier.tsql
--                ^^^^ keyword.other.tsql
--                     ^ punctuation.section.group.begin.sql
            COLUMN_ENCRYPTION_KEY = MyCEK,
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--          ^^^^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                ^ keyword.operator.assignment.tsql
--                                  ^^^^^ string.unquoted.sql
--                                       ^ punctuation.separator.sequence.sql
            ENCRYPTION_TYPE = DETERMINISTIC ,
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--          ^^^^^^^^^^^^^^^ constant.language.with.tsql
--                          ^ keyword.operator.assignment.tsql
--                            ^^^^^^^^^^^^^ string.unquoted.sql
--                                          ^ punctuation.separator.sequence.sql
            ALGORITHM = 'AEAD_AES_256_CBC_HMAC_SHA_256'
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--          ^^^^^^^^^ constant.language.with.tsql
--                    ^ keyword.operator.assignment.tsql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
        ),
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql
--^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--       ^ meta.statement.create.sql meta.table.sql - meta.clause.with
--      ^ punctuation.section.group.end.sql
--       ^ punctuation.separator.sequence.sql
    Age INT NULL
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^^^ storage.type.sql
--          ^^^^ constant.language.null.sql
);
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql

-- CREATE TABLE <table name> ( <column name> <data type> CONSTRAINT <constraint name> PRIMARY KEY ,
--   <column name> <data type> NOT NULL CONSTRAINT <constraint name> UNIQUE , ... ) ;
CREATE TABLE a.b (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--            ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--             ^ entity.name.struct.table.sql
--               ^ punctuation.section.group.begin.sql
    id          int
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^^^ storage.type.sql
        CONSTRAINT pk_b PRIMARY KEY,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^ storage.modifier.sql
--                 ^^^^ meta.constraint-name.sql
--                      ^^^^^^^ storage.modifier.sql
--                              ^^^ storage.modifier.sql
--                                 ^ punctuation.separator.sequence.sql
    external_id varchar(256) NOT NULL
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^^^^^^^ storage.type.sql
--                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                      ^^^ storage.type.sql constant.numeric.sql
--                         ^ storage.type.sql punctuation.section.group.end.tsql
--                           ^^^ keyword.operator.logical.sql
--                               ^^^^ constant.language.null.sql
        CONSTRAINT uq_b_external_id UNIQUE,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^ storage.modifier.sql
--                 ^^^^^^^^^^^^^^^^ meta.constraint-name.sql
--                                  ^^^^^^ storage.modifier.sql
--                                        ^ punctuation.separator.sequence.sql
    name        varchar(512) NOT NULL
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^^^^^^^ storage.type.sql
--                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                      ^^^ storage.type.sql constant.numeric.sql
--                         ^ storage.type.sql punctuation.section.group.end.tsql
--                           ^^^ keyword.operator.logical.sql
--                               ^^^^ constant.language.null.sql
);
-- <- meta.statement.create.sql meta.table.sql meta.group.table-columns.sql punctuation.section.group.end.sql

-- CREATE TABLE <table name> ( <column name> <data type> IDENTITY ( <seed> , <increment> )
--   PRIMARY KEY , <column definition> ) ON <filegroup>
CREATE TABLE dbo.t (id INT IDENTITY(1,1) PRIMARY KEY, n NVARCHAR(50)) ON [PRIMARY]
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--              ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--               ^ entity.name.struct.table.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^ meta.column-name.sql variable.other.member.declaration.sql
--                     ^^^ storage.type.sql
--                         ^^^^^^^^ storage.modifier.tsql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^ punctuation.separator.sequence.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.section.group.end.sql
--                                       ^^^^^^^ storage.modifier.sql
--                                               ^^^ storage.modifier.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                      ^^^^^^^^ storage.type.sql
--                                                              ^ storage.type.sql punctuation.section.group.begin.tsql
--                                                               ^^ storage.type.sql constant.numeric.sql
--                                                                 ^ storage.type.sql punctuation.section.group.end.tsql
--                                                                  ^ punctuation.section.group.end.sql
--                                                                    ^^ keyword.other.tsql
--                                                                       ^ meta.filegroup-name.tsql punctuation.definition.identifier.begin.sql
--                                                                        ^^^^^^^ meta.filegroup-name.tsql
--                                                                               ^ meta.filegroup-name.tsql punctuation.definition.identifier.end.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE TABLE <table name> ( <column definition> , <column definition> )
--   ON <partition scheme name> ( <column name> ) ;
CREATE TABLE t (a INT, b INT) ON ps (a);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                       ^^^ storage.type.sql
--                          ^ punctuation.section.group.end.sql
--                            ^^ keyword.other.tsql
--                               ^^ meta.filegroup-name.tsql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^ meta.column-name.sql
--                                    ^ punctuation.section.group.end.sql
--                                     ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> ) ON "default" ;
CREATE TABLE t (a INT) ON "default";
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^ keyword.other.tsql
--                        ^ meta.filegroup-name.tsql punctuation.definition.identifier.begin.sql
--                         ^^^^^^^ meta.filegroup-name.tsql
--                                ^ meta.filegroup-name.tsql punctuation.definition.identifier.end.sql
--                                 ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> ) WITH ( <table option> ) ;
CREATE TABLE t (a INT) WITH (DATA_COMPRESSION = PAGE);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                                   ^ - meta.statement - meta.clause.with - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.section.group.end.sql
--                     ^^^^ keyword.other.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                            ^ keyword.operator.assignment.tsql
--                                              ^^^^ string.unquoted.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                   ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> ) WITH ( <system versioning option> ) ;
CREATE TABLE t (a INT NOT NULL) WITH (SYSTEM_VERSIONING = ON);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                                           ^ - meta.statement - meta.clause.with - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                    ^^^ keyword.operator.logical.sql
--                        ^^^^ constant.language.null.sql
--                            ^ punctuation.section.group.end.sql
--                              ^^^^ keyword.other.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                      ^ keyword.operator.assignment.tsql
--                                                        ^^ constant.language.boolean.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> CONSTRAINT <constraint name>
--   PRIMARY KEY NONCLUSTERED , <column name> <data type> NOT NULL UNIQUE CLUSTERED ) ;
CREATE TABLE t (a INT CONSTRAINT pk PRIMARY KEY NONCLUSTERED, b INT NOT NULL UNIQUE CLUSTERED);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                            ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^^^^ storage.modifier.sql
--                               ^^ meta.constraint-name.sql
--                                  ^^^^^^^ storage.modifier.sql
--                                          ^^^ storage.modifier.sql
--                                              ^^^^^^^^^^^^ storage.modifier.tsql
--                                                          ^ punctuation.separator.sequence.sql
--                                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                              ^^^ storage.type.sql
--                                                                  ^^^ keyword.operator.logical.sql
--                                                                      ^^^^ constant.language.null.sql
--                                                                           ^^^^^^ storage.modifier.sql
--                                                                                  ^^^^^^^^^ storage.modifier.tsql
--                                                                                           ^ punctuation.section.group.end.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column definition> ,
--   CONSTRAINT <constraint name> UNIQUE NONCLUSTERED ( <column name> ) ) ;
CREATE TABLE t (a INT, CONSTRAINT uq UNIQUE NONCLUSTERED (a));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^^^^ storage.modifier.sql
--                                ^^ meta.constraint-name.sql
--                                   ^^^^^^ storage.modifier.sql
--                                          ^^^^^^^^^^^^ storage.modifier.tsql
--                                                       ^ punctuation.section.group.begin.sql
--                                                        ^ meta.column-name.sql
--                                                         ^ punctuation.section.group.end.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> IDENTITY ( <seed> , <increment> )
--   NOT NULL , <column name> <data type> ROWGUIDCOL ) ;
CREATE TABLE t (a INT IDENTITY(1, 1) NOT NULL, b UNIQUEIDENTIFIER ROWGUIDCOL);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                    ^^^^^^^^ storage.modifier.tsql
--                            ^ punctuation.section.group.begin.sql
--                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                   ^^^ keyword.operator.logical.sql
--                                       ^^^^ constant.language.null.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^ meta.column-name.sql variable.other.member.declaration.sql
--                                               ^^^^^^^^^^^^^^^^ storage.type.sql
--                                                                ^^^^^^^^^^ storage.modifier.tsql
--                                                                          ^ punctuation.section.group.end.sql
--                                                                           ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> AS FILETABLE WITH ( <table option> ) ;
CREATE TABLE dt AS FILETABLE WITH (FILETABLE_DIRECTORY = 'd');
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                           ^ - meta.statement - meta.clause.with - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^ entity.name.struct.table.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^^^^ storage.modifier.tsql
--                           ^^^^ keyword.other.sql
--                                ^ punctuation.section.group.begin.sql
--                                 ^^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                     ^ keyword.operator.assignment.tsql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                        ^ meta.string.sql string.quoted.single.sql
--                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                          ^ punctuation.section.group.end.sql
--                                                           ^ punctuation.terminator.statement.sql

-- CREATE TABLE <table name> ( <column name> <data type> , <column name> AS
--   <computed column expression> PERSISTED NOT NULL , <column name> <data type> SPARSE NULL ) ;
CREATE TABLE t (a INT, b AS a * 2 PERSISTED NOT NULL, c INT SPARSE NULL);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                      ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^ storage.type.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^ meta.computed-column-definition.tsql meta.column-name.sql
--                            ^ meta.computed-column-definition.tsql keyword.operator.arithmetic.sql
--                              ^ meta.computed-column-definition.tsql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^^^^^^^^^ meta.computed-column-definition.tsql storage.modifier.tsql
--                                          ^^^ meta.computed-column-definition.tsql keyword.operator.logical.sql
--                                              ^^^^ meta.computed-column-definition.tsql constant.language.null.sql
--                                                  ^ punctuation.separator.sequence.sql
--                                                    ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                      ^^^ storage.type.sql
--                                                          ^^^^^^ storage.modifier.tsql
--                                                                 ^^^^ constant.language.null.sql
--                                                                     ^ punctuation.section.group.end.sql
--                                                                      ^ punctuation.terminator.statement.sql
-- CREATE TABLE <table name> ( <column name> <data type> GENERATED ALWAYS AS TRANSACTION_ID END
--   , <column name> <data type> GENERATED ALWAYS AS SEQUENCE_NUMBER START HIDDEN ) ;
CREATE TABLE t (b BIGINT GENERATED ALWAYS AS TRANSACTION_ID END, c BIGINT GENERATED ALWAYS AS SEQUENCE_NUMBER START HIDDEN);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                                                         ^ - meta.statement - meta.table
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--             ^ punctuation.section.group.begin.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql
--                ^^^^^^ storage.type.sql
--                       ^^^^^^^^^ storage.modifier.sql
--                                 ^^^^^^ storage.modifier.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^^^^^^^^^^^^^^ storage.modifier.tsql
--                                                          ^^^ storage.modifier.sql
--                                                             ^ punctuation.separator.sequence.sql
--                                                               ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                                 ^^^^^^ storage.type.sql
--                                                                        ^^^^^^^^^ storage.modifier.sql
--                                                                                  ^^^^^^ storage.modifier.sql
--                                                                                         ^^ keyword.operator.assignment.as.sql
--                                                                                            ^^^^^^^^^^^^^^^ storage.modifier.tsql
--                                                                                                            ^^^^^ storage.modifier.sql
--                                                                                                                  ^^^^^^ keyword.other.tsql
--                                                                                                                        ^ punctuation.section.group.end.sql
--                                                                                                                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TABLESPACE statements
-- ----------------------------------------------------------------------------

-- CREATE TABLESPACE <tablespace name> (no T-SQL statement)
CREATE TABLESPACE x;
--     ^^^^^^^^^^ - keyword.other.ddl
--                ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE TRANSFORM statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSFORM FOR <type name> <group name> ( <to sql> ) (no T-SQL statement)
CREATE TRANSFORM FOR t g (TO SQL WITH FUNCTION f);
--     ^^^^^^^^^ - keyword.other.ddl - meta.transform
--                   ^ - meta.transform - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- CREATE TRANSLATION statements
-- ----------------------------------------------------------------------------

-- CREATE TRANSLATION <transliteration name> (no T-SQL statement)
CREATE TRANSLATION x;
--     ^^^^^^^^^^^ - keyword.other.ddl
--                 ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- CREATE TRIGGER statements
-- ----------------------------------------------------------------------------

-- CREATE TRIGGER <schema name> . <trigger name> ON <table name> AFTER INSERT , UPDATE
--   AS <sql statement> ;
CREATE TRIGGER dbo.tr ON dbo.t AFTER INSERT, UPDATE AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.select - meta.trigger
--^^^^^ meta.statement.create.sql - meta.statement.select - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.select
--                                                     ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.select.sql
--                                                             ^ meta.statement.create.sql meta.trigger.sql - meta.statement.select
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^ entity.name.struct.other.sql
--                ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                 ^^ entity.name.struct.other.sql
--                    ^^ keyword.other.sql
--                       ^^^ meta.table-name.sql
--                          ^ meta.table-name.sql punctuation.accessor.dot.sql
--                           ^ meta.table-name.sql
--                             ^^^^^ keyword.other.ddl.sql
--                                   ^^^^^^ keyword.other.ddl.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^^^^ keyword.other.ddl.sql
--                                                  ^^ keyword.operator.assignment.as.sql
--                                                     ^^^^^^ keyword.other.verb.dml.sql
--                                                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                             ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE OR ALTER TRIGGER <trigger name> ON <table name> WITH ENCRYPTION , EXECUTE AS OWNER
--   INSTEAD OF DELETE NOT FOR REPLICATION AS BEGIN <sql statement> END
CREATE OR ALTER TRIGGER tr ON t WITH ENCRYPTION, EXECUTE AS OWNER INSTEAD OF DELETE NOT FOR REPLICATION AS BEGIN SELECT 1 END
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.block - meta.clause.with - meta.trigger
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.block - meta.clause.with - meta.trigger
--              ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.block - meta.clause.with
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.clause.with.sql - meta.block
--                                                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.block - meta.clause.with
--                                                                                                         ^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
--                                                                                                               ^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql meta.statement.select.sql
--                                                                                                                        ^^^ meta.statement.create.sql meta.trigger.sql meta.block.sql - meta.statement.select
--^^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^ keyword.other.verb.ddl.sql
--              ^^^^^^^ keyword.other.ddl.sql
--                      ^^ entity.name.struct.other.sql
--                         ^^ keyword.other.sql
--                            ^ meta.table-name.sql
--                              ^^^^ keyword.other.tsql
--                                   ^^^^^^^^^^ constant.language.with.tsql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^^ constant.language.with.tsql
--                                                       ^^ keyword.operator.assignment.as.sql
--                                                          ^^^^^ constant.language.tsql
--                                                                ^^^^^^^ keyword.other.ddl.sql
--                                                                        ^^ keyword.other.ddl.sql
--                                                                           ^^^^^^ keyword.other.ddl.sql
--                                                                                  ^^^ keyword.operator.logical.sql
--                                                                                      ^^^ keyword.other.ddl.sql
--                                                                                          ^^^^^^^^^^^ storage.modifier.tsql
--                                                                                                      ^^ keyword.operator.assignment.as.sql
--                                                                                                         ^^^^^ keyword.control.flow.begin.sql
--                                                                                                               ^^^^^^ keyword.other.verb.dml.sql
--                                                                                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                        ^^^ keyword.control.flow.end.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON <table name> FOR INSERT AS <sql statement> ;
CREATE TRIGGER tr
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
ON t
-- <- meta.statement.create.sql meta.trigger.sql keyword.other.sql
--^^ meta.statement.create.sql meta.trigger.sql
-- ^ meta.table-name.sql
FOR
-- <- meta.statement.create.sql meta.trigger.sql keyword.other.ddl.sql
--^ meta.statement.create.sql meta.trigger.sql
--^ keyword.other.ddl.sql
INSERT
-- <- meta.statement.create.sql meta.trigger.sql keyword.other.ddl.sql
--^^^^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.ddl.sql
AS
-- <- meta.statement.create.sql meta.trigger.sql keyword.operator.assignment.as.sql
SELECT 1;
-- <- meta.statement.create.sql meta.trigger.sql meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.select.sql
--      ^ meta.statement.create.sql meta.trigger.sql - meta.statement.select
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON DATABASE FOR <event type> , <event type> AS <sql statement> ;
CREATE TRIGGER tr ON DATABASE FOR DROP_TABLE, ALTER_TABLE AS PRINT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.print - meta.trigger
--^^^^^ meta.statement.create.sql - meta.statement.print - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.print
--                                                           ^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.print.sql
--                                                                  ^ meta.statement.create.sql meta.trigger.sql - meta.statement.print
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^ keyword.other.sql
--                   ^^^^^^^^ storage.type.tsql
--                            ^^^ keyword.other.ddl.sql
--                                ^^^^^^^^^^ constant.language.event.tsql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^^^^^^^^^^^ constant.language.event.tsql
--                                                        ^^ keyword.operator.assignment.as.sql
--                                                           ^^^^^ support.function.tsql
--                                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                  ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON ALL SERVER FOR LOGON AS <sql statement> ;
CREATE TRIGGER tr ON ALL SERVER FOR LOGON AS PRINT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.statement.print - meta.trigger
--^^^^^ meta.statement.create.sql - meta.statement.print - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql - meta.statement.print
--                                           ^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.print.sql
--                                                  ^ meta.statement.create.sql meta.trigger.sql - meta.statement.print
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^ keyword.other.sql
--                   ^^^ storage.modifier.tsql
--                       ^^^^^^ storage.type.tsql
--                              ^^^ keyword.other.ddl.sql
--                                  ^^^^^ constant.language.event.tsql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^^^^^ support.function.tsql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql
GO
-- <-  keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON <view name> INSTEAD OF DELETE AS <sql statement> ;
CREATE TRIGGER tr ON v INSTEAD OF DELETE AS DELETE FROM t WHERE a IN (SELECT a FROM deleted);
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                          ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                    ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql meta.statement.select.sql
--                                                                                         ^ meta.statement.create.sql meta.trigger.sql meta.statement.delete.sql
--                                                                                          ^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^ keyword.other.sql
--                   ^ meta.table-name.sql
--                     ^^^^^^^ keyword.other.ddl.sql
--                             ^^ keyword.other.ddl.sql
--                                ^^^^^^ keyword.other.ddl.sql
--                                       ^^ keyword.operator.assignment.as.sql
--                                          ^^^^^^ keyword.other.verb.dml.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                      ^ meta.table-name.sql
--                                                        ^^^^^ keyword.other.dml.sql
--                                                              ^ meta.column-name.sql
--                                                                ^^ keyword.operator.comparison.sql
--                                                                   ^ meta.group.sql punctuation.section.group.begin.sql
--                                                                    ^^^^^^ meta.group.sql keyword.other.verb.dml.sql
--                                                                           ^ meta.group.sql meta.column-name.sql
--                                                                             ^^^^ meta.group.sql keyword.other.dml.sql
--                                                                                  ^^^^^^^ meta.group.sql meta.table-name.sql
--                                                                                         ^ meta.group.sql punctuation.section.group.end.sql
--                                                                                          ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON <table name> AFTER INSERT , UPDATE , DELETE
--   NOT FOR REPLICATION AS <sql statement> ;
CREATE TRIGGER tr ON t AFTER INSERT, UPDATE, DELETE NOT FOR REPLICATION AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                         ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.select.sql
--                                                                                 ^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^ keyword.other.sql
--                   ^ meta.table-name.sql
--                     ^^^^^ keyword.other.ddl.sql
--                           ^^^^^^ keyword.other.ddl.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^ keyword.other.ddl.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^^^^ keyword.other.ddl.sql
--                                                  ^^^ keyword.operator.logical.sql
--                                                      ^^^ keyword.other.ddl.sql
--                                                          ^^^^^^^^^^^ storage.modifier.tsql
--                                                                      ^^ keyword.operator.assignment.as.sql
--                                                                         ^^^^^^ keyword.other.verb.dml.sql
--                                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                 ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON <table name> FOR UPDATE WITH APPEND AS <sql statement> ;
CREATE TRIGGER tr ON t FOR UPDATE WITH APPEND AS SELECT 1;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                ^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.clause.with.sql
--                                            ^^^ meta.statement.create.sql meta.trigger.sql
--                                               ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.select.sql
--                                                       ^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^ keyword.other.sql
--                   ^ meta.table-name.sql
--                     ^^^ keyword.other.ddl.sql
--                         ^^^^^^ keyword.other.ddl.sql
--                                ^^^^ keyword.other.tsql
--                                     ^^^^^^ constant.language.with.tsql
--                                            ^^ keyword.operator.assignment.as.sql
--                                               ^^^^^^ keyword.other.verb.dml.sql
--                                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                       ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON <table name> AFTER INSERT
--   AS EXTERNAL NAME <assembly name> . <class name> . <method name> ;
CREATE TRIGGER tr ON t AFTER INSERT AS EXTERNAL NAME a.c.m;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^ keyword.other.sql
--                   ^ meta.table-name.sql
--                     ^^^^^ keyword.other.ddl.sql
--                           ^^^^^^ keyword.other.ddl.sql
--                                  ^^ keyword.operator.assignment.as.sql
--                                     ^^^^^^^^ keyword.other.tsql
--                                              ^^^^ keyword.other.tsql
--                                                   ^ meta.other-name.sql
--                                                    ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                                     ^ meta.other-name.sql
--                                                      ^ meta.other-name.sql punctuation.accessor.dot.sql
--                                                       ^ meta.other-name.sql
--                                                        ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON ALL SERVER WITH EXECUTE AS <string> AFTER <event group>
--   AS <sql statement> ;
CREATE TRIGGER tr ON ALL SERVER WITH EXECUTE AS 'u' AFTER DDL_DATABASE_LEVEL_EVENTS AS PRINT 'x';
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                              ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.clause.with.sql
--                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                                     ^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.print.sql
--                                                                                              ^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^ keyword.other.sql
--                   ^^^ storage.modifier.tsql
--                       ^^^^^^ storage.type.tsql
--                              ^^^^ keyword.other.tsql
--                                   ^^^^^^^ constant.language.with.tsql
--                                           ^^ keyword.operator.assignment.as.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                               ^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^^^^^ keyword.other.ddl.sql
--                                                        ^^^^^^^^^^^^^^^^^^^^^^^^^ constant.language.event.tsql
--                                                                                  ^^ keyword.operator.assignment.as.sql
--                                                                                     ^^^^^ support.function.tsql
--                                                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                            ^ meta.string.sql string.quoted.single.sql
--                                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                              ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE TRIGGER <trigger name> ON <table name> WITH NATIVE_COMPILATION , SCHEMABINDING
--   AFTER INSERT AS BEGIN ATOMIC WITH ( <atomic block option> [ , ... ] ) <sql statement> ; END ;
CREATE TRIGGER tr ON t WITH NATIVE_COMPILATION, SCHEMABINDING AFTER INSERT AS BEGIN ATOMIC WITH (TRANSACTION ISOLATION LEVEL = SNAPSHOT, LANGUAGE = N'us_english') SELECT 1; END;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^^^ meta.statement.create.sql - meta.trigger
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.clause.with.sql
--                                                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql
--                                                                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.clause.with.sql
--                                                                                                                                                                ^ meta.statement.create.sql meta.trigger.sql
--                                                                                                                                                                 ^^^^^^^^ meta.statement.create.sql meta.trigger.sql meta.statement.select.sql
--                                                                                                                                                                         ^^^^^^ meta.statement.create.sql meta.trigger.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ entity.name.struct.other.sql
--                ^^ keyword.other.sql
--                   ^ meta.table-name.sql
--                     ^^^^ keyword.other.tsql
--                          ^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^^^^^^^^^^^^^ constant.language.with.tsql
--                                                            ^^^^^ keyword.other.ddl.sql
--                                                                  ^^^^^^ keyword.other.ddl.sql
--                                                                         ^^ keyword.operator.assignment.as.sql
--                                                                            ^^^^^ meta.block.sql keyword.control.flow.begin.sql
--                                                                                  ^^^^^^ meta.block.sql keyword.control.flow.begin.sql
--                                                                                         ^^^^ meta.block.sql keyword.other.tsql
--                                                                                              ^ meta.block.sql meta.group.sql punctuation.section.group.begin.sql
--                                                                                               ^^^^^^^^^^^ meta.block.sql meta.group.sql constant.language.with.tsql
--                                                                                                           ^^^^^^^^^ meta.block.sql meta.group.sql constant.language.with.tsql
--                                                                                                                     ^^^^^ meta.block.sql meta.group.sql constant.language.with.tsql
--                                                                                                                           ^ meta.block.sql meta.group.sql keyword.operator.assignment.tsql
--                                                                                                                             ^^^^^^^^ meta.block.sql meta.group.sql string.unquoted.sql
--                                                                                                                                     ^ meta.block.sql meta.group.sql punctuation.separator.sequence.sql
--                                                                                                                                       ^^^^^^^^ meta.block.sql meta.group.sql constant.language.with.tsql
--                                                                                                                                                ^ meta.block.sql meta.group.sql keyword.operator.assignment.tsql
--                                                                                                                                                  ^^ meta.block.sql meta.group.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                                                    ^^^^^^^^^^ meta.block.sql meta.group.sql meta.string.sql string.quoted.single.sql
--                                                                                                                                                              ^ meta.block.sql meta.group.sql meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                                                               ^ meta.block.sql meta.group.sql punctuation.section.group.end.sql
--                                                                                                                                                                 ^^^^^^ meta.block.sql keyword.other.verb.dml.sql
--                                                                                                                                                                        ^ meta.block.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                                                         ^ meta.block.sql punctuation.terminator.statement.sql
--                                                                                                                                                                           ^^^ meta.block.sql keyword.control.flow.end.sql
--                                                                                                                                                                              ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ----------------------------------------------------------------------------
-- CREATE TYPE statements
-- ----------------------------------------------------------------------------

-- CREATE TYPE <type name> AS <table type definition> ;
CREATE TYPE some_type AS TABLE (
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^ entity.name.type.sql
--                    ^^ keyword.operator.assignment.as.sql
--                       ^^^^^ support.type.sql
--                             ^ meta.group.table-columns.sql punctuation.section.group.begin.sql
    some_id int,
-- <- meta.statement.create.sql meta.type.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql meta.group.table-columns.sql
--  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    some_text varchar(64)
-- <- meta.statement.create.sql meta.type.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--            ^^^^^^^ storage.type.sql
--                   ^ storage.type.sql punctuation.section.group.begin.tsql
--                    ^^ storage.type.sql constant.numeric.sql
--                      ^ storage.type.sql punctuation.section.group.end.tsql
);
-- <- meta.statement.create.sql meta.type.sql punctuation.section.group.end.sql

-- CREATE TYPE <type name> FROM <base type>
CREATE TYPE class FROM int;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.type
--^^^^^ meta.statement.create.sql - meta.type
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.type.sql
--                        ^ - meta.statement
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^ entity.name.type.sql - keyword
--                     ^^^ storage.type.sql
--                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE USER statements
-- ----------------------------------------------------------------------------

-- CREATE USER <user name> FROM EXTERNAL PROVIDER WITH OBJECT_ID = '<object id>' ;
CREATE USER "some-name-here" FROM external provider with OBJECT_ID="ba5615a6-f2ca-4517-97d1-36fc8a595fc9";
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.role
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.clause.with
--                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--                                                                                                       ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql punctuation.definition.identifier.begin.sql
--           ^^^^^^^^^^^^^^ entity.name.role.sql
--                         ^ entity.name.role.sql punctuation.definition.identifier.end.sql
--                           ^^^^ keyword.other.ddl.sql
--                                ^^^^^^^^ storage.modifier.tsql
--                                         ^^^^^^^^ storage.type.tsql
--                                                  ^^^^ keyword.other.sql
--                                                       ^^^^^^^^^ constant.language.with.tsql
--                                                                ^ keyword.operator.assignment.tsql
--                                                                 ^ string.quoted.tsql punctuation.definition.identifier.begin.sql
--                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.tsql
--                                                                                                      ^ string.quoted.tsql punctuation.definition.identifier.end.sql
--                                                                                                       ^ punctuation.terminator.statement.sql

-- ALTER ROLE <role name> ADD MEMBER <database principal> ;
ALTER ROLE "db_datareader" ADD MEMBER "some-name-here";
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.role
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql
--                                                    ^ - meta.statement
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^^^^^^ meta.role-name.sql
--                         ^^^ keyword.other.ddl.sql
--                             ^^^^^^ keyword.other.ddl.sql
--                                    ^^^^^^^^^^^^^^^^ meta.role-name.sql
--                                    ^ punctuation.definition.identifier.begin.sql
--                                                   ^ punctuation.definition.identifier.end.sql
--                                                    ^ punctuation.terminator.statement.sql

-- ALTER USER <user name> WITH DEFAULT_SCHEMA = <schema name> ;
ALTER USER [yourUser] WITH DEFAULT_SCHEMA = myschema;
-- <- meta.statement.alter.sql - meta.role
--^^^^ meta.statement.alter.sql - meta.clause.with - meta.role
--    ^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql - meta.clause.with
--                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.role.sql meta.clause.with.sql
--                                                  ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.verb.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^ meta.role-name.sql
--                    ^^^^ keyword.other.tsql
--                         ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                        ^ keyword.operator.assignment.tsql
--                                          ^^^^^^^^ string.unquoted.sql
--                                                  ^ punctuation.terminator.statement.sql

-- CREATE USER <user name> WITH SID = <binary constant> , TYPE = E ;
create user user_name_in_sql
-- <- meta.statement.create.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^^^^^^^ entity.name
  with sid = 0x67453e129be8d312a456426614174000,
-- <- meta.statement.create.sql meta.role.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--^^^^ keyword.other.sql
--     ^^^ constant.language.with.tsql
--         ^ keyword.operator.assignment.tsql
--           ^^ meta.number.integer.hexadecimal.tsql constant.numeric.base.tsql
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.number.integer.hexadecimal.tsql constant.numeric.value.tsql
--                                             ^ punctuation.separator.sequence.sql
  type = E;
-- <- meta.statement.create.sql meta.role.sql meta.clause.with.sql
--^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--        ^ - meta.statement - meta.clause.with
-- ^^^ constant.language.with.tsql
--     ^ keyword.operator.assignment.tsql
--       ^ string.unquoted.sql
--        ^ punctuation.terminator.statement.sql

-- CREATE USER <user name> WITHOUT LOGIN ;
CREATE USER u WITHOUT LOGIN;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.clause.without - meta.role
--     ^^^^^^^ meta.statement.create.sql meta.role.sql - meta.clause.without
--            ^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.without.sql
--                         ^ - meta.statement - meta.clause.without
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--            ^^^^^^^ keyword.other.sql
--                    ^^^^^ storage.modifier.tsql
--                         ^ punctuation.terminator.statement.sql

-- CREATE USER <user name> ;
CREATE USER u;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^ meta.statement.create.sql meta.role.sql
--           ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--           ^ punctuation.terminator.statement.sql

-- CREATE USER <user name> FROM LOGIN <login name> ;
CREATE USER u FROM LOGIN l;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                        ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^ storage.type.tsql
--                       ^ meta.role-name.sql
--                        ^ punctuation.terminator.statement.sql
-- CREATE USER <user name> FROM ASYMMETRIC KEY <asym key name> ;
CREATE USER u FROM ASYMMETRIC KEY k;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--            ^^^^ keyword.other.ddl.sql
--                 ^^^^^^^^^^ storage.modifier.tsql
--                            ^^^ storage.type.tsql
--                                ^ meta.other-name.sql
--                                 ^ punctuation.terminator.statement.sql
-- CREATE USER <user name> FOR LOGIN <login name> ;
CREATE USER u FOR LOGIN l;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                       ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^ storage.type.tsql
--                      ^ meta.role-name.sql
--                       ^ punctuation.terminator.statement.sql
-- CREATE USER <user name> FOR CERTIFICATE <cert name> ;
CREATE USER u FOR CERTIFICATE c;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
--            ^^^ keyword.other.ddl.sql
--                ^^^^^^^^^^^ storage.type.tsql
--                            ^ meta.other-name.sql
--                             ^ punctuation.terminator.statement.sql
-- CREATE USER <user name> FROM EXTERNAL PROVIDER
CREATE USER u
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^ meta.statement.create.sql meta.role.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
    FROM
-- <- meta.statement.create.sql meta.role.sql
--^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^ keyword.other.ddl.sql
    EXTERNAL
-- <- meta.statement.create.sql meta.role.sql
--^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^ storage.modifier.tsql
    PROVIDER;
-- <- meta.statement.create.sql meta.role.sql
--^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--          ^ - meta.statement
--  ^^^^^^^^ storage.type.tsql
--          ^ punctuation.terminator.statement.sql
-- CREATE USER <user name> FOR ASYMMETRIC KEY <asym key name>
CREATE USER u
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.role
--^^^^^ meta.statement.create.sql - meta.role
--     ^^^^^^ meta.statement.create.sql meta.role.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql
    FOR
-- <- meta.statement.create.sql meta.role.sql
--^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^ keyword.other.ddl.sql
    ASYMMETRIC
-- <- meta.statement.create.sql meta.role.sql
--^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^^^^^^^^ storage.modifier.tsql
    KEY
-- <- meta.statement.create.sql meta.role.sql
--^^^^^ meta.statement.create.sql meta.role.sql
--  ^^^ storage.type.tsql
    k;
-- <- meta.statement.create.sql meta.role.sql
--^^^ meta.statement.create.sql meta.role.sql
--   ^ - meta.statement
--  ^ meta.other-name.sql
--   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE VIEW statements
-- ----------------------------------------------------------------------------

-- CREATE VIEW <view name> AS <select statement>
CREATE VIEW v AS SELECT a FROM t
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
--^^^^^ meta.statement.create.sql - meta.statement.select - meta.view
--     ^^^^^^^^^^ meta.statement.create.sql meta.view.sql - meta.statement.select
--               ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^ keyword.other.verb.dml.sql
--                      ^ meta.column-name.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- CREATE OR ALTER VIEW <view name> AS <select statement> ;
CREATE OR ALTER VIEW v AS SELECT 1 AS a;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.view
--^^^^^^^^^^^^^^ meta.statement.create.sql - meta.view
--              ^^^^^^^^^^ meta.statement.create.sql meta.view.sql
--                        ^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql
--                                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^ keyword.other.ddl.sql
--        ^^^^^ keyword.other.verb.ddl.sql
--              ^^^^ keyword.other.ddl.sql
--                   ^ entity.name.struct.other.sql
--                     ^^ keyword.operator.assignment.as.sql
--                        ^^^^^^ keyword.other.verb.dml.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^ meta.alias.column.sql
--                                     ^ punctuation.terminator.statement.sql

-- CREATE VIEW <view name> WITH <view attribute> AS <select statement>
CREATE VIEW v WITH SCHEMABINDING AS SELECT a FROM dbo.t;
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.view
--^^^^^ meta.statement.create.sql - meta.clause.with - meta.view
--     ^^^^^^^ meta.statement.create.sql meta.view.sql - meta.clause.with
--            ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.clause.with.sql - meta.statement.select
--                               ^^^ meta.statement.create.sql meta.view.sql - meta.clause.with - meta.statement.select
--                                  ^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.view.sql meta.statement.select.sql - meta.clause.with
--                                                     ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^^^ keyword.other.sql
--                 ^^^^^^^^^^^^^ constant.language.with.tsql
--                               ^^ keyword.operator.assignment.as.sql
--                                  ^^^^^^ keyword.other.verb.dml.sql
--                                         ^ meta.column-name.sql
--                                           ^^^^ keyword.other.dml.sql
--                                                ^^^ meta.table-name.sql
--                                                   ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                                    ^ meta.table-name.sql
--                                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DBCC statements
-- ----------------------------------------------------------------------------

-- DBCC <dbcc command> ( <argument> ) WITH <dbcc option> ;
DBCC CHECKDB (db) WITH NO_INFOMSGS;
-- <- meta.statement.dbcc.sql keyword.other.verb.admin.sql - meta.clause.with
--^^^^^^^^^^^^^^^^ meta.statement.dbcc.sql - meta.clause.with
--                ^^^^^^^^^^^^^^^^ meta.statement.dbcc.sql meta.clause.with.sql
--                                ^ - meta.statement - meta.clause.with
--^^ keyword.other.verb.admin.sql
--   ^^^^^^^ support.function.dbcc.tsql
--           ^ punctuation.section.arguments.begin.sql
--            ^^ meta.column-name.sql
--              ^ punctuation.section.arguments.end.sql
--                ^^^^ keyword.other.tsql
--                     ^^^^^^^^^^^ constant.language.with.tsql
--                                ^ punctuation.terminator.statement.sql

-- DBCC <dbcc command> ;
DBCC FREEPROCCACHE;
-- <- meta.statement.dbcc.sql keyword.other.verb.admin.sql
--^^^^^^^^^^^^^^^^ meta.statement.dbcc.sql
--                ^ - meta.statement
--^^ keyword.other.verb.admin.sql
--   ^^^^^^^^^^^^^ support.function.dbcc.tsql
--                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DEALLOCATE statements
-- ----------------------------------------------------------------------------

-- DEALLOCATE <cursor variable name> ;
DEALLOCATE @c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^ meta.statement.cursor.sql
--           ^ - meta.statement
--^^^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.cursor-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--          ^ meta.cursor-name.sql variable.other.readwrite.sql
--           ^ punctuation.terminator.statement.sql

-- DEALLOCATE GLOBAL <cursor name>
DEALLOCATE GLOBAL c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                 ^ - meta.statement
--^^^^^^^^ keyword.other.verb.dml.sql
--         ^^^^^^ storage.modifier.tsql
--                ^ meta.cursor-name.sql
--                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DECLARE statements
-- ----------------------------------------------------------------------------

-- DECLARE <local variable> <data type> = <value>
DECLARE @Example INT = 5
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable
--      ^^^^^^^^ variable.other.readwrite
--               ^^^ storage.type
--                   ^ keyword.operator
--                     ^ constant.numeric

-- DECLARE <local variable> <data type>
DECLARE @name SYSNAME -- database name
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable
--      ^ punctuation.definition.variable
--       ^^^^ variable.other.readwrite
--            ^^^^^^^ storage.type
--                    ^^ comment.line.double-dash punctuation.definition.comment
-- DECLARE <local variable> <data type> ( <length> )
DECLARE @path NVARCHAR(256) -- path for backup files
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable
--      ^ variable.other.readwrite punctuation.definition.variable
--       ^^^^ variable.other.readwrite
--            ^^^^^^^^^^^^^ storage.type
--                     ^^^ constant.numeric
-- DECLARE <local variable> <data type> ( <length> )
DECLARE @fileName NVARCHAR(256) -- filename for backup
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^ variable.other.readwrite.declaration.tsql
--                ^^^^^^^^ storage.type.sql
--                        ^ storage.type.sql punctuation.section.group.begin.tsql
--                         ^^^ storage.type.sql constant.numeric.sql
--                            ^ storage.type.sql punctuation.section.group.end.tsql
-- DECLARE <local variable> <data type> ( <length> )
DECLARE @fileDate VARCHAR(20) -- used for file name
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^ variable.other.readwrite.declaration.tsql
--                ^^^^^^^ storage.type.sql
--                       ^ storage.type.sql punctuation.section.group.begin.tsql
--                        ^^ storage.type.sql constant.numeric.sql
--                          ^ storage.type.sql punctuation.section.group.end.tsql

-- DECLARE <cursor name> CURSOR SCROLL DYNAMIC FOR <select statement>
--   FOR UPDATE OF <column name>
DECLARE db_cursor CURSOR SCROLL DYNAMIC FOR
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^^^^^^^^^ meta.cursor-name.sql
--                ^^^^^^ storage.type.cursor.sql
--                       ^^^^^^ storage.modifier.tsql
--                              ^^^^^^^ storage.modifier.tsql
--                                      ^^^ keyword.other.sql
    SELECT name
-- <- meta.statement.declare.sql - meta.statement.select
--^^ meta.statement.declare.sql - meta.statement.select
--  ^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^ meta.column-name.sql
    FROM MASTER.dbo.sysdatabases
-- <- meta.statement.declare.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^^^ meta.table-name.sql
--             ^ meta.table-name.sql punctuation.accessor.dot.sql
--              ^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^^^ meta.table-name.sql
    WHERE name NOT IN ('master','model','msdb','tempdb')
-- <- meta.statement.declare.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^ meta.column-name.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^ keyword.operator.comparison.sql
--                    ^ punctuation.section.group.begin.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.separator.sequence.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^^^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.separator.sequence.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.section.group.end.sql
    FOR UPDATE OF name
-- <- meta.statement.declare.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--  ^^^ keyword.other.dml.sql
--      ^^^^^^ keyword.other.dml.sql
--             ^^ keyword.other.dml.sql
--                ^^^^ meta.column-name.sql
-- DECLARE <local variable> <data type>
DECLARE @blah int
-- <- meta.statement.declare.sql keyword.declaration.variable - meta.cursor-declaration
--^^^^^^^^^^^^^^^ meta.statement.declare.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^ variable.other.readwrite.declaration.tsql
--            ^^^ storage.type.sql

-- DECLARE <cursor name> CURSOR FAST_FORWARD READ_ONLY FOR <select statement>
DECLARE db_cursor CURSOR FAST_FORWARD READ_ONLY FOR
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^^^^^^^^^ meta.cursor-name.sql
--                ^^^^^^ storage.type.cursor.sql
--                       ^^^^^^^^^^^^ storage.modifier.tsql
--                                    ^^^^^^^^^ storage.modifier.tsql
--                                              ^^^ keyword.other.sql
    SELECT name
-- <- meta.statement.declare.sql - meta.statement.select
--^^ meta.statement.declare.sql - meta.statement.select
--  ^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^ meta.column-name.sql
    FROM MASTER.dbo.sysdatabases
-- <- meta.statement.declare.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^^^ meta.table-name.sql
--             ^ meta.table-name.sql punctuation.accessor.dot.sql
--              ^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^^^ meta.table-name.sql
    WHERE name NOT IN ('master','model','msdb','tempdb')
-- <- meta.statement.declare.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^ meta.column-name.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^ keyword.operator.comparison.sql
--                    ^ punctuation.section.group.begin.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.separator.sequence.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^^^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.separator.sequence.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.section.group.end.sql

-- OPEN <cursor name>
OPEN db_cursor
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^ keyword.other - meta.cursor-declaration
--   ^^^^^^^^^ meta.cursor-name

-- DECLARE <local variable> <data type>
DECLARE @FileExists INT
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                  ^^^ storage.type.sql
-- SET <set option> ON
SET NOCOUNT ON
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^^^ constant.language.switch
--          ^^ constant.language.boolean
-- SET <set option> , <set option> ON
set nocount, xact_abort on
-- <- meta.statement.set.sql keyword.other.verb.session.sql
-- <- meta.statement.set
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set
--  ^^^^^^^ constant.language.switch
--         ^ punctuation.separator.sequence
--           ^^^^^^^^^^ constant.language.switch
--                      ^^ constant.language.boolean

-- DECLARE <local variable> <data type> ( MAX )
DECLARE @Data NVARCHAR(MAX)
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^ variable.other.readwrite.declaration.tsql
--            ^^^^^^^^^^^^^ storage.type.sql
--                    ^ punctuation.section.group.begin
--                     ^^^ constant.language.max.sql
--                        ^ punctuation.section.group.end
-- SELECT <local variable> = ( <query> FOR XML PATH ( '<element name>' ) ,
--   ROOT ( '<root name>' ) )
SELECT @Data = (
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^^^^ variable.other.readwrite.sql
--           ^ keyword.operator.comparison.sql
--             ^ punctuation.section.group.begin.sql
    SELECT [CustomerID] as "@CustomerID",
-- <- meta.statement.select.sql
--^^ meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--          ^^^^^^^^^^ meta.column-name.sql
--                    ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                      ^^ keyword.operator.assignment.as.sql
--                         ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                          ^^^^^^^^^^^ meta.alias.column.sql
--                                     ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                                      ^ punctuation.separator.sequence.sql
       [CustomerName],
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                   ^ punctuation.separator.sequence.sql
       [CustomerCategoryName],
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^^^^^^^^^^ meta.column-name.sql
--                          ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                           ^ punctuation.separator.sequence.sql
       [PrimaryContact],
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^^^^ meta.column-name.sql
--                    ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                     ^ punctuation.separator.sequence.sql
       [AlternateContact],
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                      ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                       ^ punctuation.separator.sequence.sql
       [PhoneNumber],
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^ meta.column-name.sql
--                 ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                  ^ punctuation.separator.sequence.sql
       [FaxNumber],
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                ^ punctuation.separator.sequence.sql
       [BuyingGroupName] AS '*',
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^^^^^ meta.column-name.sql
--                     ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                           ^ meta.alias.column.sql
--                            ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                             ^ punctuation.separator.sequence.sql
       [WebsiteURL] WebsiteLink, -- TODO: scope alias correctly when no explicit 'AS'
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^ meta.column-name.sql
--                ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                  ^^^^^^^^^^^ meta.column-name.sql
--                             ^ punctuation.separator.sequence.sql
       [DeliveryMethod] 'MethodOfDelivery' -- TODO: scope alias correctly when no explicit 'AS'
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^^^^ meta.column-name.sql
--                    ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    FROM [WideWorldImporters].[Website].[Customers]
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--        ^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                          ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                           ^ meta.table-name.sql punctuation.accessor.dot.sql
--                            ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                             ^^^^^^^ meta.table-name.sql
--                                    ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                     ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                      ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                                       ^^^^^^^^^ meta.table-name.sql
--                                                ^ meta.table-name.sql punctuation.definition.identifier.end.sql
    WHERE CustomerID < 3 FOR XML PATH('Customer'), ROOT('Customers')
-- <- meta.statement.select.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^^ meta.column-name.sql
--                   ^ keyword.operator.comparison.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^^^ keyword.other.dml.sql
--                           ^^^ keyword.other.dml.tsql
--                               ^^^^ storage.modifier.tsql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                              ^ punctuation.section.group.end.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^^^ storage.modifier.tsql
--                                                     ^ punctuation.section.group.begin.sql
--                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                       ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                 ^ punctuation.section.group.end.sql
)
-- <- meta.statement.select.sql meta.group punctuation.section.group.end

-------------------
-- CREATE UNIQUE NONCLUSTERED INDEX <index name> ON <object> ( <column name> ASC ) ;
CREATE UNIQUE NONCLUSTERED INDEX IX_some_index ON dbo.some_table(
-- <- meta.statement.create.sql - meta.index
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.index
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^^ keyword.other
--            ^^^^^^^^^^^^ keyword.other
--                         ^^^^^ keyword.other
--                               ^^^^^^^^^^^^^ entity.name.struct
--                                             ^^ keyword.other
--                                                ^^^^^^^^^^^^^^ meta.table-name
--                                                              ^ meta.group punctuation.section.group.begin
    some_column ASC
-- <- meta.statement.create.sql meta.index.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.index.sql
--  ^^^^^^^^^^^ meta.group meta.column-name
--              ^^^ meta.group keyword.other.order
)
-- <- meta.statement.create.sql meta.index.sql meta.group punctuation.section.group.end
--^ - meta.group
;
-- <- punctuation.terminator.statement.sql

-- WITH <expression name> AS ( <cte query definition> ) <select statement>  (bracketed name)
WITH [c] AS (SELECT 1) SELECT * FROM [c];
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.with
--                     ^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause - meta.statement.select meta.statement.select
--                                      ^ - meta.statement
--   ^^^ meta.cte-table-name.sql
--       ^^ keyword.operator.assignment.as.sql
--                     ^^^^^^ keyword.other.verb.dml.sql

-- WITH <common table expression> <select statement>
WITH cols
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^ keyword.other.dml
--   ^^^^ meta.cte-table-name
AS
-- <- meta.statement.select.sql meta.clause.with.sql keyword.operator.assignment.as
(
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.section.group.begin.sql
    SELECT table_name, column_name,
-- <- meta.statement.select.sql meta.clause.with.sql
--^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^^^^^^^ meta.column-name.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^^^^^ meta.column-name.sql
--                                ^ punctuation.separator.sequence.sql
    ROW_NUMBER() OVER(ORDER BY table_name, column_name) AS sequence,
-- <- meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--  ^^^^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^ punctuation.section.arguments.end.sql
--               ^^^^ keyword.other.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^ keyword.other.sql
--                          ^^ keyword.other.sql
--                             ^^^^^^^^^^ meta.column-name.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^^^^ meta.column-name.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                      ^^ keyword.operator.assignment.as.sql
--                                                         ^^^^^^^^ meta.alias.column.sql
--                                                                 ^ punctuation.separator.sequence.sql
    COUNT(*) OVER() AS total_columns
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ support.function.aggregate.sql
--       ^ punctuation.section.arguments.begin.sql
--        ^ constant.other.wildcard.asterisk.sql
--         ^ punctuation.section.arguments.end.sql
--           ^^^^ keyword.other.sql
--               ^ punctuation.section.group.begin.sql
--                ^ punctuation.section.group.end.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^^^^^^^^^^^^^ meta.alias.column.sql
    FROM [INFORMATION_SCHEMA].columns
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--        ^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                          ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                           ^ meta.table-name.sql punctuation.accessor.dot.sql
--                            ^^^^^^^ meta.table-name.sql
)
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.section.group.end.sql
SELECT table_name, column_name, total_columns
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ meta.column-name.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^^^^^^^^^^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^^^^^^^^ meta.column-name.sql
FROM cols
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^ meta.table-name.sql
ORDER BY sequence
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^^^^^^^^ meta.column-name.sql

-- SET <local variable> += <expression>
set @test += 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
-- SET <local variable> -= <expression>
set @test -= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
-- SET <local variable> *= <expression>
set @test *= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
-- SET <local variable> /= <expression>
set @test /= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
-- SET <local variable> %= <expression>
set @test %= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
-- SET <local variable> ^= <expression>
set @test ^= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
-- SET <local variable> |= <expression>
set @test |= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value

---------------
-- CREATE PROCEDURE <schema name> . <procedure name> <procedure parameter> , <procedure parameter>
--   AS <select statement> OPTION ( OPTIMIZE FOR ( <local variable> = <literal constant> ,
--   <local variable> UNKNOWN ) ) ;
CREATE PROCEDURE dbo.RetrievePersonAddress
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ entity.name.function.sql
--                  ^ entity.name.function.sql punctuation.accessor.dot.sql
--                   ^^^^^^^^^^^^^^^^^^^^^ entity.name.function.sql
    @city_name NVARCHAR(30),
-- <- meta.statement.create.sql meta.function.sql - meta.function.parameters
--^^ meta.statement.create.sql meta.function.sql - meta.function.parameters
--  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--  ^ variable.parameter.sql punctuation.definition.variable.tsql
--   ^^^^^^^^^ variable.parameter.sql
--             ^^^^^^^^ storage.type.sql
--                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                      ^^ storage.type.sql constant.numeric.sql
--                        ^ storage.type.sql punctuation.section.group.end.tsql
--                         ^ punctuation.separator.sequence.sql
    @postal_code NVARCHAR(15)
-- <- meta.statement.create.sql meta.function.parameters.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--  ^ variable.parameter.sql punctuation.definition.variable.tsql
--   ^^^^^^^^^^^ variable.parameter.sql
--               ^^^^^^^^ storage.type.sql
--                       ^ storage.type.sql punctuation.section.group.begin.tsql
--                        ^^ storage.type.sql constant.numeric.sql
--                          ^ storage.type.sql punctuation.section.group.end.tsql
AS
-- <- meta.statement.create.sql keyword.operator.assignment.as.sql
SELECT * FROM Person.Address
-- <- meta.statement.create.sql meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^ meta.table-name.sql
--                  ^ meta.table-name.sql punctuation.accessor.dot.sql
--                   ^^^^^^^ meta.table-name.sql
WHERE City = @city_name AND PostalCode = @postal_code
-- <- meta.statement.create.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^ meta.column-name.sql
--         ^ keyword.operator.comparison.sql
--           ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--            ^^^^^^^^^ variable.other.readwrite.sql
--                      ^^^ keyword.operator.logical.sql
--                          ^^^^^^^^^^ meta.column-name.sql
--                                     ^ keyword.operator.comparison.sql
--                                       ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                        ^^^^^^^^^^^ variable.other.readwrite.sql
OPTION ( OPTIMIZE FOR (@city_name = 'Seattle', @postal_code UNKNOWN) );
-- <- meta.statement.create.sql meta.function.body.sql meta.statement.select.sql keyword.other.dml.tsql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--                                                                    ^ meta.statement.create.sql meta.function.body.sql - meta.statement.select
--^^^^ keyword.other.dml.tsql
--     ^ punctuation.section.group.begin.sql
--       ^^^^^^^^ keyword.other.tsql
--                ^^^ keyword.other.tsql
--                    ^ punctuation.section.group.begin.tsql
--                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                      ^^^^^^^^^ variable.other.readwrite.sql
--                                ^ keyword.operator.comparison.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                              ^^^^^^^^^^^ variable.other.readwrite.sql
--                                                          ^^^^^^^ keyword.other.tsql
--                                                                 ^ punctuation.section.group.end.tsql
--                                                                   ^ punctuation.section.group.end.sql
--                                                                    ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql

-- DECLARE <local variable> <data type> ;
DECLARE @g geography;
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                  ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^ variable.other.readwrite.declaration.tsql
--         ^^^^^^^^^ support.type.sql
--                  ^ punctuation.terminator.statement.sql
-- SET <local variable> = <scope resolution>: <type name> :: <static member> ( <expression> , ... )
SET @g = geography::Point(47.65100, -122.34900, 4326)
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^ variable.other.readwrite.sql
--     ^ keyword.operator.assignment.sql
--       ^^^^^^^^^ storage.type.tsql
--                ^^ punctuation.accessor.double-colon.tsql
--                  ^^^^^ meta.function-call.sql support.function.sql
--                       ^ punctuation.section.arguments.begin.sql
--                        ^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                          ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                           ^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.separator.arguments.sql
--                                  ^ keyword.operator.arithmetic.sql
--                                   ^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                      ^ meta.number.float.decimal.sql constant.numeric.value.sql punctuation.separator.decimal.sql
--                                       ^^^^^ meta.number.float.decimal.sql constant.numeric.value.sql
--                                            ^ punctuation.separator.arguments.sql
--                                              ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.section.arguments.end.sql
-- SELECT <local variable> . <method name> ( ) ;
SELECT @g.ToString();
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^ variable.other.readwrite.sql
--       ^ punctuation.accessor.dot.tsql
--        ^^^^^^^^ meta.function-call.sql support.function.sql
--                ^ meta.function-call.sql meta.group.sql punctuation.section.arguments.begin.sql
--                 ^ meta.function-call.sql meta.group.sql punctuation.section.arguments.end.sql
--                  ^ punctuation.terminator.statement.sql

-- DECLARE <local variable> <data type> , <local variable> <data type>
DECLARE @FromTimeUTC DATETIME2, @ToTimeUTC DATETIME2
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable.sql
--      ^^^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                   ^^^^^^^^^ storage.type.sql
--                            ^ punctuation.separator.sequence.tsql
--                              ^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                                         ^^^^^^^^^ storage.type.sql

-- DECLARE <table variable name> <table type definition>
declare @foo table (a int, b int)
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^ variable.other.readwrite.declaration.tsql
--           ^^^^^ storage.type.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ meta.column-name.sql variable.other.member.declaration.sql
--                    ^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                           ^^^ storage.type.sql
--                              ^ punctuation.section.group.end.sql
-- DECLARE <table variable name> <table type definition>
declare @bar table (a int, b int)
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^ variable.other.readwrite.declaration.tsql
--           ^^^^^ storage.type.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ meta.column-name.sql variable.other.member.declaration.sql
--                    ^^^ storage.type.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^ meta.column-name.sql variable.other.member.declaration.sql
--                           ^^^ storage.type.sql
--                              ^ punctuation.section.group.end.sql
-- DECLARE <table variable name> <table type definition>
declare @inserted table (action nvarchar(10), a int, b int)
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^ variable.other.readwrite.declaration.tsql
--                ^^^^^ storage.type.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                              ^^^^^^^^ storage.type.sql
--                                      ^ storage.type.sql punctuation.section.group.begin.tsql
--                                       ^^ storage.type.sql constant.numeric.sql
--                                         ^ storage.type.sql punctuation.section.group.end.tsql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                              ^^^ storage.type.sql
--                                                 ^ punctuation.separator.sequence.sql
--                                                   ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                     ^^^ storage.type.sql
--                                                        ^ punctuation.section.group.end.sql

-- DECLARE <local variable> <data type> ( <length> ) ;
DECLARE @deadlock_var NCHAR(3);
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                            ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                    ^^^^^ storage.type.sql
--                         ^ storage.type.sql punctuation.section.group.begin.tsql
--                          ^ storage.type.sql constant.numeric.sql
--                           ^ storage.type.sql punctuation.section.group.end.tsql
--                            ^ punctuation.terminator.statement.sql
-- SET <local variable> = N'<string>' ;
SET @deadlock_var = N'LOW';
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                        ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^^^^^^^^^ variable.other.readwrite.sql
--                ^ keyword.operator.assignment.sql
--                  ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.terminator.statement.sql

-- DECLARE <local variable> <data type> , <local variable> <data type> ( <length> ) = <value> ;
DECLARE @a INT, @b VARCHAR(10) = 'x';
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                                  ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^ variable.other.readwrite.declaration.tsql
--         ^^^ storage.type.sql
--            ^ punctuation.separator.sequence.tsql
--              ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--               ^ variable.other.readwrite.declaration.tsql
--                 ^^^^^^^ storage.type.sql
--                        ^ storage.type.sql punctuation.section.group.begin.tsql
--                         ^^ storage.type.sql constant.numeric.sql
--                           ^ storage.type.sql punctuation.section.group.end.tsql
--                             ^ keyword.operator.assignment.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                ^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- DECLARE <cursor variable name> CURSOR ;
DECLARE @c CURSOR;
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^ meta.statement.declare.sql
--               ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^ variable.other.readwrite.declaration.tsql
--         ^^^^^^ support.type.sql
--               ^ punctuation.terminator.statement.sql

-- DECLARE <cursor name> CURSOR <cursor option> ... FOR <select statement> ;
DECLARE c CURSOR FORWARD_ONLY STATIC FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.variable.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select
--                                       ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                                      ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ meta.cursor-name.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^^^^^^^^^^ storage.modifier.tsql
--                            ^^^^^^ storage.modifier.tsql
--                                   ^^^ keyword.other.sql
--                                       ^^^^^^ keyword.other.verb.dml.sql
--                                              ^ meta.column-name.sql
--                                                ^^^^ keyword.other.dml.sql
--                                                     ^ meta.table-name.sql
--                                                      ^ punctuation.terminator.statement.sql
DECLARE c CURSOR LOCAL FOR SELECT a FROM t;
-- <- meta.statement.declare.sql keyword.declaration.variable.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select
--                         ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                        ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ meta.cursor-name.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^^^ storage.modifier.tsql
--                     ^^^ keyword.other.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                ^ meta.column-name.sql
--                                  ^^^^ keyword.other.dml.sql
--                                       ^ meta.table-name.sql
--                                        ^ punctuation.terminator.statement.sql
DECLARE c CURSOR KEYSET READ_ONLY FOR SELECT a FROM t
-- <- meta.statement.declare.sql keyword.declaration.variable.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select
--                                    ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ meta.cursor-name.sql
--        ^^^^^^ storage.type.cursor.sql
--               ^^^^^^ storage.modifier.tsql
--                      ^^^^^^^^^ storage.modifier.tsql
--                                ^^^ keyword.other.sql
--                                    ^^^^^^ keyword.other.verb.dml.sql
--                                           ^ meta.column-name.sql
--                                             ^^^^ keyword.other.dml.sql
--                                                  ^ meta.table-name.sql
OPEN c;
-- <- meta.statement.declare.sql meta.statement.select.sql meta.alias.table.sql
--^^^^ meta.statement.declare.sql meta.statement.select.sql
--    ^ - meta.statement
--^^ meta.alias.table.sql
--   ^ meta.column-name.sql
--    ^ punctuation.terminator.statement.sql
-- DECLARE <cursor name> INSENSITIVE SCROLL CURSOR FOR <select statement>
--   FOR READ_ONLY
DECLARE c INSENSITIVE SCROLL CURSOR FOR SELECT a FROM t FOR READ_ONLY;
-- <- meta.statement.declare.sql keyword.declaration.variable.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql - meta.statement.select
--                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                                                                   ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ meta.cursor-name.sql
--        ^^^^^^^^^^^ storage.modifier.sql
--                    ^^^^^^ storage.modifier.sql
--                           ^^^^^^ storage.type.cursor.sql
--                                  ^^^ keyword.other.sql
--                                      ^^^^^^ keyword.other.verb.dml.sql
--                                             ^ meta.column-name.sql
--                                               ^^^^ keyword.other.dml.sql
--                                                    ^ meta.table-name.sql
--                                                      ^^^ keyword.other.dml.sql
--                                                          ^^^^^^^^^ keyword.other.dml.sql
--                                                                   ^ punctuation.terminator.statement.sql
-- DECLARE <cursor name> CURSOR
--   FOR <select statement>
DECLARE c
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ meta.cursor-name.sql
    CURSOR
-- <- meta.statement.declare.sql
--^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^ storage.type.cursor.sql
    FOR
-- <- meta.statement.declare.sql
--^^^^^ meta.statement.declare.sql
--  ^^^ keyword.other.sql
    SELECT a FROM t;
-- <- meta.statement.declare.sql - meta.statement.select
--^^ meta.statement.declare.sql - meta.statement.select
--  ^^^^^^^^^^^^^^^ meta.statement.declare.sql meta.statement.select.sql
--                 ^ - meta.statement
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.column-name.sql
--           ^^^^ keyword.other.dml.sql
--                ^ meta.table-name.sql
--                 ^ punctuation.terminator.statement.sql

-- DECLARE <table variable name> AS <table type definition> ;
DECLARE @t AS TABLE (a INT);
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                         ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^ variable.other.readwrite.declaration.tsql
--         ^^ keyword.operator.assignment.as.sql
--            ^^^^^ storage.type.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^ meta.column-name.sql variable.other.member.declaration.sql
--                     ^^^ storage.type.sql
--                        ^ punctuation.section.group.end.sql
--                         ^ punctuation.terminator.statement.sql
-- DECLARE <local variable> AS <data type> ;
DECLARE @a AS INT;
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^ meta.statement.declare.sql
--               ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^ variable.other.readwrite.declaration.tsql
--         ^^ keyword.operator.assignment.as.sql
--            ^^^ storage.type.sql
--               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DELETE statements
-- ----------------------------------------------------------------------------

-- DELETE FROM <table or view name> ;
DELETE FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^ meta.statement.delete.sql
--           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--           ^ punctuation.terminator.statement.sql

-- DELETE <table or view name> WHERE <search condition> ;
DELETE t WHERE a = 1;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^^^ keyword.other.dml.sql
--             ^ meta.column-name.sql
--               ^ keyword.operator.comparison.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.terminator.statement.sql

-- DELETE TOP ( <expression> ) FROM <table or view name> ;
DELETE TOP (10) FROM t;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^ punctuation.section.group.begin.sql
--          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.section.group.end.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ meta.table-name.sql
--                    ^ punctuation.terminator.statement.sql

-- DELETE FROM <table or view name> OUTPUT <dml select list> WHERE <search condition> ;
DELETE FROM t OUTPUT DELETED.a WHERE a = 1;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^^ storage.modifier.output.tsql
--                   ^^^^^^^ meta.column-name.sql constant.language.table.tsql
--                          ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--                           ^ meta.column-name.sql
--                             ^^^^^ keyword.other.dml.sql
--                                   ^ meta.column-name.sql
--                                     ^ keyword.operator.comparison.sql
--                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^ punctuation.terminator.statement.sql

-- DELETE <table or view name> FROM <table source> WHERE <search condition>
--   OPTION ( <query hint> ) ;
DELETE t FROM t JOIN u ON t.id = u.id WHERE u.x = 1 OPTION (MAXDOP 1);
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ meta.table-name.sql
--                     ^^ keyword.control.conditional.sql
--                        ^ meta.column-name.sql
--                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                          ^^ meta.column-name.sql
--                             ^ keyword.operator.comparison.sql
--                               ^ meta.column-name.sql
--                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                 ^^ meta.column-name.sql
--                                    ^^^^^ keyword.other.dml.sql
--                                          ^ meta.column-name.sql
--                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                            ^ meta.column-name.sql
--                                              ^ keyword.operator.comparison.sql
--                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^^^^^^ keyword.other.dml.tsql
--                                                         ^ punctuation.section.group.begin.sql
--                                                          ^^^^^^ constant.language.with.tsql
--                                                                 ^ constant.language.with.tsql
--                                                                  ^ punctuation.section.group.end.sql
--                                                                   ^ punctuation.terminator.statement.sql

-- WITH <common table expression> DELETE FROM <table or view name> ;
WITH c AS (SELECT a FROM t) DELETE FROM c;
-- <- meta.statement.delete.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^ meta.statement.delete.sql meta.clause.with.sql
--         ^^^^^^^^^^^^^^^ meta.statement.delete.sql meta.clause.with.sql meta.statement.select.sql
--                        ^^ meta.statement.delete.sql meta.clause.with.sql
--                          ^^^^^^^^^^^^^ meta.statement.delete.sql
--                                       ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^ meta.cte-table-name.sql
--     ^^ keyword.operator.assignment.as.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.column-name.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ meta.table-name.sql
--                        ^ punctuation.section.group.end.sql
--                          ^^^^^^ keyword.other.verb.dml.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                       ^ punctuation.terminator.statement.sql

-- DELETE FROM <table name> WHERE CURRENT OF GLOBAL <cursor name>
DELETE FROM t WHERE CURRENT OF GLOBAL c;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^^^^^ keyword.other.dml.sql
--                  ^^^^^^^ keyword.other.dml.sql
--                          ^^ keyword.other.dml.sql
--                             ^^^^^^ storage.modifier.tsql
--                                    ^ meta.cursor-name.sql
--                                     ^ punctuation.terminator.statement.sql

-- DELETE TOP ( <expression> ) PERCENT FROM <table name> OUTPUT <dml select list> ;
DELETE TOP (10) PERCENT FROM t OUTPUT deleted.a;
-- <- meta.statement.delete.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.delete.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^ punctuation.section.group.begin.sql
--          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.section.group.end.sql
--              ^^^^^^^ keyword.other.dml.tsql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                             ^^^^^^ storage.modifier.output.tsql
--                                    ^^^^^^^ meta.column-name.sql constant.language.table.tsql
--                                           ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--                                            ^ meta.column-name.sql
--                                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DENY statements
-- ----------------------------------------------------------------------------

-- DENY <permission> ON <class type> :: <securable> TO <principal> CASCADE ;
DENY SELECT ON OBJECT::dbo.t TO u CASCADE;
-- <- meta.statement.deny.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.deny.sql
--                                       ^ - meta.statement
--^^ keyword.other.verb.dcl.sql
--   ^^^^^^ keyword.other.verb.dml.sql
--          ^^ keyword.context.resource.tsql
--             ^^^^^^ storage.type.tsql
--                   ^^ punctuation.accessor.double-colon.tsql
--                     ^^^ meta.table-name.sql
--                        ^ meta.table-name.sql punctuation.accessor.dot.sql
--                         ^ meta.table-name.sql
--                           ^^ keyword.context.sql
--                              ^ meta.role-name.sql
--                                ^^^^^^^ keyword.other.sql
--                                       ^ punctuation.terminator.statement.sql

-- DENY <permission> TO <principal> ;
DENY CREATE TABLE TO u;
-- <- meta.statement.deny.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.deny.sql
--                    ^ - meta.statement
--^^ keyword.other.verb.dcl.sql
--   ^^^^^^ keyword.other.verb.ddl.sql
--          ^^^^^ constant.language.sql
--                ^^ keyword.context.sql
--                   ^ meta.role-name.sql
--                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DISABLE TRIGGER statements
-- ----------------------------------------------------------------------------

-- DISABLE TRIGGER ALL ON DATABASE ;
DISABLE TRIGGER ALL ON DATABASE;
-- <- meta.statement.disable.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.disable.sql
--                             ^ - meta.statement
--^^^^^ keyword.other.verb.ddl.sql
--      ^^^^^^^ keyword.other.ddl.sql
--              ^^^ constant.language.all.tsql
--                  ^^ keyword.other.sql
--                     ^^^^^^^^ storage.type.tsql
--                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP AGGREGATE statements
-- ----------------------------------------------------------------------------

-- DROP AGGREGATE IF EXISTS <schema name> . <aggregate name>
DROP AGGREGATE IF EXISTS dbo.a;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                            ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^ keyword.control.conditional.if.sql
--                ^^^^^^ keyword.operator.logical.sql
--                       ^^^ meta.procedure-name.sql
--                          ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                           ^ meta.procedure-name.sql
--                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP ASSEMBLY statements
-- ----------------------------------------------------------------------------

-- DROP ASSEMBLY IF EXISTS <assembly name> [ , ... ] WITH NO DEPENDENTS
DROP ASSEMBLY IF EXISTS a, b WITH NO DEPENDENTS;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.clause.with - meta.assembly
--^^^ meta.statement.drop.sql - meta.clause.with - meta.assembly
--   ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.assembly.sql - meta.clause.with
--                           ^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.assembly.sql meta.clause.with.sql
--                                             ^ - meta.statement - meta.clause.with
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ keyword.operator.logical.sql
--                      ^ meta.other-name.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^ meta.other-name.sql
--                           ^^^^ keyword.other.sql
--                                ^^ constant.language.with.tsql
--                                   ^^^^^^^^^^ constant.language.with.tsql
--                                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP ASYMMETRIC KEY statements
-- ----------------------------------------------------------------------------

-- DROP ASYMMETRIC KEY <key name> REMOVE PROVIDER KEY
DROP ASYMMETRIC KEY k REMOVE PROVIDER KEY;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^^^^^ meta.statement.drop.sql - meta.key
--              ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.key.sql
--                                       ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^^ keyword.other.ddl.sql
--              ^^^ keyword.other.ddl.sql
--                  ^ meta.other-name.sql
--                    ^^^^^^ keyword.other.ddl.tsql
--                           ^^^^^^^^ keyword.other.ddl.tsql
--                                    ^^^ keyword.other.ddl.tsql
--                                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP CAST statements
-- ----------------------------------------------------------------------------

-- DROP CAST ( <source data type> AS <target data type> ) (no T-SQL statement)
DROP CAST (int AS text);
--   ^^^^ - keyword.other.ddl - meta.cast

-- ----------------------------------------------------------------------------
-- DROP CERTIFICATE statements
-- ----------------------------------------------------------------------------

-- DROP CERTIFICATE <certificate name>
DROP CERTIFICATE c;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.certificate
--^^^ meta.statement.drop.sql - meta.certificate
--   ^^^^^^^^^^^^^ meta.statement.drop.sql meta.certificate.sql
--                ^ - meta.statement
--   ^^^^^^^^^^^ keyword.other.ddl.sql
--               ^ meta.other-name.sql
--                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP CHARACTER SET statements
-- ----------------------------------------------------------------------------

-- DROP CHARACTER SET <character set name> (no T-SQL statement)
DROP CHARACTER SET x;
--   ^^^^^^^^^^^^^ - keyword.other.ddl - meta.character-set
--                 ^ - meta.other-name - entity.name - meta.character-set

-- ----------------------------------------------------------------------------
-- DROP COLLATION statements
-- ----------------------------------------------------------------------------

-- DROP COLLATION <collation name> (no T-SQL statement)
DROP COLLATION c;
--   ^^^^^^^^^ - keyword.other.ddl - meta.collation
--             ^ - meta.collation - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP COLUMN statements
-- ----------------------------------------------------------------------------

-- DROP COLUMN <column name> (no statement: a clause of ALTER TABLE)
DROP COLUMN x;
--   ^^^^^^ - keyword.other.ddl
--          ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- DROP CONSTRAINT statements
-- ----------------------------------------------------------------------------

-- DROP CONSTRAINT <constraint name> (no statement: a clause of ALTER TABLE)
DROP CONSTRAINT x;
--   ^^^^^^^^^^ - keyword.other.ddl
--              ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- DROP CREDENTIAL statements
-- ----------------------------------------------------------------------------

-- DROP CREDENTIAL <credential name>
DROP CREDENTIAL c;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^ meta.statement.drop.sql
--               ^ - meta.statement
--   ^^^^^^^^^^ keyword.other.ddl.sql
--              ^ meta.other-name.sql
--               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP DOMAIN statements
-- ----------------------------------------------------------------------------

-- DROP DOMAIN <domain name> (no T-SQL statement)
DROP DOMAIN d;
--   ^^^^^^ - keyword.other.ddl - meta.domain
--          ^ - meta.domain - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP FULLTEXT CATALOG statements
-- ----------------------------------------------------------------------------

-- DROP FULLTEXT CATALOG <catalog name>
DROP FULLTEXT CATALOG c;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.catalog
--^^^^^^^^^^^^ meta.statement.drop.sql - meta.catalog
--            ^^^^^^^^^ meta.statement.drop.sql meta.catalog.sql
--                     ^ - meta.statement
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^^^^^^ keyword.other.ddl.sql
--                    ^ meta.other-name.sql
--                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP FUNCTION statements
-- ----------------------------------------------------------------------------

-- DROP FUNCTION IF EXISTS <function name> , <function name> ;
DROP FUNCTION IF EXISTS f1, f2;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                            ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ keyword.operator.logical.sql
--                      ^^ meta.procedure-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^ meta.procedure-name.sql
--                            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP INDEX statements
-- ----------------------------------------------------------------------------

-- DROP INDEX <index name> ON <table name> , <index name> ON <schema name> . <table name> ;
DROP INDEX i ON t, j ON s.u;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                         ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.index-name.sql
--           ^^ keyword.other.sql
--              ^ meta.table-name.sql
--               ^ punctuation.separator.sequence.sql
--                 ^ meta.index-name.sql
--                   ^^ keyword.other.sql
--                      ^ meta.table-name.sql
--                       ^ meta.table-name.sql punctuation.accessor.dot.sql
--                        ^ meta.table-name.sql
--                         ^ punctuation.terminator.statement.sql

-- DROP INDEX <table name> . <index name> , <table name> . <index name> ;
DROP INDEX t.i, u.j;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.index
--^^^ meta.statement.drop.sql - meta.index
--   ^^^^^^^^^^^^^^ meta.statement.drop.sql meta.index.sql
--                 ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.index-name.sql
--          ^ meta.index-name.sql punctuation.accessor.dot.sql
--           ^ meta.index-name.sql
--            ^ punctuation.separator.sequence.sql
--              ^ meta.index-name.sql
--               ^ meta.index-name.sql punctuation.accessor.dot.sql
--                ^ meta.index-name.sql
--                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP LOGIN statements
-- ----------------------------------------------------------------------------

-- DROP LOGIN <login name>
DROP LOGIN l;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^ meta.statement.drop.sql meta.role.sql
--          ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^ meta.role-name.sql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP MASTER KEY statements
-- ----------------------------------------------------------------------------

-- DROP MASTER KEY ;
DROP MASTER KEY;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^ meta.statement.drop.sql - meta.key
--          ^^^ meta.statement.drop.sql meta.key.sql
--             ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^ keyword.other.ddl.sql
--          ^^^ keyword.other.ddl.sql
--             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP PARTITION FUNCTION statements
-- ----------------------------------------------------------------------------

-- DROP PARTITION FUNCTION <partition function name> ;
DROP PARTITION FUNCTION pf;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.partition-function
--^^^^^^^^^^^^^ meta.statement.drop.sql - meta.partition-function
--             ^^^^^^^^^^^ meta.statement.drop.sql meta.partition-function.sql
--                        ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^^^ keyword.other.ddl.sql
--                      ^^ meta.other-name.sql
--                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP PARTITION SCHEME statements
-- ----------------------------------------------------------------------------

-- DROP PARTITION SCHEME <partition scheme name> ;
DROP PARTITION SCHEME ps;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.partition-scheme
--^^^^^^^^^^^^^ meta.statement.drop.sql - meta.partition-scheme
--             ^^^^^^^^^ meta.statement.drop.sql meta.partition-scheme.sql
--                      ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^^^^^ keyword.other.ddl.sql
--                    ^^ meta.other-name.sql
--                      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP PROCEDURE statements
-- ----------------------------------------------------------------------------

-- DROP PROCEDURE <procedure name> , <schema name> . <procedure name> ;
DROP PROCEDURE p1, s.p2;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.function
--^^^ meta.statement.drop.sql - meta.function
--   ^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.function.sql
--                     ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^ meta.procedure-name.sql
--               ^ punctuation.separator.sequence.sql
--                 ^ meta.procedure-name.sql
--                  ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                   ^^ meta.procedure-name.sql
--                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP PROPERTY GRAPH statements
-- ----------------------------------------------------------------------------

-- DROP PROPERTY GRAPH <property graph name> (no T-SQL statement)
DROP PROPERTY GRAPH g;
--            ^^^^^ - keyword.other.ddl - meta.graph
--                  ^ - meta.graph - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP RULE statements
-- ----------------------------------------------------------------------------

-- DROP RULE IF EXISTS <rule name>
DROP RULE IF EXISTS r;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.rule
--^^^ meta.statement.drop.sql - meta.rule
--   ^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.rule.sql
--                   ^ - meta.statement
--   ^^^^ keyword.other.ddl.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql
--                  ^ meta.other-name.sql
--                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP SEQUENCE statements
-- ----------------------------------------------------------------------------

-- DROP SEQUENCE IF EXISTS <schema name> . <sequence name>
DROP SEQUENCE IF EXISTS dbo.s;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--                           ^ - meta.statement
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^ keyword.control.conditional.if.sql
--               ^^^^^^ keyword.operator.logical.sql
--                      ^^^ meta.other-name.sql
--                         ^ meta.other-name.sql punctuation.accessor.dot.sql
--                          ^ meta.other-name.sql
--                           ^ punctuation.terminator.statement.sql

-- DROP SEQUENCE <sequence name> , <sequence name> ;
DROP SEQUENCE s1, s2;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^ meta.statement.drop.sql - meta.sequence
--   ^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.sequence.sql
--                  ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^ keyword.other.ddl.sql
--            ^^ meta.other-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^^ meta.other-name.sql
--                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP STATISTICS statements
-- ----------------------------------------------------------------------------

-- DROP STATISTICS <table name> . <statistics name>
DROP STATISTICS t.s;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.statistics
--^^^ meta.statement.drop.sql - meta.statistics
--   ^^^^^^^^^^^^^^ meta.statement.drop.sql meta.statistics.sql
--                 ^ - meta.statement
--   ^^^^^^^^^^ keyword.other.ddl.sql
--              ^ meta.other-name.sql
--               ^ meta.other-name.sql punctuation.accessor.dot.sql
--                ^ meta.other-name.sql
--                 ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP SYMMETRIC KEY statements
-- ----------------------------------------------------------------------------

-- DROP SYMMETRIC KEY <key name> ;
DROP SYMMETRIC KEY k;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.key
--^^^^^^^^^^^^^ meta.statement.drop.sql - meta.key
--             ^^^^^ meta.statement.drop.sql meta.key.sql
--                  ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^^^ keyword.other.ddl.sql
--             ^^^ keyword.other.ddl.sql
--                 ^ meta.other-name.sql
--                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP SYNONYM statements
-- ----------------------------------------------------------------------------

-- DROP SYNONYM <synonym name> ;
DROP SYNONYM s;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.synonym
--^^^ meta.statement.drop.sql - meta.synonym
--   ^^^^^^^^^ meta.statement.drop.sql meta.synonym.sql
--            ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^ meta.other-name.sql
--            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

-- DROP TABLE <table name>
drop table foobar
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
-- ^ keyword.other.verb.ddl.sql
--  ^ - keyword
--   ^^^^^ keyword.other
--         ^^^^^^ meta.table-name

-- DROP TABLE IF EXISTS <table name> , <schema name> . <table name> ;
DROP TABLE IF EXISTS t1, s.t2;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                           ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^^ meta.table-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ meta.table-name.sql
--                        ^ meta.table-name.sql punctuation.accessor.dot.sql
--                         ^^ meta.table-name.sql
--                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TRANSFORM statements
-- ----------------------------------------------------------------------------

-- DROP TRANSFORM ALL FOR <type name> (no T-SQL statement)
DROP TRANSFORM ALL FOR t;
--   ^^^^^^^^^ - keyword.other.ddl - meta.transform
--                     ^ - meta.transform - entity.name - meta.other-name

-- ----------------------------------------------------------------------------
-- DROP TRANSLATION statements
-- ----------------------------------------------------------------------------

-- DROP TRANSLATION <transliteration name> (no T-SQL statement)
DROP TRANSLATION x;
--   ^^^^^^^^^^^ - keyword.other.ddl
--               ^ - meta.other-name - entity.name

-- ----------------------------------------------------------------------------
-- DROP TRIGGER statements
-- ----------------------------------------------------------------------------

-- DROP TRIGGER <trigger name> ON ALL SERVER ;
DROP TRIGGER tr ON ALL SERVER;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                           ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ meta.other-name.sql
--              ^^ keyword.other.sql
--                 ^^^ storage.modifier.tsql
--                     ^^^^^^ storage.type.tsql
--                           ^ punctuation.terminator.statement.sql

-- DROP TRIGGER IF EXISTS <schema name> . <trigger name> , <trigger name> ;
DROP TRIGGER IF EXISTS s.tr, tr2;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                              ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ keyword.operator.logical.sql
--                     ^ meta.other-name.sql
--                      ^ meta.other-name.sql punctuation.accessor.dot.sql
--                       ^^ meta.other-name.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^ meta.other-name.sql
--                              ^ punctuation.terminator.statement.sql

-- DROP TRIGGER <trigger name> , <trigger name> ON DATABASE ;
DROP TRIGGER tr, tr2 ON DATABASE;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--                              ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ meta.other-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^^^ meta.other-name.sql
--                   ^^ keyword.other.sql
--                      ^^^^^^^^ storage.type.tsql
--                              ^ punctuation.terminator.statement.sql

-- DROP TRIGGER IF EXISTS <trigger name> ON ALL SERVER ;
DROP TRIGGER IF EXISTS tr
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.trigger
--^^^ meta.statement.drop.sql - meta.trigger
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--^^ keyword.other.verb.ddl.sql
--   ^^^^^^^ keyword.other.ddl.sql
--           ^^ keyword.control.conditional.if.sql
--              ^^^^^^ keyword.operator.logical.sql
--                     ^^ meta.other-name.sql
    ON ALL SERVER;
-- <- meta.statement.drop.sql meta.trigger.sql
--^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.trigger.sql
--               ^ - meta.statement
--  ^^ keyword.other.sql
--     ^^^ storage.modifier.tsql
--         ^^^^^^ storage.type.tsql
--               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TYPE statements
-- ----------------------------------------------------------------------------

-- DROP TYPE IF EXISTS <schema name> . <type name>
DROP TYPE IF EXISTS dbo.t;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.type.sql
--                       ^ - meta.statement
--   ^^^^ keyword.other.ddl.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql
--                  ^^^ meta.other-name.sql
--                     ^ meta.other-name.sql punctuation.accessor.dot.sql
--                      ^ meta.other-name.sql
--                       ^ punctuation.terminator.statement.sql

-- DROP TYPE <type name> , <type name> ;
DROP TYPE a, b;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.type
--^^^ meta.statement.drop.sql - meta.type
--   ^^^^^^^^^ meta.statement.drop.sql meta.type.sql
--            ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^ meta.other-name.sql
--         ^ punctuation.separator.sequence.sql
--           ^ meta.other-name.sql
--            ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP USER statements
-- ----------------------------------------------------------------------------

-- DROP USER <user name> ;
DROP USER iffy ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--             ^ - meta.statement
--   ^^^^ keyword.other.ddl.sql - meta.role-name
--        ^^^^ meta.role-name.sql
--             ^ punctuation.terminator.statement.sql

-- DROP USER IF EXISTS <user name> ;
DROP USER IF EXISTS iffy ;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--                       ^ - meta.statement
--   ^^^^ keyword.other.ddl.sql - meta.role-name
--        ^^ keyword.control.conditional.if.sql - meta.role-name
--           ^^^^^^ keyword.operator.logical.sql - meta.role-name
--                  ^^^^ meta.role-name.sql
--                       ^ punctuation.terminator.statement.sql

-- DROP USER IF EXISTS <delimited identifier> ;
DROP USER IF EXISTS "some-name-here";
-- <- meta.statement.drop.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--                                  ^ - meta.statement
-- ^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql - meta.role-name
--                  ^ punctuation.definition.identifier.begin.sql
--                   ^^^^^^^^^^^^^^ meta.role-name.sql
--                                 ^ punctuation.definition.identifier.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- DROP USER IF EXISTS <delimited identifier>
DROP USER IF EXISTS [foo]
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.role
--^^^ meta.statement.drop.sql - meta.role
--   ^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.role.sql
--^^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql
--                  ^ punctuation.definition.identifier.begin.sql
--                   ^^^ meta.role-name.sql
--                      ^ punctuation.definition.identifier.end.sql
-- CREATE USER <user name> WITHOUT LOGIN WITH DEFAULT_SCHEMA = <schema name>
CREATE USER [foo] WITHOUT LOGIN WITH DEFAULT_SCHEMA=[bar]
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.clause.without - meta.role
--^^^^^ meta.statement.create.sql - meta.clause.without - meta.role
--     ^^^^^^^^^^^ meta.statement.create.sql meta.role.sql - meta.clause.without
--                ^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.without.sql
--                             ^ meta.statement.create.sql meta.role.sql - meta.clause.with - meta.clause.without
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.role.sql meta.clause.with.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.role.sql punctuation.definition.identifier.begin.sql
--           ^^^ entity.name.role.sql
--              ^ entity.name.role.sql punctuation.definition.identifier.end.sql
--                ^^^^^^^ keyword.other.sql
--                        ^^^^^ storage.modifier.tsql
--                              ^^^^ keyword.other.sql
--                                   ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                 ^ keyword.operator.assignment.tsql
--                                                  ^ string.quoted.tsql punctuation.definition.identifier.begin.sql
--                                                   ^^^ string.quoted.tsql
--                                                      ^ string.quoted.tsql punctuation.definition.identifier.end.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement.create

-- ----------------------------------------------------------------------------
-- DROP VIEW statements
-- ----------------------------------------------------------------------------

-- DROP VIEW <view name> , <view name> ;
DROP VIEW v1, v2;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.view
--^^^ meta.statement.drop.sql - meta.view
--   ^^^^^^^^^^^ meta.statement.drop.sql meta.view.sql
--              ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^ keyword.other.ddl.sql
--        ^^ meta.other-name.sql
--          ^ punctuation.separator.sequence.sql
--            ^^ meta.other-name.sql
--              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ENABLE TRIGGER statements
-- ----------------------------------------------------------------------------

-- ENABLE TRIGGER <schema name> . <trigger name> , <trigger name> ON <object name> ;
ENABLE TRIGGER dbo.tr1, tr2 ON dbo.t;
-- <- meta.statement.enable.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.enable.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^^ meta.other-name.sql
--                ^ meta.other-name.sql punctuation.accessor.dot.sql
--                 ^^^ meta.other-name.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^ meta.other-name.sql
--                          ^^ keyword.other.sql
--                             ^^^ meta.table-name.sql
--                                ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                 ^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql

-- ENABLE TRIGGER <trigger name> ON ALL SERVER ;
ENABLE TRIGGER tr ON ALL SERVER;
-- <- meta.statement.enable.sql keyword.other.verb.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.enable.sql
--                             ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^ keyword.other.ddl.sql
--             ^^ meta.other-name.sql
--                ^^ keyword.other.sql
--                   ^^^ storage.modifier.tsql
--                       ^^^^^^ storage.type.tsql
--                             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- EXEC statements
-- ----------------------------------------------------------------------------

-- EXEC <module name> <variable> , <variable> OUTPUT
EXEC master.dbo.xp_fileexist @FromFile, @FileExists OUTPUT
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
-- ^ keyword.other.verb.dynamic.sql
--  ^ - meta.procedure-name
--   ^^^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name
--                          ^ - meta.procedure-name
--                           ^^^^^^^^^ variable.other.readwrite
--                                    ^ punctuation.separator.sequence
--                                      ^^^^^^^^^^^ variable.other.readwrite
--                                                  ^^^^^^ storage.modifier.output
-- SET <set option> OFF
SET NOCOUNT OFF
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^^^ constant.language.switch
--          ^^^ constant.language.boolean
-- IF <boolean expression> BEGIN <sql statement> ... END
IF @FileExists = 0
-- <- keyword.control.conditional.if.sql
-- ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--  ^^^^^^^^^^ variable.other.readwrite.sql
--             ^ keyword.operator.comparison.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
BEGIN
--^^^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.begin.sql
--^^^ keyword.control.flow.begin.sql
-- RAISERROR ( <msg str> , <severity> , <state> , <argument> )
    RAISERROR ('File "%s" does not exist', 16, -1, @FromFile)
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql
--  ^^^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^^ meta.string.sql string.quoted.single.sql
--                   ^^^^ meta.string.sql string.quoted.single.sql
--                        ^^^^ meta.string.sql string.quoted.single.sql
--                             ^^^ meta.string.sql string.quoted.single.sql
--                                 ^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.separator.arguments.sql
--                                         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^ punctuation.separator.arguments.sql
--                                             ^ keyword.operator.arithmetic.sql
--                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                               ^ punctuation.separator.arguments.sql
--                                                 ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                  ^^^^^^^^ variable.other.readwrite.sql
--                                                          ^ punctuation.section.arguments.end.sql
-- RETURN <integer expression>
    RETURN -1
-- <- meta.statement.raiserror.sql
--^^ meta.statement.raiserror.sql
--  ^^^^^^^^^ - meta.statement
    -- ^^^ keyword.control.flow.return
    --     ^ keyword.operator.arithmetic
    --      ^ meta.number.integer.decimal constant.numeric.value
END
--^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.end.sql
--^ keyword.control.flow.end.sql

-- EXECUTE <module name> ;
EXECUTE p;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^ meta.statement.execute.sql
--       ^ - meta.statement
--^^^^^ keyword.other.verb.dynamic.sql
--      ^ meta.procedure-name.sql
--       ^ punctuation.terminator.statement.sql

-- EXEC <module name> <value> , <value> , <variable> OUTPUT ;
EXEC p 1, 'x', @v OUTPUT;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                      ^ - meta.statement
--^^ keyword.other.verb.dynamic.sql
--   ^ meta.procedure-name.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.separator.sequence.sql
--        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--         ^ meta.string.sql string.quoted.single.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--           ^ punctuation.separator.sequence.sql
--             ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--              ^ variable.other.readwrite.sql
--                ^^^^^^ storage.modifier.output.tsql
--                      ^ punctuation.terminator.statement.sql

-- EXECUTE <return status> = <module name> <parameter> = <value> ;
EXECUTE @rc = dbo.p @a = 1;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                        ^ - meta.statement
--^^^^^ keyword.other.verb.dynamic.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^ variable.other.readwrite.sql
--          ^ keyword.operator.assignment.sql
--            ^^^ meta.procedure-name.sql
--               ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                ^ meta.procedure-name.sql
--                  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                   ^ variable.other.readwrite.sql
--                     ^ keyword.operator.assignment.sql
--                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^ punctuation.terminator.statement.sql

-- EXEC <module name> <parameter> = DEFAULT ;
EXEC p @a = DEFAULT;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                 ^ - meta.statement
--^^ keyword.other.verb.dynamic.sql
--   ^ meta.procedure-name.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^ variable.other.readwrite.sql
--        ^ keyword.operator.assignment.sql
--          ^^^^^^^ constant.language.default.sql
--                 ^ punctuation.terminator.statement.sql

-- EXEC <module name var> ;
EXEC @proc_var;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^ meta.statement.execute.sql
--            ^ - meta.statement
--^^ keyword.other.verb.dynamic.sql
--   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^^^^^^^^ variable.other.readwrite.sql
--            ^ punctuation.terminator.statement.sql

-- EXEC <module name> N'<tsql string>' ;
EXEC sp_executesql N'SELECT 1';
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                            ^ - meta.statement
--^^ keyword.other.verb.dynamic.sql
--   ^^^^^^^^^^^^^ meta.procedure-name.sql
--                 ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^^^^ meta.string.sql string.quoted.single.sql
--                          ^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.terminator.statement.sql

-- EXEC ( '<tsql string>' ) ;
EXEC ('SELECT 1');
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^ meta.statement.execute.sql
--               ^ - meta.statement
--^^ keyword.other.verb.dynamic.sql
--   ^ punctuation.section.group.begin.sql
--    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--     ^^^^^^ meta.string.sql string.quoted.single.sql
--            ^ meta.string.sql string.quoted.single.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--              ^ punctuation.section.group.end.sql
--               ^ punctuation.terminator.statement.sql

-- EXECUTE ( <string variable> ) ;
EXECUTE (@sql);
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^ meta.statement.execute.sql
--            ^ - meta.statement
--^^^^^ keyword.other.verb.dynamic.sql
--      ^ punctuation.section.group.begin.sql
--       ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--        ^^^ variable.other.readwrite.sql
--           ^ punctuation.section.group.end.sql
--            ^ punctuation.terminator.statement.sql

-- EXECUTE <module name> WITH RECOMPILE ;
EXEC p WITH RECOMPILE;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql - meta.clause.with
--^^^^^ meta.statement.execute.sql - meta.clause.with
--     ^^^^^^^^^^^^^^ meta.statement.execute.sql meta.clause.with.sql
--                   ^ - meta.statement - meta.clause.with
--^^ keyword.other.verb.dynamic.sql
--   ^ meta.procedure-name.sql
--     ^^^^ keyword.other.tsql
--          ^^^^^^^^^ constant.language.with.tsql
--                   ^ punctuation.terminator.statement.sql
-- EXECUTE <module name> WITH RESULT SETS NONE
EXEC p
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^ meta.statement.execute.sql
--^^ keyword.other.verb.dynamic.sql
--   ^ meta.procedure-name.sql
    WITH
-- <- meta.statement.execute.sql - meta.clause.with
--^^ meta.statement.execute.sql - meta.clause.with
--  ^^^^ meta.statement.execute.sql meta.clause.with.sql
--  ^^^^ keyword.other.tsql
    RESULT SETS NONE;
-- <- meta.statement.execute.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql meta.clause.with.sql
--                  ^ - meta.statement - meta.clause.with
--  ^^^^^^ constant.language.with.tsql
--         ^^^^ constant.language.with.tsql
--              ^^^^ constant.language.with.tsql
--                  ^ punctuation.terminator.statement.sql

-- EXECUTE ( '<tsql string>' ) AS USER = '<name>' ;
EXEC ('SELECT 1') AS USER = 'u';
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                             ^ - meta.statement
--^^ keyword.other.verb.dynamic.sql
--   ^ punctuation.section.group.begin.sql
--    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--     ^^^^^^ meta.string.sql string.quoted.single.sql
--            ^ meta.string.sql string.quoted.single.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--              ^ punctuation.section.group.end.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^^ storage.type.tsql
--                        ^ keyword.operator.assignment.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.terminator.statement.sql
-- EXECUTE ( <string variable> ) AS LOGIN = '<name>' AT <linked server name> ;
EXEC (@sql) AS LOGIN = 'l' AT srv;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                               ^ - meta.statement
--^^ keyword.other.verb.dynamic.sql
--   ^ punctuation.section.group.begin.sql
--    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^^^ variable.other.readwrite.sql
--        ^ punctuation.section.group.end.sql
--          ^^ keyword.operator.assignment.as.sql
--             ^^^^^ storage.type.tsql
--                   ^ keyword.operator.assignment.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^^ keyword.other.tsql
--                            ^^^ meta.other-name.sql
--                               ^ punctuation.terminator.statement.sql
-- EXECUTE <return status> = <module name> <parameter> = <value>
--   , <parameter> = <variable> OUTPUT ;
EXEC @r = p @a = 1, @b = @c OUTPUT;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                                ^ - meta.statement
--^^ keyword.other.verb.dynamic.sql
--   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^ variable.other.readwrite.sql
--      ^ keyword.operator.assignment.sql
--        ^ meta.procedure-name.sql
--          ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--           ^ variable.other.readwrite.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.separator.sequence.sql
--                  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                   ^ variable.other.readwrite.sql
--                     ^ keyword.operator.assignment.sql
--                       ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                        ^ variable.other.readwrite.sql
--                          ^^^^^^ storage.modifier.output.tsql
--                                ^ punctuation.terminator.statement.sql
-- EXECUTE ( <string variable> ) AS USER = '<name>' AT <linked server name>
EXEC (@sql)
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^ meta.statement.execute.sql
--^^ keyword.other.verb.dynamic.sql
--   ^ punctuation.section.group.begin.sql
--    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^^^ variable.other.readwrite.sql
--        ^ punctuation.section.group.end.sql
    AS
-- <- meta.statement.execute.sql
--^^^^ meta.statement.execute.sql
--  ^^ keyword.operator.assignment.as.sql
    USER = 'u'
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^ meta.statement.execute.sql
--  ^^^^ storage.type.tsql
--       ^ keyword.operator.assignment.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^ meta.string.sql string.quoted.single.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
    AT
-- <- meta.statement.execute.sql
--^^^^ meta.statement.execute.sql
--  ^^ keyword.other.tsql
    srv;
-- <- meta.statement.execute.sql
--^^^^^ meta.statement.execute.sql
--     ^ - meta.statement
--  ^^^ meta.other-name.sql
--     ^ punctuation.terminator.statement.sql

-- EXEC <module name> WITH RESULT SETS ( ( <column name> <data type> , ... ) ) ;
EXEC p WITH RESULT SETS ((a int, b varchar(10)));
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql - meta.clause.with
--^^^^^ meta.statement.execute.sql - meta.clause.with
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql meta.clause.with.sql
--                                              ^ - meta.statement - meta.clause.with
--^^ keyword.other.verb.dynamic.sql
--   ^ meta.procedure-name.sql
--     ^^^^ keyword.other.tsql
--          ^^^^^^ constant.language.with.tsql
--                 ^^^^ constant.language.with.tsql
--                      ^ punctuation.section.group.begin.sql
--                       ^ punctuation.section.group.begin.sql
--                        ^ meta.column-name.sql variable.other.member.declaration.sql
--                          ^^^ storage.type.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^ meta.column-name.sql variable.other.member.declaration.sql
--                                 ^^^^^^^ storage.type.sql
--                                        ^ storage.type.sql punctuation.section.group.begin.tsql
--                                         ^^ storage.type.sql constant.numeric.sql
--                                           ^ storage.type.sql punctuation.section.group.end.tsql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql

-- EXEC <module name> WITH RESULT SETS ( ( <column name> <data type> )
--   , ( <column name> <data type> ) ) ;
EXEC p WITH RESULT SETS ((a int), (b int));
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql - meta.clause.with
--^^^^^ meta.statement.execute.sql - meta.clause.with
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql meta.clause.with.sql
--                                        ^ - meta.statement - meta.clause.with
--^^ keyword.other.verb.dynamic.sql
--   ^ meta.procedure-name.sql
--     ^^^^ keyword.other.tsql
--          ^^^^^^ constant.language.with.tsql
--                 ^^^^ constant.language.with.tsql
--                      ^ meta.group.sql punctuation.section.group.begin.sql
--                       ^ meta.group.sql punctuation.section.group.begin.sql
--                        ^ meta.column-name.sql variable.other.member.declaration.sql
--                          ^^^ storage.type.sql
--                             ^ meta.group.sql punctuation.section.group.end.sql
--                              ^ meta.group.sql punctuation.separator.sequence.sql
--                                ^ meta.group.sql punctuation.section.group.begin.sql
--                                 ^ meta.column-name.sql variable.other.member.declaration.sql
--                                   ^^^ storage.type.sql
--                                      ^ meta.group.sql punctuation.section.group.end.sql
--                                       ^ meta.group.sql punctuation.section.group.end.sql
--                                        ^ punctuation.terminator.statement.sql

-- EXEC <module name> WITH RESULT SETS NONE ;
EXEC p WITH RESULT SETS NONE;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql - meta.clause.with
--^^^^^ meta.statement.execute.sql - meta.clause.with
--     ^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql meta.clause.with.sql
--                          ^ - meta.statement - meta.clause.with
--^^ keyword.other.verb.dynamic.sql
--   ^ meta.procedure-name.sql
--     ^^^^ keyword.other.tsql
--          ^^^^^^ constant.language.with.tsql
--                 ^^^^ constant.language.with.tsql
--                      ^^^^ constant.language.with.tsql
--                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- EXECUTE AS statements
-- ----------------------------------------------------------------------------

-- EXECUTE AS USER = '<name>' ;
EXECUTE AS USER = 'u';
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                   ^ - meta.statement
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^ keyword.operator.assignment.as.sql
--         ^^^^ storage.type.tsql
--              ^ keyword.operator.assignment.sql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^ meta.string.sql string.quoted.single.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^ punctuation.terminator.statement.sql

-- EXECUTE AS LOGIN = '<name>' WITH NO REVERT ;
EXECUTE AS LOGIN = 'l' WITH NO REVERT;
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql - meta.clause.with
--                     ^^^^^^^^^^^^^^ meta.statement.execute.sql meta.clause.with.sql
--                                   ^ - meta.statement - meta.clause.with
--^^^^^ keyword.other.verb.dynamic.sql
--      ^^ keyword.operator.assignment.as.sql
--         ^^^^^ storage.type.tsql
--               ^ keyword.operator.assignment.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^ meta.string.sql string.quoted.single.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^^^^ keyword.other.tsql
--                          ^^ constant.language.with.tsql
--                             ^^^^^^ constant.language.with.tsql
--                                   ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- FETCH statements
-- ----------------------------------------------------------------------------

-- FETCH <cursor name> ;
FETCH c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^ meta.statement.cursor.sql
--     ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^ meta.cursor-name.sql
--     ^ punctuation.terminator.statement.sql

-- FETCH NEXT FROM <cursor name> INTO <variable name>
FETCH NEXT FROM c INTO @a
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.sql
--         ^^^^ keyword.other.sql
--              ^ meta.cursor-name.sql
--                ^^^^ keyword.other.sql
--                     ^ variable.other.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                      ^ variable.other.sql variable.other.readwrite.sql

-- FETCH PRIOR FROM GLOBAL <cursor name>
FETCH PRIOR FROM GLOBAL c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                       ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^^ keyword.other.sql
--          ^^^^ keyword.other.sql
--               ^^^^^^ storage.modifier.tsql
--                      ^ meta.cursor-name.sql
--                       ^ punctuation.terminator.statement.sql
-- FETCH ABSOLUTE <n> FROM <cursor name>
FETCH ABSOLUTE 2 FROM c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                     ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^^^^^ keyword.other.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^^^^ keyword.other.sql
--                    ^ meta.cursor-name.sql
--                     ^ punctuation.terminator.statement.sql
-- FETCH RELATIVE <nvar> FROM <cursor name> INTO <variable name> , <variable name>
FETCH RELATIVE @n FROM c INTO @a, @b;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--                                  ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^^^^^ keyword.other.sql
--             ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--              ^ variable.other.readwrite.sql
--                ^^^^ keyword.other.sql
--                     ^ meta.cursor-name.sql
--                       ^^^^ keyword.other.sql
--                            ^ variable.other.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                             ^ variable.other.sql variable.other.readwrite.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^ variable.other.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                                 ^ variable.other.sql variable.other.readwrite.sql
--                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- GO statements
-- ----------------------------------------------------------------------------

-- GO <count>
GO 5
-- <-  keyword.control.flow.go.tsql - meta.statement
--^^ - meta.statement
-- ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- ----------------------------------------------------------------------------
-- GOTO statements
-- ----------------------------------------------------------------------------

-- GOTO <label> ;
-- <label definition> ::= <label> :
GOTO lbl;
-- <-  keyword.control.flow.goto.tsql - meta.statement
--^^^^^^^ - meta.statement
--^^ keyword.control.flow.goto.tsql
--   ^^^ meta.label-name.sql
--      ^ punctuation.terminator.statement.sql
lbl:
-- <-  entity.name.label.tsql - meta.statement
--^^ - meta.statement
--^ entity.name.label.tsql
-- ^ punctuation.definition.label.tsql

-- ----------------------------------------------------------------------------
-- GRANT statements
-- ----------------------------------------------------------------------------

-- GRANT ALL (incomplete)
GRANT ALL
-- <- meta.statement.grant.sql
--^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^ constant.language.sql

-- GRANT ALL PRIVILEGES (incomplete)
GRANT ALL PRIVILEGES
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.verb.dcl.sql
--    ^^^ constant.language.sql
--        ^^^^^^^^^^ constant.language.sql

-- GRANT <permission> TO <principal> ;
GRANT CREATE TABLE TO MelanieK;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                            ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.ddl.sql
--           ^^^^^ constant.language.sql
--                 ^^ keyword.context.sql
--                    ^^^^^^^^ meta.role-name.sql
--                            ^ punctuation.terminator.statement.sql

-- GRANT CREATE ASYMMETRIC KEY TO <principal> ;
GRANT CREATE ASYMMETRIC KEY TO u;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                              ^ - meta.statement
--    ^^^^^^ keyword.other.verb.ddl.sql
--           ^^^^^^^^^^ constant.language.sql
--                      ^^^ constant.language.sql
--                          ^^ keyword.context.sql
--                             ^ meta.role-name.sql
--                              ^ punctuation.terminator.statement.sql

-- GRANT <permission> , ALTER ANY <securable class> TO <principal>
GRANT CREATE TABLE, ALTER ANY SCHEMA TO me
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.ddl.sql
--           ^^^^^ constant.language.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^^ keyword.other.verb.ddl.sql
--                        ^^^ constant.language.tsql
--                            ^^^^^^ constant.language.sql
--                                   ^^ keyword.context.sql
--                                      ^^ meta.role-name.sql

-- GRANT <permission> TO <principal> WITH GRANT OPTION ;
GRANT CREATE VIEW TO CarmineEs WITH GRANT OPTION;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.clause.with
--                             ^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                              ^ - meta.statement - meta.clause.with
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.ddl.sql
--           ^^^^ constant.language.sql
--                ^^ keyword.context.sql
--                   ^^^^^^^^^ meta.role-name.sql
--                             ^^^^ keyword.other.sql
--                                  ^^^^^ storage.modifier.sql
--                                        ^^^^^^ storage.modifier.sql
--                                              ^ punctuation.terminator.statement.sql

-- GRANT <permission> ON <class type> :: <securable> TO <principal> ;
GRANT CONTROL ON DATABASE::AdventureWorks2012 TO Sarah;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                    ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ constant.language.tsql
--            ^^ keyword.context.resource.tsql
--               ^^^^^^^^ storage.type.tsql
--                       ^^ punctuation.accessor.double-colon.tsql
--                         ^^^^^^^^^^^^^^^^^^ meta.database-name.sql
--                                            ^^ keyword.context.sql
--                                               ^^^^^ meta.role-name.sql
--                                                    ^ punctuation.terminator.statement.sql

-- GRANT <permission> ON <class type> :: <securable> TO <principal> ;
GRANT CONTROL ON ROLE::Admin TO Sarah;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                   ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ constant.language.tsql
--            ^^ keyword.context.resource.tsql
--               ^^^^ storage.type.tsql
--                   ^^ punctuation.accessor.double-colon.tsql
--                     ^^^^^ meta.role-name.sql
--                           ^^ keyword.context.sql
--                              ^^^^^ meta.role-name.sql
--                                   ^ punctuation.terminator.statement.sql

-- GRANT <permission> ON <securable> TO <principal> ;
GRANT INSERT ON dbo.some_table TO Sarah;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                     ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^^ keyword.context.resource.tsql
--              ^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^ meta.table-name.sql
--                             ^^ keyword.context.sql
--                                ^^^^^ meta.role-name.sql
--                                     ^ punctuation.terminator.statement.sql

-- GRANT <permission> ON <securable> ( <column name> , <column name> ) TO <principal> ;
GRANT UPDATE ON dbo.some_table (some_id, [some_field]) TO Sarah;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                             ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^^ keyword.context.resource.tsql
--              ^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^ meta.table-name.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^^^^ meta.column-name.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                        ^^^^^^^^^^ meta.column-name.sql
--                                                  ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                     ^^ keyword.context.sql
--                                                        ^^^^^ meta.role-name.sql
--                                                             ^ punctuation.terminator.statement.sql

-- GRANT <permission> ON <class type> :: <securable> TO <principal> ;
GRANT SELECT ON schema::some_schema TO Sarah;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                          ^ - meta.statement
-- ^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^^ keyword.context.resource.tsql
--              ^^^^^^ storage.type.tsql
--                    ^^ punctuation.accessor.double-colon.tsql
--                      ^^^^^^^^^^^ meta.database-name.sql
--                                  ^^ keyword.context.sql
--                                     ^^^^^ meta.role-name.sql
--                                          ^ punctuation.terminator.statement.sql

-- GRANT <permission> TO <principal> ;
GRANT SHOWPLAN TO AuditMonitor;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                            ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^^^ constant.language.tsql
--             ^^ keyword.context.sql
--                ^^^^^^^^^^^^ meta.role-name.sql
--                            ^ punctuation.terminator.statement.sql

-- GRANT VIEW SERVER STATE TO <principal> ;
grant view server state to somebody;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                 ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^ constant.language.tsql
--         ^^^^^^ constant.language.tsql
--                ^^^^^ constant.language.tsql
--                      ^^ keyword.context.sql
--                         ^^^^^^^^ meta.role-name.sql
--                                 ^ punctuation.terminator.statement.sql

-- GRANT EXECUTE ON <securable> TO <principal> ;
grant execute on some_schema.some_procedure to somebody;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                     ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ keyword.other.verb.control.sql
--            ^^ keyword.context.resource.tsql
--               ^^^^^^^^^^^ meta.table-name.sql
--                          ^ meta.table-name.sql punctuation.accessor.dot.sql
--                           ^^^^^^^^^^^^^^ meta.table-name.sql
--                                          ^^ keyword.context.sql
--                                             ^^^^^^^^ meta.role-name.sql
--                                                     ^ punctuation.terminator.statement.sql

-- GRANT <permission> ON <class type> :: <securable> TO <principal> ;
GRANT CREATE SEQUENCE ON SCHEMA::Test TO [AdventureWorks\Larry];
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                             ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^ keyword.other.verb.ddl.sql
--           ^^^^^^^^ constant.language.sql
--                    ^^ keyword.context.resource.tsql
--                       ^^^^^^ storage.type.tsql
--                             ^^ punctuation.accessor.double-colon.tsql
--                               ^^^^ meta.database-name.sql
--                                    ^^ keyword.context.sql
--                                       ^ punctuation.definition.identifier.begin.sql
--                                        ^^^^^^^^^^^^^^^^^^^^ meta.role-name.sql
--                                                            ^ punctuation.definition.identifier.end.sql
--                                                             ^ punctuation.terminator.statement.sql
-- CREATE SEQUENCE <schema name> . <sequence name> AS <data type> START WITH <constant>
--   INCREMENT BY <constant> MINVALUE <constant> MAXVALUE <constant> CYCLE CACHE <constant> ;
CREATE SEQUENCE Test.DecSeq
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.sequence
--^^^^^ meta.statement.create.sql - meta.sequence
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^ entity.name.struct.other.sql
--                  ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                   ^^^^^^ entity.name.struct.other.sql
    AS decimal(3,0)
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^ keyword.operator.assignment.as.sql
--     ^^^^^^^ storage.type.sql
--            ^ storage.type.sql punctuation.section.group.begin.tsql
--             ^ storage.type.sql constant.numeric.sql
--              ^ storage.type.sql punctuation.separator.sequence.sql
--               ^ storage.type.sql constant.numeric.sql
--                ^ storage.type.sql punctuation.section.group.end.tsql
    START WITH 125
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^^^^ storage.modifier.sql
--        ^^^^ keyword.other.sql
--             ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    INCREMENT BY 25
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^^^^^^^^ storage.modifier.sql
--            ^^ storage.modifier.sql
--               ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    MINVALUE 100
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    MAXVALUE 200
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    CYCLE
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^ meta.statement.create.sql meta.sequence.sql
--  ^^^^^ storage.modifier.sql
    CACHE 3;
-- <- meta.statement.create.sql meta.sequence.sql
--^^^^^^^^^ meta.statement.create.sql meta.sequence.sql
--         ^ - meta.statement
--  ^^^^^ storage.modifier.tsql
--        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^ punctuation.terminator.statement.sql

-- GRANT ALTER ON LOGIN :: <login name> TO <principal> ;
GRANT ALTER ON LOGIN::l TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                          ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^ keyword.other.verb.ddl.sql
--          ^^ keyword.context.resource.tsql
--             ^^^^^ storage.type.tsql
--                  ^^ punctuation.accessor.double-colon.tsql
--                    ^ meta.role-name.sql
--                      ^^ keyword.context.sql
--                         ^ meta.role-name.sql
--                          ^ punctuation.terminator.statement.sql
-- GRANT IMPERSONATE ON USER :: <user name> TO <principal> ;
GRANT IMPERSONATE ON USER::u TO v;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                               ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^^^^^^ constant.language.tsql
--                ^^ keyword.context.resource.tsql
--                   ^^^^ storage.type.tsql
--                       ^^ punctuation.accessor.double-colon.tsql
--                         ^ meta.role-name.sql
--                           ^^ keyword.context.sql
--                              ^ meta.role-name.sql
--                               ^ punctuation.terminator.statement.sql
-- GRANT VIEW DEFINITION ON OBJECT :: <object name> TO <principal> , <principal>
--   AS <principal> ;
GRANT VIEW DEFINITION ON OBJECT::dbo.t TO u1, u2 AS dbo;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                     ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^ constant.language.tsql
--         ^^^^^^^^^^ constant.language.tsql
--                    ^^ keyword.context.resource.tsql
--                       ^^^^^^ storage.type.tsql
--                             ^^ punctuation.accessor.double-colon.tsql
--                               ^^^ meta.table-name.sql
--                                  ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                   ^ meta.table-name.sql
--                                     ^^ keyword.context.sql
--                                        ^^ meta.role-name.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^^ meta.role-name.sql
--                                               ^^ keyword.operator.assignment.as.sql
--                                                  ^^^ meta.role-name.sql
--                                                     ^ punctuation.terminator.statement.sql
-- GRANT TAKE OWNERSHIP ON <object name> TO <principal>
GRANT TAKE
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^ meta.statement.grant.sql
--^^^ keyword.other.verb.dcl.sql
--    ^^^^ constant.language.tsql
    OWNERSHIP
-- <- meta.statement.grant.sql
--^^^^^^^^^^^ meta.statement.grant.sql
--  ^^^^^^^^^ constant.language.tsql
    ON t
-- <- meta.statement.grant.sql
--^^^^^^ meta.statement.grant.sql
--  ^^ keyword.context.resource.tsql
--     ^ meta.table-name.sql
    TO u
-- <- meta.statement.grant.sql
--^^^^^^ meta.statement.grant.sql
--  ^^ keyword.context.sql
--     ^ meta.role-name.sql
    AS
-- <- meta.statement.grant.sql
--^^^^ meta.statement.grant.sql
--  ^^ keyword.operator.assignment.as.sql
    dbo;
-- <- meta.statement.grant.sql
--^^^^^ meta.statement.grant.sql
--     ^ - meta.statement
--  ^^^ meta.role-name.sql
--     ^ punctuation.terminator.statement.sql

-- GRANT <permission> ON ASSEMBLY :: <assembly name> TO <principal> ;
GRANT CONTROL ON ASSEMBLY::a TO u;
-- <- meta.statement.grant.sql keyword.other.verb.dcl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                               ^ - meta.statement
--^^^ keyword.other.verb.dcl.sql
--    ^^^^^^^ constant.language.tsql
--            ^^ keyword.context.resource.tsql
--               ^^^^^^^^ storage.type.tsql - meta.other-name
--                       ^^ punctuation.accessor.double-colon.tsql - meta.other-name
--                         ^ meta.other-name.sql
--                           ^^ keyword.context.sql
--                              ^ meta.role-name.sql
--                               ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- IF statements
-- ----------------------------------------------------------------------------

-- IF <boolean expression> <sql statement> ELSE <sql statement>
IF DATENAME(weekday, GETDATE()) IN (N'Saturday', N'Sunday')
-- <- keyword.control.conditional
-- ^^^^^^^^ meta.function-call support.function
--         ^^^^^^^^^^^^^^^^^^^^ meta.function-call meta.group
--         ^ punctuation.section.arguments.begin.sql
--          ^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.arguments.sql
--                   ^^^^^^^ support.function.scalar.sql
--                          ^ punctuation.section.arguments.begin.sql
--                           ^ punctuation.section.arguments.end.sql
--                            ^ punctuation.section.arguments.end.sql
--                              ^^ keyword.operator.comparison
--                                 ^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--                                 ^ punctuation.section.group.begin.sql
--                                  ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                    ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                 ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                        ^ punctuation.section.group.end.sql
       SELECT 'Weekend';
--     ^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^ - meta.statement
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^ punctuation.terminator.statement.sql
ELSE
-- <- keyword.control.conditional
       SELECT 'Weekday';
--     ^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^ - meta.statement
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^ punctuation.terminator.statement.sql

-- ELSEIF | ELSIF (no T-SQL keywords, T-SQL writes ELSE IF)
ELSEIF
-- <- meta.column-name.sql - meta.statement - keyword.control
--^^^^ meta.column-name.sql - meta.statement - keyword.control
ELSIF
-- <- meta.column-name.sql - meta.statement - keyword.control
--^^^ meta.column-name.sql - meta.statement - keyword.control

-- THEN (no T-SQL keyword outside CASE)
THEN
-- <- meta.column-name.sql - meta.statement - keyword.control
--^^ meta.column-name.sql - meta.statement - keyword.control

-- IF <boolean expression> BEGIN <sql statement> END IF <boolean expression> <sql statement>
-- (END IF is no T-SQL keyword: END ends the block, IF starts the next statement)
IF @a = 1 BEGIN SELECT 1; END IF @b = 2 SELECT 2;
--                        ^^^^^^ - keyword.control.conditional.endif
--                        ^^^ meta.block.sql keyword.control.flow.end.sql
--                           ^ - meta.block
--                            ^^ keyword.control.conditional.if.sql - meta.block
END IF
-- <- keyword.control.flow.end.sql - keyword.control.conditional.endif
--^ keyword.control.flow.end.sql
--  ^^ keyword.control.conditional.if.sql

-- IF <boolean expression> BEGIN <sql statement> END ELSE BEGIN <sql statement> END
IF @a = 1 BEGIN SELECT 1; END ELSE BEGIN SELECT 2; END
-- <-  keyword.control.conditional.if.sql - meta.statement
--^^^^^^^^ - meta.statement
--        ^^^^^^ meta.block.sql - meta.statement
--              ^^^^^^^^ meta.block.sql meta.statement.select.sql
--                      ^^^^^ meta.block.sql - meta.statement
--                           ^^^^^^ - meta.statement
--                                 ^^^^^^ meta.block.sql - meta.statement
--                                       ^^^^^^^^ meta.block.sql meta.statement.select.sql
--                                               ^^^^^ meta.block.sql - meta.statement
-- ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--  ^ variable.other.readwrite.sql
--    ^ keyword.operator.comparison.sql
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--        ^^^^^ keyword.control.flow.begin.sql
--              ^^^^^^ keyword.other.verb.dml.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ punctuation.terminator.statement.sql
--                        ^^^ keyword.control.flow.end.sql
--                            ^^^^ keyword.control.conditional.else.sql
--                                 ^^^^^ keyword.control.flow.begin.sql
--                                       ^^^^^^ keyword.other.verb.dml.sql
--                                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                               ^ punctuation.terminator.statement.sql
--                                                 ^^^ keyword.control.flow.end.sql

-- IF EXISTS ( <query> ) <print statement>
IF EXISTS (SELECT 1 FROM t) PRINT 'x'
--^^^^^^^^^ - meta.statement
--         ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                        ^^ - meta.statement
--                          ^^^^^^^^^ meta.statement.print.sql - meta.statement.select
-- <- keyword.control.conditional.if.sql - meta.statement
-- ^^^^^^ keyword.operator.logical.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ meta.table-name.sql
--                        ^ punctuation.section.group.end.sql
--                          ^^^^^ support.function.tsql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^ meta.string.sql string.quoted.single.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql

-- ----------------------------------------------------------------------------
-- INSERT statements
-- ----------------------------------------------------------------------------

-- WITH <common table expression> INSERT INTO <object> <derived table> ;
WITH c AS (SELECT 1 AS a) INSERT INTO t SELECT a FROM c;
-- <- meta.statement.insert.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.select
--^^^^^^^^^ meta.statement.insert.sql meta.clause.with.sql - meta.statement.select
--         ^^^^^^^^^^^^^ meta.statement.insert.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                      ^^ meta.statement.insert.sql meta.clause.with.sql - meta.statement.select
--                        ^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.clause - meta.statement.select
--                                      ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql - meta.clause
--                                                     ^ - meta.statement
--^^ keyword.other.dml.sql
--                        ^^^^^^ keyword.other.verb.dml.sql

-- INSERT INTO <object> ( <column list> ) VALUES ( <expression> , ... ) , ( ... )
INSERT INTO my_table (foo, bar)
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml
--          ^^^^^^^^^^^^^^^^^^^^ - meta.function-call - support
--          ^^^^^^^^ meta.table-name
--                   ^ punctuation.section.group.begin
--                    ^^^ meta.column-name.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^ meta.column-name.sql
--                            ^ punctuation.section.group.end
VALUES (2, 'two'),
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^ keyword.other.dml.II
--     ^ punctuation.section.group.begin
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.separator.sequence.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^^^ meta.string.sql string.quoted.single.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--              ^ punctuation.section.group.end
--               ^ punctuation.separator.sequence.sql
       (3, 'three')
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--     ^ punctuation.section.group.begin.sql
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.separator.sequence.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^^^^^ meta.string.sql string.quoted.single.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                ^ punctuation.section.group.end.sql

-- INSERT INTO <temporary table name> VALUES ( <expression> , ... ) , ( ... )
INSERT INTO #my_table
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml
--          ^^^^^^^^^ meta.table-name - meta.function-call - support
VALUES (2, 'two'),
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^ keyword.other.dml.II
--     ^ punctuation.section.group.begin.sql
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.separator.sequence.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^^^ meta.string.sql string.quoted.single.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--              ^ punctuation.section.group.end.sql
--               ^ punctuation.separator.sequence.sql
       (3, 'three')
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--     ^ punctuation.section.group.begin.sql
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.separator.sequence.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^^^^^ meta.string.sql string.quoted.single.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                ^ punctuation.section.group.end.sql

-- INSERT INTO <table variable> VALUES ( <expression> , ... ) , ( ... )
insert into @foo values
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--           ^^^ meta.table-name.sql variable.other.readwrite.sql
--               ^^^^^^ keyword.other.dml.II.sql
    (1,2),
-- <- meta.statement.insert.sql
--^^^^^^^^ meta.statement.insert.sql
--  ^ punctuation.section.group.begin.sql
--   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.section.group.end.sql
--       ^ punctuation.separator.sequence.sql
    (3,4)
-- <- meta.statement.insert.sql
--^^^^^^^ meta.statement.insert.sql
--  ^ punctuation.section.group.begin.sql
--   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.section.group.end.sql

-- INSERT INTO <table variable> VALUES ( <expression> , ... ) , ( ... )
insert into @bar values
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--           ^^^ meta.table-name.sql variable.other.readwrite.sql
--               ^^^^^^ keyword.other.dml.II.sql
    (1,22),
-- <- meta.statement.insert.sql
--^^^^^^^^^ meta.statement.insert.sql
--  ^ punctuation.section.group.begin.sql
--   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--    ^ punctuation.separator.sequence.sql
--     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.section.group.end.sql
--        ^ punctuation.separator.sequence.sql
    (2,44)
-- <- meta.statement.insert.sql
--^^^^^^^^ meta.statement.insert.sql
--  ^ punctuation.section.group.begin.sql
--   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--    ^ punctuation.separator.sequence.sql
--     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.section.group.end.sql

-- INSERT INTO <object> ( <column list> ) <select statement>
INSERT INTO some_schema.some_table
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^ meta.table-name.sql
--                     ^ meta.table-name.sql punctuation.accessor.dot.sql
--                      ^^^^^^^^^^ meta.table-name.sql
    (id, some_field)
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--  ^ punctuation.section.group.begin.sql
--   ^^ meta.column-name.sql
--     ^ punctuation.separator.sequence.sql
--       ^^^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.section.group.end.sql
SELECT main.id, other.another_field
-- <- meta.statement.insert.sql meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ meta.column-name.sql
--         ^ meta.column-name.sql punctuation.accessor.dot.sql
--          ^^ meta.column-name.sql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^ meta.column-name.sql
--                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                    ^^^^^^^^^^^^^ meta.column-name.sql
FROM @table_variable AS main
-- <- meta.statement.insert.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^^^^^^^^^^^^^^ meta.table-name.sql variable.other.readwrite.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^ meta.alias.table.sql
CROSS JOIN some_func(@param) AS other
-- <- meta.statement.insert.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
-- ^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^ meta.function-call.sql support.function.sql
--                  ^ punctuation.section.arguments.begin.sql
--                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                    ^^^^^ variable.other.readwrite.sql
--                         ^ punctuation.section.arguments.end.sql
--                           ^^ keyword.operator.assignment.as.sql
--                              ^^^^^ meta.alias.table.sql

-- DROP TABLE IF EXISTS <temporary table name> ;
DROP TABLE IF EXISTS #SampleTempTable;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                                   ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^ meta.table-name.sql punctuation.definition.variable.tsql
--                    ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                   ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- CREATE TABLE <temporary table name> ( <column definition> , <column definition> ) ;
CREATE TABLE #SampleTempTable (id INT, message nvarchar(50));
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                          ^ - meta.statement
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^^^^^^^ meta.table.sql entity.name.struct.table.sql
--           ^ punctuation.definition.variable.tsql
--                            ^ punctuation.section.group.begin.sql
--                             ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                ^^^ storage.type.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                             ^^^^^^^^ storage.type.sql
--                                                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                                                      ^^ storage.type.sql constant.numeric.sql
--                                                        ^ storage.type.sql punctuation.section.group.end.tsql
--                                                         ^ punctuation.section.group.end.sql
--                                                          ^ punctuation.terminator.statement.sql
-- INSERT INTO <temporary table name> VALUES ( <expression> , <expression> ) ;
INSERT INTO #SampleTempTable VALUES (null, 'hello');
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                 ^ - meta.statement
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql punctuation.definition.variable.tsql
--           ^^^^^^^^^^^^^^^ meta.table-name.sql - punctuation
--                           ^^^^^^ keyword.other.dml.II.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^^^ constant.language.null.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                          ^^^^^ meta.string.sql string.quoted.single.sql
--                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^ punctuation.section.group.end.sql
--                                                 ^ punctuation.terminator.statement.sql
-- INSERT INTO <temporary table name> VALUES ( <expression> , <expression> ) ;
INSERT INTO #SampleTempTable VALUES (10, null);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql punctuation.definition.variable.tsql
--           ^^^^^^^^^^^^^^^ meta.table-name.sql
--                           ^^^^^^ keyword.other.dml.II.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^^ constant.language.null.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.terminator.statement.sql
-- INSERT INTO <temporary table name> VALUES ( <expression> , <expression> ) ;
INSERT INTO #SampleTempTable VALUES (17, 'abc');
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql punctuation.definition.variable.tsql
--           ^^^^^^^^^^^^^^^ meta.table-name.sql
--                           ^^^^^^ keyword.other.dml.II.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.terminator.statement.sql
-- INSERT INTO <temporary table name> VALUES ( <expression> , <expression> ) ;
INSERT INTO #SampleTempTable VALUES (17, 'yes');
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql punctuation.definition.variable.tsql
--           ^^^^^^^^^^^^^^^ meta.table-name.sql
--                           ^^^^^^ keyword.other.dml.II.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.section.group.end.sql
--                                             ^ punctuation.terminator.statement.sql
-- INSERT INTO <temporary table name> VALUES ( <expression> , <expression> ) ;
INSERT INTO #SampleTempTable VALUES (null, null);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql punctuation.definition.variable.tsql
--           ^^^^^^^^^^^^^^^ meta.table-name.sql
--                           ^^^^^^ keyword.other.dml.II.sql
--                                  ^ punctuation.section.group.begin.sql
--                                   ^^^^ constant.language.null.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^ constant.language.null.sql
--                                             ^ punctuation.section.group.end.sql
--                                              ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql

-- INSERT <object> VALUES ( NULL ) ;
INSERT t VALUES (NULL);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^^^^ keyword.other.dml.II.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^ constant.language.null.sql
--                   ^ punctuation.section.group.end.sql
--                    ^ punctuation.terminator.statement.sql

-- INSERT INTO <object> ( <column list> ) OUTPUT <dml select list> INTO <table variable>
--   ( <column list> ) VALUES ( DEFAULT ) ;
INSERT INTO t (a) OUTPUT INSERTED.a INTO @log (a) VALUES (DEFAULT);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                                ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^^ storage.modifier.output.tsql
--                       ^^^^^^^^ meta.column-name.sql constant.language.table.tsql
--                               ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--                                ^ meta.column-name.sql
--                                  ^^^^ keyword.other.tsql
--                                       ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                        ^^^ variable.other.readwrite.sql
--                                            ^ punctuation.section.group.begin.sql
--                                             ^ meta.column-name.sql
--                                              ^ punctuation.section.group.end.sql
--                                                ^^^^^^ keyword.other.dml.II.sql
--                                                       ^ punctuation.section.group.begin.sql
--                                                        ^^^^^^^ constant.language.default.sql
--                                                               ^ punctuation.section.group.end.sql
--                                                                ^ punctuation.terminator.statement.sql

-- INSERT INTO <object> ( <column list> ) OUTPUT <dml select list> VALUES ( <expression> ) ;
INSERT INTO t (a) OUTPUT INSERTED.a VALUES (1);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^^^ storage.modifier.output.tsql
--                       ^^^^^^^^ meta.column-name.sql constant.language.table.tsql
--                               ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--                                ^ meta.column-name.sql
--                                  ^^^^^^ keyword.other.dml.II.sql
--                                         ^ punctuation.section.group.begin.sql
--                                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- INSERT TOP ( <expression> ) PERCENT INTO <table name> <select statement> ;
INSERT TOP (10) PERCENT INTO t SELECT a FROM u;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.select
--                             ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^ punctuation.section.group.begin.sql
--          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.section.group.end.sql
--              ^^^^^^^ keyword.other.dml.tsql
--                      ^^^^ keyword.other.dml.sql
--                           ^ meta.table-name.sql
--                             ^^^^^^ keyword.other.verb.dml.sql
--                                    ^ meta.column-name.sql
--                                      ^^^^ keyword.other.dml.sql
--                                           ^ meta.table-name.sql
--                                            ^ punctuation.terminator.statement.sql
-- INSERT <table name> ( <column name> ) VALUES ( <expression> ) ;
INSERT t (a) VALUES (1);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^ punctuation.section.group.begin.sql
--        ^ meta.column-name.sql
--         ^ punctuation.section.group.end.sql
--           ^^^^^^ keyword.other.dml.II.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ punctuation.terminator.statement.sql
-- INSERT TOP ( <expression> ) INTO <table name> <select statement>
INSERT
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
    TOP (@n)
-- <- meta.statement.insert.sql
--^^^^^^^^^^ meta.statement.insert.sql
--  ^^^ keyword.other.dml.tsql
--      ^ punctuation.section.group.begin.sql
--       ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--        ^ variable.other.readwrite.sql
--         ^ punctuation.section.group.end.sql
    INTO
-- <- meta.statement.insert.sql
--^^^^^^ meta.statement.insert.sql
--  ^^^^ keyword.other.dml.sql
    t
-- <- meta.statement.insert.sql
--^^^ meta.statement.insert.sql
--  ^ meta.table-name.sql
    SELECT a FROM u;
-- <- meta.statement.insert.sql - meta.statement.select
--^^ meta.statement.insert.sql - meta.statement.select
--  ^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--                 ^ - meta.statement
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.column-name.sql
--           ^^^^ keyword.other.dml.sql
--                ^ meta.table-name.sql
--                 ^ punctuation.terminator.statement.sql

-- INSERT INTO <object> ( <column list> ) <execute statement> ;
INSERT INTO t (a) EXEC p;
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql - meta.statement.execute
--^^^^^^^^^^^^^^^^ meta.statement.insert.sql - meta.statement.execute
--                ^^^^^^ meta.statement.insert.sql meta.statement.execute.sql
--                      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.column-name.sql
--              ^ punctuation.section.group.end.sql
--                ^^^^ keyword.other.verb.dynamic.sql
--                     ^ meta.procedure-name.sql
--                      ^ punctuation.terminator.statement.sql
-- INSERT INTO <object> <execute statement>
INSERT INTO t
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
EXECUTE p @a = 1
-- <- meta.statement.insert.sql meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.execute.sql
--^^^^^ keyword.other.verb.dynamic.sql
--      ^ meta.procedure-name.sql
--        ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--         ^ variable.other.readwrite.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^ meta.statement.select.sql
--      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql

-- BULK INSERT <table name> FROM '<data file>' WITH ( <bulk insert option> ) ;
BULK INSERT t FROM 'f.csv' WITH (FIELDTERMINATOR = ',');
-- <- meta.statement.bulk-insert.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql - meta.clause.with
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql meta.clause.with.sql
--                                                     ^ - meta.statement - meta.clause.with
--^^ keyword.other.verb.dml.sql
--   ^^^^^^ keyword.other.verb.dml.sql
--          ^ meta.table-name.sql
--            ^^^^ keyword.other.dml.tsql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^^^^ keyword.other.tsql
--                              ^ punctuation.section.group.begin.sql
--                               ^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                               ^ keyword.operator.assignment.tsql
--                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                  ^ meta.string.sql string.quoted.single.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- KILL statements
-- ----------------------------------------------------------------------------

-- KILL <session id> WITH STATUSONLY ;
KILL 53 WITH STATUSONLY;
-- <- meta.statement.kill.sql keyword.other.verb.admin.sql - meta.clause.with
--^^^^^^ meta.statement.kill.sql - meta.clause.with
--      ^^^^^^^^^^^^^^^ meta.statement.kill.sql meta.clause.with.sql
--                     ^ - meta.statement - meta.clause.with
--^^ keyword.other.verb.admin.sql
--   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^^^^ keyword.other.tsql
--           ^^^^^^^^^^ constant.language.with.tsql
--                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- MERGE statements
-- ----------------------------------------------------------------------------

-- WITH <common table expression> MERGE INTO <target table> USING <table source>
--   ON <merge search condition> WHEN MATCHED THEN DELETE ;
WITH c AS (SELECT 1 AS a) MERGE INTO t USING c ON t.a = c.a WHEN MATCHED THEN DELETE;
-- <- meta.statement.merge.sql meta.clause.with.sql keyword.other.dml.sql - meta.statement.select
--^^^^^^^^^ meta.statement.merge.sql meta.clause.with.sql - meta.statement.select
--         ^^^^^^^^^^^^^ meta.statement.merge.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                      ^^ meta.statement.merge.sql meta.clause.with.sql - meta.statement.select
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.clause - meta.statement.merge meta.statement.merge
--                                                                                  ^ - meta.statement
--^^ keyword.other.dml.sql
--                        ^^^^^ keyword.other.verb.dml.sql

-- MERGE <target table> <table alias> USING <table source> <table alias> ON <merge search condition>
--   WHEN MATCHED THEN UPDATE SET <set clause> WHEN NOT MATCHED BY TARGET THEN INSERT ...
--   WHEN NOT MATCHED BY SOURCE THEN DELETE ;
MERGE sales.category t
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^ keyword.other
--   ^ - meta.table-name
--    ^^^^^^^^^^^^^^ meta.table-name
--                  ^ - meta.table-name - meta.alias
--                   ^ meta.alias.table
--                    ^ - meta.alias
    USING sales.category_staging s
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^^ keyword.other.dml.sql
--       ^ - meta.table-name
--        ^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
--                              ^ - meta.table-name - meta.alias
--                               ^ meta.alias.table
--                                ^ - meta.alias
ON (s.category_id = t.category_id)
-- <- meta.statement.merge.sql keyword.control.conditional
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
-- ^ punctuation.section.group.begin.sql
--  ^^^^^^^^^^^^^ meta.column-name
--                ^ keyword.operator.comparison
--                  ^^^^^^^^^^^^^ meta.column-name
--                               ^ punctuation.section.group.end.sql
WHEN MATCHED
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^^^^^ keyword.control.conditional.sql
    THEN UPDATE SET
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^ keyword.control.conditional.sql
--       ^^^^^^ keyword.other.dml
--              ^^^ keyword.other.dml
        t.category_name = s.category_name,
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--      ^^^^^^^^^^^^^^^ meta.column-name
--                      ^ keyword.operator
--                        ^^^^^^^^^^^^^^^ meta.column-name
--                                       ^ punctuation.separator.sequence
        t.amount = s.amount
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--      ^^^^^^^^ meta.column-name
--               ^ keyword.operator
--                 ^^^^^^^^ meta.column-name
WHEN NOT MATCHED BY TARGET
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^ keyword.control.conditional.sql
--                  ^^^^^^ keyword.control.conditional.sql
    THEN INSERT (category_id, category_name, amount)
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^ keyword.control.conditional.sql
--       ^^^^^^ keyword.other.dml
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--              ^ punctuation.section.group.begin
--               ^^^^^^^^^^^ meta.column-name
--                          ^ punctuation.separator.sequence
--                            ^^^^^^^^^^^^^ meta.column-name
--                                         ^ punctuation.separator.sequence
--                                           ^^^^^^ meta.column-name
--                                                 ^ punctuation.section.group.end
         VALUES (s.category_id, s.category_name, s.amount)
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--       ^^^^^^ keyword.other.dml.II
--              ^ punctuation.section.group.begin
--               ^^^^^^^^^^^^^ meta.column-name
--                            ^ punctuation.separator.sequence
--                              ^^^^^^^^^^^^^^^ meta.column-name
--                                             ^ punctuation.separator.sequence
--                                               ^^^^^^^^ meta.column-name
--                                                       ^ punctuation.section.group.end
WHEN NOT MATCHED BY SOURCE
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^ keyword.control.conditional.sql
--                  ^^^^^^ keyword.control.conditional.sql
    THEN DELETE;
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^ meta.statement.merge.sql
--             ^ - meta.statement
--  ^^^^ keyword.control.conditional.sql
--       ^^^^^^ keyword.other.dml
--             ^ punctuation.terminator.statement

--------------
-- SET <set option> ON
SET ANSI_NULLS ON
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^ constant.language.switch
--             ^^ constant.language.boolean
GO
-- <- keyword.control.flow.go.tsql
-- SET <set option> ON
SET QUOTED_IDENTIFIER ON
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch
--                    ^^ constant.language.boolean
GO
-- <- keyword.control.flow.go.tsql
-- CREATE TABLE <table name> ( <column definition> ROWGUIDCOL NOT NULL CONSTRAINT ... DEFAULT ... ,
--   ... , CONSTRAINT <constraint name> PRIMARY KEY CLUSTERED ( <column name> ASC )
--   <index option clause> ) ON <filegroup>
CREATE TABLE [dbo].[be_Categories](
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql punctuation.definition.identifier.begin.sql
--            ^^^ entity.name.struct.table.sql
--               ^ entity.name.struct.table.sql punctuation.definition.identifier.end.sql
--                ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--                 ^ entity.name.struct.table.sql punctuation.definition.identifier.begin.sql
--                  ^^^^^^^^^^^^^ entity.name.struct.table.sql
--                               ^ entity.name.struct.table.sql punctuation.definition.identifier.end.sql
--                                ^ punctuation.section.group.begin.sql
    [CategoryID] [uniqueidentifier] ROWGUIDCOL NOT NULL CONSTRAINT [DF_be_Categories_CategoryID] DEFAULT (newid()),
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--             ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--               ^ storage.type.sql
--                ^^^^^^^^^^^^^^^^^ storage.type.sql
--                                  ^^^^^^^^^^ storage.modifier
--                                             ^^^ keyword.operator.logical
--                                                 ^^^^ constant.language.null
--                                                      ^^^^^^^^^^ storage.modifier
--                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.constraint-name
--                                                                                               ^^^^^^^ keyword.other.ddl.sql
--                                                                                                       ^ punctuation.section.group.begin
--                                                                                                        ^^^^^ meta.function-call support.function
--                                                                                                             ^ punctuation.section.arguments.begin
--                                                                                                              ^ punctuation.section.arguments.end
--                                                                                                               ^ punctuation.section.group.end
--                                                                                                                ^ punctuation.separator.sequence
    [CategoryName] [nvarchar](50) NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--               ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--                 ^ storage.type.sql
--                  ^^^^^^^^^ storage.type.sql
--                           ^ storage.type.sql punctuation.section.group.begin.tsql
--                            ^^ storage.type.sql constant.numeric.sql
--                              ^ storage.type.sql punctuation.section.group.end.tsql
--                                ^^^^ constant.language.null.sql
--                                    ^ punctuation.separator.sequence.sql
    [Description] [nvarchar](200) NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--                ^ storage.type.sql
--                 ^^^^^^^^^ storage.type.sql
--                          ^ storage.type.sql punctuation.section.group.begin.tsql
--                           ^^^ storage.type.sql constant.numeric.sql
--                              ^ storage.type.sql punctuation.section.group.end.tsql
--                                ^^^^ constant.language.null.sql
--                                    ^ punctuation.separator.sequence.sql
    [ParentID] [uniqueidentifier] NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--             ^ storage.type.sql
--              ^^^^^^^^^^^^^^^^^ storage.type.sql
--                                ^^^^ constant.language.null.sql
--                                    ^ punctuation.separator.sequence.sql
    CONSTRAINT [PK_be_Categories] PRIMARY KEY CLUSTERED
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ storage.modifier
--             ^^^^^^^^^^^^^^^^^^ meta.constraint-name
--                                ^^^^^^^ storage.modifier
--                                        ^^^ storage.modifier
--                                            ^^^^^^^^^ storage.modifier
    (
-- <- meta.statement.create.sql meta.table.sql
--^^^ meta.statement.create.sql meta.table.sql
--  ^ punctuation.section.group.begin.sql
        [CategoryID] ASC
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^^^ meta.column-name
--                   ^^^ keyword.other.order
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
-- <- meta.statement.create.sql meta.table.sql
--^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                                                                                                           ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--  ^ punctuation.section.group.end.sql
--    ^^^^ keyword.other.dml
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^^^^ constant.language.with
--                    ^ keyword.operator.assignment
--                      ^^^ constant.language.boolean
--                         ^ punctuation.separator.sequence
--                           ^^^^^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                  ^ keyword.operator.assignment.tsql
--                                                    ^^^ constant.language.boolean.sql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                                        ^ keyword.operator.assignment.tsql
--                                                                          ^^^ constant.language.boolean.sql
--                                                                             ^ punctuation.separator.sequence.sql
--                                                                               ^^^^^^^^^^^^^^^ constant.language.with
--                                                                                               ^ keyword.operator.assignment
--                                                                                                 ^^ constant.language.boolean
--                                                                                                   ^ punctuation.separator.sequence
--                                                                                                     ^^^^^^^^^^^^^^^^ constant.language.with
--                                                                                                                      ^ keyword.operator.assignment
--                                                                                                                        ^^ constant.language.boolean
--                                                                                                                          ^ punctuation.section.group.end
--                                                                                                                            ^^ keyword.other
--                                                                                                                               ^^^^^^^^^ meta.filegroup-name
) ON [PRIMARY]
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^ keyword.other
--   ^^^^^^^^^ meta.filegroup-name
--   ^ punctuation.definition.identifier.begin
--           ^ punctuation.definition.identifier.end
GO
-- <- keyword.control.flow.go.tsql
--------------
-- CREATE TABLE <table name> ( <column definition> , ... , <computed column definition> ,
--   CONSTRAINT <constraint name> PRIMARY KEY CLUSTERED ( ... ) <index option clause> )
--   ON <filegroup>
CREATE TABLE [dbo].[table_with_constraint_following_derived_column](
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql punctuation.definition.identifier.begin.sql
--            ^^^ entity.name.struct.table.sql
--               ^ entity.name.struct.table.sql punctuation.definition.identifier.end.sql
--                ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--                 ^ entity.name.struct.table.sql punctuation.definition.identifier.begin.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ entity.name.struct.table.sql
--                                                                ^ entity.name.struct.table.sql punctuation.definition.identifier.end.sql
--                                                                 ^ punctuation.section.group.begin.sql
    [SomeID] [uniqueidentifier] ROWGUIDCOL NOT NULL CONSTRAINT [DF_be_Categories_CategoryID] DEFAULT (newid()),
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--         ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--           ^ storage.type.sql
--            ^^^^^^^^^^^^^^^^^ storage.type.sql
--                              ^^^^^^^^^^ storage.modifier.tsql
--                                         ^^^ keyword.operator.logical.sql
--                                             ^^^^ constant.language.null.sql
--                                                  ^^^^^^^^^^ storage.modifier.sql
--                                                             ^ meta.constraint-name.sql punctuation.definition.identifier.begin.sql
--                                                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.constraint-name.sql
--                                                                                         ^ meta.constraint-name.sql punctuation.definition.identifier.end.sql
--                                                                                           ^^^^^^^ keyword.other.ddl.sql
--                                                                                                   ^ punctuation.section.group.begin.sql
--                                                                                                    ^^^^^ support.function.sql
--                                                                                                         ^ punctuation.section.arguments.begin.sql
--                                                                                                          ^ punctuation.section.arguments.end.sql
--                                                                                                           ^ punctuation.section.group.end.sql
--                                                                                                            ^ punctuation.separator.sequence.sql
    [Data] [nvarchar](MAX) NOT NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--         ^ storage.type.sql
--          ^^^^^^^^^ storage.type.sql
--                   ^ storage.type.sql punctuation.section.group.begin.tsql
--                    ^^^ storage.type.sql constant.language.max.sql
--                       ^ storage.type.sql punctuation.section.group.end.tsql
--                         ^^^ keyword.operator.logical.sql
--                             ^^^^ constant.language.null.sql
--                                 ^ punctuation.separator.sequence.sql
    [DerivedColumn1] AS CAST(JSON_VALUE([Data], '$.info.address.PostCode') AS NVARCHAR(1000))
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^ meta.column-name variable.other.member.declaration
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.computed-column-definition meta.function-call
--                      ^^^^ support.function
--                          ^ punctuation.section.arguments.begin
--                           ^^^^^^^^^^ support.function
--                                     ^ punctuation.section.arguments.begin
--                                      ^^^^^^ meta.group meta.function-call meta.group meta.column-name
--                                            ^ meta.group meta.function-call meta.group punctuation.separator.arguments
--                                              ^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single
--                                                                       ^ punctuation.section.arguments.end
--                                                                         ^^ keyword.operator.assignment
--                                                                            ^^^^^^^^^^^^^^ storage.type
--                                                                                          ^ punctuation.section.arguments.end
    CONSTRAINT [PK_be_Categories] PRIMARY KEY CLUSTERED
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ storage.modifier
--             ^^^^^^^^^^^^^^^^^^ meta.constraint-name
--                                ^^^^^^^ storage.modifier
--                                        ^^^ storage.modifier
--                                            ^^^^^^^^^ storage.modifier
    (
-- <- meta.statement.create.sql meta.table.sql
--^^^ meta.statement.create.sql meta.table.sql
--  ^ punctuation.section.group.begin.sql
        [CategoryID] ASC
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--      ^^^^^^^^^^^^ meta.column-name
--                   ^^^ keyword.other.order
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
-- <- meta.statement.create.sql meta.table.sql
--^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                                                                                                           ^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql - meta.clause.with
--  ^ punctuation.section.group.end.sql
--    ^^^^ keyword.other.dml
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^^^^ constant.language.with
--                    ^ keyword.operator.assignment
--                      ^^^ constant.language.boolean
--                         ^ punctuation.separator.sequence
--                           ^^^^^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                  ^ keyword.operator.assignment.tsql
--                                                    ^^^ constant.language.boolean.sql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                                        ^ keyword.operator.assignment.tsql
--                                                                          ^^^ constant.language.boolean.sql
--                                                                             ^ punctuation.separator.sequence.sql
--                                                                               ^^^^^^^^^^^^^^^ constant.language.with
--                                                                                               ^ keyword.operator.assignment
--                                                                                                 ^^ constant.language.boolean
--                                                                                                   ^ punctuation.separator.sequence
--                                                                                                     ^^^^^^^^^^^^^^^^ constant.language.with
--                                                                                                                      ^ keyword.operator.assignment
--                                                                                                                        ^^ constant.language.boolean
--                                                                                                                          ^ punctuation.section.group.end
--                                                                                                                            ^^ keyword.other
--                                                                                                                               ^^^^^^^^^ meta.filegroup-name
) ON [PRIMARY]
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^ keyword.other
--   ^^^^^^^^^ meta.filegroup-name
--   ^ punctuation.definition.identifier.begin
--           ^ punctuation.definition.identifier.end
GO
-- <- keyword.control.flow.go.tsql
--------------
-- CREATE TABLE <table name> ( <column name> <data type> NOT NULL PRIMARY KEY , ... ,
--   <column name> <data type> NOT NULL REFERENCES <table name> ( <column name> ) , ) ON <filegroup>
CREATE TABLE [Employee](
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql punctuation.definition.identifier.begin.sql
--            ^^^^^^^^ entity.name.struct.table.sql
--                    ^ entity.name.struct.table.sql punctuation.definition.identifier.end.sql
--                     ^ punctuation.section.group.begin.sql
   [EmployeeID] [int] NOT NULL PRIMARY KEY,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^^^^^^^^^^ meta.column-name
--              ^^^^^ storage.type
--                    ^^^ keyword.operator.logical
--                        ^^^^ constant.language.null
--                             ^^^^^^^ storage.modifier
--                                     ^^^ storage.modifier
--                                        ^ punctuation.separator.sequence
   [FirstName] VARCHAR(250) NOT NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--             ^^^^^^^ storage.type.sql
--                    ^ storage.type.sql punctuation.section.group.begin.tsql
--                     ^^^ storage.type.sql constant.numeric.sql
--                        ^ storage.type.sql punctuation.section.group.end.tsql
--                          ^^^ keyword.operator.logical.sql
--                              ^^^^ constant.language.null.sql
--                                  ^ punctuation.separator.sequence.sql
   [LastName] VARCHAR(250) NOT NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--            ^^^^^^^ storage.type.sql
--                   ^ storage.type.sql punctuation.section.group.begin.tsql
--                    ^^^ storage.type.sql constant.numeric.sql
--                       ^ storage.type.sql punctuation.section.group.end.tsql
--                         ^^^ keyword.operator.logical.sql
--                             ^^^^ constant.language.null.sql
--                                 ^ punctuation.separator.sequence.sql
   [DepartmentID] [int] NOT NULL REFERENCES [Department](DepartmentID),
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--  ^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--                ^ storage.type.sql
--                 ^^^^ storage.type.sql
--                      ^^^ keyword.operator.logical
--                          ^^^^ constant.language.null
--                               ^^^^^^^^^^ storage.modifier
--                                          ^^^^^^^^^^^^ meta.table-name
--                                                      ^ punctuation.section.group.begin
--                                                       ^^^^^^^^^^^^ meta.column-name
--                                                                   ^ punctuation.section.group.end
--                                                                    ^ punctuation.separator.sequence
) ON [PRIMARY]
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end
--^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^ keyword.other
GO
-- <- keyword.control.flow.go.tsql
-- SELECT * FROM <table name> <table alias> CROSS APPLY ( <query> ) <table alias>
SELECT * FROM Department D
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ meta.table-name.sql
--                       ^ meta.alias.table.sql
CROSS APPLY
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
   (
-- <- meta.statement.select.sql
--^^ meta.statement.select.sql
-- ^ punctuation.section.group.begin.sql
   SELECT * FROM Employee E
-- <- meta.statement.select.sql
--^ meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^ keyword.other.verb.dml.sql
--        ^ constant.other.wildcard.asterisk.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^^^^^ meta.table-name.sql
--                        ^ meta.alias.table.sql
   WHERE E.DepartmentID = D.DepartmentID
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^ keyword.other.dml.sql
--       ^ meta.column-name.sql
--        ^ meta.column-name.sql punctuation.accessor.dot.sql
--         ^^^^^^^^^^^^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ meta.column-name.sql
--                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                          ^^^^^^^^^^^^ meta.column-name.sql
   ) A
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^ meta.statement.select.sql
-- ^ punctuation.section.group.end.sql
--   ^ meta.alias.table.sql
GO
-- <- keyword.control.flow.go.tsql
-- SELECT * FROM <table name> <table alias> OUTER APPLY ( <query> ) <table alias>
SELECT * FROM Department D
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ meta.table-name.sql
--                       ^ meta.alias.table.sql
OUTER APPLY
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
   (
-- <- meta.statement.select.sql
--^^ meta.statement.select.sql
-- ^ punctuation.section.group.begin.sql
   SELECT * FROM Employee E
-- <- meta.statement.select.sql
--^ meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^ keyword.other.verb.dml.sql
--        ^ constant.other.wildcard.asterisk.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^^^^^ meta.table-name.sql
--                        ^ meta.alias.table.sql
   WHERE E.DepartmentID = D.DepartmentID
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^ keyword.other.dml.sql
--       ^ meta.column-name.sql
--        ^ meta.column-name.sql punctuation.accessor.dot.sql
--         ^^^^^^^^^^^^ meta.column-name.sql
--                      ^ keyword.operator.comparison.sql
--                        ^ meta.column-name.sql
--                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                          ^^^^^^^^^^^^ meta.column-name.sql
   ) A
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^ meta.statement.select.sql
-- ^ punctuation.section.group.end.sql
--   ^ meta.alias.table.sql
GO
-- <- keyword.control.flow.go.tsql
--------------------
-- IF EXISTS ( <query> ) BEGIN DROP FUNCTION <function name> END
IF EXISTS (SELECT * FROM sys.objects WHERE OBJECT_ID = OBJECT_ID(N'[fn_GetAllEmployeeOfADepartment]') AND type IN (N'IF'))
-- <-  keyword.control.conditional.if.sql - meta.statement
--^^^^^^^^^ - meta.statement
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                       ^ - meta.statement
-- ^^^^^^ keyword.operator.logical.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.verb.dml.sql
--                ^ constant.other.wildcard.asterisk.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^^^ meta.table-name.sql
--                          ^ meta.table-name.sql punctuation.accessor.dot.sql
--                           ^^^^^^^ meta.table-name.sql
--                                   ^^^^^ keyword.other.dml.sql
--                                         ^^^^^^^^^ meta.column-name.sql
--                                                   ^ keyword.operator.comparison.sql
--                                                     ^^^^^^^^^ support.function.sql
--                                                              ^ punctuation.section.arguments.begin.sql
--                                                               ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                 ^ meta.string.sql string.quoted.single.sql
--                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                  ^ punctuation.section.arguments.end.sql
--                                                                                                    ^^^ keyword.operator.logical.sql
--                                                                                                        ^^^^ meta.column-name.sql
--                                                                                                             ^^ keyword.operator.comparison.sql
--                                                                                                                ^ punctuation.section.group.begin.sql
--                                                                                                                 ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                                   ^^ meta.string.sql string.quoted.single.sql
--                                                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                                      ^ punctuation.section.group.end.sql
--                                                                                                                       ^ punctuation.section.group.end.sql
BEGIN
--^^^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.begin.sql
--^^^ keyword.control.flow.begin.sql
   DROP FUNCTION dbo.fn_GetAllEmployeeOfADepartment -- TODO: scope this correctly
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
-- ^^^^ keyword.other.verb.ddl.sql
--      ^^^^^^^^ keyword.other.ddl.sql
--               ^^^ meta.procedure-name.sql
--                  ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name.sql
END
--^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.end.sql
--^ keyword.control.flow.end.sql
GO
-- <- keyword.control.flow.go.tsql

-- MERGE <table variable> <table alias> USING <table variable> <table alias> ON
--   <merge search condition>
--   WHEN MATCHED THEN UPDATE SET <set clause> WHEN NOT MATCHED THEN INSERT ( ... ) VALUES ( ... )
--   OUTPUT $action , INSERTED . * INTO <table variable> ;
merge @foo foo
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^^^ meta.table-name.sql variable.other.readwrite.sql
--         ^^^ meta.alias.table.sql
using @bar bar
-- <- meta.statement.merge.sql keyword.other.dml.sql
--^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.dml.sql
--    ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^^^ meta.table-name.sql variable.other.readwrite.sql
--         ^^^ meta.alias.table.sql
    on foo.a = bar.a
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^ keyword.control.conditional.sql
--     ^^^ meta.column-name.sql
--        ^ meta.column-name.sql punctuation.accessor.dot.sql
--         ^ meta.column-name.sql
--           ^ keyword.operator.comparison.sql
--             ^^^ meta.column-name.sql
--                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                 ^ meta.column-name.sql
when matched then
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^^^^^ keyword.control.conditional.sql
--           ^^^^ keyword.control.conditional.sql
    update set foo.b = bar.b
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^ keyword.other.dml.sql
--             ^^^ meta.column-name.sql
--                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                 ^ meta.column-name.sql
--                   ^ keyword.operator.assignment.sql
--                     ^^^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
when not matched then
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^^^ keyword.control.conditional.sql
    insert (a,b) values (bar.a, bar.b)
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^ punctuation.section.group.begin.sql
--          ^ meta.column-name.sql
--           ^ punctuation.separator.sequence.sql
--            ^ meta.column-name.sql
--             ^ punctuation.section.group.end.sql
--               ^^^^^^ keyword.other.dml.II.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^ meta.column-name.sql
--                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                           ^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^ meta.column-name.sql
--                                 ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                  ^ meta.column-name.sql
--                                   ^ punctuation.section.group.end.sql
output $action, inserted.*
-- <- meta.statement.merge.sql storage.modifier.output.tsql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^^ storage.modifier.output.tsql
--     ^^^^^^^ variable.language.tsql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^^^^ meta.column-name.sql constant.language.table.tsql
--                      ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--                       ^ keyword.operator.arithmetic.sql
into @inserted
-- <- meta.statement.merge.sql keyword.other.tsql
--^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.other.tsql
--   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^^^^^^^^ variable.other.readwrite.sql
;
-- <- punctuation.terminator.statement.sql

-- MERGE INTO <table variable> <table alias> USING ( VALUES ( ... ) ) AS <table alias> ( ... )
--   ON <merge search condition> WHEN MATCHED THEN UPDATE ... WHEN NOT MATCHED THEN INSERT ...
--   <output clause> ;
merge into @foo foo
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--          ^^^ meta.table-name.sql variable.other.readwrite.sql
--              ^^^ meta.alias.table.sql
using (values (
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^ keyword.other.dml.sql
--    ^ meta.group.sql punctuation.section.group.begin.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^ punctuation.section.group.begin.sql
        1,
-- <- meta.statement.merge.sql
--^^^^^^^^ meta.statement.merge.sql
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.separator.sequence.sql
        22
-- <- meta.statement.merge.sql
--^^^^^^^^ meta.statement.merge.sql
--      ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    )) AS
-- <- meta.statement.merge.sql
--^^^^^^^ meta.statement.merge.sql
--  ^ meta.group.sql meta.group.sql punctuation.section.group.end.sql
--   ^ meta.group.sql punctuation.section.group.end.sql - meta.group meta.group
--     ^^ keyword.operator.assignment.as.sql - meta.group
    bar (
-- <- meta.statement.merge.sql
--^^^^^^^ meta.statement.merge.sql
--  ^^^ meta.alias.table.sql
--      ^ meta.group.sql punctuation.section.group.begin.sql
        a,
-- <- meta.statement.merge.sql
--^^^^^^^^ meta.statement.merge.sql
--      ^ meta.group.sql meta.column-name.sql
--       ^ punctuation.separator.sequence.sql
        b
-- <- meta.statement.merge.sql
--^^^^^^^ meta.statement.merge.sql
--      ^ meta.column-name.sql
    )
-- <- meta.statement.merge.sql
--^^^ meta.statement.merge.sql
--  ^ punctuation.section.group.end.sql
    on foo.a = bar.a
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^ keyword.control.conditional.sql
--     ^^^ meta.column-name.sql
--        ^ meta.column-name.sql punctuation.accessor.dot.sql
--         ^ meta.column-name.sql
--           ^ keyword.operator.comparison.sql
--             ^^^ meta.column-name.sql
--                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                 ^ meta.column-name.sql
when matched then
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^^^^^ keyword.control.conditional.sql
--           ^^^^ keyword.control.conditional.sql
    update set foo.b = bar.b
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^ keyword.other.dml.sql
--             ^^^ meta.column-name.sql
--                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                 ^ meta.column-name.sql
--                   ^ keyword.operator.assignment.sql
--                     ^^^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
when not matched then
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^^^ keyword.control.conditional.sql
    insert (a,b) values (bar.a, bar.b)
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^ punctuation.section.group.begin.sql
--          ^ meta.column-name.sql
--           ^ punctuation.separator.sequence.sql
--            ^ meta.column-name.sql
--             ^ punctuation.section.group.end.sql
--               ^^^^^^ keyword.other.dml.II.sql
--                      ^ punctuation.section.group.begin.sql
--                       ^^^ meta.column-name.sql
--                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                           ^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^ meta.column-name.sql
--                                 ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                  ^ meta.column-name.sql
--                                   ^ punctuation.section.group.end.sql

output $action, inserted.*
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^^ storage.modifier.output.tsql
--     ^^^^^^^ variable.language.tsql
--            ^ punctuation.separator.sequence.sql
--              ^^^^^^^^ meta.column-name.sql constant.language.table.tsql
--                      ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--                       ^ keyword.operator.arithmetic.sql
into @inserted
-- <- meta.statement.merge.sql keyword.other.tsql
--^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.other.tsql
--   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^^^^^^^^ variable.other.readwrite.sql
;
-- <- punctuation.terminator.statement.sql

-- MERGE INTO <target table> WITH ( <merge hint> ) AS <table alias> USING <table source> AS
--   <table alias>
--   ON <merge search condition> WHEN MATCHED THEN UPDATE ... WHEN NOT MATCHED THEN INSERT ...
--   VALUES ( ... , DEFAULT ) ;
MERGE INTO some_schema.some_table WITH (holdlock) AS target
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.clause.with
--                                ^^^^^^^^^^^^^^^ meta.statement.merge.sql meta.clause.with.sql
--                                               ^^^^^^^^^^ meta.statement.merge.sql - meta.clause.with
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^^ meta.table-name.sql
--                    ^ meta.table-name.sql punctuation.accessor.dot.sql
--                     ^^^^^^^^^^ meta.table-name.sql
--                                ^^^^ keyword.other.dml.sql
--                                     ^ punctuation.section.group.begin.sql
--                                      ^^^^^^^^ constant.language.with.tsql
--                                              ^ punctuation.section.group.end.sql
--                                                ^^ keyword.operator.assignment.as.sql
--                                                   ^^^^^^ meta.alias.table.sql
USING some_schema.another_table AS source
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^ keyword.other.dml.sql
--    ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                              ^^ keyword.operator.assignment.as.sql
--                                 ^^^^^^ meta.alias.table.sql
ON source.some_id = target.some_id
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^^^^^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^^^^^^^ meta.column-name.sql
--                ^ keyword.operator.comparison.sql
--                  ^^^^^^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^^^^^^^ meta.column-name.sql
when matched then
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^^^^^ keyword.control.conditional.sql
--           ^^^^ keyword.control.conditional.sql
    update set target.b = source.b
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^ keyword.other.dml.sql
--             ^^^^^^ meta.column-name.sql
--                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.assignment.sql
--                        ^^^^^^ meta.column-name.sql
--                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                               ^ meta.column-name.sql
when not matched then
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^^^ keyword.control.conditional.sql
    insert (a,b,c) values (source.a, source.b, default);
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                     ^ - meta.statement
--  ^^^^^^ keyword.other.dml.sql
--         ^ punctuation.section.group.begin.sql
--          ^ meta.column-name.sql
--           ^ punctuation.separator.sequence.sql
--            ^ meta.column-name.sql
--             ^ punctuation.separator.sequence.sql
--              ^ meta.column-name.sql
--               ^ punctuation.section.group.end.sql
--                 ^^^^^^ keyword.other.dml.II.sql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^ meta.column-name.sql
--                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                ^ meta.column-name.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^ meta.column-name.sql
--                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                          ^ meta.column-name.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^^^^^^^ constant.language.default.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                     ^ punctuation.terminator.statement.sql

-- MERGE <target table> WITH ( <merge hint> , <merge hint> ) <table alias> USING ( <query> )
--   <table alias>
--   ON <merge search condition> WHEN MATCHED AND <clause search condition> THEN UPDATE SET ...
--   WHEN NOT MATCHED AND <clause search condition> THEN INSERT ( ... ) VALUES ( ... ) ;
MERGE a.b WITH (HOLDLOCK, UPDLOCK) lock
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^ meta.statement.merge.sql - meta.clause.with
--        ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql meta.clause.with.sql
--                                ^^^^^ meta.statement.merge.sql - meta.clause.with
--^^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--     ^ meta.table-name.sql punctuation.accessor.dot.sql
--      ^ meta.table-name.sql
--        ^^^^ keyword.other.dml.sql
--             ^ punctuation.section.group.begin.sql
--              ^^^^^^^^ constant.language.with.tsql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^^^^^ constant.language.with.tsql
--                               ^ punctuation.section.group.end.sql
--                                 ^^^^ meta.alias.table.sql
USING (SELECT @name AS name) job
-- <- meta.statement.merge.sql keyword.other.dml.sql
--^^^^^ meta.statement.merge.sql - meta.statement.select
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql meta.group.sql meta.statement.select.sql
--                         ^^^^^ meta.statement.merge.sql - meta.statement.select
--^^^ keyword.other.dml.sql
--    ^ punctuation.section.group.begin.sql
--     ^^^^^^ keyword.other.verb.dml.sql
--            ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--             ^^^^ variable.other.readwrite.sql
--                  ^^ keyword.operator.assignment.as.sql
--                     ^^^^ meta.alias.column.sql
--                         ^ punctuation.section.group.end.sql
--                           ^^^ meta.alias.table.sql
    ON lock.name = job.name
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^ keyword.control.conditional.sql
--     ^^^^ meta.column-name.sql
--         ^ meta.column-name.sql punctuation.accessor.dot.sql
--          ^^^^ meta.column-name.sql
--               ^ keyword.operator.comparison.sql
--                 ^^^ meta.column-name.sql
--                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                     ^^^^ meta.column-name.sql
WHEN MATCHED AND (acquired IS NULL OR @now > timeout) THEN
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^^^^^ keyword.control.conditional.sql
--           ^^^ keyword.operator.logical.sql
--               ^ punctuation.section.group.begin.sql
--                ^^^^^^^^ meta.column-name.sql
--                         ^^ keyword.operator.comparison.sql
--                            ^^^^ constant.language.null.sql
--                                 ^^ keyword.operator.logical.sql
--                                    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                     ^^^ variable.other.readwrite.sql
--                                         ^ keyword.operator.comparison.sql
--                                           ^^^^^^^ meta.column-name.sql
--                                                  ^ punctuation.section.group.end.sql
--                                                    ^^^^ keyword.control.conditional.sql
    UPDATE
-- <- meta.statement.merge.sql
--^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^ keyword.other.dml.sql
    SET acquired = @now, timeout = @timeout
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^ keyword.other.dml.sql
--      ^^^^^^^^ meta.column-name.sql
--               ^ keyword.operator.assignment.sql
--                 ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                  ^^^ variable.other.readwrite.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^^^^ meta.column-name.sql
--                               ^ keyword.operator.assignment.sql
--                                 ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                  ^^^^^^^ variable.other.readwrite.sql
WHEN NOT MATCHED AND @insert_if_missing = 1 THEN
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^^ keyword.operator.logical.sql
--                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                    ^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                                      ^ keyword.operator.comparison.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^^ keyword.control.conditional.sql
    INSERT (name, acquired, timeout)
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--         ^ punctuation.section.group.begin.sql
--          ^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^^^^ meta.column-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^^^^^^ meta.column-name.sql
--                                 ^ punctuation.section.group.end.sql
    VALUES (@name, @now, @timeout);
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                ^ - meta.statement
--  ^^^^^^ keyword.other.dml
--         ^ meta.group.sql punctuation.section.group.begin.sql
--          ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--           ^^^^ variable.other.readwrite.sql
--               ^ punctuation.separator.sequence.sql
--                 ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                  ^^^ variable.other.readwrite.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                        ^^^^^^^ variable.other.readwrite.sql
--                               ^ punctuation.section.group.end.sql
--                                ^ punctuation.terminator.statement.sql

-- MERGE INTO <target table> AS <table alias> USING <table source> AS <table alias>
--   ON <merge search condition> WHEN MATCHED THEN DELETE OPTION ( <query hint> ) ;
MERGE INTO t AS tgt USING u AS src ON tgt.a = src.a WHEN MATCHED THEN DELETE OPTION (MAXDOP 1);
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                                                            ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--           ^^ keyword.operator.assignment.as.sql
--              ^^^ meta.alias.table.sql
--                  ^^^^^ keyword.other.dml.sql
--                        ^ meta.table-name.sql
--                          ^^ keyword.operator.assignment.as.sql
--                             ^^^ meta.alias.table.sql
--                                 ^^ keyword.control.conditional.sql
--                                    ^^^ meta.column-name.sql
--                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                        ^ meta.column-name.sql
--                                          ^ keyword.operator.comparison.sql
--                                            ^^^ meta.column-name.sql
--                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                ^ meta.column-name.sql
--                                                  ^^^^ keyword.control.conditional.sql
--                                                       ^^^^^^^ keyword.control.conditional.sql
--                                                               ^^^^ keyword.control.conditional.sql
--                                                                    ^^^^^^ keyword.other.dml.sql
--                                                                           ^^^^^^ keyword.other.dml.tsql
--                                                                                  ^ punctuation.section.group.begin.sql
--                                                                                   ^^^^^^ constant.language.with.tsql
--                                                                                          ^ constant.language.with.tsql
--                                                                                           ^ punctuation.section.group.end.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- MERGE <target table> USING <table source> ON <merge search condition>
--   WHEN NOT MATCHED BY TARGET AND <clause search condition> THEN INSERT DEFAULT VALUES
--   WHEN NOT MATCHED BY SOURCE AND <clause search condition> THEN UPDATE SET <set clause> ;
MERGE t USING u ON t.a = u.a
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--      ^^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^ keyword.control.conditional.sql
--                 ^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                   ^ meta.column-name.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
WHEN NOT MATCHED BY TARGET AND (u.b > 0) THEN INSERT DEFAULT VALUES
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^ keyword.control.conditional.sql
--                  ^^^^^^ keyword.control.conditional.sql
--                         ^^^ keyword.operator.logical.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^ meta.column-name.sql
--                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                ^ meta.column-name.sql
--                                  ^ keyword.operator.comparison.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.section.group.end.sql
--                                       ^^^^ keyword.control.conditional.sql
--                                            ^^^^^^ keyword.other.dml.sql
--                                                   ^^^^^^^ keyword.other.dml.II.sql
--                                                           ^^^^^^ keyword.other.dml.II.sql
WHEN NOT MATCHED BY SOURCE AND (t.b > 0) THEN UPDATE SET t.b = 0;
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                              ^ - meta.statement
--^^ keyword.control.conditional.sql
--   ^^^ keyword.control.conditional.sql
--       ^^^^^^^ keyword.control.conditional.sql
--               ^^ keyword.control.conditional.sql
--                  ^^^^^^ keyword.control.conditional.sql
--                         ^^^ keyword.operator.logical.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^ meta.column-name.sql
--                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                ^ meta.column-name.sql
--                                  ^ keyword.operator.comparison.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.section.group.end.sql
--                                       ^^^^ keyword.control.conditional.sql
--                                            ^^^^^^ keyword.other.dml.sql
--                                                   ^^^ keyword.other.dml.sql
--                                                       ^ meta.column-name.sql
--                                                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                         ^ meta.column-name.sql
--                                                           ^ keyword.operator.assignment.sql
--                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                              ^ punctuation.terminator.statement.sql

-- MERGE TOP ( <expression> ) PERCENT INTO <target table> USING <table source>
--   ON <merge search condition> WHEN MATCHED THEN DELETE ;
MERGE TOP (10) PERCENT INTO t USING u ON t.a = u.a WHEN MATCHED THEN DELETE;
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                                         ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^^^ keyword.other.dml.tsql
--        ^ punctuation.section.group.begin.sql
--         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--           ^ punctuation.section.group.end.sql
--             ^^^^^^^ keyword.other.dml.tsql
--                     ^^^^ keyword.other.dml.sql
--                          ^ meta.table-name.sql
--                            ^^^^^ keyword.other.dml.sql
--                                  ^ meta.table-name.sql
--                                    ^^ keyword.control.conditional.sql
--                                       ^ meta.column-name.sql
--                                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                         ^ meta.column-name.sql
--                                           ^ keyword.operator.comparison.sql
--                                             ^ meta.column-name.sql
--                                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                               ^ meta.column-name.sql
--                                                 ^^^^ keyword.control.conditional.sql
--                                                      ^^^^^^^ keyword.control.conditional.sql
--                                                              ^^^^ keyword.control.conditional.sql
--                                                                   ^^^^^^ keyword.other.dml.sql
--                                                                         ^ punctuation.terminator.statement.sql
-- MERGE <target table> USING <table source> ON <merge search condition>
--   WHEN MATCHED THEN DELETE ;
MERGE t USING u ON t.a = u.a WHEN MATCHED THEN DELETE;
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                   ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--      ^^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^ keyword.control.conditional.sql
--                 ^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                   ^ meta.column-name.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.control.conditional.sql
--                                ^^^^^^^ keyword.control.conditional.sql
--                                        ^^^^ keyword.control.conditional.sql
--                                             ^^^^^^ keyword.other.dml.sql
--                                                   ^ punctuation.terminator.statement.sql

-- MERGE <target table> USING <table source> ON <merge search condition>
--   WHEN MATCHED AND <clause search condition> THEN DELETE
--   WHEN NOT MATCHED BY TARGET AND <clause search condition> THEN
--   INSERT ( <column list> ) VALUES ( <values list> ) ;
MERGE t USING u ON t.a = u.a WHEN MATCHED AND u.b > 0 THEN DELETE WHEN NOT MATCHED BY TARGET AND u.c = 1 THEN INSERT (a) VALUES (u.a);
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--                                                                                                                                   ^ - meta.statement
--^^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--      ^^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^ keyword.control.conditional.sql
--                 ^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                   ^ meta.column-name.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.control.conditional.sql
--                                ^^^^^^^ keyword.control.conditional.sql
--                                        ^^^ keyword.operator.logical.sql
--                                            ^ meta.column-name.sql
--                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                              ^ meta.column-name.sql
--                                                ^ keyword.operator.comparison.sql
--                                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^^^^ keyword.control.conditional.sql
--                                                         ^^^^^^ keyword.other.dml.sql
--                                                                ^^^^ keyword.control.conditional.sql
--                                                                     ^^^ keyword.control.conditional.sql
--                                                                         ^^^^^^^ keyword.control.conditional.sql
--                                                                                 ^^ keyword.control.conditional.sql
--                                                                                    ^^^^^^ keyword.control.conditional.sql
--                                                                                           ^^^ keyword.operator.logical.sql
--                                                                                               ^ meta.column-name.sql
--                                                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                 ^ meta.column-name.sql
--                                                                                                   ^ keyword.operator.comparison.sql
--                                                                                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                       ^^^^ keyword.control.conditional.sql
--                                                                                                            ^^^^^^ keyword.other.dml.sql
--                                                                                                                   ^ punctuation.section.group.begin.sql
--                                                                                                                    ^ meta.column-name.sql
--                                                                                                                     ^ punctuation.section.group.end.sql
--                                                                                                                       ^^^^^^ keyword.other.dml.II.sql
--                                                                                                                              ^ punctuation.section.group.begin.sql
--                                                                                                                               ^ meta.column-name.sql
--                                                                                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                 ^ meta.column-name.sql
--                                                                                                                                  ^ punctuation.section.group.end.sql
--                                                                                                                                   ^ punctuation.terminator.statement.sql
-- MERGE <target table> USING <table source> ON <merge search condition>
--   WHEN NOT MATCHED BY SOURCE THEN DELETE ;
MERGE t USING u ON t.a = u.a
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--      ^^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^ keyword.control.conditional.sql
--                 ^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                   ^ meta.column-name.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
WHEN
-- <- meta.statement.merge.sql keyword.control.conditional.sql
--^^ meta.statement.merge.sql
--^^ keyword.control.conditional.sql
    NOT
-- <- meta.statement.merge.sql
--^^^^^ meta.statement.merge.sql
--  ^^^ keyword.control.conditional.sql
    MATCHED
-- <- meta.statement.merge.sql
--^^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^^ keyword.control.conditional.sql
    BY
-- <- meta.statement.merge.sql
--^^^^ meta.statement.merge.sql
--  ^^ keyword.control.conditional.sql
    SOURCE
-- <- meta.statement.merge.sql
--^^^^^^^^ meta.statement.merge.sql
--  ^^^^^^ keyword.control.conditional.sql
    THEN DELETE;
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^ meta.statement.merge.sql
--             ^ - meta.statement
--  ^^^^ keyword.control.conditional.sql
--       ^^^^^^ keyword.other.dml.sql
--             ^ punctuation.terminator.statement.sql

-- MERGE <target table> USING <table source> ON <merge search condition>
--   WHEN MATCHED THEN DELETE (without terminator, ends before the next statement)
MERGE t USING u ON t.a = u.a WHEN MATCHED THEN DELETE
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--      ^^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^ keyword.control.conditional.sql
--                 ^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                   ^ meta.column-name.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.control.conditional.sql
--                                ^^^^^^^ keyword.control.conditional.sql
--                                        ^^^^ keyword.control.conditional.sql
--                                             ^^^^^^ keyword.other.dml.sql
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

-- MERGE <target table> USING <table source> ON <merge search condition>
--   WHEN MATCHED THEN DELETE (without terminator, ends before GO)
MERGE t USING u ON t.a = u.a WHEN MATCHED THEN DELETE
-- <- meta.statement.merge.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.verb.dml.sql
--    ^ meta.table-name.sql
--      ^^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^ keyword.control.conditional.sql
--                 ^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                   ^ meta.column-name.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.control.conditional.sql
--                                ^^^^^^^ keyword.control.conditional.sql
--                                        ^^^^ keyword.control.conditional.sql
--                                             ^^^^^^ keyword.other.dml.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ----------------------------------------------------------------------------
-- OPEN statements
-- ----------------------------------------------------------------------------

-- OPEN <cursor variable name> ;
OPEN @c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^ meta.statement.cursor.sql
--     ^ - meta.statement
--^^ keyword.other.verb.dml.sql
--   ^ meta.cursor-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^ meta.cursor-name.sql variable.other.readwrite.sql
--     ^ punctuation.terminator.statement.sql

-- OPEN <cursor name>
OPEN db_cursor
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^ keyword.other
--   ^^^^^^^^^ meta.cursor-name
-- FETCH NEXT FROM <cursor name> INTO <variable name>
FETCH NEXT FROM db_cursor INTO @name
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--^^^ keyword.other.verb.dml.sql
--    ^^^^ keyword.other.sql
--         ^^^^ keyword.other.sql
--              ^^^^^^^^^ meta.cursor-name.sql
--                        ^^^^ keyword.other.sql
--                             ^ variable.other.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                              ^^^^ variable.other.sql variable.other.readwrite.sql

-- OPEN GLOBAL <cursor name>
OPEN GLOBAL c;
-- <- meta.statement.cursor.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^ meta.statement.cursor.sql
--           ^ - meta.statement
--^^ keyword.other.verb.dml.sql
--   ^^^^^^ storage.modifier.tsql
--          ^ meta.cursor-name.sql
--           ^ punctuation.terminator.statement.sql

-- OPEN SYMMETRIC KEY <key name> DECRYPTION BY CERTIFICATE <certificate name> ;
OPEN SYMMETRIC KEY k DECRYPTION BY CERTIFICATE c;
-- <- meta.statement.open.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.open.sql
--                                              ^ - meta.statement
--^^ keyword.other.verb.session.sql
--   ^^^^^^^^^ storage.modifier.tsql
--             ^^^ storage.type.tsql
--                 ^ meta.other-name.sql
--                   ^^^^^^^^^^ keyword.other.tsql
--                              ^^ keyword.other.tsql
--                                 ^^^^^^^^^^^ storage.type.tsql
--                                             ^ meta.other-name.sql
--                                              ^ punctuation.terminator.statement.sql

-- OPEN MASTER KEY DECRYPTION BY PASSWORD = '<password>' ;
OPEN MASTER KEY DECRYPTION BY PASSWORD = 'p';
-- <- meta.statement.open.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.open.sql
--                                          ^ - meta.statement
--^^ keyword.other.verb.session.sql
--   ^^^^^^ storage.modifier.tsql
--          ^^^ storage.type.tsql
--              ^^^^^^^^^^ keyword.other.tsql
--                         ^^ keyword.other.tsql
--                            ^^^^^^^^ storage.type.tsql
--                                     ^ keyword.operator.assignment.tsql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- PRINT statements
-- ----------------------------------------------------------------------------

-- PRINT <local variable> ;
PRINT @msg;
-- <- meta.statement.print.sql support.function.tsql
--^^^^^^^^ meta.statement.print.sql
--        ^ - meta.statement
--^^^ support.function.tsql
--    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^^^ variable.other.readwrite.sql
--        ^ punctuation.terminator.statement.sql

-- PRINT N'<msg str>' ;
PRINT N'x';
-- <- meta.statement.print.sql support.function.tsql
--^^^^^^^^ meta.statement.print.sql
--        ^ - meta.statement
--^^^ support.function.tsql
--    ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--      ^ meta.string.sql string.quoted.single.sql
--       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--        ^ punctuation.terminator.statement.sql

-- PRINT <string expr>
PRINT 'Record with ID ' + CAST(@RecordID AS VARCHAR(10)) + ' has been updated.'
-- <- meta.statement.print.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.print.sql
-- ^^ support.function.tsql
--    ^^^^^^^^^^^^^^^^^ string.quoted.single
--                      ^ keyword.operator.arithmetic
--                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call
--                        ^^^^ support.function
--                            ^ punctuation.section.arguments.begin
--                             ^^^^^^^^^ variable.other.readwrite
--                                       ^^ keyword.operator.assignment
--                                          ^^^^^^^^^^^ storage.type
--                                                     ^ punctuation.section.arguments.end
--                                                       ^ keyword.operator.arithmetic.sql
--                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                           ^^^ meta.string.sql string.quoted.single.sql
--                                                               ^^^^ meta.string.sql string.quoted.single.sql
--                                                                    ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql

-- ----------------------------------------------------------------------------
-- RAISERROR statements
-- ----------------------------------------------------------------------------

-- RAISERROR ( <msg str> , <severity> , <state> ) WITH LOG , NOWAIT ;
RAISERROR ('x', 16, 1) WITH LOG, NOWAIT;
-- <- meta.statement.raiserror.sql support.function.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql - meta.clause.with
--                     ^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql meta.clause.with.sql
--                                     ^ - meta.statement - meta.clause.with
--^^^^^^^ support.function.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--          ^ meta.string.sql string.quoted.single.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--            ^ punctuation.separator.arguments.sql
--              ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.separator.arguments.sql
--                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^ punctuation.section.arguments.end.sql
--                     ^^^^ keyword.other.tsql
--                          ^^^ constant.language.with.tsql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^^^ constant.language.with.tsql
--                                     ^ punctuation.terminator.statement.sql

-- RAISERROR ( <local variable> , <severity> , <state> ) ;
RAISERROR (@msg, 16, 1);
-- <- meta.statement.raiserror.sql support.function.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql
--                     ^ - meta.statement
--^^^^^^^ support.function.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--          ^^^ variable.other.readwrite.sql
--             ^ punctuation.separator.arguments.sql
--               ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^ punctuation.separator.arguments.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.section.arguments.end.sql
--                     ^ punctuation.terminator.statement.sql

-- RAISERROR ( <msg id> , <severity> , <state> , <argument> , <argument> ) WITH SETERROR ;
RAISERROR (50001, 10, 1, 'abc', 5) WITH SETERROR;
-- <- meta.statement.raiserror.sql support.function.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql
--                                 ^^^^^^^^^^^^^ meta.statement.raiserror.sql meta.clause.with.sql
--                                              ^ - meta.statement
--^^^^^^^ support.function.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.separator.arguments.sql
--                ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.separator.arguments.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.arguments.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                        ^^^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.separator.arguments.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^^^^ keyword.other.tsql
--                                      ^^^^^^^^ constant.language.with.tsql
--                                              ^ punctuation.terminator.statement.sql

-- RAISERROR ( <msg id> , <severity> , <state> , <argument> ) ;
RAISERROR (50001, 16, 1, N'abc');
-- <- meta.statement.raiserror.sql support.function.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql
--                              ^ - meta.statement
--^^^^^^^ support.function.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--              ^ punctuation.separator.arguments.sql
--                ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.separator.arguments.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.arguments.sql
--                       ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                         ^^^ meta.string.sql string.quoted.single.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                             ^ punctuation.section.arguments.end.sql
--                              ^ punctuation.terminator.statement.sql

-- RAISERROR ( <msg str> , <severity> , <state> ) (arguments on the next line; assertion
-- lines in between would end the function call)
RAISERROR
    ('x', 16, 1);
-- <- meta.statement.raiserror.sql meta.function-call.sql - meta.statement meta.statement
--^^^^^^^^^^^^^^ meta.statement.raiserror.sql meta.function-call.sql - meta.statement meta.statement
--              ^ - meta.statement - meta.function-call
--  ^ meta.group.sql punctuation.section.arguments.begin.sql
--   ^^^ meta.group.sql meta.string.sql string.quoted.single.sql
--      ^ meta.group.sql punctuation.separator.arguments.sql
--        ^^ meta.group.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ meta.group.sql punctuation.separator.arguments.sql
--            ^ meta.group.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^ meta.group.sql punctuation.section.arguments.end.sql
--              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- RECONFIGURE statements
-- ----------------------------------------------------------------------------

-- RECONFIGURE WITH OVERRIDE ;
RECONFIGURE WITH OVERRIDE;
-- <- meta.statement.reconfigure.sql keyword.other.verb.admin.sql - meta.clause.with
--^^^^^^^^^^ meta.statement.reconfigure.sql - meta.clause.with
--          ^^^^^^^^^^^^^ meta.statement.reconfigure.sql meta.clause.with.sql
--                       ^ - meta.statement - meta.clause.with
--^^^^^^^^^ keyword.other.verb.admin.sql
--          ^^^^ keyword.other.tsql
--               ^^^^^^^^ constant.language.with.tsql
--                       ^ punctuation.terminator.statement.sql

-- RECONFIGURE (unterminated)
-- DBCC <dbcc command> (unterminated)
-- SELECT <value>
RECONFIGURE
-- <- meta.statement.reconfigure.sql keyword.other.verb.admin.sql
--^^^^^^^^^ meta.statement.reconfigure.sql
--^^^^^^^^^ keyword.other.verb.admin.sql
DBCC FREEPROCCACHE
-- <- meta.statement.dbcc.sql keyword.other.verb.admin.sql - meta.statement.reconfigure
--^^^^^^^^^^^^^^^^ meta.statement.dbcc.sql - meta.statement.reconfigure
--^^ keyword.other.verb.admin.sql
--   ^^^^^^^^^^^^^ support.function.dbcc.tsql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.dbcc
--^^^^^^ meta.statement.select.sql - meta.statement.dbcc
--      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- RESTORE statements
-- ----------------------------------------------------------------------------

-- RESTORE DATABASE <database name> FROM DISK = '<physical device name>'
--   WITH NORECOVERY , MOVE '<logical file name>' TO '<operating system file name>' ;
RESTORE DATABASE db FROM DISK = 'x.bak' WITH NORECOVERY, MOVE 'a' TO 'b';
-- <- meta.statement.restore.sql keyword.other.verb.admin.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.restore.sql - meta.clause.with
--                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.restore.sql meta.clause.with.sql
--                                                                      ^ - meta.statement - meta.clause.with
--^^^^^ keyword.other.verb.admin.sql
--      ^^^^^^^^ keyword.other.tsql
--               ^^ meta.database-name.sql
--                  ^^^^ keyword.other.tsql
--                       ^^^^ keyword.other.tsql
--                            ^ keyword.operator.assignment.tsql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^^^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                      ^^^^ keyword.other.tsql
--                                           ^^^^^^^^^^ constant.language.with.tsql
--                                                     ^ punctuation.separator.sequence.sql
--                                                       ^^^^ constant.language.with.tsql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                             ^ meta.string.sql string.quoted.single.sql
--                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                ^^ keyword.other.tsql
--                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                    ^ meta.string.sql string.quoted.single.sql
--                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                      ^ punctuation.terminator.statement.sql

-- RESTORE HEADERONLY FROM DISK = '<physical device name>' ;
RESTORE HEADERONLY FROM DISK = 'x.bak';
-- <- meta.statement.restore.sql keyword.other.verb.admin.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.restore.sql
--                                    ^ - meta.statement
--^^^^^ keyword.other.verb.admin.sql
--      ^^^^^^^^^^ keyword.other.tsql
--                 ^^^^ keyword.other.tsql
--                      ^^^^ keyword.other.tsql
--                           ^ keyword.operator.assignment.tsql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- RETURN statements
-- ----------------------------------------------------------------------------

-- RETURN ;
RETURN;
-- <-  keyword.control.flow.return.sql - meta.statement
--^^^^^ - meta.statement
--^^^^ keyword.control.flow.return.sql
--    ^ punctuation.terminator.statement.sql

-- RETURN <integer expression> ;
RETURN 1;
-- <-  keyword.control.flow.return.sql - meta.statement
--^^^^^^^ - meta.statement
--^^^^ keyword.control.flow.return.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- REVERT statements
-- ----------------------------------------------------------------------------

-- REVERT ;
REVERT;
-- <- meta.statement.revert.sql keyword.other.verb.session.sql
--^^^^ meta.statement.revert.sql
--    ^ - meta.statement
--^^^^ keyword.other.verb.session.sql
--    ^ punctuation.terminator.statement.sql

-- REVERT WITH COOKIE = @<varbinary variable> ;
REVERT WITH COOKIE = @c;
-- <- meta.statement.revert.sql keyword.other.verb.session.sql - meta.clause.with
--^^^^^ meta.statement.revert.sql - meta.clause.with
--     ^^^^^^^^^^^^^^^^ meta.statement.revert.sql meta.clause.with.sql
--                     ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.session.sql
--     ^^^^ keyword.other.tsql
--          ^^^^^^ constant.language.with.tsql
--                 ^ keyword.operator.assignment.tsql
--                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                    ^ variable.other.readwrite.sql
--                     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ROLLBACK statements
-- ----------------------------------------------------------------------------

-- ROLLBACK ;
ROLLBACK;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^ meta.statement.transaction.sql
--      ^ - meta.statement
--^^^^^^ keyword.other.verb.tcl.sql
--      ^ punctuation.terminator.statement.sql

-- ROLLBACK TRAN ;
ROLLBACK TRAN;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^ meta.statement.transaction.sql
--           ^ - meta.statement
--^^^^^^ keyword.other.verb.tcl.sql
--       ^^^^ keyword.other.luw.sql
--           ^ punctuation.terminator.statement.sql

-- ROLLBACK TRANSACTION <tran name variable> ;
ROLLBACK TRANSACTION @t;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                     ^ - meta.statement
--^^^^^^ keyword.other.verb.tcl.sql
--       ^^^^^^^^^^^ keyword.other.luw.sql
--                   ^ meta.transaction-name.tsql variable.other.readwrite.sql punctuation.definition.variable.sql
--                    ^ meta.transaction-name.tsql variable.other.readwrite.sql
--                     ^ punctuation.terminator.statement.sql

-- ROLLBACK TRANSACTION <savepoint name>
ROLLBACK
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^ meta.statement.transaction.sql
--^^^^^^ keyword.other.verb.tcl.sql
    TRANSACTION
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^ meta.statement.transaction.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
    sp;
-- <- meta.statement.transaction.sql
--^^^^ meta.statement.transaction.sql
--    ^ - meta.statement
--  ^^ meta.transaction-name.tsql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SAVE statements
-- ----------------------------------------------------------------------------

-- SAVE TRANSACTION <savepoint variable> ;
SAVE TRANSACTION @sp;
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--                  ^ - meta.statement
--^^ keyword.other.verb.tcl.sql
--   ^^^^^^^^^^^ keyword.other.luw.sql
--               ^ meta.savepoint-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                ^^ meta.savepoint-name.sql variable.other.readwrite.sql
--                  ^ punctuation.terminator.statement.sql

-- SAVE TRANSACTION <savepoint name>
SAVE
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^ meta.statement.transaction.sql
--^^ keyword.other.verb.tcl.sql
    TRANSACTION
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^ meta.statement.transaction.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
    sp;
-- <- meta.statement.transaction.sql
--^^^^ meta.statement.transaction.sql
--    ^ - meta.statement
--  ^^ meta.savepoint-name.sql
--    ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

-- SELECT <select list> FROM <table name> WHERE <column name> LIKE '<like wildcard> ...'
SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
    column LIKE '%[[]SQL Server Driver]%'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ meta.column-name.sql
--         ^^^^ keyword.operator.comparison
--              ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.like string.quoted.single
--              ^ punctuation.definition.string.begin
--               ^ constant.other.wildcard.percent
--                ^^^ meta.set.like
--                ^ keyword.control.set.begin
--                  ^ keyword.control.set.end
--                   ^^^^^^^^^^^^^^^^^^ - constant - keyword
--                                     ^ constant.other.wildcard.percent
--                                      ^ punctuation.definition.string.end
--                                       ^^ - meta.string - string

-- SELECT <select list> FROM <table name> WHERE <column name> LIKE '<like wildcard> ...'
SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
    column LIKE '%[SQL Server Driver]%'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ meta.column-name.sql
--         ^^^^ keyword.operator.comparison
--              ^^^^^^^^^^^^^^^^^^^^^^^ meta.string.like string.quoted.single
--              ^ punctuation.definition.string.begin
--               ^ constant.other.wildcard.percent
--                ^^^^^^^^^^^^^^^^^^^ meta.set.like
--                ^ keyword.control.set.begin
--                   ^^^^^^^^^^^^^^^ - constant - keyword
--                                  ^ keyword.control.set.end
--                                   ^ constant.other.wildcard.percent
--                                    ^ punctuation.definition.string.end
--                                     ^^ - meta.string - string

-- SELECT <select list> FROM <table name> WHERE <column name> LIKE '<like wildcard> ...'
SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
    column LIKE '%[^a-f]%'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ meta.column-name.sql
--         ^^^^ keyword.operator.comparison
--              ^^^^^^^^^^ meta.string.like string.quoted.single
--              ^ punctuation.definition.string.begin
--               ^ constant.other.wildcard.percent
--                ^^^^^^ meta.set.like
--                ^ keyword.control.set.begin
--                 ^ keyword.control.set.negation
--                   ^ constant.other.range
--                     ^ keyword.control.set.end
--                      ^ constant.other.wildcard.percent
--                       ^ punctuation.definition.string.end
--                        ^^ - meta.string - string

-- SELECT <select list> FROM <table name> WHERE <column name> LIKE '<like wildcard> ...'
SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
    column LIKE 'hello_world'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ meta.column-name.sql
--         ^^^^ keyword.operator.comparison
--              ^^^^^^^^^^^^ meta.string.like string.quoted.single
--              ^ punctuation.definition.string.begin
--                    ^ constant.other.wildcard.underscore
--                          ^ punctuation.definition.string.end
--                           ^^ - meta.string - string

-- SELECT <select list> FROM <table name> WHERE <column name> LIKE '<pattern>' ESCAPE
--   '<escape character>'
SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
    column LIKE '%\[SQL Server Driver]^%\__' ESCAPE '\'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ meta.column-name.sql
--         ^^^^ keyword.operator.comparison
--              ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--               ^ constant.other.wildcard.percent
--                ^^ constant.character.escape
--                  ^^^ meta.string.like.sql string.quoted.single.sql
--                      ^^^^^^ meta.string.like.sql string.quoted.single.sql
--                             ^^^^^^^^ meta.string.like.sql string.quoted.single.sql
--                                    ^ - constant
--                                     ^ constant.other.wildcard.percent
--                                      ^^ constant.character.escape
--                                        ^ constant.other.wildcard.underscore
--                                         ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                           ^^^^^^ keyword.operator.word
--                                                  ^^^ string.quoted.single
--                                                  ^ punctuation.definition.string.begin
--                                                   ^ constant.character.escape
--                                                    ^ punctuation.definition.string.end

-- SELECT <select list> FROM <table name> WHERE <column name> LIKE '<pattern>' ESCAPE
--   '<escape character>'
SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
    column LIKE '%\[SQL Server Driver]^%\__'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ meta.column-name.sql
--         ^^^^ keyword.operator.comparison
--              ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--               ^ constant.other.wildcard.percent
--                ^^ constant.character.escape
--                  ^^^ meta.string.like.sql string.quoted.single.sql
--                      ^^^^^^ meta.string.like.sql string.quoted.single.sql
--                             ^^^^^^^^ meta.string.like.sql string.quoted.single.sql
--                                    ^ - constant
--                                     ^ constant.other.wildcard.percent
--                                      ^^ constant.character.escape
--                                        ^ constant.other.wildcard.underscore
--                                         ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
    ESCAPE '\'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ keyword.operator.word
--         ^^^ string.quoted.single
--         ^ punctuation.definition.string.begin
--          ^ constant.character.escape
--           ^ punctuation.definition.string.end

-- SELECT <select list> FROM <table name> WHERE <column name> LIKE '<pattern>' ESCAPE
--   '<escape character>'
SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
    column LIKE '%\^[SQL Server Driver]^%_^_' ESCAPE '^'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ meta.column-name.sql
--         ^^^^ keyword.operator.comparison
--              ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--               ^ constant.other.wildcard.percent
--                ^ meta.string.like.sql string.quoted.single.sql - constant
--                 ^^ constant.character.escape
--                   ^^^ meta.string.like.sql string.quoted.single.sql
--                       ^^^^^^ meta.string.like.sql string.quoted.single.sql
--                              ^^^^^^^ meta.string.like.sql string.quoted.single.sql
--                                     ^^ constant.character.escape
--                                       ^ constant.other.wildcard.underscore
--                                        ^^ constant.character.escape
--                                          ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^^^^^^ keyword.operator.word
--                                                   ^^^ string.quoted.single
--                                                   ^ punctuation.definition.string.begin
--                                                    ^ constant.character.escape
--                                                     ^ punctuation.definition.string.end

-- SELECT <select list> FROM <table name> WHERE <column name> LIKE '<pattern>' ESCAPE
--   '<escape character>'
SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^ meta.table-name.sql
--                        ^^^^^ keyword.other.dml.sql
    column LIKE '%\^[SQL Server Driver]^%_^_\_{{--' ESCAPE '{' -- uncatered for escape char, scope operators as though unescaped
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ meta.column-name.sql
--         ^^^^ keyword.operator.comparison
--              ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ - constant.character.escape
--               ^ constant.other.wildcard.percent
--                ^^ meta.string.like.sql string.quoted.single.sql
--                  ^^^^^^^^^^^^^^^^^^^ meta.set.like
--                  ^ meta.string.like.sql string.quoted.single.sql keyword.control.set.begin.sql
--                   ^^^ meta.string.like.sql string.quoted.single.sql
--                       ^^^^^^ meta.string.like.sql string.quoted.single.sql
--                              ^^^^^^ meta.string.like.sql string.quoted.single.sql
--                                    ^ meta.string.like.sql string.quoted.single.sql keyword.control.set.end.sql
--                                     ^^^^^^^^^^^ - meta.set
--                                     ^ meta.string.like.sql string.quoted.single.sql
--                                      ^^ constant.other.wildcard
--                                        ^ meta.string.like.sql string.quoted.single.sql
--                                         ^ constant.other.wildcard.underscore
--                                          ^ meta.string.like.sql string.quoted.single.sql
--                                           ^ constant.other.wildcard.underscore
--                                            ^^^^ meta.string.like.sql string.quoted.single.sql
--                                              ^^^^^^^^^^^^^^^ - comment
--                                                ^ meta.string.like.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                  ^^^^^^ keyword.operator.word
--                                                         ^^^ string.quoted.single
--                                                         ^ punctuation.definition.string.begin
--                                                          ^ constant.character.escape
--                                                           ^ punctuation.definition.string.end
--                                                             ^^ comment.line.double-dash punctuation.definition.comment

-- SELECT TOP <expression> <local variable> = <expression> FROM <table name>
SELECT TOP 1 @Example = 4 FROM [dbo].[TableName]
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--           ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--            ^^^^^^^ variable.other.readwrite.sql
--                    ^ keyword.operator.comparison.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                              ^^^ meta.table-name.sql
--                                 ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                  ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                   ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                                    ^^^^^^^^^ meta.table-name.sql
--                                             ^ meta.table-name.sql punctuation.definition.identifier.end.sql

-- SELECT TOP ( <expression> ) <local variable> = <column name> FROM <table name>
SELECT TOP(1) @Example = y FROM [dbo].[TableName]
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--        ^ punctuation.section.group.begin.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.section.group.end.sql
--            ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--             ^^^^^^^ variable.other.readwrite.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                         ^^^^ keyword.other.dml.sql
--                              ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                               ^^^ meta.table-name.sql
--                                  ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                   ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                    ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                                     ^^^^^^^^^ meta.table-name.sql
--                                              ^ meta.table-name.sql punctuation.definition.identifier.end.sql

-- SELECT <local variable> = CONVERT ( <data type> ( <length> ) , <expression> , <style> )
SELECT @fileDate = CONVERT(VARCHAR(20),GETDATE(),112)
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^^^^^^^^ variable.other.readwrite.sql
--               ^ keyword.operator
--                 ^^^^^^^ meta.function-call support.function.scalar
--                        ^ meta.function-call meta.group punctuation.section.arguments.begin
--                         ^^^^^^^^^^^ storage.type
--                                    ^ punctuation.separator
--                                     ^^^^^^^ support.function.scalar
--                                            ^ punctuation.section.arguments.begin
--                                             ^ punctuation.section.arguments.end
--                                              ^ punctuation.separator.arguments
--                                               ^^^ meta.number.integer.decimal constant.numeric.value
--                                                  ^ punctuation.section.arguments.end
--                                                   ^ - meta.function-call - meta.group

-- SELECT COALESCE ( <expression> , ... ) AS <column alias> , ISNULL ( <expression> , <expression>
--   ) AS ...
SELECT COALESCE(a.field1, b.field2, c.field1) AS Blah, ISNULL(d.field1, 'default') as field1
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ meta.function-call support.function
--             ^ punctuation.section.arguments.begin.sql
--              ^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                ^^^^^^ meta.column-name.sql
--                      ^ punctuation.separator.arguments.sql
--                        ^ meta.column-name.sql
--                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                          ^^^^^^ meta.column-name.sql
--                                ^ punctuation.separator.arguments.sql
--                                  ^ meta.column-name.sql
--                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                    ^^^^^^ meta.column-name.sql
--                                          ^ punctuation.section.arguments.end.sql
--                                            ^^ keyword.operator.assignment.as
--                                               ^^^^ meta.alias.column.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^^^^^^ meta.function-call support.function
--                                                           ^ punctuation.section.arguments.begin.sql
--                                                            ^ meta.column-name.sql
--                                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                              ^^^^^^ meta.column-name.sql
--                                                                    ^ punctuation.separator.arguments.sql
--                                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                       ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                               ^ punctuation.section.arguments.end.sql
--                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                    ^^^^^^ meta.alias.column.sql
-------------------------------
-- EXEC <return status> = <module name> <parameter> = <value> , ...
EXEC @ReturnCode = msdb.dbo.sp_add_jobschedule @job_id=@jobId, @name=N'every 10 seconds',
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^ keyword.other.verb.dynamic.sql
--   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^^^^^^^^^^ variable.other.readwrite.sql
--               ^ keyword.operator.assignment.sql
--                 ^^^^ meta.procedure-name.sql
--                     ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                      ^^^ meta.procedure-name.sql
--                         ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                          ^^^^^^^^^^^^^^^^^^ meta.procedure-name.sql
--                                             ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                              ^^^^^^ variable.other.readwrite.sql
--                                                    ^ keyword.operator.assignment.sql
--                                                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                      ^^^^^ variable.other.readwrite.sql
--                                                           ^ punctuation.separator.sequence.sql
--                                                             ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                              ^^^^ variable.other.readwrite.sql
--                                                                  ^ keyword.operator.assignment.sql
--                                                                   ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                     ^^^^^ meta.string.sql string.quoted.single.sql
--                                                                           ^^ meta.string.sql string.quoted.single.sql
--                                                                              ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                      ^ punctuation.separator.sequence.sql
        @enabled=1,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^ variable.other.readwrite.sql
--              ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.separator.sequence.sql
        @freq_type=4,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^ variable.other.readwrite.sql
--                ^ keyword.operator.assignment.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.separator.sequence.sql
        @freq_interval=1,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^ variable.other.readwrite.sql
--                    ^ keyword.operator.assignment.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ punctuation.separator.sequence.sql
        @freq_subday_type=2,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                       ^ keyword.operator.assignment.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
        @freq_subday_interval=10,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                           ^ keyword.operator.assignment.sql
--                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.separator.sequence.sql
        @freq_relative_interval=0,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                             ^ keyword.operator.assignment.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
        @freq_recurrence_factor=0,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                             ^ keyword.operator.assignment.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
        @active_start_date=20150713,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                        ^ keyword.operator.assignment.sql
--                         ^^^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.separator.sequence.sql
        @active_end_date=99991231,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                      ^ keyword.operator.assignment.sql
--                       ^^^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
        @active_start_time=0,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                        ^ keyword.operator.assignment.sql
--                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.separator.sequence.sql
        @active_end_time=235959,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                      ^ keyword.operator.assignment.sql
--                       ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
        @schedule_uid=N'564354f8-4985-7408-80b7-afdc2bb92d3c'
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^ variable.other.readwrite.sql
--                   ^ keyword.operator.assignment.sql
--                    ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
-- IF ( <boolean expression> ) GOTO <label>
IF (@@ERROR <> 0 OR @ReturnCode <> 0) GOTO QuitWithRollback
-- <- keyword.control.conditional
-- ^ punctuation.section.group.begin.sql
--  ^^ support.variable.global.sql punctuation.definition.variable.sql
--    ^^^^^ support.variable.global.sql
--          ^^ keyword.operator.comparison.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^^ keyword.operator.logical.sql
--                  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                   ^^^^^^^^^^ variable.other.readwrite.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ punctuation.section.group.end.sql
--                                    ^^^^ keyword.control.flow.goto
--                                        ^ - meta.label-name
--                                         ^^^^^^^^^^^^^^^^ meta.label-name
--                                                         ^ - meta.label-name
-- EXEC <return status> = <module name> <parameter> = <value> , <parameter> = <value>
EXEC @ReturnCode = msdb.dbo.sp_add_jobserver @job_id = @jobId, @server_name = N'(local)'
-- <- meta.statement.execute.sql keyword.other.verb.dynamic.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^ keyword.other.verb.dynamic.sql
--   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^^^^^^^^^^ variable.other.readwrite.sql
--               ^ keyword.operator.assignment.sql
--                 ^^^^ meta.procedure-name.sql
--                     ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                      ^^^ meta.procedure-name.sql
--                         ^ meta.procedure-name.sql punctuation.accessor.dot.sql
--                          ^^^^^^^^^^^^^^^^ meta.procedure-name.sql
--                                           ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                            ^^^^^^ variable.other.readwrite.sql
--                                                   ^ keyword.operator.assignment.sql
--                                                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                      ^^^^^ variable.other.readwrite.sql
--                                                           ^ punctuation.separator.sequence.sql
--                                                             ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                              ^^^^^^^^^^^ variable.other.readwrite.sql
--                                                                          ^ keyword.operator.assignment.sql
--                                                                            ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                              ^ meta.string.sql string.quoted.single.sql
--                                                                               ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
-- IF ( <boolean expression> ) GOTO <label>
IF (@@ERROR <> 0 OR @ReturnCode <> 0) GOTO QuitWithRollback
-- <- keyword.control.conditional.if.sql
-- ^ punctuation.section.group.begin.sql
--  ^^ support.variable.global.sql punctuation.definition.variable.sql
--    ^^^^^ support.variable.global.sql
--          ^^ keyword.operator.comparison.sql
--             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--               ^^ keyword.operator.logical.sql
--                  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                   ^^^^^^^^^^ variable.other.readwrite.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ punctuation.section.group.end.sql
--                                    ^^^^ keyword.control.flow.goto.tsql
--                                         ^^^^^^^^^^^^^^^^ meta.label-name.sql
-- COMMIT TRANSACTION
COMMIT TRANSACTION
-- <- meta.statement.transaction.sql keyword.other.verb.tcl.sql
--^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--^^^^ keyword.other.verb.tcl.sql
--     ^^^^^^^^^^^ keyword.other.luw.sql
-- GOTO <label>
GOTO EndSave
-- <-  keyword.control.flow.goto.tsql - meta.statement
--^^^^^^^^^^ - meta.statement
--^^ keyword.control.flow.goto.tsql
--   ^^^^^^^ meta.label-name.sql
-- <label definition> ::= <label> :
QuitWithRollback:
-- <-  entity.name.label.tsql - meta.statement
--^^^^^^^^^^^^^^^ - meta.statement
--^^^^^^^^^^^^^^ entity.name.label.tsql
--              ^ punctuation.definition.label.tsql
-- IF ( <boolean expression> ) ROLLBACK TRANSACTION
    IF (@@TRANCOUNT > 0) ROLLBACK TRANSACTION
--  ^^^^^^^^^^^^^^^^^^^^^ - meta.statement
--                       ^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--  ^^ keyword.control.conditional.if.sql
--     ^ punctuation.section.group.begin.sql
--      ^^ support.variable.global.sql punctuation.definition.variable.sql
--        ^^^^^^^^^ support.variable.global.sql
--                  ^ keyword.operator.comparison.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.section.group.end.sql
--                       ^^^^^^^^ keyword.other.verb.tcl.sql
--                                ^^^^^^^^^^^ keyword.other.luw.sql
-- <label definition> ::= <label> :
EndSave:
-- <-  entity.name.label.tsql - meta.statement
--^^^^^^ - meta.statement
--^^^^^ entity.name.label.tsql
--     ^ punctuation.definition.label.tsql

-- SELECT <column name> AS <column alias> , COUNT ( * ) AS <column alias> FROM <table name>
--   WHERE <search condition> GROUP BY <column name>
SELECT  foo AS foobar, COUNT(*) AS tally
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--      ^^^ meta.column-name
--          ^^ keyword.operator.assignment.as
--             ^^^^^^ meta.alias.column
--                   ^ punctuation.separator.sequence
--                     ^^^^^^^^ meta.function-call
--                     ^^^^^ support.function.aggregate
--                          ^^^ meta.group
--                          ^ punctuation.section.arguments.begin
--                           ^ constant.other.wildcard.asterisk
--                            ^ punctuation.section.arguments.end
--                              ^^ keyword.operator.assignment.as
--                                 ^^^^^ meta.alias.column
FROM    bar
-- <- meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml
--      ^^^ meta.table-name
WHERE   1 = 1
-- <- meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.select.sql
-- ^^ keyword.other.dml
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--        ^ keyword.operator.comparison.sql
--          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
GROUP BY foo
-- <- meta.statement.select.sql
--^^^^^^^^^^ meta.statement.select.sql
-- ^^ keyword.other.dml
--    ^^ keyword.other.dml
--       ^^^ meta.column-name.sql

-- SELECT * FROM ( <query> ) <table alias> WITH ( <table hint> ) WHERE EXISTS ( <query> )
select *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
from (select * from some_table) alias_table WITH (NOLOCK)
-- <- meta.statement.select.sql
--^^^^ meta.statement.select.sql
--    ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                            ^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                          ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
-- ^ keyword.other.dml
--   ^ punctuation.section.group.begin
--    ^^^^^^ keyword.other.verb.dml.sql
--           ^ constant.other.wildcard.asterisk
--             ^^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^ meta.table-name
--                            ^ punctuation.section.group.end
--                              ^^^^^^^^^^^ meta.alias.table
--                                          ^^^^ keyword.other.dml
--                                               ^ punctuation.section.group.begin
--                                                ^^^^^^ meta.group constant.language.with
--                                                      ^ punctuation.section.group.end
where exists(select * from other_table where id = some_table.id)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^ meta.statement.select.sql
--           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                             ^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^^ keyword.operator.logical
--          ^ punctuation.section.group.begin.sql
--           ^^^^^^ keyword.other.verb.dml.sql
--                  ^ constant.other.wildcard.asterisk.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^^^^^^^^^^^ meta.table-name.sql
--                                     ^^^^^ keyword.other.dml.sql
--                                           ^^ meta.column-name.sql
--                                              ^ keyword.operator.comparison.sql
--                                                ^^^^^^^^^^ meta.column-name.sql
--                                                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                           ^^ meta.column-name.sql
--                                                             ^ punctuation.section.group.end.sql

-- SELECT DISTINCT * INTO <temporary table name> FROM <table name> <table alias>
--   LEFT OUTER JOIN <table name> ( <table hint> ) <table alias> ON <search condition>
SELECT DISTINCT *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ keyword.other.dml.sql
--              ^ constant.other.wildcard.asterisk.sql
INTO ##global_temp_table
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml
--   ^^ meta.table-name.sql punctuation.definition.variable.tsql
--     ^^^^^^^^^^^^^^^^^ meta.table-name - punctuation
FROM some_long_table_name s
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                        ^ meta.alias.table.sql
LEFT OUTER JOIN another_long_table_name (NOLOCK) a ON s.blah = a.blah AND ISNULL(p.ok, '') = ISNULL(a.ok, '') COLLATE DATABASE_DEFAULT
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml
--   ^^^^^ keyword.other.dml
--         ^^^^ keyword.other.dml
--              ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
--                                      ^ invalid.deprecated.table-hint-without-with.tsql punctuation.section.group.begin.tsql
--                                       ^^^^^^ invalid.deprecated.table-hint-without-with.tsql constant.language.table-hint.tsql
--                                             ^ invalid.deprecated.table-hint-without-with.tsql punctuation.section.group.end.tsql
--                                               ^ meta.alias.table
--                                                 ^^ keyword.control.conditional
--                                                    ^^^^^^ meta.column-name
--                                                           ^ keyword.operator.comparison
--                                                             ^^^^^^ meta.column-name
--                                                                    ^^^ keyword.operator.logical
--                                                                        ^^^^^^ meta.function-call support.function
--                                                                              ^ punctuation.section.arguments.begin.sql
--                                                                               ^ meta.column-name.sql
--                                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                 ^^ meta.column-name.sql
--                                                                                   ^ punctuation.separator.arguments.sql
--                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                       ^ punctuation.section.arguments.end.sql
--                                                                                         ^ keyword.operator.comparison.sql
--                                                                                           ^^^^^^ support.function.sql
--                                                                                                 ^ punctuation.section.arguments.begin.sql
--                                                                                                  ^ meta.column-name.sql
--                                                                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                    ^^ meta.column-name.sql
--                                                                                                      ^ punctuation.separator.arguments.sql
--                                                                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                          ^ punctuation.section.arguments.end.sql
--                                                                                                            ^^^^^^^ keyword.other
--                                                                                                                    ^^^^^^^^^^^^^^^^ support.constant

-----------

-- USE <database name>
USE MSSQLTipsDemo
-- <- meta.statement.use.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^ meta.statement.use.sql
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^ meta.database-name.sql
GO
-- <- keyword.control.flow.go.tsql

-- SELECT <select list> INTO <temporary table name> FROM <table variable> <table alias>
--   INNER JOIN <table name> ON ( <query> ) = <column name>
select A.A
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^ meta.column-name.sql
    , CASE WHEN B.B IS NOT NULL THEN B.B ELSE DATEADD(d, 1 - DATEPART(d, GETDATE()), DATEADD(m, B.MonthsInFuture, DATEADD(dd, DATEDIFF(dd, 0, getdate()), 0))) END AS FirstDayOfFutureMonth
-- <- meta.statement.select.sql
--^^^^ meta.statement.select.sql - meta.statement.conditional
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.conditional.case.sql
--                                                                                                                                                                ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.conditional
--  ^ punctuation.separator.sequence
--    ^^^^ keyword.control.conditional.case
--         ^^^^ keyword.control.conditional.when.sql
--              ^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                ^ meta.column-name.sql
--                  ^^ keyword.operator.comparison.sql
--                     ^^^ keyword.operator.logical.sql
--                         ^^^^ constant.language.null.sql
--                              ^^^^ keyword.control.conditional.then.sql
--                                   ^ meta.column-name.sql
--                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                     ^ meta.column-name.sql
--                                       ^^^^ keyword.control.conditional.else.sql
--                                            ^^^^^^^ support.function.sql
--                                                   ^ punctuation.section.arguments.begin.sql
    --                                                ^ constant.language.tsql
--                                                     ^ punctuation.separator.arguments.sql
--                                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^ keyword.operator.arithmetic.sql
--                                                           ^^^^^^^^ support.function.sql
--                                                                   ^ punctuation.section.arguments.begin.sql
--                                                                    ^ constant.language.tsql
--                                                                     ^ punctuation.separator.arguments.sql
--                                                                       ^^^^^^^ support.function.scalar.sql
--                                                                              ^ punctuation.section.arguments.begin.sql
--                                                                               ^ punctuation.section.arguments.end.sql
--                                                                                ^ punctuation.section.arguments.end.sql
--                                                                                 ^ punctuation.separator.arguments.sql
--                                                                                   ^^^^^^^ support.function.sql
--                                                                                          ^ punctuation.section.arguments.begin.sql
--                                                                                           ^ constant.language.tsql
--                                                                                            ^ punctuation.separator.arguments.sql
--                                                                                              ^ meta.column-name.sql
--                                                                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                ^^^^^^^^^^^^^^ meta.column-name.sql
--                                                                                                              ^ punctuation.separator.arguments.sql
--                                                                                                                ^^^^^^^ support.function.sql
--                                                                                                                       ^ punctuation.section.arguments.begin.sql
--                                                                                                                        ^^ constant.language.tsql
--                                                                                                                          ^ punctuation.separator.arguments.sql
--                                                                                                                            ^^^^^^^^ support.function.sql
--                                                                                                                                    ^ punctuation.section.arguments.begin.sql
--                                                                                                                                     ^^ constant.language.tsql
--                                                                                                                                       ^ punctuation.separator.arguments.sql
--                                                                                                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                          ^ punctuation.separator.arguments.sql
--                                                                                                                                            ^^^^^^^ support.function.scalar.sql
--                                                                                                                                                   ^ punctuation.section.arguments.begin.sql
--                                                                                                                                                    ^ punctuation.section.arguments.end.sql
--                                                                                                                                                     ^ punctuation.section.arguments.end.sql
--                                                                                                                                                      ^ punctuation.separator.arguments.sql
--                                                                                                                                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                                                         ^ punctuation.section.arguments.end.sql
--                                                                                                                                                          ^ punctuation.section.arguments.end.sql
--                                                                                                                                                           ^ punctuation.section.arguments.end.sql
--                                                                                                                                                             ^^^ keyword.control.conditional.end.sql
--                                                                                                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                                                                                                    ^^^^^^^^^^^^^^^^^^^^^ meta.alias.column.sql
    , B.*
-- <- meta.statement.select.sql
--^^^^^^^ meta.statement.select.sql
--  ^ punctuation.separator.sequence
--    ^^ meta.column-name
--     ^ punctuation.accessor.dot
--      ^ constant.other.wildcard.asterisk
into #temp
-- <- meta.statement.select.sql
--^^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml
--   ^^^^^ meta.table-name
from @A A
-- <- meta.statement.select.sql
--^^^^^^^ meta.statement.select.sql
-- ^ keyword.other.dml
--   ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--    ^ meta.table-name.sql variable.other.readwrite.sql
--      ^ meta.alias.table
inner join B ON (SELECT TOP 1 C.ID FROM C WHERE C.B LIKE B.C + '%' ORDER BY LEN(B.C) DESC) = B.ID
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                                                       ^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--           ^^ keyword.control.conditional.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^^^ keyword.other.verb.dml.sql
--                      ^^^ keyword.other.dml.tsql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ meta.column-name.sql
--                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                              ^^ meta.column-name.sql
--                                 ^^^^ keyword.other.dml.sql
--                                      ^ meta.table-name.sql
--                                        ^^^^^ keyword.other.dml.sql
--                                              ^ meta.column-name.sql
--                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                ^ meta.column-name.sql
--                                                  ^^^^ keyword.operator.comparison.sql
--                                                       ^ meta.column-name.sql
--                                                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                         ^ meta.column-name.sql
--                                                           ^ keyword.operator.arithmetic.sql
--                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                              ^ meta.string.sql string.quoted.single.sql
--                                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                 ^^^^^ keyword.other.dml.sql
--                                                                       ^^ keyword.other.dml.sql
--                                                                          ^^^ support.function.sql
--                                                                             ^ punctuation.section.arguments.begin.sql
--                                                                              ^ meta.column-name.sql
--                                                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                ^ meta.column-name.sql
--                                                                                 ^ punctuation.section.arguments.end.sql
--                                                                                   ^^^^ keyword.other.order.sql
--                                                                                       ^ punctuation.section.group.end.sql
--                                                                                         ^ keyword.operator.comparison.sql
--                                                                                           ^ meta.column-name.sql
--                                                                                            ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                             ^^ meta.column-name.sql

-- SELECT <select list> FROM <table name> FOR XML RAW ( '<element name>' ) , ROOT ( '<root name>'
--   ) ,
--   ELEMENTS XSINIL , XMLSCHEMA ( '<target namespace uri>' ) ;
SELECT [EmpID]
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[FirstName]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[LastName]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^ meta.column-name.sql
--              ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[Education]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^ meta.column-name.sql
--               ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[Occupation]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^ meta.column-name.sql
--                ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[YearlyIncome]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^^ meta.column-name.sql
--                  ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[Sales]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.definition.identifier.end.sql
      ,[HireDate]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.separator.sequence.sql
--     ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^ meta.column-name.sql
--              ^ meta.column-name.sql punctuation.definition.identifier.end.sql
  FROM [NewEmployee]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--      ^^^^^^^^^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.definition.identifier.end.sql
  FOR XML RAW('Employee'),
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^ keyword.other.dml.tsql
--        ^^^ storage.modifier.tsql
--           ^ punctuation.section.group.begin.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                      ^ punctuation.section.group.end.sql
--                       ^ punctuation.separator.sequence.sql
          ROOT('EmployeeDetails'), ELEMENTS XSINIL, XMLSCHEMA('urn:tutorialgateway.org');
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                      ^ - meta.statement
--        ^^^^ storage.modifier.tsql
--            ^ punctuation.section.group.begin.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^^^^^^^^ storage.modifier.tsql
--                                          ^^^^^^ storage.modifier.tsql
--                                                ^ punctuation.separator.sequence.sql
--                                                  ^^^^^^^^^ storage.modifier.tsql
--                                                           ^ punctuation.section.group.begin.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                             ^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                     ^ punctuation.section.group.end.sql
--                                                                                      ^ punctuation.terminator.statement.sql
------------------------

-- SELECT <select list> FROM <table name> <table alias>
--   WITH ( <table hint> , INDEX ( <index value> , <index value> ) )
SELECT PR.ProductID, PR.ReviewerName, PR.Comments, PP.Name
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^ meta.column-name.sql
--                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                      ^^^^^^^^^^^^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^ meta.column-name.sql
--                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                       ^^^^^^^^ meta.column-name.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^ meta.column-name.sql
--                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                    ^^^^ meta.column-name.sql
FROM [Production].[ProductReview] PR
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--    ^^^^^^^^^^ meta.table-name.sql
--              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                 ^^^^^^^^^^^^^ meta.table-name.sql
--                              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                ^^ meta.alias.table.sql
WITH (TABLOCK, INDEX(myindex, [anotherindex]))
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^ keyword.other.dml.sql
--   ^ punctuation.section.group.begin.sql
--    ^^^^^^^ constant.language.with
--           ^ punctuation.separator.sequence
--             ^^^^^ constant.language.with.tsql
--                  ^ punctuation.section.group.begin
--                   ^^^^^^^ meta.index-name
--                          ^ punctuation.separator.sequence
--                            ^^^^^^^^^^^^^^ meta.index-name
--                                          ^^ punctuation.section.group.end

-- SELECT <select list> FROM <table name> <table alias> WITH ( <table hint> , INDEX (
--   <index value> ) )
SELECT PR.ProductID, PR.ReviewerName, PR.Comments, PP.Name
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^ meta.column-name.sql
--                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                      ^^^^^^^^^^^^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^ meta.column-name.sql
--                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                       ^^^^^^^^ meta.column-name.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^ meta.column-name.sql
--                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                    ^^^^ meta.column-name.sql
FROM [Production].[ProductReview] PR
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--    ^^^^^^^^^^ meta.table-name.sql
--              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                 ^^^^^^^^^^^^^ meta.table-name.sql
--                              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                ^^ meta.alias.table.sql
WITH (TABLOCK, INDEX(1))
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^ keyword.other.dml.sql
--   ^ punctuation.section.group.begin.sql
--    ^^^^^^^ constant.language.with.tsql
--           ^ punctuation.separator.sequence.sql
--             ^^^^^ constant.language.with.tsql
--                  ^^^ meta.group meta.group
--                  ^ punctuation.section.group.begin.tsql
--                   ^ meta.number.integer.decimal constant.numeric.value
--                    ^ punctuation.section.group.end.tsql
--                     ^ punctuation.section.group.end.sql

-- SELECT <select list> FROM <table name> <table alias>
--   WITH ( FORCESEEK ( <index value> ( <index column name> , ... ) ) )
SELECT PR.ProductID, PR.ReviewerName, PR.Comments, PP.Name
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^ meta.column-name.sql
--                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                      ^^^^^^^^^^^^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^ meta.column-name.sql
--                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                       ^^^^^^^^ meta.column-name.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^ meta.column-name.sql
--                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                    ^^^^ meta.column-name.sql
FROM [Production].[ProductReview] PR
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--    ^^^^^^^^^^ meta.table-name.sql
--              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                 ^^^^^^^^^^^^^ meta.table-name.sql
--                              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                ^^ meta.alias.table.sql
WITH (FORCESEEK (MyIndex (col1, col2, col3))
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^ keyword.other.dml.sql
--   ^ punctuation.section.group.begin.sql
--    ^^^^^^^^^ constant.language.with.tsql
--              ^ punctuation.section.group.begin
--               ^^^^^^^ meta.index-name
--                       ^^^^^^^^^^^^^^^^^^ meta.group.table-columns
--                       ^ punctuation.section.group.begin
--                        ^^^^ meta.column-name
--                            ^ punctuation.separator.sequence
--                              ^^^^ meta.column-name
--                                  ^ punctuation.separator.sequence
--                                    ^^^^ meta.column-name
--                                        ^ punctuation.section.group.end
--                                         ^ punctuation.section.group.end
-----------------


-- SELECT <select list> FROM ( <query> ) AS <table alias> PIVOT ( <aggregate function> (
--   <value column> )
--   FOR <pivot column> IN ( <column list> ) ) AS <table alias> ;
-- Pivot table with one row and five columns
SELECT 'AverageCost' AS Cost_Sorted_By_Production_Days,
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--      ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.alias.column.sql
--                                                    ^ punctuation.separator.sequence.sql
  [0], [1], [2], [3], [4]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ meta.column-name
--   ^ punctuation.separator.sequence
--     ^^^ meta.column-name
--        ^ punctuation.separator.sequence.sql
--          ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--           ^ meta.column-name.sql
--            ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--             ^ punctuation.separator.sequence.sql
--               ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                ^ meta.column-name.sql
--                 ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                  ^ punctuation.separator.sequence.sql
--                    ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                     ^ meta.column-name.sql
--                      ^ meta.column-name.sql punctuation.definition.identifier.end.sql
FROM
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
(
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
  SELECT DaysToManufacture, StandardCost
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^ keyword.other.verb.dml.sql
--       ^^^^^^^^^^^^^^^^^ meta.column-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^^^^^^^^^^^^ meta.column-name.sql
  FROM Production.Product
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^^^ meta.table-name.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^^^^^^^ meta.table-name.sql
) AS SourceTable
-- <- meta.statement.select.sql punctuation.section.group.end.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.operator.assignment.as.sql
--   ^^^^^^^^^^^ meta.alias.table.sql
PIVOT
-- <- meta.statement.select.sql
--^^^ meta.statement.select.sql
--^^^ keyword.other
(
-- <- meta.statement.select.sql punctuation.section.group.begin.sql
  AVG(StandardCost)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^^^^^^^^^^^^^^ meta.function-call
--^^^ support.function.aggregate
--   ^ punctuation.section.arguments.begin
--    ^^^^^^^^^^^^ meta.column-name
--                ^ punctuation.section.arguments.end
  FOR DaysToManufacture IN ([0], [1], [2], [3], [4])
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other
--    ^^^^^^^^^^^^^^^^^ meta.column-name
--                      ^^ keyword.operator.comparison
--                         ^ punctuation.section.group.begin
--                          ^^^ meta.column-name
--                             ^ punctuation.separator.sequence
--                               ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                ^ meta.column-name.sql
--                                 ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                     ^ meta.column-name.sql
--                                      ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                          ^ meta.column-name.sql
--                                           ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                              ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                               ^ meta.column-name.sql
--                                                ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                                 ^ punctuation.section.group.end.sql
) AS PivotTable;
-- <- meta.statement.select.sql punctuation.section.group.end.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--             ^ - meta.statement
--^^ keyword.operator.assignment.as
--   ^^^^^^^^^^ meta.alias.table
--             ^ punctuation.terminator.statement

-- SELECT <select list> FROM <table name> UNPIVOT ( <value column> FOR <pivot column>
--   IN ( <column list> ) ) AS <table alias> GROUP BY <column name>
SELECT  item.ID AS DatePivotID,
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--      ^^^^ meta.column-name.sql
--          ^ meta.column-name.sql punctuation.accessor.dot.sql
--           ^^ meta.column-name.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^^^^^^ meta.alias.column.sql
--                            ^ punctuation.separator.sequence.sql
        MAX(dDate) AS LastUpdateDate
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--      ^^^ support.function.aggregate.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^^^^^ meta.column-name.sql
--               ^ punctuation.section.arguments.end.sql
--                 ^^ keyword.operator.assignment.as.sql
--                    ^^^^^^^^^^^^^^ meta.alias.column.sql
FROM    Documents
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--      ^^^^^^^^^ meta.table-name.sql
UNPIVOT (dDate FOR nDate IN (date1, date2, date3, date4)) AS item
-- <- meta.statement.select.sql keyword.other
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^^ keyword.other
--      ^ punctuation.section.group.begin.sql
--       ^^^^^ meta.column-name.sql
--             ^^^ keyword.other.tsql
--                 ^^^^^ meta.column-name.sql
--                       ^^ keyword.operator.comparison.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^^^^ meta.column-name.sql
--                                ^ punctuation.separator.sequence.sql
--                                  ^^^^^ meta.column-name.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^ meta.column-name.sql
--                                              ^ punctuation.separator.sequence.sql
--                                                ^^^^^ meta.column-name.sql
--                                                     ^ punctuation.section.group.end.sql
--                                                      ^ punctuation.section.group.end.sql
--                                                        ^^ keyword.operator.assignment.as
--                                                           ^^^^ meta.alias.table
GROUP BY item.ID
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^ keyword.other.dml
--    ^^ keyword.other.dml
--       ^^^^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.accessor.dot.sql
--            ^^ meta.column-name.sql

------------
-- CREATE TABLE <table name> ( <column definition> , ... ) ;
-- Create the table and insert values as portrayed in the previous example.
CREATE TABLE pvt (VendorID INT, Emp1 INT, Emp2 INT,
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--               ^ punctuation.section.group.begin.sql
--                ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                         ^^^ storage.type.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                   ^^^ storage.type.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                                             ^^^ storage.type.sql
--                                                ^ punctuation.separator.sequence.sql
    Emp3 INT, Emp4 INT, Emp5 INT);
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                               ^ - meta.statement
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--       ^^^ storage.type.sql
--          ^ punctuation.separator.sequence.sql
--            ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^ storage.type.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                           ^^^ storage.type.sql
--                              ^ punctuation.section.group.end.sql
--                               ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- INSERT INTO <object> VALUES ( <expression> , ... ) ;
INSERT INTO pvt VALUES (1,4,3,5,4,4);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.II.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.separator.sequence.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql
-- INSERT INTO <object> VALUES ( <expression> , ... ) ;
INSERT INTO pvt VALUES (2,4,1,5,5,5);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.II.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.separator.sequence.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql
-- INSERT INTO <object> VALUES ( <expression> , ... ) ;
INSERT INTO pvt VALUES (3,4,3,5,4,4);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.II.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.separator.sequence.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql
-- INSERT INTO <object> VALUES ( <expression> , ... ) ;
INSERT INTO pvt VALUES (4,4,2,5,5,4);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.II.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.separator.sequence.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql
-- INSERT INTO <object> VALUES ( <expression> , ... ) ;
INSERT INTO pvt VALUES (5,5,1,5,5,5);
-- <- meta.statement.insert.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.II.sql
--                     ^ punctuation.section.group.begin.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.separator.sequence.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
--                          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                           ^ punctuation.separator.sequence.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- SELECT <select list> FROM ( <query> ) <table alias> UNPIVOT ( <value column> FOR <pivot column>
--   IN ( <column list> ) ) AS <table alias> ;
-- Unpivot the table.
SELECT VendorID, Employee, Orders
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ meta.column-name.sql
--             ^ punctuation.separator.sequence.sql
--               ^^^^^^^^ meta.column-name.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^^^ meta.column-name.sql
FROM
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
   (SELECT VendorID, Emp1, Emp2, Emp3, Emp4, Emp5
-- <- meta.statement.select.sql
--^^ meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^ punctuation.section.group.begin.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^^^ meta.column-name.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^^^^ meta.column-name.sql
--                             ^ punctuation.separator.sequence.sql
--                               ^^^^ meta.column-name.sql
--                                   ^ punctuation.separator.sequence.sql
--                                     ^^^^ meta.column-name.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^^ meta.column-name.sql
   FROM pvt) p
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--         ^^^ meta.statement.select.sql
-- ^^^^ keyword.other.dml.sql
--      ^^^ meta.table-name.sql
--         ^ punctuation.section.group.end.sql
--           ^ meta.alias.table.sql
UNPIVOT
-- <- meta.statement.select.sql keyword.other
--^^^^^ meta.statement.select.sql
--^^^^^ keyword.other
   (Orders FOR Employee IN
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^ punctuation.section.group.begin.sql
--  ^^^^^^ meta.column-name
--         ^^^ keyword.other
--             ^^^^^^^^ meta.column-name
--                      ^^ keyword.operator.comparison
      (Emp1, Emp2, Emp3, Emp4, Emp5)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--    ^ punctuation.section.group.begin.sql
--     ^^^^ meta.column-name.sql
--         ^ punctuation.separator.sequence.sql
--           ^^^^ meta.column-name.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^^^ meta.column-name.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^ meta.column-name.sql
--                                 ^ punctuation.section.group.end.sql
) AS unpvt;
-- <- meta.statement.select.sql meta.group punctuation.section.group.end
--^^^^^^^^ meta.statement.select.sql
--        ^ - meta.statement
--^^ keyword.operator.assignment.as
--   ^^^^^ meta.alias.table
--        ^ punctuation.terminator.statement
GO
-- <- keyword.control.flow.go.tsql

-- SELECT * FROM <table name> <table alias> OUTER APPLY <function call>
SELECT * FROM Department D
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ meta.table-name.sql
--                       ^ meta.alias.table.sql
OUTER APPLY dbo.fn_GetAllEmployeeOfADepartment(D.DepartmentID, 123, 'testing123')
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^ support.function.sql
--             ^ support.function.sql punctuation.accessor.dot.sql
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ support.function.sql
--                                            ^ punctuation.section.arguments.begin.sql
--                                             ^ meta.column-name.sql
--                                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                               ^^^^^^^^^^^^ meta.column-name.sql
--                                                           ^ punctuation.separator.arguments.sql
--                                                             ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                ^ punctuation.separator.arguments.sql
--                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                   ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                              ^ punctuation.section.arguments.end.sql
GO
-- <- keyword.control.flow.go.tsql

-- SELECT <select list> FROM <table name> <table alias> CROSS APPLY <function call> <table alias>
--   WHERE <search condition> AND <column name> NOT IN ( <global variable> )
SELECT DB_NAME(r.database_id) AS [Database], st.[text] AS [Query]
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^ meta.column-name.sql
--              ^ meta.column-name.sql punctuation.accessor.dot.sql
--               ^^^^^^^^^^^ meta.column-name.sql
--                          ^ punctuation.section.arguments.end.sql
--                            ^^ keyword.operator.assignment.as.sql
--                               ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                                ^^^^^^^^ meta.alias.column.sql
--                                        ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^ meta.column-name.sql
--                                             ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                              ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                               ^^^^ meta.column-name.sql
--                                                   ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                                     ^^ keyword.operator.assignment.as.sql
--                                                        ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                                                         ^^^^^ meta.alias.column.sql
--                                                              ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
FROM sys.dm_exec_requests r
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^ meta.table-name.sql
--      ^ meta.table-name.sql punctuation.accessor.dot.sql
--       ^^^^^^^^^^^^^^^^ meta.table-name.sql
--                        ^ meta.alias.table.sql
CROSS APPLY sys.dm_exec_sql_text(r.plan_handle) st
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^ support.function.sql
--             ^ support.function.sql punctuation.accessor.dot.sql
--              ^^^^^^^^^^^^^^^^ support.function.sql
--                              ^ punctuation.section.arguments.begin.sql
--                               ^ meta.column-name.sql
--                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                 ^^^^^^^^^^^ meta.column-name.sql
--                                            ^ punctuation.section.arguments.end.sql
--                                              ^^ meta.alias.table.sql
WHERE r.session_Id > 50           -- Consider spids for users only, no system spids.
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^ meta.column-name.sql
--     ^ meta.column-name.sql punctuation.accessor.dot.sql
--      ^^^^^^^^^^ meta.column-name.sql
--                 ^ keyword.operator.comparison.sql
--                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
AND r.session_Id NOT IN (@@SPID)  -- Don't include request from current spid.
-- <- meta.statement.select.sql keyword.operator.logical.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^ keyword.operator.logical.sql
--  ^ meta.column-name.sql
--   ^ meta.column-name.sql punctuation.accessor.dot.sql
--    ^^^^^^^^^^ meta.column-name.sql
--               ^^^ keyword.operator.logical.sql
--                   ^^ keyword.operator.comparison.sql
--                      ^ meta.group punctuation.section.group.begin
--                       ^^^^^^ support.variable.global
--                       ^^ punctuation.definition.variable
--                             ^ meta.group punctuation.section.group.end

-- SELECT <select list> FROM <table name> AS <table alias>
--   TABLESAMPLE ( <sample number> PERCENT ) REPEATABLE ( <repeat seed> )
--   LEFT OUTER JOIN <table name> AS <table alias> TABLESAMPLE SYSTEM ( <sample number> ROWS )
--   ON <search condition> ORDER BY <column name> DESC ;
SELECT p.BusinessEntityID ,
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                        ^ punctuation.separator.sequence.sql
       p.FirstName ,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
       p.MiddleName ,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^^^^^^^^^^ meta.column-name.sql
--                  ^ punctuation.separator.sequence.sql
       p.LastName ,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^^^^^^^^ meta.column-name.sql
--                ^ punctuation.separator.sequence.sql
       pp.PhoneNumber ,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^^^^^^^^^^^ meta.column-name.sql
--                    ^ punctuation.separator.sequence.sql
       dbo.some_func(p.BusinessEntityID),
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call
--     ^^^^^^^^^^^^^ variable.function
--        ^ punctuation.accessor.dot
--                  ^ punctuation.section.arguments.begin.sql
--                   ^ meta.column-name.sql
--                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                     ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                     ^ punctuation.section.arguments.end.sql
--                                      ^ punctuation.separator.sequence.sql
       [dbo].[some_func](p.BusinessEntityID)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call
--     ^^^^^^^^^^^^^^^^^ variable.function
--          ^ punctuation.accessor.dot
--                      ^ punctuation.section.arguments.begin.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                         ^ punctuation.section.arguments.end.sql
FROM   Person.Person AS p TABLESAMPLE (10 PERCENT) REPEATABLE (123)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--     ^^^^^^ meta.table-name.sql
--           ^ meta.table-name.sql punctuation.accessor.dot.sql
--            ^^^^^^ meta.table-name.sql
--                   ^^ keyword.operator.assignment.as.sql
--                      ^ meta.alias.table
--                        ^^^^^^^^^^^ keyword.other
--                                    ^^^^^^^^^^^^ meta.group.tablesample
--                                    ^ punctuation.section.group.begin
--                                     ^^ meta.number.integer.decimal constant.numeric.value
--                                        ^^^^^^^ constant.language
--                                               ^ punctuation.section.group.end
--                                                 ^^^^^^^^^^ constant.language
--                                                            ^ meta.group punctuation.section.group.begin
--                                                             ^^^ meta.group meta.number.integer.decimal constant.numeric.value
--                                                                ^ meta.group punctuation.section.group.end
       LEFT OUTER JOIN Person.PersonPhone AS pp TABLESAMPLE SYSTEM (10 ROWS)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^ keyword.other.dml.sql
--                ^^^^ keyword.other.dml.sql
--                     ^^^^^^ meta.table-name.sql
--                           ^ meta.table-name.sql punctuation.accessor.dot.sql
--                            ^^^^^^^^^^^ meta.table-name.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^^ meta.alias.table.sql
--                                              ^^^^^^^^^^^ keyword.other.sql
--                                                          ^^^^^^ keyword.other.sql
--                                                                 ^ punctuation.section.group.begin.sql
--                                                                  ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                     ^^^^ constant.language.sql
--                                                                         ^ punctuation.section.group.end.sql
           ON pp.BusinessEntityID = p.BusinessEntityID
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--         ^^ keyword.control.conditional
--            ^^^^^^^^^^^^^^^^^^^ meta.column-name
--                                ^ keyword.operator.comparison
--                                  ^^^^^^^^^^^^^^^^^^ meta.column-name
ORDER BY p.BusinessEntityID DESC;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^ meta.column-name.sql
--        ^ meta.column-name.sql punctuation.accessor.dot.sql
--         ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                          ^^^^ keyword.other.order.sql
--                              ^ punctuation.terminator.statement.sql

-- SELECT * FROM OPENXML ( <idoc> , <rowpattern> , <flags> ) WITH ( <schema declaration> ) ;
-- SELECT stmt using OPENXML rowset provider
SELECT *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
FROM   OPENXML (@idoc, '/ROOT/Customer/Order/OrderDetail',2)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--     ^^^^^^^ meta.function-call.sql support.function.tsql
--             ^ punctuation.section.arguments.begin.sql
--              ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--               ^^^^ variable.other.readwrite.sql
--                   ^ punctuation.separator.arguments.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql
--                       ^^^^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql
--                            ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql
--                                     ^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql
--                                           ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                       ^ punctuation.separator.arguments.sql
--                                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^ punctuation.section.arguments.end.sql
         WITH (OrderID       int         '../@OrderID',
-- <- meta.statement.select.sql
--^^^^^^^ meta.statement.select.sql - meta.clause.with
--       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--       ^^^^ keyword.other.tsql
--            ^ punctuation.section.group.begin.sql
--             ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                           ^^^ storage.type.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                        ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                    ^ punctuation.separator.sequence.sql
               CustomerID  varchar(10) '../@CustomerID',
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--             ^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                         ^^^^^^^ storage.type.sql
--                                ^ storage.type.sql punctuation.section.group.begin.tsql
--                                 ^^ storage.type.sql constant.numeric.sql
--                                   ^ storage.type.sql punctuation.section.group.end.tsql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.separator.sequence.sql
               OrderDate   datetime    '../@OrderDate',
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns
--             ^^^^^^^^^ meta.column-name
--                         ^^^^^^^^ storage.type
--                                     ^^^^^^^^^^^^^^^ string.quoted.single
--                                     ^ punctuation.definition.string.begin
--                                                   ^ punctuation.definition.string.end
--                                                    ^ punctuation.separator.sequence
               ProdID      int         '@ProductID',
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--             ^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                         ^^^ storage.type.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                 ^ punctuation.separator.sequence.sql
               Qty         int         '@Quantity');
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                 ^ - meta.statement - meta.clause.with
--             ^^^ meta.column-name.sql variable.other.member.declaration.sql
--                         ^^^ storage.type.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^ meta.group.table-columns punctuation.section.group.end
--                                                 ^ punctuation.terminator.statement - meta.group
-----
-- SELECT * FROM <table name> AS <table alias> INNER JOIN ( <query> ) AS <table alias> (
--   <column name> )
--   ON <search condition>
SELECT  *
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--      ^ constant.other.wildcard.asterisk.sql
FROM    table_name AS t1
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--      ^^^^^^^^^^ meta.table-name.sql
--                 ^^ keyword.operator.assignment.as.sql
--                    ^^ meta.alias.table.sql
        INNER JOIN  (SELECT foo FROM bar) AS t2(id) ON t2.ID = t1.ID
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--      ^^^^^ keyword.other.dml.sql
--            ^^^^ keyword.other.dml.sql
--                  ^ punctuation.section.group.begin.sql
--                   ^^^^^^ keyword.other.verb.dml.sql
--                          ^^^ meta.column-name.sql
--                              ^^^^ keyword.other.dml.sql
--                                   ^^^ meta.table-name.sql
--                                      ^ punctuation.section.group.end.sql
--                                        ^^ keyword.operator.assignment.as
--                                           ^^ meta.alias.table
--                                             ^^^^ meta.group
--                                             ^ punctuation.section.group.begin
--                                              ^^ meta.column-name
--                                                ^ punctuation.section.group.end
--                                                  ^^ keyword.control.conditional
--                                                     ^^ meta.column-name.sql
--                                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                        ^^ meta.column-name.sql
--                                                           ^ keyword.operator.comparison.sql
--                                                             ^^ meta.column-name.sql
--                                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                ^^ meta.column-name.sql
----

-- SELECT <table alias> . * FROM OPENROWSET ( '<provider name>' , '<datasource>' ; '<user id>' ;
--   '<password>' , <object> ) AS <table alias> ;
SELECT a.*
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^ meta.column-name.sql constant.other.wildcard.asterisk.sql
   FROM OPENROWSET('Microsoft.Jet.OLEDB.4.0',
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^^ keyword.other.dml
--      ^^^^^^^^^^ meta.function-call support.function
--                ^ punctuation.section.arguments.begin
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.separator.arguments.sql
                   'C:\SAMPLES\Northwind.mdb';
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single
--                                           ^ punctuation.separator.sequence
                   'admin';
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.separator.sequence.tsql
                   'password',
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                  ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^ punctuation.separator.arguments.sql
                   Customers) AS a;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                ^ - meta.statement
--                 ^^^^^^^^^ meta.column-name.sql
--                          ^ meta.function-call meta.group punctuation.section.arguments.end
--                            ^^ keyword.operator.assignment.as - meta.group - meta.function-call
--                               ^ meta.alias.table
--                                ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WHERE <search condition> OPTION ( OPTIMIZE FOR UNKNOWN ) ;
SELECT * FROM Person.Address
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^ meta.table-name.sql
--                  ^ meta.table-name.sql punctuation.accessor.dot.sql
--                   ^^^^^^^ meta.table-name.sql
WHERE City = @city_name AND PostalCode = @postal_code
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^ meta.column-name.sql
--         ^ keyword.operator.comparison.sql
--           ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--            ^^^^^^^^^ variable.other.readwrite.sql
--                      ^^^ keyword.operator.logical.sql
--                          ^^^^^^^^^^ meta.column-name.sql
--                                     ^ keyword.operator.comparison.sql
--                                       ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                        ^^^^^^^^^^^ variable.other.readwrite.sql
OPTION (OPTIMIZE FOR UNKNOWN);
-- <- meta.statement.select.sql keyword.other.dml.tsql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--^^^^ keyword.other.dml.tsql
--     ^ punctuation.section.group.begin.sql
--      ^^^^^^^^ keyword.other.tsql
--               ^^^ keyword.other.tsql
--                   ^^^^^^^ keyword.other.tsql
--                          ^ punctuation.section.group.end.sql
--                           ^ punctuation.terminator.statement.sql

-- SELECT FLOOR ( <expression> ) AS <column alias> , <modulo operation> AS <column alias> FROM
--   <table name>
SELECT FLOOR(hours / 24) as days, hours%24 as hours
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^ support.function.sql
--          ^ punctuation.section.arguments.begin.sql
--           ^^^^^ meta.column-name.sql
--                 ^ keyword.operator.arithmetic.sql
--                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.section.arguments.end.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^^^^ meta.alias.column.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^ meta.column-name.sql
--                                     ^ keyword.operator.arithmetic
--                                      ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^^ keyword.operator.assignment.as.sql
--                                            ^^^^^ meta.alias.column.sql
FROM timings
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^ meta.table-name.sql

-- CREATE TABLE <table name> ( <column definition> , ... ,
--   <column name> <data type> GENERATED ALWAYS AS ROW START HIDDEN NOT NULL ,
--   <column name> <data type> GENERATED ALWAYS AS ROW END HIDDEN NOT NULL ,
--   <period for system time> )
--   WITH ( <system versioning option> ) ;
-- Temporal table
CREATE TABLE Department
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.struct.table.sql
(
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.begin.sql
    DepartmentNumber CHAR(10) NOT NULL PRIMARY KEY CLUSTERED,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                   ^^^^ storage.type.sql
--                       ^ storage.type.sql punctuation.section.group.begin.tsql
--                        ^^ storage.type.sql constant.numeric.sql
--                          ^ storage.type.sql punctuation.section.group.end.tsql
--                            ^^^ keyword.operator.logical.sql
--                                ^^^^ constant.language.null.sql
--                                     ^^^^^^^ storage.modifier.sql
--                                             ^^^ storage.modifier.sql
--                                                 ^^^^^^^^^ storage.modifier.tsql
--                                                          ^ punctuation.separator.sequence.sql
    DepartmentName VARCHAR(50) NOT NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^ storage.type.sql
--                        ^ storage.type.sql punctuation.section.group.begin.tsql
--                         ^^ storage.type.sql constant.numeric.sql
--                           ^ storage.type.sql punctuation.section.group.end.tsql
--                             ^^^ keyword.operator.logical.sql
--                                 ^^^^ constant.language.null.sql
--                                     ^ punctuation.separator.sequence.sql
    ManagerID INT NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--            ^^^ storage.type.sql
--                ^^^^ constant.language.null.sql
--                    ^ punctuation.separator.sequence.sql
    ParentDepartmentNumber CHAR(10) NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                         ^^^^ storage.type.sql
--                             ^ storage.type.sql punctuation.section.group.begin.tsql
--                              ^^ storage.type.sql constant.numeric.sql
--                                ^ storage.type.sql punctuation.section.group.end.tsql
--                                  ^^^^ constant.language.null.sql
--                                      ^ punctuation.separator.sequence.sql
    SysStartTime DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN NOT NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^^^ meta.column-name variable.other.member.declaration
--               ^^^^^^^^^ storage.type
--                         ^^^^^^^^^ storage.modifier.sql
--                                   ^^^^^^ storage.modifier.sql
--                                          ^^ keyword.operator.assignment.as.sql
--                                             ^^^ storage.modifier.sql
--                                                 ^^^^^ storage.modifier.sql
--                                                       ^^^^^^ keyword.other.tsql
--                                                              ^^^ keyword.operator.logical
--                                                                  ^^^^ constant.language.null
--                                                                      ^ punctuation.separator.sequence
    SysEndTime DATETIME2 GENERATED ALWAYS AS ROW END HIDDEN NOT NULL,
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^^^^^ meta.column-name variable.other.member.declaration
--             ^^^^^^^^^ storage.type
--                       ^^^^^^^^^ storage.modifier.sql
--                                 ^^^^^^ storage.modifier.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^^^ storage.modifier.sql
--                                               ^^^ storage.modifier.sql
--                                                   ^^^^^^ keyword.other.tsql
--                                                          ^^^ keyword.operator.logical
--                                                              ^^^^ constant.language.null
--                                                                  ^ punctuation.separator.sequence
    PERIOD FOR SYSTEM_TIME (SysStartTime, SysEndTime)
-- <- meta.statement.create.sql meta.table.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--  ^^^^^^ storage.modifier.sql
--         ^^^ storage.modifier.sql
--             ^^^^^^^^^^^ entity.name.period.sql
--                         ^ punctuation.section.group.begin.sql
--                          ^^^^^^^^^^^^ meta.column-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^^^^^ meta.column-name.sql
--                                                  ^ punctuation.section.group.end.sql
)
-- <- meta.statement.create.sql meta.table.sql punctuation.section.group.end.sql
WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE = dbo.Department_History, DATA_CONSISTENCY_CHECK = ON));
-- <- meta.statement.create.sql meta.table.sql meta.clause.with.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql meta.clause.with.sql
--                                                                                                 ^ - meta.statement - meta.clause.with - meta.table
--^^ keyword.other.sql
--   ^ punctuation.section.group.begin.sql
--    ^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                      ^ keyword.operator.assignment.tsql
--                        ^^ constant.language.boolean.sql
--                           ^ punctuation.section.group.begin.sql
--                            ^^^^^^^^^^^^^ constant.language.with.tsql
--                                          ^ keyword.operator.assignment.tsql
--                                            ^^^ meta.table-name.sql
--                                               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                                ^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                                                                  ^ punctuation.separator.sequence.sql
--                                                                    ^^^^^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                                                           ^ keyword.operator.assignment.tsql
--                                                                                             ^^ constant.language.boolean.sql
--                                                                                               ^ punctuation.section.group.end.sql
--                                                                                                ^ punctuation.section.group.end.sql
--                                                                                                 ^ punctuation.terminator.statement.sql

-- SELECT <select list> , COUNT ( * ) <over clause>: OVER ( ORDER BY <column name>
--   <row or range clause> )
--   , ... FROM <table name> ;
-- https://stackoverflow.com/a/14860368/4473405
SELECT  a,
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--      ^ meta.column-name.sql
--       ^ punctuation.separator.sequence.sql
        b,
-- <- meta.statement.select.sql
--^^^^^^^^ meta.statement.select.sql
--      ^ meta.column-name.sql
--       ^ punctuation.separator.sequence.sql
        COUNT(*) OVER (ORDER BY a
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--      ^^^^^ support.function.aggregate.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ constant.other.wildcard.asterisk.sql
--             ^ punctuation.section.arguments.end.sql
--               ^^^^ keyword.other.sql
--                    ^ punctuation.section.group.begin.sql
--                     ^^^^^ keyword.other.sql
--                           ^^ keyword.other.sql
--                              ^ meta.column-name.sql
                         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS [Rows],
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                       ^^^^ keyword.other.sql
--                            ^^^^^^^ keyword.other.sql
--                                    ^^^^^^^^^ keyword.other.sql
--                                              ^^^^^^^^^ keyword.other.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^^^^^^^ keyword.other.sql
--                                                                    ^^^ keyword.other.sql
--                                                                       ^ punctuation.section.group.end.sql
--                                                                         ^^ keyword.operator.assignment.as.sql
--                                                                            ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                                                                             ^^^^ meta.alias.column.sql
--                                                                                 ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                                                                                  ^ punctuation.separator.sequence.sql
        COUNT(*) OVER (ORDER BY a
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--      ^^^^^ support.function.aggregate.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ constant.other.wildcard.asterisk.sql
--             ^ punctuation.section.arguments.end.sql
--               ^^^^ keyword.other.sql
--                    ^ punctuation.section.group.begin.sql
--                     ^^^^^ keyword.other.sql
--                           ^^ keyword.other.sql
--                              ^ meta.column-name.sql
                         RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS [Range],
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                       ^^^^^ keyword.other.sql
--                             ^^^^^^^ keyword.other.sql
--                                     ^^^^^^^^^ keyword.other.sql
--                                               ^^^^^^^^^ keyword.other.sql
--                                                         ^^^ keyword.operator.logical.sql
--                                                             ^^^^^^^ keyword.other.sql
--                                                                     ^^^ keyword.other.sql
--                                                                        ^ punctuation.section.group.end.sql
--                                                                          ^^ keyword.operator.assignment.as.sql
--                                                                             ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                                                                              ^^^^^ meta.alias.column.sql
--                                                                                   ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                                                                                    ^ punctuation.separator.sequence.sql
        COUNT(*) OVER() AS [Over()]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--      ^^^^^ support.function.aggregate.sql
--           ^ punctuation.section.arguments.begin.sql
--            ^ constant.other.wildcard.asterisk.sql
--             ^ punctuation.section.arguments.end.sql
--               ^^^^ keyword.other.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^ punctuation.section.group.end.sql
--                      ^^ keyword.operator.assignment.as.sql
--                         ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                          ^^^^^^ meta.alias.column.sql
--                                ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
    FROM    t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.select.sql
--           ^ - meta.statement
--  ^^^^ keyword.other.dml.sql
--          ^ meta.table-name.sql
--           ^ punctuation.terminator.statement.sql

-- SELECT STRING_AGG ( <expression> , <separator> ) AS <column alias> FROM <table name> ;
SELECT STRING_AGG (CONVERT(NVARCHAR(max),FirstName), CHAR(13)) AS csv
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--                ^ punctuation.section.arguments.begin.sql
--                 ^^^^^^^ support.function.scalar.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^^^^^^^^ storage.type.sql
--                                 ^ storage.type.sql punctuation.section.group.begin.tsql
--                                  ^^^ constant.language.max.sql
--                                     ^ storage.type.sql punctuation.section.group.end.tsql
--                                      ^ punctuation.separator.arguments.sql
--                                       ^^^^^^^^^ meta.column-name.sql
--                                                ^ punctuation.section.arguments.end.sql
--                                                 ^ punctuation.separator.arguments.sql
--                                                   ^^^^ storage.type.sql
--                                                       ^ storage.type.sql punctuation.definition.parens.begin.sql
--                                                        ^^ storage.type.sql meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                          ^ storage.type.sql punctuation.definition.parens.end.sql
--                                                           ^ punctuation.section.arguments.end.sql
--                                                             ^^ keyword.operator.assignment.as.sql
--                                                                ^^^ meta.alias.column.sql
FROM Person.Person;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^^^^^ meta.table-name.sql
--         ^ meta.table-name.sql punctuation.accessor.dot.sql
--          ^^^^^^ meta.table-name.sql
--                ^ punctuation.terminator.statement.sql

-- SELECT STRING_AGG ( <expression> , <separator> ) AS <column alias> FROM <table name> ;
SELECT STRING_AGG(CONVERT(NVARCHAR(max), ISNULL(FirstName,'N/A')), ',') AS csv
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^^^^^ support.function.scalar.sql
--                       ^ punctuation.section.arguments.begin.sql
--                        ^^^^^^^^ storage.type.sql
--                                ^ storage.type.sql punctuation.section.group.begin.tsql
--                                 ^^^ storage.type.sql constant.language.max.sql
--                                    ^ storage.type.sql punctuation.section.group.end.tsql
--                                     ^ punctuation.separator.arguments.sql
--                                       ^^^^^^ support.function.sql
--                                             ^ punctuation.section.arguments.begin.sql
--                                              ^^^^^^^^^ meta.column-name.sql
--                                                       ^ punctuation.separator.arguments.sql
--                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                         ^ meta.string.sql string.quoted.single.sql
--                                                          ^ meta.string.sql string.quoted.single.sql
--                                                           ^ meta.string.sql string.quoted.single.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                             ^ punctuation.section.arguments.end.sql
--                                                              ^ punctuation.section.arguments.end.sql
--                                                               ^ punctuation.separator.arguments.sql
--                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                  ^ meta.string.sql string.quoted.single.sql
--                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                    ^ punctuation.section.arguments.end.sql
--                                                                      ^^ keyword.operator.assignment.as.sql
--                                                                         ^^^ meta.alias.column.sql
FROM Person.Person;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                ^ - meta.statement
--^^ keyword.other.dml.sql
--   ^^^^^^ meta.table-name.sql
--         ^ meta.table-name.sql punctuation.accessor.dot.sql
--          ^^^^^^ meta.table-name.sql
--                ^ punctuation.terminator.statement.sql

-- SELECT TOP <expression> <column name> , STRING_AGG ( <expression> , <separator> )
--   <within group clause> AS <column alias> FROM <table name> ... GROUP BY <column name> ;
SELECT TOP 10 City, STRING_AGG(CONVERT(NVARCHAR(max), EmailAddress), ';') WITHIN GROUP (ORDER BY EmailAddress ASC) AS Emails
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^^^^ meta.column-name.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^^^^^^^ support.function.sql
--                            ^ punctuation.section.arguments.begin.sql
--                             ^^^^^^^ support.function.scalar.sql
--                                    ^ punctuation.section.arguments.begin.sql
--                                     ^^^^^^^^ storage.type.sql
--                                             ^ storage.type.sql punctuation.section.group.begin.tsql
--                                              ^^^ storage.type.sql constant.language.max.sql
--                                                 ^ storage.type.sql punctuation.section.group.end.tsql
--                                                  ^ punctuation.separator.arguments.sql
--                                                    ^^^^^^^^^^^^ meta.column-name.sql
--                                                                ^ punctuation.section.arguments.end.sql
--                                                                 ^ punctuation.separator.arguments.sql
--                                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                    ^ meta.string.sql string.quoted.single.sql
--                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                      ^ punctuation.section.arguments.end.sql
--                                                                        ^^^^^^ keyword.other.sql
--                                                                               ^^^^^ keyword.other.sql
--                                                                                     ^ punctuation.section.group.begin.sql
--                                                                                      ^^^^^ keyword.other.dml.sql
--                                                                                            ^^ keyword.other.dml.sql
--                                                                                               ^^^^^^^^^^^^ meta.column-name.sql
--                                                                                                            ^^^ keyword.other.order.sql
--                                                                                                               ^ punctuation.section.group.end.sql
--                                                                                                                 ^^ keyword.operator.assignment.as.sql
--                                                                                                                    ^^^^^^ meta.alias.column.sql
FROM Person.BusinessEntityAddress AS BEA
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^ meta.table-name.sql
--         ^ meta.table-name.sql punctuation.accessor.dot.sql
--          ^^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                                ^^ keyword.operator.assignment.as.sql
--                                   ^^^ meta.alias.table.sql
INNER JOIN Person.Address AS A ON BEA.AddressID = A.AddressID
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^ meta.table-name.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^^^^^^^ meta.table-name.sql
--                        ^^ keyword.operator.assignment.as.sql
--                           ^ meta.alias.table.sql
--                             ^^ keyword.control.conditional.sql
--                                ^^^ meta.column-name.sql
--                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                    ^^^^^^^^^ meta.column-name.sql
--                                              ^ keyword.operator.comparison.sql
--                                                ^ meta.column-name.sql
--                                                 ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                  ^^^^^^^^^ meta.column-name.sql
INNER JOIN Person.EmailAddress AS EA ON BEA.BusinessEntityID = EA.BusinessEntityID
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^ meta.table-name.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^^^^^^^^^^^^ meta.table-name.sql
--                             ^^ keyword.operator.assignment.as.sql
--                                ^^ meta.alias.table.sql
--                                   ^^ keyword.control.conditional.sql
--                                      ^^^ meta.column-name.sql
--                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                          ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                           ^ keyword.operator.comparison.sql
--                                                             ^^ meta.column-name.sql
--                                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                ^^^^^^^^^^^^^^^^ meta.column-name.sql
GROUP BY City;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^ meta.statement.select.sql
--           ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^^^^ meta.column-name.sql
--           ^ punctuation.terminator.statement.sql

-- SELECT NEXT VALUE FOR <schema name> . <sequence name> ;
SELECT NEXT VALUE FOR Test.DecSeq;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.sql
--          ^^^^^ keyword.other.sql
--                ^^^ keyword.other.sql
--                    ^^^^ meta.other-name.sql
--                        ^ meta.other-name.sql punctuation.accessor.dot.sql
--                         ^^^^^^ meta.other-name.sql
--                               ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table variable>
select * from @foo
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--             ^^^ meta.table-name.sql variable.other.readwrite.sql
-- SELECT * FROM <table variable>
select * from @inserted
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--             ^^^^^^^^ meta.table-name.sql variable.other.readwrite.sql

-- SELECT * FROM <temporary table name> WHERE <column name> IS DISTINCT FROM <expression> ;
SELECT * FROM #SampleTempTable WHERE id IS DISTINCT FROM 17;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql punctuation.definition.variable.tsql
--             ^^^^^^^^^^^^^^^ meta.table-name.sql
--                             ^^^^^ keyword.other.dml.sql
--                                   ^^ meta.column-name.sql
--                                      ^^ keyword.operator.comparison.sql
--                                         ^^^^^^^^ keyword.operator.comparison.sql
--                                                  ^^^^ keyword.operator.comparison.sql
--                                                       ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                         ^ punctuation.terminator.statement.sql
-- DROP TABLE IF EXISTS <temporary table name> ;
DROP TABLE IF EXISTS #SampleTempTable;
-- <- meta.statement.drop.sql keyword.other.verb.ddl.sql - meta.table
--^^^ meta.statement.drop.sql - meta.table
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql meta.table.sql
--                                   ^ - meta.statement
--^^ keyword.other.verb.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^ meta.table-name.sql punctuation.definition.variable.tsql
--                    ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                   ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql

-- SELECT * FROM <table name> FOR SYSTEM_TIME AS OF <date time> <table alias>
SELECT * FROM table FOR SYSTEM_TIME AS OF 131512 alias
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.table-name.sql
--                  ^^^ keyword.other.dml.sql
--                      ^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^ keyword.operator.assignment.as.sql
--                                     ^^ keyword.operator.comparison.sql
--                                        ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                               ^^^^^ meta.alias.table.sql

-- SELECT * FROM <table name> FOR SYSTEM_TIME CONTAINED IN ( <start date time> , <end date time> )
--   <table alias>
SELECT * FROM table FOR SYSTEM_TIME CONTAINED IN (131512, 231) alias
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.table-name.sql
--                  ^^^ keyword.other.dml.sql
--                      ^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^^^^^^^^ keyword.operator.comparison.tsql
--                                            ^^ keyword.operator.comparison.tsql
--                                               ^ punctuation.section.group.begin.sql
--                                                ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.separator.sequence.sql
--                                                        ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                           ^ punctuation.section.group.end.sql
--                                                             ^^^^^ meta.alias.table.sql
--

-- SELECT <select list> , <column name> . <method name> ( <expression> , <expression> ) AS ... , ...
--   FROM <table name> <table alias> CROSS APPLY <column name> . nodes ( '<xpath>' ) AS
--   <table alias> ( ... )
SELECT e.BusinessEntityID, e.NationalIDNumber, e.OrganizationNode, e.JobTitle,
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                       ^ punctuation.separator.sequence.sql
--                         ^ meta.column-name.sql
--                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                           ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^ meta.column-name.sql
--                                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                               ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                               ^ punctuation.separator.sequence.sql
--                                                                 ^ meta.column-name.sql
--                                                                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                   ^^^^^^^^ meta.column-name.sql
--                                                                           ^ punctuation.separator.sequence.sql
    X.Y.value('(BankName)[1]', 'VARCHAR(20)') as BankName,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^^ meta.function-call variable.function
--   ^ punctuation.accessor.dot
--     ^ punctuation.accessor.dot
--           ^ punctuation.section.arguments.begin.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^ meta.string.sql string.quoted.single.sql
--              ^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                           ^ punctuation.separator.arguments.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                     ^ meta.string.sql string.quoted.single.sql
--                                      ^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.section.arguments.end.sql
--                                            ^^ keyword.operator.assignment.as.sql
--                                               ^^^^^^^^ meta.alias.column.sql
--                                                       ^ punctuation.separator.sequence.sql
    X.Y.value('(AnnualRevenue)[1]', 'VARCHAR(20)') as AnnualRevenue,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^ variable.function.tsql
--   ^ variable.function.tsql punctuation.accessor.dot.sql
--    ^ variable.function.tsql
--     ^ variable.function.tsql punctuation.accessor.dot.sql
--      ^^^^^ variable.function.tsql
--           ^ punctuation.section.arguments.begin.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^ meta.string.sql string.quoted.single.sql
--              ^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.separator.arguments.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql
--                                           ^^^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                               ^ punctuation.section.arguments.end.sql
--                                                 ^^ keyword.operator.assignment.as.sql
--                                                    ^^^^^^^^^^^^^ meta.alias.column.sql
--                                                                 ^ punctuation.separator.sequence.sql
    X.Y.value('(BusinessType)[1]', 'VARCHAR(256)') as BusinessType,
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^ variable.function.tsql
--   ^ variable.function.tsql punctuation.accessor.dot.sql
--    ^ variable.function.tsql
--     ^ variable.function.tsql punctuation.accessor.dot.sql
--      ^^^^^ variable.function.tsql
--           ^ punctuation.section.arguments.begin.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^ meta.string.sql string.quoted.single.sql
--              ^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.separator.arguments.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                  ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql
--                                          ^^^^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                               ^ punctuation.section.arguments.end.sql
--                                                 ^^ keyword.operator.assignment.as.sql
--                                                    ^^^^^^^^^^^^ meta.alias.column.sql
--                                                                ^ punctuation.separator.sequence.sql
    X.Y.value('(Specialty)[1]', 'VARCHAR(128)') as Specialty
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^ variable.function.tsql
--   ^ variable.function.tsql punctuation.accessor.dot.sql
--    ^ variable.function.tsql
--     ^ variable.function.tsql punctuation.accessor.dot.sql
--      ^^^^^ variable.function.tsql
--           ^ punctuation.section.arguments.begin.sql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^ meta.string.sql string.quoted.single.sql
--              ^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                            ^ punctuation.separator.arguments.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                               ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql
--                                       ^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.section.arguments.end.sql
--                                              ^^ keyword.operator.assignment.as.sql
--                                                 ^^^^^^^^^ meta.alias.column.sql
FROM HumanResources.Employee e
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^ meta.table-name.sql
--                 ^ meta.table-name.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^ meta.table-name.sql
--                           ^ meta.alias.table.sql
CROSS APPLY e.emp_xml.nodes('EmployeeDetails/StoreDetail/Store') as X(Y)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^ support.function.sql
--           ^ support.function.sql punctuation.accessor.dot.sql
--            ^^^^^^^ support.function.sql
--                   ^ support.function.sql punctuation.accessor.dot.sql
--                    ^^^^^ support.function.sql
--                         ^ punctuation.section.arguments.begin.sql
--                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                           ^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                          ^ meta.string.sql string.quoted.single.sql
--                                           ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                      ^ meta.string.sql string.quoted.single.sql
--                                                       ^^^^^ meta.string.sql string.quoted.single.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                             ^ punctuation.section.arguments.end.sql
--                                                               ^^ keyword.operator.assignment.as.sql
--                                                                  ^ meta.alias.table.sql
--                                                                   ^ punctuation.section.group.begin.sql
--                                                                    ^ meta.column-name.sql
--                                                                     ^ punctuation.section.group.end.sql

-- SELECT * FROM <table name> WITH ( <table hint> ) JOIN <table name> ON <search condition>
--   FOR XML AUTO
SELECT * FROM t WITH (NOLOCK) JOIN u ON t.id = u.id FOR XML AUTO
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--              ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^ constant.language.with.tsql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                   ^^ keyword.control.conditional.sql
--                                      ^ meta.column-name.sql
--                                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                        ^^ meta.column-name.sql
--                                           ^ keyword.operator.comparison.sql
--                                             ^ meta.column-name.sql
--                                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                               ^^ meta.column-name.sql
--                                                  ^^^ keyword.other.dml.sql
--                                                      ^^^ keyword.other.dml.tsql
--                                                          ^^^^ storage.modifier.tsql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- SELECT <local variable> = <expression>
SELECT @x = 1
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.verb.dml.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^ variable.other.readwrite.sql
--        ^ keyword.operator.comparison.sql
--          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
-- SET <local variable> = <expression>
SET @y = 2
-- <- meta.statement.set.sql keyword.other.verb.session.sql - meta.statement.select
--^^^^^^^^ meta.statement.set.sql - meta.statement.select
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^ variable.other.readwrite.sql
--     ^ keyword.operator.assignment.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- SELECT * FROM <table name> CROSS APPLY ( <query> ) AS <table alias>
SELECT * FROM t CROSS APPLY (SELECT TOP 1 * FROM u WHERE u.id = t.id) AS a
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.statement.select.sql
--                                                                  ^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^ keyword.other.dml.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^^^^^ keyword.other.verb.dml.sql
--                                  ^^^ keyword.other.dml.tsql
--                                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^ constant.other.wildcard.asterisk.sql
--                                          ^^^^ keyword.other.dml.sql
--                                               ^ meta.table-name.sql
--                                                 ^^^^^ keyword.other.dml.sql
--                                                       ^ meta.column-name.sql
--                                                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                         ^^ meta.column-name.sql
--                                                            ^ keyword.operator.comparison.sql
--                                                              ^ meta.column-name.sql
--                                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                ^^ meta.column-name.sql
--                                                                  ^ punctuation.section.group.end.sql
--                                                                    ^^ keyword.operator.assignment.as.sql
--                                                                       ^ meta.alias.table.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- SELECT * FROM <table name> WITH ( <table hint> ) WHERE <column name> IN ( <query> )
SELECT * FROM t WITH (NOLOCK) WHERE a IN (SELECT a FROM u WITH (NOLOCK))
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--              ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                           ^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--                                        ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select meta.statement.select
--                                                        ^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                                     ^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^ constant.language.with.tsql
--                          ^ punctuation.section.group.end.sql
--                            ^^^^^ keyword.other.dml.sql
--                                  ^ meta.column-name.sql
--                                    ^^ keyword.operator.comparison.sql
--                                       ^ punctuation.section.group.begin.sql
--                                        ^^^^^^ keyword.other.verb.dml.sql
--                                               ^ meta.column-name.sql
--                                                 ^^^^ keyword.other.dml.sql
--                                                      ^ meta.table-name.sql
--                                                        ^^^^ keyword.other.dml.sql
--                                                             ^ punctuation.section.group.begin.sql
--                                                              ^^^^^^ constant.language.with.tsql
--                                                                    ^ punctuation.section.group.end.sql
--                                                                     ^ punctuation.section.group.end.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- SELECT TRIM ( ... ) , SUBSTRING ( ... ) , <column name> AS <delimited identifier> , ... FROM
--   <table name>
--   WITH ( <table hint> ) WHERE <column name> BETWEEN <expression> AND <expression>
SELECT TRIM(' x '), SUBSTRING(a, 1, 2), a AS [unknown], [array] FROM t WITH (NOLOCK) WHERE a BETWEEN 1 AND 2
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                                                     ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^ meta.string.sql string.quoted.single.sql
--              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--               ^ punctuation.section.arguments.end.sql
--                ^ punctuation.separator.sequence.sql
--                  ^^^^^^^^^ support.function.sql
--                           ^ punctuation.section.arguments.begin.sql
--                            ^ meta.column-name.sql
--                             ^ punctuation.separator.arguments.sql
--                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                ^ punctuation.separator.arguments.sql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                   ^ punctuation.section.arguments.end.sql
--                                    ^ punctuation.separator.sequence.sql
--                                      ^ meta.column-name.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                                            ^^^^^^^ meta.alias.column.sql
--                                                   ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                                                    ^ punctuation.separator.sequence.sql
--                                                      ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                                       ^^^^^ meta.column-name.sql
--                                                            ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                                              ^^^^ keyword.other.dml.sql
--                                                                   ^ meta.table-name.sql
--                                                                     ^^^^ keyword.other.dml.sql
--                                                                          ^ punctuation.section.group.begin.sql
--                                                                           ^^^^^^ constant.language.with.tsql
--                                                                                 ^ punctuation.section.group.end.sql
--                                                                                   ^^^^^ keyword.other.dml.sql
--                                                                                         ^ meta.column-name.sql
--                                                                                           ^^^^^^^ keyword.operator.comparison.sql
--                                                                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                     ^^^ keyword.operator.comparison.sql
--                                                                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql

-- SELECT * FROM <table name> TABLESAMPLE ( <sample number> PERCENT )
SELECT * FROM t TABLESAMPLE (10 PERCENT)
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^^^^^ keyword.other.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^^^^^^^ constant.language.sql
--                                     ^ punctuation.section.group.end.sql

-- SELECT * FROM OPENJSON ( <json expression> ) WITH ( <column name> <type> <column path> )
--   AS <table alias> ;
SELECT * FROM OPENJSON(@json) WITH (id int '$.id') AS j;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                            ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                 ^^^^ meta.statement.select.sql - meta.clause.with
--                                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^ meta.function-call.sql support.function.tsql
--                    ^ punctuation.section.arguments.begin.sql
--                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                      ^^^^ variable.other.readwrite.sql
--                          ^ punctuation.section.arguments.end.sql
--                            ^^^^ keyword.other.tsql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^^ meta.column-name.sql variable.other.member.declaration.sql
--                                     ^^^ storage.type.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                          ^^^^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                               ^ punctuation.section.group.end.sql
--                                                 ^^ keyword.operator.assignment.as.sql
--                                                    ^ meta.alias.table.sql
--                                                     ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM STRING_SPLIT ( <string> , <separator> ) AS <table alias> ;
SELECT value FROM STRING_SPLIT('a,b', ',') AS s;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^ meta.column-name.sql
--           ^^^^ keyword.other.dml.sql
--                ^^^^^^^^^^^^ meta.function-call.sql support.function.tsql
--                            ^ punctuation.section.arguments.begin.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                              ^^^ meta.string.sql string.quoted.single.sql
--                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                  ^ punctuation.separator.arguments.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                       ^ punctuation.section.arguments.end.sql
--                                         ^^ keyword.operator.assignment.as.sql
--                                            ^ meta.alias.table.sql
--                                             ^ punctuation.terminator.statement.sql

-- SELECT <column name> FROM GENERATE_SERIES ( <start> , <stop> ) <table alias> ;
SELECT value FROM GENERATE_SERIES(1, 10) g;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^ meta.column-name.sql
--           ^^^^ keyword.other.dml.sql
--                ^^^^^^^^^^^^^^^ meta.function-call.sql support.function.tsql
--                               ^ punctuation.section.arguments.begin.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.separator.arguments.sql
--                                   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                     ^ punctuation.section.arguments.end.sql
--                                       ^ meta.alias.table.sql
--                                        ^ punctuation.terminator.statement.sql

-- SELECT TOP ( <expression> ) PERCENT <select list> FROM <table name> ;
SELECT TOP (10) PERCENT a FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^ punctuation.section.group.begin.sql
--          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.section.group.end.sql
--              ^^^^^^^ keyword.other.dml.tsql
--                      ^ meta.column-name.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql
--                              ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> FOR XML PATH ;
SELECT a FROM t FOR XML PATH;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^ keyword.other.dml.tsql
--                      ^^^^ storage.modifier.tsql
--                          ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> FOR SYSTEM_TIME FROM <start date time> TO <end date time>
--   AS <table alias> ;
SELECT * FROM t FOR SYSTEM_TIME FROM '2020-01-01' TO '2021-01-01' AS h;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                    ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^^ keyword.other.dml.sql
--                              ^^^^ keyword.operator.comparison.sql
--                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                    ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                ^^ keyword.operator.comparison.sql
--                                                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                    ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                ^^ keyword.operator.assignment.as.sql
--                                                                   ^ meta.alias.table.sql
--                                                                    ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> FOR SYSTEM_TIME BETWEEN <start date time> AND <end date time>
--   AS <table alias> ;
SELECT * FROM t FOR SYSTEM_TIME BETWEEN '2020-01-01' AND '2021-01-01' AS h;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^^ keyword.other.dml.sql
--                              ^^^^^^^ keyword.operator.comparison.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                   ^^^ keyword.operator.comparison.sql
--                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                        ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                    ^^ keyword.operator.assignment.as.sql
--                                                                       ^ meta.alias.table.sql
--                                                                        ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> WITH ( FORCESEEK ) ;
SELECT * FROM t WITH (FORCESEEK);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
--              ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^^^^ constant.language.with.tsql
--                             ^ punctuation.section.group.end.sql
--                              ^ punctuation.terminator.statement.sql

-- SELECT * FROM <openquery function> AS <table alias> ;
SELECT * FROM OPENQUERY(srv, 'SELECT 1') AS q;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^ support.function.tsql
--                     ^ punctuation.section.arguments.begin.sql
--                      ^^^ meta.column-name.sql
--                         ^ punctuation.separator.arguments.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^^^^^^ meta.string.sql string.quoted.single.sql
--                                   ^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.section.arguments.end.sql
--                                       ^^ keyword.operator.assignment.as.sql
--                                          ^ meta.alias.table.sql
--                                           ^ punctuation.terminator.statement.sql

-- SELECT * FROM CONTAINSTABLE ( <table> , * , '<contains search condition>' ) AS <table alias> ;
SELECT * FROM CONTAINSTABLE(t, *, 'x') AS k;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^ support.function.tsql
--                         ^ punctuation.section.arguments.begin.sql
--                          ^ meta.column-name.sql
--                           ^ punctuation.separator.arguments.sql
--                             ^ constant.other.wildcard.asterisk.sql
--                              ^ punctuation.separator.arguments.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^ meta.string.sql string.quoted.single.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^ punctuation.section.arguments.end.sql
--                                     ^^ keyword.operator.assignment.as.sql
--                                        ^ meta.alias.table.sql
--                                         ^ punctuation.terminator.statement.sql

-- SELECT * FROM FREETEXTTABLE ( <table> , ( <column list> ) , '<freetext string>' )
--   AS <table alias> ;
SELECT * FROM FREETEXTTABLE(t, (a, b), 'x') AS k;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^ support.function.tsql
--                         ^ punctuation.section.arguments.begin.sql
--                          ^ meta.column-name.sql
--                           ^ punctuation.separator.arguments.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^ meta.column-name.sql
--                               ^ punctuation.separator.sequence.sql
--                                 ^ meta.column-name.sql
--                                  ^ punctuation.section.group.end.sql
--                                   ^ punctuation.separator.arguments.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^ meta.string.sql string.quoted.single.sql
--                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^ punctuation.section.arguments.end.sql
--                                          ^^ keyword.operator.assignment.as.sql
--                                             ^ meta.alias.table.sql
--                                              ^ punctuation.terminator.statement.sql

-- SELECT * FROM STRING_SPLIT ( <string> , <separator> , <enable ordinal> ) ;
SELECT * FROM STRING_SPLIT('a,b', ',', 1);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^ support.function.tsql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^^^ meta.string.sql string.quoted.single.sql
--                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                              ^ punctuation.separator.arguments.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^ meta.string.sql string.quoted.single.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^ punctuation.separator.arguments.sql
--                                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^ punctuation.section.arguments.end.sql
--                                       ^ punctuation.terminator.statement.sql

-- SELECT * FROM GENERATE_SERIES ( <start> , <stop> , <step> ) ;
SELECT * FROM GENERATE_SERIES(1, 10, 2);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^^^ support.function.tsql
--                           ^ punctuation.section.arguments.begin.sql
--                            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.arguments.sql
--                               ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.separator.arguments.sql
--                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^ punctuation.section.arguments.end.sql
--                                     ^ punctuation.terminator.statement.sql

-- SELECT * FROM OPENJSON ( <json expression> , <path> ) ;
SELECT * FROM OPENJSON(@json, '$.a');
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^ support.function.tsql
--                    ^ punctuation.section.arguments.begin.sql
--                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                      ^^^^ variable.other.readwrite.sql
--                          ^ punctuation.separator.arguments.sql
--                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                             ^^^ meta.string.sql string.quoted.single.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                 ^ punctuation.section.arguments.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> CROSS APPLY OPENJSON ( <json expression> ) AS <table alias> ;
SELECT * FROM t CROSS APPLY OPENJSON(t.j) AS o;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^ keyword.other.dml.sql
--                    ^^^^^ keyword.other.dml.sql
--                          ^^^^^^^^ support.function.tsql
--                                  ^ punctuation.section.arguments.begin.sql
--                                   ^ meta.column-name.sql
--                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                     ^ meta.column-name.sql
--                                      ^ punctuation.section.arguments.end.sql
--                                        ^^ keyword.operator.assignment.as.sql
--                                           ^ meta.alias.table.sql
--                                            ^ punctuation.terminator.statement.sql

-- SELECT * FROM <multipart name>: <server name> . <database name> . <schema name> . <object name> ;
SELECT * FROM srv.db.dbo.t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^ meta.table-name.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^^ meta.table-name.sql
--                  ^ meta.table-name.sql punctuation.accessor.dot.sql
--                   ^^^ meta.table-name.sql
--                      ^ meta.table-name.sql punctuation.accessor.dot.sql
--                       ^ meta.table-name.sql
--                        ^ punctuation.terminator.statement.sql

-- SELECT * FROM <multipart name>: <server name> . . . <object name> ;
SELECT * FROM srv...t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^ meta.table-name.sql
--               ^^^ meta.table-name.sql punctuation.accessor.dot.sql
--                  ^ meta.table-name.sql
--                   ^ punctuation.terminator.statement.sql

-- SELECT <global variable> , <global variable> ;
SELECT @@ROWCOUNT, @@VERSION;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                          ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^ support.variable.global.sql punctuation.definition.variable.sql
--       ^^^^^^^^ support.variable.global.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^ support.variable.global.sql punctuation.definition.variable.sql
--                   ^^^^^^^ support.variable.global.sql
--                          ^ punctuation.terminator.statement.sql

-- SELECT DATEADD ( <datepart> , <number> , <getdate function> ) ,
--   DATEDIFF ( <datepart> , <expression> , <expression> ) FROM <table name> ;
SELECT DATEADD(month, 1, GETDATE()), DATEDIFF(dd, a, b) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^^^^^ constant.language.tsql
--                  ^ punctuation.separator.arguments.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.arguments.sql
--                       ^^^^^^^ support.function.scalar.sql
--                              ^ punctuation.section.arguments.begin.sql
--                               ^ punctuation.section.arguments.end.sql
--                                ^ punctuation.section.arguments.end.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^^^ support.function.sql
--                                           ^ punctuation.section.arguments.begin.sql
--                                            ^^ constant.language.tsql
--                                              ^ punctuation.separator.arguments.sql
--                                                ^ meta.column-name.sql
--                                                 ^ punctuation.separator.arguments.sql
--                                                   ^ meta.column-name.sql
--                                                    ^ punctuation.section.arguments.end.sql
--                                                      ^^^^ keyword.other.dml.sql
--                                                           ^ meta.table-name.sql
--                                                            ^ punctuation.terminator.statement.sql

-- SELECT CONVERT ( <data type> ( <length> ) , <expression> , <style> ) ,
--   TRY_CONVERT ( <data type> , <expression> ) FROM <table name> ;
SELECT CONVERT(VARCHAR(10), GETDATE(), 120), TRY_CONVERT(INT, a) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                     ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^ support.function.scalar.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^^^^^^^ storage.type.sql
--                    ^ storage.type.sql punctuation.section.group.begin.tsql
--                     ^^ storage.type.sql constant.numeric.sql
--                       ^ storage.type.sql punctuation.section.group.end.tsql
--                        ^ punctuation.separator.arguments.sql
--                          ^^^^^^^ support.function.scalar.sql
--                                 ^ punctuation.section.arguments.begin.sql
--                                  ^ punctuation.section.arguments.end.sql
--                                   ^ punctuation.separator.arguments.sql
--                                     ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                        ^ punctuation.section.arguments.end.sql
--                                         ^ punctuation.separator.sequence.sql
--                                           ^^^^^^^^^^^ support.function.sql
--                                                      ^ punctuation.section.arguments.begin.sql
--                                                       ^^^ storage.type.sql
--                                                          ^ punctuation.separator.arguments.sql
--                                                            ^ meta.column-name.sql
--                                                             ^ punctuation.section.arguments.end.sql
--                                                               ^^^^ keyword.other.dml.sql
--                                                                    ^ meta.table-name.sql
--                                                                     ^ punctuation.terminator.statement.sql

-- SELECT SUM ( <expression> ) OVER ( <partition by clause> <order by clause>
--   ROWS BETWEEN <window frame preceding> AND <window frame following> ) FROM <table name> ;
SELECT SUM(a) OVER (PARTITION BY b ORDER BY c ROWS BETWEEN 2 PRECEDING AND 1 FOLLOWING) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ support.function.aggregate.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^ meta.column-name.sql
--          ^ punctuation.section.arguments.end.sql
--            ^^^^ keyword.other.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^^^^^^^ keyword.other.sql
--                            ^^ keyword.other.sql
--                               ^ meta.column-name.sql
--                                 ^^^^^ keyword.other.sql
--                                       ^^ keyword.other.sql
--                                          ^ meta.column-name.sql
--                                            ^^^^ keyword.other.sql
--                                                 ^^^^^^^ keyword.other.sql
--                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                           ^^^^^^^^^ keyword.other.sql
--                                                                     ^^^ keyword.operator.logical.sql
--                                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                           ^^^^^^^^^ keyword.other.sql
--                                                                                    ^ punctuation.section.group.end.sql
--                                                                                      ^^^^ keyword.other.dml.sql
--                                                                                           ^ meta.table-name.sql
--                                                                                            ^ punctuation.terminator.statement.sql

-- SELECT NEXT VALUE FOR <schema name> . <sequence name> OVER ( <over order by clause> )
--   FROM <table name> ;
SELECT NEXT VALUE FOR dbo.s OVER (ORDER BY a) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^ keyword.other.sql
--          ^^^^^ keyword.other.sql
--                ^^^ keyword.other.sql
--                    ^^^ meta.other-name.sql
--                       ^ meta.other-name.sql punctuation.accessor.dot.sql
--                        ^ meta.other-name.sql
--                          ^^^^ keyword.other.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^^^^^ keyword.other.sql
--                                      ^^ keyword.other.sql
--                                         ^ meta.column-name.sql
--                                          ^ punctuation.section.group.end.sql
--                                            ^^^^ keyword.other.dml.sql
--                                                 ^ meta.table-name.sql
--                                                  ^ punctuation.terminator.statement.sql

-- SELECT TOP ( <expression> ) PERCENT WITH TIES <select list> FROM <table name>
--   ORDER BY <column name> ;
SELECT TOP (10) PERCENT WITH TIES a FROM t ORDER BY a;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                      ^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                               ^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                                   ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^ punctuation.section.group.begin.sql
--          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.section.group.end.sql
--              ^^^^^^^ keyword.other.dml.tsql
--                      ^^^^ keyword.other.dml.sql
--                           ^^^^ storage.modifier.sql
--                                ^ meta.column-name.sql
--                                  ^^^^ keyword.other.dml.sql
--                                       ^ meta.table-name.sql
--                                         ^^^^^ keyword.other.dml.sql
--                                               ^^ keyword.other.dml.sql
--                                                  ^ meta.column-name.sql
--                                                   ^ punctuation.terminator.statement.sql
-- SELECT TOP ( <expression> ) PERCENT WITH TIES <select list> FROM <table name>
SELECT
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
    TOP
-- <- meta.statement.select.sql
--^^^^^ meta.statement.select.sql
--  ^^^ keyword.other.dml.tsql
    (10)
-- <- meta.statement.select.sql
--^^^^^^ meta.statement.select.sql
--  ^ punctuation.section.group.begin.sql
--   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--     ^ punctuation.section.group.end.sql
    PERCENT
-- <- meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^ keyword.other.dml.tsql
    WITH
-- <- meta.statement.select.sql - meta.clause.with
--^^ meta.statement.select.sql - meta.clause.with
--  ^^^^ meta.statement.select.sql meta.clause.with.sql
--  ^^^^ keyword.other.dml.sql
    TIES
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^ meta.statement.select.sql meta.clause.with.sql
--  ^^^^ storage.modifier.sql
    a FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^ meta.statement.select.sql
--          ^ - meta.statement
--  ^ meta.column-name.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql
--          ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> FOR BROWSE ;
SELECT a FROM t FOR BROWSE;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^ keyword.other.dml.tsql
--                        ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> FOR JSON PATH , ROOT ( '<root name>' )
--   , INCLUDE_NULL_VALUES , WITHOUT_ARRAY_WRAPPER ;
SELECT a FROM t FOR JSON PATH, ROOT('r'), INCLUDE_NULL_VALUES, WITHOUT_ARRAY_WRAPPER;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^ keyword.other.dml.tsql
--                       ^^^^ storage.modifier.tsql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^ storage.modifier.tsql
--                                 ^ punctuation.section.group.begin.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.section.group.end.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^^^^^^^^^^^^^^ storage.modifier.tsql
--                                                           ^ punctuation.separator.sequence.sql
--                                                             ^^^^^^^^^^^^^^^^^^^^^ storage.modifier.tsql
--                                                                                  ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> FOR JSON AUTO ;
SELECT a FROM t FOR JSON AUTO;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^ keyword.other.dml.tsql
--                       ^^^^ storage.modifier.tsql
--                           ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> FOR XML EXPLICIT , BINARY BASE64 , TYPE
--   , XMLDATA , ELEMENTS ABSENT ;
SELECT a FROM t FOR XML EXPLICIT, BINARY BASE64, TYPE, XMLDATA, ELEMENTS ABSENT;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                             ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^ keyword.other.dml.tsql
--                      ^^^^^^^^ storage.modifier.tsql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^^ storage.modifier.tsql
--                                       ^^^^^^ storage.modifier.tsql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^ storage.modifier.tsql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^^^^^^^ storage.modifier.tsql
--                                                            ^ punctuation.separator.sequence.sql
--                                                              ^^^^^^^^ storage.modifier.tsql
--                                                                       ^^^^^^ storage.modifier.tsql
--                                                                             ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> FOR XML AUTO
SELECT a FROM t
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
    FOR
-- <- meta.statement.select.sql
--^^^^^ meta.statement.select.sql
--  ^^^ keyword.other.tsql
    XML
-- <- meta.statement.select.sql
--^^^^^ meta.statement.select.sql
--  ^^^ keyword.other.dml.tsql
    AUTO;
-- <- meta.statement.select.sql
--^^^^^^ meta.statement.select.sql
--      ^ - meta.statement
--  ^^^^ storage.modifier.tsql
--      ^ punctuation.terminator.statement.sql
-- SELECT <select list> INTO <new table> ON <filegroup> FROM <table name> ;
SELECT a INTO t2 ON [PRIMARY] FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.tsql
--            ^^ meta.table-name.sql
--               ^^ keyword.other.tsql
--                  ^ meta.filegroup-name.tsql punctuation.definition.identifier.begin.sql
--                   ^^^^^^^ meta.filegroup-name.tsql
--                          ^ meta.filegroup-name.tsql punctuation.definition.identifier.end.sql
--                            ^^^^ keyword.other.dml.sql
--                                 ^ meta.table-name.sql
--                                  ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM CHANGETABLE ( CHANGES <table name> , <last sync version> )
--   AS <table alias> ;
SELECT a FROM CHANGETABLE(CHANGES t, @v) AS c;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^ support.function.tsql
--                       ^ punctuation.section.arguments.begin.sql
--                        ^^^^^^^ keyword.other.tsql
--                                ^ meta.column-name.sql
--                                 ^ punctuation.separator.arguments.sql
--                                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                    ^ variable.other.readwrite.sql
--                                     ^ punctuation.section.arguments.end.sql
--                                       ^^ keyword.operator.assignment.as.sql
--                                          ^ meta.alias.table.sql
--                                           ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM CONTAINSTABLE ( <table> , <column name>
--   , '<contains search condition>' , LANGUAGE <language term> ) AS <table alias> ;
SELECT a FROM CONTAINSTABLE(t, a, 'x', LANGUAGE 1033) AS c;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                        ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^^^^ support.function.tsql
--                         ^ punctuation.section.arguments.begin.sql
--                          ^ meta.column-name.sql
--                           ^ punctuation.separator.arguments.sql
--                             ^ meta.column-name.sql
--                              ^ punctuation.separator.arguments.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^ meta.string.sql string.quoted.single.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                   ^ punctuation.separator.arguments.sql
--                                     ^^^^^^^^ keyword.other.tsql
--                                              ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.section.arguments.end.sql
--                                                    ^^ keyword.operator.assignment.as.sql
--                                                       ^ meta.alias.table.sql
--                                                        ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM PREDICT ( MODEL = <model variable> , DATA = <object>
--   AS <table alias> ) WITH ( <result set definition> ) AS <table alias> ;
SELECT a FROM PREDICT(MODEL = @m, DATA = t AS d) WITH (s FLOAT) AS p;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                               ^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                              ^^^^ meta.statement.select.sql - meta.clause.with
--                                                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^ support.function.tsql
--                   ^ punctuation.section.arguments.begin.sql
--                    ^^^^^ keyword.other.tsql
--                          ^ keyword.operator.assignment.sql
--                            ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                             ^ variable.other.readwrite.sql
--                              ^ punctuation.separator.arguments.sql
--                                ^^^^ keyword.other.tsql
--                                     ^ keyword.operator.assignment.sql
--                                       ^ meta.column-name.sql
--                                         ^^ keyword.operator.assignment.as.sql
--                                            ^ meta.alias.column.sql
--                                             ^ punctuation.section.arguments.end.sql
--                                               ^^^^ keyword.other.tsql
--                                                    ^ punctuation.section.group.begin.sql
--                                                     ^ meta.column-name.sql variable.other.member.declaration.sql
--                                                       ^^^^^ storage.type.sql
--                                                            ^ punctuation.section.group.end.sql
--                                                              ^^ keyword.operator.assignment.as.sql
--                                                                 ^ meta.alias.table.sql
--                                                                  ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM OPENJSON ( <json expression> ) WITH ( <column name> <type>
--   <column path> , <column name> <type> <column path> AS JSON ) ;
SELECT a FROM OPENJSON(@j) WITH (a INT '$.a', b NVARCHAR(MAX) '$.b' AS JSON);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                                          ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^ support.function.tsql
--                    ^ punctuation.section.arguments.begin.sql
--                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                      ^ variable.other.readwrite.sql
--                       ^ punctuation.section.arguments.end.sql
--                         ^^^^ keyword.other.tsql
--                              ^ punctuation.section.group.begin.sql
--                               ^ meta.column-name.sql variable.other.member.declaration.sql
--                                 ^^^ storage.type.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                      ^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.separator.sequence.sql
--                                            ^ meta.column-name.sql variable.other.member.declaration.sql
--                                              ^^^^^^^^ storage.type.sql
--                                                      ^ storage.type.sql punctuation.section.group.begin.tsql
--                                                       ^^^ storage.type.sql constant.language.max.sql
--                                                          ^ storage.type.sql punctuation.section.group.end.tsql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                             ^^^ meta.string.sql string.quoted.single.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                  ^^ keyword.operator.assignment.as.sql
--                                                                     ^^^^ support.type.json.sql
--                                                                         ^ punctuation.section.group.end.sql
--                                                                          ^ punctuation.terminator.statement.sql
-- SELECT TRY_CAST ( <expression> AS <data type> ) FROM <table name> ;
SELECT TRY_CAST(a AS INT) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                              ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^ support.function.sql
--             ^ punctuation.section.arguments.begin.sql
--              ^ meta.column-name.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^ storage.type.sql
--                      ^ punctuation.section.arguments.end.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql
--                              ^ punctuation.terminator.statement.sql
-- SELECT <aggregate function> OVER ( ORDER BY <column name> ROWS UNBOUNDED PRECEDING )
--   FROM <table name> ;
SELECT SUM(a) OVER (ORDER BY c ROWS UNBOUNDED PRECEDING) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                             ^ - meta.statement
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
--                                                     ^ punctuation.section.group.end.sql
--                                                       ^^^^ keyword.other.dml.sql
--                                                            ^ meta.table-name.sql
--                                                             ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> WITH ( NOLOCK , INDEX = ( <index value> ) ) ;
SELECT a FROM t WITH (NOLOCK, INDEX = (i));
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                        ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^^ constant.language.with.tsql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^ constant.language.with.tsql
--                                  ^ keyword.operator.assignment.tsql
--                                    ^ punctuation.section.group.begin.tsql
--                                     ^ meta.index-name.sql
--                                      ^ punctuation.section.group.end.tsql
--                                       ^ punctuation.section.group.end.sql
--                                        ^ punctuation.terminator.statement.sql

-- SELECT <select list> FROM <table name> CROSS APPLY <table valued function>
--   OUTER APPLY <table valued function>
SELECT a FROM t
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
    CROSS
-- <- meta.statement.select.sql
--^^^^^^^ meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
    APPLY f(t.a) AS x
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.accessor.dot.sql
--            ^ meta.column-name.sql
--             ^ punctuation.section.arguments.end.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.table.sql
    OUTER
-- <- meta.statement.select.sql
--^^^^^^^ meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
    APPLY g(t.b) AS y;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--  ^^^^^ keyword.other.dml.sql
--        ^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.accessor.dot.sql
--            ^ meta.column-name.sql
--             ^ punctuation.section.arguments.end.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.table.sql
--                   ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> TABLESAMPLE SYSTEM ( <sample number> PERCENT )
SELECT a FROM t
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
    TABLESAMPLE
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^^^^ keyword.other.sql
    SYSTEM
-- <- meta.statement.select.sql
--^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ keyword.other.sql
    (10 PERCENT);
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
--              ^ - meta.statement
--  ^ punctuation.section.group.begin.sql
--   ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^^^^^^^ constant.language.sql
--             ^ punctuation.section.group.end.sql
--              ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> FOR SYSTEM_TIME CONTAINED IN ( <start> , <end> )
SELECT a FROM t FOR SYSTEM_TIME
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^ keyword.other.dml.sql
--                  ^^^^^^^^^^^ keyword.other.dml.sql
    CONTAINED
-- <- meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^^ keyword.operator.comparison.tsql
    IN (1, 2);
-- <- meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.select.sql
--           ^ - meta.statement
--  ^^ keyword.operator.comparison.tsql
--     ^ punctuation.section.group.begin.sql
--      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--       ^ punctuation.separator.sequence.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ punctuation.section.group.end.sql
--           ^ punctuation.terminator.statement.sql
-- SELECT STRING_AGG ( <expression> , <separator> ) WITHIN GROUP ( ORDER BY <expression> )
--   FROM <table name>
SELECT STRING_AGG(a, ',')
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ support.function.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^ meta.column-name.sql
--                 ^ punctuation.separator.arguments.sql
--                   ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                      ^ punctuation.section.arguments.end.sql
    WITHIN
-- <- meta.statement.select.sql
--^^^^^^^^ meta.statement.select.sql
--  ^^^^^^ keyword.other.sql
    GROUP (ORDER BY a)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^ keyword.other.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^ keyword.other.dml.sql
--               ^^ keyword.other.dml.sql
--                  ^ meta.column-name.sql
--                   ^ punctuation.section.group.end.sql
    FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^ meta.statement.select.sql
--        ^ - meta.statement
--  ^^^^ keyword.other.dml.sql
--       ^ meta.table-name.sql
--        ^ punctuation.terminator.statement.sql
-- SELECT <input date> AT TIME ZONE <time zone value> FROM <table name>
SELECT d AT TIME
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^ storage.modifier.tsql
--          ^^^^ storage.modifier.tsql
    ZONE 'UTC' FROM t;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--  ^^^^ storage.modifier.tsql
--       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--        ^^^ meta.string.sql string.quoted.single.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--             ^^^^ keyword.other.dml.sql
--                  ^ meta.table-name.sql
--                   ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> WITH ( INDEX = ( <index value> ) , FORCESEEK )
SELECT a FROM t WITH (
-- <- meta.statement.select.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--              ^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.dml.sql
--                   ^ punctuation.section.group.begin.sql
    INDEX
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--  ^^^^^ constant.language.with.tsql
    = (i),
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--  ^ keyword.operator.assignment.tsql
--    ^ punctuation.section.group.begin.tsql
--     ^ meta.index-name.sql
--      ^ punctuation.section.group.end.tsql
--       ^ punctuation.separator.sequence.sql
    FORCESEEK);
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--            ^ - meta.statement - meta.clause.with
--  ^^^^^^^^^ constant.language.with.tsql
--           ^ punctuation.section.group.end.sql
--            ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> OPTION ( OPTIMIZE FOR UNKNOWN )
SELECT a FROM t OPTION (
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.tsql
--                     ^ punctuation.section.group.begin.sql
    OPTIMIZE
-- <- meta.statement.select.sql
--^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^^^^ keyword.other.tsql
    FOR
-- <- meta.statement.select.sql
--^^^^^ meta.statement.select.sql
--  ^^^ keyword.other.tsql
    UNKNOWN);
-- <- meta.statement.select.sql
--^^^^^^^^^^ meta.statement.select.sql
--          ^ - meta.statement
--  ^^^^^^^ keyword.other.tsql
--         ^ punctuation.section.group.end.sql
--          ^ punctuation.terminator.statement.sql
-- SELECT <select list> FROM <table name> OPTION ( OPTIMIZE FOR ( <local variable> UNKNOWN ) )
SELECT a FROM t OPTION (OPTIMIZE FOR (@a UNKNOWN));
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.tsql
--                     ^ punctuation.section.group.begin.sql
--                      ^^^^^^^^ keyword.other.tsql
--                               ^^^ keyword.other.tsql
--                                   ^ punctuation.section.group.begin.tsql
--                                    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                     ^ variable.other.readwrite.sql
--                                       ^^^^^^^ keyword.other.tsql
--                                              ^ punctuation.section.group.end.tsql
--                                               ^ punctuation.section.group.end.sql
--                                                ^ punctuation.terminator.statement.sql

-- SELECT $IDENTITY , $ROWGUID , $PARTITION . <partition function name> ( <expression> )
--   FROM <table name> ;
SELECT $IDENTITY, $ROWGUID, $PARTITION.pf(a) FROM t;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ variable.language.tsql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^^^^ variable.language.tsql
--                        ^ punctuation.separator.sequence.sql
--                          ^^^^^^^^^^ variable.language.tsql
--                                    ^ punctuation.accessor.dot.tsql
--                                     ^^ support.function.sql
--                                       ^ punctuation.section.arguments.begin.sql
--                                        ^ meta.column-name.sql
--                                         ^ punctuation.section.arguments.end.sql
--                                           ^^^^ keyword.other.dml.sql
--                                                ^ meta.table-name.sql
--                                                 ^ punctuation.terminator.statement.sql

-- SELECT * FROM <table name> AS <table alias> ( <table hint> ) ;
SELECT * FROM t AS a (NOLOCK);
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^ meta.alias.table.sql
--                   ^^^^^^^^ meta.group.tsql invalid.deprecated.table-hint-without-with.tsql
--                   ^ punctuation.section.group.begin.tsql
--                    ^^^^^^ constant.language.table-hint.tsql
--                          ^ punctuation.section.group.end.tsql
--                           ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SET statements
-- ----------------------------------------------------------------------------

-- SET <local variable> = '<string>'
SET @Path = 'X:\nowayout\'
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^ variable.other.readwrite
--        ^ keyword.operator
--          ^^^^^^^^^^^^^^ string.quoted.single - constant
--          ^ punctuation.definition.string.begin
--                       ^ punctuation.definition.string.end
--                        ^ - string

-- SET <local variable> = '<string>'
SET @Blah = 'He said, ''hello world''.'
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^ variable.other.readwrite.sql
--        ^ keyword.operator.assignment.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single
--                    ^^ constant.character.escape
--                                 ^^ constant.character.escape
--                                     ^ - string

-- SET <local variable> = CASE WHEN <search condition> THEN ... (incomplete CASE) ... END
--   (the outer CASE ends with the statement)
SET @Blah = CASE WHEN @x = 2 THEN 'Y' CASE WHEN @z = @x THEN 'N' ELSE NULL END
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^ meta.statement.set.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql meta.statement.conditional.case.sql
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^ variable.other.readwrite.sql
--        ^ keyword.operator.assignment.sql
--          ^^^^ keyword.control.conditional.case
--               ^^^^ keyword.control.conditional.when
--                    ^^ variable.other.readwrite
--                       ^ keyword.operator.comparison
--                         ^ meta.number.integer.decimal constant.numeric.value
--                           ^^^^ keyword.control.conditional.then
--                                ^^^ string.quoted.single
--                                    ^^^^ keyword.control.conditional.case
--                                         ^^^^ keyword.control.conditional.when
--                                              ^^ variable.other.readwrite
--                                                 ^ keyword.operator.comparison
--                                                   ^^ variable.other.readwrite
--                                                      ^^^^ keyword.control.conditional.then
--                                                           ^^^ string.quoted.single
--                                                               ^^^^ keyword.control.conditional.else
--                                                                    ^^^^ constant.language.null
--                                                                         ^^^ keyword.control.conditional.end
-- SET <local variable> = CASE <expression> WHEN <expression> THEN ... ELSE NULL END
SET @Blah = CASE @x WHEN 2 THEN 'Y' WHEN @z THEN 'N' ELSE NULL END
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^ meta.statement.set.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql meta.statement.conditional.case.sql
--                                                                ^ - meta.statement.conditional
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^ variable.other.readwrite.sql
--        ^ keyword.operator.assignment.sql
--          ^^^^ keyword.control.conditional.case
--               ^^ variable.other.readwrite
--                  ^^^^ keyword.control.conditional.when
--                       ^ meta.number.integer.decimal constant.numeric.value
--                         ^^^^ keyword.control.conditional.then
--                              ^^^ string.quoted.single
--                                  ^^^^ keyword.control.conditional.when
--                                       ^^ variable.other.readwrite
--                                          ^^^^ keyword.control.conditional.then
--                                               ^^^ string.quoted.single
--                                                   ^^^^ keyword.control.conditional.else
--                                                        ^^^^ constant.language.null
--                                                             ^^^ keyword.control.conditional.end

-- SET <local variable> = '<string>'
SET @path = 'C:\Backup\'
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^ variable.other.readwrite.sql
--        ^ keyword.operator.assignment.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--           ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql

-- SET <local variable> = '<string>'
SET @Message = 'Importing data from file...'
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^^^^ variable.other.readwrite.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                        ^^^^ meta.string.sql string.quoted.single.sql
--                             ^^^^ meta.string.sql string.quoted.single.sql
--                                  ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
-- RAISERROR ( <local variable> , <severity> , <state> ) WITH NOWAIT
RAISERROR (@Message, 0, 1) WITH NOWAIT
-- <- meta.statement.raiserror.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.raiserror.sql - meta.clause.with
--                         ^^^^^^^^^^^ meta.statement.raiserror.sql meta.clause.with.sql
-- ^^^^^^ meta.function-call support.function
--        ^ punctuation.section.arguments.begin.sql
--         ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--          ^^^^^^^ variable.other.readwrite.sql
--                 ^ punctuation.separator.arguments.sql
--                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                    ^ punctuation.separator.arguments.sql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.section.arguments.end.sql
--                         ^^^^ keyword.other
--                              ^^^^^^ constant.language.with.tsql

-- SET <local variable> = CAST ( <at time zone expression> AT TIME ZONE <time zone value>
--   AS <data type> )
SET @local_datetime = cast(t.created_date AT TIME ZONE 'UTC' AT TIME ZONE 'Central European Standard Time' as time)
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                  ^ keyword.operator.assignment.sql
--                    ^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.column-name.sql
--                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                           ^^^^^^^^^^^^ meta.column-name.sql
--                                        ^^ storage.modifier.tsql
--                                           ^^^^ storage.modifier.tsql
--                                                ^^^^ storage.modifier.tsql
--                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                      ^^^ meta.string.sql string.quoted.single.sql
--                                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                           ^^ storage.modifier.tsql
--                                                              ^^^^ storage.modifier.tsql
--                                                                   ^^^^ storage.modifier.tsql
--                                                                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                         ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                 ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                          ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                   ^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                                         ^^ keyword.operator.assignment.as.sql
--                                                                                                            ^^^^ storage.type.sql
--                                                                                                                ^ punctuation.section.arguments.end.sql

-- SET TRANSACTION ISOLATION LEVEL READ COMMITTED ;
set transaction isolation level read committed;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                            ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
--                        ^^^^^ keyword.other.luw.sql
--                              ^^^^ constant.language.transaction.sql
--                                   ^^^^^^^^^ constant.language.transaction.sql
--                                            ^ punctuation.terminator.statement.sql

-- SET DEADLOCK_PRIORITY <deadlock var> ;
SET DEADLOCK_PRIORITY @deadlock_var;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                 ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                    ^ punctuation.definition.variable.sql
--                     ^^^^^^^^^^^^ variable.other.readwrite.sql
--                                 ^ punctuation.terminator.statement.sql
-- SET DEADLOCK_PRIORITY NORMAL ;
SET DEADLOCK_PRIORITY NORMAL;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                          ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                    ^^^^^^ constant.language.tsql
--                          ^ punctuation.terminator.statement.sql
-- SET DEADLOCK_PRIORITY <numeric priority> ;
SET DEADLOCK_PRIORITY -10;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                    ^ keyword.operator.arithmetic.sql
--                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED ;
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

-- SET TRANSACTION ISOLATION LEVEL REPEATABLE READ ;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                             ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
--                        ^^^^^ keyword.other.luw.sql
--                              ^^^^^^^^^^ constant.language.transaction.sql
--                                         ^^^^ constant.language.transaction.sql
--                                             ^ punctuation.terminator.statement.sql

-- SET TRANSACTION ISOLATION LEVEL SNAPSHOT ;
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                      ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
--                        ^^^^^ keyword.other.luw.sql
--                              ^^^^^^^^ constant.language.transaction.tsql
--                                      ^ punctuation.terminator.statement.sql

-- SET TRANSACTION ISOLATION LEVEL SERIALIZABLE ;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                          ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
--              ^^^^^^^^^ keyword.other.luw.sql
--                        ^^^^^ keyword.other.luw.sql
--                              ^^^^^^^^^^^^ constant.language.transaction.sql
--                                          ^ punctuation.terminator.statement.sql

-- SET DEADLOCK_PRIORITY LOW ;
SET DEADLOCK_PRIORITY LOW;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                    ^^^ constant.language.tsql
--                       ^ punctuation.terminator.statement.sql

-- SET DEADLOCK_PRIORITY HIGH ;
SET DEADLOCK_PRIORITY HIGH;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                        ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                    ^^^^ constant.language.tsql
--                        ^ punctuation.terminator.statement.sql

-- SET IDENTITY_INSERT <table name> OFF ;
SET IDENTITY_INSERT dbo.t OFF;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                           ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                  ^^^ meta.table-name.sql
--                     ^ meta.table-name.sql punctuation.accessor.dot.sql
--                      ^ meta.table-name.sql
--                        ^^^ constant.language.boolean.sql
--                           ^ punctuation.terminator.statement.sql

-- SET <local variable> . <property name> = <expression> ;
SET @g.STSrid = 4326;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                  ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^ variable.other.readwrite.sql
--    ^ meta.column-name.sql punctuation.accessor.dot.sql
--     ^^^^^^ meta.column-name.sql
--            ^ keyword.operator.comparison.sql
--              ^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.terminator.statement.sql

-- SET <cursor variable> = CURSOR FOR <select statement> ;
SET @c = CURSOR FOR SELECT a FROM t;
-- <- meta.statement.set.sql keyword.other.verb.session.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.statement.select
--                  ^^^^^^^^^^^^^^^ meta.statement.set.sql meta.statement.select.sql
--                                 ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^ variable.other.readwrite.sql
--     ^ keyword.operator.assignment.sql
--       ^^^^^^ storage.type.cursor.sql
--              ^^^ keyword.other.sql
--                  ^^^^^^ keyword.other.verb.dml.sql
--                         ^ meta.column-name.sql
--                           ^^^^ keyword.other.dml.sql
--                                ^ meta.table-name.sql
--                                 ^ punctuation.terminator.statement.sql
SET @c = CURSOR SCROLL FOR SELECT a FROM t;
-- <- meta.statement.set.sql keyword.other.verb.session.sql - meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql - meta.statement.select
--                         ^^^^^^^^^^^^^^^ meta.statement.set.sql meta.statement.select.sql
--                                        ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^ variable.other.readwrite.sql
--     ^ keyword.operator.assignment.sql
--       ^^^^^^ storage.type.cursor.sql
--              ^^^^^^ storage.modifier.tsql
--                     ^^^ keyword.other.sql
--                         ^^^^^^ keyword.other.verb.dml.sql
--                                ^ meta.column-name.sql
--                                  ^^^^ keyword.other.dml.sql
--                                       ^ meta.table-name.sql
--                                        ^ punctuation.terminator.statement.sql

-- SET <local variable> &= <expression> ;
SET @a &= 1;
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^ meta.statement.set.sql
--         ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^ variable.other.readwrite.sql
--     ^^ keyword.operator.assignment.tsql
--        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^ punctuation.terminator.statement.sql

-- SET TRANSACTION ISOLATION LEVEL SNAPSHOT
SET TRANSACTION
-- <- meta.statement.set.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^ keyword.other.luw.sql
    ISOLATION
-- <- meta.statement.set.sql
--^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^ keyword.other.luw.sql
    LEVEL
-- <- meta.statement.set.sql
--^^^^^^^ meta.statement.set.sql
--  ^^^^^ keyword.other.luw.sql
    SNAPSHOT;
-- <- meta.statement.set.sql
--^^^^^^^^^^ meta.statement.set.sql
--          ^ - meta.statement
--  ^^^^^^^^ constant.language.transaction.tsql
--          ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SETUSER statements
-- ----------------------------------------------------------------------------

-- SETUSER '<user name>' WITH NORESET ;
SETUSER 'u' WITH NORESET;
-- <- meta.statement.setuser.sql keyword.other.verb.session.sql - meta.clause.with
--^^^^^^^^^^ meta.statement.setuser.sql - meta.clause.with
--          ^^^^^^^^^^^^ meta.statement.setuser.sql meta.clause.with.sql
--                      ^ - meta.statement - meta.clause.with
--^^^^^ keyword.other.verb.session.sql
--      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--       ^ meta.string.sql string.quoted.single.sql
--        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--          ^^^^ keyword.other.tsql
--               ^^^^^^^ constant.language.with.tsql
--                      ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- SHUTDOWN statements
-- ----------------------------------------------------------------------------

-- SHUTDOWN WITH NOWAIT ;
SHUTDOWN WITH NOWAIT;
-- <- meta.statement.shutdown.sql keyword.other.verb.admin.sql - meta.clause.with
--^^^^^^^ meta.statement.shutdown.sql - meta.clause.with
--       ^^^^^^^^^^^ meta.statement.shutdown.sql meta.clause.with.sql
--                  ^ - meta.statement - meta.clause.with
--^^^^^^ keyword.other.verb.admin.sql
--       ^^^^ keyword.other.tsql
--            ^^^^^^ constant.language.with.tsql
--                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- THROW statements
-- ----------------------------------------------------------------------------

-- THROW ;
THROW;
-- <-  keyword.control.flow.throw.tsql - meta.statement
--^^^^ - meta.statement
--^^^ keyword.control.flow.throw.tsql
--   ^ punctuation.terminator.statement.sql

-- THROW <error number> , <message> , <state> ;
THROW 51000, 'msg', 1;
-- <-  keyword.control.flow.throw.tsql - meta.statement
--^^^^^^^^^^^^^^^^^^^^ - meta.statement
--^^^ keyword.control.flow.throw.tsql
--    ^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^ punctuation.separator.sequence.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^^^ meta.string.sql string.quoted.single.sql
--               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                ^ punctuation.separator.sequence.sql
--                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                   ^ punctuation.terminator.statement.sql

-- THROW <local variable> , <local variable> , <local variable> ;
THROW @n, @m, @s;
-- <-  keyword.control.flow.throw.tsql - meta.statement
--^^^^^^^^^^^^^^^ - meta.statement
--^^^ keyword.control.flow.throw.tsql
--    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^ variable.other.readwrite.sql
--      ^ punctuation.separator.sequence.sql
--        ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--         ^ variable.other.readwrite.sql
--          ^ punctuation.separator.sequence.sql
--            ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--             ^ variable.other.readwrite.sql
--              ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- TRUNCATE statements
-- ----------------------------------------------------------------------------

-- TRUNCATE TABLE <table name> WITH ( PARTITIONS ( <partition number expression> , <range> ) ) ;
TRUNCATE TABLE t WITH (PARTITIONS (1, 3 TO 5));
-- <- meta.statement.truncate.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^ meta.statement.truncate.sql - meta.clause.with
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql meta.clause.with.sql
--                                            ^ - meta.statement - meta.clause.with
--^^^^^^ keyword.other.verb.dml.sql
--       ^^^^^ keyword.other.dml.sql
--             ^ meta.table-name.sql
--               ^^^^ keyword.other.dml.sql
--                    ^ punctuation.section.group.begin.sql
--                     ^^^^^^^^^^ constant.language.with.tsql
--                                ^ punctuation.section.group.begin.sql
--                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                      ^^ keyword.other.tsql
--                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^ punctuation.section.group.end.sql
--                                           ^ punctuation.section.group.end.sql
--                                            ^ punctuation.terminator.statement.sql

-- TRUNCATE TABLE <table name> WITH ( PARTITIONS ( <partition number expression> ) )  (line breaks)
TRUNCATE TABLE t WITH
-- <- meta.statement.truncate.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^ meta.statement.truncate.sql - meta.clause.with
--               ^^^^^ meta.statement.truncate.sql meta.clause.with.sql - meta.statement.with
--               ^^^^ keyword.other.dml.sql
    (PARTITIONS (1));
-- <- meta.statement.truncate.sql meta.clause.with.sql - meta.statement.with
--^^^^^^^^^^^^^^^^^^ meta.statement.truncate.sql meta.clause.with.sql - meta.statement.with
--                  ^ - meta.statement - meta.clause.with
--  ^ meta.group.sql punctuation.section.group.begin.sql
--   ^^^^^^^^^^ meta.group.sql constant.language.with.tsql
--              ^ punctuation.section.group.begin.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.section.group.end.sql
--                 ^ meta.group.sql punctuation.section.group.end.sql
--                  ^ punctuation.terminator.statement.sql - meta.group

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

-- UPDATE TOP ( <expression> ) PERCENT <table or view name> SET <set clause> ;
UPDATE TOP (10) PERCENT t SET a = 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^ punctuation.section.group.begin.sql
--          ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.section.group.end.sql
--              ^^^^^^^ keyword.other.dml.tsql
--                      ^ meta.table-name.sql
--                        ^^^ keyword.other.dml.sql
--                            ^ meta.column-name.sql
--                              ^ keyword.operator.assignment.sql
--                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.terminator.statement.sql

-- UPDATE <table or view name> SET <set clause> OPTION ( <query hint> ) ;
UPDATE t SET a = 1 OPTION (MAXDOP 1);
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ meta.column-name.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^^^^^^ keyword.other.dml.tsql
--                        ^ punctuation.section.group.begin.sql
--                         ^^^^^^ constant.language.with.tsql
--                                ^ constant.language.with.tsql
--                                 ^ punctuation.section.group.end.sql
--                                  ^ punctuation.terminator.statement.sql

-- UPDATE <table or view name> SET <set clause> OUTPUT <dml select list> INTO <table variable> ;
UPDATE t SET a = 1 OUTPUT INSERTED.a, DELETED.a INTO @log;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                                                       ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ meta.column-name.sql
--             ^ keyword.operator.assignment.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                 ^^^^^^ storage.modifier.output.tsql
--                        ^^^^^^^^ meta.column-name.sql constant.language.table.tsql
--                                ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--                                 ^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^^^^^^ meta.column-name.sql constant.language.table.tsql
--                                           ^ meta.column-name.sql constant.language.table.tsql punctuation.accessor.dot.tsql
--                                            ^ meta.column-name.sql
--                                              ^^^^ keyword.other.tsql
--                                                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                    ^^^ variable.other.readwrite.sql
--                                                       ^ punctuation.terminator.statement.sql

-- UPDATE <table alias> SET <set clause> , ... FROM <table name> <table alias> WITH ( <table hint>
--   , ... )
--   INNER JOIN <table name> AS AS WITH ( <table hint> ) ON <search condition>
--   WHERE <column name> IN ( <query> ) AND ( <search condition> )
UPDATE TableAlias
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^ meta.statement.update.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ meta.table-name
SET column1 = v.column1,
-- <- meta.statement.update.sql keyword.other.dml
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^ keyword.other.dml
--  ^^^^^^^ meta.column-name.sql
--          ^ keyword.operator.assignment.sql
--            ^ meta.column-name.sql
--             ^ meta.column-name.sql punctuation.accessor.dot.sql
--              ^^^^^^^ meta.column-name.sql
--                     ^ punctuation.separator.sequence.sql
    column2 = 'testing123 TODO: assert the = operator is scoped as assignment instead of comparison'
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--  ^^^^^^^ meta.column-name.sql
--          ^ keyword.operator
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                        ^^^^^ meta.string.sql string.quoted.single.sql
--                              ^^^^^^ meta.string.sql string.quoted.single.sql
--                                     ^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql
--                                           ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^^ meta.string.sql string.quoted.single.sql
--                                                       ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                              ^^ meta.string.sql string.quoted.single.sql
--                                                                 ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                            ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                    ^^ meta.string.sql string.quoted.single.sql
--                                                                                       ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
 , col3 = 0xDEADC0DE
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
-- ^^^^ meta.column-name.sql
--      ^ keyword.operator.assignment.sql
--        ^^^^^^^^^^ meta.number.integer.hexadecimal
--        ^^ constant.numeric.base
--          ^^^^^^^^ constant.numeric.value
FROM RealTableName TableAlias WITH (UPDLOCK, SOMETHING)
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.clause.with
--                            ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql meta.clause.with.sql
-- ^ keyword.other.dml
--  ^ - meta.table-name
--   ^^^^^^^^^^^^^ meta.table-name
--                ^ - meta.table-name - meta.alias
--                 ^^^^^^^^^^ meta.alias.table
--                           ^ - meta.alias
--                            ^^^^ keyword.other
--                                 ^^^^^^^^^^^^^^^^^^^^ meta.group
--                                 ^ punctuation.section.group.begin
--                                  ^^^^^^^ constant.language.with
--                                         ^ punctuation.separator.sequence
--                                           ^^^^^^^^^ meta.group constant.language.with
--                                                    ^ punctuation.section.group.end
--                                                     ^ - meta.group
INNER JOIN some_view AS AS    WITH (NOLOCK) ON v.some_id = TableAlias.some_id
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.clause.with
--                            ^^^^^^^^^^^^^ meta.statement.update.sql meta.clause.with.sql
--                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.clause.with
-- ^^ keyword.other.dml
--    ^^^^ keyword.other.dml
--        ^ - meta.table-name
--         ^^^^^^^^^ meta.table-name
--                  ^ - meta.table-name
--                   ^^ keyword.operator.assignment.as
--                     ^ - meta.alias
--                      ^^ meta.alias.table
--                        ^ - meta.alias
--                            ^^^^ keyword.other.dml
--                                 ^^^^^^^^ meta.group
--                                 ^ punctuation.section.group.begin
--                                  ^^^^^^ constant.language.with
--                                        ^ punctuation.section.group.end
--                                          ^^ keyword.control.conditional
--                                            ^ - meta.column-name
--                                             ^^^^^^^^^ meta.column-name
--                                              ^ punctuation.accessor.dot
--                                                      ^ - meta.column-name
--                                                       ^ keyword.operator.comparison
--                                                        ^ - meta.column-name
--                                                         ^^^^^^^^^^^^^^^^^^ meta.column-name
--                                                                   ^ punctuation.accessor.dot
--                                                                           ^ - meta.column-name
WHERE TableAlias.some_id IN (
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
-- ^^ keyword.other.dml
--    ^^^^^^^^^^ meta.column-name.sql
--              ^ meta.column-name.sql punctuation.accessor.dot.sql
--               ^^^^^^^ meta.column-name.sql
--                       ^^ keyword.operator.comparison
--                          ^ meta.group punctuation.section.group.begin
    SELECT a.another_id_column
-- <- meta.statement.update.sql
--^^ meta.statement.update.sql - meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.column-name.sql
--          ^ meta.column-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^^^^^^^^^ meta.column-name.sql
    FROM dbname..table_name_in_default_schema a
-- <- meta.statement.update.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml
--      ^ - meta.table-name
--       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
--                                           ^ - meta.table-name - meta.alias
--                                            ^ meta.alias.table
--                                             ^ - meta.alias
    WHERE a.another_id_column IS NOT NULL
-- <- meta.statement.update.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml
--       ^ - meta.column-name - keyword
--        ^^^^^^^^^^^^^^^^^^^ meta.column-name
--                           ^ - meta.column-name - keyword
--                            ^^ keyword.operator.comparison.sql
--                               ^^^ keyword.operator.logical
--                                   ^^^^ constant.language.null
    AND   a.another_field     IS NOT NULL
-- <- meta.statement.update.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql meta.group.sql meta.statement.select.sql
--  ^^^ keyword.operator.logical.sql
--        ^ meta.column-name.sql
--         ^ meta.column-name.sql punctuation.accessor.dot.sql
--          ^^^^^^^^^^^^^ meta.column-name.sql
--                            ^^ keyword.operator.comparison.sql
--                               ^^^ keyword.operator.logical.sql
--                                   ^^^^ constant.language.null.sql
)
-- <- meta.statement.update.sql punctuation.section.group.end.sql
AND (v.column2 IS NULL OR ISNULL(TableAlias.column1, 0) != v.column1)
-- <- meta.statement.update.sql keyword.operator.logical
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--  ^ punctuation.section.group.begin.sql
--   ^ meta.column-name.sql
--    ^ meta.column-name.sql punctuation.accessor.dot.sql
--     ^^^^^^^ meta.column-name.sql
--             ^^ keyword.operator.comparison.sql
--                ^^^^ constant.language.null.sql
--                     ^^ meta.group keyword.operator.logical
--                        ^^^^^^ meta.function-call support.function
--                              ^ punctuation.section.arguments.begin.sql
--                               ^^^^^^^^^^ meta.column-name.sql
--                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                          ^^^^^^^ meta.column-name.sql
--                                                 ^ punctuation.separator.arguments.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^ punctuation.section.arguments.end.sql
--                                                      ^^ keyword.operator.comparison
--                                                         ^ meta.column-name.sql
--                                                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                           ^^^^^^^ meta.column-name.sql
--                                                                  ^ punctuation.section.group.end.sql

-- UPDATE <table name> SET <set clause> FROM <table name> INNER JOIN <table name> ( <table hint> )
--   ON <search condition> COLLATE DATABASE_DEFAULT AND ...
UPDATE foo
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^ meta.table-name.sql
SET Value = Bar.Value
-- <- meta.statement.update.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^ keyword.other.dml.sql
--  ^^^^^ meta.column-name.sql
--        ^ keyword.operator.assignment.sql
--          ^^^ meta.column-name.sql
--             ^ meta.column-name.sql punctuation.accessor.dot.sql
--              ^^^^^ meta.column-name.sql
FROM foo
-- <- meta.statement.update.sql keyword.other.dml.sql
--^^^^^^ meta.statement.update.sql
--^^ keyword.other.dml.sql
--   ^^^ meta.table-name.sql
INNER JOIN bar (NOLOCK) ON bar.Title = foo.Title COLLATE DATABASE_DEFAULT AND ISNULL(bar.some_id, 0) = ISNULL(foo.some_id, 0)
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
-- ^^ keyword.other.dml
--    ^^^^ keyword.other.dml
--         ^^^ meta.table-name
--             ^ invalid.deprecated.table-hint-without-with.tsql punctuation.section.group.begin.tsql
--              ^^^^^^ meta.group invalid.deprecated.table-hint-without-with.tsql constant.language.table-hint.tsql
--                    ^ invalid.deprecated.table-hint-without-with.tsql punctuation.section.group.end.tsql
--                      ^^ keyword.control.conditional
--                         ^^^^^^^^^ meta.column-name
--                                   ^ keyword.operator.comparison
--                                     ^^^^^^^^^ meta.column-name
--                                               ^^^^^^^ keyword.other
--                                                       ^^^^^^^^^^^^^^^^ support.constant
--                                                                        ^^^ keyword.operator.logical
--                                                                            ^^^^^^ meta.function-call support.function
--                                                                                  ^ punctuation.section.arguments.begin.sql
--                                                                                   ^^^ meta.column-name.sql
--                                                                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                       ^^^^^^^ meta.column-name.sql
--                                                                                              ^ punctuation.separator.arguments.sql
--                                                                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                 ^ punctuation.section.arguments.end.sql
--                                                                                                   ^ keyword.operator.comparison
--                                                                                                     ^^^^^^ meta.function-call support.function
--                                                                                                           ^ punctuation.section.arguments.begin.sql
--                                                                                                            ^^^ meta.column-name.sql
--                                                                                                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                ^^^^^^^ meta.column-name.sql
--                                                                                                                       ^ punctuation.separator.arguments.sql
--                                                                                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                                          ^ punctuation.section.arguments.end.sql
    AND foo.a = ''
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^ meta.statement.update.sql
--  ^^^ keyword.operator.logical
--      ^^^^^ meta.column-name
--            ^ keyword.operator.comparison
--              ^^ string.quoted.single

-- UPDATE <table name> SET <local variable> = <column name> = <expression> ;
UPDATE t SET @v = a = a + 1;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                         ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--            ^ variable.other.readwrite.sql
--              ^ keyword.operator.assignment.sql
--                ^ meta.column-name.sql
--                  ^ keyword.operator.assignment.sql
--                    ^ meta.column-name.sql
--                      ^ keyword.operator.arithmetic.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.terminator.statement.sql
UPDATE t SET @v = a + 1, b = 2;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                            ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.table-name.sql
--       ^^^ keyword.other.dml.sql
--           ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--            ^ variable.other.readwrite.sql
--              ^ keyword.operator.assignment.sql
--                ^ meta.column-name.sql
--                  ^ keyword.operator.arithmetic.sql
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^ meta.column-name.sql
--                         ^ keyword.operator.assignment.sql
--                           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                            ^ punctuation.terminator.statement.sql

-- UPDATE STATISTICS <table name> ;
UPDATE STATISTICS t;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--                 ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ keyword.other.tsql
--                ^ meta.table-name.sql
--                 ^ punctuation.terminator.statement.sql
-- UPDATE STATISTICS <table name> <statistics name> WITH FULLSCAN , NORECOMPUTE ;
UPDATE STATISTICS dbo.t ix WITH FULLSCAN, NORECOMPUTE;
-- <- meta.statement.update.sql keyword.other.verb.dml.sql - meta.clause.with
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql - meta.clause.with
--                         ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql meta.clause.with.sql
--                                                   ^ - meta.statement - meta.clause.with
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ keyword.other.tsql
--                ^^^ meta.table-name.sql
--                   ^ meta.table-name.sql punctuation.accessor.dot.sql
--                    ^ meta.table-name.sql
--                      ^^ meta.index-name.sql
--                         ^^^^ keyword.other.tsql
--                              ^^^^^^^^ constant.language.with.tsql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^^^^^^^ constant.language.with.tsql
--                                                   ^ punctuation.terminator.statement.sql
-- UPDATE STATISTICS <table name>
UPDATE STATISTICS t
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ keyword.other.tsql
--                ^ meta.table-name.sql
SELECT 1;
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^ meta.statement.select.sql
--      ^ - meta.statement
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--      ^ punctuation.terminator.statement.sql

-- UPDATE STATISTICS <table name> <close statement>
UPDATE STATISTICS t
-- <- meta.statement.update.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ keyword.other.tsql
--                ^ meta.table-name.sql
CLOSE c;
-- <- meta.statement.update.sql meta.index-name.sql
--^^^^^ meta.statement.update.sql
--     ^ - meta.statement
--^^^ meta.index-name.sql
--    ^ meta.column-name.sql
--     ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- USE statements
-- ----------------------------------------------------------------------------

-- USE <database name>
USE master
-- <- meta.statement.use.sql keyword.other.verb.session.sql - constant
--^^^^^^^^ meta.statement.use.sql
--  ^^^^^^ meta.database-name

-- USE <database name> ;
USE AdventureWorks2012;
-- <- meta.statement.use.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.use.sql
--                    ^ - meta.statement
--^ keyword.other.verb.session.sql
--  ^^^^^^^^^^^^^^^^^^ meta.database-name.sql
--                    ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
-- SELECT <select list> , RANK ( ) OVER ( PARTITION BY <column name> ORDER BY <column name> DESC )
--   AS <column alias> FROM ... INNER JOIN ... ON ... WHERE ... BETWEEN ... ORDER BY ... ;
SELECT i.ProductID, p.Name, i.LocationID, i.Quantity
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^^^^^^^^^ meta.column-name.sql
--                ^ punctuation.separator.sequence.sql
--                  ^ meta.column-name.sql
--                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                    ^^^^ meta.column-name.sql
--                        ^ punctuation.separator.sequence.sql
--                          ^ meta.column-name.sql
--                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                            ^^^^^^^^^^ meta.column-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^ meta.column-name.sql
--                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                          ^^^^^^^^ meta.column-name.sql
    ,RANK() OVER (PARTITION BY i.LocationID ORDER BY i.Quantity DESC) AS Rank
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^ punctuation.separator.sequence.sql
--   ^^^^ support.function.sql
--       ^ punctuation.section.arguments.begin.sql
--        ^ punctuation.section.arguments.end.sql
--          ^^^^ keyword.other.sql
--               ^ punctuation.section.group.begin.sql
--                ^^^^^^^^^ keyword.other.sql
--                          ^^ keyword.other.sql
--                             ^ meta.column-name.sql
--                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                               ^^^^^^^^^^ meta.column-name.sql
--                                          ^^^^^ keyword.other.sql
--                                                ^^ keyword.other.sql
--                                                   ^ meta.column-name.sql
--                                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                     ^^^^^^^^ meta.column-name.sql
--                                                              ^^^^ keyword.other.order.sql
--                                                                  ^ punctuation.section.group.end.sql
--                                                                    ^^ keyword.operator.assignment.as.sql
--                                                                       ^^^^ meta.alias.column.sql
FROM Production.ProductInventory AS i
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^ meta.table-name.sql
--             ^ meta.table-name.sql punctuation.accessor.dot.sql
--              ^^^^^^^^^^^^^^^^ meta.table-name.sql
--                               ^^ keyword.operator.assignment.as.sql
--                                  ^ meta.alias.table.sql
INNER JOIN Production.Product AS p
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^ meta.table-name.sql
--                   ^ meta.table-name.sql punctuation.accessor.dot.sql
--                    ^^^^^^^ meta.table-name.sql
--                            ^^ keyword.operator.assignment.as.sql
--                               ^ meta.alias.table.sql
    ON i.ProductID = p.ProductID
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^ keyword.control.conditional.sql
--     ^ meta.column-name.sql
--      ^ meta.column-name.sql punctuation.accessor.dot.sql
--       ^^^^^^^^^ meta.column-name.sql
--                 ^ keyword.operator.comparison.sql
--                   ^ meta.column-name.sql
--                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                     ^^^^^^^^^ meta.column-name.sql
WHERE i.LocationID BETWEEN 3 AND 4
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^ keyword.other.dml
--    ^ meta.column-name.sql
--     ^ meta.column-name.sql punctuation.accessor.dot.sql
--      ^^^^^^^^^^ meta.column-name.sql
--                 ^^^^^^^ keyword.operator.comparison
--                         ^ meta.number.integer.decimal constant.numeric.value
--                           ^^^ keyword.operator.comparison
--                               ^ meta.number.integer.decimal constant.numeric.value
ORDER BY i.LocationID;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                   ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^ meta.column-name.sql
--        ^ meta.column-name.sql punctuation.accessor.dot.sql
--         ^^^^^^^^^^ meta.column-name.sql
--                   ^ punctuation.terminator.statement.sql

-- USE <delimited identifier>
USE [AdventureWorks]
-- <- meta.statement.use.sql keyword.other.verb.session.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.use.sql
--^ keyword.other.verb.session.sql
--  ^ meta.database-name.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^^^^^ meta.database-name.sql
--                 ^ meta.database-name.sql punctuation.definition.identifier.end.sql
GO
-- <- keyword.control.flow.go.tsql
-- SELECT <select list> FROM <table name> <table alias> WITH ( INDEX = <index value> )
--   INNER JOIN <table name> <table alias> WITH ( INDEX = <index value> ) ON <search condition>
SELECT PR.ProductID, PR.ReviewerName, PR.Comments, PP.Name
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^ meta.column-name.sql
--       ^ meta.column-name.sql punctuation.accessor.dot.sql
--        ^^^^^^^^^ meta.column-name.sql
--                 ^ punctuation.separator.sequence.sql
--                   ^^ meta.column-name.sql
--                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                      ^^^^^^^^^^^^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^^ meta.column-name.sql
--                                      ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                       ^^^^^^^^ meta.column-name.sql
--                                               ^ punctuation.separator.sequence.sql
--                                                 ^^ meta.column-name.sql
--                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                    ^^^^ meta.column-name.sql
FROM [Production].[ProductReview] PR
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--    ^^^^^^^^^^ meta.table-name.sql
--              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                 ^^^^^^^^^^^^^ meta.table-name.sql
--                              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                ^^ meta.alias.table.sql
WITH (INDEX = IX_ProductReview_ProductID_Name)
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^ keyword.other.dml.sql
--   ^ punctuation.section.group.begin.sql
--    ^^^^^ constant.language.with.tsql
--          ^ keyword.operator.assignment
--            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.index-name
--                                           ^ punctuation.section.group.end.sql
INNER JOIN [Production].[Product] PP
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^ keyword.other.dml.sql
--         ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--          ^^^^^^^^^^ meta.table-name.sql
--                    ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                     ^ meta.table-name.sql punctuation.accessor.dot.sql
--                      ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                       ^^^^^^^ meta.table-name.sql
--                              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                ^^ meta.alias.table.sql
WITH (INDEX = [AK_Product_Name]) ON PR.ProductID = PP.ProductID
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--^^ keyword.other.dml.sql
--   ^ punctuation.section.group.begin.sql
--    ^^^^^ constant.language.with.tsql
--          ^ keyword.operator.assignment
--            ^^^^^^^^^^^^^^^^^ meta.index-name
--            ^ punctuation.definition.identifier.begin
--                            ^ punctuation.definition.identifier.end
--                             ^ punctuation.section.group.end.sql
--                               ^^ keyword.control.conditional.sql
--                                  ^^ meta.column-name.sql
--                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                     ^^^^^^^^^ meta.column-name.sql
--                                               ^ keyword.operator.comparison.sql
--                                                 ^^ meta.column-name.sql
--                                                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                    ^^^^^^^^^ meta.column-name.sql

-- ----------------------------------------------------------------------------
-- WAITFOR statements
-- ----------------------------------------------------------------------------

-- WAITFOR DELAY '<time to pass>' ;
WAITFOR DELAY '00:00:01';
-- <-  keyword.control.flow.waitfor.tsql - meta.statement
--^^^^^^^^^^^^^^^^^^^^^^^ - meta.statement
--^^^^^ keyword.control.flow.waitfor.tsql
--      ^^^^^ storage.type.tsql
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                      ^ punctuation.terminator.statement.sql

-- WAITFOR TIME <local variable> ;
WAITFOR TIME @t;
-- <-  keyword.control.flow.waitfor.tsql - meta.statement
--^^^^^^^^^^^^^^ - meta.statement
--^^^^^ keyword.control.flow.waitfor.tsql
--      ^^^^ storage.type.tsql
--           ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--            ^ variable.other.readwrite.sql
--             ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- WHILE statements
-- ----------------------------------------------------------------------------

-- WHILE <boolean expression> BEGIN <sql statement> ... END
WHILE @@FETCH_STATUS = 0
-- ^^ keyword.control.loop
--    ^^^^^^^^^^^^^^ support.variable.global
--    ^^ support.variable.global
--                   ^ keyword.operator.comparison
--                     ^ meta.number.integer.decimal constant.numeric.value
BEGIN
-- <- meta.block.sql
--^^^ meta.block.sql
-- ^^ keyword.control.flow.begin
-- SET <local variable> = <expression>
      SET @fileName = @path + @name + '_' + @fileDate + '.BAK'
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--    ^^^ keyword.other.verb.session.sql
--        ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--         ^^^^^^^^ variable.other.readwrite.sql
--                  ^ keyword.operator.assignment.sql
--                    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                     ^^^^ variable.other.readwrite.sql
--                          ^ keyword.operator.arithmetic.sql
--                            ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                             ^^^^ variable.other.readwrite.sql
--                                  ^ keyword.operator.arithmetic.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^ meta.string.sql string.quoted.single.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                        ^ keyword.operator.arithmetic.sql
--                                          ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                           ^^^^^^^^ variable.other.readwrite.sql
--                                                    ^ keyword.operator.arithmetic.sql
--                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                       ^^^^ meta.string.sql string.quoted.single.sql
--                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
-- BACKUP DATABASE <database name var> TO DISK = <physical device name var>
      BACKUP DATABASE @name TO DISK = @fileName
-- <- meta.block.sql meta.statement.set.sql - meta.statement.backup
--^^^^ meta.block.sql meta.statement.set.sql - meta.statement.backup
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.backup.sql - meta.statement.set
--    ^^^^^^ keyword.other.verb.admin.sql
--           ^^^^^^^^ keyword.other.tsql
--                    ^ meta.database-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                     ^^^^ meta.database-name.sql variable.other.readwrite.sql
--                          ^^ keyword.other.tsql
--                             ^^^^ keyword.other.tsql
--                                  ^ keyword.operator.assignment.tsql
--                                    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                     ^^^^^^^^ variable.other.readwrite.sql

-- FETCH NEXT FROM <cursor name> INTO <variable name>
      FETCH NEXT FROM db_cursor INTO @name
-- <- meta.block.sql meta.statement.backup.sql - meta.statement.cursor
--^^^^ meta.block.sql meta.statement.backup.sql - meta.statement.cursor
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.block.sql meta.statement.cursor.sql - meta.statement.backup
--    ^^^^^ keyword.other.verb.dml.sql
--          ^^^^ keyword.other.sql
--               ^^^^ keyword.other.sql
--                    ^^^^^^^^^ meta.cursor-name.sql
--                              ^^^^ keyword.other.sql
--                                   ^ variable.other.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                                    ^^^^ variable.other.sql variable.other.readwrite.sql
END
--^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.end

-- WHILE <boolean expression> BREAK CONTINUE END
WHILE TRUE
-- <- keyword.control.loop
--    ^^^^ constant.language.boolean.true.sql
    BREAK
--  ^^^^^ keyword.control.flow.break
    CONTINUE
--  ^^^^^^^^ keyword.control.flow.continue
END
-- <- keyword.control.flow.end

-- WHILE <boolean expression> <sql statement>
WHILE @i < 10 SET @i += 1;
-- <-  keyword.control.loop.sql - meta.statement
--^^^^^^^^^^^^ - meta.statement
--            ^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--^^^ keyword.control.loop.sql
--    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^ variable.other.readwrite.sql
--       ^ keyword.operator.comparison.sql
--         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^^^ keyword.other.verb.session.sql
--                ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                 ^ variable.other.readwrite.sql
--                   ^^ keyword.operator.assignment.tsql
--                      ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- WHILE <boolean expression> BEGIN IF <boolean expression> BREAK ; <sql statement> CONTINUE ; END
WHILE @i < 10
-- <-  keyword.control.loop.sql - meta.statement
--^^^^^^^^^^^ - meta.statement
--^^^ keyword.control.loop.sql
--    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^ variable.other.readwrite.sql
--       ^ keyword.operator.comparison.sql
--         ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
BEGIN
-- <- meta.block.sql keyword.control.flow.begin.sql - meta.statement
--^^^ meta.block.sql - meta.statement
--^^^ keyword.control.flow.begin.sql
    IF @i = 5 BREAK;
--  ^^^^^^^^^^^^^^^^ meta.block.sql - meta.statement
--  ^^ keyword.control.conditional.if.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^ variable.other.readwrite.sql
--        ^ keyword.operator.comparison.sql
--          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^^^^^ keyword.control.flow.break.tsql
--                 ^ punctuation.terminator.statement.sql
    SET @i += 1;
--  ^^^^^^^^^^^ meta.block.sql meta.statement.set.sql
--             ^ meta.block.sql - meta.statement
--  ^^^ keyword.other.verb.session.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^ variable.other.readwrite.sql
--         ^^ keyword.operator.assignment.tsql
--            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--             ^ punctuation.terminator.statement.sql
    CONTINUE;
--  ^^^^^^^^^ meta.block.sql - meta.statement
--  ^^^^^^^^ keyword.control.flow.continue.sql
--          ^ punctuation.terminator.statement.sql
END
-- <- meta.block.sql keyword.control.flow.end.sql - meta.statement
--^ meta.block.sql - meta.statement
--^ keyword.control.flow.end.sql

-- END WHILE (no T-SQL keyword)
END WHILE
-- <- keyword.control.flow.end.sql - keyword.control.loop.end
--^ keyword.control.flow.end.sql
--  ^^^^^ keyword.control.loop.sql

-- EXIT (no T-SQL keyword, T-SQL leaves loops with BREAK)
EXIT
-- <- meta.column-name.sql - keyword.control
--^^ meta.column-name.sql - keyword.control

-- ----------------------------------------------------------------------------
-- WITH statements
-- ----------------------------------------------------------------------------

-- WITH <common table expression> , <common table expression> <select statement> ;
WITH Sales_CTE (SalesPersonID, TotalSales, SalesYear)
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
-- ^ keyword.other.dml
--   ^^^^^^^^^ meta.cte-table-name
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns
--             ^ punctuation.section.group.begin
--              ^^^^^^^^^^^^^ meta.column-name
--                           ^ punctuation.separator.sequence
--                             ^^^^^^^^^^ meta.column-name
--                                       ^ punctuation.separator.sequence
--                                         ^^^^^^^^^ meta.column-name
--                                                  ^ punctuation.section.group.end.sql
AS
-- <- meta.statement.select.sql meta.clause.with.sql keyword.operator.assignment.as
-- Define the first CTE query.
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.line.double-dash
(
-- <- meta.statement.select.sql meta.clause.with.sql meta.group punctuation.section.group.begin
    SELECT SalesPersonID, SUM(TotalDue) AS TotalSales, YEAR(OrderDate) AS SalesYear
-- <- meta.statement.select.sql meta.clause.with.sql
--^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ meta.group keyword.other.verb.dml.sql
--         ^^^^^^^^^^^^^ meta.column-name.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^ support.function.aggregate.sql
--                           ^ punctuation.section.arguments.begin.sql
--                            ^^^^^^^^ meta.column-name.sql
--                                    ^ punctuation.section.arguments.end.sql
--                                      ^^ keyword.operator.assignment.as.sql
--                                         ^^^^^^^^^^ meta.alias.column.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^^^^ support.function.sql
--                                                         ^ punctuation.section.arguments.begin.sql
--                                                          ^^^^^^^^^ meta.column-name.sql
--                                                                   ^ punctuation.section.arguments.end.sql
--                                                                     ^^ keyword.operator.assignment.as.sql
--                                                                        ^^^^^^^^^ meta.alias.column.sql
    FROM Sales.SalesOrderHeader
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^^ meta.table-name.sql
--            ^ meta.table-name.sql punctuation.accessor.dot.sql
--             ^^^^^^^^^^^^^^^^ meta.table-name.sql
    WHERE SalesPersonID IS NOT NULL
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^^^^^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^^^ keyword.operator.logical.sql
--                             ^^^^ constant.language.null.sql
       GROUP BY SalesPersonID, YEAR(OrderDate)
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--     ^^^^^ keyword.other.dml.sql
--           ^^ keyword.other.dml.sql
--              ^^^^^^^^^^^^^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^ support.function.sql
--                                 ^ punctuation.section.arguments.begin.sql
--                                  ^^^^^^^^^ meta.column-name.sql
--                                           ^ punctuation.section.arguments.end.sql

)
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.section.group.end.sql
,   -- Use a comma to separate multiple CTE definitions.
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.separator.sequence.cte.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--  ^^ comment.line.double-dash.sql punctuation.definition.comment.sql
--     ^^^ comment.line.double-dash.sql
--         ^ comment.line.double-dash.sql
--           ^^^^^ comment.line.double-dash.sql
--                 ^^ comment.line.double-dash.sql
--                    ^^^^^^^^ comment.line.double-dash.sql
--                             ^^^^^^^^ comment.line.double-dash.sql
--                                      ^^^ comment.line.double-dash.sql
--                                          ^^^^^^^^^^^^ comment.line.double-dash.sql
-- Define the second CTE query, which returns sales quota data by year for each sales person.
Sales_Quota_CTE (BusinessEntityID, SalesQuota, SalesQuotaYear)
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
-- ^^^^^^^^^^^^ meta.cte-table-name
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns - meta.group meta.group
--              ^ punctuation.section.group.begin.sql
--               ^^^^^^^^^^^^^^^^ meta.column-name
--                               ^ punctuation.separator.sequence.sql
--                                 ^^^^^^^^^^ meta.column-name.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^^^^^^^^^^^^^^ meta.column-name.sql
--                                                           ^ punctuation.section.group.end.sql
AS
-- <- meta.statement.select.sql meta.clause.with.sql keyword.operator.assignment.as
(
-- <- meta.statement.select.sql meta.clause.with.sql meta.group punctuation.section.group.begin
       SELECT BusinessEntityID, SUM(SalesQuota)AS SalesQuota, YEAR(QuotaDate) AS SalesQuotaYear
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--     ^^^^^^ meta.group keyword.other.verb.dml.sql
--            ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^ support.function.aggregate.sql
--                                 ^ punctuation.section.arguments.begin.sql
--                                  ^^^^^^^^^^ meta.column-name.sql
--                                            ^ punctuation.section.arguments.end.sql
--                                             ^^ keyword.operator.assignment.as.sql
--                                                ^^^^^^^^^^ meta.alias.column.sql
--                                                          ^ punctuation.separator.sequence.sql
--                                                            ^^^^ support.function.sql
--                                                                ^ punctuation.section.arguments.begin.sql
--                                                                 ^^^^^^^^^ meta.column-name.sql
--                                                                          ^ punctuation.section.arguments.end.sql
--                                                                            ^^ keyword.operator.assignment.as.sql
--                                                                               ^^^^^^^^^^^^^^ meta.alias.column.sql
       FROM Sales.SalesPersonQuotaHistory
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^ meta.table-name.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
       GROUP BY BusinessEntityID, YEAR(QuotaDate)
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--     ^^^^^ keyword.other.dml.sql
--           ^^ keyword.other.dml.sql
--              ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^ support.function.sql
--                                    ^ punctuation.section.arguments.begin.sql
--                                     ^^^^^^^^^ meta.column-name.sql
--                                              ^ punctuation.section.arguments.end.sql
)
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.section.group.end.sql

-- Define the outer query by referencing columns from both CTEs.
SELECT SalesPersonID
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^^^^ meta.column-name.sql
  , SalesYear
-- <- meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.select.sql
--^ punctuation.separator.sequence.sql
--  ^^^^^^^^^ meta.column-name.sql
  , FORMAT(TotalSales,'C','en-us') AS TotalSales
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^ punctuation.separator.sequence.sql
--  ^^^^^^ support.function.sql
--        ^ punctuation.section.arguments.begin.sql
--         ^^^^^^^^^^ meta.column-name.sql
--                   ^ punctuation.separator.arguments.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                     ^ meta.string.sql string.quoted.single.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                       ^ punctuation.separator.arguments.sql
--                        ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                         ^^^^^ meta.string.sql string.quoted.single.sql
--                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                               ^ punctuation.section.arguments.end.sql
--                                 ^^ keyword.operator.assignment.as.sql
--                                    ^^^^^^^^^^ meta.alias.column.sql
  , SalesQuotaYear
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^ punctuation.separator.sequence.sql
--  ^^^^^^^^^^^^^^ meta.column-name.sql
  , FORMAT (SalesQuota,'C','en-us') AS SalesQuota
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^ punctuation.separator.sequence.sql
--  ^^^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^^^^^^^^^^ meta.column-name.sql
--                    ^ punctuation.separator.arguments.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.separator.arguments.sql
--                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                          ^^^^^ meta.string.sql string.quoted.single.sql
--                               ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                ^ punctuation.section.arguments.end.sql
--                                  ^^ keyword.operator.assignment.as.sql
--                                     ^^^^^^^^^^ meta.alias.column.sql
  , FORMAT (TotalSales -SalesQuota, 'C','en-us') AS Amt_Above_or_Below_Quota
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^ punctuation.separator.sequence.sql
--  ^^^^^^ support.function.sql
--         ^ punctuation.section.arguments.begin.sql
--          ^^^^^^^^^^ meta.column-name.sql
--                     ^ keyword.operator.arithmetic.sql
--                      ^^^^^^^^^^ meta.column-name.sql
--                                ^ punctuation.separator.arguments.sql
--                                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                   ^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                     ^ punctuation.separator.arguments.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^^^^ meta.string.sql string.quoted.single.sql
--                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                             ^ punctuation.section.arguments.end.sql
--                                               ^^ keyword.operator.assignment.as.sql
--                                                  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.alias.column.sql
FROM Sales_CTE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
JOIN Sales_Quota_CTE ON Sales_Quota_CTE.BusinessEntityID = Sales_CTE.SalesPersonID
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^^^ meta.table-name.sql
--                   ^^ keyword.control.conditional.sql
--                      ^^^^^^^^^^^^^^^ meta.column-name.sql
--                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                      ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                       ^ keyword.operator.comparison.sql
--                                                         ^^^^^^^^^ meta.column-name.sql
--                                                                  ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                   ^^^^^^^^^^^^^ meta.column-name.sql
                    AND Sales_CTE.SalesYear = Sales_Quota_CTE.SalesQuotaYear
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^^^ keyword.operator.logical.sql
--                      ^^^^^^^^^ meta.column-name.sql
--                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                ^^^^^^^^^ meta.column-name.sql
--                                          ^ keyword.operator.comparison.sql
--                                            ^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                            ^^^^^^^^^^^^^^ meta.column-name.sql
ORDER BY SalesPersonID, SalesYear;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^^^^^^^^^^^^^ meta.column-name.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^^^^^^ meta.column-name.sql
--                               ^ punctuation.terminator.statement.sql

WITH DirectReports(ManagerID, EmployeeID, Title, EmployeeLevel) AS
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^ meta.cte-table-name.sql
--                ^ punctuation.section.group.begin.sql
--                 ^^^^^^^^^ meta.column-name.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^^^^^^ meta.column-name.sql
--                                      ^ punctuation.separator.sequence.sql
--                                        ^^^^^ meta.column-name.sql
--                                             ^ punctuation.separator.sequence.sql
--                                               ^^^^^^^^^^^^^ meta.column-name.sql
--                                                            ^ punctuation.section.group.end.sql
--                                                              ^^ keyword.operator.assignment.as.sql
(
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.section.group.begin.sql
    SELECT ManagerID, EmployeeID, Title, 0 AS EmployeeLevel
-- <- meta.statement.select.sql meta.clause.with.sql
--^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^^^^^^^^^ meta.column-name.sql
--                  ^ punctuation.separator.sequence.sql
--                    ^^^^^^^^^^ meta.column-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^^ meta.column-name.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                         ^^ keyword.operator.assignment.as.sql
--                                            ^^^^^^^^^^^^^ meta.alias.column.sql
    FROM dbo.MyEmployees
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^ meta.table-name.sql
--          ^ meta.table-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^^^ meta.table-name.sql
    WHERE ManagerID IS NULL
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^ meta.column-name.sql
--                  ^^ keyword.operator.comparison.sql
--                     ^^^^ constant.language.null.sql
    UNION ALL
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^ keyword.other.dml.sql
    SELECT e.ManagerID, e.EmployeeID, e.Title, EmployeeLevel + 1
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.verb.dml.sql
--         ^ meta.column-name.sql
--          ^ meta.column-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^ meta.column-name.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^ meta.column-name.sql
--                       ^ meta.column-name.sql punctuation.accessor.dot.sql
--                        ^^^^^^^^^^ meta.column-name.sql
--                                  ^ punctuation.separator.sequence.sql
--                                    ^ meta.column-name.sql
--                                     ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                      ^^^^^ meta.column-name.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^^^^^^^^^^^^^ meta.column-name.sql
--                                                           ^ keyword.operator.arithmetic.sql
--                                                             ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    FROM dbo.MyEmployees AS e
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^ meta.table-name.sql
--          ^ meta.table-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^^^ meta.table-name.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^ meta.alias.table.sql
        INNER JOIN DirectReports AS d
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^ keyword.other.dml.sql
--            ^^^^ keyword.other.dml.sql
--                 ^^^^^^^^^^^^^ meta.table-name.sql
--                               ^^ keyword.operator.assignment.as.sql
--                                  ^ meta.alias.table.sql
        ON e.ManagerID = d.EmployeeID
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^ keyword.control.conditional.sql
--         ^ meta.column-name.sql
--          ^ meta.column-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^ meta.column-name.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^^^^^^^^^^ meta.column-name.sql
)
-- <- meta.statement.select.sql meta.clause.with.sql punctuation.section.group.end.sql
SELECT ManagerID, EmployeeID, Title, EmployeeLevel
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^^^^^^ meta.column-name.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^ meta.column-name.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^^^^^^^^ meta.column-name.sql
FROM DirectReports
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^ meta.table-name.sql
ORDER BY ManagerID
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^^^^^^^^^ meta.column-name.sql
OPTION (MAXRECURSION 3)
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml
--     ^ meta.group punctuation.section.group.begin
--      ^^^^^^^^^^^^ meta.group constant.language.with
--                   ^ meta.group constant.language.with
--                    ^ meta.group punctuation.section.group.end

-- WITH <common table expression> <select statement>
WITH cte_table AS ( SELECT blah )
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                  ^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                              ^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
-- ^ keyword.other.dml
--   ^^^^^^^^^ meta.cte-table-name
--             ^^ keyword.operator.assignment.as
--                ^ meta.group punctuation.section.group.begin
--                  ^^^^^^ meta.group keyword.other.verb.dml.sql
--                         ^^^^ meta.group meta.column-name
--                              ^ meta.group punctuation.section.group.end
SELECT cte_table.* FROM cte_table
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^^ meta.column-name
--               ^ constant.other.wildcard.asterisk
--                 ^^^^ keyword.other.dml
--                      ^^^^^^^^^ meta.table-name

-- ; WITH <common table expression> , <common table expression> <select statement>
;WITH A AS
--^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
-- <- punctuation.terminator.statement.sql - meta.statement
--^^^ keyword.other.dml.sql
--    ^ meta.cte-table-name.sql
--      ^^ keyword.operator.assignment.as.sql
    (
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^ meta.statement.select.sql meta.clause.with.sql
--  ^ punctuation.section.group.begin.sql
        SELECT
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--      ^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^^ keyword.other.verb.dml.sql
            Foo.ID AS [FooID],
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^ meta.column-name.sql
--             ^ meta.column-name.sql punctuation.accessor.dot.sql
--              ^^ meta.column-name.sql
--                 ^^ keyword.operator.assignment.as.sql
--                    ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                     ^^^^^ meta.alias.column.sql
--                          ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                           ^ punctuation.separator.sequence.sql
            Character,
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^^^^^ meta.column-name.sql
--                   ^ punctuation.separator.sequence.sql
            Universe,
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^^^^ meta.column-name.sql
--                  ^ punctuation.separator.sequence.sql
            COUNT(Bar.*) AS BarCount
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^ support.function.aggregate.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^ meta.column-name.sql
--                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                    ^ meta.column-name.sql constant.other.wildcard.asterisk.sql
--                     ^ punctuation.section.arguments.end.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^^^^^^^^ meta.alias.column.sql
        FROM
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^ keyword.other.dml.sql
            Foo
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^ meta.table-name.sql
            LEFT JOIN Bar B WITH (NOLOCK) ON B.Something = 1 AND B.Example = Foo.Example AND B.[When] >= @intervalDate_Start AND B.[When] < @intervalDate_End
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                          ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.clause.with.sql
--                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^ keyword.other.dml.sql
--               ^^^^ keyword.other.dml.sql
--                    ^^^ meta.table-name.sql
--                        ^ meta.alias.table.sql
--                          ^^^^ keyword.other.dml.sql
--                               ^ punctuation.section.group.begin.sql
--                                ^^^^^^ constant.language.with.tsql
--                                      ^ punctuation.section.group.end.sql
--                                        ^^ keyword.control.conditional.sql
--                                           ^ meta.column-name.sql
--                                            ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                             ^^^^^^^^^ meta.column-name.sql
--                                                       ^ keyword.operator.comparison.sql
--                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                           ^^^ keyword.operator.logical.sql
--                                                               ^ meta.column-name.sql
--                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                 ^^^^^^^ meta.column-name.sql
--                                                                         ^ keyword.operator.comparison.sql
--                                                                           ^^^ meta.column-name.sql
--                                                                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                               ^^^^^^^ meta.column-name.sql
--                                                                                       ^^^ keyword.operator.logical.sql
--                                                                                           ^ meta.column-name.sql
--                                                                                            ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                             ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                                                                              ^^^^ meta.column-name.sql
--                                                                                                  ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                                                                                    ^^ keyword.operator.comparison.sql
--                                                                                                       ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                                                                        ^^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                                                                                                                           ^^^ keyword.operator.logical.sql
--                                                                                                                               ^ meta.column-name.sql
--                                                                                                                                ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                                                                                                 ^ meta.column-name.sql punctuation.definition.identifier.begin.sql
--                                                                                                                                  ^^^^ meta.column-name.sql
--                                                                                                                                      ^ meta.column-name.sql punctuation.definition.identifier.end.sql
--                                                                                                                                        ^ keyword.operator.comparison.sql
--                                                                                                                                          ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                                                                                                           ^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
        WHERE
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^ keyword.other.dml.sql
            @intervalDate_Start <= Foo.CreationTime AND Foo.CreationTime < @intervalDate_End
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--           ^^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                              ^^ keyword.operator.comparison.sql
--                                 ^^^ meta.column-name.sql
--                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                     ^^^^^^^^^^^^ meta.column-name.sql
--                                                  ^^^ keyword.operator.logical.sql
--                                                      ^^^ meta.column-name.sql
--                                                         ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                          ^^^^^^^^^^^^ meta.column-name.sql
--                                                                       ^ keyword.operator.comparison.sql
--                                                                         ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                                          ^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
        GROUP BY
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^ keyword.other.dml.sql
--            ^^ keyword.other.dml.sql
            ISNULL(Foo.Example, Foo.ID)
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^^ support.function.sql
--                ^ punctuation.section.arguments.begin.sql
--                 ^^^ meta.column-name.sql
--                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                     ^^^^^^^ meta.column-name.sql
--                            ^ punctuation.separator.arguments.sql
--                              ^^^ meta.column-name.sql
--                                 ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                  ^^ meta.column-name.sql
--                                    ^ punctuation.section.arguments.end.sql
    ),
-- <- meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--^^ meta.statement.select.sql meta.clause.with.sql meta.statement.select.sql
--  ^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--  ^ punctuation.section.group.end.sql
--   ^ punctuation.separator.sequence.cte.sql
    B AS
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^ meta.statement.select.sql meta.clause.with.sql
--  ^ meta.cte-table-name
--    ^^ keyword.operator.assignment.as
    (
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^ meta.statement.select.sql meta.clause.with.sql
--  ^ punctuation.section.group.begin.sql
        SELECT
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--      ^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^^ meta.group keyword.other.verb.dml.sql
            FooID,
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^ meta.column-name.sql
--               ^ punctuation.separator.sequence.sql
            CASE WHEN Character = 'Zoidberg'
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql - meta.statement.conditional
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--          ^^^^ keyword.control.conditional.case.sql
--               ^^^^ keyword.control.conditional.when.sql
--                    ^^^^^^^^^ meta.column-name.sql
--                              ^ keyword.operator.comparison.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
                THEN
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--              ^^^^ keyword.control.conditional.then.sql
                    CASE WHEN SUBSTRING(Universe, 1, 3) IN ('140', '170','290','235')
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--                  ^^^^ keyword.control.conditional.case.sql
--                       ^^^^ keyword.control.conditional.when.sql
--                            ^^^^^^^^^ support.function.sql
--                                     ^ punctuation.section.arguments.begin.sql
--                                      ^^^^^^^^ meta.column-name.sql
--                                              ^ punctuation.separator.arguments.sql
--                                                ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                 ^ punctuation.separator.arguments.sql
--                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                    ^ punctuation.section.arguments.end.sql
--                                                      ^^ keyword.operator.comparison.sql
--                                                         ^ punctuation.section.group.begin.sql
--                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                           ^^^ meta.string.sql string.quoted.single.sql
--                                                              ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                               ^ punctuation.separator.sequence.sql
--                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                  ^^^ meta.string.sql string.quoted.single.sql
--                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                      ^ punctuation.separator.sequence.sql
--                                                                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                        ^^^ meta.string.sql string.quoted.single.sql
--                                                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                            ^ punctuation.separator.sequence.sql
--                                                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                              ^^^ meta.string.sql string.quoted.single.sql
--                                                                                 ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                  ^ punctuation.section.group.end.sql
                        THEN 'Futurama'
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--                      ^^^^ keyword.control.conditional.then.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
                        ELSE 'Pasturama'
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--                      ^^^^ keyword.control.conditional.else.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
                    END
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--                  ^^^ keyword.control.conditional.end.sql
                ELSE Universe
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--              ^^^^ keyword.control.conditional.else.sql
--                   ^^^^^^^^ meta.column-name.sql
            END AS Universe,
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--             ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql - meta.statement.conditional.case
--          ^^^ keyword.control.conditional.end.sql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^^^ meta.alias.column.sql
--                         ^ punctuation.separator.sequence.sql
            BarCount
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^^^^ meta.column-name.sql
        FROM
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^ keyword.other.dml.sql
            A a
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^ meta.table-name.sql
--            ^ meta.alias.table.sql
    )
-- <- meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^ meta.statement.select.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--  ^ punctuation.section.group.end.sql
    SELECT
-- <- meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--  ^^^^^^ meta.statement.select.sql - meta.clause.with
--  ^^^^^^ keyword.other.verb.dml.sql
        *
-- <- meta.statement.select.sql
--^^^^^^^ meta.statement.select.sql
--      ^ constant.other.wildcard.asterisk.sql
    FROM
-- <- meta.statement.select.sql
--^^^^^^ meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
        B
-- <- meta.statement.select.sql
--^^^^^^^ meta.statement.select.sql
--      ^ meta.table-name.sql
    ORDER BY Universe DESC
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^ keyword.other.dml.sql
--           ^^^^^^^^ meta.column-name.sql
--                    ^^^^ keyword.other.order.sql


-- CREATE TABLE <table name> ( <column name> <data type> PRIMARY KEY ,
--   <delimited identifier> <data type> ( <length> ) )
CREATE TABLE foo (id [int] PRIMARY KEY, [test me] [varchar] (5))
-- <- meta.statement.create.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
-- ^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other
--           ^^^ entity.name.struct
--               ^ punctuation.section.group.begin
--                ^^ meta.column-name
--                   ^^^^^ storage.type
--                         ^^^^^^^ storage.modifier
--                                 ^^^ storage.modifier
--                                    ^ punctuation.separator.sequence
--                                      ^^^^^^^^^ meta.column-name
--                                                ^^^^^^^^^^^^^ storage.type
--                                                           ^ constant.numeric
--                                                             ^ punctuation.section.group.end
GO
-- <- keyword.control.flow.go
-- CREATE TABLE <table name> ( <delimited identifier> <data type> PRIMARY KEY ,
--   <delimited identifier> ... ) ;
CREATE TABLE foo ([int] [int] PRIMARY KEY, [test'hello¬world'@"me"] [varchar] (5));
-- <- meta.statement.create.sql keyword.other.verb.ddl.sql - meta.table
--^^^^^ meta.statement.create.sql - meta.table
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.table.sql
--                                                                                ^ - meta.statement
--^^^^ keyword.other.verb.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--               ^ punctuation.section.group.begin.sql
--                ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--                 ^^^ meta.column-name.sql variable.other.member.declaration.sql
--                    ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--                      ^^^^^ storage.type
--                            ^^^^^^^ storage.modifier.sql
--                                    ^^^ storage.modifier.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^^^^^^^^^^^^^^^^^ meta.column-name
--                                                                  ^ storage.type.sql
--                                                                   ^^^^^^^^ storage.type.sql
--                                                                            ^ storage.type.sql punctuation.section.group.begin.tsql
--                                                                             ^ storage.type.sql constant.numeric.sql
--                                                                              ^ storage.type.sql punctuation.section.group.end.tsql
--                                                                               ^ punctuation.section.group.end.sql
--                                                                                ^ punctuation.terminator.statement.sql

-- WITH XMLNAMESPACES ( '<uri>' AS <prefix> ) <select statement> FOR XML RAW ( '<element name>' ) ,
--   ELEMENTS ;
WITH XMLNAMESPACES ('uri' as ns1)
-- <- meta.statement.select.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^ meta.cte-table-name.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^ meta.string.sql string.quoted.single.sql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^^ keyword.operator.assignment.as.sql
--                           ^^^ meta.alias.column.sql
--                              ^ punctuation.section.group.end.sql
SELECT ProductID as 'ns1:ProductID',
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ meta.column-name.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                   ^^^^^^^^^^^^^ meta.alias.column.sql
--                                ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                                 ^ punctuation.separator.sequence.sql
       Name      as 'ns1:Name',
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^ meta.column-name.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                   ^^^^^^^^ meta.alias.column.sql
--                           ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                            ^ punctuation.separator.sequence.sql
       Color     as 'ns1:Color'
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--     ^^^^^ meta.column-name.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                   ^^^^^^^^^ meta.alias.column.sql
--                            ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
FROM  Production.Product
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--    ^^^^^^^^^^ meta.table-name.sql
--              ^ meta.table-name.sql punctuation.accessor.dot.sql
--               ^^^^^^^ meta.table-name.sql
WHERE ProductID IN (316, 317)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^^^^^ meta.column-name.sql
--              ^^ keyword.operator.comparison.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.section.group.end.sql
FOR XML RAW ('ns1:Prod'), ELEMENTS;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                ^ - meta.statement
--^ keyword.other.dml.sql
--  ^^^ keyword.other.dml.tsql
--      ^^^ storage.modifier.tsql
--          ^ punctuation.section.group.begin.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^ punctuation.section.group.end.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^^^^^^ storage.modifier.tsql
--                                ^ punctuation.terminator.statement.sql

-- WITH XMLNAMESPACES ( '<uri>' AS <prefix> , ... , DEFAULT '<uri>' ) <select statement>
--   FOR XML RAW ( '<element name>' ) , ROOT ( '<root name>' ) , ELEMENTS ;
WITH XMLNAMESPACES ('uri1' as ns1,
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
-- ^ keyword.other.dml
--   ^^^^^^^^^^^^^ meta.cte-table-name.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^^ keyword.operator.assignment.as.sql
--                            ^^^ meta.alias.column.sql
--                               ^ punctuation.separator.sequence.sql
                    'uri2' as ns2,
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^^ keyword.operator.assignment.as.sql
--                            ^^^ meta.alias.column.sql
--                               ^ punctuation.separator.sequence.sql
                    DEFAULT 'uri2')
-- <- meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns
--                  ^^^^^^^ constant.language.default.sql
--                          ^^^^^^ meta.string string.quoted.single
--                                ^ punctuation.section.group.end
--                                 ^ - meta.group.table-columns
SELECT ProductID,
-- <- meta.statement.select.sql keyword.other.verb.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.verb.dml.sql
--     ^^^^^^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
      Name,
-- <- meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql
--    ^^^^ meta.column-name.sql
--        ^ punctuation.separator.sequence.sql
      Color
-- <- meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql
--    ^^^^^ meta.column-name.sql
FROM Production.Product
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^ meta.table-name.sql
--             ^ meta.table-name.sql punctuation.accessor.dot.sql
--              ^^^^^^^ meta.table-name.sql
WHERE ProductID IN (316, 317)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^^^^^ meta.column-name.sql
--              ^^ keyword.operator.comparison.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.section.group.end.sql
FOR XML RAW ('ns1:Product'), ROOT('ns2:root'), ELEMENTS;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                     ^ - meta.statement
--^ keyword.other.dml.sql
--  ^^^ keyword.other.dml.tsql
--      ^^^ storage.modifier.tsql
--          ^ punctuation.section.group.begin.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.section.group.end.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^^ storage.modifier.tsql
--                               ^ punctuation.section.group.begin.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.section.group.end.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^^^^^^^^ storage.modifier.tsql
--                                                     ^ punctuation.terminator.statement.sql
