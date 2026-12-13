#!/bin/bash

set -e
scp -r packages/com.82flex.trollvnc_3.2-272_iphoneos-arm64e.deb mobile@192.168.50.102:/tmp
ssh root@192.168.50.102 "dpkg -i /tmp/com.82flex.trollvnc_3.2-272_iphoneos-arm64e.deb"
echo "dpkg install ok"


if [ -z "$THEBOOTSTRAP" ]; then
    exit 0
fi

cd "$(dirname "$0")"/.. || exit 1

cd "$THEOS_STAGING_DIR"

mv Applications Payload
zip -yqr TrollVNC.tipa Payload
mv Payload Applications

cd -
mv "$THEOS_STAGING_DIR"/TrollVNC.tipa packages/TrollVNC_"$PACKAGE_VERSION".tipa
