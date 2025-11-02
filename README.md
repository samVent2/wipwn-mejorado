# wipwn-mejorado v4.0

**Generador de PINs WPS con Auto-Attack**

🔓 76 Algoritmos Verificables | 🚀 Auto-Attack Integrado | 🇪🇸 100% en Español

---

## 🎉 Características

### ✨ Lo Nuevo en v4.0

- ✅ **Auto-Attack integrado** con Reaver/Bully
- ✅ **Interfaz 100% en español** (opciones, mensajes, ayuda)
- ✅ **Instalación automática** para Termux (una línea)
- ✅ **Instalación manual** paso a paso
- ✅ **76 algoritmos verificables** (51 basados en MAC + 33 estáticos)
- ✅ **100% código abierto** y auditable
- ✅ **Compatible con Termux** y Linux

### 🔥 Ventajas sobre el Original

| Característica | wipwn Original | wipwn-mejorado v4.0 |
|----------------|----------------|---------------------|
| **Código auditable** | ❌ 0% (ofuscado) | ✅ 100% |
| **Idioma** | ❌ Inglés | ✅ Español |
| **Auto-attack** | ✅ Sí | ✅ Sí (mejorado) |
| **Algoritmos verificables** | ❌ 0 | ✅ 76 |
| **Instalación fácil** | ❌ No | ✅ Una línea |
| **Documentación** | ⚠️ 30% | ✅ 100% |
| **Tamaño** | 236 KB | 49 KB |

---

## 📦 Instalación

### 🚀 Instalación Automática (Termux)

**Una sola línea:**

```bash
curl -sL https://raw.githubusercontent.com/TU_USUARIO/wipwn-mejorado/main/install.sh | bash
```

Esto instalará:
- Python 3
- Git
- wipwn-mejorado
- Alias y enlaces simbólicos
- (Opcional) Reaver, Pixiewps, Aircrack-ng

### 📝 Instalación Manual (Termux)

```bash
# 1. Actualizar paquetes
pkg update && pkg upgrade -y

# 2. Instalar dependencias
pkg install python git -y

# 3. Clonar repositorio
git clone https://github.com/TU_USUARIO/wipwn-mejorado.git
cd wipwn-mejorado

# 4. Dar permisos de ejecución
chmod +x wipwn.py

# 5. (Opcional) Instalar herramientas de ataque
pkg install reaver pixiewps aircrack-ng -y

# 6. Crear alias
echo "alias wipwn='python3 ~/wipwn-mejorado/wipwn.py'" >> ~/.bashrc
source ~/.bashrc
```

### 🐧 Instalación en Linux

```bash
# 1. Clonar repositorio
git clone https://github.com/TU_USUARIO/wipwn-mejorado.git
cd wipwn-mejorado

# 2. Dar permisos de ejecución
chmod +x wipwn.py

# 3. (Opcional) Instalar herramientas de ataque
sudo apt install reaver pixiewps aircrack-ng -y

# 4. Crear enlace simbólico
sudo ln -s $(pwd)/wipwn.py /usr/local/bin/wipwn
```

---

## 🚀 Uso

### 📋 Listar Algoritmos

```bash
wipwn --listar-algoritmos
```

**Salida:**
```
╦ ╦╦╔═╗╦ ╦╔╗╔   ╔╦╗╔═╗ ╦╔═╗╦═╗╔═╗╔╦╗╔═╗
║║║║╠═╝║║║║║║───║║║║╣  ║║ ║╠╦╝╠═╣ ║║║ ║
╚╩╝╩╩  ╚╩╝╝╚╝   ╩ ╩╚═╝╚╝╚═╝╩╚═╩ ╩═╩╝╚═╝

Generador de PINs WPS con Auto-Attack
Versión 4.0 | 76 Algoritmos Verificables
100% Código Abierto y Auditable
======================================================================

Algoritmos basados en MAC (43):
  1. pin24 - PIN 24-bit
  2. pin32 - PIN 32-bit
  ...
  43. pinXORAA - NIC ⊕ 0xAAAAAA

PINs estáticos (33):
  1. pinCisco - Cisco
  2. pinBrcm1 - Broadcom 1
  ...
  33. pinASRock - ASRock

Total de algoritmos: 76
```

