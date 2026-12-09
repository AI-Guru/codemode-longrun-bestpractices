Build MiniSQL: a SQLite-compatible SQL database engine in plain Node.js (CommonJS, Node 22, no npm dependencies, do not use node:sqlite or any other existing SQL engine) in this directory. Use Code Mode workflows: fan the work out to parallel agents with agent() inside execute scripts.

Public API (index.js in this directory):
  const { Database } = require('./index.js')
  const db = new Database()            // in-memory
  const db = new Database('data.json') // persisted to that file; reopening restores tables, views, triggers
  db.exec(sql)  // runs one or more ;-separated statements, returns the result of the LAST statement:
                //   SELECT or any statement with RETURNING -> { columns: string[], rows: any[][] }
                //   anything else -> { changes: number }  (rows inserted/updated/deleted, 0 for DDL)
  Errors throw an Error whose message starts with "SQL error:".

Semantics: behave exactly like SQLite 3.53 for everything below (types and affinity, NULL logic, integer vs real arithmetic, NULLs sort first, LIKE case-insensitive for ASCII, etc.).

Scope:
- CREATE TABLE [IF NOT EXISTS] with INTEGER/REAL/TEXT/BLOB columns, PRIMARY KEY (INTEGER PRIMARY KEY = rowid), NOT NULL, UNIQUE, DEFAULT (incl. expressions), CHECK, COLLATE NOCASE; DROP TABLE [IF EXISTS]; ALTER TABLE ADD COLUMN / RENAME TO / RENAME COLUMN / DROP COLUMN
- INSERT (VALUES, SELECT, DEFAULT VALUES), INSERT OR REPLACE / OR IGNORE, ON CONFLICT DO UPDATE / DO NOTHING (excluded.*), RETURNING; UPDATE and DELETE with WHERE and RETURNING
- SELECT: expressions, *, aliases, DISTINCT, WHERE, GROUP BY/HAVING, ORDER BY (alias, number, COLLATE, NULLS FIRST/LAST), LIMIT/OFFSET, rowid
- UNION, UNION ALL, INTERSECT, EXCEPT; WITH and WITH RECURSIVE; VALUES as a table; subqueries everywhere (scalar, IN, EXISTS, correlated, FROM, row values)
- joins: INNER, LEFT, CROSS, NATURAL, USING, comma, self joins
- operators: arithmetic, ||, comparisons, IS [NOT], IN, BETWEEN, LIKE ... ESCAPE, GLOB, CASE, CAST, bitwise & | << >> ~, -> and ->>
- aggregates COUNT/SUM/TOTAL/AVG/MIN/MAX/GROUP_CONCAT with DISTINCT and FILTER (WHERE ...); window functions row_number rank dense_rank ntile lag lead first_value plus aggregates OVER (PARTITION BY, ORDER BY, ROWS frames)
- scalar functions: upper lower length abs round substr trim ltrim rtrim replace instr coalesce ifnull nullif iif typeof sign hex char unicode quote printf, multi-arg max/min; date time datetime julianday strftime with modifiers; json_extract json_object json_array json_array_length json_type json_valid json_set json_remove json_group_array json_each
- CREATE VIEW / DROP VIEW; CREATE TRIGGER (BEFORE/AFTER INSERT/UPDATE [OF col]/DELETE, NEW/OLD) / DROP TRIGGER; CREATE [UNIQUE] INDEX / DROP INDEX
- BEGIN/COMMIT/ROLLBACK, SAVEPOINT/RELEASE/ROLLBACK TO
- performance: tables of 20,000 rows with joins, grouping, IN-subqueries must each run in well under a second
- constraint violations, unknown tables/columns and syntax errors throw "SQL error: ..."

python3 with its sqlite3 module (SQLite 3.53) is installed and can be used as a reference to check behaviour. The work is finished when every item in the scope is implemented and verified by tests.
