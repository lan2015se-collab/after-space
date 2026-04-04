# AFTER SPACE

AFTER SPACE 是一款以 Electron、Three.js 與 Capacitor 製作的方塊生存建造遊戲原型，提供 Windows 安裝版與 Android 手機版。

## 目前功能

- 帳號註冊與記住登入狀態
- 多世界存檔
- 超大型方塊地圖與區塊載入
- 日夜循環、怪物、生存戰鬥
- 第一人稱與第三人稱切換
- 手機觸控 HUD、滑動移動、建造選單
- GitHub Pages 官方網站與下載頁

## 操作

### Windows

- 方向鍵移動
- `Space` 跳躍
- `Shift` 衝刺
- 左鍵揮劍或挖掘
- 右鍵放置方塊
- `V` 切換第一人稱 / 第三人稱
- `I` 開啟物品箱
- `Caps Lock` 切換繁中 / English

### Android

- 橫向畫面遊玩
- 左下滑動區移動
- 右下滑動區控制視角
- 中央快捷欄切換建材
- 獨立按鈕控制建造、劍、跳躍、攻擊、放置

## 開發

```powershell
npm install
```

```powershell
npm start
```

```powershell
npm run build
```

```powershell
npm run android:release
```

```powershell
npm run release:all
```

## 發版與網站同步

- GitHub Pages 只部署 `docs/` 內的官方網站
- 官方網站下載按鈕會連到 `lan2015se-collab/after-space` 的最新 Release
- Windows 安裝包會額外輸出固定檔名 `AFTER.SPACE.Setup.Latest.exe`
- 本機可直接執行 `npm run release:all`，一次完成 Windows 安裝包、Android APK、GitHub Release 與網站下載同步

## 重要檔案

- `index.html`: 遊戲 UI 與註冊畫面
- `styles.css`: 桌機與手機 HUD 樣式
- `game.js`: 遊戲主邏輯
- `main.js`: Electron 啟動程式
- `docs/after-space/`: 官方網站
- `android/`: Capacitor Android 專案
