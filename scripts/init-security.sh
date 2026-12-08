#!/bin/bash
set -euo pipefail

WRT_IP="${WRT_IP:-192.168.10.1}"
CFG_FILE="./package/base-files/files/bin/config_generate"

# 1. 修改默认 LAN 管理 IP
if [ -f "$CFG_FILE" ]; then
  sed -i "s/192\.168\.1\.1/$WRT_IP/g" "$CFG_FILE"
  echo "[init-security] Default LAN IP set to $WRT_IP"
fi

# 2. 写入首次开机安全初始化脚本
mkdir -p ./files/etc/uci-defaults
cat > ./files/etc/uci-defaults/99-security-init <<'EOF'
#!/bin/sh

# 设置北京时间
uci set system.@system[0].zonename='Asia/Shanghai'
uci set system.@system[0].timezone='CST-8'
uci commit system

# SSH (Dropbear) 仅监听 LAN 口，禁止从 WAN 访问
uci set dropbear.@dropbear[0].Interface='lan'
uci commit dropbear

# 保持首次开机无线默认关闭，待设置强 root 密码后再手动开启并设置强 WPA2/WPA3 密码
for idx in 0 1 2; do
  if uci -q get wireless.radio${idx} >/dev/null; then
    uci set wireless.radio${idx}.disabled='1'
  fi
done
uci commit wireless

exit 0
EOF

chmod +x ./files/etc/uci-defaults/99-security-init
echo "[init-security] Security uci-defaults written."
