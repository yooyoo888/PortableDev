PortableDev 可攜式開發工具包 (Windows x64, Windows 10/11)
==========================================================

內容
----
  tools\mingw64   GCC / g++ 13.3.0 (WinLibs, POSIX threads, SEH, UCRT)
                  含 gdb、mingw32-make
  tools\python    Python 3.9.18 (python-build-standalone 20240107, x86_64)
                  內含 pip 23.3.2、setuptools
  tools\vscode    VS Code 1.149.0 (zip 版，已建立 data\ 資料夾 = Portable Mode)
  workspace\      範例專案 (hello.cpp / hello.py / .vscode 建置與除錯設定)

批次檔
------
  launch.bat              一鍵啟動：(沒有 tools\ 時先自動執行 setup.bat) → 檢查工具 → 自動安裝缺少的擴充套件
                          (C/C++、Python，第一次需網路) → 啟動 VS Code
                          也可拖曳資料夾到此檔上，開啟該資料夾
                          launch.bat --check：顯示各工具版本並實際編譯 C++ 測試程式
  start-vscode.bat        只設定環境變數並啟動 VS Code (不做檢查)，預設開啟 workspace\
                          也可拖曳資料夾到此檔上，開啟該資料夾
  terminal.bat            開啟已設定好 PATH 的 cmd 視窗
  setup.bat               (git clone 版用) 從 GitHub Release 下載 tools\ 並驗證 SHA256
  env.bat                 環境變數設定本體，其他批次檔都會呼叫它

環境變數 (只影響該次 cmd / VS Code，不會寫入登錄檔或系統設定)
--------
  PORTABLE_ROOT  工具包根目錄 (依批次檔所在位置自動判斷)
  MINGW_HOME     %PORTABLE_ROOT%\tools\mingw64
  PYTHON_HOME    %PORTABLE_ROOT%\tools\python
  VSCODE_HOME    %PORTABLE_ROOT%\tools\vscode
  PATH           前面加上 mingw64\bin、python、python\Scripts、vscode\bin
  PYTHONNOUSERSITE=1, PYTHONUTF8=1, PIP_CACHE_DIR=cache\pip
  CC=gcc, CXX=g++

第一次使用
----------
  1. 取得 PortableDev，路徑建議短、不要有中文或空白，例如 D:\PortableDev
       * zip 版：把整個資料夾解壓縮或複製到電腦或隨身碟
       * git 版：git clone <repo 網址> D:\PortableDev
  2. 雙擊 launch.bat
     (git 版第一次會自動下載工具約 660 MB；兩種版本都會在第一次自動安裝擴充套件，需網路)
  3. 開啟 hello.cpp 按 Ctrl+Shift+B 編譯，F5 除錯
     開啟 hello.py 按 F5 執行

注意
----
  * 請一律用 launch.bat (或 start-vscode.bat) 啟動 VS Code，
    直接點 Code.exe 不會有 PATH 設定。
  * pip 請用「python -m pip install 套件」或「pip install 套件」，
    套件會裝在 tools\python\Lib\site-packages，跟著工具包走。
  * 為了固定版本，VS Code 已關閉自動更新 (update.mode = none)。
  * 官方沒有 Python 3.9.18 的 Windows 安裝檔 (3.9 後期只發佈原始碼)，
    因此使用 astral-sh/python-build-standalone 的預編譯版本。
