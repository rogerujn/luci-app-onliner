### 通过arp实现的在线人员查看的luci界面，统计误差为arp老化时间 ###
### 通过nlbwmon实现的实时网速查看（现代 JS 视图，默认每两秒刷新，需要 luci-app-nlbwmon） ###

### 自定义主机名（按 MAC 备注） ###

在 LuCI 的「状态 → Online User → Custom Names」（或直接编辑 `/etc/config/onliner`）中，可以为任意 MAC 地址设置显示名称，例如：

```
config alias
	option mac 'aa:bb:cc:dd:ee:ff'
	option name '客厅电视'
```

备注名会覆盖 DHCP 租约中的主机名，对没有 DHCP 租约的静态 IP 设备同样生效（未设置备注时显示 `?`），并且会同步显示在在线用户页和网速页的主机名、详情气泡中。MAC 不区分大小写，`-` 分隔也会自动转换。

### 实时网速（speed 页）###

「状态 → Online User → Speed」现在使用现代 LuCI 的 JS 视图实现（`htdocs/luci-static/resources/view/onliner/speed.js`），通过 `/usr/libexec/nlbwmon-action` 读取 `nlbwmon` 数据，支持：

- 主机流量排行榜、协议分布、IPv6 统计与图表
- 选择历史统计周期（选择历史周期时自动暂停实时刷新）
- 打开页面期间保持 2 秒刷新（复用 `setnlbw.sh` 临时把 `nlbwmon` 的 `refresh_interval` 调整为 `2s`，关闭页面后自动恢复）
- 按 MAC 备注名（来自 `/etc/config/onliner`）覆盖主机显示名
- 导出 CSV / JSON、强制重新读取数据库

兼容性：需要固件的 LuCI 保留 Lua 兼容层（`luci-compat`，ImmortalWrt 6.18 / 主线现代 LuCI 默认提供），并安装 `luci-app-nlbwmon`。`Makefile` 已声明 `LUCI_DEPENDS:=+luci-base +luci-compat +luci-app-nlbwmon`，编译进固件时会自动带上 `nlbwmon` 和 `luci-lib-chartjs` 等依赖。

![图片](https://user-images.githubusercontent.com/22387141/70726447-0c01b000-1d39-11ea-914c-f539cf4943a0.png)

![图片](https://user-images.githubusercontent.com/22387141/70726285-d2c94000-1d38-11ea-8ee6-10fc083533d3.png)
