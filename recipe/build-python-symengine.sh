#!/usr/bin/env bash

set -eux

# CMP0190=NEW lets FindPython query the cross-python interpreter when
# cross-compiling; otherwise ABIFLAGS is unknown and free-threaded (cp314t)
# builds are rejected by the Python_FIND_ABI check set by scikit-build-core.
"${PYTHON}" -m pip install . -vv --no-deps --no-build-isolation --disable-pip-version-check \
    -Ccmake.define.SymEngine_DIR="${PREFIX}" \
    -Ccmake.define.CMAKE_POLICY_DEFAULT_CMP0190=NEW
