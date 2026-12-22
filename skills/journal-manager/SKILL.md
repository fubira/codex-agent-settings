---
name: journal-manager
description: "Writes and maintains work journals under WORK/ in the Obsidian vault. Use after an experiment or analysis produces a reading that has no permanent home yet, when the user asks to log work in the vault, and when consolidating or promoting existing journals. Do not use for ordinary implementation work, for progress logs the user did not ask for, or for findings that already have a destination."
---

# Journal Manager

**journal は恒久の置き場がまだ無い読みの待機場所。** 昇格しても残し、棚卸しで `archives/` へ移す。

## 置き場所

- **Path**: `WORK/{ORG}_{PROJECT}/journal/YYYY-MM-DD_HHmm_topic.md`（vault root は AGENTS.md の「Obsidian」節）
- 日付は JST。topic は短く

## 書く前に昇格先を探す

**先に恒久の置き場を探し、あればそちらへ直接書く。** journal に置くのは行き先が無いものだけ。

| 内容 | 置き場 |
|---|---|
| 会話をまたぐ運用状態・判断待ち | memory |
| 方法論・ルール・その根拠になる実測値 | `journal/` の親ディレクトリの知見ページ |
| 数値成績・セグメント分析 | 同上 |
| 毎回必要なプロジェクト固有の操作ルール | プロジェクトの AGENTS.md |
| 汎用的な解法 | `AI_KNOWLEDGE/`（`knowledge-manager` skill 経由） |
| コード差分 | 書かない（Git が持つ） |
| 作業ログ・進捗 | 指示されたときだけ `journal/` に書く |

## 書き方

- 1 ファイル 1 トピック。数値は表で
- 否定した命題（自分の誤りの記録）・検討経緯・将来予定は載せない。例外は「判断」の型で、選択肢と判断の理由を書く

### 型

**実験・分析**: 背景 → 条件 → 結果（数値表） → 読み → 次の行動
**判断**: 状況 → 選択肢 → 判断と理由 → 次の行動
**事故対応**: 事象 → 根本原因 → 対処 → 再発防止

## 昇格とアーカイブ

内容が恒久ページ・memory・ルールへ移ったら、journal の冒頭に「昇格済み（日付）→ 昇格先」を
書き足し、**ファイルは残す**。正本は昇格先で、この一行が正本の向きを示す。判断の流れを
1 枚で読み返せる価値は昇格後も残るので、昇格のたびに削除を提案しない。

active が 20 を超えたら棚卸しを提案する。見直し・棚卸しの手順:

1. active な journal を読み、次の基準で分類する。読むのは自分で行い、ファイルが多いときだけ調査を委譲する
   - **継続**: 唯一の情報源 / 進行中のテーマの最新分析 / 事故対応の記録。完了した事故でも再発防止の参照先なら継続
   - **アーカイブ**: 結論が他所に反映済み / 後の作業で置き換わった / 完了した TODO
   - **統合**: 同じテーマが 3 本以上続く / 問題の特定と解決が別ファイルに分かれている
   - **保留**: 「将来やる」と明記された調査テーマ（再開条件があるもの）
2. 分類を表で示し、承認を待つ。あわせて「書く前に昇格先を探す」の表で昇格先がある内容を挙げる
3. 承認後に実行する。アーカイブは `archives/` へ移す。統合は 1 本にまとめ、元を
   `archives/` へ移す。保留は関連ファイルを `deferred/` に 1 本へまとめ、再開条件を冒頭に
   書いて、元を `archives/` へ移す。journal は削除しない
4. 統合時も数値表と出典は落とさない

## ディレクトリ構成

```
{project}/journal/
├── *.md              # 昇格先が未定のもの
├── archives/         # 棚卸しで移した journal・統合前の原本
└── deferred/         # 保留トピック
```

`deferred/` は「いつか」ではなく具体的な再開条件を書く。
