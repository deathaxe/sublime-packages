-- SYNTAX TEST "Packages/SQL/TSQL.sublime-syntax"

-- ----------------------------------------------------------------------------
-- Expressions
-- ----------------------------------------------------------------------------

-- Test incomplete table alias assignment
JOIN table AS WHERE
-- <- keyword.other.dml.sql
--^^ keyword.other.dml.sql
--   ^^^^^ meta.table-name.sql
--         ^^ keyword.operator.assignment.as.sql
--            ^^^^^ keyword.other.dml.sql

--------

USE AdventureWorks2012;
-- <- meta.statement.use.sql keyword.context.tsql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.use.sql
--                    ^ - meta.statement
--^ keyword.context.tsql
--  ^^^^^^^^^^^^^^^^^^ meta.database-name.sql
--                    ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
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
-- ^^^^^^^^^^^^^^^^^^^^^ meta.table.sql meta.group.table-columns.sql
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
--  ^^^^^^^^^^^ meta.table.sql meta.group.table-columns.sql storage.modifier.sql
--              ^ punctuation.section.group.begin.sql
--               ^^^^^ meta.column-name.sql
--                    ^ punctuation.section.group.end.sql
--                     ^ meta.table.sql meta.group.table-columns.sql punctuation.section.group.end.sql
--                      ^ punctuation.terminator.statement.sql - meta.group
UPDATE TOP (10) HumanResources.Employee
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
-- ^^^ keyword.other.dml
--     ^^^ keyword.other.dml
--         ^^^^ meta.group
--         ^ punctuation.section.parens.begin
--          ^^ meta.number.integer.decimal constant.numeric.value
--            ^ punctuation.section.parens.end
--              ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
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
--Display the result set of the table variable.
SELECT EmpID, OldVacationHours, NewVacationHours, ModifiedDate
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--Display the result set of the table.
--Note that ModifiedDate reflects the value generated by an
--AFTER UPDATE trigger.
SELECT TOP 10 percent BusinessEntityID, VacationHours, ModifiedDate
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^ keyword.other.dml
--         ^^ meta.number.integer.decimal constant.numeric.value
--            ^^^^^^^ keyword.other.dml
--                    ^^^^^^^^^^^^^^^^ meta.column-name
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
DECLARE @XmlDocumentHandle int
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                         ^^^ storage.type.sql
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
-- Create an internal representation of the XML document.
EXEC sp_xml_preparedocument @XmlDocumentHandle OUTPUT, @XmlDocument
-- <- meta.statement.execute.sql keyword.control.flow.execute.tsql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^ keyword.control.flow.execute.tsql
--   ^^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name.sql
--                          ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                           ^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                                             ^^^^^^ storage.modifier.output.tsql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                      ^^^^^^^^^^^ variable.other.readwrite.sql
-- Execute a SELECT statement using OPENXML rowset provider.
SELECT    *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
EXEC sp_xml_removedocument @XmlDocumentHandle
-- <- meta.statement.execute.sql keyword.control.flow.execute
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--  ^ - meta.procedure-name
--   ^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name
--                        ^ - meta.procedure-name
--                         ^ variable.other.readwrite punctuation.definition.variable
--                          ^^^^^^^^^^^^^^^^^ variable.other.readwrite - punctuation

--Create an internal representation of the XML document.
EXEC sp_xml_preparedocument @idoc OUTPUT, @doc;
-- <- meta.statement.execute.sql keyword.control.flow.execute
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

    CURRENT_USER SESSION_USER SYSTEM_USER USER
--  ^^^^^^^^^^^^ support.function.user.sql
--               ^^^^^^^^^^^^ support.function.user.sql
--                            ^^^^^^^^^^^ support.function.user.sql
--                                        ^^^^ support.function.user.sql

-- ----------------------------------------------------------------------------
-- ALTER PROCEDURE statements
-- ----------------------------------------------------------------------------

---------------
ALTER PROC CreateOrAlterDemo
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl
--    ^^^^ keyword.other.ddl
--         ^^^^^^^^^^^^^^^^^ meta.procedure-name
 @Count SMALLINT
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^ meta.statement.alter.sql
--^^^^^ variable.parameter.tsql
--      ^^^^^^^^ storage.type.sql
,@Other INT OUTPUT
-- <- meta.statement.alter.sql punctuation.separator.sequence
--^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--^^^^^ variable.parameter
--      ^^^ storage.type
--          ^^^^^^ storage.modifier.output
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
-- ALTER ROLE statements
-- ----------------------------------------------------------------------------

ALTER ROLE buyers WITH NAME = purchasing;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.clause.with
--                ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.clause.with.sql
--                                      ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^ meta.other-name.sql
--                ^^^^ keyword.other.dml.sql
--                     ^^^^ constant.language.with.tsql
--                          ^ keyword.operator.assignment.tsql
--                            ^^^^^^^^^^ string.unquoted.tsql
--                                      ^ punctuation.terminator.statement.sql

ALTER ROLE Sales ADD MEMBER Barry;
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                               ^ - meta.statement
--^^^ keyword.other.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^ meta.other-name.sql
--               ^^^ keyword.other.ddl.sql
--                   ^^^^^^ keyword.other.ddl.sql
--                          ^^^^^ meta.username.sql
--                               ^ punctuation.terminator.statement.sql
ALTER ROLE Sales DROP MEMBER Barry;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.statement.drop
--               ^^^^^^^^^^^^^^^^^ meta.statement.drop.sql - meta.statement.alter
--                                ^ - meta.statement
--^^^ keyword.other.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^ meta.other-name.sql
--               ^^^^ keyword.other.ddl.sql
--                    ^^^^^^ keyword.other.ddl.sql
--                           ^^^^^ meta.other-name.sql
--                                ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- ALTER TABLE statements
-- ----------------------------------------------------------------------------

alter table foo
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^^^^^^^^^^^^ meta.statement.alter.sql
--          ^^^ meta.statement.alter meta.table-name
-- ^^ keyword.other.ddl.sql
--   ^ - keyword
--    ^^^^^ keyword.other.ddl.sql
--         ^ - keyword
add bar uniqueidentifier
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--^ keyword.other.ddl.sql
--  ^^^ meta.column-name
--      ^^^^^^^^^^^^^^^^ storage.type

alter table foo
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--   ^ - keyword
--    ^^^^^ keyword.other.ddl.sql
--         ^ - keyword
--          ^^^ meta.table-name
alter column bar uniqueidentifier not null
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
-- ^^ keyword.other.ddl.sql
--   ^ - keyword
--    ^^^^^^ keyword.other.ddl.sql
--          ^ - keyword
--           ^^^ meta.column-name
--               ^^^^^^^^^^^^^^^^ storage.type
--                                ^^^ keyword.operator.logical
--                                    ^^^^ constant.language.null

ALTER TABLE inventory
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^ meta.table-name.sql
ADD CONSTRAINT fk_inv_product_id
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--^ keyword.other.ddl.sql
-- ^ - keyword
--  ^^^^^^^^^^ keyword.other.ddl.sql
--            ^ - keyword
--             ^^^^^^^^^^^^^^^^^ meta.constraint-name
    FOREIGN KEY (product_id)
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^^^^^^ storage.modifier
--              ^ punctuation.section.group.begin
--               ^^^^^^^^^^ meta.column-name
--                         ^ punctuation.section.group.end.sql
    REFERENCES products (product_id)
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^^^^^ storage.modifier
--                      ^ punctuation.section.group.begin
--                       ^^^^^^^^^^ meta.column-name
--                                 ^ punctuation.section.group.end
    ON DELETE CASCADE;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                   ^ - meta.statement
--  ^^ keyword.other.sql
--     ^^^^^^ keyword.other.sql
--            ^^^^^^^ storage.modifier.sql
--                   ^ punctuation.terminator.statement

ALTER TABLE a.b WITH CHECK
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.clause.with
--              ^^^^^^^^^^ meta.statement.alter.sql meta.clause.with.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^ meta.table-name.sql
--           ^ meta.table-name.sql punctuation.accessor.dot.sql
--            ^ meta.table-name.sql
--              ^^^^ keyword.other.ddl.tsql
--                   ^^^^^ constant.language.with.tsql
    ADD CONSTRAINT fk_b_c
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^ keyword.other.ddl.sql
--                 ^^^^^^ meta.constraint-name.sql
    FOREIGN KEY (some_id) REFERENCES a.c (some_id);
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                                ^ - meta.statement
--  ^^^^^^^^^^^ storage.modifier.sql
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

ALTER TABLE schema.table
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^ meta.table-name.sql
--                ^ meta.table-name.sql punctuation.accessor.dot.sql
--                 ^^^^^ meta.table-name.sql
    ADD sequence smallint NOT NULL;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                ^ - meta.statement
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^ meta.column-name.sql
--               ^^^^^^^^ storage.type.sql
--                        ^^^ keyword.operator.logical.sql
--                            ^^^^ constant.language.null.sql
--                                ^ punctuation.terminator.statement.sql

ALTER TABLE schema.table
-- <- meta.statement.alter.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--^^^ keyword.other.ddl.sql
--    ^^^^^ keyword.other.ddl.sql
--          ^^^^^^ meta.table-name.sql
--                ^ meta.table-name.sql punctuation.accessor.dot.sql
--                 ^^^^^ meta.table-name.sql
    ADD constraint_not bit;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                        ^ - meta.statement
--  ^^^ keyword.other.ddl.sql
--      ^^^^^^^^^^^^^^ meta.column-name.sql
--                     ^^^ storage.type.sql
--                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- BEGIN statements
-- ----------------------------------------------------------------------------

BEGIN TRY
--^^^^^^^ meta.block.sql
-- <- meta.block.sql keyword.control.exception
-- ^^^^^^ keyword.control.exception
    -- Generate divide-by-zero error.
    SELECT 1/0;
--  ^^^^^^^^^^ meta.statement.select.sql
--            ^ - meta.statement
--  ^^^^^^ keyword.other.dml.sql
--         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--          ^ keyword.operator.arithmetic.sql
--           ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--            ^ punctuation.terminator.statement.sql
END TRY
--^^^^^ meta.block.sql
-- <- meta.block.sql keyword.control.exception
-- ^^^^ keyword.control.exception
BEGIN CATCH
--^^^^^^^^^ meta.block.sql
-- <- meta.block.sql keyword.control.exception
-- ^^^^^^^^ keyword.control.exception
    -- Execute error retrieval routine.
    EXECUTE usp_GetErrorInfo;
--  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                          ^ - meta.statement
--  ^^^^^^^ keyword.control.flow.execute.tsql
--          ^^^^^^^^^^^^^^^^ meta.procedure-name.sql
--                          ^ punctuation.terminator.statement.sql
END CATCH;
--^^^^^^^ meta.block.sql
--       ^ - meta.block.sql
-- <- meta.block.sql keyword.control.exception
-- ^^^^^^ keyword.control.exception
--       ^ punctuation.terminator.statement.sql

BEGIN
--^^^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.begin
    WAITFOR DELAY '02:00';
--  ^^^^^^^ keyword.control.flow.waitfor
--          ^^^^^ storage.type
--                ^^^^^^^ meta.string string.quoted.single
--                       ^ punctuation.terminator.statement
    EXECUTE sp_helpdb;
--  ^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                   ^ - meta.statement
--  ^^^^^^^ keyword.control.flow.execute
--          ^^^^^^^^^ meta.procedure-name
--                   ^ punctuation.terminator.statement.sql
END;
--^ meta.block.sql
-- ^ - meta.block.sql
-- <- meta.block.sql keyword.control.flow.end.sql
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

BEGIN
--^^^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.begin
    WAITFOR TIME '22:20';
--  ^^^^^^^ keyword.control.flow.waitfor
--          ^^^^ storage.type
--               ^^^^^^^ meta.string string.quoted.single
--                      ^ punctuation.terminator.statement
    EXECUTE sp_helpdb;
--  ^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--                   ^ - meta.statement
--  ^^^^^^^ keyword.control.flow.execute
--          ^^^^^^^^^ meta.procedure-name
--                   ^ punctuation.terminator.statement.sql
END;
--^ meta.block.sql
-- ^ - meta.block.sql
-- <- meta.block.sql keyword.control.flow.end.sql
--^ keyword.control.flow.end.sql
-- ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CLOSE statements
-- ----------------------------------------------------------------------------

CLOSE db_cursor
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^^ keyword.other
--    ^^^^^^^^^ meta.cursor-name
DEALLOCATE db_cursor
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^^^^^^^ keyword.other
--         ^^^^^^^^^ meta.cursor-name
GO
-- <- keyword.control.flow.go.tsql
-------

-- ----------------------------------------------------------------------------
-- CREATE FUNCTION statements
-- ----------------------------------------------------------------------------

CREATE FUNCTION dbo.fn_GetAllEmployeeOfADepartment(@DeptID AS INT)
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.group
--                                                ^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql meta.group.sql
--^^^^ keyword.other.ddl.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^ meta.statement.create.sql
--^^^^^ keyword.other
--      ^^^^^ storage.type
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
-- ^^^^^^ keyword.other.dml.sql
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

CREATE FUNCTION foo() RETURNS @MyType
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^^ meta.group.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^^^ keyword.other.ddl.sql
--                            ^^^^^^^ support.type.sql variable.other.readwrite.sql

CREATE FUNCTION foo() RETURNS My@TypeName
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^^ meta.group.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^ punctuation.section.group.end.sql
--                    ^^^^^^^ keyword.other.ddl.sql
--                            ^^ support.type.sql - variable
--                              ^^^^^^^^^ support.type.sql variable.other.readwrite.sql

CREATE FUNCTION dbo.select_something (@input some_type READONLY) RETURNS TABLE
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^ entity.name.function.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^^^^^^^ entity.name.function.sql
--                                   ^ punctuation.section.group.begin.sql
--                                    ^^^^^^ variable.parameter.sql - support
--                                           ^^^^^^^^^ support.type.sql
--                                                     ^^^^^^^^ storage.modifier.tsql - support
--                                                             ^ punctuation.section.group.end.sql
--                                                               ^^^^^^^ keyword.other.ddl.sql
--                                                                       ^^^^^ storage.type.sql
    RETURN SELECT * FROM @input
-- <- meta.statement.create.sql
--^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--         ^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^^ keyword.control.flow.return.sql
--         ^^^^^^ keyword.other.dml.sql
--                ^ constant.other.wildcard.asterisk.sql
--                  ^^^^ keyword.other.dml.sql
--                       ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--                        ^^^^^ meta.table-name.sql variable.other.readwrite.sql
;
-- <- meta.statement.create.sql punctuation.terminator.statement.sql


CREATE FUNCTION dbo.select_something_else (@input int, @another_input char(2)) RETURNS TABLE
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^ entity.name.function.sql
--                 ^ entity.name.function.sql punctuation.accessor.dot.sql
--                  ^^^^^^^^^^^^^^^^^^^^^ entity.name.function.sql
--                                        ^ punctuation.section.group.begin.sql
--                                         ^ variable.parameter.sql punctuation.definition.variable.tsql
--                                          ^^^^^ variable.parameter.sql
--                                                ^^^ storage.type.sql
--                                                   ^ punctuation.separator.sequence.sql
--                                                     ^^^^^^^^^^^^^^ variable.parameter.sql
--                                                     ^ punctuation.definition.variable.tsql
--                                                                    ^^^^^^^ storage.type.sql
--                                                                           ^ punctuation.section.group.end.sql
--                                                                             ^^^^^^^ keyword.other.ddl.sql
--                                                                                     ^^^^^ storage.type.sql
    RETURN SELECT @input, @another_input
-- <- meta.statement.create.sql
--^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--  ^^^^^^ keyword.control.flow.return.sql
--         ^^^^^^ keyword.other.dml.sql
--                ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                 ^^^^^ variable.other.readwrite.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                         ^^^^^^^^^^^^^ variable.other.readwrite.sql
;
-- <- meta.statement.create.sql punctuation.terminator.statement.sql

