# Expense Calendar

Calendar for tracking expenses during the month.

# Tech Stack

This project is currently using this main tech stack:

- mise version manager for the package managers, rust compiler, etc.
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

## .env

```env
VITE_SUPABASE_URL=<url_here>
VITE_SUPABASE_PUBLISHABLE_KEY=<key_here>
```

## Setup PC

```
$ mise trust
$ mise install
$ bun install/bun ci
$ bun run tauri dev
```

## Setup Android

1. Download java, ex `sudo pacman -S jdk17-openjdk`.
1. Download the latest version of the [command line tools](https://developer.android.com/studio#command-tools)
1. Unzip it and put it somewhere that makes sense, ex: `~/Android/Sdk/cmdline-tools/latest`
1. Export env var ANDROID_HOME=$HOME/Android/Sdk
1. Export env var NDK_HOME=$ANDROID_HOME/ndk/27.3.13750724
1. Run `$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager --sdk_root="$ANDROID_HOME" --licenses`
1. Run `$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager --sdk_root="$ANDROID_HOME" "platform-tools" "platforms;android-34" "build-tools;34.0.0" "ndk;27.3.13750724"`
1. Run `rustup target add aarch64-linux-android armv7-linux-androideabi i686-linux-android x86_64-linux-android`
1. Run `bun run tauri android build --debug --apk` to create the apk for testing

## Setup IOS

TODO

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

# Goals (kinda ordered)

1. Add shadcn so i can build reusable components
1. Move login/signup to its own form component, right now it's all in the App.vue
1. Save user tokens after successful logins
1. Finalize the dabatase setup, need to add selects, udpates and inserts to tables.
1. Make a list view for the expenses, simple initial view to see data.
1. Create an "add expense workflow", need to evaluate how this is going to work in the frontend, how it should look.
1. Create a "delete expense workflow", probably way easier than add expense but need to think about where this should go in the list and calendar view.
1. Create a calendar view for expenses
1. Filtering expense type -work, etc
1. Add options menu
1. Add a way to toggle light theme and dark theme option
1. Make sure it works on Android

