#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

# Older installations have GCC 12 but only the GCC 11 development files.
if [[ ! -f /usr/include/c++/12/vector && -f /usr/include/c++/11/vector ]]; then
  export LIBRARY_PATH="/usr/lib/gcc/x86_64-linux-gnu/11${LIBRARY_PATH:+:$LIBRARY_PATH}"
  export CPLUS_INCLUDE_PATH="/usr/include/c++/11:/usr/include/x86_64-linux-gnu/c++/11${CPLUS_INCLUDE_PATH:+:$CPLUS_INCLUDE_PATH}"
fi

# After flutter clean, try the locked packages in the local cache first.
config=.dart_tool/package_config.json
if [[ ! -s "$config" || pubspec.yaml -nt "$config" || pubspec.lock -nt "$config" ]]; then
  flutter pub get --offline --enforce-lockfile || flutter pub get
fi

# Flutter rebuilds missing or stale Linux artifacts before launching.
exec flutter run -d linux --no-pub "$@"
