#!/usr/bin/env bash
set -euo pipefail
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
version=$(node -p "require('./package.json').version")
npm pack --json --pack-destination "$temp" > "$temp/pack.json"
node - "$temp/pack.json" <<'JS'
const assert = require('node:assert/strict');
const [pack] = require(process.argv[2]);
assert.deepEqual(pack.files.map(f => f.path).sort(), ['README.md', 'cli/dist/bin.js', 'package.json']);
assert.ok(pack.unpackedSize < 500_000, 'unexpected CLI package growth');
JS
cd "$temp"
npm init -y >/dev/null
npm install --omit=dev --no-audit --no-fund ./*.tgz
test "$(node_modules/.bin/agent-memory --version)" = "$version"
node_modules/.bin/agent-memory --help >/dev/null
node --input-type=module -e "import { BackboardClient } from 'backboard-sdk'; if (typeof BackboardClient !== 'function') process.exit(1)"
npm ls --all --json > tree.json
node -e "const assert = require('node:assert/strict'); assert.doesNotMatch(JSON.stringify(require('./tree.json')), /\"(next|react|react-dom)\":/)"
