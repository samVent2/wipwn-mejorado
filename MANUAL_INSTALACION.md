# Manual de Instalación

**wipwn-mejorado v4.0 - Guía Completa de Instalación**

---

## 📋 Índice

1. [Instalación en Termux](#instalación-en-termux)
2. [Instalación en Linux](#instalación-en-linux)
3. [Instalación en Windows (WSL)](#instalación-en-windows-wsl)
4. [Configuración Post-Instalación](#configuración-post-instalación)
5. [Solución de Problemas](#solución-de-problemas)

---

## 📱 Instalación en Termux

### Método 1: Instalación Automática (Recomendado)

**Una sola línea:**

```bash
curl -sL https://raw.githubusercontent.com/TU_USUARIO/wipwn-mejorado/main/install.sh | bash
```

**Proceso completo:**

```bash
# 1. Abrir Termux
# 2. Ejecutar comando de instalación
curl -sL https://raw.githubusercontent.com/TU_USUARIO/wipwn-mejorado/main/install.sh | bash

# 3. Seguir instrucciones en pantalla:
#    - Presionar Enter para continuar
#    - Elegir si instalar herramientas de ataque (s/n)
#    - Esperar a que termine la instalación

# 4. Reiniciar terminal
exit
# Abrir Termux nuevamente

# 5. Verificar instalación
wipwn --version
```

### Método 2: Instalación Manual Paso a Paso

#### Paso 1: Preparar Termux

```bash
# Dar permisos de almacenamiento
termux-setup-storage

# Actualizar paquetes
pkg update && pkg upgrade -y
```

#### Paso 2: Instalar Dependencias

```bash
# Instalar Python 3
pkg install python -y

# Instalar Git
pkg install git -y

# Verificar instalación
python3 --version
git --version
```

#### Paso 3: Descargar wipwn-mejorado

```bash
# Clonar repositorio
cd ~
git clone https://github.com/TU_USUARIO/wipwn-mejorado.git

# Entrar al directorio
cd wipwn-mejorado

# Dar permisos de ejecución
chmod +x wipwn.py
```

#### Paso 4: Configurar Alias

```bash
# Agregar alias a .bashrc
echo "alias wipwn='python3 ~/wipwn-mejorado/wipwn.py'" >> ~/.bashrc

# Recargar configuración
source ~/.bashrc
```

#### Paso 5: Crear Enlace Simbólico (Opcional)

```bash
# Crear enlace en $PREFIX/bin
ln -s ~/wipwn-mejorado/wipwn.py $PREFIX/bin/wipwn

# Verificar
which wipwn
```

#### Paso 6: Instalar Herramientas de Ataque (Opcional)

```bash
# Instalar Reaver
pkg install reaver -y

# Instalar Pixiewps
pkg install pixiewps -y

# Instalar Aircrack-ng
pkg install aircrack-ng -y

# Verificar instalación
reaver -h
pixiewps -h
aircrack-ng --help
```

#### Paso 7: Verificar Instalación

```bash
# Probar wipwn
wipwn --version

# Listar algoritmos
wipwn --listar-algoritmos

# Generar PINs de prueba
wipwn -b AA:BB:CC:DD:EE:FF --todos
```

---

## 🐧 Instalación en Linux

### Distribuciones Basadas en Debian/Ubuntu

#### Método Rápido

```bash
# 1. Actualizar sistema
sudo apt update && sudo apt upgrade -y

# 2. Instalar dependencias
sudo apt install python3 git -y

# 3. Clonar repositorio
git clone https://github.com/TU_USUARIO/wipwn-mejorado.git
cd wipwn-mejorado

# 4. Dar permisos
chmod +x wipwn.py

# 5. Crear enlace simbólico
sudo ln -s $(pwd)/wipwn.py /usr/local/bin/wipwn

# 6. (Opcional) Instalar herramientas
sudo apt install reaver pixiewps aircrack-ng -y

# 7. Verificar
wipwn --version
```

### Distribuciones Basadas en Arch

```bash
# 1. Actualizar sistema
sudo pacman -Syu

# 2. Instalar dependencias
sudo pacman -S python git

# 3. Clonar repositorio
git clone https://github.com/TU_USUARIO/wipwn-mejorado.git
cd wipwn-mejorado

# 4. Dar permisos
chmod +x wipwn.py

# 5. Crear enlace simbólico
sudo ln -s $(pwd)/wipwn.py /usr/local/bin/wipwn

# 6. (Opcional) Instalar herramientas
sudo pacman -S reaver pixiewps aircrack-ng

# 7. Verificar
wipwn --version
```

### Distribuciones Basadas en Red Hat/Fedora

```bash
# 1. Actualizar sistema
sudo dnf update -y

# 2. Instalar dependencias
sudo dnf install python3 git -y

# 3. Clonar repositorio
git clone https://github.com/TU_USUARIO/wipwn-mejorado.git
cd wipwn-mejorado

# 4. Dar permisos
chmod +x wipwn.py

# 5. Crear enlace simbólico
sudo ln -s $(pwd)/wipwn.py /usr/local/bin/wipwn

# 6. (Opcional) Instalar herramientas
sudo dnf install reaver pixiewps aircrack-ng -y

# 7. Verificar
wipwn --version
```

---

## 🪟 Instalación en Windows (WSL)

### Paso 1: Instalar WSL

```powershell
# Abrir PowerShell como Administrador
# Ejecutar:
wsl --install

# Reiniciar computadora
```

### Paso 2: Instalar Ubuntu en WSL

```powershell
# Abrir PowerShell
wsl --install -d Ubuntu

# Crear usuario y contraseña cuando se solicite
```

### Paso 3: Instalar wipwn-mejorado

```bash
# Dentro de WSL Ubuntu:

# 1. Actualizar sistema
sudo apt update && sudo apt upgrade -y

# 2. Instalar dependencias
sudo apt install python3 git -y

# 3. Clonar repositorio
cd ~
git clone https://github.com/TU_USUARIO/wipwn-mejorado.git
cd wipwn-mejorado

# 4. Dar permisos
chmod +x wipwn.py

# 5. Crear enlace simbólico
sudo ln -s $(pwd)/wipwn.py /usr/local/bin/wipwn

# 6. Verificar
wipwn --version
```

**Nota:** Auto-attack no funcionará en WSL debido a limitaciones de acceso a hardware WiFi.

---

## ⚙️ Configuración Post-Instalación

### Configurar Root (Termux)

#### Opción 1: Magisk (Recomendado)

```bash
# 1. Instalar Magisk en Android
# 2. Rootear dispositivo con Magisk
# 3. Instalar Termux
# 4. Verificar root en Termux
su
# Si funciona, verás: root@localhost:~#
```

#### Opción 2: SuperSU

```bash
# 1. Instalar SuperSU en Android
# 2. Abrir Termux
# 3. Verificar root
su
```

### Configurar Permisos WiFi

#### En Termux

```bash
# Convertirse en root
su

# Verificar interfaces WiFi
ip link show

# Activar modo monitor
airmon-ng start wlan0
# o
ip link set wlan0 down
iw dev wlan0 set type monitor
ip link set wlan0 up
```

#### En Linux

```bash
# Verificar interfaces
iwconfig

# Activar modo monitor
sudo airmon-ng start wlan0
```

### Configurar Variables de Entorno (Opcional)

```bash
# Agregar a .bashrc o .zshrc

# Directorio de trabajo
export WIPWN_DIR="$HOME/wipwn-mejorado"

# Directorio de salida
export WIPWN_OUTPUT="$HOME/wipwn_output"
mkdir -p $WIPWN_OUTPUT

# Interfaz WiFi predeterminada
export WIPWN_INTERFACE="wlan0"

# Recargar configuración
source ~/.bashrc
```

### Crear Atajos (Opcional)

```bash
# Agregar a .bashrc

# Atajo para generar PINs
alias wgen='wipwn -b'

# Atajo para auto-attack
alias wattack='sudo wipwn --auto-attack -i wlan0 -b'

# Atajo para listar algoritmos
alias wlist='wipwn --listar-algoritmos'

# Recargar
source ~/.bashrc
```

**Uso:**
```bash
# Generar PINs
wgen AA:BB:CC:DD:EE:FF --todos

# Auto-attack
wattack AA:BB:CC:DD:EE:FF

# Listar algoritmos
wlist
```

---

## 🔧 Solución de Problemas

### Problema 1: "curl: command not found"

**Solución en Termux:**
```bash
pkg install curl -y
```

**Solución en Linux:**
```bash
sudo apt install curl -y  # Debian/Ubuntu
sudo pacman -S curl       # Arch
sudo dnf install curl -y  # Fedora
```

### Problema 2: "git: command not found"

**Solución en Termux:**
```bash
pkg install git -y
```

**Solución en Linux:**
```bash
sudo apt install git -y   # Debian/Ubuntu
sudo pacman -S git        # Arch
sudo dnf install git -y   # Fedora
```

### Problema 3: "python3: command not found"

**Solución en Termux:**
```bash
pkg install python -y
```

**Solución en Linux:**
```bash
sudo apt install python3 -y  # Debian/Ubuntu
sudo pacman -S python        # Arch
sudo dnf install python3 -y  # Fedora
```

### Problema 4: "Permission denied" al ejecutar wipwn.py

**Solución:**
```bash
chmod +x ~/wipwn-mejorado/wipwn.py
```

### Problema 5: "No such file or directory" al crear enlace simbólico

**Solución en Termux:**
```bash
# Usar ruta completa
ln -s $HOME/wipwn-mejorado/wipwn.py $PREFIX/bin/wipwn
```

**Solución en Linux:**
```bash
# Verificar que el directorio existe
ls -la /usr/local/bin/

# Si no existe, crearlo
sudo mkdir -p /usr/local/bin/

# Crear enlace
sudo ln -s $(pwd)/wipwn.py /usr/local/bin/wipwn
```

### Problema 6: "Repository not found" al clonar

**Solución:**
```bash
# Verificar URL del repositorio
# Reemplazar TU_USUARIO con tu nombre de usuario de GitHub

# Alternativa: Descargar directamente
curl -o wipwn.py https://raw.githubusercontent.com/TU_USUARIO/wipwn-mejorado/main/wipwn.py
chmod +x wipwn.py
```

### Problema 7: "No module named 'xxx'"

**Solución:**

wipwn-mejorado no requiere módulos externos, solo Python estándar.

Si aparece este error:
```bash
# Reinstalar Python
pkg install python -y  # Termux
sudo apt install python3 -y  # Linux
```

### Problema 8: Alias no funciona después de reiniciar

**Solución:**
```bash
# Verificar que el alias está en .bashrc
cat ~/.bashrc | grep wipwn

# Si no está, agregarlo nuevamente
echo "alias wipwn='python3 ~/wipwn-mejorado/wipwn.py'" >> ~/.bashrc

# Recargar
source ~/.bashrc
```

### Problema 9: "su: command not found" en Termux

**Solución:**

Tu dispositivo no está rooteado. Opciones:

1. Rootear dispositivo (Magisk)
2. Usar solo generación de PINs (no requiere root)

### Problema 10: Error al instalar Reaver

**Solución en Termux:**
```bash
# Actualizar repositorios
pkg update

# Intentar instalar de nuevo
pkg install reaver -y

# Si falla, verificar arquitectura
uname -m
# Reaver solo funciona en algunas arquitecturas
```

---

## ✅ Verificación de Instalación

### Checklist Completo

```bash
# 1. Verificar Python
python3 --version
# Debería mostrar: Python 3.x.x

# 2. Verificar Git
git --version
# Debería mostrar: git version x.x.x

# 3. Verificar wipwn
wipwn --version
# Debería mostrar: wipwn-mejorado v4.0.0

# 4. Verificar alias
alias | grep wipwn
# Debería mostrar: alias wipwn='...'

# 5. Verificar enlace simbólico
which wipwn
# Debería mostrar: /usr/local/bin/wipwn o $PREFIX/bin/wipwn

# 6. Verificar herramientas (opcional)
reaver -h
pixiewps -h
aircrack-ng --help

# 7. Probar generación de PINs
wipwn -b AA:BB:CC:DD:EE:FF --todos
# Debería generar 76 PINs

# 8. Verificar root (opcional)
su -c "echo test"
# Debería mostrar: test
```

Si todos los pasos funcionan, ¡la instalación está completa!

---

## 🔄 Actualización

### Actualizar a la Última Versión

```bash
# Entrar al directorio
cd ~/wipwn-mejorado

# Guardar cambios locales (si los hay)
git stash

# Actualizar desde GitHub
git pull origin main

# Restaurar cambios locales (si los hay)
git stash pop

# Verificar nueva versión
wipwn --version
```

---

## 🗑️ Desinstalación

### Desinstalar Completamente

```bash
# 1. Eliminar enlace simbólico
sudo rm /usr/local/bin/wipwn  # Linux
rm $PREFIX/bin/wipwn           # Termux

# 2. Eliminar alias
sed -i '/alias wipwn=/d' ~/.bashrc

# 3. Eliminar directorio
rm -rf ~/wipwn-mejorado

# 4. (Opcional) Desinstalar herramientas
pkg uninstall reaver pixiewps aircrack-ng  # Termux
sudo apt remove reaver pixiewps aircrack-ng # Linux

# 5. Recargar configuración
source ~/.bashrc
```

---

## 📞 Soporte

Si tienes problemas con la instalación:

1. **Revisa esta guía** - La mayoría de problemas están cubiertos aquí
2. **Busca en Issues** - https://github.com/TU_USUARIO/wipwn-mejorado/issues
3. **Abre un nuevo Issue** - Si no encuentras solución
4. **Contacta por email** - tu.email@ejemplo.com

---

<div align="center">

**¿Instalación exitosa?**

[Ir a Guía de Uso](GUIA_USO_TERMUX.md) | [Ver README](README.md) | [Reportar Problema](https://github.com/TU_USUARIO/wipwn-mejorado/issues)

</div>
