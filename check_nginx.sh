#!/bin/bash
# Проверяем порт 80 И наличие файла
if ss -tuln | grep -q ":80 " && [ -f /var/www/html/index.html ]; then
  exit 0
else
  exit 1
fi
