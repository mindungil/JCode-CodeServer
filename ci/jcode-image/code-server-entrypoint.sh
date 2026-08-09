#!/bin/sh
set -eu

exec node /usr/lib/code-server/out/node/entry.js "$@"
