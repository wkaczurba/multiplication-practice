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

## Cleaning up build files

From the project root, run the following command to remove generated files
in `build/` and `.dart_tool/`. Copy any release bundles you want to keep
out of `build/` first.

```bash
flutter clean
```

On Linux, `./clean.sh` runs the same cleanup. Use `./run_linux.sh` to
restore dependencies, rebuild and launch the app. The first build after
cleanup may need internet access to download SQLite sources. Practice
history lives outside the project and survives cleanup.

## Building

### Linux

```bash
./run_linux.sh             # Restore as needed and launch in debug mode
flutter build linux        # Release bundle in build/linux/x64/release/bundle/
```

The launcher also works from outside the project directory. It uses the
GCC 11 headers when the GCC 12 headers are missing on this machine.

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
