# LinkedIn運用基盤 作業管理ファイル

作成日: 2026-04-05 | 更新: 作業進行に合わせて更新

---

## 全体計画（概要）

| ステップ | 内容 | ステータス |
|---|---|---|
| Step 1 | LinkedIn投稿戦略書の作成（`docs/08_linkedin_strategy.md`） | **完了** |
| Step 2 | LinkedIn投稿エージェント・スキルの構築 | **完了** |
| Step 3 | 運用フロー統合（CLAUDE.md / daily / weekly / post_schedule） | **完了** |

**進め方のルール**:
- 各ステップ完了後、ユーザーが内容確認してから次ステップへ進む
- 本ファイルに次ステップの詳細タスクを追記していく形式で管理

---

## Step 1: LinkedIn投稿戦略書の作成（詳細タスク）

**参照リソース**:
- Notion「読み込み用」: https://www.notion.so/3380a95c9c0c801b9252f51c1c416ea0?source=copy_link
- `docs/02_x_strategy.md` — X戦略書（構成のベース）
- `docs/01_positioning.md` — ポジショニング定義
- `docs/07_linkedin_profile_guide.md` — プロフィール作成ガイド

**タスク一覧**:

- [x] 1-0. 作業管理ファイルの作成（このファイル）
- [x] 1-1. Notion MCP認証
- [x] 1-2. Notion「読み込み用」9ページの読み込み・要点整理
- [x] 1-3. X戦略書の構成確認・LinkedIn特有の差分洗い出し
- [x] 1-4. LinkedIn投稿戦略書のドラフト作成（`docs/08_linkedin_strategy.md`）
- [x] 1-5. 整合確認（既存LinkedInプロフィールガイドとの矛盾チェック）
- [x] 1-6. ユーザーレビュー・確認（ギブ系にプライベート可を追記して承認済み）

**Notion「読み込み用」の対象ページ（9ページ）**:
1. LinkedInの活用を始めよう
2. LinkedInの活用をさらに深める実践編
3. LinkedInについて
4. LinkedIn発信における大切な要素
5. 投稿トピックの探し方
6. 他者を応援するということ
7. 投稿において重要な「8つの要素」
8. 具体的な発信の技法
9. 投稿例

**Step 1 成果物**:
- `docs/linkedin_strategy_tasks.md`（本ファイル）
- `docs/08_linkedin_strategy.md`

---

---

## Step 2: LinkedIn投稿エージェント・スキルの構築（詳細タスク）

**参照リソース**:
- `docs/08_linkedin_strategy.md` — LinkedIn投稿戦略書（メイン参照）
- `docs/01_positioning.md` — ポジショニング定義
- `.claude/agents/x-post-agent.md` — X投稿エージェント（構成のベース）
- `.claude/skills/x-post/SKILL.md` — X投稿スキル（構成のベース）

**タスク一覧**:

- [x] 2-1. x-post-agent・x-postスキルの構成確認（ベースとして参照）
- [x] 2-2. LinkedIn投稿エージェント作成（`.claude/agents/linkedin-post-agent.md`）
- [x] 2-3. LinkedInスキル作成（`.claude/skills/linkedin-post/SKILL.md`）
- [x] 2-4. CLAUDE.mdにlinkedin-post-agentを追加
- [x] 2-5. ユーザーレビュー・確認（投稿スキル・エージェント承認済み）
- [x] 2-6. LinkedInエンゲージメントスキル作成（`.claude/skills/linkedin-daily/SKILL.md`）
- [x] 2-7. エンゲージメントログファイル作成（`docs/linkedin_engagement_log.md`）

**LinkedIn投稿エージェントの仕様（方針）**:
- x-post-agentと同様の対話型フロー（テンプレート選択 → 素材確認 → 生成 → チェックボックス管理）
- 参照戦略書: `docs/08_linkedin_strategy.md`（必須）、`docs/01_positioning.md`（必須）
- 出力仕様: 500〜2,000文字、テンプレートA〜Gに対応
- 機密保護ルールの遵守

**Step 2 成果物**:
- `.claude/agents/linkedin-post-agent.md`
- `.claude/skills/linkedin-post/SKILL.md`
- `.claude/skills/linkedin-daily/SKILL.md`
- `docs/linkedin_engagement_log.md`
- `CLAUDE.md`（linkedin-post-agent追加）
- `.claude/skills/weekly/SKILL.md`（LinkedIn完了率ステップ追加）
- `.claude/skills/daily/SKILL.md`（日曜セクションにlinkedin-daily案内追加）

---

---

## Step 3: 運用フロー統合（詳細タスク）

**タスク一覧**:

- [x] 3-1. `docs/post_schedule.md` のタイトルをX専用から共通化（「投稿スケジュール」）
- [x] 3-2. 運用ルールを「共通ルール / X投稿ルール / LinkedIn投稿ルール」に分離
- [x] 3-3. `## 今週のLinkedIn投稿` セクションを追加
- [x] 3-4. LinkedInテンプレートをテンプレートセクションに追加
- [x] 3-5. `linkedin_strategy_tasks.md` のステータスを全完了に更新

**Step 3 成果物**:
- `docs/post_schedule.md`（LinkedIn対応・X/LinkedIn分離）
