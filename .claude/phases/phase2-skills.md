# Phase 2: スキルファイルの作成

## 概要
現在の `/agents/01_x_post_assistant.md` 〜 `/agents/07_dx_news_agent.md` の内容を
`.claude/skills/[name]/SKILL.md` に移動する。

エージェントファイルは「薄く」、スキルファイルに「詳細手順・テンプレート・ルール」を集約する。

---

## 各スキルの frontmatter

| スキル名 | disable-model-invocation | context |
|---|---|---|
| x-post | false | fork |
| memo-to-db | false | fork |
| cs-proposal | false | fork |
| issue-analyst | false | fork |
| portfolio-writer | false | fork |
| x-data-analyzer | false | fork |
| dx-news | false | fork |

> **注意**: `agent:` フィールドは使用しない。スキルはエージェントに読み込まれる詳細手順書であり、
> エージェント→スキルの単方向参照にすることで循環依存を防ぐ。

各 SKILL.md の先頭に以下の frontmatter を追加する:

```yaml
---
name: [スキル名]
description: [1行の説明]
disable-model-invocation: false
context: fork
---
```

---

## 移行マッピング

| 元ファイル | 移行先 |
|---|---|
| `/agents/01_x_post_assistant.md` | `.claude/skills/x-post/SKILL.md` |
| `/agents/02_memo_to_db.md` | `.claude/skills/memo-to-db/SKILL.md` |
| `/agents/03_cs_proposal.md` | `.claude/skills/cs-proposal/SKILL.md` |
| `/agents/04_issue_analyst.md` | `.claude/skills/issue-analyst/SKILL.md` |
| `/agents/05_portfolio_writer.md` | `.claude/skills/portfolio-writer/SKILL.md` |
| `/agents/06_x_data_analyzer.md` | `.claude/skills/x-data-analyzer/SKILL.md` |
| `/agents/07_dx_news_agent.md` | `.claude/skills/dx-news/SKILL.md` |

---

## 完了チェック
- [ ] `.claude/skills/x-post/SKILL.md` 作成（/agents/01 の内容 + frontmatter）
- [ ] `.claude/skills/memo-to-db/SKILL.md` 作成（/agents/02 の内容 + frontmatter）
- [ ] `.claude/skills/cs-proposal/SKILL.md` 作成（/agents/03 の内容 + frontmatter）
- [ ] `.claude/skills/issue-analyst/SKILL.md` 作成（/agents/04 の内容 + frontmatter）
- [ ] `.claude/skills/portfolio-writer/SKILL.md` 作成（/agents/05 の内容 + frontmatter）
- [ ] `.claude/skills/x-data-analyzer/SKILL.md` 作成（/agents/06 の内容 + frontmatter）
- [ ] `.claude/skills/dx-news/SKILL.md` 作成（/agents/07 の内容 + frontmatter）
