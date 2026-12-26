-- SYNTAX TEST reindent "Packages/SQL/TSQL.sublime-syntax"
SELECT *
FROM (
    SELECT *
    FROM a
    INNER JOIN b ON a.ID = b.ID
) alias
WHERE 1 = 1
GO

BEGIN
    INSERT INTO a
    VALUES (123, 456)
END

BEGIN
    INSERT INTO a
    VALUES (123, 456)
GO
    INSERT INTO b
    VALUES (123, 456)
END

SELECT
a,
b,
c
FROM foo

SELECT a
,b
,c
FROM foo

CREATE TABLE hello (
    field1 int,
    field2 nvarchar(50)
)

CREATE UNIQUE NONCLUSTERED INDEX IX_some_index ON dbo.some_table(
    some_column ASC
)

SET @fileDate = CONVERT(VARCHAR(20),GETDATE(),112)

BEGIN  RAISERROR ('File "%s" does not exist', 16, -1, @FromFile)
END

SELECT COALESCE(a.field1, b.field2, c.field1) AS Blah, ISNULL(d.field1, 'default') as field1

'no indentation increase when an unclosed open paren is in a string('
BEGIN
    'no indentation decrease when a close paren with no matching open paren on the same line is in a string)'
    null
    -- no indentation increase when an unclosed open paren is in a comment (
    --no indentation decrease when a close paren with no matching open paren on the same line is in a comment )
    null
END

IF @a > 0
    SELECT 1
ELSE
    SELECT 2
IF @a > 0 SET @b = 1
IF @a > 0 SELECT 1;
WHILE @a > 0
BEGIN
    SET @a -= 1
END
BEGIN
    IF EXISTS (
        SELECT 1
        FROM t
    )
    BEGIN
        BEGIN TRY
            EXEC p
        END TRY
        BEGIN CATCH
            THROW
        END CATCH
    END
    ELSE
    BEGIN
        SELECT CASE
            WHEN @a = 1 THEN 2
            ELSE 3
        END
    END
    IF UPDATE(a)
        ROLLBACK
    ELSE IF @a = 1
        COMMIT
    SELECT 'then' -- begin
END
MERGE INTO t
USING s
ON t.a = s.a
WHEN MATCHED THEN
    DELETE;
BEGIN TRANSACTION
UPDATE t SET a = 1
END CONVERSATION @h
COMMIT TRAN
GO
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 't')
    CREATE TABLE t (
        a int
    );
GO
SELECT CASE WHEN a = 1 THEN 2
ELSE 3 END AS x
FROM t
SELECT 1
