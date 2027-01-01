<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Português

**Abra o editor do Windows no telemóvel ou computador.** Windows 10 / 11 x64 · Save Garage

[Idioma · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Emparelhar dispositivo</th><th>02 · Save Garage · pt-BR</th><th>03 · Xbox · pt-BR</th></tr>
<tr><td width="33%"><img alt="Emparelhar dispositivo" src="docs/mobile-pt.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-pt-BR.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-pt-BR.png"></td></tr></table>

[Arcae · Português → Save Garage 1.70.0 · Demo (pt-BR)](docs/showcase/README.md)

[Galeria · 中文 / Čeština](press/README.md)

<details><summary>Editor de veículos · Save Garage / NotHGM · GIF</summary>

[![Editor de veículos](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Instalação

Feche o Save Garage, faça uma cópia dos jogos guardados e reveja o script. Execute o comando numa janela normal do PowerShell.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language pt
```

## 2 · Modo de acesso

Em casa escolha 2 e o número da placa Wi-Fi ou Ethernet ativa. Fora de casa escolha 3 com Tailscale em ambos os dispositivos. A opção 5 combina as duas.

| # | Modo de acesso | Abrir |
|---|---|---|
| 1 | Só neste PC | `http://127.0.0.1:8787` |
| 2 | Rede doméstica | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | HTTPS público | `https://<DNS>:8443` |
| 5 | Rede doméstica + Tailscale | 2 + 3 |

> ⚠️ O acesso público permite controlar todo o editor. Escreva HTTPS para continuar. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN ou palavra-passe

Introduza o PIN duas vezes ou guarde a palavra-passe gerada. Escolha se pretende o início automático e as regras da firewall.

- Gerar uma palavra-passe aleatória permanente? `y` → Guarde a palavra-passe em segurança · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Iniciar ao entrar no Windows? `y` ✓ / `n` ✗
- Adicionar regras à firewall do Windows? Requer autorização do administrador. `y` ✓ / `n` ✗

![Instalação](docs/terminal-pt.png)

## 4 · Emparelhar dispositivo

Abra no telemóvel o endereço indicado. A primeira ligação inicia o editor. Mantenha o PC ativo. Inicie sessão separadamente na aplicação Xbox.

- Idioma → **Português** → PIN ou palavra-passe → **Ligar**
- Início manual → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Emparelhar dispositivo · Cookie 12 h
- 429 → Demasiadas tentativas. Aguarde 15 minutos.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Verifique a sub-rede, o IP e a firewall. Feche outras instâncias do editor. Repita a instalação para alterar o PIN.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

O HTTP local não é cifrado. Não partilhe a configuração nem os jogos guardados. Para desinstalar, feche o Arcae e remova os atalhos, as regras e a pasta Arcae. Mantenha os dados do SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Versão modificada não oficial

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Apoiar o projeto original](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
