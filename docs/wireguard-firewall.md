# WireGuard firewall setup

The firewall part of the WireGuard setup is no longer applied by
`files/etc/uci-defaults/90_my_firewall`. It normally comes back with a LuCI
config backup. Use this on a fresh install with no backup, after creating the
`wg0` interface (listen port `51545`).

Run on the router:

```sh
# Allow WireGuard in from WAN
uci add firewall rule
uci set firewall.@rule[-1].name='Wireguard'
uci set firewall.@rule[-1].src='wan'
uci add_list firewall.@rule[-1].proto='udp'
uci set firewall.@rule[-1].dest_port='51545'
uci set firewall.@rule[-1].target='ACCEPT'

# 'wg' zone for the wg0 interface
uci add firewall zone
uci set firewall.@zone[-1].name='wg'
uci set firewall.@zone[-1].input='ACCEPT'
uci set firewall.@zone[-1].output='ACCEPT'
uci set firewall.@zone[-1].forward='ACCEPT'
uci add_list firewall.@zone[-1].network='wg0'

# LAN <-> VPN forwarding, both directions
uci add firewall forwarding
uci set firewall.@forwarding[-1].src='lan'
uci set firewall.@forwarding[-1].dest='wg'
uci add firewall forwarding
uci set firewall.@forwarding[-1].src='wg'
uci set firewall.@forwarding[-1].dest='lan'

uci commit firewall
service firewall restart
```

These commands are not idempotent: running them twice adds duplicate
rules, zones and forwardings. Check `uci show firewall | grep -i wg` first.
