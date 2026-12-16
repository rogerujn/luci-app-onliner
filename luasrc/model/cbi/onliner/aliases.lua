m = Map("onliner",
	translate("Custom Hostnames"),
	translate("Override the hostname displayed by luci-app-onliner for a given MAC address. " ..
		"Custom names take precedence over DHCP hostnames and also apply to hosts without " ..
		"a DHCP lease (for example devices with a manually configured static IP)."))

s = m:section(TypedSection, "alias", translate("Hostname Alias"))
s.anonymous = true
s.addremove = true
s.template = "cbi/tblsection"

mac = s:option(Value, "mac", translate("MAC Address"))
mac.datatype = "macaddr"
mac.rmempty = false
mac.placeholder = "AA:BB:CC:DD:EE:FF"
mac.write = function(self, section, value)
	self.map:set(section, self.option, value:gsub("%-", ":"):upper())
end

name = s:option(Value, "name", translate("Display Name"))
name.rmempty = false
name.placeholder = translate("e.g. Living Room TV")

return m
