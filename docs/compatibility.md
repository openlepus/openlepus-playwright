# Compatibility

The reference pair is Playwright **1.66.0** and Node **26.13.1** on Linux. Install matching browsers and `playwright-core` in the consuming project. JS is the only target. The optional [assertion loader](../assertions/load.mbt) uses `@playwright/test` at the same version.

## Reading the inventory

The generated inventory in `docs/api.md` maps 656 methods, 31 properties and 58 events to the public interface in `pkg.generated.mbti`. Upstream rows include inherited members and documented overloads. The 938 public symbols include convenience signatures, additional union variants and two operations per event. The TS column counts candidate declarations by name and kind. A row does not guarantee every TypeScript overload, default, option or runtime environment has been tested.

## OpenLepus migration audit

The browser calls under [OpenLepus a1a6946](https://github.com/openlepus/openlepus/tree/a1a6946/tests/e2e) guide compatibility testing. Migration remains a separate task.

| Workflow | Available bindings | Review before migration |
|---|---|---|
| Forms and locators | Labels, roles, CSS, RegExp, frames, multi-value selection and actionability | Use the union variant for RegExp and arrays. Check the generated type for each overload. |
| Browser state | Viewport, locale, storage, cookies, screenshots, handles and page evaluation | Distinguish omitted options from explicit Null. Dispose handles. Use trusted page code. |
| HTTP and events | Request contexts, interception, WebSockets, persistent subscriptions and single-event waits | Register before the action. Settle every intercepted request. Use the error-reporting route adapter for fallible handlers. |
| Time | Clock installation and control, timeouts, fixed time | Use integer milliseconds for short Clock signatures. |
| Files | File paths, arrays, payloads, downloads and traces | Keep artifacts isolated. Browser-specific APIs require separate verification. |
| Assertions | Page, locator, response and generic matchers | Load the optional package. Snapshot comparisons require runner state. |

See [known limitations](known-issues.md) and the [browser test cases](../generated_test.mbt).

## Updating the baseline

Update exact npm versions and the lockfile together. Verify the upstream revision and archive digest independently. Refresh the source cache and run the [local checks](design.md#local-checks). Review declaration, binding and compiler interface changes. Investigate additions, removals and overload changes before updating the audit count. Test neighboring runtimes separately before widening this compatibility statement.
