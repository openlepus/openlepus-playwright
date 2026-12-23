# Design and development

## Scope

The JS package delegates actions and protocol handling to the installed Playwright runtime. The SDK owns the MoonBit representation, cancellation boundaries and resource lifetime. See the generated inventory in `docs/api.md`, generated public interface in `pkg.generated.mbti` and [compatibility notes](compatibility.md).

## Generation

1. [Source acquisition](../tools/upstream.mbtx) extracts the public documentation and three parser files from a pinned upstream archive after SHA-256 verification. The source stays in the ignored build area.
2. The [generator](../tools/generate.mbtx) uses the official parser for the core, mobile and Electron documentation, filters for JavaScript and expands inherited members. Only its input adapter reads Playwright internals and TypeScript ASTs. The generator sees member names, argument and option types, async flags, literal unions, versions and matching declaration signatures.
3. Lower every member into a recursive model. Generate handles, record constructors and getters, union variants, options, event subscriptions, single-event waits and Promise wrappers. The generated file `api.generated.mbt` preserves JS receivers and omitted argument positions. Unknown types or missing declarations fail generation. The adapter name table reserves shorthand names while still emitting the generated variants.
4. Resolve inherited declarations, exports and Playwright Test matchers. Supplement the three name-only Android types using official type aliases. Record the declarations in `tools/signatures.txt` for review. Check names, kinds, core async flags and positional arity. Fold the waitForEvent predicate into its second argument and follow declared $eval arity. Inspect detailed argument and result types during upgrades.
5. The [audit](../tools/audit.mbtx) checks the pinned inventory size and every emitted name against the compiler interface. Update the baseline only after reviewing upstream changes. The [runtime bridge](../wire.mbt) handles native payloads and event cleanup. Optional Android, Electron and assertion loaders share generated handles.

## Lifetime

Use [Session](../session.mbt) for sequential tests. Launch acquires a browser, a context and a page in order. A cancellation checkpoint follows each acquisition so a cancelled caller cannot leak a handle while waiting on an uninterruptible Promise. Deferred cleanup releases partial acquisitions in reverse order. A successful launch transfers ownership to the session. Its non-cancellable close serializes callers and attempts browser shutdown even if context cleanup fails.

Browser contexts isolate storage. Close them and their parent browsers in protected deferred cleanup. For methods declaring a signal, waiting on a JS promise installs an AbortController and propagates task cancellation. For other operations the underlying promise may run until completion or Playwright timeout. Prefer bounded timeouts. A listener token unregisters its own function. Disposing a route stops future matches. A callback already running can continue until it returns. Collect errors explicitly in asynchronous handlers.

## Local checks

Run the [bootstrap script](../tools/bootstrap.mbtx) after installing the locked Node dependencies. Every CI and release checkout generates the binding, interfaces, inventory and declaration snapshot locally. Keep these outputs out of Git. Mooncakes source archives include the generated SDK, so consumers need no generation step. For upgrades, review the new declaration snapshot against a previous local build before updating `tools/signatures.sha256`.

Use stable MoonBit and Node 26 on Linux. Install the OS dependencies for your browser through Playwright on a disposable runner. From the repository root run the following checks.

```sh
npm ci --ignore-scripts
node node_modules/playwright-core/cli.js install chromium firefox webkit
moon run --deny-warn tools/bootstrap.mbtx
moon fmt
moon fmt tools/*.mbtx .github/scripts/*.mbtx
git diff --exit-code
moon check --target js --deny-warn
PW_ENGINE=chromium moon test --target js --deny-warn -p openlepus/playwright
PW_ENGINE=firefox moon test --target js --deny-warn -p openlepus/playwright
PW_ENGINE=webkit moon test --target js --deny-warn -p openlepus/playwright
moon coverage clean
moon test --target js --release --deny-warn --enable-coverage
moon coverage report -f summary
moon run --deny-warn .github/scripts/package.mbtx
moon run --deny-warn tools/consumer.mbtx
```

The consumer check uses a fresh workspace with the extracted SDK and a separate module. It expects one source ZIP in the publish directory and uses the root npm runtime. The [examples](../examples/getting_started/README.md) exercise the same public interface. CI limits browser concurrency in the test fixture. The coverage summary counts instrumented MoonBit lines. The API inventory counts upstream members and cannot establish runtime coverage.

## Release

The [manual workflow](../.github/workflows/release.yml) verifies the selected main revision, then runs semantic-release. The locked [initial version patch](../.github/release/first-release.patch) starts the first batch at 0.1.0. Later batches follow Conventional Commits with breaking changes treated as minor during 0.x. The version in the working tree is a placeholder. Review the patch and release policy before upgrading semantic-release or moving to 1.x.

Dry runs skip tags and publication. A real run prepares a versioned source archive, creates the GitHub release and publishes that revision to Mooncakes only after checking the tag and account. Keep the registry credential confined to the mooncakes environment. A private GitHub repository does not make a published source package private. Decide disclosure and verify environment access before approving a release.
