-- Version 25 to 24: drops the ctx_usage_account state index. ctx_chunk_meta is a derived index
-- on ctx_chunk and harmless to older builds.
-- Run on its own, with nothing else holding the archive:
--   sqlite3 ~/.ctx/ctx.sqlite < schema/migrate/25-down.sql   (or: ctx migrate down 24)

BEGIN IMMEDIATE;
DROP INDEX IF EXISTS ctx_usage_account;

PRAGMA user_version = 24;
COMMIT;
