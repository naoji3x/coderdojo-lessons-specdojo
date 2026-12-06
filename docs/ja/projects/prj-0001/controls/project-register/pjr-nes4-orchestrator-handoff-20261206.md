---
specdojo:
  id: prj-0001:pjr-nes4-orchestrator-handoff-20261206
  type: project
  status: draft
  rulebook: specdojo:pjr-rulebook
  part_of:
    - prj-0001:pjr-index
  item_type: handoff
  item_status: open
  priority: medium
  owner: specdojo-orchestrator
  registered_at: "2026-12-06T13:22:44Z"
  due_on: null
---

# PJR-NES4 オーケストレーターの引き継ぎ（2026-12-06、volume 化とスライドの見出しの後）

## 1. 引き継ぎ元と先

volume 化（PJR-ACMP）とスライドの見出し（PJR-V8J8）を close した後の引き継ぎ。push の残りと、本家への回答の扱い、回避策の後片付けを伝える

## 2. 有効な承認の範囲

- 利用者から先に受けている承認はない。状態やファイルを変える操作は、本体の決まりどおり、その都度承認を得る。
- push は `guarded-push` で行える。このセッションでは利用者が手で push していた。

## 3. 進行中

-

## 4. 判断待ち

-

## 5. 注意点

- このセッションで済んだこと:
  - PJR-ACMP（Dev Container の volume 化）を close した。
  - PJR-V8J8（スライドの見出しの H1 化と教材の markdownlint）を close した。
  - オーケストレーターの運用メモ `pm-orchestrator-playbook` を作り、`develop` に merge した。
  - PJR-VZAC の「気づいたこと」の誤りを訂正した。
- 本家の PJR-PCBP（update の比較の見落とし）は、利用側の出力の読み誤りで、不具合ではなかった。本家への回答（reject の依頼と、確認の 4 点）は、利用者が本家のオーケストレーターへ伝える形で渡した。伝わったかは確かめていない。
- push の残り（2026-12-06 の時点）:
  - `project/prj-0001/develop` は、PJR-V8J8 の close までの記帳と、この handoff の起票が GitHub より先に進んでいる。
  - 教材リポジトリの `develop` は push 済み。
- 手元に、merge 済みのブランチが残っている。利用者が `git branch -d` で消すと伝えてある。
  - 教材リポジトリ: `feature/prj-0001/markdownlint-rc`
  - このリポジトリ: `feature/prj-0001/devcontainer-volumes`、`feature/prj-0001/orchestrator-playbook`
- 本家の同期の worktree（`worktrees/.sync/.../worktree`）に、本家の `node_modules` への symlink を回避策として置いたままである（本家 PJR-3ZT2）。本家で直ったら消す。
- Claude のログインは 2026-12-10〜12-13 に切れる。それまでに利用者が `claude auth login` で入り直す必要がある。切れると、Claude の executor と reporter が使えなくなる。
- 止まり方と完了条件の書き方の知見は、運用メモ（`where playbook`）へ移した。

## 6. 関連ドキュメント

- _TODO_: 根拠・影響先・追跡先を `[[doc-id]]` 形式で記載する。
