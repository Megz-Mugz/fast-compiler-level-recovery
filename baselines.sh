#!/usr/bin/env bash
set -eu

exec bash "$(dirname -- "${BASH_SOURCE[0]}")/build_all_benchmarks.sh" --baseline-only
