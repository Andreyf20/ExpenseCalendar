# Expense Calendar

Calendar for tracking expenses during the month.

# Tech Stack

This project is currently using this main tech stack:

- mise version manager for the package managers
- bun/cargo for the package managers
- Vue/Typescript for the frontend
- Tauri/Rust for the backend
- Supabase for the database

# Running setup

## Before you start

Before even trying to run the project you need to install the dependencies:

- mise: version control for tools
- bun: typescript environment
- rustup: rust environment
- supabase cli: if db modifications are needed

## After installing dependencies

```
$ mise trust
$ mise install
$ bun install/bun ci
$ bun run tauri dev
```

# Sync to db schema

The source of truth for the database is `supabase/schemas/`. Edit those files, never
the dashboard. Changes made in the web UI are invisible to the diff and get dropped
on the next sync.

## After editing a file in `supabase/schemas/`

1. Generate the migration. Needs a Docker-compatible endpoint (Docker, or the
   podman socket) because pg-delta builds two throwaway shadow databases:

   ```
   $ supabase db schema declarative sync -f <migration_name> --no-apply
   ```

   Without Docker, write the SQL by hand into
   `supabase/migrations/<timestamp>_<name>.sql`. Hand-written migrations are fine
   and later syncs diff against them normally.

2. Read the generated SQL before applying it. Check the table name and case, the
   column types, `GENERATED ALWAYS AS IDENTITY`, `ENABLE ROW LEVEL SECURITY`, the
   policies and the grants. Destructive statements are flagged by the CLI.

3. Apply to the linked project. `db push` targets the local database by default, so
   `--remote` is required:

   ```
   $ supabase db push --remote=<branch_name> --dry-run
   $ supabase db push --remote=<branch_name>
   ```

### Verify Row Level Security is actually on:

   ```sql
   select relname, relrowsecurity from pg_class where relname = 'Expenses';
   select policyname, cmd from pg_policies where tablename = 'Expenses';
   ```

   Expect `relrowsecurity = true` and one policy per allowed operation. There is no
   DELETE policy on purpose: rows are soft-deleted through the `deleted` flag.

