# multiplication_practice

A Flutter app for practicing the multiplication table (0-10). Has two modules:
a **Practice** flow that asks A×B questions, times answers, and scores a
session, and a **Results** view with historical per-pair stats (latest
result, rolling last-10 accuracy/response time), sortable by table order,
failure rate, or response time.

## Architecture

- `lib/data/db` — drift/SQLite schema (`sessions`, `answers`) and DAOs.
- `lib/features/questioning` — question generation, session state machine,
  practice screens.
- `lib/features/analysis` — stats queries, sorting, results table.
- `lib/navigation/home_shell.dart` — bottom nav tying both modules into one
  app.

State management is Riverpod; see `lib/data/db/dao_providers.dart` and each
feature's `domain/` folder for providers.

## Testing

```
flutter test                                            # unit + widget tests
flutter test integration_test/app_test.dart -d linux    # full app-driven test
```

## Building

Run `flutter pub get` once after cloning, before any of the below.

### Linux

```bash
flutter run -d linux            # debug run
flutter build linux             # release bundle -> build/linux/x64/release/bundle/
```

**Toolchain note (this machine only):** `clang++` — which Flutter's Linux
desktop build always uses, regardless of `CC`/`CXX` — resolves to the GCC 12
toolchain directory for its standard library search path, but only
`libstdc++-11-dev` is installed here, not GCC 12's C++ dev headers/libs. This
makes the build fail with `cannot find -lstdc++` or `'type_traits' file not
found`. Workaround (no system changes required) — export these first:

```bash
export LIBRARY_PATH=/usr/lib/gcc/x86_64-linux-gnu/11
export CPLUS_INCLUDE_PATH=/usr/include/c++/11:/usr/include/x86_64-linux-gnu/c++/11
```

The real fix is `sudo apt install libstdc++-12-dev`, which isn't done here
since it's a system-wide package change. A machine with matching GCC/clang
versions installed won't need either the export or the fix.

### Windows

Flutter can't cross-compile a native `.exe` from Linux or macOS — this has to
be built on an actual Windows machine:

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install/windows)
   and Visual Studio 2022 with the **"Desktop development with C++"**
   workload (required for the Windows desktop build tools).
2. Clone this repo and run `flutter pub get`.
3. `flutter run -d windows` (debug) or `flutter build windows` (release,
   output in `build\windows\x64\runner\Release\`).

No code changes are needed for Windows — drift/sqlite3 and path_provider
both support it out of the box — but this hasn't been build-verified there
yet, only on Linux.

### Android

The project's `android/` folder is scaffolded, but on this machine two
things need fixing before a build will succeed (`flutter doctor` flags both):

1. **Unaccepted SDK licenses:**
   ```bash
   flutter doctor --android-licenses
   ```
2. **JDK/Gradle mismatch:** the system Java is 21, but the generated Gradle
   wrapper (8.3) requires Java 17–20. Either point Flutter at a compatible
   JDK:
   ```bash
   flutter config --jdk-dir=<path-to-jdk-17-or-19>
   ```
   or bump the Gradle wrapper to a version that supports Java 21 (8.4–8.7+)
   by editing `android/gradle/wrapper/gradle-wrapper.properties`.

Once both are resolved:

```bash
flutter run -d <android-device-or-emulator-id>   # see `flutter devices`
flutter build apk                                # release APK
```

There's no iOS scaffolding in this project (`flutter create --platforms=ios .`
would add it), and iOS builds require Xcode on macOS regardless.
