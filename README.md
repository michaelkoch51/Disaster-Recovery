# Disaster-Recovery
# Домашнее задание к занятию 1 «Disaster recovery и Keepalived»

## Задание 1: HSRP в Cisco Packet Tracer
Настроено отслеживание (track) внешнего интерфейса Gi0/0 для первой группы. 
Команда настройки: `standby 1 track GigabitEthernet0/0`.
[<img width="1440" height="900" alt="Снимок экрана 2026-03-25 в 21 24 31" src="https://github.com/user-attachments/assets/64b06423-ed52-4ef5-a343-76412b7b6e73" />]  

## Задание 2: Keepalived и Bash-скрипт
Настроена отказоустойчивость между Ubuntu (Master) и Kali (Backup). 

### Bash-скрипт проверки:
(#!/bin/bash  
# Проверяем порт 80 И наличие файла  
if ss -tuln | grep -q ":80 " && [ -f /var/www/html/index.html ]; then  
  exit 0  
else  
  exit 1  
fi)    

### Конфигурация Keepalived (Master):  
(global_defs {  
    script_user root  
    enable_script_security  
}  
vrrp_script check_web {  
    script "/etc/keepalived/check_nginx.sh"  
    interval 3  
}  
vrrp_instance VI_1 {  
    state MASTER  
    interface enp0s9  
    virtual_router_id 50  
    priority 150  
    advert_int 1  
    virtual_ipaddress {  
        192.168.1.15/24  
    }  
    track_script {  
        check_web  
    }  
} )    

### Результат проверки:  
При удалении файла index.html скрипт возвращает ошибку, и виртуальный IP 192.168.1.15 переходит на Kali Linux.  

<img width="402" height="235" alt="Снимок экрана 2026-03-25 в 20 25 22" src="https://github.com/user-attachments/assets/4be81026-65b3-44bf-958d-c9ab9805189f" />  

<img width="408" height="283" alt="Снимок экрана 2026-03-25 в 20 25 02" src="https://github.com/user-attachments/assets/6efabd75-97a8-453f-9b2f-26c945638a84" />  

<img width="628" height="438" alt="Снимок экрана 2026-03-25 в 20 33 11" src="https://github.com/user-attachments/assets/47829efc-4ddb-444b-a1c2-6a8fd6767b4d" />  

