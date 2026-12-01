# Single Instance Example

Demonstrates `Application.instance.requestSingleInstanceLock()`,
`hasSingleInstanceLock()`, `releaseSingleInstanceLock()`, and
`ApplicationSecondInstanceEvent` in a Flutter desktop app.

## Running

```bash
flutter run -d windows   # or macos / linux
```

Click **Spawn second instance** (or launch the built executable a second time
from a terminal with custom arguments) to see the secondary process forward its
arguments and working directory to the primary window and exit cleanly.
