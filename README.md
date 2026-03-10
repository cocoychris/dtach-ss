# dtach-ss

輕量級的 dtach session 管理工具。用於建立、附加、列出及終止 persistent shell session。

dtach 本身只提供 attach/create 功能，dtach-ss 補上了缺少的管理層——列出 session 狀態、終止、清理死掉的 socket。

## 安裝

**本機或遠端伺服器：**

```bash
./install.sh
```

**複製到遠端安裝：**

```bash
scp -r dtach-ss/ user@remote-server:~/dtach-ss/
ssh user@remote-server '~/dtach-ss/install.sh'
```

## 使用方式

```bash
dtach-ss                  # 列出所有 session
dtach-ss <name>           # 建立或附加到 session
dtach-ss ls               # 列出所有 session（含狀態）
dtach-ss kill <name>      # 終止指定 session
dtach-ss clean            # 清理已終止的 session
dtach-ss --help           # 顯示說明
dtach-ss --version        # 顯示版本
```

分離 session：`Ctrl+\`（進程繼續在背景運行）

Session 檔案位於：`~/.dtach-sessions/`

## 依賴

| 工具 | 說明 |
|---|---|
| dtach | Session 持久化（install.sh 會自動安裝） |

## 解除安裝

```bash
./uninstall.sh
```
