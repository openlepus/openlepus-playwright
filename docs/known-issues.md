# Known limitations

- Only the [selected signatures](../pkg.generated.mbti) are supported. Do not infer support for every option from the presence of a method. String selectors and single values cover a subset of Playwright unions.
- Time values cross JS as numbers. Keep them within JavaScript's exact integer range. Browser-specific protocol features and the Playwright Test runner are outside the SDK.
- JavaScript promise rejections use the MoonBit Async JS error path. Do not depend on exact browser error messages across runtime upgrades.
- Routes accept string bodies. Every handler must settle its request. Keep error observers synchronous and non-throwing. For waits without upstream cancellation support, set a finite timeout.
- Browser tests need writable user and temporary directories and Playwright's native dependencies. Host package installation is outside the binding.
