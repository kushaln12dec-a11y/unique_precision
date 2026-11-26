/// <reference types="node" />
import { defineConfig } from "prisma/config";
import { loadEnv } from "./server/src/config/env";

loadEnv();

const datasourceUrl =
  process.env.DIRECT_URL ||
  process.env.DATABASE_URL ||
  // Provide a placeholder so defineConfig doesn't throw when env vars haven't
  // loaded yet (e.g. during `prisma db push` on a cold Render deploy before
  // the platform injects env vars). The start script uses `|| true` so a
  // failed push never blocks `node dist/index.js`.
  "postgresql://placeholder:placeholder@localhost:5432/placeholder";

export default defineConfig({
  schema: "prisma/schema.prisma",
  datasource: {
    url: datasourceUrl,
  },
  migrations: {
    seed: "ts-node-dev prisma/seed.ts",
  },
});
