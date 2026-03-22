#!/bin/bash
# ユーザーの入力を読み取り、該当エージェントのヒントを出力する
PROMPT=$(cat)

hints=()

# X投稿関連（単独「X」は除外）
if echo "$PROMPT" | grep -qiE '投稿|ネタ|tweet|ツイート'; then
  hints+=("🎯 AGENT HINT: x-post-agent が対応できます（.claude/agents/x-post-agent.md 参照）")
fi

# 課題DB登録関連（「分析」を含む場合は除外）
if echo "$PROMPT" | grep -qiE 'メモ|登録|Notion|データベース' && ! echo "$PROMPT" | grep -qiE '分析'; then
  hints+=("🎯 AGENT HINT: memo-to-db-agent が対応できます（.claude/agents/memo-to-db-agent.md 参照）")
fi

# CS提案関連
if echo "$PROMPT" | grep -qiE 'ココナラ|案件|応募|提案文|クラウド|ランサ|ワークス'; then
  hints+=("🎯 AGENT HINT: cs-proposal-agent が対応できます（.claude/agents/cs-proposal-agent.md 参照）")
fi

# 課題分析関連（複合パターンで精度向上）
if echo "$PROMPT" | grep -qiE '課題.*分析|ツール化|アプリ化'; then
  hints+=("🎯 AGENT HINT: issue-analyst-agent が対応できます（.claude/agents/issue-analyst-agent.md 参照）")
fi

# Xデータ分析関連
if echo "$PROMPT" | grep -qiE 'CSV.*分析|投稿.*分析|エンゲージメント|アナリティクス|投稿効果'; then
  hints+=("🎯 AGENT HINT: x-data-analyzer-agent が対応できます（.claude/agents/x-data-analyzer-agent.md 参照）")
fi

# ポートフォリオ関連
if echo "$PROMPT" | grep -qiE 'ポートフォリオ|営業資料|プロフィール|自己紹介'; then
  hints+=("🎯 AGENT HINT: portfolio-writer-agent が対応できます（.claude/agents/portfolio-writer-agent.md 参照）")
fi

# ニュース関連（単独「DX」は除外）
if echo "$PROMPT" | grep -qiE 'ニュース|DXニュース|DX.*最新|トレンド'; then
  hints+=("🎯 AGENT HINT: dx-news-agent が対応できます（.claude/agents/dx-news-agent.md 参照）")
fi

# デイリータスク関連
if echo "$PROMPT" | grep -qiE '今日のタスク|デイリー|日課|daily'; then
  hints+=("🎯 AGENT HINT: /daily スキルが対応できます（.claude/skills/daily/SKILL.md 参照）")
fi

if [ ${#hints[@]} -gt 0 ]; then
  for hint in "${hints[@]}"; do
    echo "$hint"
  done
fi
