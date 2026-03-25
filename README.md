# Disaster-Recovery
# Домашнее задание к занятию 1 «Disaster recovery и Keepalived» - [Твое Имя]

## Задание 1: HSRP в Cisco Packet Tracer
Настроено отслеживание (track) внешнего интерфейса Gi0/0 для первой группы. 
Команда настройки: `standby 1 track GigabitEthernet0/0`.
[Вставь сюда скриншот таблицы show standby brief]

## Задание 2: Keepalived и Bash-скрипт
Настроена отказоустойчивость между Ubuntu (Master) и Kali (Backup). 

### Bash-скрипт проверки:
(Вставь текст своего скрипта сюда)

### Конфигурация Keepalived (Master):
(Вставь текст своего конфига сюда)

### Результат проверки:
При удалении файла index.html скрипт возвращает ошибку, и виртуальный IP 192.168.1.15 переходит на Kali Linux.
[Вставь сюда скриншоты переезда IP]
