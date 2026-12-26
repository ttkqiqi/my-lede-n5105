#!/bin/bash
set -e

# Default LAN IP (192.168.1.1) and hostname (TSJY-Router)
sed -i 's/192\.168\.1\.1/192.168.1.1/g' package/base-files/files/bin/config_generate
sed -i "s/hostname='.*'/hostname='TSJY-Router'/g" package/base-files/files/bin/config_generate

# Keep timezone Asia/Shanghai
sed -i "s/timezone='.*'/timezone='CST-8'/g" package/base-files/files/bin/config_generate
sed -i "s/zonename='.*'/zonename='Asia\/Shanghai'/g" package/base-files/files/bin/config_generate