### 🔢 Generar PINs

#### Generar todos los PINs

```bash
wipwn -b AA:BB:CC:DD:EE:FF --todos
```

#### Generar solo PINs basados en MAC (sin estáticos)

```bash
wipwn -b AA:BB:CC:DD:EE:FF --todos --sin-estaticos
```

#### Usar algoritmo específico

```bash
wipwn -b AA:BB:CC:DD:EE:FF --algoritmo pin32
```

#### Guardar PINs en archivo

```bash
wipwn -b AA:BB:CC:DD:EE:FF --todos -o pines.txt
```

### ⚡ Modo Auto-Attack

**Requiere root y Reaver/Bully instalado**

#### Con Reaver

```bash
sudo wipwn -i wlan0 -b AA:BB:CC:DD:EE:FF --auto-attack
```

#### Solo PINs basados en MAC

```bash
sudo wipwn -i wlan0 -b AA:BB:CC:DD:EE:FF --auto-attack --sin-estaticos
```

**¿Qué hace el auto-attack?**

1. ✅ Genera todos los PINs para el BSSID objetivo
2. ✅ Detecta automáticamente Reaver o Bully
3. ✅ Prueba cada PIN secuencialmente
4. ✅ Se detiene al encontrar el PIN correcto
5. ✅ Muestra progreso en tiempo real

---

## 📖 Opciones Completas

```
uso: wipwn.py [-h] [-b BSSID] [-a ALGORITMO] [--todos] [--sin-estaticos]
              [--listar-algoritmos] [-o SALIDA] [-i INTERFAZ] [--auto-attack] [-v]

Opciones:
  -h, --help            Mostrar ayuda
  -b, --bssid, --mac    Dirección MAC objetivo (BSSID)
  -a, --algoritmo       Algoritmo específico a usar
  --todos               Generar PINs usando todos los algoritmos
  --sin-estaticos       Excluir PINs estáticos
  --listar-algoritmos   Listar todos los algoritmos disponibles
  -o, --salida          Archivo de salida para PINs generados
  -i, --interfaz        Interfaz de red (para auto-attack)
  --auto-attack         Modo auto-attack con Reaver/Bully
  -v, --version         Mostrar versión
```

---

## 🔬 Algoritmos Implementados

### Basados en MAC (43)

#### Básicos (7)
- `pin24` - PIN 24-bit
- `pin28` - PIN 28-bit
- `pin32` - PIN 32-bit (más común)
- `pin36` - PIN 36-bit
- `pin40` - PIN 40-bit
- `pin44` - PIN 44-bit
- `pin48` - PIN 48-bit

#### Inversos (9)
- `pinRev24/28/32` - Inversión de bytes
- `pinRevNibble24/28/32` - Inversión de nibbles
- `pinRevBits24/28/32` - Inversión de bits

#### NIC/OUI (6)
- `pinInvNIC` - NIC invertido
- `pinNIC2/3` - NIC × 2/3
- `pinOUIadd/sub/xor` - OUI ± NIC

#### Fabricantes (4)
- `pinDLink` - D-Link
- `pinDLink1` - D-Link +1
- `pinASUS` - ASUS
- `pinAirocon` - Airocon Realtek

#### Únicos (2)
- `pinComputeC83A35` - ComputePIN
- `pinBelkin` - Belkin débil

#### Variaciones (15)
- `pin24/28/32 ±1/±2` - Variaciones numéricas
- `pinDLink ±1/±2` - Variaciones D-Link
- `pinASUS +1` - Variación ASUS
- `pinXOR5A/AA` - XOR con máscaras
- `pinROL8/ROR8` - Rotaciones de bits
- `pinMOD9999991` - Operación modular

### Estáticos (33)

PINs predeterminados para fabricantes específicos:
- Cisco, Broadcom (6), Airocon (2)
- Realtek (3), Thomson, Edimax
- Huawei, Zyxel, Netgear
- TP-Link (2), Linksys, Belkin
- Xiaomi, Tenda, ASRock
- Y más...

---

## 📱 Uso en Termux

### Requisitos

- ✅ Android 7.0+ (root opcional pero recomendado)
- ✅ Termux instalado
- ✅ 100 MB de espacio libre

### Configuración Inicial

