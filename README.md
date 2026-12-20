# 現代韓語入門

[現代韓語入門](./main.typ) 是一套使用 [Typst](https://typst.app/) 編寫的韓語自學讀本。內容以繁體中文為主要解說語言，搭配韓文、IPA 國際音標與中文翻譯，循序引導初學者建立韓語發音與實際溝通能力。

## 教學特色

- **情境式教學**：將詞彙、句型與表達放入具體的人際互動和場合中，讓讀者在連貫的對話裡理解語言的實際用法。
- **人物導向對話**：透過固定人物與連貫情境，觀察不同關係、身分和場合下的語氣與表達差異。
- **發音與表達並列**：同時提供韓文、中文解釋與 IPA 讀音，並對照書寫形式與實際口語，幫助讀者建立正確發音。
- **規則與速查表並重**：正文之外整理重點規則與速查表，方便理解脈絡，也方便複習查閱。
- **生活化練習**：鼓勵讀者把學到的表達套用到日常互動，依不同對象與場合練習合宜的應對方式。

## 專案結構

```text
.
├── main.typ                 # 主入口與封面、目錄、正文章節組合
├── main.pdf                 # 編譯產出的 PDF
├── assets/
│   └── kovrilo.webp         # 封面圖片
├── src/
│   ├── front/
│   │   └── preface.typ      # 前言
│   ├── main/
│   │   ├── chapter_1.typ    # 第一章
│   │   ├── chapter_2.typ    # 第二章
│   │   ├── chapter_3.typ    # 第三章
│   │   ├── chapter_4.typ    # 第四章
|   |   └── ...
│   └── appendix/
|       ├── biblio.yml       # 參考文獻
│       └── ...
└── template/
    ├── lib.typ              # 頁面、字體、標題與通用模板
    ├── flag.svg             # 提醒區塊圖示
    └── flag.typ             # 用來渲染 flag.svg 的 Typst 源代碼
```

## 環境需求

- [Typst](https://github.com/typst/typst) 0.15.1 或相容版本
- 以下建議字體：
  - `Noto Serif`
  - `Noto Sans`
  - `Noto Serif TC/KR`
  - `Noto Sans TC/KR`
  - `Noto Sans Mono`
  - `Charis SIL`

若尚未安裝字體，請解壓倉庫中的 [fonts.zip](/fonts.zip) 壓縮包，下載相應字體。

## 編譯

在專案根目錄執行：

```
typst compile main.typ main.pdf
```

也可以啟用即時監看：

```
typst watch main.typ main.pdf
```

輸出檔案預設為 [main.pdf](./main.pdf)。

### Tinymist 編輯器設定

本專案以 `main.typ` 為主文件。`.vscode/settings.json` 已設定 `"tinymist.projectResolution": "lockDatabase"`，搭配專案根目錄的 `tinymist.lock`，讓 Tinymist 從 `src/` 下任何檔案編輯時，都能解析到 `main.typ` 中的 `#bibliography` 與引用標籤，避免單檔模式下誤報。若日後調整主文件結構，可在專案根目錄重新產生鎖定檔：

```sh
tinymist compile --save-lock main.typ main.pdf
```

## 編輯方式

- 修改封面、章節與參考文獻的組合順序：`main.typ`
- 修改各章內容或新增章節：`src/main/`
- 修改前言：`src/front/preface.typ`
- 修改參考文獻：`src/appendix/biblio.yml`
- 修改全書字體、頁面與標題樣式：`template/lib.typ`

新增章節後，可在 `main.typ` 中加入相應的 `#include`，並依需要加入目錄與參考文獻條目。

## 參考資料

本書參考國立國語院公開詞典與標準發音資料，以及 Ho-min Sohn、Ross King、Jaehoon Yeon 與 Young A Cho 等人的韓語語言學著作及教學教材。完整條目請見 [src/appendix/biblio.yml](./src/appendix/biblio.yml)。

## 作者

Makoto Lernanto（https://gitcom.com/makoto-lernanto/）