SELECT * FROM Department D
-- <- meta.statement.create.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ meta.table-name.sql
--                       ^ meta.alias.table.sql
CROSS APPLY dbo.fn_GetAllEmployeeOfADepartment(D.DepartmentID) AS func_call_results_table
-- <- meta.statement.create.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call support.function
--                                            ^^^^^^^^^^^^^^^^ meta.group
--                                            ^ punctuation.section.arguments.begin
--                                             ^^^^^^^^^^^^^^ meta.column-name
--                                                           ^ punctuation.section.arguments.end
--                                                             ^^ keyword.operator.assignment.as - meta.function-call
--                                                                ^^^^^^^^^^^^^^^^^^^^^^^ meta.alias.table
GO
-- <- keyword.control.flow.go.tsql

CREATE FUNCTION f (@x INT) RETURNS TABLE AS RETURN (SELECT @x AS x)
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--                                                  ^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.sql meta.statement.select.sql
--                                                                ^ meta.statement.create.sql - meta.statement.select
--^^^^ keyword.other.ddl.sql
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
--                                                  ^^^^^^ keyword.other.dml.sql
--                                                         ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                          ^ variable.other.readwrite.sql
--                                                            ^^ keyword.operator.assignment.as.sql
--                                                               ^ meta.alias.column.sql
--                                                                ^ punctuation.section.group.end.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ----------------------------------------------------------------------------
-- CREATE INDEX statements
-- ----------------------------------------------------------------------------

CREATE NONCLUSTERED INDEX IX_Address_PostalCode
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^^^^^ keyword.other.ddl.sql
--                  ^^^^^ keyword.other.ddl.sql
--                        ^^^^^^^^^^^^^^^^^^^^^ entity.name.struct.index.sql
ON Person.Address (PostalCode)
-- <- meta.statement.create.sql keyword.other
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^^^^^^ meta.table-name
--                ^ punctuation.section.group.begin
--                 ^^^^^^^^^^ meta.column-name
--                           ^ punctuation.section.group.end
INCLUDE (AddressLine1, AddressLine2, City, StateProvinceID)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^ keyword.other.dml.sql
--    ^^^^^^^^^^^ meta.column-name.sql
--                ^ keyword.operator.comparison.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql

  /**/
--^^^^ comment.block - comment.block.documentation
--^^ punctuation.definition.comment.begin
--  ^^ punctuation.definition.comment.end

  /***/
--^^^ comment.block.documentation punctuation.definition.comment.begin
--   ^^ comment.block.documentation punctuation.definition.comment.end

  /****/
--^^^^ comment.block.documentation punctuation.definition.comment.begin
--    ^^ comment.block.documentation punctuation.definition.comment.end

  /***
   ***
-- ^ comment.block.documentation punctuation.definition.comment
    ^^ - punctuation
   ***/
-- ^^^^ comment.block.documentation punctuation.definition.comment.end

CREATE CLUSTERED INDEX ix_some_table_some_field_another_field ON dbo.some_table (some_field, another_field);
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                                                         ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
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

CREATE NONCLUSTERED INDEX i ON t (a) INCLUDE (b) WHERE a > 0
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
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

-- ----------------------------------------------------------------------------
-- CREATE PROCEDURE statements
-- ----------------------------------------------------------------------------

CREATE OR ALTER PROC CreateOrAlterDemo
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^^^^ keyword.other.ddl
--              ^^^^ keyword.other
--                   ^^^^^^^^^^^^^^^^^ entity.name.function.sql
 @Count SMALLINT
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^^ variable.parameter.tsql
--      ^^^^^^^^ storage.type.sql
,@Other INT OUTPUT
-- <- meta.statement.create.sql punctuation.separator.sequence
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^^ variable.parameter
--      ^^^ storage.type
--          ^^^^^^ storage.modifier.output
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
-- ^^^^^^ keyword.other.dml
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

CREATE PROCEDURE [blah].[test]
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql punctuation.definition.identifier.begin.sql
--                ^^^^ entity.name.function.sql
--                    ^ entity.name.function.sql punctuation.definition.identifier.end.sql
--                     ^ entity.name.function.sql punctuation.accessor.dot.sql
--                      ^ entity.name.function.sql punctuation.definition.identifier.begin.sql
--                       ^^^^ entity.name.function.sql
--                           ^ entity.name.function.sql punctuation.definition.identifier.end.sql
    @input1 INT,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ variable.parameter.tsql punctuation.definition.variable.tsql
--   ^^^^^^ variable.parameter.tsql
--          ^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    @input2 [VARCHAR]( MAX )
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ variable.parameter.tsql punctuation.definition.variable.tsql
--   ^^^^^^ variable.parameter.tsql
--          ^^^^^^^^^^^^^^^^ storage.type
--                     ^^^ constant.language.max
AS
-- <- meta.statement.create.sql keyword.operator.assignment.as.sql
;WITH CTE AS (SELECT @input1 AS Input1) UPDATE Blah SET X = CTE.Input1 FROM CTE JOIN X ON X.Nonsense = 12.6
-- <- meta.statement.create.sql punctuation.terminator.statement
--^^^^^^^^^^^^ meta.statement.create.sql meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--            ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                                    ^^ meta.statement.create.sql meta.statement.with.sql meta.clause.with.sql - meta.statement.select - meta.statement.update
--                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.with.sql meta.statement.update.sql - meta.clause.with
--^^^ keyword.other.dml
--    ^^^ meta.cte-table-name
--        ^^ keyword.operator.assignment.as
--           ^ punctuation.section.group.begin.sql
--            ^^^^^^ keyword.other.dml.sql
--                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                    ^^^^^^ variable.other.readwrite.sql
--                           ^^ keyword.operator.assignment.as.sql
--                              ^^^^^^ meta.alias.column.sql
--                                    ^ punctuation.section.group.end.sql
--                                      ^^^^^^ keyword.other.dml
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

IF OBJECT_ID('tempdb..import') IS NOT NULL
-- <- meta.statement.create.sql keyword.control.conditional.if.tsql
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
-- <- meta.statement.create.sql
--^^ meta.statement.create.sql - meta.statement.drop
--  ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.drop.sql
--  ^^^^ keyword.other.ddl.sql
--       ^^^^^ keyword.other.ddl.sql
    --         ^^^^^^^^^^^^^^ meta.table-name
    --               ^^ punctuation.accessor.dot
GO
-- <- keyword.control.flow.go.tsql
CREATE TABLE tempdb..[import] (a varchar(10), b varchar(20) null)
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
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
-- import file
BULK INSERT
-- <- meta.statement.bulk-insert.sql
--^^^^^^^^^ meta.statement.bulk-insert.sql
--^^^^^^^^^ keyword.other
    tempdb..import
-- <- meta.statement.bulk-insert.sql
--^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql
--  ^^^^^^ meta.column-name.sql
--        ^^ meta.column-name.sql punctuation.accessor.dot.sql
--          ^^^^^^ meta.column-name.sql
FROM
-- <- meta.statement.bulk-insert.sql keyword.other.dml.sql
--^^ meta.statement.bulk-insert.sql
--^^ keyword.other.dml.sql
    'C:\temp_folder\filename.txt'