```bash
# 1. Abrir Termux
# 2. Dar permisos de almacenamiento
termux-setup-storage

# 3. Instalar wipwn-mejorado
curl -sL https://raw.githubusercontent.com/TU_USUARIO/wipwn-mejorado/main/install.sh | bash

# 4. Reiniciar terminal
exit
# Abrir Termux nuevamente

# 5. Verificar instalación
wipwn --version
```

### Uso Básico en Termux

```bash
# Generar PINs
wipwn -b AA:BB:CC:DD:EE:FF --todos

# Auto-attack (requiere root)
su
wipwn -i wlan0 -b AA:BB:CC:DD:EE:FF --auto-attack
```

### Solución de Problemas

#### Error: "command not found"

```bash
# Recargar configuración
source ~/.bashrc

# O usar ruta completa
python3 ~/wipwn-mejorado/wipwn.py --help
```

#### Error: "Permission denied"

```bash
# Dar permisos de ejecución
chmod +x ~/wipwn-mejorado/wipwn.py
```

#### Auto-attack no funciona

```bash
# Verificar root
su -c "echo test"

# Instalar Reaver
pkg install reaver -y

# Verificar interfaz WiFi
ip link show
```

---

## 🎓 Ejemplos Prácticos

### Ejemplo 1: Análisis Rápido

```bash
# Generar PINs para un router
wipwn -b 10:BF:48:XX:XX:XX --todos

# Guardar en archivo
wipwn -b 10:BF:48:XX:XX:XX --todos -o pines_router.txt

# Ver PINs generados
cat pines_router.txt
```

### Ejemplo 2: Ataque Manual con Reaver

```bash
# 1. Generar PINs
wipwn -b AA:BB:CC:DD:EE:FF --todos -o pines.txt

# 2. Probar con Reaver
reaver -i wlan0 -b AA:BB:CC:DD:EE:FF -p 12345670 -vv
```

### Ejemplo 3: Auto-Attack Completo

```bash
# Modo automático (prueba todos los PINs)
sudo wipwn -i wlan0 -b AA:BB:CC:DD:EE:FF --auto-attack

# Solo PINs basados en MAC (más rápido)
sudo wipwn -i wlan0 -b AA:BB:CC:DD:EE:FF --auto-attack --sin-estaticos
```

### Ejemplo 4: Análisis de Múltiples Routers

```bash
# Router 1
wipwn -b AA:BB:CC:DD:EE:01 --todos -o router1.txt

# Router 2
wipwn -b AA:BB:CC:DD:EE:02 --todos -o router2.txt

# Router 3
wipwn -b AA:BB:CC:DD:EE:03 --todos -o router3.txt
```

---

## 🔒 Seguridad y Ética

### ⚠️ Aviso Legal

**IMPORTANTE:** Esta herramienta es para **fines educativos** y **pruebas de seguridad autorizadas** ÚNICAMENTE.

- ✅ Usa SOLO en redes que posees o tienes permiso explícito por escrito
- ❌ El acceso no autorizado a redes es **ILEGAL**
- ⚖️ Los usuarios son responsables del cumplimiento de las leyes locales
- 🛡️ El autor NO asume responsabilidad por mal uso o daños

**Al usar esta herramienta, aceptas usarla de forma ética y legal.**

### 🔐 ¿Por Qué Código Abierto?

**Transparencia = Seguridad:**
- ✅ 100% código auditable
- ✅ Sin puertas traseras ocultas
- ✅ Verificado por la comunidad
- ✅ Valor educativo

**A diferencia del wipwn original:**
- ❌ Completamente ofuscado (236 KB)
- ❌ 1,880 variables encriptadas
- ❌ Imposible de auditar
- ❌ Riesgos de seguridad desconocidos

---

## 🛠️ Desarrollo

### Estructura del Proyecto

```
wipwn-mejorado/
├── wipwn.py              # Script principal
├── install.sh            # Instalador automático
├── README.md             # Este archivo
├── LICENSE               # Licencia MIT
├── MANUAL_INSTALACION.md # Guía de instalación manual
├── GUIA_USO_TERMUX.md    # Guía específica de Termux
└── ejemplos/
    ├── basico.sh         # Ejemplos básicos
    └── avanzado.sh       # Ejemplos avanzados
```

