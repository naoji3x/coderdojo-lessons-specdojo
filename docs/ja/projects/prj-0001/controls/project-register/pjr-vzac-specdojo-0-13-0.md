---
specdojo:
  id: prj-0001:pjr-vzac-specdojo-0-13-0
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
  registered_at: "2026-12-05T09:56:40Z"
  due_on: "2026-12-17"
---

# PJR-VZAC specdojo を 0.13.0 に上げる

## 1. 概要

specdojo を 0.9.2 から 0.13.0 に、`@specdojo/docs-lint`・`@specdojo/docs-site` も合わせて上げる。0.10.0〜0.13.0 で、本家へ起票した PJR-7KQT・PJR-FGKB・PJR-F6MC・PJR-QTZ7 の修正と、agy（Antigravity）の provider の復活（0.13.0、PJR-X0TD）が入った。廃止された起動の引数を直し、配ったファイルを新しい雛形にそろえる。

## 2. 入力

- 実装者はオーケストレーター（specdojo-orchestrator）とする（2026-12-05 の利用者の指示）。
- agy の member・alias・`package.json` の `orch:agy`・`orch:flash`・`orch:argon` は、0.13.0 で provider が戻ったため残す。
- `lefthook.yml` は Slidev の検査などを手で足しているため、今回は新しい雛形に置き換えない。新しい検査（`evidence-secret-scan` など）と `tools/` の新しいファイルは別の項目で扱う。
- `.devcontainer/devcontainer.json` は、`update` がコメント付きの JSON を比べられないため、今回は変えない。
- 作業は `feature/prj-0001/specdojo-0.13.0` で行い、merge と push は利用者が行う。

## 3. 完了条件

- `package.json` と `package-lock.json` で、`specdojo` が `^0.13.0`、`@specdojo/docs-lint` が `^0.6.0`、`@specdojo/docs-site` が `^0.9.0` になり、`npx specdojo --version` が `0.13.0` を返す。
- `.specdojo/exec-defaults.yaml` の `providers.antigravity.command_template` が、`specdojo agent launch --provider antigravity --role {mode} -- …` の形になり、`--dangerously-skip-permissions` を含まない。
- `.specdojo/exec-defaults.yaml` の `providers.copilot.command_template` に `--no-remote`・`--no-remote-export` がなく、`--sync-session=off` がある。
- 配ったファイル（skill・オーケストレーターの定義・`.specdojo/<provider>/` の設定）が 0.13.0 の雛形と一致する。`lefthook.yml` と `tools/` は変えない。
- 名簿（`.specdojo/agent-members.yaml`）が 0.13.0 でエラーなく読める。
- `npx specdojo exec validate --project prj-0001` と `npx specdojo catalog validate --project prj-0001` が通る。
- `npx specdojo register build --project prj-0001` の後に、生成物の差分が出ない。
- `npm run lint:md` が通る。
- `npx specdojo update --dry-run` で、`lefthook.yml` と `tools/` の 2 ファイル以外に差分が出ない。

## 4. 作業内容

| No  | 作業                                                                    | 担当                  | 状態 | メモ |
| --- | ----------------------------------------------------------------------- | --------------------- | ---- | ---- |
| 1   | `feature/prj-0001/specdojo-0.13.0` を切る                               | specdojo-orchestrator | open | -    |
| 2   | `exec-defaults.yaml` の agy と Copilot の起動の設定を直す               | specdojo-orchestrator | open | -    |
| 3   | `npx specdojo@0.13.0 update` で版を上げ、配ったファイルを雛形にそろえる | specdojo-orchestrator | open | -    |
| 4   | 検証のコマンドを流し、結果を記録する                                    | specdojo-orchestrator | open | -    |
| 5   | commit し、merge と push を利用者へ引き渡す                             | specdojo-orchestrator | open | -    |

## 5. 対応結果

-

## 6. 関連ドキュメント

- [[prj-0001:pjr-af5n-balloon-backdrop-order]]: 0.9.2 の Claude の executor が検証のコマンドを流せず、本家へ PJR-7KQT などを起票した経緯。
