# Manufacturing DX Agents Project

## プロジェクト概要
製造業の品質管理経験5年以上のエンジニアが、「製造業×IT」の専門家として独立するための支援エージェント群。

## エージェント一覧
以下のエージェントが `.claude/agents/` に配置されています。
自動起動のほか、名前またはスラッシュコマンドで呼び出せます。

| エージェント名 | トリガー例 | スラッシュコマンド |
|---|---|---|
| x-post-agent | 「投稿を作って」「Xのネタ」 | - |
| x-reply-agent | 「Xのリプライを作って」「この投稿に返信したい」 | - |
| memo-to-db-agent | 「メモをDBに」「課題を記録」 | - |
| cs-proposal-agent | 「提案文を作って」「この案件に応募」 | - |
| issue-analyst-agent | 「課題を分析して」「ツール化候補」 | - |
| portfolio-writer-agent | 「ポートフォリオを書いて」「営業資料」 | - |
| x-data-analyzer-agent | 「XのCSVを分析」「投稿効果を確認」 | - |
| dx-news-agent | 「今週のDXニュース」「ニュースから投稿ネタ」 | - |
| linkedin-post-agent | 「LinkedIn投稿を作って」「LinkedIn用に書いて」 | - |
| linkedin-reply-agent | 「LinkedInのコメントを書いて」「この投稿に返信したい」 | - |
| lancers-setup-agent | 「Lancers登録したい」「プロフィールを作って」「単価を上げたい」「実績の増やし方」 | - |

## 戦略文書（すべてのエージェントの基盤）
- docs/01_positioning.md — ポジショニング定義書
- docs/02_x_strategy.md — X投稿戦略書
- docs/03_cs_strategy.md — クラウドソーシング提案戦略書
- docs/04_issue_db_guide.md — 製造業課題DBガイド
- docs/05_lancers_roadmap.md — ランサーズ攻略ロードマップ（何をいつ）
- docs/06_lancers_rules.md — ランサーズ運用ルール集（どうやるか：A取引安全/Bクライアント分類/Cプロフ運用/D提案差別化/E単価/Fパッケージ）
- docs/cs/ — クラウドソーシング運用手順書（セットアップ・日次・提案・レビュー）

## 共通ルール
1. **機密厳守**: 社名、製品名、アプリの具体的仕様は絶対に出力しない
2. **現場目線**: すべての出力は「製造業の現場を知っている人」の視点で書く
3. **実用優先**: 完璧よりも「すぐ使える」を優先する
4. **戦略文書参照**: 各エージェントは必ず指定された戦略文書を参照してから出力する

## 作業原則（このプロジェクト固有）

### エージェントの使い方
- エージェントは `.claude/agents/` に配置済み。Claude Code が自動認識する
- 手動で指定する場合: 「x-post-agent を使って」のように名前で呼び出す
- スラッシュコマンドも利用可能: `/daily`（曜日別タスク）, `/weekly`（週次レビュー）

### Notion MCP の使用制限
- 1セッションあたりの Notion MCP 呼び出しは最小限に（目安: 合計20kトークン以内）
- 課題DB一括登録は1セッションで最大5件まで。超える場合は /clear してから継続
- notion-update-data-source を使う際は必ずステップ①→②→③を完了させる（ステップ③は失敗時も必須）

### コンテキスト管理
- トークンが60kを超えたら /clear + /catchup でリセット
- 長い作業の前に /dev-docs で plan/context/tasks ファイルを作成する
