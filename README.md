# Codex Base Settings

Codex の複数環境で共有する基本設定を管理するリポジトリである。

## 管理対象

- `AGENTS.md`: 全環境で共有する基本指示。`~/.claude` リポジトリの `docs/agent-instructions.src.md` から生成するため直接編集しない（手順は同リポジトリの `docs/codex-sync.md`）
- `rules/default.rules`: 承認済みコマンドの共通ルール
- `skills/`: Git で追跡するユーザー追加 Skill
  - `code-review`
  - `context-compactor`
  - `doc-rules`
  - `git-commit-assistant`
  - `journal-manager`
  - `knowledge-manager`
  - `refactoring`
  - `release`
  - `test-executor`
- `config.example.toml`: `config.toml` の共有可能なテンプレート

## 管理対象外

- `auth.json`: 認証情報
- `config.toml`: 絶対パスなど環境依存の設定
- `sessions/`, `history.jsonl`, `log/`, `logs_*.sqlite*`, `state_*.sqlite*`: 履歴・ログ・状態
- `cache/`, `models_cache.json`, `.tmp/`: キャッシュ・一時ファイル
- `skills/.system/`: Codex が配布する system skill
- `skills/` 直下のベンダー配布 Skill（Cloudflare 系など）: 配布元が更新するため追跡しない

## 共有 Knowledge

Claude / Codex で共有する汎用知識は Obsidian Vault の `RESOURCES/AI_KNOWLEDGE/` に置く。Codex 側には実体を持たせず、`AGENTS.md` から必要時だけ参照する。

## 新しい環境での使い方

1. このリポジトリを `$CODEX_HOME` として使う場所に配置する。
2. `config.example.toml` を参考に、各環境で `config.toml` を作成する。
3. `auth.json` は各環境で Codex のログイン手順に従って作成する。
4. プロジェクト固有の trust 設定は各環境の `config.toml` にだけ追加する。

## 注意

`.gitignore` は原則すべてを無視し、共有対象だけを明示的に許可する。新しい共有ファイルを追加する場合は、秘密情報・履歴・環境依存パスが含まれないことを確認してから許可する。
