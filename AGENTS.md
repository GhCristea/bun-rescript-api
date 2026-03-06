# AGENTS.md

## Cursor Cloud specific instructions

### Project overview

ReScript + Bun JSON REST API server (`my-api`). Single service, no external dependencies (no database, no Docker).

### Key commands

All commands are defined in `package.json`:

- **Install deps:** `bun install`
- **Build:** `bun run build` (compiles `.res` → `.mjs` via `rescript`)
- **Dev (watch):** `bun run dev` (runs `rescript watch` — recompiles on file changes)
- **Start server:** `bun run start` (runs `bun ./src/Server.mjs` on port 3000, or `$PORT`)
- **Clean:** `bun run clean`

### Lint / type-checking

There is no separate linter or TypeScript config. The ReScript compiler (`bun run build`) performs type-checking and emits warnings/errors. A successful build with zero warnings is the equivalent of passing lint.

### Tests

No test framework is currently configured. Endpoints can be verified manually:

```sh
curl http://localhost:3000/
curl http://localhost:3000/health
curl -X POST -H "Content-Type: application/json" -d '{"key":"value"}' http://localhost:3000/echo
```

### Gotchas

- Bun must be installed globally (`npm install -g bun`) since it is both the runtime and HTTP server.
- ReScript sources must be compiled (`bun run build`) before the server can start; the server runs the compiled `.mjs` files, not `.res` directly.
- The `rescript watch` command (`bun run dev`) only recompiles ReScript — it does **not** restart the Bun server. To test changes, rebuild and restart the server manually, or run `bun run dev` and `bun run start` in separate terminals.
