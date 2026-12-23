# Working on OpenLepus Playwright

Read CONTRIBUTING.md and docs/design.md. Track outcomes and acceptance in GitHub Issues and the private Roadmap. Fetch origin/main before branching. Preserve unrelated changes. Use Conventional Commits and PRs against main. Never push to main.

Use stable MoonBit on Linux, the JS backend, MoonBit Async and Node. Automate with .mbtx. Keep the root package usable without the generator. Run tools/bootstrap.mbtx before checking a fresh checkout. Never commit generated bindings, interfaces, inventory or declaration snapshots. Inspect pkg.generated.mbti. Use isolated browsers, disposable files and loopback fixtures. Test every supported engine. Keep bilingual guides, English API docs, examples and the support report current.

Only run the manual release workflow when requested. Preview by default. Publishing, changing visibility and tags require explicit authorization.
