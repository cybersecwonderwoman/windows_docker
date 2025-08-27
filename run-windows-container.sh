#!/bin/bash

# Script para executar o container Windows baseado no container existente
# Container ID original: 46d607cb5bdc

echo "🐳 Iniciando container Windows (dockurr/windows)"
echo "================================================"

# Comando docker run baseado na inspeção do container
docker run -d \
  --name windows \
  --hostname windows \
  -p 8006:8006 \
  -p 3389:3389 \
  -v windows-data:/app/data \
  -v windows-storage:/storage \
  --device /dev/kvm:/dev/kvm \
  --cap-add CAP_NET_ADMIN \
  --network bridge \
  --restart no \
  --stop-timeout 120 \
  -it \
  -e VERSION=11 \
  -e RAM_SIZE=4G \
  -e CPU_CORES=2 \
  -e DISK_SIZE=64G \
  dockurr/windows:latest

echo ""
echo "✅ Container iniciado!"
echo ""
echo "📋 Informações de acesso:"
echo "   • Interface Web: http://localhost:8006"
echo "   • RDP: localhost:3389"
echo ""
echo "📊 Configurações:"
echo "   • Windows Version: 11"
echo "   • RAM: 4GB"
echo "   • CPU Cores: 2"
echo "   • Disk Size: 64GB"
echo ""
echo "🔧 Comandos úteis:"
echo "   • Ver logs: docker logs -f windows"
echo "   • Parar: docker stop windows"
echo "   • Remover: docker rm windows"
echo "   • Status: docker ps -a | grep windows"
echo ""

# Verificar se o container está rodando
sleep 2
if docker ps | grep -q "windows"; then
    echo "🟢 Container está rodando!"
else
    echo "🔴 Problema ao iniciar o container. Verificando logs..."
    docker logs windows
fi
