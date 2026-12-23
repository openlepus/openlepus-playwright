# Black-box test

After the [quick start](../getting_started/README.md), run `moon test examples/testing --target js` at the repository root. Both [examples](reader_test.mbt) register `defer session.close()` immediately after launch. The second example arms a console event before clicking so the message cannot arrive too early.
