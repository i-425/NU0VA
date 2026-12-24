# Copyright (c) 2025 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# Only the below variable(s) need to be changed!
VERSION_MAJOR=1
VERSION_MINOR=0
VERSION_PATCH=0-i425

# The below variables will be generated automatically
#
# Version name
ROM_VERSION="${VERSION_MAJOR}.${VERSION_MINOR}.${VERSION_PATCH}"
# Append "+" to version name if commits have been added since the last tag
# Tag-based "+" suffix disabled for NU0VA v1.0 until first NU0VA tag is created
# Append current commit hash to version name
ROM_VERSION+="-$(git rev-parse --short HEAD 2> /dev/null || echo "null")"
# Append "-dirty" to version name if uncommitted changes are detected
if [ "$(git --no-optional-locks status -uno --porcelain 2> /dev/null)" ]; then
    ROM_VERSION+="-dirty"
fi
