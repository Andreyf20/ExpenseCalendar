-- public.Expenses.

create table "public"."Expenses" (
  "id"         bigint generated always as identity,
  "user_id"    uuid not null default auth.uid(),
  "amount"     numeric(12,2) not null,
  "multiplier" numeric(3,2) not null default 1,
  "spent_on"   date not null default now(),
  "currency"   char(3) not null default 'CRC',
  "created_at" timestamptz not null default now(),
  "updated_at" timestamptz not null default now(),
  "deleted"    boolean not null default false,
  constraint "expenses_pkey" primary key ("id"),
  constraint "expenses_user_id_fkey" foreign key ("user_id")
    references auth.users(id) on delete cascade,
  constraint "expenses_amount_non_negative" check (amount >= 0),
  constraint "expenses_multiplier_positive" check (multiplier > 0)
);

create index "expenses_user_id_idx"
  on "public"."Expenses" ("user_id");

create index "expenses_user_spent_on_idx"
  on "public"."Expenses" ("user_id", "spent_on");

alter table "public"."Expenses" enable row level security;

-- One policy per operation. (select auth.uid()) lets Postgres cache the
-- lookup per statement instead of per row.
create policy "expenses_select_own" on "public"."Expenses"
  for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "expenses_insert_own" on "public"."Expenses"
  for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "expenses_update_own" on "public"."Expenses"
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

-- No DELETE policy on purpose: nobody may hard-delete rows.
-- Soft delete through the `deleted` flag via the update policy.

-- New public tables are not exposed to the Data API by default.
grant select, insert, update on "public"."Expenses" to authenticated;
