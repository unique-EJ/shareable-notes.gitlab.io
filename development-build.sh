#!/bin/env bash
# 
# development-build.sh
# ====================
# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.
# 
# This Source Code Form is "Incompatible With Secondary Licenses", as
# defined by the Mozilla Public License, v. 2.0.
# (this MPL-2.0 licensed script in the Source Code Form can NOT be
# distributed under the terms of licenses of a Larger Work)
# ====================
# From E. D. Jones.

if test \! \( "$(var=$(builtin type npm); var=${var/\/npm/\\a}; printf '%b' "$var" | tr -C -d "\\a " | tr -s "\\a ")" == $' \a' \); then
    printf %s "\
You should install Node.js® if you want to use this.
Check https://nodejs.org/en/download to know how to do that.
";
    return 1; exit 1;
fi

export NITRO_PRESET='nitro-dev';

npm install;
npm install http-server;
NUXT_APP_BASE_URL=/ npm exec -- nuxt build --prerender;
npm exec -- http-server .output/public -a localhost;