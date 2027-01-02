-- SYNTAX TEST reindent "Packages/SQL/SQLite.sublime-syntax"
CREATE TABLE IF NOT EXISTS t (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
) STRICT;

CREATE VIRTUAL TABLE f USING fts5(
    title,
    body UNINDEXED
);

CREATE TRIGGER tr AFTER INSERT ON t
FOR EACH ROW
WHEN new.id > 0
BEGIN
    INSERT INTO log (id) VALUES (new.id);
    SELECT CASE
        WHEN new.id > 1 THEN RAISE(ABORT, 'x')
    END;
END;

BEGIN IMMEDIATE;
INSERT INTO t (id) VALUES (1)
ON CONFLICT (id) DO UPDATE SET name = excluded.name;
COMMIT;
