---
name: dev-docs
description: Planning Mode 完了後に呼ぶ。.claude/sessions/<branch>/ に plan.md / context.md / tasks.md を作成する。Document & Clear パターンの起点。
user-invocable: true
disable-model-invocation: true
argument-hint: "[task-name]"
---

# Dev Docs 作成

## Step 1: 保存先の決定

```bash
MAIN_WORKTREE=$(git worktree list | head -1 | awk '{print $1}')
BRANCH=$(git branch --show-current)
```

- `$ARGUMENTS` が指定されている場合はそれをタスク名として使う
- 指定がない場合は `$BRANCH` をタスク名として使う
- 保存先: `$MAIN_WORKTREE/.claude/sessions/<task-name>/`

---

## Step 2: 3ファイルの作成

### plan.md — 実装計画（計画変更時のみ更新）

Planning Mode で合意した内容をそのまま記録する。

```
# <task-name> — 実装計画

## 採用したアプローチと理由

## 実装順序

## 制約 / 注意点
```

### tasks.md — 作業チェックリスト（セッションごとに更新）

```
# <task-name> — Tasks

## 未完了
- [ ] タスク1

## 完了

## 後処理

すべてのタスクが完了（全 `[x]`）したら:
1. 実装内容（変更ファイル一覧 + 概要）をユーザーに提示して確認を求める
2. 修正が必要な場合 → 修正後に 1 に戻る
3. ユーザーが「問題なし」と確認したら:
   → 「`.claude/sessions/<branch>/` のセッションファイル（tasks.md / plan.md / context.md）を削除しますか？」とユーザーに確認する。
   → 了承された場合のみ以下を実行する:
      `rm -rf "$MAIN_WORKTREE/.claude/sessions/$BRANCH"`
```

### context.md — 設計判断・発見事項の累積（追記型）

最初は空でよい。作業中に発見した判断・注意点をここに追記していく。

```
# <task-name> — Context

## 設計判断

## 発見した問題 / 注意点

## 次のセッションで最初にやること
```

---

## Step 3: 完了報告

作成したファイルの絶対パスと各ファイルの概要を報告する。