-- <- meta.statement.bulk-insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.bulk-insert.sql
--  ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                              ^ meta.table-name.sql punctuation.definition.identifier.end.sql
WITH (
-- <- meta.statement.bulk-insert.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^ meta.statement.bulk-insert.sql meta.clause.with.sql
--^^ keyword.other.dml.sql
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
IF @@ERROR != 0
-- <- keyword.control.conditional
-- ^^^^^^^ support.variable.global
--         ^^ keyword.operator.comparison
--            ^ meta.number.integer.decimal.sql constant.numeric.value.sql
    UPDATE tempdb..continue_script SET proceed = 0
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.update.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^^^^ meta.table-name.sql
--               ^^ meta.table-name.sql punctuation.accessor.dot.sql
--                 ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                 ^^^ keyword.other.dml.sql
--                                     ^^^^^^^ meta.column-name.sql
--                                             ^ keyword.operator.assignment.sql
--                                               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
GO
-- <- keyword.control.flow.go.tsql
IF EXISTS (SELECT proceed FROM tempdb..continue_script WHERE proceed = 0)
--^^^^^^^^^ - meta.statement
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                      ^ - meta.statement
-- <- keyword.control.conditional.if.tsql - meta.statement
-- ^^^^^^ keyword.operator.logical.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.dml.sql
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
--  ^^^^^^ keyword.control.flow.return.tsql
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

SELECT [EmpID]
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
-- ^^^^^^ keyword.other
--        ^^^ keyword.other
--           ^ punctuation.separator.sequence
--             ^^^^^^^^ keyword.other
--                     ^ punctuation.terminator.statement.sql

CREATE PROCEDURE p @x INT
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^ entity.name.function.sql
--                 ^ variable.parameter.tsql punctuation.definition.variable.tsql
--                  ^ variable.parameter.tsql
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
--  ^^^^^^ keyword.other.dml.sql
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

CREATE PROCEDURE dbo.p @a INT, @b INT AS SELECT @a + @b
-- <- meta.statement.create.sql keyword.other.ddl.sql - meta.function
--^^^^^ meta.statement.create.sql - meta.function
--     ^^^^^^^^^^ meta.statement.create.sql meta.function.sql
--               ^^^^^ meta.statement.create.sql meta.function.identifier.sql
--                    ^ meta.statement.create.sql meta.function.sql
--                     ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.parameters.sql
--                                    ^^^ meta.statement.create.sql meta.function.sql
--                                       ^^^^^^^^^^^^^^ meta.statement.create.sql meta.function.body.sql meta.statement.select.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ entity.name.function.sql
--                  ^ entity.name.function.sql punctuation.accessor.dot.sql
--                   ^ entity.name.function.sql
--                     ^ variable.parameter.tsql punctuation.definition.variable.tsql
--                      ^ variable.parameter.tsql
--                        ^^^ storage.type.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^ variable.parameter.tsql punctuation.definition.variable.tsql
--                              ^ variable.parameter.tsql
--                                ^^^ storage.type.sql
--                                    ^^ keyword.operator.assignment.as.sql
--                                       ^^^^^^ keyword.other.dml.sql
--                                              ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                               ^ variable.other.readwrite.sql
--                                                 ^ keyword.operator.arithmetic.sql
--                                                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                    ^ variable.other.readwrite.sql

GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ----------------------------------------------------------------------------
-- CREATE SEQUENCE statements
-- ----------------------------------------------------------------------------

CREATE SEQUENCE s AS INT START WITH 1 INCREMENT BY 1;
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                  ^ - meta.statement
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^ entity.name.struct.other.sql
--                ^^ keyword.operator.assignment.as.sql
--                   ^^^ storage.type.sql
--                       ^^^^^ storage.modifier.sql
--                             ^^^^ keyword.other.tsql
--                                  ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                    ^^^^^^^^^ storage.modifier.sql
--                                              ^^ storage.modifier.sql
--                                                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                  ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE TABLE statements
-- ----------------------------------------------------------------------------

CREATE TABLE dbo.T1 ( column_1 int IDENTITY, column_2 VARCHAR(30));
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                ^ - meta.statement
--^^^^ keyword.other.ddl.sql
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
INSERT T1 VALUES ('Row #1');
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                         ^ - meta.statement
--^^^^ keyword.other.dml
--     ^^ meta.table-name
--        ^^^^^^ keyword.other.dml.II
--               ^ punctuation.section.group.begin.sql
--                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                 ^^^ meta.string.sql string.quoted.single.sql
--                     ^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.section.group.end.sql
--                         ^ punctuation.terminator.statement.sql
INSERT T1 (column_2) VALUES ('Row #2');
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                    ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
SET IDENTITY_INSERT T1 ON;
-- <- meta.statement.set.sql keyword.other.dml
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--  ^^^^^^^^^^^^^^^ constant.language.switch
--                  ^^ meta.table-name
--                     ^^ constant.language.boolean
--                       ^ punctuation.terminator.statement
GO
-- <- keyword.control.flow.go.tsql
INSERT INTO T1 (column_1,column_2)
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.sql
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
SELECT column_1, column_2
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

CREATE TABLE dbo.T1
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^ entity.name.struct.table.sql
--              ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--               ^^ entity.name.struct.table.sql
(
-- <- meta.statement.create.sql meta.group.table-columns punctuation.section.group.begin
    column_1 AS 'Computed column ' + column_2,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name
--           ^^ keyword.operator.assignment.as.sql
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.computed-column-definition
--              ^^^^^^^^^^^^^^^^^^ string.quoted.single
--                                 ^ keyword.operator.arithmetic
--                                   ^^^^^^^^ meta.column-name
--                                           ^ punctuation.separator.sequence - meta.computed-column-definition
    column_2 varchar(30)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name
--           ^^^^^^^^^^^ storage.type
        CONSTRAINT default_name DEFAULT ('my column default'),
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^ - meta.column-name
--  ^^^^^^^^ meta.column-name
--          ^ - meta.column-name
--           ^^^^^^^^^^ storage.type
--                     ^ punctuation.separator.sequence.sql
    column_4 varchar(40) NULL,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^ - meta.column-name
--  ^^^^^^^^ meta.column-name
--          ^ - meta.column-name
--           ^^^^^^^^^^^ storage.type
--                       ^^^^ constant.language.null
--                           ^ punctuation.separator.sequence
    column_5 as 'last computed' + column_2
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^ - meta.column-name
--  ^^^^^^^^ meta.column-name
--          ^^^ - meta.column-name - meta.computed-column-definition
--           ^^ keyword.operator.assignment.as.sql
--             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.computed-column-definition
--              ^^^^^^^^^^^^^^^ string.quoted.single
--                              ^ keyword.operator.arithmetic
--                                ^^^^^^^^ meta.column-name.sql
);
-- <- meta.statement.create.sql meta.group.table-columns punctuation.section.group.end
INSERT INTO T1 DEFAULT VALUES;
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                           ^ - meta.statement
-- ^^^^^^^^ keyword.other.dml
--          ^^ meta.table-name
--             ^^^^^^^^^^^^^^ keyword.other.dml.II
--                           ^ punctuation.terminator.statement

CREATE TABLE Customers (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^ entity.name.struct.table.sql
--                     ^ punctuation.section.group.begin.sql
    CustName NVARCHAR(60)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^^^^^^^^ storage.type.sql
--                   ^ storage.type.sql punctuation.section.group.begin.tsql
--                    ^^ storage.type.sql constant.numeric.sql
--                      ^ storage.type.sql punctuation.section.group.end.tsql
        ENCRYPTED WITH (
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--                ^^^^^^ meta.statement.create.sql meta.clause.with.sql
--      ^^^^^^^^^ storage.modifier.tsql
--                ^^^^ keyword.other.tsql
--                     ^ punctuation.section.group.begin.sql
            COLUMN_ENCRYPTION_KEY = MyCEK,
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--          ^^^^^^^^^^^^^^^^^^^^^ constant.language.with
--                                ^ keyword.operator.assignment.tsql
--                                  ^^^^^ string.unquoted.tsql
--                                       ^ punctuation.separator.sequence.sql
            ENCRYPTION_TYPE = RANDOMIZED,
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--          ^^^^^^^^^^^^^^^ constant.language.with
--                          ^ keyword.operator.assignment.tsql
--                            ^^^^^^^^^^ string.unquoted.tsql
--                                      ^ punctuation.separator.sequence.sql
            ALGORITHM = 'AEAD_AES_256_CBC_HMAC_SHA_256'
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--          ^^^^^^^^^ constant.language.with
--                    ^ keyword.operator.assignment
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single
        ),
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--       ^ meta.statement.create.sql - meta.clause.with
--      ^ punctuation.section.group.end
--       ^ punctuation.separator.sequence
    SSN VARCHAR(11) COLLATE Latin1_General_BIN2
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^ variable.other.member.declaration
--      ^^^^^^^^^^^ storage.type
--                  ^^^^^^^ keyword.other
--                          ^^^^^^^^^^^^^^^^^^^ support.constant
        ENCRYPTED WITH (
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--                ^^^^^^ meta.statement.create.sql meta.clause.with.sql
--      ^^^^^^^^^ storage.modifier.tsql
--                ^^^^ keyword.other.tsql
--                     ^ punctuation.section.group.begin.sql
            COLUMN_ENCRYPTION_KEY = MyCEK,
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--          ^^^^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                ^ keyword.operator.assignment.tsql
--                                  ^^^^^ string.unquoted.tsql
--                                       ^ punctuation.separator.sequence.sql
            ENCRYPTION_TYPE = DETERMINISTIC ,
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--          ^^^^^^^^^^^^^^^ constant.language.with.tsql
--                          ^ keyword.operator.assignment.tsql
--                            ^^^^^^^^^^^^^ string.unquoted.tsql
--                                          ^ punctuation.separator.sequence.sql
            ALGORITHM = 'AEAD_AES_256_CBC_HMAC_SHA_256'
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--          ^^^^^^^^^ constant.language.with.tsql
--                    ^ keyword.operator.assignment.tsql
--                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
        ),
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--       ^ meta.statement.create.sql - meta.clause.with
--      ^ punctuation.section.group.end.sql
--       ^ punctuation.separator.sequence.sql
    Age INT NULL
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^ meta.column-name.sql variable.other.member.declaration.sql
--      ^^^ storage.type.sql
--          ^^^^ constant.language.null.sql
);
-- <- meta.statement.create.sql punctuation.section.group.end.sql

CREATE TABLE a.b (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql
--            ^ entity.name.struct.table.sql punctuation.accessor.dot.sql
--             ^ entity.name.struct.table.sql
--               ^ punctuation.section.group.begin.sql
    id          int
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^^^ storage.type.sql
        CONSTRAINT pk_b PRIMARY KEY,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--      ^^^^^^^^^^ storage.modifier.sql
--                 ^^^^ meta.constraint-name.sql
--                      ^^^^^^^ storage.modifier.sql
--                              ^^^ storage.modifier.sql
--                                 ^ punctuation.separator.sequence.sql
    external_id varchar(256) NOT NULL
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^^^^^^^ storage.type.sql
--                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                      ^^^ storage.type.sql constant.numeric.sql
--                         ^ storage.type.sql punctuation.section.group.end.tsql
--                           ^^^ keyword.operator.logical.sql
--                               ^^^^ constant.language.null.sql
        CONSTRAINT uq_b_external_id UNIQUE,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--      ^^^^^^^^^^ storage.modifier.sql
--                 ^^^^^^^^^^^^^^^^ meta.constraint-name.sql
--                                  ^^^^^^ storage.modifier.sql
--                                        ^ punctuation.separator.sequence.sql
    name        varchar(512) NOT NULL
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^ meta.column-name.sql variable.other.member.declaration.sql
--              ^^^^^^^ storage.type.sql
--                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                      ^^^ storage.type.sql constant.numeric.sql
--                         ^ storage.type.sql punctuation.section.group.end.tsql
--                           ^^^ keyword.operator.logical.sql
--                               ^^^^ constant.language.null.sql
);
-- <- meta.statement.create.sql meta.table.sql meta.group.table-columns.sql punctuation.section.group.end.sql

CREATE TABLE dbo.t (id INT IDENTITY(1,1) PRIMARY KEY, n NVARCHAR(50)) ON [PRIMARY]
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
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

-- ----------------------------------------------------------------------------
-- CREATE TYPE statements
-- ----------------------------------------------------------------------------

CREATE TYPE some_type AS TABLE (
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^ entity.name.struct.other.sql
--                    ^^ keyword.operator.assignment.as.sql
--                       ^^^^^ support.type.sql
--                             ^ meta.group.table-columns.sql punctuation.section.group.begin.sql
    some_id int,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^^^^^^ meta.statement.create.sql meta.group.table-columns.sql
--  ^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--          ^^^ storage.type.sql
--             ^ punctuation.separator.sequence.sql
    some_text varchar(64)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--            ^^^^^^^ storage.type.sql
--                   ^ storage.type.sql punctuation.section.group.begin.tsql
--                    ^^ storage.type.sql constant.numeric.sql
--                      ^ storage.type.sql punctuation.section.group.end.tsql
);
-- <- meta.statement.create.sql punctuation.section.group.end.sql

-- ----------------------------------------------------------------------------
-- CREATE USER statements
-- ----------------------------------------------------------------------------

CREATE USER "some-name-here" FROM external provider with OBJECT_ID="ba5615a6-f2ca-4517-97d1-36fc8a595fc9";
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                                                                       ^ - meta.statement - meta.clause.with
-- ^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^^^^^^^ entity.name
--                           ^^^^^^^^^^^^^^^^^^^^^^ constant.language.tsql
--                                                  ^^^^ keyword.other.dml.sql
--                                                       ^^^^^^^^^ constant.language.with.tsql
--                                                                ^ keyword.operator.assignment.tsql
--                                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.tsql
--                                                                                                       ^ punctuation.terminator.statement.sql
ALTER ROLE "db_datareader" ADD MEMBER "some-name-here";
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql
--                                                    ^ - meta.statement
-- ^^ keyword.other.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^^^^^^ meta.other-name.sql
--                         ^^^ keyword.other.ddl.sql
--                             ^^^^^^ keyword.other.ddl.sql
--                                    ^^^^^^^^^^^^^^^^ meta.username.sql
--                                    ^ punctuation.definition.identifier.begin.sql
--                                                   ^ punctuation.definition.identifier.end.sql
--                                                    ^ punctuation.terminator.statement.sql
ALTER USER [yourUser] WITH DEFAULT_SCHEMA = myschema;
-- <- meta.statement.alter.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql - meta.clause.with
--                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.alter.sql meta.clause.with.sql
--                                                  ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.ddl.sql
--    ^^^^ keyword.other.ddl.sql
--         ^^^^^^^^^^ meta.other-name.sql
--                    ^^^^ keyword.other.dml.sql
--                         ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                        ^ keyword.operator.assignment.tsql
--                                          ^^^^^^^^ string.unquoted.tsql
--                                                  ^ punctuation.terminator.statement.sql

create user user_name_in_sql
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^^^^^^^^^^^^^^^^ entity.name
  with sid = 0x67453e129be8d312a456426614174000,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.dml.sql
--     ^^^ constant.language.with.tsql
--         ^ keyword.operator.assignment.tsql
--           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.number.integer.hexadecimal.tsql
--                                             ^ punctuation.separator.sequence.sql
  type = E;
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--        ^ - meta.statement - meta.clause.with
-- ^^^ constant.language.with.tsql
--     ^ keyword.operator.assignment.tsql
--       ^ string.unquoted.tsql
--        ^ punctuation.terminator.statement.sql

CREATE USER u WITHOUT LOGIN;
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.without
--            ^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.without.sql
--                         ^ - meta.statement - meta.clause.without
--^^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^^^^^^ keyword.other.tsql
--                    ^^^^^ storage.modifier.tsql
--                         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- CREATE VIEW statements
-- ----------------------------------------------------------------------------

CREATE VIEW v AS SELECT a FROM t
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^ meta.statement.create.sql - meta.statement.select
--               ^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^ keyword.other.ddl.sql
--          ^ entity.name.struct.other.sql
--            ^^ keyword.operator.assignment.as.sql
--               ^^^^^^ keyword.other.dml.sql
--                      ^ meta.column-name.sql
--                        ^^^^ keyword.other.dml.sql
--                             ^ meta.table-name.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

-- ----------------------------------------------------------------------------
-- DECLARE statements
-- ----------------------------------------------------------------------------

DECLARE @Example INT = 5
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable
--      ^^^^^^^^ variable.other.readwrite
--               ^^^ storage.type
--                   ^ keyword.operator
--                     ^ constant.numeric

DECLARE @name SYSNAME -- database name
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable
--      ^ punctuation.definition.variable
--       ^^^^ variable.other.readwrite
--            ^^^^^^^ storage.type
--                    ^^ comment.line.double-dash punctuation.definition.comment
DECLARE @path NVARCHAR(256) -- path for backup files
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable
--      ^ variable.other.readwrite punctuation.definition.variable
--       ^^^^ variable.other.readwrite
--            ^^^^^^^^^^^^^ storage.type
--                     ^^^ constant.numeric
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

DECLARE db_cursor CURSOR SCROLL DYNAMIC FOR
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable
--      ^^^^^^^^^ meta.cursor-name
--                ^^^^^^ support.type
--                       ^^^^^^ storage.modifier
--                              ^^^^^^^ storage.modifier
--                                      ^^^ keyword.other
    SELECT name
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^ keyword.other.dml
--         ^^^^ meta.column-name
    FROM MASTER.dbo.sysdatabases
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
    -- ^ keyword.other.dml
    --   ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
    WHERE name NOT IN ('master','model','msdb','tempdb')
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
    -- ^^ keyword.other.dml
--        ^^^^ meta.column-name.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^ keyword.operator.comparison.sql
    --                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--                    ^ punctuation.section.group.begin.sql
    --                 ^^^^^^^^ string.quoted.single
    --                         ^ punctuation.separator.sequence
    --                          ^^^^^^^ string.quoted.single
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
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^ meta.cursor-declaration keyword.other
--      ^^^^^^^^^ storage.modifier
--                ^^^^ meta.column-name
DECLARE @blah int
-- <- meta.statement.declare.sql keyword.declaration.variable - meta.cursor-declaration
--^^^^^^^^^^^^^^^ meta.statement.declare.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^ variable.other.readwrite.declaration.tsql
--            ^^^ storage.type.sql

DECLARE db_cursor CURSOR FAST_FORWARD READ_ONLY FOR
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable
--      ^^^^^^^^^ meta.cursor-name
--                ^^^^^^ support.type
--                       ^^^^^^^^^^^^ storage.modifier
--                                    ^^^^^^^^^ storage.modifier
--                                              ^^^ keyword.other
    SELECT name
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^ meta.statement.declare.sql
--  ^^^^^^ keyword.other.dml
--         ^^^^ meta.column-name
    FROM MASTER.dbo.sysdatabases
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
    -- ^ keyword.other.dml
    --   ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
    WHERE name NOT IN ('master','model','msdb','tempdb')
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
    -- ^^ keyword.other.dml
--        ^^^^ meta.column-name.sql
--             ^^^ keyword.operator.logical.sql
--                 ^^ keyword.operator.comparison.sql
    --                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--                    ^ punctuation.section.group.begin.sql
    --                 ^^^^^^^^ string.quoted.single
    --                         ^ punctuation.separator.sequence
    --                          ^^^^^^^ string.quoted.single
--                                     ^ punctuation.separator.sequence.sql
--                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                       ^^^^ meta.string.sql string.quoted.single.sql
--                                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                            ^ punctuation.separator.sequence.sql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                              ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                     ^ punctuation.section.group.end.sql

OPEN db_cursor
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^ keyword.other - meta.cursor-declaration
--   ^^^^^^^^^ meta.cursor-name

DECLARE @FileExists INT
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                  ^^^ storage.type.sql
SET NOCOUNT ON
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^^^ constant.language.switch
--          ^^ constant.language.boolean
set nocount, xact_abort on
-- <- meta.statement.set.sql keyword.other.dml
-- <- meta.statement.set
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set
--  ^^^^^^^ constant.language.switch
--         ^ punctuation.separator.sequence
--           ^^^^^^^^^^ constant.language.switch
--                      ^^ constant.language.boolean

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
SELECT @Data = (
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^^^^ variable.other.readwrite.sql
--           ^ keyword.operator.comparison.sql
--             ^ punctuation.section.group.begin.sql
    SELECT [CustomerID] as "@CustomerID",
-- <- meta.statement.select.sql
--^^ meta.statement.select.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.dml.sql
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
-- <- meta.statement.select.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^^ meta.column-name.sql
--                   ^ keyword.operator.comparison.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^^^^^^^ keyword.other
--                               ^^^^ keyword.other
--                                   ^ punctuation.section.group.begin
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                     ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                              ^ punctuation.section.group.end.sql
--                                               ^ punctuation.separator.sequence
--                                                 ^^^^ keyword.other
--                                                     ^ punctuation.section.group.begin.sql
--                                                      ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                       ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                 ^ punctuation.section.group.end.sql
)
-- <- meta.statement.select.sql meta.group punctuation.section.group.end

-------------------
CREATE UNIQUE NONCLUSTERED INDEX IX_some_index ON dbo.some_table(
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl
--     ^^^^^^ keyword.other
--            ^^^^^^^^^^^^ keyword.other
--                         ^^^^^ keyword.other
--                               ^^^^^^^^^^^^^ entity.name.struct
--                                             ^^ keyword.other
--                                                ^^^^^^^^^^^^^^ meta.table-name
--                                                              ^ meta.group punctuation.section.group.begin
    some_column ASC
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^ meta.group meta.column-name
--              ^^^ meta.group keyword.other.order
)
-- <- meta.statement.create.sql meta.group punctuation.section.group.end
--^ - meta.group
;
-- <- punctuation.terminator.statement.sql
WITH cols
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^ meta.statement.with.sql meta.clause.with.sql
--^^ keyword.other.dml
--   ^^^^ meta.cte-table-name
AS
-- <- meta.statement.with.sql meta.clause.with.sql keyword.operator.assignment.as
(
-- <- meta.statement.with.sql meta.clause.with.sql punctuation.section.group.begin.sql
    SELECT table_name, column_name,
-- <- meta.statement.with.sql meta.clause.with.sql
--^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.dml.sql
--         ^^^^^^^^^^ meta.column-name.sql
--                   ^ punctuation.separator.sequence.sql
--                     ^^^^^^^^^^^ meta.column-name.sql
--                                ^ punctuation.separator.sequence.sql
    ROW_NUMBER() OVER(ORDER BY table_name, column_name) AS sequence,
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^^^^^ support.function.sql
--            ^ punctuation.section.arguments.begin.sql
--             ^ punctuation.section.arguments.end.sql
--               ^^^^ keyword.other.sql
--                   ^ punctuation.section.group.begin.sql
--                    ^^^^^ keyword.other.dml.sql
--                          ^^ keyword.other.dml.sql
--                             ^^^^^^^^^^ meta.column-name.sql
--                                       ^ punctuation.separator.sequence.sql
--                                         ^^^^^^^^^^^ meta.column-name.sql
--                                                    ^ punctuation.section.group.end.sql
--                                                      ^^ keyword.operator.assignment.as.sql
--                                                         ^^^^^^^^ meta.alias.column.sql
--                                                                 ^ punctuation.separator.sequence.sql
    COUNT(*) OVER() AS total_columns
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--        ^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                          ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                           ^ meta.table-name.sql punctuation.accessor.dot.sql
--                            ^^^^^^^ meta.table-name.sql
)
-- <- meta.statement.with.sql meta.clause.with.sql punctuation.section.group.end.sql
SELECT table_name, column_name, total_columns
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^^^ meta.column-name.sql
--               ^ punctuation.separator.sequence.sql
--                 ^^^^^^^^^^^ meta.column-name.sql
--                            ^ punctuation.separator.sequence.sql
--                              ^^^^^^^^^^^^^ meta.column-name.sql
FROM cols
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^ meta.table-name.sql
ORDER BY sequence
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^^^^^^^^ meta.column-name.sql

set @test += 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
set @test -= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
set @test *= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
set @test /= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
set @test %= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
set @test ^= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value
set @test |= 2
-- <- meta.statement.set.sql
--^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^ variable.other.readwrite
--        ^^ keyword.operator.assignment
--           ^ meta.number.integer.decimal constant.numeric.value

---------------
CREATE PROCEDURE dbo.RetrievePersonAddress
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^^ keyword.other.ddl.sql
--               ^^^ entity.name.function.sql
--                  ^ entity.name.function.sql punctuation.accessor.dot.sql
--                   ^^^^^^^^^^^^^^^^^^^^^ entity.name.function.sql
    @city_name NVARCHAR(30),
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ variable.parameter.tsql punctuation.definition.variable.tsql
--   ^^^^^^^^^ variable.parameter.tsql
--             ^^^^^^^^ storage.type.sql
--                     ^ storage.type.sql punctuation.section.group.begin.tsql
--                      ^^ storage.type.sql constant.numeric.sql
--                        ^ storage.type.sql punctuation.section.group.end.tsql
--                         ^ punctuation.separator.sequence.sql
    @postal_code NVARCHAR(15)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ variable.parameter.tsql punctuation.definition.variable.tsql
--   ^^^^^^^^^^^ variable.parameter.tsql
--               ^^^^^^^^ storage.type.sql
--                       ^ storage.type.sql punctuation.section.group.begin.tsql
--                        ^^ storage.type.sql constant.numeric.sql
--                          ^ storage.type.sql punctuation.section.group.end.tsql
AS
-- <- meta.statement.create.sql keyword.operator.assignment.as.sql
SELECT * FROM Person.Address
-- <- meta.statement.create.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
-- <- meta.statement.create.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.statement.select.sql
--                                                                    ^ meta.statement.create.sql - meta.statement.select
-- ^^^ keyword.other.dml
--     ^ punctuation.section.group.begin
--       ^^^^^^^^^^^^ keyword.other
--                    ^ punctuation.section.group.begin
--                     ^^^^^^^^^^ variable.other.readwrite
--                                ^ keyword.operator.comparison
--                                  ^^^^^^^^^ string.quoted.single
--                                           ^ punctuation.separator.sequence
--                                             ^^^^^^^^^^^^ variable.other.readwrite
--                                                          ^^^^^^^ keyword.other
--                                                                 ^ punctuation.section.group.end
--                                                                   ^ punctuation.section.group.end
--                                                                    ^ punctuation.terminator.statement
GO
-- <- keyword.control.flow.go.tsql

DECLARE @g geography;
-- <- meta.statement.declare.sql keyword.declaration.variable.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
--                  ^ - meta.statement
--^^^^^ keyword.declaration.variable.sql
--      ^ variable.other.readwrite.declaration.tsql punctuation.definition.variable.tsql
--       ^ variable.other.readwrite.declaration.tsql
--         ^^^^^^^^^ support.type.sql
--                  ^ punctuation.terminator.statement.sql
SET @g = geography::Point(47.65100, -122.34900, 4326)
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml.sql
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
SELECT @g.ToString();
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                  ^ - meta.statement
-- ^^^ keyword.other.dml.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^ variable.other.readwrite.sql
--       ^ punctuation.accessor.dot.tsql
--        ^^^^^^^^ meta.function-call.sql support.function.sql
--                ^ meta.function-call.sql meta.group.sql punctuation.section.arguments.begin.sql
--                 ^ meta.function-call.sql meta.group.sql punctuation.section.arguments.end.sql
--                  ^ punctuation.terminator.statement.sql

DECLARE @FromTimeUTC DATETIME2, @ToTimeUTC DATETIME2
-- <- meta.statement.declare.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.declare.sql
-- ^^^^ keyword.declaration.variable.sql
--      ^^^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                   ^^^^^^^^^ storage.type.sql
--                            ^ punctuation.separator.sequence.tsql
--                              ^^^^^^^^^^ variable.other.readwrite.declaration.tsql
--                                         ^^^^^^^^^ storage.type.sql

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
SET @deadlock_var = N'LOW';
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                        ^ - meta.statement
--^ keyword.other.dml.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^^^^^^^^^ variable.other.readwrite.sql
--                ^ keyword.operator.assignment.sql
--                  ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                    ^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- DROP TABLE statements
-- ----------------------------------------------------------------------------

drop table foobar
-- <- meta.statement.drop.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^ meta.statement.drop.sql
-- ^ keyword.other.ddl
--  ^ - keyword
--   ^^^^^ keyword.other
--         ^^^^^^ meta.table-name

-- ----------------------------------------------------------------------------
-- DROP USER statements
-- ----------------------------------------------------------------------------

DROP USER iffy ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^ meta.statement.drop.sql
--             ^ - meta.statement
--   ^^^^ storage.type.sql - meta.username
--        ^^^^ meta.username.sql
--             ^ punctuation.terminator.statement.sql

DROP USER IF EXISTS iffy ;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                       ^ - meta.statement
--   ^^^^ storage.type.sql - meta.username
--        ^^ keyword.control.conditional.if.sql - meta.username
--           ^^^^^^ keyword.operator.logical.sql - meta.username
--                  ^^^^ meta.username.sql
--                       ^ punctuation.terminator.statement.sql

DROP USER IF EXISTS "some-name-here";
-- <- meta.statement.drop.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                                  ^ - meta.statement
-- ^ keyword.other.ddl.sql
--   ^^^^ storage.type.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql - meta.username
--                  ^ punctuation.definition.identifier.begin.sql
--                   ^^^^^^^^^^^^^^ meta.username.sql
--                                 ^ punctuation.definition.identifier.end.sql
--                                  ^ punctuation.terminator.statement.sql

DROP USER IF EXISTS [foo]
-- <- meta.statement.drop.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--^^ keyword.other.ddl.sql
--   ^^^^ storage.type.sql
--        ^^ keyword.control.conditional.if.sql
--           ^^^^^^ keyword.operator.logical.sql
--                  ^ punctuation.definition.identifier.begin.sql
--                   ^^^ meta.username.sql
--                      ^ punctuation.definition.identifier.end.sql
CREATE USER [foo] WITHOUT LOGIN WITH DEFAULT_SCHEMA=[bar]
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                              ^^^^ keyword.other.dml.sql
--                                   ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                 ^ keyword.operator.assignment.tsql
--                                                  ^^^^^ string
--                                                  ^ punctuation.definition.identifier.begin.sql
--                                                      ^ punctuation.definition.identifier.end.sql
GO
-- <- keyword.control.flow.go.tsql - meta.statement.create

-- ----------------------------------------------------------------------------
-- EXEC statements
-- ----------------------------------------------------------------------------

EXEC master.dbo.xp_fileexist @FromFile, @FileExists OUTPUT
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
-- ^ keyword.control.flow.execute
--  ^ - meta.procedure-name
--   ^^^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name
--                          ^ - meta.procedure-name
--                           ^^^^^^^^^ variable.other.readwrite
--                                    ^ punctuation.separator.sequence
--                                      ^^^^^^^^^^^ variable.other.readwrite
--                                                  ^^^^^^ storage.modifier.output
SET NOCOUNT OFF
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^^^ constant.language.switch
--          ^^^ constant.language.boolean
IF @FileExists = 0
-- <- keyword.control.conditional.if.tsql
-- ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--  ^^^^^^^^^^ variable.other.readwrite.sql
--             ^ keyword.operator.comparison.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
BEGIN
--^^^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.begin.sql
--^^^ keyword.control.flow.begin.sql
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

-- ----------------------------------------------------------------------------
-- FETCH statements
-- ----------------------------------------------------------------------------

FETCH NEXT FROM c INTO @a
-- <- meta.statement.cursor.sql keyword.other.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
--^^^ keyword.other.sql
--    ^^^^ keyword.other.sql
--         ^^^^ keyword.other.sql
--              ^ meta.cursor-name.sql
--                ^^^^ keyword.other.tsql
--                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                      ^ variable.other.readwrite.sql

-- ----------------------------------------------------------------------------
-- GRANT statements
-- ----------------------------------------------------------------------------

GRANT ALL
-- <- meta.statement.grant.sql
--^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.authorization.sql
--    ^^^ constant.language.sql

GRANT ALL PRIVILEGES
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^^^^^^^^ constant.language.sql

GRANT CREATE TABLE TO MelanieK;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                            ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^^^^^^ constant.language.sql
--                 ^^ keyword.context.sql
--                    ^^^^^^^^ meta.username.sql
--                            ^ punctuation.terminator.statement.sql

GRANT DROP TABLE, ALTER COLUMN TO me
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
-- ^^ keyword.other.authorization.sql
--    ^^^^ constant.language.sql
--         ^^^^^ constant.language.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^ constant.language.sql
--                      ^^^^^^ constant.language.sql
--                             ^^ keyword.context.sql
--                                ^^ meta.username.sql

GRANT CREATE VIEW TO CarmineEs WITH GRANT OPTION;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql - meta.clause.with
--                             ^^^^^^^^^^^^^^^^^ meta.statement.grant.sql meta.clause.with.sql
--                                              ^ - meta.statement - meta.clause.with
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^^^^^ constant.language.sql
--                ^^ keyword.context.sql
--                   ^^^^^^^^^ meta.username.sql
--                             ^^^^ keyword.other.dml.sql
--                                  ^^^^^ constant.language.with.tsql
--                                        ^^^^^^ constant.language.with.tsql
--                                              ^ punctuation.terminator.statement.sql

GRANT CONTROL ON DATABASE::AdventureWorks2012 TO Sarah;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                    ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^ constant.language.tsql
--            ^^ keyword.context.resource.tsql
--               ^^^^^^^^ storage.type.tsql
--                       ^^ punctuation.accessor.double-colon.tsql
--                         ^^^^^^^^^^^^^^^^^^ meta.database-name.sql
--                                            ^^ keyword.context.sql
--                                               ^^^^^ meta.username.sql
--                                                    ^ punctuation.terminator.statement.sql

GRANT CONTROL ON ROLE::Admin TO Sarah;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                   ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^ constant.language.tsql
--            ^^ keyword.context.resource.tsql
--               ^^^^ storage.type.tsql
--                   ^^ punctuation.accessor.double-colon.tsql
--                     ^^^^^ meta.username.sql
--                           ^^ keyword.context.sql
--                              ^^^^^ meta.username.sql
--                                   ^ punctuation.terminator.statement.sql

GRANT INSERT ON dbo.some_table TO Sarah;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                     ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^ keyword.context.resource.tsql
--              ^^^^^^^^^^^^^^ string.quoted.tsql
--                             ^^ keyword.context.sql
--                                ^^^^^ meta.username.sql
--                                     ^ punctuation.terminator.statement.sql

GRANT UPDATE ON dbo.some_table (some_id, [some_field]) TO Sarah;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                             ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^ keyword.context.resource.tsql
--              ^^^^^^^^^^^^^^ string.quoted.tsql
--                             ^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns.sql
--                             ^ punctuation.section.group.begin.sql
--                              ^^^^^^^ meta.column-name.sql
--                                     ^ punctuation.separator.sequence.sql
--                                       ^^^^^^^^^^^^ meta.column-name.sql
--                                       ^ punctuation.definition.identifier.begin.sql
--                                                  ^ punctuation.definition.identifier.end.sql
--                                                   ^ punctuation.section.group.end.sql
--                                                     ^^ keyword.context.sql
--                                                        ^^^^^ meta.username.sql
--                                                             ^ punctuation.terminator.statement.sql

GRANT SELECT ON schema::some_schema TO Sarah;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                          ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^ keyword.context.resource.tsql
--              ^^^^^^ storage.type.tsql
--                    ^^ punctuation.accessor.double-colon.tsql
--                      ^^^^^^^^^^^ meta.database-name.sql
--                                  ^^ keyword.context.sql
--                                     ^^^^^ meta.username.sql
--                                          ^ punctuation.terminator.statement.sql

GRANT SHOWPLAN TO AuditMonitor;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                            ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^^ constant.language.sql
--             ^^ keyword.context.sql
--                ^^^^^^^^^^^^ meta.username.sql
--                            ^ punctuation.terminator.statement.sql

grant view server state to somebody;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                 ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^^^^^^^^^^^ constant.language.sql
--                      ^^ keyword.context.sql
--                         ^^^^^^^^ meta.username.sql
--                                 ^ punctuation.terminator.statement.sql

grant execute on some_schema.some_procedure to somebody;
-- <- meta.statement.grant.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                     ^ - meta.statement
-- ^^ keyword.other.authorization.sql
--    ^^^^^^^ constant.language.sql
--            ^^ keyword.context.resource.tsql
--               ^^^^^^^^^^^ string.quoted.tsql
--                          ^ string.quoted.tsql punctuation.accessor.dot.sql
--                           ^^^^^^^^^^^^^^ string.quoted.tsql
--                                          ^^ keyword.context.sql
--                                             ^^^^^^^^ meta.username.sql
--                                                     ^ punctuation.terminator.statement.sql

GRANT CREATE SEQUENCE ON SCHEMA::Test TO [AdventureWorks\Larry];
-- <- meta.statement.grant.sql keyword.other.authorization.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.grant.sql
--                                                             ^ - meta.statement
--^^^ keyword.other.authorization.sql
--    ^^^^^^ constant.language.sql
--           ^^^^^^^^ constant.language.sql
--                    ^^ keyword.context.resource.tsql
--                       ^^^^^^ storage.type.tsql
--                             ^^ punctuation.accessor.double-colon.tsql
--                               ^^^^ meta.database-name.sql
--                                    ^^ keyword.context.sql
--                                       ^ punctuation.definition.identifier.begin.sql
--                                        ^^^^^^^^^^^^^^^^^^^^ meta.username.sql
--                                                            ^ punctuation.definition.identifier.end.sql
--                                                             ^ punctuation.terminator.statement.sql
CREATE SEQUENCE Test.DecSeq
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^^^^ keyword.other.ddl.sql
--              ^^^^ entity.name.struct.other.sql
--                  ^ entity.name.struct.other.sql punctuation.accessor.dot.sql
--                   ^^^^^^ entity.name.struct.other.sql
    AS decimal(3,0)
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^ keyword.operator.assignment.as.sql
--     ^^^^^^^ storage.type.sql
--            ^ storage.type.sql punctuation.section.group.begin.tsql
--             ^ storage.type.sql constant.numeric.sql
--              ^ storage.type.sql punctuation.separator.sequence.sql
--               ^ storage.type.sql constant.numeric.sql
--                ^ storage.type.sql punctuation.section.group.end.tsql
    START WITH 125
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^ storage.modifier.sql
--        ^^^^ keyword.other.tsql
--             ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    INCREMENT BY 25
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ storage.modifier.sql
--            ^^ storage.modifier.sql
--               ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    MINVALUE 100
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    MAXVALUE 200
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^ storage.modifier.sql
--           ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
    CYCLE
-- <- meta.statement.create.sql
--^^^^^^^ meta.statement.create.sql
--  ^^^^^ storage.modifier.sql
    CACHE 3;
-- <- meta.statement.create.sql
--^^^^^^^^^ meta.statement.create.sql
--         ^ - meta.statement
--  ^^^^^ storage.modifier.sql
--        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--         ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- IF statements
-- ----------------------------------------------------------------------------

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
--     ^^^^^^ keyword.other.dml
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^ punctuation.terminator.statement.sql
ELSE
-- <- keyword.control.conditional
       SELECT 'Weekday';
--     ^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                     ^ - meta.statement
--     ^^^^^^ keyword.other.dml
--            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--             ^^^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^ punctuation.terminator.statement.sql

IF EXISTS (SELECT 1 FROM t) PRINT 'x'
--^^^^^^^^^ - meta.statement
--         ^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                        ^^ - meta.statement
--                          ^^^^^^^^^ meta.statement.print.sql - meta.statement.select
-- <- keyword.control.conditional.if.tsql - meta.statement
-- ^^^^^^ keyword.operator.logical.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.dml.sql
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

INSERT INTO my_table (foo, bar)
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^^^^^^ keyword.other.dml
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

INSERT INTO #my_table
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
-- ^^^^^^^^ keyword.other.dml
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

insert into @foo values
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.sql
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

insert into @bar values
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.sql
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

INSERT INTO some_schema.some_table
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--^^^^ keyword.other.dml.sql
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
-- <- meta.statement.insert.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
-- ^^^^^^^ keyword.other.dml.sql
--         ^^^^^^^^^ meta.function-call.sql support.function.sql
--                  ^ punctuation.section.arguments.begin.sql
--                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                    ^^^^^ variable.other.readwrite.sql
--                         ^ punctuation.section.arguments.end.sql
--                           ^^ keyword.operator.assignment.as.sql
--                              ^^^^^ meta.alias.table.sql

DROP TABLE IF EXISTS #SampleTempTable;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                                   ^ - meta.statement
--^^ keyword.other.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^ meta.table-name.sql punctuation.definition.variable.tsql
--                    ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                   ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
CREATE TABLE #SampleTempTable (id INT, message nvarchar(50));
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                          ^ - meta.statement
-- ^^^ keyword.other.ddl.sql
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
INSERT INTO #SampleTempTable VALUES (null, 'hello');
-- <- meta.statement.insert.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                                 ^ - meta.statement
-- ^^^^^^^^ keyword.other.dml.sql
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
INSERT INTO #SampleTempTable VALUES (10, null);
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                            ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
INSERT INTO #SampleTempTable VALUES (17, 'abc');
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
INSERT INTO #SampleTempTable VALUES (17, 'yes');
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
INSERT INTO #SampleTempTable VALUES (null, null);
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                              ^ - meta.statement
--^^^^ keyword.other.dml.sql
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

-- ----------------------------------------------------------------------------
-- MERGE statements
-- ----------------------------------------------------------------------------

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
--  ^^^^^ keyword.context.resource.tsql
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
-- <- meta.statement.merge.sql
--^^^^^^^^^^ meta.statement.merge.sql
-- ^^^^^^^^^ keyword.control.conditional.case
    THEN UPDATE SET
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^ keyword.other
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
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^^^^^^^^^^^^ keyword.control.conditional.case
--               ^^^^^^^^^ keyword.other
    THEN INSERT (category_id, category_name, amount)
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--  ^^^^ keyword.other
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
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^^^^^^^^^^^^^ keyword.control.conditional.case
--               ^^^^^^^^^ keyword.other
    THEN DELETE;
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^ meta.statement.merge.sql
--             ^ - meta.statement
--  ^^^^ keyword.other
--       ^^^^^^ keyword.other.dml
--             ^ punctuation.terminator.statement

--------------
SET ANSI_NULLS ON
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml.sql
--  ^^^^^^^^^^ constant.language.switch
--             ^^ constant.language.boolean
GO
-- <- keyword.control.flow.go.tsql
SET QUOTED_IDENTIFIER ON
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch
--                    ^^ constant.language.boolean
GO
-- <- keyword.control.flow.go.tsql
CREATE TABLE [dbo].[be_Categories](
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--           ^ meta.column-name.sql variable.other.member.declaration.sql punctuation.definition.identifier.end.sql
--             ^ storage.type.sql
--              ^^^^^^^^^^^^^^^^^ storage.type.sql
--                                ^^^^ constant.language.null.sql
--                                    ^ punctuation.separator.sequence.sql
    CONSTRAINT [PK_be_Categories] PRIMARY KEY CLUSTERED
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^ storage.modifier
--             ^^^^^^^^^^^^^^^^^^ meta.constraint-name
--                                ^^^^^^^^^^^ storage.modifier
--                                            ^^^^^^^^^ storage.modifier
    (
-- <- meta.statement.create.sql
--^^^ meta.statement.create.sql
--  ^ punctuation.section.group.begin.sql
        [CategoryID] ASC
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--      ^^^^^^^^^^^^ meta.column-name
--                   ^^^ keyword.other.order
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
-- <- meta.statement.create.sql
--^^^^ meta.statement.create.sql - meta.clause.with
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                                                                                           ^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--  ^ punctuation.section.group.end.sql
--    ^^^^ keyword.other.dml
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^^^^ constant.language.with
--                    ^ keyword.operator.assignment
--                      ^^^ constant.language.boolean
--                         ^ punctuation.separator.sequence
--                           ^^^^^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                  ^ keyword.operator.assignment.tsql
--                                                    ^^^ constant.language.boolean.tsql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                                        ^ keyword.operator.assignment.tsql
--                                                                          ^^^ constant.language.boolean.tsql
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
-- <- meta.statement.create.sql punctuation.section.group.end
--^^^^^^^^^^^^ meta.statement.create.sql
--^^ keyword.other
--   ^^^^^^^^^ meta.filegroup-name
--   ^ punctuation.definition.identifier.begin
--           ^ punctuation.definition.identifier.end
GO
-- <- keyword.control.flow.go.tsql
--------------
CREATE TABLE [dbo].[table_with_constraint_following_derived_column](
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^ storage.modifier
--             ^^^^^^^^^^^^^^^^^^ meta.constraint-name
--                                ^^^^^^^^^^^ storage.modifier
--                                            ^^^^^^^^^ storage.modifier
    (
-- <- meta.statement.create.sql
--^^^ meta.statement.create.sql
--  ^ punctuation.section.group.begin.sql
        [CategoryID] ASC
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--      ^^^^^^^^^^^^ meta.column-name
--                   ^^^ keyword.other.order
    ) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
-- <- meta.statement.create.sql
--^^^^ meta.statement.create.sql - meta.clause.with
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                                                                                           ^^^^^^^^^^^^^ meta.statement.create.sql - meta.clause.with
--  ^ punctuation.section.group.end.sql
--    ^^^^ keyword.other.dml
--         ^ punctuation.section.group.begin.sql
--          ^^^^^^^^^ constant.language.with
--                    ^ keyword.operator.assignment
--                      ^^^ constant.language.boolean
--                         ^ punctuation.separator.sequence
--                           ^^^^^^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                  ^ keyword.operator.assignment.tsql
--                                                    ^^^ constant.language.boolean.tsql
--                                                       ^ punctuation.separator.sequence.sql
--                                                         ^^^^^^^^^^^^^^ constant.language.with.tsql
--                                                                        ^ keyword.operator.assignment.tsql
--                                                                          ^^^ constant.language.boolean.tsql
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
-- <- meta.statement.create.sql punctuation.section.group.end
--^^^^^^^^^^^^ meta.statement.create.sql
--^^ keyword.other
--   ^^^^^^^^^ meta.filegroup-name
--   ^ punctuation.definition.identifier.begin
--           ^ punctuation.definition.identifier.end
GO
-- <- keyword.control.flow.go.tsql
--------------
CREATE TABLE [Employee](
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^ entity.name.struct.table.sql punctuation.definition.identifier.begin.sql
--            ^^^^^^^^ entity.name.struct.table.sql
--                    ^ entity.name.struct.table.sql punctuation.definition.identifier.end.sql
--                     ^ punctuation.section.group.begin.sql
   [EmployeeID] [int] NOT NULL PRIMARY KEY,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^^^^^^^^^^ meta.column-name
--              ^^^^^ storage.type
--                    ^^^ keyword.operator.logical
--                        ^^^^ constant.language.null
--                             ^^^^^^^^^^^ storage.modifier
--                                        ^ punctuation.separator.sequence
   [FirstName] VARCHAR(250) NOT NULL,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql punctuation.section.group.end
--^^^^^^^^^^^^ meta.statement.create.sql
--^^ keyword.other
GO
-- <- keyword.control.flow.go.tsql
SELECT * FROM Department D
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ meta.table-name.sql
--                       ^ meta.alias.table.sql
CROSS APPLY
-- <- meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql
--^^^^^^^^^ keyword.other.dml
   (
-- <- meta.statement.select.sql
--^^ meta.statement.select.sql
-- ^ punctuation.section.group.begin.sql
   SELECT * FROM Employee E
-- <- meta.statement.select.sql
--^ meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^ keyword.other.dml.sql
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
SELECT * FROM Department D
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ meta.table-name.sql
--                       ^ meta.alias.table.sql
OUTER APPLY
-- <- meta.statement.select.sql
--^^^^^^^^^ meta.statement.select.sql
-- ^^^^^^^^ keyword.other.dml
   (
-- <- meta.statement.select.sql
--^^ meta.statement.select.sql
-- ^ punctuation.section.group.begin.sql
   SELECT * FROM Employee E
-- <- meta.statement.select.sql
--^ meta.statement.select.sql
-- ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
-- ^^^^^^ keyword.other.dml.sql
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
IF EXISTS (SELECT * FROM sys.objects WHERE OBJECT_ID = OBJECT_ID(N'[fn_GetAllEmployeeOfADepartment]') AND type IN (N'IF'))
--^^^^^^^^^ - meta.statement
--         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                                                       ^ - meta.statement
-- <- keyword.control.conditional.if.tsql - meta.statement
-- ^^^^^^ keyword.operator.logical.sql
--        ^ punctuation.section.group.begin.sql
--         ^^^^^^ keyword.other.dml.sql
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
--                                                               ^ constant.language.tsql
--                                                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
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
-- ^^^^ keyword.other.ddl.sql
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

merge @foo foo
-- <- meta.statement.merge.sql keyword.other.tsql
--^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.other.tsql
--    ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--     ^^^ meta.table-name.sql variable.other.readwrite.sql
--         ^^^ meta.alias.table.sql
using @bar bar
-- <- meta.statement.merge.sql keyword.context.resource.tsql
--^^^^^^^^^^^^ meta.statement.merge.sql
--^^^ keyword.context.resource.tsql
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
-- <- meta.statement.merge.sql keyword.control.conditional.case.sql
--^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.case.sql
--   ^^^^^^^ keyword.control.conditional.case.sql
--           ^^^^ keyword.other.tsql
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
-- <- meta.statement.merge.sql keyword.control.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.case.sql
--   ^^^ keyword.control.conditional.case.sql
--       ^^^^^^^ keyword.control.conditional.case.sql
--               ^^^^ keyword.other.tsql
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

merge into @foo foo
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^^^^^^ keyword.other.tsql
--         ^^^^ meta.table-name.sql variable.other.readwrite.sql
--              ^^^ meta.alias.table.sql
using (values (
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^ keyword.context.resource.tsql
--    ^ meta.group.sql punctuation.section.group.begin.sql
--     ^^^^^^ keyword.other.dml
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
-- <- meta.statement.merge.sql keyword.control.conditional.case.sql
--^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.case.sql
--   ^^^^^^^ keyword.control.conditional.case.sql
--           ^^^^ keyword.other.tsql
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
-- <- meta.statement.merge.sql keyword.control.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.case.sql
--   ^^^ keyword.control.conditional.case.sql
--       ^^^^^^^ keyword.control.conditional.case.sql
--               ^^^^ keyword.other.tsql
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

MERGE INTO some_schema.some_table WITH (holdlock) AS target
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql - meta.clause.with
--                                ^^^^^^^^^^^^^^^ meta.statement.merge.sql meta.clause.with.sql
--                                               ^^^^^^^^^^ meta.statement.merge.sql - meta.clause.with
-- ^^^^^^^ keyword.other.tsql
--         ^^^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
--                                ^^^^ keyword.other.dml.sql
--                                     ^ meta.group.sql punctuation.section.group.begin.sql
--                                      ^^^^^^^^ meta.group.sql constant.language.with.tsql
--                                              ^ meta.group.sql punctuation.section.group.end.sql
--                                                ^^ keyword.operator.assignment.as.sql
--                                                   ^^^^^^ meta.alias.table.sql
USING some_schema.another_table AS source
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^ keyword.context.resource.tsql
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
-- <- meta.statement.merge.sql keyword.control.conditional.case.sql
--^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.case.sql
--   ^^^^^^^ keyword.control.conditional.case.sql
--           ^^^^ keyword.other.tsql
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
-- <- meta.statement.merge.sql keyword.control.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
--^^ keyword.control.conditional.case.sql
--   ^^^ keyword.control.conditional.case.sql
--       ^^^^^^^ keyword.control.conditional.case.sql
--               ^^^^ keyword.other.tsql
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

MERGE a.b WITH (HOLDLOCK, UPDLOCK) lock
-- <- meta.statement.merge.sql keyword.other.tsql
--^^^^^^^^ meta.statement.merge.sql - meta.clause.with
--        ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql meta.clause.with.sql
--                                ^^^^^ meta.statement.merge.sql - meta.clause.with
--^^^ keyword.other.tsql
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
-- <- meta.statement.merge.sql keyword.context.resource.tsql
--^^^^^ meta.statement.merge.sql - meta.statement.select
--     ^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql meta.group.sql meta.statement.select.sql
--                         ^^^^^ meta.statement.merge.sql - meta.statement.select
--^^^ keyword.context.resource.tsql
--    ^ punctuation.section.group.begin.sql
--     ^^^^^^ keyword.other.dml.sql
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
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^^^^^^^^ keyword.control.conditional.case.sql
--           ^^^ keyword.operator.logical.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.sql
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
--                                                    ^^^^ keyword.other.tsql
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
-- <- meta.statement.merge.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.merge.sql
-- ^^^^^^^^^^^^^ keyword.control.conditional.case.sql
--               ^^^ keyword.operator.logical.sql
--                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                    ^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                                      ^ keyword.operator.comparison.sql
--                                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                          ^^^^ keyword.other.tsql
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

-- ----------------------------------------------------------------------------
-- OPEN statements
-- ----------------------------------------------------------------------------

OPEN db_cursor
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^ keyword.other
--   ^^^^^^^^^ meta.cursor-name
FETCH NEXT FROM db_cursor INTO @name
-- <- meta.statement.cursor.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql
-- ^^^^^^^ keyword.other
--         ^^^^ keyword.other
--              ^^^^^^^^^ meta.cursor-name
--                        ^^^^ keyword.other
--                             ^^^^^ variable.other.readwrite

-- ----------------------------------------------------------------------------
-- PRINT statements
-- ----------------------------------------------------------------------------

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

-- ----------------------------------------------------------------------------
-- SELECT statements
-- ----------------------------------------------------------------------------

SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT columns FROM table WHERE
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT TOP 1 @Example = 4 FROM [dbo].[TableName]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml
--     ^^^ keyword.other.dml
--         ^ constant.numeric
--           ^^^^^^^^ variable.other.readwrite
--                    ^ keyword.operator
--                      ^ constant.numeric
--                        ^^^^ keyword.other.dml
--                             ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                              ^^^ meta.table-name.sql
--                                 ^ meta.table-name.sql punctuation.definition.identifier.end.sql
--                                  ^ meta.table-name.sql punctuation.accessor.dot.sql
--                                   ^ meta.table-name.sql punctuation.definition.identifier.begin.sql
--                                    ^^^^^^^^^ meta.table-name.sql
--                                             ^ meta.table-name.sql punctuation.definition.identifier.end.sql

SELECT TOP(1) @Example = y FROM [dbo].[TableName]
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml
--     ^^^ keyword.other.dml
--        ^ meta.group punctuation.section.parens.begin
--         ^ meta.group meta.number.integer.decimal constant.numeric.value
--          ^ meta.group punctuation.section.parens.end
--            ^^^^^^^^ variable.other.readwrite
--                     ^ keyword.operator
--                       ^ meta.column-name
--                         ^^^^ keyword.other.dml
--                              ^^^^^^^^^^^^^^^^^ meta.table-name

SELECT @fileDate = CONVERT(VARCHAR(20),GETDATE(),112)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT COALESCE(a.field1, b.field2, c.field1) AS Blah, ISNULL(d.field1, 'default') as field1
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
EXEC @ReturnCode = msdb.dbo.sp_add_jobschedule @job_id=@jobId, @name=N'every 10 seconds',
-- <- meta.statement.execute.sql keyword.control.flow.execute.tsql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--^^ keyword.control.flow.execute.tsql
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
--                                                    ^ keyword.operator.comparison.sql
--                                                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                      ^^^^^ variable.other.readwrite.sql
--                                                           ^ punctuation.separator.sequence.sql
--                                                             ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                              ^^^^ variable.other.readwrite.sql
--                                                                  ^ keyword.operator.comparison.sql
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
--              ^ keyword.operator.comparison.sql
--               ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                ^ punctuation.separator.sequence.sql
        @freq_type=4,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^ variable.other.readwrite.sql
--                ^ keyword.operator.comparison.sql
--                 ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                  ^ punctuation.separator.sequence.sql
        @freq_interval=1,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^ variable.other.readwrite.sql
--                    ^ keyword.operator.comparison.sql
--                     ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                      ^ punctuation.separator.sequence.sql
        @freq_subday_type=2,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                       ^ keyword.operator.comparison.sql
--                        ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                         ^ punctuation.separator.sequence.sql
        @freq_subday_interval=10,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                           ^ keyword.operator.comparison.sql
--                            ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^ punctuation.separator.sequence.sql
        @freq_relative_interval=0,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                             ^ keyword.operator.comparison.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
        @freq_recurrence_factor=0,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                             ^ keyword.operator.comparison.sql
--                              ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
        @active_start_date=20150713,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                        ^ keyword.operator.comparison.sql
--                         ^^^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                 ^ punctuation.separator.sequence.sql
        @active_end_date=99991231,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                      ^ keyword.operator.comparison.sql
--                       ^^^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                               ^ punctuation.separator.sequence.sql
        @active_start_time=0,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                        ^ keyword.operator.comparison.sql
--                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.separator.sequence.sql
        @active_end_time=235959,
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                      ^ keyword.operator.comparison.sql
--                       ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                             ^ punctuation.separator.sequence.sql
        @schedule_uid=N'564354f8-4985-7408-80b7-afdc2bb92d3c'
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
--      ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--       ^^^^^^^^^^^^ variable.other.readwrite.sql
--                   ^ keyword.operator.comparison.sql
--                    ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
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
EXEC @ReturnCode = msdb.dbo.sp_add_jobserver @job_id = @jobId, @server_name = N'(local)'
-- <- meta.statement.execute.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.execute.sql
-- ^ keyword.control.flow.execute
--   ^^^^^^^^^^^ variable.other.readwrite
--               ^ keyword.operator.assignment
--                 ^^^^^^^^^^^^^^^^^^^^^^^^^ meta.procedure-name
--                                           ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                            ^^^^^^ variable.other.readwrite.sql
--                                                   ^ keyword.operator.comparison.sql
--                                                     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                      ^^^^^ variable.other.readwrite.sql
--                                                           ^ punctuation.separator.sequence.sql
--                                                             ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                                              ^^^^^^^^^^^ variable.other.readwrite.sql
--                                                                          ^ keyword.operator.comparison.sql
--                                                                            ^^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                                              ^ meta.string.sql string.quoted.single.sql
--                                                                               ^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
IF (@@ERROR <> 0 OR @ReturnCode <> 0) GOTO QuitWithRollback
-- <- keyword.control.conditional.if.tsql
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
COMMIT TRANSACTION
-- <- meta.statement.transaction.sql keyword.context
--^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
-- ^^^^^^^^^^^^^^^ keyword.context
GOTO EndSave
-- <- meta.statement.transaction.sql keyword.control.flow.goto.tsql
--^^^^^^^^^^ meta.statement.transaction.sql
--^^ keyword.control.flow.goto.tsql
--   ^^^^^^^ meta.label-name.sql
QuitWithRollback:
-- <- meta.statement.transaction.sql
--^^^^^^^^^^^^^^^ meta.statement.transaction.sql
-- ^^^^^^^^^^^^^ entity.name.label
--              ^ punctuation.definition.label
    IF (@@TRANCOUNT > 0) ROLLBACK TRANSACTION
-- <- meta.statement.transaction.sql
--^^ meta.statement.transaction.sql
--  ^^^^^^^^^^^^^^^^^^^^ - meta.statement
--                       ^^^^^^^^^^^^^^^^^^^^ meta.statement.transaction.sql
--  ^^ keyword.control.conditional.if.tsql
--     ^ punctuation.section.group.begin.sql
    --  ^^^^^^^^^^^ meta.group support.variable.global
    --              ^ keyword.operator.comparison
--                    ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.section.group.end.sql
--                       ^^^^^^^^ keyword.context.tsql
--                                ^^^^^^^^^^^ keyword.context.tsql
EndSave:
-- <- meta.statement.transaction.sql entity.name.label.tsql
--^^^^^^ meta.statement.transaction.sql
--^^^^^ entity.name.label.tsql
--     ^ punctuation.definition.label.tsql

SELECT  foo AS foobar, COUNT(*) AS tally
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
-- ^^^ keyword.other.dml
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
-- ^^^^^ keyword.other.dml
--       ^^^ meta.column-name.sql

select *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
from (select * from some_table) alias_table WITH (NOLOCK)
-- <- meta.statement.select.sql
--^^^^ meta.statement.select.sql
--    ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                            ^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                          ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
-- ^ keyword.other.dml
--   ^ punctuation.section.group.begin
--    ^^^^^^ keyword.other.dml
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
--           ^^^^^^ keyword.other.dml.sql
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

SELECT DISTINCT *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
-- ^^^^^^^^^^^^ keyword.other.dml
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

USE MSSQLTipsDemo
-- <- meta.statement.use.sql keyword.context.tsql
--^^^^^^^^^^^^^^^ meta.statement.use.sql
--^ keyword.context.tsql
--  ^^^^^^^^^^^^^ meta.database-name.sql
GO
-- <- keyword.control.flow.go.tsql

select A.A
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^ meta.statement.select.sql
--               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql
--                                                                                       ^^^^^^^^ meta.statement.select.sql
--^^^^^^^^ keyword.other.dml
--         ^ meta.table-name
--           ^^ keyword.control.conditional
--              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group
--              ^ punctuation.section.group.begin
--               ^^^^^^ keyword.other.dml
--                      ^^^ keyword.other.dml.tsql
--                          ^ meta.number.integer.decimal.tsql constant.numeric.value.tsql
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
--                                                                                         ^ keyword.operator.comparison
--                                                                                           ^^^^ meta.column-name

SELECT [EmpID]
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--^^^^^^^ keyword.other
--        ^^^ keyword.other
--           ^ punctuation.section.group.begin
--            ^^^^^^^^^^ string.quoted.single
--                      ^ punctuation.section.group.end
--                       ^ punctuation.separator.sequence
          ROOT('EmployeeDetails'), ELEMENTS XSINIL, XMLSCHEMA('urn:tutorialgateway.org');
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                                                      ^ - meta.statement
--        ^^^^ keyword.other
--            ^ punctuation.section.group.begin
--             ^^^^^^^^^^^^^^^^^ string.quoted.single
--                              ^ punctuation.section.group.end
--                               ^ punctuation.separator.sequence
--                                 ^^^^^^^^ keyword.other
--                                          ^^^^^^ keyword.other
--                                                ^ punctuation.separator.sequence
--                                                  ^^^^^^^^^ keyword.other
--                                                           ^ punctuation.section.group.begin.sql
--                                                            ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                                             ^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                                                                     ^ punctuation.section.group.end.sql
--                                                                                      ^ punctuation.terminator.statement.sql
------------------------

SELECT PR.ProductID, PR.ReviewerName, PR.Comments, PP.Name
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT PR.ProductID, PR.ReviewerName, PR.Comments, PP.Name
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT PR.ProductID, PR.ReviewerName, PR.Comments, PP.Name
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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


-- Pivot table with one row and five columns
SELECT 'AverageCost' AS Cost_Sorted_By_Production_Days,
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--^^^^^^ keyword.other.dml.sql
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

SELECT  item.ID AS DatePivotID,
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
-- ^^^^^ keyword.other.dml
--       ^^^^ meta.column-name.sql
--           ^ meta.column-name.sql punctuation.accessor.dot.sql
--            ^^ meta.column-name.sql

------------
-- Create the table and insert values as portrayed in the previous example.
CREATE TABLE pvt (VendorID INT, Emp1 INT, Emp2 INT,
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
INSERT INTO pvt VALUES (1,4,3,5,4,4);
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
INSERT INTO pvt VALUES (2,4,1,5,5,5);
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
INSERT INTO pvt VALUES (3,4,3,5,4,4);
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
INSERT INTO pvt VALUES (4,4,2,5,5,4);
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
INSERT INTO pvt VALUES (5,5,1,5,5,5);
-- <- meta.statement.insert.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.insert.sql
--                                  ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
-- Unpivot the table.
SELECT VendorID, Employee, Orders
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--  ^^^^^^ keyword.other.dml.sql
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

SELECT * FROM Department D
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^^^^^^ meta.table-name.sql
--                       ^ meta.alias.table.sql
OUTER APPLY dbo.fn_GetAllEmployeeOfADepartment(D.DepartmentID, 123, 'testing123')
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^ keyword.other.dml.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.function-call support.function
--                                            ^ meta.function-call meta.group punctuation.section.arguments.begin
--                                             ^^^^^^^^^^^^^^ meta.function-call meta.group meta.column-name
--                                                           ^ meta.function-call meta.group punctuation.separator.arguments
--                                                             ^^^ meta.function-call meta.group meta.number.integer.decimal constant.numeric.value
--                                                                ^ meta.function-call meta.group punctuation.separator.arguments
--                                                                  ^^^^^^^^^^^^ meta.function-call meta.group string.quoted.single
--                                                                              ^ meta.function-call meta.group punctuation.section.arguments.end
GO
-- <- keyword.control.flow.go.tsql

SELECT DB_NAME(r.database_id) AS [Database], st.[text] AS [Query]
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--          ^^^^^^^^^^^^^^^^^^^^ meta.function-call support.function
--                              ^ meta.function-call meta.group punctuation.section.arguments.begin
--                               ^^^^^^^^^^^^^ meta.function-call meta.group meta.column-name
--                                            ^ meta.function-call meta.group punctuation.section.arguments.end
--                                              ^^ meta.alias.table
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

SELECT p.BusinessEntityID ,
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--                                           ^^ meta.alias.table
--                                              ^^^^^^^^^^^^^^^^^^ keyword.other
--                                                                 ^^^^^^^^^ meta.group.tablesample
--                                                                 ^ punctuation.section.group.begin
--                                                                  ^^ meta.number.integer.decimal constant.numeric.value
--                                                                     ^^^^ constant.language
--                                                                         ^ punctuation.section.group.end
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

-- SELECT stmt using OPENXML rowset provider
SELECT *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
SELECT  *
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--                   ^^^^^^ keyword.other.dml.sql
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

SELECT a.*
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT * FROM Person.Address
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                           ^ - meta.statement
--^^^^ keyword.other.dml - meta.group
--     ^^^^^^^^^^^^^^^^^^^^^^ meta.group
--     ^ punctuation.section.group.begin
--      ^^^^^^^^^^^^^^^^^^^^ keyword.other
--                          ^ punctuation.section.group.end
--                           ^ punctuation.terminator.statement

SELECT FLOOR(hours / 24) as days, hours%24 as hours
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

-- Temporal table
CREATE TABLE Department
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--^^^^ keyword.other.ddl.sql
--     ^^^^^ keyword.other.ddl.sql
--           ^^^^^^^^^^ entity.name.struct.table.sql
(
-- <- meta.statement.create.sql punctuation.section.group.begin.sql
    DepartmentNumber CHAR(10) NOT NULL PRIMARY KEY CLUSTERED,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                 ^^^^^^^ storage.type.sql
--                        ^ storage.type.sql punctuation.section.group.begin.tsql
--                         ^^ storage.type.sql constant.numeric.sql
--                           ^ storage.type.sql punctuation.section.group.end.tsql
--                             ^^^ keyword.operator.logical.sql
--                                 ^^^^ constant.language.null.sql
--                                     ^ punctuation.separator.sequence.sql
    ManagerID INT NULL,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--            ^^^ storage.type.sql
--                ^^^^ constant.language.null.sql
--                    ^ punctuation.separator.sequence.sql
    ParentDepartmentNumber CHAR(10) NULL,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^ meta.column-name.sql variable.other.member.declaration.sql
--                         ^^^^ storage.type.sql
--                             ^ storage.type.sql punctuation.section.group.begin.tsql
--                              ^^ storage.type.sql constant.numeric.sql
--                                ^ storage.type.sql punctuation.section.group.end.tsql
--                                  ^^^^ constant.language.null.sql
--                                      ^ punctuation.separator.sequence.sql
    SysStartTime DATETIME2 GENERATED ALWAYS AS ROW START HIDDEN NOT NULL,
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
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
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--  ^^^^^^^^^^^^^^^^^^^^^^ storage.modifier
--                         ^ punctuation.section.group.begin
--                          ^^^^^^^^^^^^ meta.column-name - variable.other.member.declaration
--                                      ^ punctuation.separator.sequence
--                                        ^^^^^^^^^^ meta.column-name - variable.other.member.declaration
--                                                  ^ punctuation.section.group.end
)
-- <- meta.statement.create.sql punctuation.section.group.end.sql
WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE = dbo.Department_History, DATA_CONSISTENCY_CHECK = ON));
-- <- meta.statement.create.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql meta.clause.with.sql
--                                                                                                 ^ - meta.statement - meta.clause.with
--^^ keyword.other.dml
--   ^ punctuation.section.group.begin
--    ^^^^^^^^^^^^^^^^^ constant.language.with.tsql
--                      ^ keyword.operator.assignment
--                        ^^ constant.language.boolean
--                           ^ punctuation.section.group.begin
--                            ^^^^^^^^^^^^^ constant.language.with.tsql
--                                          ^ keyword.operator.assignment
--                                            ^^^^^^^^^^^^^^^^^^^^^^ meta.table-name
--                                                                  ^ punctuation.separator.sequence
--                                                                    ^^^^^^^^^^^^^^^^^^^^^^ constant.language.with
--                                                                                           ^ keyword.operator.assignment
--                                                                                             ^^ constant.language.boolean
--                                                                                               ^ punctuation.section.group.end
--                                                                                                ^ punctuation.section.group.end
--                                                                                                 ^ punctuation.terminator.statement

-- https://stackoverflow.com/a/14860368/4473405
SELECT  a,
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--                     ^^^^^ keyword.other.dml.sql
--                           ^^ keyword.other.dml.sql
--                              ^ meta.column-name.sql
                         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS [Rows],
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                       ^^^^^^^^^^^^ keyword.other.sql
--                                    ^^^^^^^^^ keyword.other.sql
--                                              ^^^^^^^^^ keyword.other.sql
--                                                        ^^^ keyword.operator.logical.sql
--                                                            ^^^^^^^^^^^ keyword.other.sql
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
--                     ^^^^^ keyword.other.dml.sql
--                           ^^ keyword.other.dml.sql
--                              ^ meta.column-name.sql
                         RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS [Range],
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                       ^^^^^^^^^^^^^ keyword.other.sql
--                                     ^^^^^^^^^ keyword.other.sql
--                                               ^^^^^^^^^ keyword.other.sql
--                                                         ^^^ keyword.operator.logical.sql
--                                                             ^^^^^^^^^^^ keyword.other.sql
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

SELECT STRING_AGG (CONVERT(NVARCHAR(max),FirstName), CHAR(13)) AS csv
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT STRING_AGG(CONVERT(NVARCHAR(max), ISNULL(FirstName,'N/A')), ',') AS csv
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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

SELECT TOP 10 City, STRING_AGG(CONVERT(NVARCHAR(max), EmailAddress), ';') WITHIN GROUP (ORDER BY EmailAddress ASC) AS Emails
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^ keyword.other.dml.tsql
--         ^^ meta.number.integer.decimal.tsql constant.numeric.value.tsql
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
--                                                                        ^^^^^^^^^^^^ keyword.other.tsql
--                                                                                     ^ meta.group.sql punctuation.section.group.begin.sql
--                                                                                      ^^^^^^^^ meta.group.sql keyword.other.dml.sql
--                                                                                               ^^^^^^^^^^^^ meta.group.sql meta.column-name.sql
--                                                                                                            ^^^ meta.group.sql keyword.other.order.sql
--                                                                                                               ^ meta.group.sql punctuation.section.group.end.sql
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

SELECT NEXT VALUE FOR Test.DecSeq;
-- <- meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                               ^ - meta.statement
-- ^^^ keyword.other.dml
--     ^^^^^^^^^^ keyword.other
--                ^^^ keyword.other
--                    ^^^^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^^^^^^ meta.column-name.sql
--                               ^ punctuation.terminator.statement.sql

select * from @foo
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--             ^^^ meta.table-name.sql variable.other.readwrite.sql
select * from @inserted
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql variable.other.readwrite.sql punctuation.definition.variable.sql
--             ^^^^^^^^ meta.table-name.sql variable.other.readwrite.sql

SELECT * FROM #SampleTempTable WHERE id IS DISTINCT FROM 17;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                                         ^ - meta.statement
--^^^^ keyword.other.dml.sql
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
DROP TABLE IF EXISTS #SampleTempTable;
-- <- meta.statement.drop.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.drop.sql
--                                   ^ - meta.statement
--^^ keyword.other.ddl.sql
--   ^^^^^ keyword.other.ddl.sql
--         ^^ keyword.control.conditional.if.sql
--            ^^^^^^ keyword.operator.logical.sql
--                   ^ meta.table-name.sql punctuation.definition.variable.tsql
--                    ^^^^^^^^^^^^^^^ meta.table-name.sql
--                                   ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql

SELECT * FROM table FOR SYSTEM_TIME AS OF 131512 alias
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.table-name.sql
--                  ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^ keyword.operator.assignment.as.sql
--                                     ^^ keyword.operator.logical.sql
--                                        ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                               ^^^^^ meta.alias.table.sql

SELECT * FROM table FOR SYSTEM_TIME CONTAINED IN (131512, 231) alias
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^^^^^ meta.table-name.sql
--                  ^^^^^^^^^^^^^^^ keyword.other.dml.sql
--                                  ^^^^^^^^^^^^ keyword.operator.logical
--                                               ^^^^^^^^^^^^^ meta.group.sql
--                                               ^ punctuation.section.group.begin.sql
--                                                ^^^^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                      ^ punctuation.separator.sequence.sql
--                                                        ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                           ^ punctuation.section.group.end.sql
--                                                             ^^^^^ meta.alias.table.sql
--

SELECT e.BusinessEntityID, e.NationalIDNumber, e.OrganizationNode, e.JobTitle,
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--          ^ meta.function-call.sql support.function.sql
--           ^ meta.function-call.sql support.function.sql punctuation.accessor.dot.sql
--            ^^^^^^^ meta.function-call.sql support.function.sql
--                   ^ meta.function-call.sql support.function.sql punctuation.accessor.dot.sql
--                    ^^^^^ meta.function-call.sql support.function.sql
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

SELECT * FROM t WITH (NOLOCK) JOIN u ON t.id = u.id FOR XML AUTO
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--              ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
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
--                                                  ^^^^ keyword.other.tsql
--                                                      ^^^ keyword.other.tsql
--                                                          ^^^^ keyword.other.tsql
GO
-- <- keyword.control.flow.go.tsql - meta.statement

SELECT @x = 1
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--      ^ variable.other.readwrite.sql
--        ^ keyword.operator.comparison.sql
--          ^ meta.number.integer.decimal.sql constant.numeric.value.sql
SET @y = 2
-- <- meta.statement.set.sql keyword.other.dml.sql - meta.statement.select
--^^^^^^^^ meta.statement.set.sql - meta.statement.select
--^ keyword.other.dml.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^ variable.other.readwrite.sql
--     ^ keyword.operator.assignment.sql
--       ^ meta.number.integer.decimal.sql constant.numeric.value.sql

SELECT * FROM t CROSS APPLY (SELECT TOP 1 * FROM u WHERE u.id = t.id) AS a
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                                  ^^^^^^ meta.statement.select.sql - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^ keyword.other.dml.sql
--                    ^^^^^ keyword.other.dml.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^^^^^ keyword.other.dml.sql
--                                  ^^^ keyword.other.dml.tsql
--                                      ^ meta.number.integer.decimal.tsql constant.numeric.value.tsql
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

SELECT * FROM t WITH (NOLOCK) WHERE a IN (SELECT a FROM u WITH (NOLOCK))
-- <- meta.statement.select.sql keyword.other.dml.sql - meta.statement.select meta.statement.select
--^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--              ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select
--                           ^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--                                        ^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select meta.statement.select
--                                                        ^^^^^^^^^^^^^ meta.statement.select.sql meta.group.sql meta.statement.select.sql meta.clause.with.sql - meta.statement.select meta.statement.select meta.statement.select
--                                                                     ^ meta.statement.select.sql - meta.clause.with - meta.statement.select meta.statement.select
--^^^^ keyword.other.dml.sql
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
--                                        ^^^^^^ keyword.other.dml.sql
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

SELECT TRIM(' x '), SUBSTRING(a, 1, 2), a AS [unknown], [array] FROM t WITH (NOLOCK) WHERE a BETWEEN 1 AND 2
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                                                                     ^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                                                  ^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--^^^^ keyword.other.dml.sql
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
--                                                                                           ^^^^^^^ keyword.operator.logical.sql
--                                                                                                   ^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                                                                                                     ^^^ keyword.operator.logical.sql
--                                                                                                         ^ meta.number.integer.decimal.sql constant.numeric.value.sql

SELECT * FROM t TABLESAMPLE (10 PERCENT)
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^ constant.other.wildcard.asterisk.sql
--       ^^^^ keyword.other.dml.sql
--            ^ meta.table-name.sql
--              ^^^^^^^^^^^ keyword.other.sql
--                          ^ punctuation.section.group.begin.sql
--                           ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                              ^^^^^^^ constant.language.sql
--                                     ^ punctuation.section.group.end.sql

SELECT * FROM OPENJSON(@json) WITH (id int '$.id') AS j;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql - meta.clause.with
--                            ^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql meta.clause.with.sql
--                                                 ^^^^ meta.statement.select.sql - meta.clause.with
--                                                     ^ - meta.statement
--^^^^ keyword.other.dml.sql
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

SELECT value FROM STRING_SPLIT('a,b', ',') AS s;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                             ^ - meta.statement
--^^^^ keyword.other.dml.sql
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

SELECT value FROM GENERATE_SERIES(1, 10) g;
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--                                        ^ - meta.statement
--^^^^ keyword.other.dml.sql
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

-- ----------------------------------------------------------------------------
-- SET statements
-- ----------------------------------------------------------------------------

SET @Path = 'X:\nowayout\'
-- <- meta.statement.set.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml
--  ^^^^^ variable.other.readwrite
--        ^ keyword.operator
--          ^^^^^^^^^^^^^^ string.quoted.single - constant
--          ^ punctuation.definition.string.begin
--                       ^ punctuation.definition.string.end
--                        ^ - string

SET @Blah = 'He said, ''hello world''.'
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^ variable.other.readwrite.sql
--        ^ keyword.operator.assignment.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^ string.quoted.single
--                    ^^ constant.character.escape
--                                 ^^ constant.character.escape
--                                     ^ - string

SET @Blah = CASE WHEN @x = 2 THEN 'Y' CASE WHEN @z = @x THEN 'N' ELSE NULL END
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^ meta.statement.set.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql meta.statement.conditional.case.sql
--                                                                             ^ - meta.statement.conditional
--^ keyword.other.dml.sql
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
SET @Blah = CASE @x WHEN 2 THEN 'Y' WHEN @z THEN 'N' ELSE NULL END
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^ meta.statement.set.sql
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql meta.statement.conditional.case.sql
--                                                                ^ - meta.statement.conditional
--^ keyword.other.dml.sql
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

SET @path = 'C:\Backup\'
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^ variable.other.readwrite.sql
--        ^ keyword.operator.assignment.sql
--          ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--           ^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql

SET @Message = 'Importing data from file...'
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^^^^ variable.other.readwrite.sql
--           ^ keyword.operator.assignment.sql
--             ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--              ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                        ^^^^ meta.string.sql string.quoted.single.sql
--                             ^^^^ meta.string.sql string.quoted.single.sql
--                                  ^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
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

SET @local_datetime = cast(t.created_date AT TIME ZONE 'UTC' AT TIME ZONE 'Central European Standard Time' as time)
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--^ keyword.other.dml.sql
--  ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--   ^^^^^^^^^^^^^^ variable.other.readwrite.sql
--                  ^ keyword.operator.assignment.sql
--                    ^^^^ support.function.sql
--                        ^ punctuation.section.arguments.begin.sql
--                         ^ meta.column-name.sql
--                          ^ meta.column-name.sql punctuation.accessor.dot.sql
--                           ^^^^^^^^^^^^ meta.column-name.sql
--                                        ^^^^^^^^^^^^ storage.modifier.tsql
--                                                     ^^^^^ meta.string.sql string.quoted.single.sql
--                                                           ^^^^^^^^^^^^ storage.modifier.tsql
--                                                                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                                                                                         ^^ keyword.operator.assignment.as.sql
--                                                                                                            ^^^^ storage.type.sql
--                                                                                                                ^ punctuation.section.arguments.end.sql

set transaction isolation level read committed;
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                              ^^^^^^^^^^^^^^ constant.language.tsql
--                                            ^ punctuation.terminator.statement.sql - meta.statement.set

SET DEADLOCK_PRIORITY @deadlock_var;
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                                 ^ - meta.statement
--^ keyword.other.dml.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                    ^ punctuation.definition.variable.sql
--                     ^^^^^^^^^^^^ variable.other.readwrite.sql
--                                 ^ punctuation.terminator.statement.sql
SET DEADLOCK_PRIORITY NORMAL;
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                          ^ - meta.statement
--^ keyword.other.dml.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                    ^^^^^^ constant.language.tsql
--                          ^ punctuation.terminator.statement.sql
SET DEADLOCK_PRIORITY -10;
-- <- meta.statement.set.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--                       ^ - meta.statement
--^ keyword.other.dml.sql
--  ^^^^^^^^^^^^^^^^^ constant.language.switch.tsql
--                    ^ keyword.operator.arithmetic.sql
--                     ^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                       ^ punctuation.terminator.statement.sql

-- ----------------------------------------------------------------------------
-- UPDATE statements
-- ----------------------------------------------------------------------------

UPDATE TableAlias
-- <- meta.statement.update.sql
--^^^^^^^^^^^^^^^ meta.statement.update.sql
-- ^^^ keyword.other.dml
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
-- ^^^^^^^ keyword.other.dml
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
--  ^^^^^^ keyword.other.dml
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

UPDATE foo
-- <- meta.statement.update.sql keyword.other.dml.sql
--^^^^^^^^ meta.statement.update.sql
--^^^^ keyword.other.dml.sql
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
-- ^^^^^^^ keyword.other.dml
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

-- ----------------------------------------------------------------------------
-- USE statements
-- ----------------------------------------------------------------------------

USE master
-- <- meta.statement.use.sql keyword.context - constant
--^^^^^^^^ meta.statement.use.sql
--  ^^^^^^ meta.database-name

USE AdventureWorks2012;
-- <- meta.statement.use.sql keyword.context.tsql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.use.sql
--                    ^ - meta.statement
--^ keyword.context.tsql
--  ^^^^^^^^^^^^^^^^^^ meta.database-name.sql
--                    ^ punctuation.terminator.statement.sql
GO
-- <- keyword.control.flow.go.tsql
SELECT i.ProductID, p.Name, i.LocationID, i.Quantity
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
--  ^ punctuation.separator.sequence
--   ^^^^ meta.function-call support.function
--       ^ punctuation.section.arguments.begin.sql
--        ^ punctuation.section.arguments.end.sql
--          ^^^^ keyword.other
--               ^ punctuation.section.group.begin.sql
--                ^^^^^^^^^^^^ meta.group keyword.other
--                             ^ meta.column-name.sql
--                              ^ meta.column-name.sql punctuation.accessor.dot.sql
--                               ^^^^^^^^^^ meta.column-name.sql
--                                          ^^^^^^^^ meta.group keyword.other.dml
--                                                   ^ meta.column-name.sql
--                                                    ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                     ^^^^^^^^ meta.column-name.sql
--                                                              ^^^^ meta.group keyword.other.order
--                                                                  ^ punctuation.section.group.end.sql
--                                                                    ^^ keyword.operator.assignment.as
--                                                                       ^^^^ meta.alias.column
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
--                 ^^^^^^^ keyword.operator.logical
--                         ^ meta.number.integer.decimal constant.numeric.value
--                           ^^^ keyword.operator.logical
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

USE [AdventureWorks]
-- <- meta.statement.use.sql keyword.context.tsql
--^^^^^^^^^^^^^^^^^^ meta.statement.use.sql
--^ keyword.context.tsql
--  ^ meta.database-name.sql punctuation.definition.identifier.begin.sql
--   ^^^^^^^^^^^^^^ meta.database-name.sql
--                 ^ meta.database-name.sql punctuation.definition.identifier.end.sql
GO
-- <- keyword.control.flow.go.tsql
SELECT PR.ProductID, PR.ReviewerName, PR.Comments, PP.Name
-- <- meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.select.sql
--^^^^ keyword.other.dml.sql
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
-- WHILE statements
-- ----------------------------------------------------------------------------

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
      SET @fileName = @path + @name + '_' + @fileDate + '.BAK'
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.set.sql
--    ^^^ keyword.other.dml.sql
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
      BACKUP DATABASE @name TO DISK = @fileName
-- <- meta.statement.set.sql
--^^^^ meta.statement.set.sql - meta.statement.backup
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.backup.sql - meta.statement.set
--    ^^^^^^^^^^^^^^^ keyword.other
--                    ^^^^^ variable.other.readwrite
--                          ^^ keyword.other
--                             ^^^^ keyword.other
--                                  ^ keyword.operator
--                                    ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                     ^^^^^^^^ variable.other.readwrite.sql

      FETCH NEXT FROM db_cursor INTO @name
-- <- meta.statement.backup.sql
--^^^^ meta.statement.backup.sql - meta.statement.cursor
--    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.cursor.sql - meta.statement.backup
--    ^^^^^ keyword.other.sql
--          ^^^^ keyword.other.sql
--               ^^^^ keyword.other.sql
--                    ^^^^^^^^^ meta.cursor-name.sql
--                              ^^^^ keyword.other.tsql
--                                   ^ variable.other.readwrite.sql punctuation.definition.variable.sql
--                                    ^^^^ variable.other.readwrite.sql
END
--^ meta.block.sql
-- <- meta.block.sql keyword.control.flow.end

WHILE TRUE
-- <- keyword.control.loop
--    ^^^^ constant.language.boolean.true.sql
    BREAK
--  ^^^^^ keyword.control.flow.break
    CONTINUE
--  ^^^^^^^^ keyword.control.flow.continue
END
-- <- keyword.control.flow.end

-- ----------------------------------------------------------------------------
-- WITH statements
-- ----------------------------------------------------------------------------

WITH Sales_CTE (SalesPersonID, TotalSales, SalesYear)
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql keyword.operator.assignment.as
-- Define the first CTE query.
-- ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.line.double-dash
(
-- <- meta.statement.with.sql meta.clause.with.sql meta.group punctuation.section.group.begin
    SELECT SalesPersonID, SUM(TotalDue) AS TotalSales, YEAR(OrderDate) AS SalesYear
-- <- meta.statement.with.sql meta.clause.with.sql
--^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ meta.group keyword.other.dml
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^^^ meta.table-name.sql
--            ^ meta.table-name.sql punctuation.accessor.dot.sql
--             ^^^^^^^^^^^^^^^^ meta.table-name.sql
    WHERE SalesPersonID IS NOT NULL
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^^^^^ meta.column-name.sql
--                      ^^ keyword.operator.comparison.sql
--                         ^^^ keyword.operator.logical.sql
--                             ^^^^ constant.language.null.sql
       GROUP BY SalesPersonID, YEAR(OrderDate)
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--     ^^^^^ keyword.other.dml.sql
--           ^^ keyword.other.dml.sql
--              ^^^^^^^^^^^^^ meta.column-name.sql
--                           ^ punctuation.separator.sequence.sql
--                             ^^^^ support.function.sql
--                                 ^ punctuation.section.arguments.begin.sql
--                                  ^^^^^^^^^ meta.column-name.sql
--                                           ^ punctuation.section.arguments.end.sql

)
-- <- meta.statement.with.sql meta.clause.with.sql punctuation.section.group.end.sql
,   -- Use a comma to separate multiple CTE definitions.
-- <- meta.statement.with.sql meta.clause.with.sql punctuation.separator.sequence.cte
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
-- Define the second CTE query, which returns sales quota data by year for each sales person.
Sales_Quota_CTE (BusinessEntityID, SalesQuota, SalesQuotaYear)
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql keyword.operator.assignment.as
(
-- <- meta.statement.with.sql meta.clause.with.sql meta.group punctuation.section.group.begin
       SELECT BusinessEntityID, SUM(SalesQuota)AS SalesQuota, YEAR(QuotaDate) AS SalesQuotaYear
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--     ^^^^^^ meta.group keyword.other.dml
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--     ^^^^ keyword.other.dml.sql
--          ^^^^^ meta.table-name.sql
--               ^ meta.table-name.sql punctuation.accessor.dot.sql
--                ^^^^^^^^^^^^^^^^^^^^^^^ meta.table-name.sql
       GROUP BY BusinessEntityID, YEAR(QuotaDate)
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--     ^^^^^ keyword.other.dml.sql
--           ^^ keyword.other.dml.sql
--              ^^^^^^^^^^^^^^^^ meta.column-name.sql
--                              ^ punctuation.separator.sequence.sql
--                                ^^^^ support.function.sql
--                                    ^ punctuation.section.arguments.begin.sql
--                                     ^^^^^^^^^ meta.column-name.sql
--                                              ^ punctuation.section.arguments.end.sql
)
-- <- meta.statement.with.sql meta.clause.with.sql punctuation.section.group.end.sql

-- Define the outer query by referencing columns from both CTEs.
SELECT SalesPersonID
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
-- ^^^ keyword.other.dml
--     ^^^^^^^^^^^^^ meta.column-name.sql
  , SalesYear
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^ punctuation.separator.sequence.sql
--  ^^^^^^^^^ meta.column-name.sql
  , FORMAT(TotalSales,'C','en-us') AS TotalSales
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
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
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^ punctuation.separator.sequence.sql
--  ^^^^^^^^^^^^^^ meta.column-name.sql
  , FORMAT (SalesQuota,'C','en-us') AS SalesQuota
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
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
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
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
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^ meta.table-name.sql
JOIN Sales_Quota_CTE ON Sales_Quota_CTE.BusinessEntityID = Sales_CTE.SalesPersonID
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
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
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--                  ^^^ keyword.operator.logical.sql
--                      ^^^^^^^^^ meta.column-name.sql
--                               ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                ^^^^^^^^^ meta.column-name.sql
--                                          ^ keyword.operator.comparison.sql
--                                            ^^^^^^^^^^^^^^^ meta.column-name.sql
--                                                           ^ meta.column-name.sql punctuation.accessor.dot.sql
--                                                            ^^^^^^^^^^^^^^ meta.column-name.sql
ORDER BY SalesPersonID, SalesYear;
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--                               ^ - meta.statement
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^^^^^^^^^^^^^ meta.column-name.sql
--                    ^ punctuation.separator.sequence.sql
--                      ^^^^^^^^^ meta.column-name.sql
--                               ^ punctuation.terminator.statement.sql

WITH DirectReports(ManagerID, EmployeeID, Title, EmployeeLevel) AS
-- <- meta.statement.with.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql punctuation.section.group.begin.sql
    SELECT ManagerID, EmployeeID, Title, 0 AS EmployeeLevel
-- <- meta.statement.with.sql meta.clause.with.sql
--^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.dml.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^ meta.table-name.sql
--          ^ meta.table-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^^^ meta.table-name.sql
    WHERE ManagerID IS NULL
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^^^^^^^ meta.column-name.sql
--                  ^^ keyword.operator.comparison.sql
--                     ^^^^ constant.language.null.sql
    UNION ALL
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^^ keyword.other.dml.sql
    SELECT e.ManagerID, e.EmployeeID, e.Title, EmployeeLevel + 1
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^^^ keyword.other.dml.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
--       ^^^ meta.table-name.sql
--          ^ meta.table-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^^^ meta.table-name.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^ meta.alias.table.sql
        INNER JOIN DirectReports AS d
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^ keyword.other.dml.sql
--            ^^^^ keyword.other.dml.sql
--                 ^^^^^^^^^^^^^ meta.table-name.sql
--                               ^^ keyword.operator.assignment.as.sql
--                                  ^ meta.alias.table.sql
        ON e.ManagerID = d.EmployeeID
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^ keyword.control.conditional.sql
--         ^ meta.column-name.sql
--          ^ meta.column-name.sql punctuation.accessor.dot.sql
--           ^^^^^^^^^ meta.column-name.sql
--                     ^ keyword.operator.comparison.sql
--                       ^ meta.column-name.sql
--                        ^ meta.column-name.sql punctuation.accessor.dot.sql
--                         ^^^^^^^^^^ meta.column-name.sql
)
-- <- meta.statement.with.sql meta.clause.with.sql punctuation.section.group.end.sql
SELECT ManagerID, EmployeeID, Title, EmployeeLevel
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
--                ^^^^^^^^^^ meta.column-name.sql
--                          ^ punctuation.separator.sequence.sql
--                            ^^^^^ meta.column-name.sql
--                                 ^ punctuation.separator.sequence.sql
--                                   ^^^^^^^^^^^^^ meta.column-name.sql
FROM DirectReports
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^^^^ meta.table-name.sql
ORDER BY ManagerID
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^ keyword.other.dml.sql
--       ^^^^^^^^^ meta.column-name.sql
OPTION (MAXRECURSION 3)
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
-- ^^^ keyword.other.dml
--     ^ meta.group punctuation.section.group.begin
--      ^^^^^^^^^^^^ meta.group constant.language.with
--                   ^ meta.group constant.language.with
--                    ^ meta.group punctuation.section.group.end

WITH cte_table AS ( SELECT blah )
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--                  ^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                              ^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
-- ^ keyword.other.dml
--   ^^^^^^^^^ meta.cte-table-name
--             ^^ keyword.operator.assignment.as
--                ^ meta.group punctuation.section.group.begin
--                  ^^^^^^ meta.group keyword.other.dml
--                         ^^^^ meta.group meta.column-name
--                              ^ meta.group punctuation.section.group.end
SELECT cte_table.* FROM cte_table
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
-- ^^^ keyword.other.dml
--     ^^^^^^^^^^ meta.column-name
--               ^ constant.other.wildcard.asterisk
--                 ^^^^ keyword.other.dml
--                      ^^^^^^^^^ meta.table-name

;WITH A AS
--^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
-- <- punctuation.terminator.statement.sql - meta.statement
--^^^ keyword.other.dml.sql
--    ^ meta.cte-table-name.sql
--      ^^ keyword.operator.assignment.as.sql
    (
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^ meta.statement.with.sql meta.clause.with.sql
--  ^ punctuation.section.group.begin.sql
        SELECT
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--      ^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^^ keyword.other.dml.sql
            Foo.ID AS [FooID],
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^ meta.column-name.sql
--             ^ meta.column-name.sql punctuation.accessor.dot.sql
--              ^^ meta.column-name.sql
--                 ^^ keyword.operator.assignment.as.sql
--                    ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                     ^^^^^ meta.alias.column.sql
--                          ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                           ^ punctuation.separator.sequence.sql
            Character,
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^^^^^ meta.column-name.sql
--                   ^ punctuation.separator.sequence.sql
            Universe,
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^^^^ meta.column-name.sql
--                  ^ punctuation.separator.sequence.sql
            COUNT(Bar.*) AS BarCount
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^ support.function.aggregate.sql
--               ^ punctuation.section.arguments.begin.sql
--                ^^^ meta.column-name.sql
--                   ^ meta.column-name.sql punctuation.accessor.dot.sql
--                    ^ meta.column-name.sql constant.other.wildcard.asterisk.sql
--                     ^ punctuation.section.arguments.end.sql
--                       ^^ keyword.operator.assignment.as.sql
--                          ^^^^^^^^ meta.alias.column.sql
        FROM
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^ keyword.other.dml.sql
            Foo
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^ meta.table-name.sql
            LEFT JOIN Bar B WITH (NOLOCK) ON B.Something = 1 AND B.Example = Foo.Example AND B.[When] >= @intervalDate_Start AND B.[When] < @intervalDate_End
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--                          ^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.clause.with.sql
--                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^ keyword.other.dml.sql
            @intervalDate_Start <= Foo.CreationTime AND Foo.CreationTime < @intervalDate_End
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^ keyword.other.dml.sql
--            ^^ keyword.other.dml.sql
            ISNULL(Foo.Example, Foo.ID)
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--  ^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--  ^ punctuation.section.group.end.sql
--   ^ punctuation.separator.sequence.cte.tsql
    B AS
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^ meta.statement.with.sql meta.clause.with.sql
--  ^ meta.cte-table-name
--    ^^ keyword.operator.assignment.as
    (
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^ meta.statement.with.sql meta.clause.with.sql
--  ^ punctuation.section.group.begin.sql
        SELECT
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--      ^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--      ^^^^^^ meta.group keyword.other.dml
            FooID,
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--          ^^^^^ meta.column-name.sql
--               ^ punctuation.separator.sequence.sql
            CASE WHEN Character = 'Zoidberg'
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql - meta.statement.conditional
--          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--          ^^^^ keyword.control.conditional.case.sql
--               ^^^^ keyword.control.conditional.when.sql
--                    ^^^^^^^^^ meta.column-name.sql
--                              ^ keyword.operator.comparison.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
                THEN
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--              ^^^^ keyword.control.conditional.then.sql
                    CASE WHEN SUBSTRING(Universe, 1, 3) IN ('140', '170','290','235')
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--                      ^^^^ keyword.control.conditional.then.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
                        ELSE 'Pasturama'
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--                      ^^^^ keyword.control.conditional.else.sql
--                           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                            ^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                     ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
                    END
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql meta.statement.conditional.case.sql
--                  ^^^ keyword.control.conditional.end.sql
                ELSE Universe
-- <- meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql meta.group.sql meta.statement.select.sql
--              ^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--              ^^^^ keyword.control.conditional.else.tsql
--                   ^^^^^^^^ meta.column-name.sql
            END AS Universe,
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
--          ^^^ keyword.control.flow.end.tsql
--              ^^ keyword.operator.assignment.as.sql
--                 ^^^^^^^^ meta.alias.column.sql
--                         ^ punctuation.separator.sequence.sql
            BarCount
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
--          ^^^^^^^^ meta.column-name.sql
        FROM
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
--      ^^^^ keyword.other.dml.sql
            A a
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
--          ^ meta.table-name.sql
--            ^ meta.alias.table.sql
    )
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^ meta.statement.with.sql meta.clause.with.sql
--  ^ punctuation.section.group.end.sql
    SELECT
-- <- meta.statement.with.sql meta.clause.with.sql
--^^ meta.statement.with.sql meta.clause.with.sql - meta.statement.select
--  ^^^^^^ meta.statement.with.sql meta.statement.select.sql - meta.clause.with
--  ^^^^^^ keyword.other.dml.sql
        *
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--      ^ constant.other.wildcard.asterisk.sql
    FROM
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^ meta.statement.with.sql meta.statement.select.sql
--  ^^^^ keyword.other.dml.sql
        B
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--      ^ meta.table-name.sql
    ORDER BY Universe DESC
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--  ^^^^^ keyword.other.dml.sql
--        ^^ keyword.other.dml.sql
--           ^^^^^^^^ meta.column-name.sql
--                    ^^^^ keyword.other.order.sql


CREATE TABLE foo (id [int] PRIMARY KEY, [test me] [varchar] (5))
-- <- meta.statement.create.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
-- ^^^ keyword.other.ddl
--     ^^^^^ keyword.other
--           ^^^ entity.name.struct
--               ^ punctuation.section.group.begin
--                ^^ meta.column-name
--                   ^^^^^ storage.type
--                         ^^^^^^^^^^^ storage.modifier
--                                    ^ punctuation.separator.sequence
--                                      ^^^^^^^^^ meta.column-name
--                                                ^^^^^^^^^^^^^ storage.type
--                                                           ^ constant.numeric
--                                                             ^ punctuation.section.group.end
GO
-- <- keyword.control.flow.go
CREATE TABLE foo ([int] [int] PRIMARY KEY, [test'hello¬world'@"me"] [varchar] (5));
-- <- meta.statement.create.sql keyword.other.ddl.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.create.sql
--                                                                                ^ - meta.statement
--^^^^ keyword.other.ddl.sql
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

WITH XMLNAMESPACES ('uri' as ns1)
-- <- meta.statement.with.sql meta.clause.with.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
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
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^^ meta.column-name.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                   ^^^^^^^^^^^^^ meta.alias.column.sql
--                                ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                                 ^ punctuation.separator.sequence.sql
       Name      as 'ns1:Name',
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--     ^^^^ meta.column-name.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                   ^^^^^^^^ meta.alias.column.sql
--                           ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
--                            ^ punctuation.separator.sequence.sql
       Color     as 'ns1:Color'
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--     ^^^^^ meta.column-name.sql
--               ^^ keyword.operator.assignment.as.sql
--                  ^ meta.alias.column.sql punctuation.definition.identifier.begin.sql
--                   ^^^^^^^^^ meta.alias.column.sql
--                            ^ meta.alias.column.sql punctuation.definition.identifier.end.sql
FROM  Production.Product
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^ keyword.other.dml.sql
--    ^^^^^^^^^^ meta.table-name.sql
--              ^ meta.table-name.sql punctuation.accessor.dot.sql
--               ^^^^^^^ meta.table-name.sql
WHERE ProductID IN (316, 317)
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^^^^^ meta.column-name.sql
--              ^^ keyword.operator.comparison.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.section.group.end.sql
FOR XML RAW ('ns1:Prod'), ELEMENTS;
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.tsql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--                                ^ - meta.statement
--^ keyword.other.tsql
--  ^^^ keyword.other.tsql
--      ^^^ keyword.other.tsql
--          ^ punctuation.section.group.begin.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                    ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                     ^ punctuation.section.group.end.sql
--                      ^ punctuation.separator.sequence.sql
--                        ^^^^^^^^ keyword.other.tsql
--                                ^ punctuation.terminator.statement.sql

WITH XMLNAMESPACES ('uri1' as ns1,
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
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
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
--                  ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                   ^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                         ^^ keyword.operator.assignment.as.sql
--                            ^^^ meta.alias.column.sql
--                               ^ punctuation.separator.sequence.sql
                    DEFAULT 'uri2')
-- <- meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.clause.with.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.group.table-columns
--                  ^^^^^^^ constant.language.default.sql
--                          ^^^^^^ meta.string string.quoted.single
--                                ^ punctuation.section.group.end
--                                 ^ - meta.group.table-columns
SELECT ProductID,
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^^^ keyword.other.dml.sql
--     ^^^^^^^^^ meta.column-name.sql
--              ^ punctuation.separator.sequence.sql
      Name,
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--    ^^^^ meta.column-name.sql
--        ^ punctuation.separator.sequence.sql
      Color
-- <- meta.statement.with.sql meta.statement.select.sql
--^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--    ^^^^^ meta.column-name.sql
FROM Production.Product
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^ keyword.other.dml.sql
--   ^^^^^^^^^^ meta.table-name.sql
--             ^ meta.table-name.sql punctuation.accessor.dot.sql
--              ^^^^^^^ meta.table-name.sql
WHERE ProductID IN (316, 317)
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.dml.sql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--^^^ keyword.other.dml.sql
--    ^^^^^^^^^ meta.column-name.sql
--              ^^ keyword.operator.comparison.sql
--                 ^ punctuation.section.group.begin.sql
--                  ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                     ^ punctuation.separator.sequence.sql
--                       ^^^ meta.number.integer.decimal.sql constant.numeric.value.sql
--                          ^ punctuation.section.group.end.sql
FOR XML RAW ('ns1:Product'), ROOT('ns2:root'), ELEMENTS;
-- <- meta.statement.with.sql meta.statement.select.sql keyword.other.tsql
--^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ meta.statement.with.sql meta.statement.select.sql
--                                                     ^ - meta.statement
--^ keyword.other.tsql
--  ^^^ keyword.other.tsql
--      ^^^ keyword.other.tsql
--          ^ punctuation.section.group.begin.sql
--           ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--            ^^^^^^^^^^^ meta.string.sql string.quoted.single.sql
--                       ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                        ^ punctuation.section.group.end.sql
--                         ^ punctuation.separator.sequence.sql
--                           ^^^^ keyword.other.tsql
--                               ^ punctuation.section.group.begin.sql
--                                ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.begin.sql
--                                 ^^^^^^^^ meta.string.sql string.quoted.single.sql
--                                         ^ meta.string.sql string.quoted.single.sql punctuation.definition.string.end.sql
--                                          ^ punctuation.section.group.end.sql
--                                           ^ punctuation.separator.sequence.sql
--                                             ^^^^^^^^ keyword.other.tsql
--                                                     ^ punctuation.terminator.statement.sql
