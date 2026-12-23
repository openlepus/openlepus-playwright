# Contributing

Record an outcome, acceptance criteria and dependencies in an issue. Use a short branch such as `feat/3-browser` from a fresh `origin/main`. Check the local author identity. Use Conventional Commits for each commit and PR title. Mark breaking changes with `!`. Link the issue and describe evidence in the PR.

Run the checks in [the design guide](docs/design.md). Keep the branch current and wait for Required checks on its latest revision. Resolve review conversations. Squash one coherent change. For independent changes with distinct release notes, rebase and merge after consolidating fixups. Merges only run CI.

Maintainers preview batches with Release on main. Review the version, compatibility, archive and notes before authorizing publication separately. Keep Mooncakes credentials in the protected mooncakes environment. Never move a release tag. After a registry outage retry the failed job on the original workflow run.
