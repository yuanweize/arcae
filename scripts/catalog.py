"""Generate the single-file Windows bootstrap without depending on a console code page."""
import json
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
def read():
    result = {}
    for line in (ROOT / 'web/messages.txt').read_text(encoding='utf-8').splitlines():
        code, *labels = line.split('|')
        assert len(labels)==29 and all(labels) and code not in result, code
        result[code]=labels
    return result
def generate():
    data={}
    for code, labels in read().items():
        entry=dict(zip(('name','setup','check','firewall','open','manual'),[labels[i] for i in [0,19,22,18,20,21]]))
        if code.startswith('zh-'):
            errors=('需要 Windows 10 或 11 x64。|请使用完整安装路径。|缺少有效的 SHA-256 校验值，已停止下载。|文件校验失败，请重新下载。|安装不完整。请先备份并重命名 engine 文件夹。|无法识别上游安装包。|请先保存进度并退出 Save Garage，确认端口 7283 未被占用。|已取消安装或安装失败。|已有其他安装的启动快捷方式，请先检查 shell:startup。|请检查 Windows 防火墙设置。|启动失败，请检查 gateway.log 和 Windows Script Host 设置。|只允许所选程序、地址和端口通过防火墙。切换模式后请清理旧规则。' if code=='zh-CN' else '需要 Windows 10 或 11 x64。|請使用完整安裝路徑。|缺少有效的 SHA-256 校驗值。|檔案驗證失敗，請重新下載。|安裝不完整。請備份並重新命名 engine 資料夾。|無法識別上游安裝套件。|請先儲存進度並結束 Save Garage，確認連接埠 7283 未被使用。|安裝已取消或失敗。|已有其他安裝的啟動捷徑，請先檢查 shell:startup。|請檢查 Windows 防火牆設定。|啟動失敗，請檢查 gateway.log 和 Windows Script Host。|只允許所選程式、位址和連接埠通過防火牆。切換模式後請清理舊規則。')
            entry["e12"]="GitHub 接口暂时不可用，改用已校验的官方版 Save Garage v1.70.0。" if code=="zh-CN" else "GitHub 暫時無法查詢，改用已驗證的官方版 Save Garage v1.70.0。"
            entry.update({'e'+str(i):txt for i,txt in enumerate(errors.split('|'))})
        data[code]=entry
    template=(ROOT / 'scripts/install.template.ps1').read_text(encoding='ascii')
    (ROOT / 'install.ps1').write_bytes(template.replace('@@CATALOG@@',json.dumps(data,ensure_ascii=True,indent=2)).encode('ascii'))
if __name__=='__main__':generate()
