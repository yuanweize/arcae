"""Build localized operating guides and check links, IDs and commands."""
from catalog import ROOT,read
import re
all_lang=read()
gallery={'bg': ('Галерия', 'Редактор на автомобили'), 'ca': ('Galeria', 'Editor de cotxes'), 'cs': ('Galerie', 'Úpravy vozidel'), 'da': ('Galleri', 'Bilredigering'), 'de': ('Galerie', 'Fahrzeugeditor'), 'el': ('Συλλογή', 'Επεξεργασία οχημάτων'), 'en': ('Gallery', 'Car editor'), 'es': ('Galería', 'Editor de vehículos'), 'et': ('Galerii', 'Sõidukite muutmine'), 'fi': ('Galleria', 'Autojen muokkaus'), 'fr': ('Galerie', 'Éditeur de véhicules'), 'hr': ('Galerija', 'Uređivanje vozila'), 'hu': ('Galéria', 'Autószerkesztő'), 'it': ('Galleria', 'Modifica veicoli'), 'lt': ('Galerija', 'Automobilių redagavimas'), 'lv': ('Galerija', 'Auto redaktors'), 'nb': ('Galleri', 'Bilredigering'), 'nl': ('Galerij', 'Voertuigeditor'), 'pl': ('Galeria', 'Edycja pojazdów'), 'pt': ('Galeria', 'Editor de veículos'), 'ro': ('Galerie', 'Editor auto'), 'ru': ('Галерея', 'Редактор автомобилей'), 'sk': ('Galéria', 'Úprava vozidiel'), 'sl': ('Galerija', 'Urejanje vozil'), 'sr': ('Galerija', 'Уређивање возила'), 'sv': ('Galleri', 'Fordonsredigering'), 'tr': ('Galeri', 'Araç düzenleyici'), 'uk': ('Галерея', 'Редактор автомобілів'), 'zh-CN': ('实拍与宣传素材', '上游演示 · 改车漆、轮毂和外观'), 'zh-TW': ('實拍與宣傳素材', '上游示範 · 修改車漆、輪圈和外觀')}
base='& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1)))'
guides={}
for line in (ROOT/'scripts/guides.txt').read_text(encoding='utf-8').splitlines():
    code,*texts=line.split('|')
    assert len(texts)==6 and all(texts) and code not in guides,code
    guides[code]=texts
assert set(guides)==set(all_lang)-{'en','zh-CN','zh-TW'}
def doc(k):
    return 'README.md' if k=='en' else 'README.'+k+'.md'
index=['# Arcae · Languages · 语言','', 'Windows 10 / 11 x64 · PowerShell · 30 locales','','| Language / 语言 | README | PowerShell |','|---|---|---|']
for code,t in all_lang.items():
    index.append(f'| {t[0]} | [{t[19]} · {t[1]}]({doc(code)}) | `-Language {code}` |')
(ROOT/'LANGUAGES.md').write_bytes(('\n'.join(index)+'\n').encode())
for code,(before,network,secret,connect,helptext,remove) in guides.items():
    t=all_lang[code]
    shot=code
    screen='pt-BR' if code=='pt' else code
    if not (ROOT/f'docs/showcase/console-{screen}.png').exists():screen='en'
    note=' Český překlad editoru je zatím návrh pro původní projekt.' if code=='cs' else ''
    body=f"""<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · {t[0]}

**{t[2]}** Windows 10 / 11 x64 · Save Garage

[{t[28]} · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · {t[1]}</th><th>02 · Save Garage · {screen}</th><th>03 · Xbox · {screen}</th></tr>
<tr><td width="33%"><img alt="{t[1]}" src="docs/mobile-{shot}.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-{screen}.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-{screen}.png"></td></tr></table>

[Arcae · {t[0]} → Save Garage 1.70.0 · Demo ({screen})](docs/showcase/README.md){note}

[{gallery[code][0]} · 中文 / Čeština](press/README.md)

<details><summary>{gallery[code][1]} · Save Garage / NotHGM · GIF</summary>

[![{gallery[code][1]}](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · {t[19]}

{before}

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
{base} -Language {code}
```

## 2 · {t[10]}

{network}

| # | {t[10]} | {t[20]} |
|---|---|---|
| 1 | {t[11]} | `http://127.0.0.1:8787` |
| 2 | {t[12]} | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | {t[13]} | `https://<DNS>:8443` |
| 5 | {t[12]} + Tailscale | 2 + 3 |

> ⚠️ {t[24]} DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · {t[3]}

{secret}

- {t[14]} `y` → {t[17]} · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- {t[15]} `y` ✓ / `n` ✗
- {t[18]} `y` ✓ / `n` ✗

![{t[19]}](docs/terminal-{shot}.png)

## 4 · {t[1]}

{connect}

- {t[28]} → **{t[0]}** → {t[3]} → **{t[6]}**
- {t[21]} → `%LOCALAPPDATA%\\Arcae\\Start Arcae.lnk`
- 403 → {t[1]} · Cookie 12 h
- 429 → {t[8]}
- 503 → Save Garage · TCP 7283 · `gateway.log`

{helptext}

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\\Arcae\\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

{remove}

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\\Arcae`
- 💾 `%LOCALAPPDATA%\\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · {t[27]}

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [{t[25]}](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
"""
    (ROOT/doc(code)).write_bytes(body.encode())
for code in all_lang:
    p=ROOT/doc(code)
    text=p.read_text(encoding='utf-8')
    assert base in text and 'Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage)' in text,code
    if code!='en':assert base+' -Language '+code in text,code
    for target in re.findall(r'(?:\]\(|src="|href=")([^\s"\)]+)',text):
        if not target.startswith(('https://','http://','#')):
            assert (ROOT/target.split('#')[0]).exists(),(code,target)
print('Verified',len(all_lang),'guides')
