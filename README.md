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

## Running

```
flutter run -d linux    # or -d windows, once built on Windows
flutter test             # unit + widget tests
flutter test integration_test/app_test.dart -d linux   # full app-driven test
```

### Linux build note

On this machine, `clang++` (which Flutter's Linux desktop build always uses,
regardless of `CC`/`CXX`) resolves to the GCC 12 toolchain directory for its
standard library search path, but only `libstdc++-11-dev` is installed —
GCC 12's C++ dev headers/libs aren't present. This makes any Linux desktop
build fail with `cannot find -lstdc++` or `'type_traits' file not found`.

Workaround (no system changes required) — export these before `flutter run`
or `flutter test -d linux`:

```
export LIBRARY_PATH=/usr/lib/gcc/x86_64-linux-gnu/11
export CPLUS_INCLUDE_PATH=/usr/include/c++/11:/usr/include/x86_64-linux-gnu/c++/11
```

The real fix is installing `libstdc++-12-dev` (`sudo apt install
libstdc++-12-dev`), which isn't done here since it's a system-wide package
change.
