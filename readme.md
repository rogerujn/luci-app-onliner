### 通过arp实现的在线人员查看的luci界面，统计误差为arp老化时间 ###
### 通过nlbwmon实现的实时网速查看每两秒更新 需要luci-app-nlbwmon ###

### 自定义主机名（按 MAC 备注） ###

在 LuCI 的「状态 → Online User → Custom Names」（或直接编辑 `/etc/config/onliner`）中，可以为任意 MAC 地址设置显示名称，例如：

```
config alias
	option mac 'aa:bb:cc:dd:ee:ff'
	option name '客厅电视'
```

备注名会覆盖 DHCP 租约中的主机名，对没有 DHCP 租约的静态 IP 设备同样生效（未设置备注时显示 `?`）。MAC 不区分大小写。

![图片](https://user-images.githubusercontent.com/22387141/70726447-0c01b000-1d39-11ea-914c-f539cf4943a0.png)

![图片](https://user-images.githubusercontent.com/22387141/70726285-d2c94000-1d38-11ea-8ee6-10fc083533d3.png)
