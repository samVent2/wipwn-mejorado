#!/data/data/com.termux/files/usr/bin/bash
# -*- coding: utf-8 -*-
#
# wipwn-mejorado - Script de Instalación Automática para Termux
# Versión: 4.1.0
# Autor: wipwn-mejorado team
# Licencia: MIT
#

# Colores
ROJO='\033[0;31m'
VERDE='\033[0;32m'
AMARILLO='\033[1;33m'
AZUL='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
BLANCO='\033[1;37m'
RESET='\033[0m'

# Banner
mostrar_banner() {
    clear
    echo -e "${CYAN}${BLANCO}"
    echo "╦ ╦╦╔═╗╦ ╦╔╗╔   ╔╦╗╔═╗ ╦╔═╗╦═╗╔═╗╔╦╗╔═╗"
    echo "║║║║╠═╝║║║║║║───║║║║╣  ║║ ║╠╦╝╠═╣ ║║║ ║"
    echo "╚╩╝╩╩  ╚╩╝╝╚╝   ╩ ╩╚═╝╚╝╚═╝╩╚═╩ ╩═╩╝╚═╝"
    echo -e "${RESET}"
    echo -e "${VERDE}Instalador Automático para Termux${RESET}"
    echo -e "${AMARILLO}Versión 4.1 | 76 Algoritmos | Escaneo Automático${RESET}"
    echo -e "${MAGENTA}100% Código Abierto y Auditable${RESET}"
    echo -e "${CYAN}======================================================================${RESET}"
    echo ""
}

# Verificar root
verificar_root() {
    echo -e "${AMARILLO}[*] Verificando permisos de root...${RESET}"
    
    if [ "$EUID" -eq 0 ]; then
        echo -e "${VERDE}[+] Permisos de root detectados${RESET}"
        return 0
    fi
    
    # Intentar obtener root
    if command -v su &> /dev/null; then
        echo -e "${AMARILLO}[*] Intentando obtener permisos de root...${RESET}"
        if su -c "echo test" &> /dev/null; then
            echo -e "${VERDE}[+] Permisos de root obtenidos${RESET}"
            return 0
        fi
    fi
    
    echo -e "${ROJO}[!] Advertencia: No se detectaron permisos de root${RESET}"
    echo -e "${AMARILLO}[*] El modo auto-attack requiere root para funcionar${RESET}"
    echo -e "${AMARILLO}[*] La generación de PINs funcionará sin root${RESET}"
    echo ""
    read -p "¿Continuar sin root? (s/n): " respuesta
    if [[ ! "$respuesta" =~ ^[Ss]$ ]]; then
        echo -e "${ROJO}[!] Instalación cancelada${RESET}"
        exit 1
    fi
}

# Actualizar paquetes
actualizar_paquetes() {
    echo -e "\n${CYAN}======================================================================${RESET}"
    echo -e "${AMARILLO}[*] Actualizando repositorios de paquetes...${RESET}"
    echo -e "${CYAN}======================================================================${RESET}\n"
    
    pkg update -y || {
        echo -e "${ROJO}[!] Error al actualizar paquetes${RESET}"
        exit 1
    }
}

# Instalar dependencias
instalar_dependencias() {
    echo -e "\n${CYAN}======================================================================${RESET}"
    echo -e "${AMARILLO}[*] Instalando dependencias...${RESET}"
    echo -e "${CYAN}======================================================================${RESET}\n"
    
    # Dependencias básicas
    echo -e "${AMARILLO}[*] Instalando Python...${RESET}"
    pkg install python -y || {
        echo -e "${ROJO}[!] Error al instalar Python${RESET}"
        exit 1
    }
    
    echo -e "${AMARILLO}[*] Instalando Git...${RESET}"
    pkg install git -y || {
        echo -e "${ROJO}[!] Error al instalar Git${RESET}"
        exit 1
    }
    
    echo -e "${VERDE}[+] Dependencias básicas instaladas${RESET}"
}

