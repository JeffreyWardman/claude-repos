---
description: Manage database schema and migrations with Drizzle Kit. Use when the user modifies schema.ts, asks to run migrations, generate migration files, or inspect the database.
---

Manage the database schema and migrations with Drizzle.

Generate a migration after changing `src/db/schema.ts`:
```
bun drizzle-kit generate
```

Apply pending migrations:
```
bun drizzle-kit migrate
```

Open Drizzle Studio (local DB browser):
```
bun drizzle-kit studio
```

Push schema directly to DB without a migration file (dev only):
```
bun drizzle-kit push
```

Always generate a migration for changes that will go to production — never use `push` in prod.
