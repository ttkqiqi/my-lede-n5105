#!/bin/bash
set -e

# Add PassWall official feeds (packages + luci)
sed -i '/passwall/d' feeds.conf.default
echo 'src-git passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;main' >> feeds.conf.default
echo 'src-git passwall https://github.com/Openwrt-Passwall/openwrt-passwall.git;main' >> feeds.conf.default

# Add real-time per-device bandwidth monitor (luci-app-wrtbwmon)
git clone --depth 1 https://github.com/brvphoenix/wrtbwmon.git package/wrtbwmon || true
git clone --depth 1 https://github.com/brvphoenix/luci-app-wrtbwmon.git package/luci-app-wrtbwmon || true
