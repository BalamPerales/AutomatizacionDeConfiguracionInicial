#!/bin/bash

touch historial.txt

echo "Actualizando sistema..." >> historial.txt
apt update && apt upgrade -y

paquetes=(
	git
	curl
	wget
	vim
	htop
	net-tools
)

echo "Instalando paquetes..." >> historial.txt

for paquete in "${paquetes[0]}"
do
  apt install -y $paquete
done

mkdir -p ~/proyectos
mkdir -p ~/scripts
mkdir -p ~/backup

echo "Configuración de GitHub..." >> historial.txt

read -p "Ingresa tu nombre: " nombre
read -p "Ingresa tu correo: " correo

git config --global user.name "$nombre"
git config --global user.email "$correo"

echo "alias ll='ls -la'" >> ~/.bashrc
echo "alias gs='git status'" >> ~/.bashrc
echo "alias update='apt update && apt upgrade -y'" >> ~/.bashrc

source ~/.bashrc

echo "Mejorando la seguridad..." >> historial.txt

apt install -y ufw
ufw enable
ufw allow ssh

# Limpieza de instalación
echo "Limpieza de instalación..." >> historial.txt

apt autoremove -y
apt autoclean

echo "Instalando nvm..." >> historial.txt

sudo apt install curl
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.5/install.sh | bash
source ~/.bashrc

echo "Verificando instalación de nvm..." >> historial.txt

echo "Instalando Node..." >> historial.txt

nvm install --lts
node -v

echo "Instalando LAMP..." >> historial.txt

sudo apt install apache2 -y
sudo apt install mariadb-server -y
sudo apt install php libache2-mod-php php-mysql -y

echo "Mostrando el historial de instalación y procedimientos"
cat historial.txt
