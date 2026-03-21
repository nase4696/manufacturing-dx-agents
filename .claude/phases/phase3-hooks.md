# Phase 3: フックの設定

## 追加するフック

---

### 3-A: PostToolUse — Notion 登録後の安全確認（非ブロッキング）

`settings.local.json` に追加:

```json
{
  "permissions": {
    "allow": [
      "mcp__notion__notion-create-database",
      "mcp__notion__notion-create-pages",
      "mcp__notion__notion-fetch",
      "mcp__notion__notion-update-data-source"
    ]
  },
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "mcp__notion__notion-create-pages",
        "hooks": [
          {
            "type": "command",
            "command": "echo '⚠️  Notion登録確認: タイトル列は「ID」に戻っていますか？ notion-update-data-source で「名前」→「ID」にリネームしてください（agents/02_memo_to_db.md のステップ③）'"
          }
        ]
      }
    ]
  }
}
```

---

### 3-B: UserPromptSubmit — エージェント自動アクティベーション

`.claude/hooks/agent-activator.sh` を作成し、`settings.local.json` の `UserPromptSubmit` から呼び出す。

**スクリプト内容** (`.claude/hooks/agent-activator.sh`):

```bash
#!/bin/bash
# ユーザーの入力を読み取り、該当エージェントのヒントを出力する
PROMPT=$(cat)

hint=""

# X投稿関連
if echo "$PROMPT" | grep -qiE '投稿|ネタ|X|tweet|ツイート'; then
  hint="🎯 AGENT HINT: x-post-agent が対応できます（.claude/agents/x-post-agent.md 参照）"
fi

# 課題DB登録関連
if echo "$PROMPT" | grep -qiE 'メモ|課題|DB|登録|Notion|データベース'; then
  hint="🎯 AGENT HINT: memo-to-db-agent が対応できます（.claude/agents/memo-to-db-agent.md 参照）"
fi

# CS提案関連
if echo "$PROMPT" | grep -qiE '提案|案件|応募|クラウド|ランサ|ワークス'; then
  hint="🎯 AGENT HINT: cs-proposal-agent が対応できます（.claude/agents/cs-proposal-agent.md 参照）"
fi

# 分析関連
if echo "$PROMPT" | grep -qiE '分析|アナリ|ツール化|アプリ化|CSV'; then
  hint="🎯 AGENT HINT: issue-analyst-agent または x-data-analyzer-agent が対応できます"
fi

# ポートフォリオ関連
if echo "$PROMPT" | grep -qiE 'ポートフォリオ|営業資料|プロフィール|自己紹介'; then
  hint="🎯 AGENT HINT: portfolio-writer-agent が対応できます（.claude/agents/portfolio-writer-agent.md 参照）"
fi

# ニュース関連
if echo "$PROMPT" | grep -qiE 'ニュース|DX|最新|トレンド'; then
  hint="🎯 AGENT HINT: dx-news-agent が対応できます（.claude/agents/dx-news-agent.md 参照）"
fi

if [ -n "$hint" ]; then
  echo "$hint"
fi
```

**settings.local.json への追加**:
```json
"UserPromptSubmit": [
  {
    "hooks": [
      {
        "type": "command",
        "command": "cat | bash /Users/arikawasena/独立戦略用/.claude/hooks/agent-activator.sh"
      }
    ]
  }
]
```

> **注意**: UserPromptSubmit フックは stdin からプロンプトを受け取る。
> スクリプトは非ブロッキング（ヒントを出すだけ）。

---

## 完了チェック
- [ ] `settings.local.json` に PostToolUse フック追加
- [ ] `.claude/hooks/agent-activator.sh` 作成
- [ ] `settings.local.json` に UserPromptSubmit フック追加
- [ ] フックの動作確認（メモを入力してヒントが出るか）
