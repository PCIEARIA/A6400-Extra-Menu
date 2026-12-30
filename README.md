<div align="center">

# A6400 Extra-Menu

### Sony α6400 原生 Tab 7 2.0 控制台（V6.0 HANYLM）· 100 MB NF17 膠片倉庫 · 即時彩色星芒 · 對焦包圍 · 雙重曝光 · 5GHz 快傳

<p>
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/latest"><img src="https://img.shields.io/github/v/release/PCIEARIA/A6400-Extra-Menu?label=Latest&color=f97316&style=flat-square" alt="Latest Release" /></a>
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/stargazers"><img src="https://img.shields.io/github/stars/PCIEARIA/A6400-Extra-Menu?color=eab308&style=flat-square" alt="GitHub Stars" /></a>
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases"><img src="https://img.shields.io/github/downloads/PCIEARIA/A6400-Extra-Menu/total?color=22c55e&style=flat-square" alt="Downloads" /></a>
  <img src="https://img.shields.io/badge/Target-ILCE--6400%20FW%202.00-0ea5e9?style=flat-square" alt="Target A6400" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-PolyForm%20NC%201.0-6366f1?style=flat-square" alt="License" /></a>
</p>

<p>
  <b>繁體中文</b> &nbsp;·&nbsp; <a href="README.zh-CN.md">简体中文</a> &nbsp;·&nbsp; <a href="README.en.md">English</a>
</p>

<p>
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/latest"><b>📦 下載最新版</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v.lite-1"><b>🪶 V Lite 純 LUT</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/android-sync-v1.1.0"><b>📱 Android 5GHz 快傳</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/PCIEARIA/A6400-Extra-Menu/wiki"><b>📚 官方 Wiki</b></a> &nbsp;·&nbsp;
  <a href="#-社群交流群"><b>💬 QQ 群 1067950967</b></a> &nbsp;·&nbsp;
  <a href="SPONSOR.md"><b>☕ 贊助</b></a>
</p>

<details>
<summary><sub>📂 更多版本、跨機型與實用工具（A6100 / 舊穩版 / 原廠還原包 / macOS Skill / 指南）</sub></summary>
<br />

