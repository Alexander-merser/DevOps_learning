# Networking Cheatsheet

```bash
# Интерфейсы
ip a
ip route

# Соединения и порты
ss -tulpn
ss -tan state established

# DNS
dig +short example.com
dig MX example.com
nslookup example.com

# HTTP
curl -I https://example.com
curl -X POST -d '{"a":1}' -H 'Content-Type: application/json' https://api/

# Диагностика
ping -c 4 8.8.8.8
traceroute example.com
mtr example.com
tcpdump -i any -n port 443
nc -zv host 443
```
