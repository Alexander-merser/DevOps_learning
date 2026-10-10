# Linux Cheatsheet

## Файлы и каталоги
```bash
ls -lah              # подробный список
find / -name "*.log" # поиск по имени
du -sh *             # размер каталогов
tree -L 2            # структура (если установлен)
```

## Права
```bash
chmod 755 script.sh
chmod u+x script.sh
chown user:group file
umask 022
```

## Процессы
```bash
ps aux | grep nginx
top -o %MEM
kill -9 <pid>
killall node
```

## systemd
```bash
systemctl status nginx
systemctl enable --now docker
journalctl -u nginx -f
```

## Сеть (кратко)
```bash
ip a
ss -tulpn
ping -c 3 1.1.1.1
curl -v https://example.com
```
