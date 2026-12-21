#!/bin/sh
# Run a command, retrying up to twice with backoff.
# For CI steps that download from rate-limited registries.

for delay in 30 60; do
    "$@" && exit 0
    echo "retry.sh: '$*' failed, retrying in ${delay}s" >&2
    sleep "$delay"
done

exec "$@"