# Instalar herramientas de ataque (opcional)
instalar_herramientas_ataque() {
    echo -e "\n${CYAN}======================================================================${RESET}"
    echo -e "${AMARILLO}[*] ¿Desea instalar herramientas de ataque WPS?${RESET}"
    echo -e "${CYAN}======================================================================${RESET}\n"
    
    echo -e "${BLANCO}Herramientas disponibles:${RESET}"
    echo -e "  1. Reaver - Herramienta de ataque WPS"
    echo -e "  2. Pixiewps - Ataque Pixie Dust"
    echo -e "  3. Aircrack-ng - Suite de auditoría WiFi"
    echo ""
    
    read -p "¿Instalar herramientas? (s/n): " respuesta
    if [[ "$respuesta" =~ ^[Ss]$ ]]; then
        echo -e "\n${AMARILLO}[*] Instalando Reaver...${RESET}"
        pkg install reaver -y
        
        echo -e "${AMARILLO}[*] Instalando Pixiewps...${RESET}"
        pkg install pixiewps -y
        
        echo -e "${AMARILLO}[*] Instalando Aircrack-ng...${RESET}"
        pkg install aircrack-ng -y
        
        echo -e "${VERDE}[+] Herramientas de ataque instaladas${RESET}"
    else
        echo -e "${AMARILLO}[*] Herramientas de ataque omitidas${RESET}"
        echo -e "${AMARILLO}[*] Puedes instalarlas después con: pkg install reaver${RESET}"
    fi
}

# Descargar wipwn-mejorado
descargar_wipwn() {
    echo -e "\n${CYAN}======================================================================${RESET}"
    echo -e "${AMARILLO}[*] Descargando wipwn-mejorado...${RESET}"
    echo -e "${CYAN}======================================================================${RESET}\n"
    
    # Directorio de instalación
    INSTALL_DIR="$HOME/wipwn-mejorado"
    
    # Eliminar instalación anterior si existe
    if [ -d "$INSTALL_DIR" ]; then
        echo -e "${AMARILLO}[*] Eliminando instalación anterior...${RESET}"
        rm -rf "$INSTALL_DIR"
    fi
    
    # Clonar repositorio
    echo -e "${AMARILLO}[*] Clonando repositorio...${RESET}"
    git clone https://github.com/samVent2/wipwn-mejorado.git "$INSTALL_DIR" || {
        echo -e "${ROJO}[!] Error al clonar repositorio${RESET}"
        echo -e "${AMARILLO}[*] Creando directorio local...${RESET}"
        mkdir -p "$INSTALL_DIR"
        
        # Si no se puede clonar, descargar directamente
        echo -e "${AMARILLO}[*] Descargando archivo principal...${RESET}"
        curl -o "$INSTALL_DIR/wipwn.py" https://raw.githubusercontent.com/samVent2/wipwn-mejorado/main/wipwn.py || {
            echo -e "${ROJO}[!] Error al descargar wipwn.py${RESET}"
            exit 1
        }
    }
    
    # Dar permisos de ejecución
    chmod +x "$INSTALL_DIR/wipwn.py"
    
    echo -e "${VERDE}[+] wipwn-mejorado descargado en: $INSTALL_DIR${RESET}"
}

# Crear alias
crear_alias() {
    echo -e "\n${CYAN}======================================================================${RESET}"
    echo -e "${AMARILLO}[*] Configurando alias...${RESET}"
    echo -e "${CYAN}======================================================================${RESET}\n"
    
    BASHRC="$HOME/.bashrc"
    ALIAS_LINE="alias wipwn='python3 $HOME/wipwn-mejorado/wipwn.py'"
    
    # Verificar si el alias ya existe
    if grep -q "alias wipwn=" "$BASHRC" 2>/dev/null; then
        echo -e "${AMARILLO}[*] Actualizando alias existente...${RESET}"
        sed -i '/alias wipwn=/d' "$BASHRC"
    fi
    
    # Agregar alias
    echo "$ALIAS_LINE" >> "$BASHRC"
    
    echo -e "${VERDE}[+] Alias 'wipwn' creado${RESET}"
    echo -e "${AMARILLO}[*] Reinicia la terminal o ejecuta: source ~/.bashrc${RESET}"
}

