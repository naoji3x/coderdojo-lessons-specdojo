---
specdojo:
  id: prj-0001:pjr-acmp-devcontainer-volumes
  type: project
  status: draft
  rulebook: specdojo:pjr-rulebook
  part_of:
    - prj-0001:pjr-index
  item_type: todo
  item_status: open
  priority: medium
  difficulty: medium
  owner: DEV
  registered_at: "2026-12-05T10:19:44Z"
  due_on: "2026-12-17"
---

# PJR-ACMP Dev Container の worktree と node_modules を volume に置く

## 1. 概要

0.12.0 の Dev Container の雛形（PJR-37YQ）は、exec の worktree の置き場（`worktree_base`）と `node_modules` を named volume に置き、ホストと共有するフォルダの遅さを避ける。今の `.devcontainer/` は手で足した設定が多く、`devcontainer scaffold --force` で作り直すとそれらが消えるため、高速化の部分だけを今のファイルに足す。

## 2. 入力

- `devcontainer scaffold --force` は使わない。作り直すと、ポートの設定、日本語のフォント（`fonts-noto-cjk`）、GitHub CLI、VS Code の拡張と設定、YAML の schema、Node 24 のイメージ、`gh` の volume、Playwright の Chromium の導入が消えるため（2026-12-05 に scratchpad で生成して確かめた）。
- 足す内容は、0.13.0 の `devcontainer scaffold --provider claude,codex,opencode,antigravity --editor emacs,vim --ollama --tmux --workspace-name coderdojo-lessons-workspace` が生成するものに合わせる。
- 隣の `coderdojo-lessons`（教材のリポジトリ）の `node_modules` は対象にしない。
- 実装の前に PJR-7DZE を流し、PJR-VZAC の確認を済ませる。

## 3. 完了条件

- `.devcontainer/devcontainer.json` の `mounts` に、次の 3 つの volume を足す。既存の項目は変えない。
  - `source=coderdojo-lessons-specdojo-specdojo-worktrees,target=/workspaces/coderdojo-lessons-workspace/coderdojo-lessons-specdojo-worktrees,type=volume`
  - `source=coderdojo-lessons-specdojo-specdojo-node-modules,target=/workspaces/coderdojo-lessons-workspace/${localWorkspaceFolderBasename}/node_modules,type=volume`
  - `source=coderdojo-lessons-specdojo-specdojo-gemini,target=/home/node/.gemini,type=volume`
- `.devcontainer/post-create.sh` で、volume の持ち主をそろえる処理（`~/.gemini` を含む）と、`gc.worktreePruneExpire never` の設定を、0.13.0 の雛形の「Workspace volumes and dependencies」と同じ形で足す。
- `post-create.sh` の `npm install` を、`node_modules/.package-lock.json` が無いとき（空の volume）だけ `npm ci --no-audit --no-fund` を流す形に替える。Playwright の Chromium の導入は残す。
- `bash -n .devcontainer/post-create.sh` が通り、`devcontainer.json` がコメント付きの JSON として読める。
- 作り直した後に、利用者が次を確かめる。`node_modules` と worktree の置き場が volume になっている（`df` や `mount` で確かめる）。`npx specdojo --version` が動く。`exec run --register --worktree` が 1 回成功する。
- 作り直した後の注意（ホストから `node_modules` と worktree が見えなくなること、版を上げたときは手で `npm ci` を流すこと）を、個票の対応結果に書く。

## 4. 作業内容

| No  | 作業                                                | 担当   | 状態 | メモ |
| --- | --------------------------------------------------- | ------ | ---- | ---- |
| 1   | `devcontainer.json` の `mounts` に volume を足す    | _TODO_ | open | -    |
| 2   | `post-create.sh` に volume の処理と `npm ci` を足す | _TODO_ | open | -    |
| 3   | コンテナを作り直して確かめる                        | indie  | open | -    |

## 5. 対応結果

-

## 6. 関連ドキュメント

- [[prj-0001:pjr-vzac-specdojo-0-13-0]]: 0.13.0 への更新。devcontainer は範囲の外にした。
