```bash
#!/bin/bash
if [ -z "$1" ]; then
  echo "Uso: $0 <IP o dominio>"
  exit 1
fi

echo "Haciendo ping a $1..."
ping -c 4 $1 > resultado_ping.txt
echo "Resultado guardado en resultado_ping.txt"
