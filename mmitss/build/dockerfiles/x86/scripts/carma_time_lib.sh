#!/bin/bash
set -ex

if [ ! -s /etc/ssl/certs/ca-certificates.crt ] || ! command -v curl >/dev/null 2>&1; then
    apt-get update
    apt-get install -y ca-certificates curl
fi
# Download the STOL APT public key from the shared actions repository.
curl -fsSL https://raw.githubusercontent.com/usdot-fhwa-stol/actions/main/add-stol-apt-repository/stol-apt-repository.gpg \
    -o /usr/share/keyrings/stol-apt-repository.gpg
chmod a+r /usr/share/keyrings/stol-apt-repository.gpg

echo "deb [signed-by=/usr/share/keyrings/stol-apt-repository.gpg] https://s3.amazonaws.com/stol-apt-repository develop focal" > /etc/apt/sources.list.d/stol-apt-repository.list
apt update --fix-missing
apt-get install -y \
    curl \
    lsb-release \
    cmake \
    git \
    python3-dev \
    build-essential \
    carma-clock-1 \
    udp-socket-1  \
    udp-time-sync-1 


echo " ------> Install rapidjson..."
cd /tmp
git clone https://github.com/Tencent/rapidjson
cd rapidjson/
git checkout a95e013b97ca6523f32da23f5095fcc9dd6067e5
cmake -Bbuild -DCMAKE_POSITION_INDEPENDENT_CODE=ON -DRAPIDJSON_BUILD_DOC=OFF -DRAPIDJSON_BUILD_EXAMPLES=OFF -DRAPIDJSON_BUILD_TESTS=OFF
cmake --build build
cmake --install build
cd .. 
rm -r rapidjson



