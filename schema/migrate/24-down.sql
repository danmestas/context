-- Version 24 to 23: the scope judge's two tables go. A rule it moved or retired stays as it is now;
-- ctx rules move and ctx rules restore still work on it by hand.
-- Run on its own, with nothing else holding the archive:
--   sqlite3 ~/.ctx/ctx.sqlite < schema/migrate/24-down.sql   (or: ctx migrate down 23)

BEGIN IMMEDIATE;
DROP INDEX IF EXISTS ctx_scope_judged_key;
DROP TABLE IF EXISTS ctx_scope_judged;
DROP TABLE IF EXISTS ctx_scope_fail;

PRAGMA user_version = 23;
COMMIT;
