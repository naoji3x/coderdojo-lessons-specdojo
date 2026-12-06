---
specdojo:
  id: prj-0001:pjr-acmp-devcontainer-volumes
  type: project
  status: ready
  rulebook: specdojo:pjr-rulebook
  part_of:
    - prj-0001:pjr-index
  item_type: todo
  item_status: done
  priority: medium
  difficulty: medium
  owner: DEV
  registered_at: "2026-12-05T10:19:44Z"
  due_on: "2026-12-17"
  completed_at: "2026-12-06T08:29:14Z"
  conclusion: worktree・node_modules・~/.gemini を volume に置き、作り直した後に volume の上での exec run の統合まで確かめた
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

| No  | 作業                                                | 担当                  | 状態 | メモ |
| --- | --------------------------------------------------- | --------------------- | ---- | ---- |
| 1   | `devcontainer.json` の `mounts` に volume を足す    | specdojo-orchestrator | done | -    |
| 2   | `post-create.sh` に volume の処理と `npm ci` を足す | specdojo-orchestrator | done | -    |
| 3   | コンテナを作り直して確かめる                        | indie                 | done | -    |

## 5. 対応結果

オーケストレーターが `feature/prj-0001/devcontainer-volumes` で実装した（`2eadf91`）。merge と、コンテナの作り直しの後の確認は利用者が行う。

### 実施内容

- `devcontainer.json` の `mounts` に、worktree・`node_modules`・`~/.gemini` の 3 つの volume を、完了条件のとおり足した。既存の項目は変えていない。何のための volume かを、コメントで添えた。
- `post-create.sh` の持ち主をそろえる一覧に `~/.gemini` を足した。
- `post-create.sh` に、0.13.0 の雛形の「Workspace volumes and dependencies」（volume の持ち主をそろえる処理と `gc.worktreePruneExpire never`）を足した。
- `npm install` を、空の volume のときだけ `npm ci --no-audit --no-fund` を流す雛形の形に替えた。Playwright の Chromium の導入は残し、その説明のコメントを volume の前提に直した。

### 確かめた結果

| 完了条件                                     | 結果                                                                                                    |
| -------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| `mounts` の 3 つの volume                    | コメントを除いて JSON として読み、10 個の volume に 3 つが入っていることを確かめた                      |
| `post-create.sh` の volume の処理と `npm ci` | 足した 2 つの部分が、scratchpad で生成した 0.13.0 の雛形と一字一句同じであることを確かめた              |
| 構文                                         | `bash -n .devcontainer/post-create.sh` が通った。`devcontainer.json` はコメント付きの JSON として読めた |
| 作り直した後の確認                           | 利用者が 2026-12-06 に作り直し、オーケストレーターが下の「作り直した後の確認」のとおり確かめた          |

作り直しても隠れる worktree が無いことも確かめた（`git worktree list` は主の作業ツリーだけ）。`coderdojo-lessons-specdojo-worktrees/prj-0001-PJR-17X8` は 10 月の run の残りで、git の worktree ではない。

### 作り直した後の確認

- `df -h` で、`node_modules`・`coderdojo-lessons-specdojo-worktrees`・`~/.gemini` が、ホストの `/run/host_mark` ではなく volume（`/dev/vda1`）の上にあることを確かめた。3 つとも持ち主は `node` だった。
- 空の volume に `npm ci` が流れ、`node_modules/.package-lock.json` ができていた。`npx specdojo --version` は `0.13.0` を返した。`gc.worktreePruneExpire` は `never` だった。Playwright の Chromium も入っていた。
- 利用者が `agy` にログインし直し、ログインの情報が `~/.gemini/antigravity-cli`（volume）に入ったことを確かめた。
- PJR-V8J8 の `exec run --register --worktree` で、worktree が `coderdojo-lessons-specdojo-worktrees/prj-0001-PJR-V8J8/` の volume の上に作られた。2 段（`sonnet-executor` と `sonnet-reporter`）の run が統合まで成功した（本体 `51ffdbd`、教材リポジトリ `8e2dd0b`）。それまでの run が止まったのは、完了条件と実行の指定の誤りによるもので、volume とは関係しない。

### 作り直した後の注意

- `node_modules` と `coderdojo-lessons-specdojo-worktrees` は volume になり、ホストからは見えなくなる。コンテナの外で `npx specdojo` などを使っていた場合は使えなくなる。
- コンテナを作り直しても `node_modules` の volume は残るため、specdojo などの版を上げたときは、コンテナの中で手で `npm ci` を流す。
- `~/.gemini` の volume は初めは空のため、作り直した後に一度 `agy` でログインし直す。以後は作り直しても残る。

## 6. 関連ドキュメント

- [[prj-0001:pjr-vzac-specdojo-0-13-0]]: 0.13.0 への更新。devcontainer は範囲の外にした。
