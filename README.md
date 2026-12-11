# PortableDev

Windows 10/11 可攜式 C++ / Python 開發環境，不需要安裝、也不寫入登錄檔。

| 工具 | 版本 |
|---|---|
| g++ (WinLibs, UCRT) + gdb + make | 13.3.0 |
| Python (python-build-standalone) | 3.9.18 |
| VS Code (Portable Mode) | 1.149.0 |

## 下載

* **git**：`git clone https://github.com/yooyoo888/PortableDev.git D:\PortableDev` (見下方「學生使用方式」)
* **Google Drive**：https://drive.google.com/drive/folders/1ChvTc1-falxnid6hLQgQ6kFbwreCcF_y?usp=drive_link

## 學生使用方式

```bat
git clone https://github.com/yooyoo888/PortableDev.git D:\PortableDev
```

接著雙擊 `D:\PortableDev\launch.bat`，就會完成：

1. 第一次執行時從本 repo 的 Release 下載工具 (約 660 MB)，驗證 SHA256 後解壓到 `tools\`
2. 檢查 g++、Python 和 VS Code
3. 自動安裝缺少的 VS Code 擴充套件 (C/C++、Python)
4. 啟動 VS Code，開啟 `workspace\`

之後每次都只要雙擊 `launch.bat`。

* 路徑請保持短、不要有中文或空白，例如 `D:\PortableDev`；有些工具的檔案路徑很深，Windows 路徑長度上限是 260 字元。
* 詳細步驟和第一次開啟 VS Code 會遇到的畫面，請看 [WINDOWS_SETUP.txt](WINDOWS_SETUP.txt)；各批次檔說明請看 [README.txt](README.txt)。

## 維護者：發佈 / 更新工具

`tools\` 太大 (Code.exe 單檔 238 MB，超過 GitHub 100 MB 上限)，所以不放進 git，改成 Release 附件：

1. 在 PortableDev 根目錄把 `tools\` 打包成 `PortableDev-tools.zip`，zip 裡的路徑必須以 `tools/` 開頭。
2. 在 GitHub 建立 Release，tag 設為 `setup.bat` 裡的 `TOOLS_TAG` (目前是 `tools-v1`)，附件上傳 `PortableDev-tools.zip`。
3. 更新工具時，改用新的 tag (例如 `tools-v2`)，並同時修改 `setup.bat` 裡的 `TOOLS_TAG` 和 `TOOLS_SHA256`，再 commit。

repo 必須是 public，學生才能不登入就下載 Release 附件。
