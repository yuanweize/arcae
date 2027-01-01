# Arcae for Windows x64. Run in a normal PowerShell console.
[CmdletBinding()]
param([string]$Root = "$env:LOCALAPPDATA\Arcae", [switch]$StageOnly, [string]$Language, [switch]$Preview)
$ErrorActionPreference = 'Stop'
# Generated from web/messages.txt. Keep this script ASCII-safe for Windows PowerShell.
$catalog = @'
{
  "en": {
    "name": "English",
    "setup": "Installation",
    "check": "Checking files",
    "firewall": "Add Windows Firewall rules? Administrator approval required.",
    "open": "Open",
    "manual": "Manual start"
  },
  "zh-CN": {
    "name": "\u7b80\u4f53\u4e2d\u6587",
    "setup": "\u5b89\u88c5",
    "check": "\u6b63\u5728\u6821\u9a8c\u6587\u4ef6",
    "firewall": "\u6dfb\u52a0 Windows \u9632\u706b\u5899\u89c4\u5219\uff1f\u9700\u8981\u7ba1\u7406\u5458\u786e\u8ba4\u3002",
    "open": "\u6253\u5f00",
    "manual": "\u624b\u52a8\u542f\u52a8",
    "e12": "GitHub \u63a5\u53e3\u6682\u65f6\u4e0d\u53ef\u7528\uff0c\u6539\u7528\u5df2\u6821\u9a8c\u7684\u5b98\u65b9\u7248 Save Garage v1.70.0\u3002",
    "e0": "\u9700\u8981 Windows 10 \u6216 11 x64\u3002",
    "e1": "\u8bf7\u4f7f\u7528\u5b8c\u6574\u5b89\u88c5\u8def\u5f84\u3002",
    "e2": "\u7f3a\u5c11\u6709\u6548\u7684 SHA-256 \u6821\u9a8c\u503c\uff0c\u5df2\u505c\u6b62\u4e0b\u8f7d\u3002",
    "e3": "\u6587\u4ef6\u6821\u9a8c\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d\u3002",
    "e4": "\u5b89\u88c5\u4e0d\u5b8c\u6574\u3002\u8bf7\u5148\u5907\u4efd\u5e76\u91cd\u547d\u540d engine \u6587\u4ef6\u5939\u3002",
    "e5": "\u65e0\u6cd5\u8bc6\u522b\u4e0a\u6e38\u5b89\u88c5\u5305\u3002",
    "e6": "\u8bf7\u5148\u4fdd\u5b58\u8fdb\u5ea6\u5e76\u9000\u51fa Save Garage\uff0c\u786e\u8ba4\u7aef\u53e3 7283 \u672a\u88ab\u5360\u7528\u3002",
    "e7": "\u5df2\u53d6\u6d88\u5b89\u88c5\u6216\u5b89\u88c5\u5931\u8d25\u3002",
    "e8": "\u5df2\u6709\u5176\u4ed6\u5b89\u88c5\u7684\u542f\u52a8\u5feb\u6377\u65b9\u5f0f\uff0c\u8bf7\u5148\u68c0\u67e5 shell:startup\u3002",
    "e9": "\u8bf7\u68c0\u67e5 Windows \u9632\u706b\u5899\u8bbe\u7f6e\u3002",
    "e10": "\u542f\u52a8\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5 gateway.log \u548c Windows Script Host \u8bbe\u7f6e\u3002",
    "e11": "\u53ea\u5141\u8bb8\u6240\u9009\u7a0b\u5e8f\u3001\u5730\u5740\u548c\u7aef\u53e3\u901a\u8fc7\u9632\u706b\u5899\u3002\u5207\u6362\u6a21\u5f0f\u540e\u8bf7\u6e05\u7406\u65e7\u89c4\u5219\u3002"
  },
  "zh-TW": {
    "name": "\u7e41\u9ad4\u4e2d\u6587",
    "setup": "\u5b89\u88dd",
    "check": "\u6b63\u5728\u9a57\u8b49\u6a94\u6848",
    "firewall": "\u65b0\u589e Windows \u9632\u706b\u7246\u898f\u5247\uff1f\u9700\u8981\u7cfb\u7d71\u7ba1\u7406\u54e1\u78ba\u8a8d\u3002",
    "open": "\u958b\u555f",
    "manual": "\u624b\u52d5\u555f\u52d5",
    "e12": "GitHub \u66ab\u6642\u7121\u6cd5\u67e5\u8a62\uff0c\u6539\u7528\u5df2\u9a57\u8b49\u7684\u5b98\u65b9\u7248 Save Garage v1.70.0\u3002",
    "e0": "\u9700\u8981 Windows 10 \u6216 11 x64\u3002",
    "e1": "\u8acb\u4f7f\u7528\u5b8c\u6574\u5b89\u88dd\u8def\u5f91\u3002",
    "e2": "\u7f3a\u5c11\u6709\u6548\u7684 SHA-256 \u6821\u9a57\u503c\u3002",
    "e3": "\u6a94\u6848\u9a57\u8b49\u5931\u6557\uff0c\u8acb\u91cd\u65b0\u4e0b\u8f09\u3002",
    "e4": "\u5b89\u88dd\u4e0d\u5b8c\u6574\u3002\u8acb\u5099\u4efd\u4e26\u91cd\u65b0\u547d\u540d engine \u8cc7\u6599\u593e\u3002",
    "e5": "\u7121\u6cd5\u8b58\u5225\u4e0a\u6e38\u5b89\u88dd\u5957\u4ef6\u3002",
    "e6": "\u8acb\u5148\u5132\u5b58\u9032\u5ea6\u4e26\u7d50\u675f Save Garage\uff0c\u78ba\u8a8d\u9023\u63a5\u57e0 7283 \u672a\u88ab\u4f7f\u7528\u3002",
    "e7": "\u5b89\u88dd\u5df2\u53d6\u6d88\u6216\u5931\u6557\u3002",
    "e8": "\u5df2\u6709\u5176\u4ed6\u5b89\u88dd\u7684\u555f\u52d5\u6377\u5f91\uff0c\u8acb\u5148\u6aa2\u67e5 shell:startup\u3002",
    "e9": "\u8acb\u6aa2\u67e5 Windows \u9632\u706b\u7246\u8a2d\u5b9a\u3002",
    "e10": "\u555f\u52d5\u5931\u6557\uff0c\u8acb\u6aa2\u67e5 gateway.log \u548c Windows Script Host\u3002",
    "e11": "\u53ea\u5141\u8a31\u6240\u9078\u7a0b\u5f0f\u3001\u4f4d\u5740\u548c\u9023\u63a5\u57e0\u901a\u904e\u9632\u706b\u7246\u3002\u5207\u63db\u6a21\u5f0f\u5f8c\u8acb\u6e05\u7406\u820a\u898f\u5247\u3002"
  },
  "cs": {
    "name": "\u010ce\u0161tina",
    "setup": "Instalace",
    "check": "Kontrola soubor\u016f",
    "firewall": "P\u0159idat pravidla br\u00e1ny firewall? Je nutn\u00e9 schv\u00e1len\u00ed spr\u00e1vce.",
    "open": "Otev\u0159\u00edt",
    "manual": "Ru\u010dn\u00ed spu\u0161t\u011bn\u00ed"
  },
  "de": {
    "name": "Deutsch",
    "setup": "Installation",
    "check": "Dateien werden gepr\u00fcft",
    "firewall": "Windows-Firewallregeln hinzuf\u00fcgen? Administratorrechte erforderlich.",
    "open": "\u00d6ffnen",
    "manual": "Manueller Start"
  },
  "fr": {
    "name": "Fran\u00e7ais",
    "setup": "Installation",
    "check": "V\u00e9rification des fichiers",
    "firewall": "Ajouter des r\u00e8gles au pare-feu Windows ? Autorisation administrateur requise.",
    "open": "Ouvrir",
    "manual": "D\u00e9marrage manuel"
  },
  "es": {
    "name": "Espa\u00f1ol",
    "setup": "Instalaci\u00f3n",
    "check": "Verificando archivos",
    "firewall": "\u00bfA\u00f1adir reglas al cortafuegos de Windows? Requiere permiso de administrador.",
    "open": "Abrir",
    "manual": "Inicio manual"
  },
  "it": {
    "name": "Italiano",
    "setup": "Installazione",
    "check": "Verifica dei file",
    "firewall": "Aggiungere regole a Windows Firewall? Serve l\u2019autorizzazione di un amministratore.",
    "open": "Apri",
    "manual": "Avvio manuale"
  },
  "pt": {
    "name": "Portugu\u00eas",
    "setup": "Instala\u00e7\u00e3o",
    "check": "A verificar ficheiros",
    "firewall": "Adicionar regras \u00e0 firewall do Windows? Requer autoriza\u00e7\u00e3o do administrador.",
    "open": "Abrir",
    "manual": "In\u00edcio manual"
  },
  "nl": {
    "name": "Nederlands",
    "setup": "Installatie",
    "check": "Bestanden controleren",
    "firewall": "Windows Firewall-regels toevoegen? Beheerdersrechten vereist.",
    "open": "Openen",
    "manual": "Handmatig starten"
  },
  "pl": {
    "name": "Polski",
    "setup": "Instalacja",
    "check": "Sprawdzanie plik\u00f3w",
    "firewall": "Doda\u0107 regu\u0142y zapory Windows? Wymagana zgoda administratora.",
    "open": "Otw\u00f3rz",
    "manual": "Start r\u0119czny"
  },
  "ru": {
    "name": "\u0420\u0443\u0441\u0441\u043a\u0438\u0439",
    "setup": "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430",
    "check": "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432",
    "firewall": "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u0431\u0440\u0430\u043d\u0434\u043c\u0430\u0443\u044d\u0440\u0430 Windows? \u041d\u0443\u0436\u043d\u044b \u043f\u0440\u0430\u0432\u0430 \u0430\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0442\u043e\u0440\u0430.",
    "open": "\u041e\u0442\u043a\u0440\u044b\u0442\u044c",
    "manual": "\u0420\u0443\u0447\u043d\u043e\u0439 \u0437\u0430\u043f\u0443\u0441\u043a"
  },
  "uk": {
    "name": "\u0423\u043a\u0440\u0430\u0457\u043d\u0441\u044c\u043a\u0430",
    "setup": "\u0412\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044f",
    "check": "\u041f\u0435\u0440\u0435\u0432\u0456\u0440\u043a\u0430 \u0444\u0430\u0439\u043b\u0456\u0432",
    "firewall": "\u0414\u043e\u0434\u0430\u0442\u0438 \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u0431\u0440\u0430\u043d\u0434\u043c\u0430\u0443\u0435\u0440\u0430 Windows? \u041f\u043e\u0442\u0440\u0456\u0431\u043d\u0430 \u0437\u0433\u043e\u0434\u0430 \u0430\u0434\u043c\u0456\u043d\u0456\u0441\u0442\u0440\u0430\u0442\u043e\u0440\u0430.",
    "open": "\u0412\u0456\u0434\u043a\u0440\u0438\u0442\u0438",
    "manual": "\u0420\u0443\u0447\u043d\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a"
  },
  "tr": {
    "name": "T\u00fcrk\u00e7e",
    "setup": "Kurulum",
    "check": "Dosyalar do\u011frulan\u0131yor",
    "firewall": "G\u00fcvenlik duvar\u0131 kurallar\u0131 eklensin mi? Y\u00f6netici izni gerekir.",
    "open": "A\u00e7",
    "manual": "Elle ba\u015flatma"
  },
  "sv": {
    "name": "Svenska",
    "setup": "Installation",
    "check": "Kontrollerar filer",
    "firewall": "L\u00e4gg till brandv\u00e4ggsregler? Kr\u00e4ver administrat\u00f6rsgodk\u00e4nnande.",
    "open": "\u00d6ppna",
    "manual": "Manuell start"
  },
  "da": {
    "name": "Dansk",
    "setup": "Installation",
    "check": "Kontrollerer filer",
    "firewall": "Tilf\u00f8j firewallregler? Kr\u00e6ver administratorgodkendelse.",
    "open": "\u00c5bn",
    "manual": "Manuel start"
  },
  "nb": {
    "name": "Norsk bokm\u00e5l",
    "setup": "Installasjon",
    "check": "Kontrollerer filer",
    "firewall": "Legg til brannmurregler? Krever administratorgodkjenning.",
    "open": "\u00c5pne",
    "manual": "Manuell start"
  },
  "fi": {
    "name": "Suomi",
    "setup": "Asennus",
    "check": "Tarkistetaan tiedostoja",
    "firewall": "Lis\u00e4t\u00e4\u00e4nk\u00f6 palomuuris\u00e4\u00e4nn\u00f6t? Vaatii j\u00e4rjestelm\u00e4nvalvojan luvan.",
    "open": "Avaa",
    "manual": "Manuaalinen k\u00e4ynnistys"
  },
  "ro": {
    "name": "Rom\u00e2n\u0103",
    "setup": "Instalare",
    "check": "Se verific\u0103 fi\u0219ierele",
    "firewall": "Adaugi reguli de firewall? Este necesar\u0103 aprobarea administratorului.",
    "open": "Deschide",
    "manual": "Pornire manual\u0103"
  },
  "hu": {
    "name": "Magyar",
    "setup": "Telep\u00edt\u00e9s",
    "check": "F\u00e1jlok ellen\u0151rz\u00e9se",
    "firewall": "T\u0171zfalszab\u00e1lyok hozz\u00e1ad\u00e1sa? Rendszergazdai j\u00f3v\u00e1hagy\u00e1s sz\u00fcks\u00e9ges.",
    "open": "Megnyit\u00e1s",
    "manual": "K\u00e9zi ind\u00edt\u00e1s"
  },
  "el": {
    "name": "\u0395\u03bb\u03bb\u03b7\u03bd\u03b9\u03ba\u03ac",
    "setup": "\u0395\u03b3\u03ba\u03b1\u03c4\u03ac\u03c3\u03c4\u03b1\u03c3\u03b7",
    "check": "\u0388\u03bb\u03b5\u03b3\u03c7\u03bf\u03c2 \u03b1\u03c1\u03c7\u03b5\u03af\u03c9\u03bd",
    "firewall": "\u03a0\u03c1\u03bf\u03c3\u03b8\u03ae\u03ba\u03b7 \u03ba\u03b1\u03bd\u03cc\u03bd\u03c9\u03bd \u03c4\u03b5\u03af\u03c7\u03bf\u03c5\u03c2 \u03c0\u03c1\u03bf\u03c3\u03c4\u03b1\u03c3\u03af\u03b1\u03c2; \u0391\u03c0\u03b1\u03b9\u03c4\u03b5\u03af\u03c4\u03b1\u03b9 \u03ad\u03b3\u03ba\u03c1\u03b9\u03c3\u03b7 \u03b4\u03b9\u03b1\u03c7\u03b5\u03b9\u03c1\u03b9\u03c3\u03c4\u03ae.",
    "open": "\u0386\u03bd\u03bf\u03b9\u03b3\u03bc\u03b1",
    "manual": "\u039c\u03b7 \u03b1\u03c5\u03c4\u03cc\u03bc\u03b1\u03c4\u03b7 \u03b5\u03ba\u03ba\u03af\u03bd\u03b7\u03c3\u03b7"
  },
  "sk": {
    "name": "Sloven\u010dina",
    "setup": "In\u0161tal\u00e1cia",
    "check": "Kontrola s\u00faborov",
    "firewall": "Prida\u0165 pravidl\u00e1 br\u00e1ny firewall? Vy\u017eaduje sa s\u00fahlas spr\u00e1vcu.",
    "open": "Otvori\u0165",
    "manual": "Ru\u010dn\u00e9 spustenie"
  },
  "bg": {
    "name": "\u0411\u044a\u043b\u0433\u0430\u0440\u0441\u043a\u0438",
    "setup": "\u0418\u043d\u0441\u0442\u0430\u043b\u0438\u0440\u0430\u043d\u0435",
    "check": "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043d\u0430 \u0444\u0430\u0439\u043b\u043e\u0432\u0435\u0442\u0435",
    "firewall": "\u0414\u043e\u0431\u0430\u0432\u044f\u043d\u0435 \u043d\u0430 \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u0437\u0430 \u0437\u0430\u0449\u0438\u0442\u043d\u0430\u0442\u0430 \u0441\u0442\u0435\u043d\u0430? \u0418\u0437\u0438\u0441\u043a\u0432\u0430 \u0430\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0442\u043e\u0440.",
    "open": "\u041e\u0442\u0432\u043e\u0440\u0438",
    "manual": "\u0420\u044a\u0447\u0435\u043d \u0441\u0442\u0430\u0440\u0442"
  },
  "hr": {
    "name": "Hrvatski",
    "setup": "Instalacija",
    "check": "Provjera datoteka",
    "firewall": "Dodati pravila vatrozida? Potrebna je dozvola administratora.",
    "open": "Otvori",
    "manual": "Ru\u010dno pokretanje"
  },
  "sr": {
    "name": "\u0421\u0440\u043f\u0441\u043a\u0438",
    "setup": "\u0418\u043d\u0441\u0442\u0430\u043b\u0430\u0446\u0438\u0458\u0430",
    "check": "\u041f\u0440\u043e\u0432\u0435\u0440\u0430 \u0434\u0430\u0442\u043e\u0442\u0435\u043a\u0430",
    "firewall": "\u0414\u043e\u0434\u0430\u0442\u0438 \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u0437\u0430\u0448\u0442\u0438\u0442\u043d\u043e\u0433 \u0437\u0438\u0434\u0430? \u041f\u043e\u0442\u0440\u0435\u0431\u043d\u0430 \u0458\u0435 \u0434\u043e\u0437\u0432\u043e\u043b\u0430 \u0430\u0434\u043c\u0438\u043d\u0438\u0441\u0442\u0440\u0430\u0442\u043e\u0440\u0430.",
    "open": "\u041e\u0442\u0432\u043e\u0440\u0438",
    "manual": "\u0420\u0443\u0447\u043d\u043e \u043f\u043e\u043a\u0440\u0435\u0442\u0430\u045a\u0435"
  },
  "sl": {
    "name": "Sloven\u0161\u010dina",
    "setup": "Namestitev",
    "check": "Preverjanje datotek",
    "firewall": "Dodaj pravila po\u017earnega zidu? Potrebna je odobritev skrbnika.",
    "open": "Odpri",
    "manual": "Ro\u010dni zagon"
  },
  "et": {
    "name": "Eesti",
    "setup": "Paigaldus",
    "check": "Failide kontroll",
    "firewall": "Lisa tulem\u00fc\u00fcrireeglid? Vajalik on administraatori n\u00f5usolek.",
    "open": "Ava",
    "manual": "K\u00e4sitsi k\u00e4ivitamine"
  },
  "lv": {
    "name": "Latvie\u0161u",
    "setup": "Instal\u0113\u0161ana",
    "check": "Failu p\u0101rbaude",
    "firewall": "Pievienot ugunsm\u016bra k\u0101rtulas? Vajadz\u012bga administratora at\u013cauja.",
    "open": "Atv\u0113rt",
    "manual": "Manu\u0101la palai\u0161ana"
  },
  "lt": {
    "name": "Lietuvi\u0173",
    "setup": "Diegimas",
    "check": "Tikrinami failai",
    "firewall": "Prid\u0117ti u\u017ekardos taisykles? Reikia administratoriaus leidimo.",
    "open": "Atverti",
    "manual": "Rankinis paleidimas"
  },
  "ca": {
    "name": "Catal\u00e0",
    "setup": "Instal\u00b7laci\u00f3",
    "check": "Verificaci\u00f3 dels fitxers",
    "firewall": "Afegir regles al tallafoc? Cal perm\u00eds d\u2019administrador.",
    "open": "Obre",
    "manual": "Inici manual"
  }
}
'@ | ConvertFrom-Json
$codes = @($catalog.PSObject.Properties.Name)
$default = (Get-UICulture).Name
if ($default -match '^zh-(TW|HK|MO|Hant)') { $default='zh-TW' }
elseif ($default -like 'zh*') { $default='zh-CN' }
elseif ($default -like 'no*' -or $default -like 'nn*') { $default='nb' }
else { $default = $default.Split('-')[0] }
if ($default -notin $codes) { $default='en' }
if ($Language -eq 'zh') { $Language='zh-CN' }
if ($Language -and $Language -notin $codes) { throw "Language: $($codes -join ', ')" }
if (!$Language -and !$StageOnly) {
    Write-Host "ARCAE   /   Language   /   $($catalog.'zh-CN'.name)"
    for ($i=0; $i -lt $codes.Count; $i+=2) {
        $row = for ($j=$i; $j -lt [Math]::Min($i+2,$codes.Count); $j++) {
            '{0,2}  {1,-8} {2,-19}' -f ($j+1),$codes[$j],$catalog.($codes[$j]).name
        }
        Write-Host ($row -join ' ')
    }
    do {
        $answer = (Read-Host "Language [$default]").Trim()
        if (!$answer) { $Language=$default }
        elseif ($answer -in $codes) { $Language=$answer }
        elseif ($answer -match '^\d{1,2}$' -and [int]$answer -ge 1 -and [int]$answer -le $codes.Count) { $Language=$codes[([int]$answer-1)] }
    } until ($Language)
}
if (!$Language) { $Language=$default }
$Language = @($codes | Where-Object { $_ -eq $Language })[0]
$ui = $catalog.$Language
function Message([string]$key,[string]$fallback) {
    if ($ui.$key) { return $ui.$key }
    return $fallback
}
Write-Host "Arcae | $($ui.setup) | $($ui.name)"
if ($Preview) { return }
if ($env:OS -ne 'Windows_NT' -or ![Environment]::Is64BitOperatingSystem) { throw (Message e0 'Windows x64 required') }
if (-not [IO.Path]::IsPathRooted($Root)) { throw (Message e1 'Use an absolute installation path') }
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
$version = 'v0.2.1'
$expected = '8bd191b4b0778d623c44580659a9773d7c91d3f2e0663a167f181155517a6178'
New-Item -ItemType Directory -Force -Path $Root | Out-Null
$Root = (Get-Item -LiteralPath $Root).FullName
$exe = Join-Path $Root "arcae-$version.exe"
$launcher = Join-Path $Root 'Start Arcae.lnk'
$startup = Join-Path ([Environment]::GetFolderPath('Startup')) 'Arcae.lnk'
function Receive-CheckedFile($Url,$File,$Sha) {
    if ($Sha -notmatch '^[0-9a-f]{64}$') { throw (Message e2 'No valid SHA-256 digest') }
    if ((Test-Path -LiteralPath $File) -and (Get-FileHash -LiteralPath $File).Hash -eq $Sha) { return }
    $tmp = "$File.$([guid]::NewGuid()).download"
    try {
        Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $tmp
        if ((Get-FileHash -LiteralPath $tmp).Hash -ne $Sha) { throw (Message e3 'SHA-256 mismatch') }
        Move-Item -LiteralPath $tmp -Destination $File -Force
    } finally { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp } }
}
Write-Host "Arcae $version | $($ui.check) ..."
Receive-CheckedFile "https://github.com/yuanweize/arcae/releases/download/$version/arcae-win-x64.exe" $exe $expected
Receive-CheckedFile "https://github.com/yuanweize/arcae/releases/download/$version/favicon.ico" "$Root\arcae.ico" "307520ab5778f49b0e35b7f578d8cef210fdfb01926c3f9ab96080bf77fcf7e3"
$app = Join-Path $Root 'engine\SaveGarage\app'
if (!(Test-Path "$app\engine\main.py") -or !(Test-Path "$app\python\python.exe")) {
    if (Test-Path "$Root\engine") { throw (Message e4 'Incomplete installation. Preserve and rename the engine directory first.') }
    try {
        $release = Invoke-RestMethod 'https://api.github.com/repos/NotHGM/save-garage/releases/latest' -TimeoutSec 20 -ErrorAction Stop
    } catch {
        $status = [int]$_.Exception.Response.StatusCode
        if ($status -notin @(403,429,500,502,503,504)) { throw }
        Write-Warning (Message e12 'GitHub API unavailable. Using the verified official Save Garage v1.70.0 archive.')
        $release = [pscustomobject]@{assets=@([pscustomobject]@{
            name='SaveGarage-1.70.0-windows-x64.zip'
            browser_download_url='https://github.com/NotHGM/save-garage/releases/download/v1.70.0/SaveGarage-1.70.0-windows-x64.zip'
            digest='sha256:30f343221b695fbf676b62ca8dff2637530105797ea67db0b10d7cbc3a6692bf'
        })}
    }
    $asset = @($release.assets | Where-Object { $_.name -match '^SaveGarage-[0-9.]+-windows-x64\.zip$' })
    if ($asset.Count -ne 1 -or $asset[0].browser_download_url -notlike 'https://github.com/NotHGM/save-garage/releases/download/*') { throw (Message e5 'Unknown upstream package') }
    Write-Host "Save Garage | $($asset[0].name)"
    $zip = Join-Path $Root $asset[0].name
    Receive-CheckedFile $asset[0].browser_download_url $zip ($asset[0].digest -replace '^sha256:','')
    $stage = Join-Path $Root ([guid]::NewGuid().ToString())
    Expand-Archive -LiteralPath $zip -DestinationPath $stage
    foreach ($item in 'engine\main.py','python\python.exe','NOTICE','LICENSE') {
        if (!(Test-Path "$stage\SaveGarage\app\$item")) { throw ((Message e5 "Unknown package") + " / $item") }
    }
    Move-Item -LiteralPath $stage -Destination "$Root\engine"
    Remove-Item -LiteralPath $zip
}
if ($StageOnly) { Write-Host "OK | $Root"; return }
if (Get-NetTCPConnection -LocalPort 7283 -State Listen -ErrorAction SilentlyContinue) { throw (Message e6 'Close your active Save Garage session and quit its engine before setup.') }
Push-Location $Root
try {
    & $exe setup $app $Language
    if ($LASTEXITCODE -ne 0) { throw (Message e7 'Setup cancelled or failed') }
    $config = Get-Content config.json -Raw -Encoding UTF8 | ConvertFrom-Json
    Get-Process -Name 'arcae-v*' -ErrorAction SilentlyContinue | Where-Object {
        $_.Path -and (Split-Path $_.Path -Parent) -eq $Root
    } | Stop-Process
    $shell = New-Object -ComObject WScript.Shell
    $shortcut = $shell.CreateShortcut($launcher)
    $shortcut.TargetPath = "$env:SystemRoot\System32\wscript.exe"
    $shortcut.WorkingDirectory = $Root
    $shortcut.Arguments = '//B //Nologo "' + $Root + '\start.js"'
    $shortcut.IconLocation = "$Root\arcae.ico,0"
    $shortcut.Save()
    $scriptText = 'var s=new ActiveXObject("WScript.Shell");s.CurrentDirectory=new ActiveXObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName);s.Run(''".\\arcae-' + $version + '.exe"'',0,false);'
    Set-Content -LiteralPath "$Root\start.js" -Value $scriptText -Encoding ASCII
    if (Test-Path $startup) {
        if ($shell.CreateShortcut($startup).Arguments -notlike "*$Root\start.js*") { throw (Message e8 'Startup shortcut belongs to another installation') }
        Remove-Item -LiteralPath $startup
    }
    if ($config.Auto) { Copy-Item $launcher $startup }
    if ($config.Mode -ne '1' -and (Read-Host "$($ui.firewall) [y/N]") -eq 'y') {
        $rules = @()
        foreach ($binding in $config.Address.Split(',')) {
            $ip,$port = $binding.Split(':')
            if ($config.Mode -eq '4') { $local='Any'; $remote='Any' }
            elseif ($ip -match '^100\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7])\.') { $local=$ip; $remote='100.64.0.0/10' }
            else { $local=$ip; $remote='LocalSubnet' }
            $rules += "New-NetFirewallRule -DisplayName 'Arcae $version $ip' -Direction Inbound -Protocol TCP -Action Allow -Program '$($exe.Replace("'","''"))' -LocalAddress '$local' -RemoteAddress '$remote' -LocalPort $port -Profile Any -ErrorAction Stop"
        }
        $code = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes(($rules -join [Environment]::NewLine)))
        $process = Start-Process powershell.exe -ArgumentList "-NoProfile -EncodedCommand $code" -Verb RunAs -Wait -PassThru
        if ($process.ExitCode) { Write-Warning (Message e9 'Check Windows Firewall settings.') }
    }
    Start-Process -FilePath $launcher
    Start-Sleep -Seconds 2
    $running = Get-Process -Name "arcae-$version" -ErrorAction SilentlyContinue | Where-Object Path -eq $exe
    if (!$running) { throw (Message e10 'Launch failed. Check gateway.log and Windows Script Host availability.') }
    $listeners = @(Get-NetTCPConnection -State Listen -OwningProcess $running.Id -ErrorAction SilentlyContinue)
    foreach ($address in $config.Address.Split(',')) {
        if (!($listeners | Where-Object { "$($_.LocalAddress):$($_.LocalPort)" -eq $address })) {
            Write-Warning "$address / gateway.log / ipconfig"
            continue
        }
        $url = if ($config.Mode -eq '4') { "https://$($config.Host)/" } else { "http://$address/" }
        Write-Host "$($ui.open)  $url"
    }
    Write-Host "$($ui.manual)  $launcher"
    if ($config.Mode -ne '1') { Write-Host (Message e11 'Check Windows Firewall. Allow only the selected app, addresses and port. See the networking guide.') }
} finally { Pop-Location }
