#!/bin/bash

# Script de verificación de cambios en los servidores

echo "🔍 Verificando cambios en los servidores Ansible..."
echo ""

for i in {1..5}; do
    port=$((2200 + i))
    server="server$i"

    echo "📋 Verificando $server (puerto $port)..."
    echo "=================================="

    # Verificar usuario itla
    echo -n "✓ Usuario itla existe: "
    ssh -p $port -o StrictHostKeyChecking=no ansible@localhost "id itla &>/dev/null && echo 'SÍ' || echo 'NO'"

    # Verificar carpeta app
    echo -n "✓ Carpeta app existe: "
    ssh -p $port -o StrictHostKeyChecking=no ansible@localhost "test -d /home/itla/app && echo 'SÍ' || echo 'NO'"

    # Verificar archivo hola.txt
    echo -n "✓ Archivo hola.txt existe: "
    ssh -p $port -o StrictHostKeyChecking=no ansible@localhost "test -f /home/itla/app/hola.txt && echo 'SÍ' || echo 'NO'"

    # Mostrar contenido de hola.txt
    echo "✓ Contenido de hola.txt:"
    ssh -p $port -o StrictHostKeyChecking=no ansible@localhost "cat /home/itla/app/hola.txt"

    # Verificar cowsay
    echo -n "✓ cowsay instalado: "
    ssh -p $port -o StrictHostKeyChecking=no ansible@localhost "which cowsay &>/dev/null && echo 'SÍ' || echo 'NO'"

    # Verificar htop
    echo -n "✓ htop instalado: "
    ssh -p $port -o StrictHostKeyChecking=no ansible@localhost "which htop &>/dev/null && echo 'SÍ' || echo 'NO'"

    echo ""
done

echo "✅ Verificación completada!"
