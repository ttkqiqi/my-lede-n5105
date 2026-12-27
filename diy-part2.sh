#!/bin/bash
set -e

# Default LAN IP (192.168.1.1) and hostname (TSJY-Router)
sed -i 's/192\.168\.1\.1/192.168.1.1/g' package/base-files/files/bin/config_generate
sed -i "s/hostname='.*'/hostname='TSJY-Router'/g" package/base-files/files/bin/config_generate

# Keep timezone Asia/Shanghai
sed -i "s/timezone='.*'/timezone='CST-8'/g" package/base-files/files/bin/config_generate
sed -i "s/zonename='.*'/zonename='Asia\/Shanghai'/g" package/base-files/files/bin/config_generate

# Fix open-app-filter build on Linux kernel 6.15+/6.16+/6.18+ timer API renames
OAF_MK="feeds/packages/net/open-app-filter/Makefile"
if [ -f "$OAF_MK" ]; then
  sed -i '/^define Build\/Compile$/a \\tsed -i -e '\''s/\\bdel_timer_sync\\b/timer_delete_sync/g'\'' -e '\''s/\\bdel_timer\\b/timer_delete/g'\'' -e '\''s/\\bfrom_timer\\b/timer_container_of/g'\'' "$(PKG_BUILD_DIR)/oaf/src/"*.c 2>/dev/null || true' "$OAF_MK"
  echo "=== Patched $OAF_MK ==="
  grep -A 3 '^define Build/Compile$' "$OAF_MK"
fi
