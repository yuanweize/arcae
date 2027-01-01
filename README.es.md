<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Español

**Abre el editor de Windows desde tu móvil u ordenador.** Windows 10 / 11 x64 · Save Garage

[Idioma · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Vincular dispositivo</th><th>02 · Save Garage · es</th><th>03 · Xbox · es</th></tr>
<tr><td width="33%"><img alt="Vincular dispositivo" src="docs/mobile-es.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-es.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-es.png"></td></tr></table>

[Arcae · Español → Save Garage 1.70.0 · Demo (es)](docs/showcase/README.md)

[Galería · 中文 / Čeština](press/README.md)

<details><summary>Editor de vehículos · Save Garage / NotHGM · GIF</summary>

[![Editor de vehículos](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Instalación

Cierra Save Garage, haz una copia de las partidas y revisa el script. Ejecuta el comando en PowerShell sin permisos de administrador.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language es
```

## 2 · Modo de acceso

En casa elige 2 y el número del adaptador Wi-Fi o Ethernet activo. Fuera de casa elige 3 con Tailscale en ambos dispositivos. El 5 combina los dos modos.

| # | Modo de acceso | Abrir |
|---|---|---|
| 1 | Solo este equipo | `http://127.0.0.1:8787` |
| 2 | Red doméstica | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | HTTPS público | `https://<DNS>:8443` |
| 5 | Red doméstica + Tailscale | 2 + 3 |

> ⚠️ El acceso público permite controlar todo el editor. Escribe HTTPS para continuar. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN o contraseña

Introduce dos veces el PIN o guarda la contraseña generada. Elige si quieres el inicio automático y las reglas del cortafuegos.

- ¿Generar una contraseña fija aleatoria? `y` → Guarda esta contraseña en un lugar seguro · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- ¿Iniciar al entrar en Windows? `y` ✓ / `n` ✗
- ¿Añadir reglas al cortafuegos de Windows? Requiere permiso de administrador. `y` ✓ / `n` ✗

![Instalación](docs/terminal-es.png)

## 4 · Vincular dispositivo

Abre la dirección indicada en el navegador del móvil. La primera conexión inicia el editor. Evita que el PC se suspenda. Inicia sesión aparte en la aplicación Xbox.

- Idioma → **Español** → PIN o contraseña → **Conectar**
- Inicio manual → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Vincular dispositivo · Cookie 12 h
- 429 → Demasiados intentos. Espera 15 minutos.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Comprueba la subred, la IP y el cortafuegos. Cierra otros editores. Para cambiar el PIN, repite la instalación.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

El HTTP local no está cifrado. No compartas la configuración ni las partidas. Para desinstalar, cierra Arcae y elimina sus accesos directos, reglas y carpeta. Conserva los datos de SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Versión modificada no oficial

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Apoyar al proyecto original](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
