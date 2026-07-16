# Working_Setup

跨平台（macOS / Linux）的 zsh 開發環境設定，透過 `Makefile` 一鍵安裝 zsh、[zinit](https://github.com/zdharma-continuum/zinit) 外掛管理器與 [Powerlevel10k](https://github.com/romkatv/powerlevel10k) 主題，並依終端機類型（預設 / VS Code / iTerm2）套用對應的 prompt 設定。

## 快速開始

```bash
git clone <this-repo>
cd Working_Setup
make install
```

`make install` 會依序執行：

1. `backup`：備份現有的 `~/.zshrc`、`~/.p10k.zsh`、`~/.p10k` 到帶時間戳記的資料夾
2. `install-zsh`：若尚未安裝 zsh，會自動安裝（macOS 用 Homebrew，Linux 用 `apt-get`/`yum`）
3. `install-zinit`：安裝 zinit 外掛管理器
4. `link-zshrc` / `link-p10k`：將本專案的 `.zshrc`、`.p10k.zsh` 軟連結到家目錄
5. `setup-p10k-configs`：在 `~/.p10k/` 建立預設 / VS Code / iTerm2 三種終端機各自的 prompt 設定

安裝完成後，重開終端機或執行 `source ~/.zshrc` 即可套用。若 zsh 還不是登入 shell，執行：

```bash
make set-default-shell
```

## 常用指令

| 指令 | 說明 |
| --- | --- |
| `make install` | 完整安裝（備份 + zsh + zinit + 連結設定檔） |
| `make install-all` | 完整安裝 + 安裝常用 App（僅限 macOS） |
| `make status` | 檢查目前安裝狀態（zsh、zinit、設定檔連結、App 安裝情形） |
| `make update-zinit` | 更新 zinit 本身 |
| `make set-default-shell` | 將 zsh 設為預設登入 shell |
| `make clean` | 移除 `.zshrc` / `.p10k.zsh` 軟連結（保留備份） |
| `make uninstall` | 移除 zinit 與 `~/.p10k` 設定（會先詢問確認） |

執行 `make help` 可看到完整指令列表。

## macOS 專屬 App 安裝

`make install-apps`（或 `make install-all`）會另外安裝：Rectangle、LinearMouse、AltTab、iTerm2、tmux。這些安裝步驟在非 macOS 系統上會自動略過並顯示提示訊息。

## 終端機專屬 Prompt 設定

`.zshrc` 會依環境變數自動判斷目前終端機類型，並載入對應的 Powerlevel10k 設定檔：

- VS Code（偵測 `$VSCODE_PID`）→ `~/.p10k/.p10k-vscode.zsh`
- iTerm2（偵測 `$ITERM_SESSION_ID`）→ `~/.p10k/.p10k-iterm2.zsh`
- 其他情況 → `~/.p10k/.p10k-default.zsh`

`make setup-p10k-configs` 會將這三個檔案都指向本專案的 `.p10k.zsh`；若想針對特定終端機客製化外觀，可自行修改 `~/.p10k/` 底下對應的檔案。

## API 金鑰 / 環境變數

`.zshrc` 中的 `HF_READ_TOKEN`、`GOOGLE_API_KEY`、`AZURE_OPEN_AI` 目前留空，需自行依機器設定實際數值。因為 `.zshrc` 是從本專案軟連結出去的追蹤檔案，**請勿直接把金鑰寫進這個檔案**，以免不小心把密鑰提交進 git。

## Conda

`.zshrc` 會自動偵測常見的 conda 安裝路徑（`~/miniconda3`、`~/anaconda3`、`~/miniforge3`，以及 Apple Silicon 上 Homebrew 的路徑等），找到就會初始化，不需手動修改路徑即可跨機器使用。
