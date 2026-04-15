#!/bin/sh
set -eu

if [ "${NODE_RED_ENABLE_ADMIN_AUTH:-true}" = "true" ]; then
  : "${NODE_RED_USERNAME:=admin}"
  : "${NODE_RED_PASSWORD:=changeme123}"
  export NODE_RED_USERNAME

  if [ -z "${NODE_RED_PASSWORD_HASH:-}" ]; then
    NODE_RED_PASSWORD_HASH="$(
      node -e "const bcrypt = require('bcryptjs'); console.log(bcrypt.hashSync(process.argv[1], 8));" \
      "$NODE_RED_PASSWORD"
    )"
    export NODE_RED_PASSWORD_HASH
  fi
fi

exec npm start -- --userDir /data
