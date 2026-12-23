# Quick start

From the repository root, use stable MoonBit and Node 26 on Linux.

```sh
npm ci --ignore-scripts
moon run --deny-warn tools/bootstrap.mbtx
node node_modules/playwright-core/cli.js install chromium
moon run examples/getting_started --target js
```

The example opens an isolated page, clicks Save and prints Ready. It uses no external site.
