#!/bin/bash
set -euo pipefail
: "${JWT_SECRET:?Provide a private JWT_SECRET at runtime}"
if [[ -z "${MONGO_URI:-}" ]]; then
  dbdir=$(mktemp -d)
  export MONGO_URI="mongodb://127.0.0.1:27017/user_auth_demo"
  mongod --bind_ip 127.0.0.1 --port 27017 --nounixsocket --dbpath "$dbdir" \
    --wiredTigerCacheSizeGB 0.25 --setParameter diagnosticDataCollectionEnabled=false \
    --logpath "$dbdir/mongod.log" --quiet --fork || { tail -n 12 "$dbdir/mongod.log"; exit 1; }
fi
exec node server/server.js
