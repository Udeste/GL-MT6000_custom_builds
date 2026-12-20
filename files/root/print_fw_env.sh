#!/bin/sh
# Print the U-Boot env variables this firmware reads (see README "U-Boot Environment Variables").
# Output includes secrets: root hash, wifi key, DDNS token.
for v in root_password_hash timezone \
         wifi_ssid wifi_key wifi_country \
         ddns_cf_lookup_host ddns_cf_domain ddns_cf_password \
         dhcp_default_duid unbound_private_domain; do
    fw_printenv "$v" 2>/dev/null || echo "$v (not set)"
done