| 分類 | 連結 |
| :--- | :--- |
| **歷史與跨機型版本** | [🛡️ V5.4.5（雙批次舊穩版）](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.4.5-universal) · [👆 V5.2.7（最後選單觸控版）](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.2.7-universal) · [📷 A6100 V5.3.2 Universal（S-Log/PP 解鎖）](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.3.2-a6100-universal) |
| **實用工具與教學** | [🩺 原廠色彩還原包](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v6.0.0-hanylm/A6400-Factory-Color-Reset-Patch-NoWSL-WSL2.zip) · [🎨 10 款膠片樣片](#-內置-10-款膠片模擬全家福對比) · [🎬 錄影與安全指南](docs/V5.4.2-錄影與安全設定說明.md) · [🍎 macOS AI 一鍵刷機](skills/macos-install/SKILL.md) · [📖 安裝與排錯指南](docs/部署與操作規範.md) |

</details>

</div>

> [!IMPORTANT]
> **🚀 最新正式版 [`V6.0-HANYLM (Tab7-2.0-Hany-core-v2)`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v6.0.0-hanylm)（`package_id: 87cbc6b3f65f6da9`）— 全面革新的 3×2 毛玻璃全觸控控制台 · 100 MB NF17 機內倉庫 · 即時取景彩色星芒 · 26 鍵 LUT 搜尋！**
> - **🖥️ 全新 Tab 7 2.0 毛玻璃 3×2 全觸控控制台 ＋ 繁／簡／英三語即時自動切換**：
>   - 採用 **614 KB 快取離屏 Shadow Buffer ＋ 32-bit 8-Word 爆發 Blit（`1.1–1.8 ms` 零閃屏）**，完整支援觸控與按鍵／撥輪雙操作；隨相機系統語系即時切換繁中／簡中／英文免重開機。
> - **💾 突破限制：啟用閒置 `nflasha17` 獨立 100 MB 機內倉庫（唯讀掛載 `ro`，零擠壓 `nflasha10`！）**：
>   - 已實機滿壓通關 **100+ 張機內硬體 LUT ＋ 19 槽獨立 Priority-2 自訂快門音**（無 Sony 緩存亂音）；支援 **免掛載 exFAT / FAT32 SD 卡唯讀直讀導入**（`freekb.elf --stage-sd`），零掛載、絕不寫卡。
>   - **🎉 2019 早期批次實機首證**：已獲社群實機（感謝 `_aedion`！）證實零售 2019 A6400 同樣具備 `/dev/nflasha17` 100 MB 分區且可正常掛載與套用 2019 ISP 膠片！
> - **🎨 純右側半透明膠片抽屜 ＋ 0ms 原廠 HUD 無損還原 ＋ 26 鍵 QWERTY 搜尋鍵盤**：
>   - 拍攝取景介面水平滑動秒喚半透明膠片抽屜（**回看與回看放大拖曳 100% 精準防誤觸**），支援即時 ISP 預覽、強度滑桿、`0` 像素差異還原原廠 HUD，並內建 **26 鍵英文字母搜尋鍵盤** 秒搜百張膠片！
> - **✨ 全球首發：DMM `0x00030700` 未壓縮 `640×426 UYVY` 真彩色即時取景星芒預覽 ＋ 拍後 4/6/8 角光學星芒（`StarBurst`）**：
>   - 取景即時 12 FPS 預覽燈光原色星芒，拍後自動對焦點光源生成抗鋸齒光學星芒（2019＋2021 雙批次通用）。
> - **🔭 完整整合歷代旗艦功能與深度穩定修復**：**原生機身對焦包圍（`FocusBracket`）**、**原生雙重曝光 40% 鬼影（`DoubleExp`＋`SIGSTOP` 0% 待機耗電＋放大防崩潰修復）**、**6 滑桿即時螢幕校色（`DisplayCal`）**、**電影 10-bit 4:2:2**、**靜音快門解鎖**、**UI 60fps**、**螢幕 60fps** 與 **5GHz Wi-Fi**；同步修復**影像／回看模式進 MENU 空白 Tab 7（`1/1`）**問題，並將背景 ISP 輪詢最佳化為 `2.5 Hz`（**降低約 85% 背景 `/dev/mem` 系統呼叫與待機耗電**）。
> - **🛡️ 反倒賣聲明**：本版**完全免費提供成品安裝包**；為防無良倒賣販子竊取二改牟利，V6.0 新一代 UI 源碼暫不公開，介面內嵌「`作者:PCIEARIA`」免費標記，切勿花錢購買！

> [!NOTE]
> **🧭 專案三條發佈路線說明（詳見 [官方 Wiki](https://github.com/PCIEARIA/A6400-Extra-Menu/wiki)）**
> 1. **`V x.xx`（全功能正式主線，現任 [`v6.0.0-hanylm`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v6.0.0-hanylm)）**：全新 Tab 7 2.0 毛玻璃控制台＋100 MB `NF17` 倉庫＋即時彩色星芒＋對焦包圍＋雙重曝光＋26 鍵搜尋膠片抽屜＋19 槽快門音＋6 滑桿校色＋10-bit 4:2:2＋5GHz Wi-Fi 等全套功能（舊版文字列表請見 [`v5.6.1-guardfix`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.6.1-guardfix)）。
> 2. **`V Test`（實驗嘗鮮分支，現任 [`v.test-2`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v.test-2)）**：高風險或前沿實驗功能試作（Pre-release，如機內純整數鳥類＋鳥眼 AI），僅供進階玩家測試回饋。
> 3. **`V Lite`（純 LUT 精簡線，現任 [`v.lite-1`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v.lite-1)）**：**只保留與膠片模擬 LUT 相關的功能**（僅 `91 KB`），適合只要直出膠片色彩、追求極致純淨的攝影師！

> [!WARNING]
> **⚠️ 2019 批次實機進度提醒**：2019 早期批次已獲社群實機確認 `/dev/nflasha17` 存在、毛玻璃控制台與 ISP 2019 膠片套用正常；本版已整合免掛載 exFAT/FAT32 SD 直讀導入（`freekb.elf --stage-sd`），歡迎 2019 機友於 Issue 回報全功能複測結果！BootGuard 雙次熔斷、拔卡回原廠與 `--rollback` 均完整生效。

> [!TIP]
> **🍎 macOS 用戶免 Windows / 免 WSL2**：直接把 [`skills/macos-install/SKILL.md`](skills/macos-install/SKILL.md) 連結丟給你的 AI（Claude Code / Antigravity / Cursor / Codex / Hermes 等），讓 AI 幫你全自動拉取最新 Release、裝 `libusb`、卸載相機卷並完成刷機與 `--diag` 驗收（macOS 實機路徑致謝 `@wenxixixi-miao`）。

> [!TIP]
> **🎉 Sony α6100（ILCE-6100 FW 1.00）支援版本已正式升級至 [`V5.3.2-Universal`](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.3.2-a6100-universal)！**
> 全面支援 **2019 與 2021-08-10 雙出廠批次自動辨識**，並新增 **解鎖 S-Log / 相片設定檔（PP）**、全套 Tab 7 模組與拔卡回原廠保護。

> [!CAUTION]
> **嚴正警告閒魚 / 淘寶 / 拼多多等平台倒賣商家（嚴禁盜賣）**
> 本專案 **100% 免費開源**，採 **PolyForm Noncommercial 1.0.0** 授權，**嚴禁任何形式的商業倒賣、打包收費、代刷牟利或去除作者署名搬運**！
> - **致消費者**：如果你是在閒魚或任何平台**花錢買到**本安裝包或教學的，**你已被無良倒賣販子欺騙！請立即申請退款並在平台檢舉該商家侵權盜賣**；最新版永遠只在官方倉庫免費發佈：https://github.com/PCIEARIA/A6400-Extra-Menu
> - **致倒賣者**：請立即下架所有侵權商品，本專案保留依法追責與公開曝光侵權店鋪的權利。

---

## 🖼️ V6.0-HANYLM（Tab7-2.0）全新介面實覽

| Tab 7 2.0 3×2 毛玻璃全觸控控制台（繁體中文 · `NF17 99M`） | 純右側半透明膠片抽屜（支援 100+ 張 LUT · 0ms HUD 無損還原） |
| :---: | :---: |
| <img src="docs/images/a6400-v6-console-zh-tw.png" alt="Sony A6400 V6.0 HANYLM Tab 7 2.0 3x2 毛玻璃控制台（繁體中文）" width="440"> | <img src="docs/images/a6400-v6-lut-drawer.png" alt="Sony A6400 V6.0 純右側半透明膠片抽屜（100 張 LUT＋強度滑桿）" width="440"> |

| 內建 26 鍵 QWERTY 英文搜尋鍵盤（即時命中直套） | 6 滑桿即時螢幕校色（Apple P3 去綠／暖調電影一鍵起手） |
| :---: | :---: |
| <img src="docs/images/a6400-v6-lut-search-kb.png" alt="Sony A6400 V6.0 26 鍵 QWERTY 膠片搜尋虛擬鍵盤" width="440"> | <img src="docs/images/a6400-v6-displaycal-6slider.png" alt="Sony A6400 V6.0 六滑桿即時螢幕校色介面" width="440"> |

<p align="center">
  <em>Sony ILCE-6400 <b>V6.0-HANYLM（Tab7-2.0-Hany-core-v2）</b>：全新 <b>3×2 毛玻璃全觸控控制台（繁／簡／英三語即時自動切換）</b>、<b>100 MB 獨立 <code>NF17</code> 機內倉庫（100+ LUT ＋ 19 槽獨立快門音 ＋ 免掛載 SD 直讀導入）</b>、<b>純右側半透明膠片抽屜＋26 鍵搜尋鍵盤（0ms 原廠 HUD 無損還原、回看放大防誤觸）</b> 與 <b>全球首發 DMM <code>640×426 UYVY</code> 即時彩色星芒預覽＋拍後光學星芒</b>。</em>
</p>

---

## ✨ V5.6.0-FocusBracket 核心亮點（`v5.6.0-focusbracket`）

> **V5.6.0-FocusBracket 更新亮點**（建基於 `V5.5.1-Hotfix`）：
> 1. **全新「對焦包圍（`FocusBracket`）」原生機身自動步進連拍（2021 實機驗證通過）**：直接透過 OSAL `InfraInput (0x7A0020)` 釋放實體快門並以 `ObjCamera` 驅動 E 接環鏡頭馬達逐張推進焦點（完整支援 RAW / JPEG 原圖直出）；內建 **風光 5 張 / 微距 40 張 / 自訂參數**（步進 `1–10`、張數 `5–100`、`0 -> +` / `0 -> - -> +`、間隔 `最短–10s`），拍完自動復位（建議設 `MF` 並對準最近前景）。
> 2. **完整整合 `V5.5.1-Hotfix` ＋ `V5.5.0-SELDv1`**：包含 **WBI 休眠關機再開機 LUT 鎖死根治修復**、**螢幕右側左滑直喚原廠透明 LUT 滾輪（`LutSwipe`）**、**佳能級 5 模式機內直出雙重曝光＋Live View 40% 同步 VSync 鬼影（AF-C 零閃爍 & EVF 正常）**。
> 3. **完整內建 `V5.4.6-SKer` ＋ `V5.4.5` ＋ `V5.4.4` 全套穩定特性**：**靜音快門解鎖（`SilentShutterUnlock`）**、**PR #35 / Issue #34 關機原廠 ISP 還原雙加固**、**SD `/SOUNDS/` 5 槽免轉碼 `.wav` 快門音**、**電影 10b 4:2:2（含三語設定教學）**、**拔卡回原廠與 `A6400_OFF` 急停**及 **FastBoot 極速開機**。

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>⚡ UI 60fps 加速 ＋ VPH 機背螢幕 5 檔校色</h3>
      <ul>
        <li><b>★ 新增 <code>UI 60fps 加速</code>（<code>PerfFix</code>）</b>：解除 <code>WidgetSystem</code> 30fps 鎖定、降低按鍵連發遲滯並壓縮過場與清單捲動動畫，翻頁更跟手且跨重開機記憶。</li>
        <li><b>★ 新增 <code>螢幕校色</code>（<code>DisplayCal</code>）</b>：純 RAM 寫入 CXD90045 VPH 機背螢幕 3×3 CCM（<code>Apple P3 去綠</code> / <code>D65 標準中性</code> / <code>暖調電影屏</code> / <code>戶外鮮豔</code> / <code>原廠預設</code>），<b>100% 僅改變機背螢幕預覽，絕不影響拍出的 JPG、RAW 或錄影成片</b>。</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>🎨 自選 LUT 快捷鍵 ＋ SD 18 格 ＋ 全管線保活</h3>
      <ul>
        <li><b>★ LUT 快捷鍵自選 ＋ 18 格 SD LUT</b>：可在「載入 SD LUT 包」自由設定 <code>長按 MENU</code>（預設）／<code>長按 C1</code>／<code>長按 C2(刪)</code>／<code>長按 AEL</code>／<code>關閉</code> 一鍵召喚透明 LUT 浮層（<b>重要</b>：改用 <code>C1</code>/<code>C2</code>/<code>AEL</code> 前，請先於相機原廠選單 → <code>自訂鍵 (拍攝)</code> 將該鍵原本功能清空為<b>「未設定」</b>以免與系統衝突）；SD 卡自訂濾鏡擴至 <b>18 格</b>（新增「純SD卡 18格」）。</li>
        <li>延續 <b>5 點全管線 ISP 保活（60 ms）＋ 半按快門自動鎖定</b>、10 款內置膠片與 7 槽微調。</li>
      </ul>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>🔊 移植 V4.3 連拍引擎 ＋ 三聲快門（<code>0x33/0x34/0x35</code>）</h3>
      <ul>
        <li><b>★ 修復長按連拍只響第一下</b>：融合 <code>KEY_SHUTTER_FULL</code>（<code>0 ms</code> 快速單點極速響應）與 <code>InfraInput(0xa7)</code> 硬體輪詢（長按 <code>180 ms</code> 首段後每 <code>95 ms</code> 高頻連發），支援 3 組音效即時切換與靜音模式。</li>
        <li><b>純淨維持原廠觸控</b>：本版已移除第三方選單觸控外掛，完全保留 Sony 原廠觸控對焦／追蹤／回放縮放（無誤觸干擾）。</li>
      </ul>
    </td>
    <td width="50%" valign="top">
      <h3>🛡️ 雙版 FW 2.00 通用 ＋ 多重安全防磚</h3>
      <ul>
        <li>自動辨識 <b>2019 前期版</b> 與 <b>2021 後期版</b> <code>ILCE-6400</code> FW 2.00，寫入硬體 ISP 前執行 Fail-Closed 指紋校驗，搭配純 RAM <code>5GHz Wi-Fi</code> 與 <code>螢幕 60fps</code>。</li>
        <li><b>100% 純 RAM 運行</b>，絕不修改 <code>/usr</code> 與 <code>WBI1</code>；內建 <code>freekb.elf</code> 空間護盾與 <code>boot.guard</code> 雙次開機自動熔斷。</li>
        <li>附獨立 15 KB <b><a href="https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v5.3.0-universal/A6400-Factory-Color-Reset-Patch-NoWSL-WSL2.zip">原廠色彩一鍵還原包</a></b>，隨時徹底回復 100% 純淨原廠。</li>
      </ul>
    </td>
  </tr>
</table>

---

## 📦 快速下載與安裝須知

> [!IMPORTANT]
> **開機自動載入與快捷鍵必看前提**：
> 1. 相機 **「藍牙功能 = 開」**（飛航模式 = 關，**無需配對手機**——A6400 須由開機藍牙子進程觸發 `/etc/ld.so.preload`）。
> 2. 相機 **「觸控操作 = 開」**，USB 連線設為 **「大容量儲存裝置」**、USB LUN 設為 **「多個」**。
> 3. **⚠️ LUT 快捷鍵重要規則（必看）**：**當某個按鍵（`C1` / `C2(刪)` / `AEL`）設定為 LUT 快捷鍵時，該按鍵在相機原廠選單 → `自訂鍵 (拍攝)` 內不可設定任何系統功能，必須設為「未設定」**，否則會同時觸發系統原功能或導致快捷鍵異常（預設 **`長按 MENU`** 免清空自訂鍵）。
> 4. 安裝或回滾完成後，務必 **拔除 USB 線 → 關機 → 拔電池等待 10 秒** 再開機生效。

| 套件版本 | 適用環境 | 說明與下載 |
| :--- | :--- | :--- |
| **V6.0-HANYLM（免 WSL 版，最新正式版）** | Windows 10 / 11（免裝 WSL） | 全新 3×2 毛玻璃控制台＋100 MB `NF17` 倉庫＋26 鍵搜尋膠片＋即時彩色星芒＋免掛載 SD 導入（2021 滿分驗收，2019 已證實 `NF17` 可用） 👉 **[下載 Win-NoWSL 版](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v6.0.0-hanylm/A6400-Tab7-LUT-3Sound-Win-NoWSL-V6.0-Final.zip)** |
| **V6.0-HANYLM（WSL2 一鍵版，最新正式版）** | Windows 10 / 11（推薦 Win11） | 免改 Windows USB 驅動、刷完自動恢復讀卡機（2021 滿分驗收，2019 已證實 `NF17` 可用） 👉 **[下載 WSL2 版](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v6.0.0-hanylm/A6400-Tab7-LUT-3Sound-WSL2-OneClick-V6.0-Final.zip)** |
| **V5.6.1-GuardFix（V5 經典文字列表版）** | ILCE-6400 2019 & 2021 | 偏好傳統 Sony 原生文字列表 Tab 7（含對焦包圍、雙重曝光、右滑 LUT 與 `mlv2` 加固） 👉 **[前往 V5.6.1-GuardFix Release](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.6.1-guardfix)** |
| **V5.4.5-Universal（雙批次舊穩版）** | ILCE-6400 2019 & 2021 通用 | 2019 & 2021 雙批次長期實測穩定基線（2019 批次求穩推薦優先選用） 👉 **[前往 V5.4.5-Universal Release](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.4.5-universal)** |
| **A6100 V5.3.2 Universal（2019 + 2021 通用）** | **ILCE-6100 FW 1.00（2019 & 2021 雙批次）** | 解鎖 S-Log / PP + Tab 7 模組 + 雙批次自動辨識 + 拔卡回原廠（**A6400 勿刷**） 👉 **[前往 A6100 Universal Release](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.3.2-a6100-universal)** |
| **原廠色彩一鍵還原補丁（15 KB）** | 免 WSL / WSL2 通用 | 若在開啟濾鏡下回滾導致色彩殘留，丟入安裝包資料夾一鍵清零並自毀 👉 **[下載還原包](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/download/v5.6.1-guardfix/A6400-Factory-Color-Reset-Patch-NoWSL-WSL2.zip)** |
| **V4.3 SLEM（獨立浮層相冊版）** | A6400 / A6100 / A6600 | 2×2 田字格浮層、1.7MP/6MP/12MP 套色相冊與雙重曝光 👉 **[前往歷史 Releases](https://github.com/PCIEARIA/A6400-Extra-Menu/releases)** |

![安裝方式一 Win-NoWSL 與 安裝方式二 WSL2-OneClick 區別對比](docs/images/a6400-wsl2-vs-nowsl.png)

### ❓ 常見問題圖集（FAQ）

![Sony A6400 / A6100 Extra-Menu 常見問題圖集](docs/images/a6400-faq.png)

> [!WARNING]
> **電腦相容性提醒（華為電腦 / 鴻蒙系統）**：
> - **不建議使用華為電腦（Windows 系統）部署**：**不論所有版本（V4.x / V5.x）以及無論是免 WSL（Win-NoWSL）還是 WSL2 安裝包**，在華為 Windows 電腦上均可能因未知原因出現連不上相機的狀況（例如曾協助機友在華為 Windows 電腦替 A6100 安裝 V4.3，排錯長達 4 小時，最後靠 AI 重新編寫專屬部署腳本才完成）；建議直接改用其他品牌 Windows / macOS / Linux 電腦進行部署。
> - **華為鴻蒙系統電腦（HarmonyOS PC）完全不支援**，請勿使用。

---

## 🎨 內置 10 款膠片模擬全家福對比

> 採用硬體 ISP 全管線參數（`EC` 曲線 ＋ `3×3` 色彩矩陣 ＋ `FC` 曲線 ＋ `5×9×9 RefAdr0` 3D LUT）呈現：`原廠關閉`、`Portra 400`、`CineStill 800T`、`Fuji Provia`、`Kodak Gold`、`Tri-X 400`、`Classic Chrome`、`Agfa Ultra 100`、`Polaroid 669`、`Fuji Acros`、`Polaroid PX680+`。

![Sony ILCE-6400 內置 10 款膠片模擬全家福對比](docs/images/a6400-10films-family.png)

### 機身直出實拍樣片

| 逆光花卉與藍天（含底片光暈） | 日光卷雲與高光柔焦 | V5.5.0-SELDv1 機內原生雙重曝光直出（40% 鬼影對位） |
| :---: | :---: | :---: |
| <img src="docs/images/sample-bougainvillea-sky.jpg" alt="Sony A6400 機內套色直出樣片：逆光花卉與藍天" width="280"> | <img src="docs/images/sample-clouds-sunlight.jpg" alt="Sony A6400 機內套色直出樣片：日光卷雲" width="280"> | <img src="docs/images/sample-double-exposure-v550.jpg" alt="Sony A6400 V5.5.0-SELDv1 機內原生雙重曝光直出實拍樣片" width="280"> |

---

## 📚 完整技術文件與排錯入口

- **[Windows WSL2 全離線一鍵包 FAQ（docs/WINDOWS-WSL2-FAQ.md）](docs/WINDOWS-WSL2-FAQ.md)** — Win11 `HCS_E_SERVICE_NOT_AVAILABLE`、`DISM /LimitAccess`、`usbipd` 復原讀卡機與提權排錯。
- **[從原始碼建置、部署與操作規範（docs/部署與操作規範.md）](docs/部署與操作規範.md)** — 交叉編譯、PMCA 自動部署、`--rollback` / `--diag` 一鍵救援與第六節完整實戰排雷手冊。
- **[開發與架構細節（docs/開發與架構細節.md）](docs/開發與架構細節.md)** — 硬體 Cortex-A5（無 NEON）剖析、ABI 與管線設計。
- **[更新日誌（CHANGELOG.md）](CHANGELOG.md)** · **[功能狀態與限制（docs/功能狀態.md）](docs/功能狀態.md)** · **[社群升級實戰筆記（阿杰）](docs/A6400-V3.x升級工作流程與經驗教訓.md)**。

---

## 🕰️ 歷史版本演進與外觀對照（V0 → V5.5.0-SELDv1）

<details>
<summary><b>點擊展開：V0 → V5.5.0-SELDv1 完整版本演進與實機數據</b></summary>

<br>

| 版本 | 重點里程碑與數據 |
| :--- | :--- |
| **[V5.5.0-SELDv1](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.5.0-seldv1)（最新）**<br>`package=8fb83e3586d9e503` | 11 模組 Tab 7：新增 **佳能級原生機身雙重曝光（5 模式直出 `1616×1080 Q=92`）＋ 40% 半透明鬼影疊層 ＋ 同步 VSync 翻頁掛鉤（AF-C 60fps 零閃爍、EVF 正常）**；2021 實機全過驗收（⚠️ 2019 早期批次靜態對齊尚未實機測試）。 |
| **[V5.4.6-SKer](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.4.6-sker)（雙批次穩定基線）**<br>`package=611b0deff6fa9cb4` | 新增 **`SilentShutterUnlock` 靜音快門解鎖**（解鎖 PP / 相片效果 / HDR·DRO / 多框降噪 / Auto·SCN，保留閃光燈安全灰顯）＋ 合入 PR #35 關機原廠 ISP 還原加固 ＋ 三語 10-bit 4:2:2 指南。 |
| **V5.4.4 – V5.4.5 Universal**<br>`cb4c53d1` / `b594a73f` | SD `/SOUNDS/` 5 槽免轉碼 `.wav` 自訂快門音（統一 Priority=2 零漏響）、過片模式單／連拍門控、FastBoot 極速開機、Issue #34 關機 Hook 保活與防抖鎖存熱修。 |
| **V5.4.2 Universal**<br>`package=f69d9122ba282cf7` | 新增 `Cine422` 電影 10-bit 4:2:2（4K/1080p 自動連動防綠屏）、拔卡回原廠 ＋ `A6400_OFF` 急停、`SafeReset` 一鍵安全復位。 |
| **V5.3.0 Universal**<br>`package=0041dbe4309cc1c8` | 純淨 8 模組 Tab 7（維持 Sony 原廠觸控）：`UI 60fps 加速`、`DisplayCal` VPH 螢幕 5 檔校色、V4.3 連拍三聲快門（`180/95ms`）、自選 LUT 快捷鍵與 18 格 SD LUT、5 點全管線 ISP 保活、5GHz Wi-Fi、`螢幕 60fps`、`boot.guard`，2019/2021 通用。 |
| **[V5.2.7 Universal](https://github.com/PCIEARIA/A6400-Extra-Menu/releases/tag/v5.2.7-universal)（最後支持選單觸控版）**<br>`package=ac3da60cc74f5cf1` | **最後一個內建「選單全觸控（MTF2 v3）」的版本**；含長按 `MENU` 一鍵召喚透明 LUT、5 點全管線 ISP 保活與半按快門自動鎖定、純 RAM `5GHz Wi-Fi`、`螢幕 60fps` 與關機還原防 `CamShadow`。 |
| **V4.3 SLEM (`hany`)**<br>`With Touch / With no Touch` + `Sound Lite` | 哈蘇 2×2 田字格浮層選單、SD 卡永久「套色相冊」（16 槽位 RAM 秒開 + EXIF 自動轉正）、雙重曝光 1.7MP 防 OOM、開機包 `gzip` 瘦身 52%，並收錄 Sound Lite 純淨快門音分支。 |
| **V4.1 – V4.2.1 SLEM** | 100% 保留原廠回看相簿（`▶`）＋ `240×160` 零閃屏即時預覽、`12MP 超清`、雙重曝光與原生 MENU 觸控（MTF2）。 |
| **V3.9 SSLF** | `picojpeg.c` 位元等價倍速最佳化（無 NEON，`6MP decode_ms: 249 → 138 ms`）、多組 24 kHz Sony SDS 快門音、`--safe-serial` 與 A6100 支援。 |
| **V3.1 – V3.5.1 Fast SP** | 膠片細節（顆粒 `0–3` / 光暈開關）、`O(1)` 滑動視窗光暈與真半尺度 IDCT；實機 `1.7MP` `5.65~5.95 s`、`6MP` `17.49 s`。 |

</details>

<details>
<summary><b>點擊展開：歷代實機外觀與社群跨機身移植紀錄（A6100 / A6600 / A7R4A）</b></summary>

<br>

| 版本 / 機身 | 說明與實機畫面 |
| :--- | :--- |
| **V4.3 SLEM（2×2 田字格浮層）** | 哈蘇瑞士工業風 2×2 田字格、SD 卡永久套色相冊與雙重曝光。<br><img src="docs/images/a6400-extra-menu-v43-slem.jpg" alt="A6400 V4.3 SLEM" width="440"> |
| **V3.9 SSLF / V3.1 CLite / V3.2 Charo** | 4 列狀態 HUD 卡片外觀與早期自訂快門音介面。<br><img src="docs/images/a6400-extra-menu-v39-sslf.jpg" alt="V3.9 SSLF" width="215"> <img src="docs/images/a6400-extra-menu-v3-clite.jpg" alt="V3.1 CLite" width="215"> <img src="docs/images/a6400-extra-menu-v32-charo.jpg" alt="V3.2 Charo" width="215"> |
| **V1 Beta / V0 早期原型** | 最早期全屏純英文按鈕與 OSD 觸控試驗畫面。<br><img src="docs/images/a6400-extra-menu-camera.jpg" alt="V1 Beta" width="215"> <img src="docs/images/a6400-extra-menu-v0-early.jpg" alt="V0 Prototype" width="215"> |
| **社群跨機身實機點亮紀錄** | Sony **α6100**（感謝 ASFC-CYJ）、**α6600**（感謝 子康）、**A7R4A** 移植驗證。<br><img src="docs/images/a6100-extra-menu-camera.jpg" alt="Sony a6100" width="215"> <img src="docs/images/a6600-extra-menu-camera.jpg" alt="Sony a6600" width="215"> <img src="docs/images/community-a7r4a-film-menu.jpg" alt="Sony A7R4A" width="215"> |

</details>

---

## 🛠️ 本地測試與原始碼編譯

**V5.5.0-SELDv1（Tab 7 原生 11 模組）核心源碼現已同步開源於 [`v5-tab7/`](v5-tab7/)**（包含 `core_qemu.c`、`double_exp.c`、`dexp_worker.cpp`、`silent_shutter_unlock.c`、`cine422.c`、`safe_reset.c`、`film_sim_tab7.c`、`shutter_sound.c`、`sd_raw_reader.h`、`cube2a6400.py`、色彩還原與打包腳本），免 Sony 原廠二進位即可用 Zig 從源碼重現編譯；主機端測試僅在暫存目錄運作，**不會連接相機、修改記憶體或掛載 SD 卡**：

```sh
git clone https://github.com/PCIEARIA/A6400-Extra-Menu.git
cd A6400-Extra-Menu
python3 -m unittest discover -p 'test_*.py' -v
python3 tools/check_public_tree.py

# 從源碼完整重現編譯 V5.3.0 Tab 7（需 Python 3.10+ 與 zig / pip install ziglang）
sh v5-tab7/tools/build_tab7.sh
```

---

## 💬 社群交流群

歡迎加入官方 QQ 交流群，分享膠片樣片、交流自訂 `.cube` LUT、回報測試進度與安裝排錯：

- **QQ 交流群號**：`1067950967`
- **入群密碼（驗證問題答案）**：`PCIE0701`

---

## ☕ 贊助支持與捐贈鳴謝榜

本專案 **100% 免費開源**，不設任何付費解鎖限制。如果這個專案讓你的老相機煥發新生，歡迎透過 **GitHub Sponsors** 或下方**微信讚賞碼**請作者喝杯咖啡，支持後續機身實測與長期維護（贊助方式詳見 [SPONSOR.md](SPONSOR.md)）：

> 💖 **特別感謝熱心贊助支持者（完整鳴謝榜見 [DONORS.md](DONORS.md)）**：
> **那岸邊浪千疊** · **槿澄** · **995** · **Nuts** · **ing** · **冇錢** · **雲虎** · **達叔** · **溜出來看一眼** · **HYZVT** · **Jovelo** · **艾爾.李斯特.x** · **衝** · **阿傑** · **links Hong** · **fly** · **路漫** · **\*** · **慎独** · **派大超** · **Hong fly** · **alwaysonline** · **无敌毛线团** · **H.** · **Ljw** · **纸短情长。** · **猫 吉-** · **魏** · **C137** · **Kexi\_** · **枫🍁** · **BT** · **读和不读🛵 💭ᯤ³ᴳ⁺** · **附子** · **DaBang** · **梅花** · **匿名人士 × 4** 🙏

<p align="center">
  <a href="https://github.com/sponsors/PCIEARIA"><img src="https://img.shields.io/badge/Sponsor%20%40PCIEARIA-GitHub%20Sponsors-ea4aaa?style=for-the-badge&logo=githubsponsors&logoColor=white" alt="Sponsor @PCIEARIA on GitHub" /></a>
</p>

<p align="center">
  <img src="docs/images/wechat-sponsor.jpg" alt="微信讚賞碼" width="210" />
</p>

## 📜 授權與特別致謝

- **授權條款**：本專案新增程式碼採 **[PolyForm Noncommercial 1.0.0](LICENSE)**（個人非商業使用完全免費，中文重點見 [授權說明](docs/授權說明.md)）；第三方 MIT / Public Domain 元件（`picojpeg`、`jpge` 等）聲明見 [THIRD_PARTY.md](THIRD_PARTY.md)。
- **代碼貢獻者**：感謝 **[miaodaxia80-droid (@miaodaxia80-droid)](https://github.com/miaodaxia80-droid)**（[Issue #34](https://github.com/PCIEARIA/A6400-Extra-Menu/issues/34) / [PR #35](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/35) 關機原廠 ISP 還原與 `SafeReset` 加固）、**[Merlin218 (@Merlin218)](https://github.com/Merlin218)**（[PR #27](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/27) 修復長按 `C1`/`C2` LUT 快捷鍵雙事件打斷與狀態機強化）、**[晓风晨语 (@dawnwindyj)](https://github.com/dawnwindyj)**（[PR #25](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/25) Sony ILCE-6100 FW 1.00 Tab 7 移植、長按快捷鍵防連發修復與 `v5.3.2` S-Log/PP 真機反彙編驗證）、**[wenxixixi-miao (@wenxixixi-miao)](https://github.com/wenxixixi-miao)**（[Issue #16](https://github.com/PCIEARIA/A6400-Extra-Menu/issues/16) / [PR #17](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/17) macOS Apple Silicon 免 Windows 部署驗證）、**[CloudTiger666 (Even)](https://github.com/CloudTiger666)**（[PR #15](https://github.com/PCIEARIA/A6400-Extra-Menu/pull/15) 永久 SD 套色相冊）。
- **特別致謝**：感謝 **那岸邊浪千疊**（A7R4 實機配合適配與大額度捐贈）、**ASFC-CYJ**（α6100 實測與 `--safe-serial`）、**阿杰**（Windows 驅動、升級實戰筆記與 `V5.3.0` 2021 機身實測）、**子康**（α6600 實機驗證與紫色 Multi 15 針硬體救磚實戰）、**杰**（α6400 Tab 7 實機點亮與 2021 `libObj.so` 偏移定位）、**杜**（多版本實機測試回饋）、**links**（`V5.2.6–V5.3.0` 實機除錯與快捷鍵防衝突指南）、**Jovelo**（`V5.3.0` 多輪實機與連拍測試回饋）、**十一**、**2010**、**活死人**（實機點亮、螢幕校色與彈窗影片測試）、**[@lizhijiang](https://github.com/lizhijiang)**（Issue #32/#33 程式碼審查除錯）、**[@ibka512](https://github.com/ibka512)**（Issue #36 打包腳本回報）以及所有社群貢獻者（完整名單見 [ACKNOWLEDGEMENTS.md](ACKNOWLEDGEMENTS.md)）。
- Sony、Kodak、Fujifilm、CineStill 等商標僅用於描述相容性與色彩模擬風格，本專案與上述公司無官方關聯。
