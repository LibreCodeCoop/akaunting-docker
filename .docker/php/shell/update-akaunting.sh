#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=.docker/php/shell/lib/akaunting.sh
source "${AKAUNTING_LIB:-/usr/local/lib/akaunting.sh}"

: "${AKAUNTING_VERSION:?AKAUNTING_VERSION is not set}"

# An existing OIDC path package depends on the application Composer
# manifests. The generic upstream reset would remove that registration.
if [[ -e "${APP_ROOT}/modules/Oidc" || -L "${APP_ROOT}/modules/Oidc" ||
      -e "${APP_ROOT}/vendor/librecodecoop/akaunting-oidc" || -L "${APP_ROOT}/vendor/librecodecoop/akaunting-oidc" ]]; then
    echo "OIDC module detected; use a reviewed module-aware upgrade (see README)." >&2
    exit 1
fi

echo "Updating Akaunting to ${AKAUNTING_VERSION}..."

akaunting_update_checkout
akaunting_apply_patches
akaunting_refresh_dependencies
akaunting_run_upgrade
akaunting_fix_ownership

echo "Akaunting ${AKAUNTING_VERSION} update completed."