# Crear script wrapper para sudo
crear_wrapper() {
    echo -e "\n${CYAN}======================================================================${RESET}"
    echo -e "${AMARILLO}[*] Creando script wrapper...${RESET}"
    echo -e "${CYAN}======================================================================${RESET}\n"
    
    BIN_DIR="$PREFIX/bin"
    WRAPPER="$BIN_DIR/wipwn"
    
    # Eliminar wrapper anterior si existe
    if [ -f "$WRAPPER" ]; then
        rm "$WRAPPER"
    fi
    
    # Obtener ruta absoluta del usuario actual
    USER_HOME="$(eval echo ~${SUDO_USER:-$USER})"
    
    # Crear script wrapper con ruta absoluta
    cat > "$WRAPPER" << EOF
#!/data/data/com.termux/files/usr/bin/bash
# wipwn-mejorado wrapper script
# Detectar usuario real (funciona con sudo)
if [ -n "\$SUDO_USER" ]; then
    REAL_HOME="\$(eval echo ~\$SUDO_USER)"
else
    REAL_HOME="\$HOME"
fi
python3 "\$REAL_HOME/wipwn-mejorado/wipwn.py" "\$@"
EOF
    
    # Dar permisos de ejecución
    chmod +x "$WRAPPER" || {
        echo -e "${ROJO}[!] Error al crear wrapper${RESET}"
        echo -e "${AMARILLO}[*] Usa el alias en su lugar${RESET}"
        return 1
    }
    
    echo -e "${VERDE}[+] Script wrapper creado${RESET}"
    echo -e "${AMARILLO}[*] Ahora puedes ejecutar: wipwn (con o sin sudo)${RESET}"
}

# Mostrar instrucciones finales
mostrar_instrucciones() {
    echo -e "\n${CYAN}======================================================================${RESET}"
    echo -e "${VERDE}${BLANCO}¡INSTALACIÓN COMPLETADA!${RESET}"
    echo -e "${CYAN}======================================================================${RESET}\n"
    
    echo -e "${BLANCO}Uso básico:${RESET}"
    echo -e "  ${AMARILLO}# Listar algoritmos${RESET}"
    echo -e "  wipwn --listar-algoritmos"
    echo ""
    echo -e "  ${AMARILLO}# Generar PINs${RESET}"
    echo -e "  wipwn -b AA:BB:CC:DD:EE:FF --todos"
    echo ""
    echo -e "  ${AMARILLO}# Escanear redes WPS (requiere root)${RESET}"
    echo -e "  sudo wipwn -i wlan0 --escanear"
    echo ""
    echo -e "  ${AMARILLO}# Modo auto-attack (requiere root)${RESET}"
    echo -e "  sudo wipwn -i wlan0 --auto-attack"
    echo ""
    
    echo -e "${BLANCO}Documentación:${RESET}"
    echo -e "  ${CYAN}https://github.com/samVent2/wipwn-mejorado${RESET}"
    echo ""
    
    echo -e "${BLANCO}Soporte:${RESET}"
    echo -e "  ${CYAN}https://github.com/samVent2/wipwn-mejorado/issues${RESET}"
    echo ""
    
    echo -e "${AMARILLO}[*] Reinicia la terminal para aplicar los cambios${RESET}"
    echo -e "${VERDE}[+] ¡Disfruta de wipwn-mejorado!${RESET}\n"
}

# Función principal
main() {
    mostrar_banner
    
    echo -e "${BLANCO}Este script instalará wipwn-mejorado v4.1 en Termux${RESET}"
    echo -e "${AMARILLO}Presiona Enter para continuar o Ctrl+C para cancelar...${RESET}"
    read
    
    verificar_root
    actualizar_paquetes
    instalar_dependencias
    instalar_herramientas_ataque
    descargar_wipwn
    crear_alias
    crear_wrapper
    mostrar_instrucciones
}

# Ejecutar
main
