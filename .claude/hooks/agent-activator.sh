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
if echo "$PROMPT" | grep -qiE 'ココナラ|案件|応募|クラウド|ランサ|ワークス'; then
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
