# 02. Networking

## Что изучить

- Модель OSI и TCP/IP
- IP-адресация, CIDR, маски, шлюзы
- TCP vs UDP, порты
- DNS: A, AAAA, CNAME, MX, TTL, `dig`, `nslookup`
- HTTP/HTTPS, коды ответов, заголовки
- TLS-рукопожатие (обзорно)
- NAT, брандмауэры, iptables/nftables
- Утилиты: `ping`, `traceroute`, `ss`, `tcpdump`, `nc`, `curl`

## Практика

- Подними локальный HTTP-сервер `python3 -m http.server 8000` и посмотри трафик через `tcpdump -i lo port 8000`.
- Разбери `curl -v https://example.com` по шагам.

См. [cheatsheet.md](./cheatsheet.md).