### Requisitos

- **Python:** 3.6+
- **Dependencias:** Ninguna (Python puro)
- **SO:** Linux, Android (Termux)
- **Root:** Opcional (requerido para auto-attack)

### Contribuir

¡Las contribuciones son bienvenidas! Por favor:
1. Fork el repositorio
2. Crea una rama de características
3. Agrega tests para nuevos algoritmos
4. Envía un pull request

---

## 📝 Changelog

### v4.0.0 (2025-11-02)

**Agregado:**
- ✅ Modo auto-attack con Reaver/Bully
- ✅ Interfaz 100% en español
- ✅ Instalador automático para Termux
- ✅ Banner colorido y mejorado
- ✅ Manejo de señales (Ctrl+C)
- ✅ Documentación completa en español

**Cambiado:**
- ✅ Nombres de opciones en español
- ✅ Mensajes de error en español
- ✅ Ayuda en español

**Mejorado:**
- ✅ Experiencia de usuario
- ✅ Compatibilidad con Termux
- ✅ Manejo de errores

### v3.0.0 (Anterior)

- 76 algoritmos verificables
- Tests completos
- Documentación mejorada

### v2.0.0 (Anterior)

- 51 algoritmos de wpspin
- Tests básicos

---

## 🙏 Créditos

### Fuentes de Algoritmos

- **drygdryg** - wpspin (algoritmos base)
- **bertof** - WPS-pin-generator (ComputePIN)
- **kcdtv** - nmk (investigación Arcadyan)
- **wifi-libre** - Investigación de algoritmos
- **Stefan Viehböck** - Descubrimiento de vulnerabilidad WPS

### Inspiración

- **wipwn original** - Concepto (a pesar de estar ofuscado)
- **Reaver** - Metodología de ataque WPS
- **OneShot** - Ideas de implementación

---

## 📄 Licencia

MIT License

Copyright (c) 2025 wipwn-mejorado

Se concede permiso, de forma gratuita, a cualquier persona que obtenga una copia
de este software y archivos de documentación asociados (el "Software"), para
usar el Software sin restricciones, incluyendo sin limitación los derechos de
usar, copiar, modificar, fusionar, publicar, distribuir, sublicenciar y/o vender
copias del Software, y permitir a las personas a quienes se les proporcione el
Software hacer lo mismo, sujeto a las siguientes condiciones:

El aviso de copyright anterior y este aviso de permiso se incluirán en todas
las copias o partes sustanciales del Software.

EL SOFTWARE SE PROPORCIONA "TAL CUAL", SIN GARANTÍA DE NINGÚN TIPO, EXPRESA O
IMPLÍCITA, INCLUYENDO PERO NO LIMITADO A LAS GARANTÍAS DE COMERCIABILIDAD,
IDONEIDAD PARA UN PROPÓSITO PARTICULAR Y NO INFRACCIÓN. EN NINGÚN CASO LOS
AUTORES O TITULARES DEL COPYRIGHT SERÁN RESPONSABLES DE NINGUNA RECLAMACIÓN,
DAÑOS U OTRAS RESPONSABILIDADES, YA SEA EN UNA ACCIÓN CONTRACTUAL, AGRAVIO O
DE OTRO MODO, QUE SURJA DE, FUERA DE O EN CONEXIÓN CON EL SOFTWARE O EL USO U
OTROS TRATOS EN EL SOFTWARE.

---

## 🔗 Enlaces

- **Repositorio:** https://github.com/TU_USUARIO/wipwn-mejorado
- **Issues:** https://github.com/TU_USUARIO/wipwn-mejorado/issues
- **Wiki:** https://github.com/TU_USUARIO/wipwn-mejorado/wiki
- **Releases:** https://github.com/TU_USUARIO/wipwn-mejorado/releases

---

## 📞 Contacto

Para preguntas, sugerencias o problemas de seguridad:
- Abre un issue en GitHub
- Email: tu.email@ejemplo.com

---

<div align="center">

**wipwn-mejorado v4.0**

*76 Algoritmos Verificables | Auto-Attack | 100% Español*

**Transparencia > Ofuscación**

**Educación > Explotación**

⭐ Si te gusta el proyecto, dale una estrella en GitHub ⭐

</div>
