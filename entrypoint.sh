#!/bin/sh
# Create By ifeng
# Web Site:https://www.hicairo.com
# Telegram:https://t.me/HiaiFeng

set -eu
umask 077
# Reject missing, multiline, malformed or nil credentials without logging them.
UUID=${UUID:-}
if [ "${#UUID}" -ne 36 ] || ! printf '%s\n' "$UUID" | grep -Eq '^[[:xdigit:]]{8}(-[[:xdigit:]]{4}){3}-[[:xdigit:]]{12}$' ||
   ! printf '%s\n' "$UUID" | grep -Eq '[1-9a-fA-F]'; then
    echo "Set UUID to a unique, non-nil UUID at runtime." >&2
    exit 1
fi
# Read the credential from the environment rather than a command-line argument.
# Re-render from a clean template on every start, including after rotation.
awk '{ gsub(/UUID/, ENVIRON["UUID"]); print }' /etc/v2ray/config.template.json > /etc/v2ray/config.json
unset UUID
sed -i "s#VMESS_WSPATH#$VMESS_WSPATH#g;s#VLESS_WSPATH#$VLESS_WSPATH#g" /etc/v2ray/config.json
sed -i "s#VMESS_WSPATH#$VMESS_WSPATH#g;s#VLESS_WSPATH#$VLESS_WSPATH#g" /etc/nginx/nginx.conf
# exec "$@"

# 请删掉下一行最前面的 # 号，同时将这行代码中的域名替换成 Replit 为你项目分配的域名。
#while true ;do curl https://xx.xx.repl.co; sleep 300; done &

/usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf
