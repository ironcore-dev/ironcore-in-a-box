#!/bin/bash
# SPDX-FileCopyrightText: Contributors to the IronCore project
# SPDX-License-Identifier: Apache-2.0


set -e

echo "Delete storage disks..."
if losetup /dev/loop0 > /dev/null 2>&1; then
    losetup -d /dev/loop0
fi

if [ -f /var/tmp/osd-disk0 ]; then
    rm /var/tmp/osd-disk0
fi
