# Web UI

Agent Memory includes a local browser interface powered by Next.js.

## Launch

Install the CLI, then build the optional UI in a separate checkout. Run these commands once before launching it.

```bash
git clone https://github.com/Melbourneandrew/agent-memory.git
cd agent-memory
npm ci
npm run build
```

From that checkout, start the UI.

```bash
agent-memory web
```

`agent-memory web` requires an API key to be configured before launch.

Default URL:

```text
http://localhost:8090
```

Custom port:

```bash
agent-memory web --port 3000
```

## Configuration Behavior

The Web UI uses the same configuration sources as the CLI to talk to [Backboard](https://backboard.io):

- API key
- assistant ID (memory bank ID)

Any configuration changes in the Web UI are immediately available to CLI commands.

The command itself only requires the API key. The UI can create an assistant ID automatically the first time you add a memory, but search, list, detail, update, delete, and stats views need an assistant ID to already exist.

## Features

- memory list and detail views
- create, update, delete, and search operations
- configuration management (set and clear local config)
- memory usage stats displayed on the main memory list view

## Notes

- The server runs locally and remains active until you terminate it (for example, `Ctrl+C`).
- If automatic browser opening fails, use the printed localhost URL manually.
- `agent-memory web` always runs **`next start`** against a **production** build (`webui/.next/BUILD_ID`). The npm package omits the UI build and its dependencies. From a source checkout, run `npm run build` (or at least `npm run build --workspace @agent-memory/webui`) before `agent-memory web`. For day-to-day UI work, use `npm run dev --workspace @agent-memory/webui` instead.
