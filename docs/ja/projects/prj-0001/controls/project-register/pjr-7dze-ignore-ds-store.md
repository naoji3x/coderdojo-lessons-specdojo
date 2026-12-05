---
specdojo:
  id: prj-0001:pjr-7dze-ignore-ds-store
  type: project
  status: ready
  rulebook: specdojo:pjr-rulebook
  part_of:
    - prj-0001:pjr-index
  item_type: todo
  item_status: done
  priority: medium
  difficulty: easy
  owner: DEV
  registered_at: "2026-12-05T10:19:40Z"
  due_on: "2026-12-17"
  completed_at: "2026-12-05T10:55:44Z"
  conclusion: .gitignore に .DS_Store を足し、git status に出なくなった。agy の neon-executor で exec run が成功し、0.13.0 の統合を確かめた
---

# PJR-7DZE .DS_Store を git の管理から外す

## 1. 概要

macOS が作る `.DS_Store` が、作業ツリーに git の管理外のファイルとして出ている（リポジトリの直下と `.specdojo/` の下）。`.gitignore` に足して、`git status` に出ないようにする。

## 2. 入力

- 0.13.0 に上げた後の `exec run --register` と、`specdojo agent launch` の形に直した agy の executor の動作確認を兼ねる（PJR-VZAC）。
- executor は `flash-executor`（agy）で流す。

## 3. 完了条件

- `.gitignore` に `.DS_Store` を足す。どの階層の `.DS_Store` にも当たる書き方にし、何のための行かを日本語のコメントで 1 行添える。
- `git status --porcelain` に `.DS_Store` が出ない。
- `.gitignore` のほかのファイルを変えない。既存の `.gitignore` の行を消したり並べ替えたりしない。
- `.DS_Store` のファイル自体は消さない（git の管理の外のファイルで、利用者の環境のものである）。

## 4. 作業内容

| No  | 作業                                                           | 担当           | 状態 | メモ                                                                                    |
| --- | -------------------------------------------------------------- | -------------- | ---- | --------------------------------------------------------------------------------------- |
| 1   | `.gitignore` に `.DS_Store` を足す                             | flash-executor | done | `.gitignore` 末尾に日本語コメントと `.DS_Store` を追記                                  |
| 2   | `git status --porcelain` に `.DS_Store` が出ないことを確かめる | flash-executor | done | `git status --porcelain` と `git check-ignore -v` で各階層の `.DS_Store` 除外を確認済み |

## 5. 対応結果

- `.gitignore` の末尾に日本語のコメント 1 行と `.DS_Store` を追記した。既存の行は変更・削除・並べ替えしていない。
- `git check-ignore -v .DS_Store .specdojo/.DS_Store docs/.DS_Store` で全階層の `.DS_Store` が `.gitignore` の 20 行目に一致することを確認した。
- `git status --porcelain` に `.DS_Store` が出ないことを確認した（`.DS_Store` ファイル自体は削除していない）。

## 6. 関連ドキュメント

- [[prj-0001:pjr-vzac-specdojo-0-13-0]]: 0.13.0 への更新。この項目の run で、統合の後の動作を確かめる。
