#!/bin/bash
# Script para instalar e configurar Docker no Ubuntu/Debian
# Sai imediatamente se algum comando falhar
set -e

echo "Atualizando pacotes do sistema..."
sudo apt update

echo "Instalando Docker..."
sudo apt install -y docker.io

echo "Habilitando e iniciando o serviço Docker..."
sudo systemctl enable --now docker

echo "Adicionando usuário atual ao grupo docker..."
sudo usermod -aG docker $USER

echo "Atualizando grupo do usuário sem logout..."
newgrp docker

echo "Docker instalado e configurado com sucesso!"
