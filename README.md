# ax1800pro-libwrt

基于 `LiBwrt/LibWrt` (`25.12-nss`) 的 **京东云无线宝 AX1800 Pro（亚瑟 / `jdcloud_re-ss-01`，512MB RAM / 128GB eMMC）** 自编译固件仓库。

## 特性与安全基线
- **硬件加速**：高通 NSS 12.5 全功能硬件加速 + `sqm-scripts-nss` + `ATH11K_MEM_PROFILE_512M` + `zram-swap` (LZ4)
- **精选插件**：`luci-app-diskman`、`luci-app-passwall`（Xray / SingBox / Hysteria）、`luci-app-zerotier`、`luci-app-upnp`
- **供应链安全**：锁定上游 `LiBwrt` 与 `PassWall` Commit SHA，使用 Ubuntu 24.04 官方 `apt` 依赖
- **出厂安全初始化**：默认 LAN IP `192.168.10.1`，SSH 仅监听 LAN，首次开机默认关闭 WiFi（设置强 `root` 密码后再手动开启）
