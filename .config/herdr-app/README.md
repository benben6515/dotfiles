# herdr-app

[Herdr](https://herdr.dev)(終端機 + coding agents 的桌面 app)的設定備份。目前使用的是 **Omarchy layout 配透明桌面背景**:整個視窗看得到毛玻璃模糊後的桌面,側欄、tab 列、pane 各自帶一層半透明底色。另保留舊的 **glass layout** 檔案,以及可從圖片資料夾挑視窗背景的 **wallpaper picker**。

## 內容

### 目前使用:Omarchy + 透明桌面背景

| 路徑 | 說明 |
|---|---|
| `layouts/omarchy.json`、`layouts/omarchy.svg` | 主 layout。根節點設 `window_blur: true`,`colors` 把 `background`、`canvas` 設成全透明、`chrome` 設成 25%;內層 `root` 的背景是 `transparent.png`。pane 底色 `#2d353b80`(50%) |
| `backgrounds/transparent.png` | 1×1 全透明 PNG。放在這裡是給 layout 用,`sync-wallpapers.sh` 會再複製一份到 picker 的圖片資料夾 |
| `keys.omarchy.json` | 只有 `layout:omarchy` 一段:tab 切換、pane 移動與交換、主題切換、設定面板、指令面板等快速鍵。不含整份 `keys.json` |
| `mods/omarchy-*/`、`mods/pulse/` | Omarchy kit 的 15 個 mods 加 `pulse`。各 mod 資料夾內重複的 `gpui-kit.d.ts`、`jsconfig.json` 只有編輯器用,刻意不備份 |
| `themes/*.json` | 主題切換器列出的 23 個 Omarchy 主題,加 layout 根節點用的 `vesper` |
| `mods/wallpaper/` | wallpaper picker([CodeyPacker/herdr-mods](https://github.com/CodeyPacker/herdr-mods) wallpaper 的修補版,見下方「本機修補」) |

### 舊設定:glass layout(目前未使用,保留備查)

| 路徑 | 說明 |
|---|---|
| `layouts/glass.json` | glass layout。已把兩項點擊設定烘焙進檔案:`theme`(亮 `gruvbox-glass` / 暗 `custom-atom-one-dark`)與側欄 `240px` |
| `themes/gruvbox-glass.json` | 亮色主題(chrome 半透明 `#1d2021d0`) |
| `themes/custom-atom-one-dark.json` | 暗色主題 |
| `backgrounds/ascii-black-hole.jpg` | 背景圖 |
| `mods/pixel-chrome/` | 側欄頂列:pixel 鈴鐺(等你的 agent 數)+ 搜尋鈕(開 `pixel-picker`)。不上自家底色,讓半透明側欄透出來 |
| `mods/pixel-spaces/` | Spaces 列表,pixel 精靈頭像。同上 |
| `mods/pixel-picker/` | 指令/空間選擇器,由 pixel-chrome 的搜尋鈕開啟(`place: none`,不用放進 layout) |
| `mods/agents-glass/` | agents 面板(Done / Working / Idle 分組) |
| `mods/file-icons/` | 第三方 [Material Icon Theme](https://github.com/material-extensions/vscode-material-icon-theme)(MIT),取自 [cybertron288/herdr-mods](https://github.com/cybertron288/herdr-mods),授權檔在 mod 內 |
| `mods/tmux-agents/` | `Ctrl+Space` prefix 選單;按 `w` 開 picker |

### 工具

| 路徑 | 說明 |
|---|---|
| `sync-wallpapers.sh` | 從 Omarchy wallpapers 填充 `~/Pictures/herdr`,並複製 `transparent.png` 進去 |

## 還原

```sh
mkdir -p ~/.config/herdr-app
cp -R <此目錄>/. ~/.config/herdr-app/

# keys.omarchy.json 只有 layout:omarchy 一段,併進自己的 keys.json
python3 -c '
import json, pathlib
home = pathlib.Path.home() / ".config/herdr-app"
keys = home / "keys.json"
current = json.loads(keys.read_text()) if keys.exists() else {}
current.update(json.loads((home / "keys.omarchy.json").read_text()))
keys.write_text(json.dumps(current, indent=2, ensure_ascii=False) + "\n")'

sh .config/herdr-app/sync-wallpapers.sh     # 98 張圖 + transparent.png
herdr-app check ~/.config/herdr-app/mods/wallpaper
herdr-app do layout.switch '{"name":"omarchy"}'
```

- Herdr 會自動生成 `AGENTS.md`、`gpui-kit.d.ts`、`herdr.d.ts`、`jsconfig.json` 等,備份刻意不含這些
- Herdr 內建 mods(`workspace-chrome`、`tabs`、`pane`、`workspace-status`、`changes`)隨 app 附帶,不在備份內
- layout 與 mods 都是存檔即時熱載;驗證單一 mod:`herdr-app check ~/.config/herdr-app/mods/<name>`
- 改 layout 沒立即生效時,`ctrl-shift-l` 切換一輪會強制重讀

## 透明桌面背景(window_blur)

全部設在 `layouts/omarchy.json`:

```json
{
  "window_blur": true,
  "colors": { "background": "#2d353b00", "canvas": "#00000000", "chrome": "#21272c40" },
  "terminal_opacity": 0
}
```

- `window_blur`(只有根節點能設):視窗變成非不透明,系統在後面做毛玻璃模糊。**設 `false` 不是「透明但不模糊」,而是整個視窗變不透明,透明區直接變黑色**,要透明就必須開著。模糊強度沒有參數可調。
- `colors.background`:視窗底色。這個不透明就整個擋住桌面,只改 `chrome`、`canvas` 沒用。
- `colors.chrome`:側欄、tab 列、頂欄的底色。layout 節點和裡面的 mod 各疊一層同色,`40`(25%)疊起來實際約 44%。要更透改 `33`,要更暗改 `80`。
- 內層 `root` 的 `background`:`{ "image": "backgrounds/transparent.png", "fit": "cover" }`。
- pane 底色在 `main` block 的 `pane.background`(`#2d353b80` = 50%),搭配 `terminal_opacity: 0` 讓終端機本身是透明的。

**切換桌布**:wallpaper picker 選 `transparent.png` 就是全透明,選其他張就是桌布。`window_blur` 和 `colors` 會留著,所以桌布模式下側欄、tab 列也是半透明疊在桌布上。

**檢查有沒有透明**:`herdr-app shot x.png` 存的 PNG 有 alpha,留白區(pane 之間的間距)應該是 alpha 0。一般圖片檢視器會把透明畫成黑色,看起來像壞掉,要看像素 alpha 才準。

## Wallpaper picker

`Ctrl+Space w` 開 picker。方向鍵或 `hjkl` 移動選圖、選即套用。`Enter` 依次進 pane 透明度(`left`/`right` 5%,`shift` 1%)、邊框(Theme、Light、Dark、None),最後保存全部。`Esc` 或關窗則還原原狀。`f` 換圖片資料夾,預設 `~/Pictures/herdr`。

picker 需要兩樣東西,都在備份內:

- `keys.omarchy.json` 的 `"f3": "layout.toggle:bae0510f7d3125e836b509b5e970de8d8"` 顯示/隱藏側欄裡的 picker block。
- `layouts/omarchy.json` 裡那個 block:`{ "id": "bae0510f7d3125e836b509b5e970de8d8", "type": "block", "content": { "mod": "wallpaper" }, "size": { "px": 221 } }`。沒有它,picker 只能以獨立視窗開啟。

### 對上游 mod 的本機修補

上游檔案是 [CodeyPacker/herdr-mods](https://github.com/CodeyPacker/herdr-mods) 的 `wallpaper/mods/wallpaper/main.js`。三處修改讓它能用在 Omarchy layout 上:

- `setTree()` 改透過 `herdr-app do` 送 `layout.set`,不用 `run()`。`run()` 拒絕巢狀超過 16 層的參數;Omarchy 巢到 19 層。
- `bgTarget()` 改找實際顯示圖片的節點。Omarchy 把它放在內層 column,會蓋掉設在 document 節點上的圖,所以上游的寫入從來沒顯示出來。沿路同時移除祖先的圖,避免蓋住新圖。
- `layout.set` 失敗時顯示在面板上,不再靜默失敗。

上游更新會蓋掉這些修改;layout 仍然很深的話要重新套用。
