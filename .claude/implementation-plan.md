# Claude Code ベストプラクティス適用 実装計画

作成日: 2026-03-21
ステータス: 未着手
参考: https://rosmur.github.io/claudecode-best-practices/

---

## 背景・目的

現在の `/agents/*.md` は Claude Code の公式エージェント仕様に沿っていない。
- ファイルが `.claude/agents/` ではなくプロジェクトルートの `/agents/` にある
- frontmatter（name / description / tools / model / skills）がない
- エージェントとスキルが分離されていない（1ファイルに混在）
- 自動起動できない（CLAUDE.md の手動マッピングに依存している）

これをベストプラクティスに沿った構造に移行する。

---

## 完了後の目標状態

```
独立戦略用/
├── agents/                        ← 残す（バックアップ兼参照用）
└── .claude/
    ├── agents/                    ← NEW: Claude Code 公式エージェント
    │   ├── x-post-agent.md
    │   ├── memo-to-db-agent.md
    │   ├── cs-proposal-agent.md
    │   ├── issue-analyst-agent.md
    │   ├── portfolio-writer-agent.md
    │   ├── x-data-analyzer-agent.md
    │   └── dx-news-agent.md
    ├── skills/                    ← NEW: 詳細手順 + スラッシュコマンド
    │   ├── x-post/SKILL.md        ← /agents/01 の内容
    │   ├── memo-to-db/SKILL.md    ← /agents/02 の内容
    │   ├── cs-proposal/SKILL.md   ← /agents/03 の内容
    │   ├── issue-analyst/SKILL.md ← /agents/04 の内容
    │   ├── portfolio-writer/SKILL.md ← /agents/05 の内容
    │   ├── x-data-analyzer/SKILL.md ← /agents/06 の内容
    │   ├── dx-news/SKILL.md       ← /agents/07 の内容
    │   ├── post/SKILL.md          ← /post スラッシュコマンド
    │   ├── memo/SKILL.md          ← /memo スラッシュコマンド
    │   └── weekly/SKILL.md        ← /weekly スラッシュコマンド
    ├── hooks/
    │   └── agent-activator.sh
    ├── settings.local.json        ← 更新: フック追加
    └── phases/                    ← 実装詳細（フェーズ別）
        NOTE: .claude/commands/ は使わない（skills に統合済み）
        ├── phase1-agents.md
        ├── phase2-skills.md
        ├── phase3-hooks.md
        ├── phase4-commands.md
        └── phase5-claude-md.md
```

---

## フェーズ一覧

| フェーズ | 内容 | 優先度 | 詳細 |
|---|---|---|---|
| Phase 1 | エージェントファイルの移行（frontmatter追加） | 最高 | phases/phase1-agents.md |
| Phase 2 | スキルファイルの作成（詳細内容の移動） | 高 | phases/phase2-skills.md |
| Phase 3 | フックの設定（Notion安全確認 + 自動起動） | 高 | phases/phase3-hooks.md |
| Phase 4 | スラッシュコマンドの追加 | 中 | phases/phase4-commands.md |
| Phase 5 | CLAUDE.md の更新 | 中 | phases/phase5-claude-md.md |

---

## 実装順序と推奨セッション分割

### セッション 1（完了）
- [x] 実装計画ファイル（このファイル）を作成

### セッション 2（Phase 1 + 2）
- Phase 1: `.claude/agents/` に 7 ファイル作成 → phases/phase1-agents.md 参照
- Phase 2: `.claude/skills/` に 7 ファイル作成 → phases/phase2-skills.md 参照
- 完了後に `/clear`

### セッション 3（Phase 3 + 4）
- Phase 3: フック設定（settings.local.json + agent-activator.sh）→ phases/phase3-hooks.md 参照
- Phase 4: スラッシュコマンド作成 → phases/phase4-commands.md 参照
- 完了後に動作確認

### セッション 4（Phase 5 + 動作確認）
- Phase 5: CLAUDE.md 更新 → phases/phase5-claude-md.md 参照
- 全エージェントの起動テスト
- このファイルのチェックボックスを更新

---

## 動作確認チェックリスト（Phase 4 完了後）

- [ ] `/post` コマンドで投稿案が生成される
- [ ] `/memo テスト課題` でNotion形式に変換される
- [ ] 「投稿を作って」と入力したときに x-post-agent が自動起動する
- [ ] Notion登録後に「ID列確認」のリマインダーが表示される
- [ ] `/weekly` で今週の投稿計画が提示される

---

## 参考リンク・ファイル

- ベストプラクティス: https://rosmur.github.io/claudecode-best-practices/
- 参考実装: `/Users/arikawasena/work_app/free_work_dev/hyodo-corporate-site/.claude/agents/pr-workflow-agent.md`
- 既存エージェント（移行元）: `/Users/arikawasena/独立戦略用/agents/`
- 戦略文書: `/Users/arikawasena/独立戦略用/docs/`
