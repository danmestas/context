Amalgamations from libfossil check-in dc30e33ef9 (branch `sql-ext-int`; full hash in CHECKIN),
with the SQLite 3.55.0 they are built against. Replace these files to update; do not edit
them. libfossil is BSD-2-Clause (see LICENSE); SQLite is public domain.

`sql-ext-int` is trunk through 8d23575b5f with the `onefile`, `cowoco`, `anypipe` and
`fossilsql` branches merged on top. Since 8aa1823ae1 this adds, from `fossilsql`: every SQLite
extension error starts with its result code's name (`FSL_RC_NOT_FOUND: ...`); fsl_ticket_new
and fsl_ticket_change refuse a field that is not a ticket or ticketchng column; fsl_sync()
without a URL uses the remembered remote and fsl_clone() remembers it; fsl_status() reports
conflicts and merges; a wiki page saved in the same millisecond as its parent is still the
newest; the views fsl_wiki_pages, fsl_tags, fsl_technotes and fsl_tickets; and fsl_repos
gains location and view_suffix (ctx reads it by name). sqlite3.c and sqlite3.h are unchanged.
