# Agent Memory

**Remember things for your AI assistant** — save notes, search them later, and keep context across sessions. Works from the terminal or in your browser, backed by [Backboard](https://backboard.io).

```bash
npm install -g @melbourneandrew/agent-memory-cli
```

[![npm](https://img.shields.io/npm/v/@melbourneandrew%2Fagent-memory-cli?style=flat-square&logo=npm)](https://www.npmjs.com/package/@melbourneandrew/agent-memory-cli)
[![License](https://img.shields.io/badge/license-MIT-555?style=flat-square)](https://opensource.org/licenses/MIT)
[![Node](https://img.shields.io/node/v/@melbourneandrew%2Fagent-memory-cli?style=flat-square&logo=nodedotjs&label=Node)](https://nodejs.org/)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-222?style=flat-square&logo=github)](https://melbourneandrew.github.io/agent-memory/)
[![CI](https://img.shields.io/github/actions/workflow/status/Melbourneandrew/agent-memory/pr-validation.yml?branch=main&style=flat-square&logo=github&label=CI)](https://github.com/Melbourneandrew/agent-memory/actions)

---

### A few things you can do

After you [install the CLI](https://melbourneandrew.github.io/agent-memory/installation/) and connect your account:

```bash
agent-memory add "User likes bullet lists and morning standups."
agent-memory search "standups"
agent-memory list
```

To use the optional [browser UI](https://melbourneandrew.github.io/agent-memory/web-ui/), run these commands from a source checkout:

```bash
npm ci
npm run build
agent-memory web
```

### Learn more

- [**Documentation**](https://melbourneandrew.github.io/agent-memory/) — install, configure, and command reference
- [**Contributing**](CONTRIBUTING.md) — run the project locally and submit changes

MIT License · Questions welcome in [GitHub issues](https://github.com/Melbourneandrew/agent-memory/issues).
