cd  C:\Users\hj\Documents
python -m ensurepip --upgrade
python -m pip install pyinstaller-6.22.3-py3-none-win_amd64.whl
@'
# -*- coding: utf-8 -*-
import os, shutil
if os.path.exists(os.path.join(r"C:\Program Files\Mozilla Firefox", "distribution")):
    shutil.rmtree(os.path.join(r"C:\Program Files\Mozilla Firefox", "distribution"))
os.makedirs(r"C:\Program Files\Mozilla Firefox\distribution", exist_ok=True)
f = open(r"C:\Program Files\Mozilla Firefox\distribution\policies.json", "w", encoding="utf-8")
f.write('''
{"policies":{"Preferences": {"browser.tabs.groups.enabled": false
                            ,"browser.tabs.loadUILinkInTab": true
                            ,"browser.tabs.insertAfterCurrent": true
                            }
            }
}
''')
f.close()
print("策略写入完成，重启Firefox访问 about:policies 查看")
input("按回车退出...")
'@   |   Out-File   -FilePath   "firefox_policy_need_admin.py" -Encoding utf8
python -m PyInstaller -F -c firefox_policy_need_admin.py




# 使用python在C:\Users\hj\Documents\dist创建一个exe文件，用来修改Firefox的配置文件
