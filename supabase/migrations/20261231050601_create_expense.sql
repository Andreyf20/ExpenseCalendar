CREATE TABLE "public"."Expenses" (
  "id"         bigint                   GENERATED ALWAYS AS IDENTITY NOT NULL,
  "amount"     numeric(12,2)            NOT NULL,
  "multiplier" numeric(3,2)             NOT NULL DEFAULT 1,
  "spent_on"   date                     NOT NULL DEFAULT now(),
  "currency"   character(3)             NOT NULL DEFAULT 'CRC'::bpchar,
  "created_at" timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at" timestamp with time zone NOT NULL DEFAULT now(),
  "deleted"    boolean                  NOT NULL DEFAULT false,
  CONSTRAINT "expenses_amount_non_negative" CHECK ((amount >= (0)::numeric)),
  CONSTRAINT "expenses_multiplier_positive" CHECK ((multiplier > (0)::numeric)),
  CONSTRAINT "expenses_pkey" PRIMARY KEY (id),
  "user_id"    uuid                     NOT NULL DEFAULT auth.uid()
);

ALTER TABLE "public"."Expenses"
  ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON SEQUENCE "public"."Expenses_id_seq" FROM "anon";

GRANT UPDATE ON SEQUENCE "public"."Expenses_id_seq" TO "anon";

REVOKE ALL ON SEQUENCE "public"."Expenses_id_seq" FROM "authenticated";

GRANT UPDATE ON SEQUENCE "public"."Expenses_id_seq" TO "authenticated";

REVOKE ALL ON SEQUENCE "public"."Expenses_id_seq" FROM "postgres";

GRANT SELECT, UPDATE, USAGE ON SEQUENCE "public"."Expenses_id_seq" TO "postgres";

REVOKE ALL ON SEQUENCE "public"."Expenses_id_seq" FROM "service_role";

GRANT UPDATE ON SEQUENCE "public"."Expenses_id_seq" TO "service_role";

REVOKE ALL ON TABLE "public"."Expenses" FROM "anon";

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON TABLE "public"."Expenses" TO "anon";

REVOKE ALL ON TABLE "public"."Expenses" FROM "authenticated";

GRANT INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."Expenses" TO "authenticated";

REVOKE ALL ON TABLE "public"."Expenses" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."Expenses" TO "postgres";

REVOKE ALL ON TABLE "public"."Expenses" FROM "service_role";

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON TABLE "public"."Expenses" TO "service_role";

ALTER TABLE "public"."Expenses"
  ADD CONSTRAINT "expenses_user_id_fkey" FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;

CREATE INDEX expenses_user_id_idx ON public."Expenses" USING btree (user_id);

CREATE INDEX expenses_user_spent_on_idx ON public."Expenses" USING btree (user_id, spent_on);

CREATE POLICY "expenses_insert_own" ON "public"."Expenses"
  FOR INSERT
  TO "authenticated"
  WITH CHECK ((( SELECT auth.uid() AS uid) = user_id));

CREATE POLICY "expenses_select_own" ON "public"."Expenses"
  FOR SELECT
  TO "authenticated"
  USING ((( SELECT auth.uid() AS uid) = user_id));

CREATE POLICY "expenses_update_own" ON "public"."Expenses"
  FOR UPDATE
  TO "authenticated"
  USING ((( SELECT auth.uid() AS uid) = user_id))
  WITH CHECK ((( SELECT auth.uid() AS uid) = user_id));
