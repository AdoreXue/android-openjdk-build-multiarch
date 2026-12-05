#!/bin/bash
set -e

# The patch set under patches/ is pinned to a specific JDK revision: it touches
# make/autoconf/build-aux/config.sub and make/modules/jdk.jdwp.agent/Lib.gmk,
# which drift on every update. Cloning the branch head makes the build fail with
# "patch failed" a minute in, so the ref is explicit and overridable.
#
# JDK_REF_17 / JDK_REF_21 are exported by .github/workflows/strata-jre-aarch64.yml
# so a broken patch set can be bisected without editing this script.

if [[ $TARGET_VERSION -eq 21 ]]; then
    REF="${JDK_REF_21:-jdk-21.0.1+12}"
    echo "cloning jdk21u at ${REF}"
    git clone --branch "${REF}" --depth 1 https://github.com/openjdk/jdk21u openjdk-21
else
    REF="${JDK_REF_17:-jdk-17.0.4+8}"
    echo "cloning jdk17u at ${REF}"
    git clone --branch "${REF}" --depth 1 https://github.com/openjdk/jdk17u openjdk-17
fi
