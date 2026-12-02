# herdr-app

[Herdr](https://herdr.dev)(終端機 + coding agents 的桌面 app)的 **glass layout** 備份:半透明側欄配 ASCII 黑洞背景的玻璃風格,搭 pixel 系 mods。另含 **wallpaper picker**,可從圖片資料夾挑視窗背景,即時預覽 pane 透明度與邊框顏色。

## 內容

| 路徑 | 說明 |
|---|---|
| `layouts/glass.json` | 主 layout。已把兩項點擊設定烘焙進檔案:`theme`(亮 `gruvbox-glass` / 暗 `custom-atom-one-dark`)與側欄 `240px`,單一檔案即可重現外觀 |
| `themes/gruvbox-glass.json` | 亮色主題(chrome 半透明 `#1d2021d0`) |
| `themes/custom-atom-one-dark.json` | 暗色主題 |
| `backgrounds/ascii-black-hole.jpg` | 背景圖 |
| `mods/pixel-chrome/` | 側欄頂列:pixel 鈴鐺(等你的 agent 數)+ 搜尋鈕(開 `pixel-picker`)。**已改**:不上自家底色,讓 glass 的半透明側欄透出來 |
| `mods/pixel-spaces/` | Spaces 列表,pixel 精靈頭像。**已改**:同上 |
| `mods/pixel-picker/` | 指令/空間選擇器,由 pixel-chrome 的搜尋鈕開啟(`place: none`,不用放進 layout) |
| `mods/agents-glass/` | agents 面板(Done / Working / Idle 分組) |
| `mods/file-icons/` | 第三方 [Material Icon Theme](https://github.com/material-extensions/vscode-material-icon-theme)(MIT),取自 [cybertron288/herdr-mods](https://github.com/cybertron288/herdr-mods),授權檔在 mod 內 |
| `mods/wallpaper/` | wallpaper picker([CodeyPacker/herdr-mods](https://github.com/CodeyPacker/herdr-mods) wallpaper 的修補版,見下方「本機修補」) |
| `mods/tmux-agents/` | `Ctrl+Space` prefix 選單;按 `w` 開 picker |
| `sync-wallpapers.sh` | 從 Omarchy wallpapers 填充 `~/Pictures/herdr` |

## 還原

```sh
mkdir -p ~/.config/herdr-app
cp -R <此目錄>/. ~/.config/herdr-app/
sh .config/herdr-app/sync-wallpapers.sh     # 98 張圖,10 MB
herdr-app check ~/.config/herdr-app/mods/wallpaper
```

- Herdr 會自動生成 `AGENTS.md`、`gpui-kit.d.ts`、`jsconfig.json` 等,備份刻意不含這些
- Herdr 內建 mods(`workspace-chrome`、`tabs`、`pane`、`workspace-status`、`changes`)隨 app 附帶,不在備份內
- layout 與 mods 都是存檔即時熱載;驗證單一 mod:`herdr-app check ~/.config/herdr-app/mods/<name>`
- 改 layout 沒立即生效時,`ctrl-shift-l` 切換一輪會強制重讀

## Wallpaper picker

`Ctrl+Space w` 開 picker。方向鍵或 `hjkl` 移動選圖、選即套用。`Enter` 依次進 pane 透明度(`left`/`right` 5%,`shift` 1%)、邊框(Theme、Light、Dark、None),最後保存全部。`Esc` 或關窗則還原原狀。`f` 換圖片資料夾,預設 `~/Pictures/herdr`。

另有兩項設定在個人檔案裡、不在備份內:

- `keys.json`:`"layout:omarchy"` 下的 `"f3": "layout.toggle:<block id>"` 顯示/隱藏側欄。`<block id>` 是 `layouts/omarchy.json` 裡 wallpaper block 的 id。
- `layouts/omarchy.json`:側欄是主欄旁的一個 block
  `{ "type": "block", "content": { "mod": "wallpaper" }, "size": { "px": 320 } }`。沒有它,picker 只能以獨立視窗開啟。

### 對上游 mod 的本機修補

上游檔案是 [CodeyPacker/herdr-mods](https://github.com/CodeyPacker/herdr-mods) 的 `wallpaper/mods/wallpaper/main.js`。三處修改讓它能用在 Omarchy layout 上:

- `setTree()` 改透過 `herdr-app do` 送 `layout.set`,不用 `run()`。`run()` 拒絕巢狀超過 16 層的參數;Omarchy 巢到 19 層。
- `bgTarget()` 改找實際顯示圖片的節點。Omarchy 把它放在內層 column,會蓋掉設在 document 節點上的圖,所以上游的寫入從來沒顯示出來。沿路同時移除祖先的圖,避免蓋住新圖。
- `layout.set` 失敗時顯示在面板上,不再靜默失敗。

上游更新會蓋掉這些修改;layout 仍然很深的話要重新套用。
