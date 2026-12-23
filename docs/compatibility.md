# Compatibility

The reference pair is Playwright **1.66.0** and Node **26.13.1**, using the browsers installed by that CLI on Linux. Use the package's matching browsers. The consumer installs playwright-core separately. JS is the only SDK target. The generator and TypeScript are development dependencies.

## OpenLepus migration audit

The following groups come from the browser-facing calls under `tests/e2e` on [OpenLepus a1a6946](https://github.com/openlepus/openlepus/tree/a1a6946/tests/e2e). They guide compatibility testing. See the [inventory](api.md) for each upstream member and the [public interface](../pkg.generated.mbti) for actual arguments.

| Workflow | Available now | Remaining differences |
| --- | --- | --- |
| Forms and locators | Label, role, text, CSS, fill, select, check, click, wait and frame operations | Use locator wait_for in place of waitForSelector when only visibility matters. RegExp overloads and arbitrary filters are outside this subset. |
| Browser state | Viewport, locale, touch, color scheme, screenshot, init script, JSON evaluation and wait_for_function | Evaluation accepts trusted expression text. Handle-valued results, exposed bindings and custom function arguments need separate adapters. |
| HTTP and events | Request and response listeners, glob and predicate interception, one-shot routes, response waits, fulfill and abort | Use disposal for off and unroute. Header rewriting, generic EventEmitter calls, WebSockets and page.request are not covered. |
| Timing | Install, pause, resume, fast forward, run for, fixed and system time | Time uses integer milliseconds. Clock.install uses the default start time. |
| Files | Single path upload, download, trace and PNG bytes | Multi-file payloads, PDF, video and remote browser connections are outside the tested scope. |

The [known limitations](known-issues.md) apply to all three engines. OpenLepus migration is tracked separately from SDK development.

## Updating the baseline

Change the exact npm version and lock, find its corresponding upstream commit and independently verify the archive digest. Update the pin and checksum, then use a fresh source cache. Run the [local checks](design.md#local-checks). Compare the declaration snapshot, binding inventory, generated interface and manual adapters. Investigate additions, removals, overload changes and newly required parameters before changing the supported version. Test neighboring runtimes separately before widening this compatibility statement.
