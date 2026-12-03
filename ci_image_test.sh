#!/usr/bin/env bash

set -euo pipefail

fail() {
  printf 'image test failed: %s\n' "$1" >&2
  exit 1
}

# Expected versions come from buildah.sh, so a version bump there is tested as built.
expected_version() {
  local name="$1" line pattern
  pattern="^${name}=\"([^\"]+)\"$"
  while IFS= read -r line; do
    if [[ "${line}" =~ ${pattern} ]]; then
      printf '%s' "${BASH_REMATCH[1]}"
      return 0
    fi
  done <buildah.sh
  fail "${name} is not set in buildah.sh"
}

[[ "$(id -u)" == "10001" ]] || fail "expected UID 10001, got $(id -u)"
[[ "$(id -g)" == "10001" ]] || fail "expected GID 10001, got $(id -g)"
[[ "${JAVA_HOME}" == "/usr/local/java/current" ]] || fail "unexpected JAVA_HOME"
test -x "${JAVA_HOME}/bin/java" || fail "Java binary is missing"
java_version="$(expected_version JAVA_VERSION)"
java --version 2>&1 | grep -qF "${java_version}" || fail "unexpected Java version, want ${java_version}"
keytool -help >/dev/null 2>&1 || fail "keytool is unavailable"
test -e /usr/lib64/libstdc++.so.6 || fail "libstdc++.so.6 is missing"
java -XshowSettings:properties -version 2>&1 | grep -q 'java.home = /usr/local/java/current' || fail "unexpected java.home"
