---
specdojo:
  id: prj-0001:pjr-vzac-specdojo-0-13-0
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
  registered_at: "2026-12-05T09:56:40Z"
  due_on: "2026-12-17"
  completed_at: "2026-12-05T10:55:46Z"
  conclusion: specdojo を 0.13.0 に上げ、agy と Copilot の起動の設定を直した。統合後の PJR-7DZE の exec run で、agy の起動と統合が動くことを確かめた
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
- `npm run lint:md` が通る。（このリポジトリには `lint:md` の script がないため、commit の hook と同じ `npx markdownlint` と `npx prettier --check` を、変えたファイルに流すことで代える）
- `npx specdojo update --dry-run` で、`lefthook.yml` と `tools/` の 2 ファイル以外に差分が出ない。

## 4. 作業内容

| No  | 作業                                                                    | 担当                  | 状態 | メモ |
| --- | ----------------------------------------------------------------------- | --------------------- | ---- | ---- |
| 1   | `feature/prj-0001/specdojo-0.13.0` を切る                               | specdojo-orchestrator | done | -    |
| 2   | `exec-defaults.yaml` の agy と Copilot の起動の設定を直す               | specdojo-orchestrator | done | -    |
| 3   | `npx specdojo@0.13.0 update` で版を上げ、配ったファイルを雛形にそろえる | specdojo-orchestrator | done | -    |
| 4   | 検証のコマンドを流し、結果を記録する                                    | specdojo-orchestrator | done | -    |
| 5   | commit し、merge と push を利用者へ引き渡す                             | specdojo-orchestrator | done | -    |

## 5. 対応結果

オーケストレーターが `feature/prj-0001/specdojo-0.13.0` で実装した。commit は次の 3 件である。

| commit    | 内容                                                                                                       |
| --------- | ---------------------------------------------------------------------------------------------------------- |
| `2a11a8e` | `exec-defaults.yaml` の agy の起動を `specdojo agent launch` の形に、Copilot の起動の引数を今の CLI に直す |
| `1a37031` | specdojo を 0.13.0 に、docs-lint を 0.6.0 に、docs-site を 0.9.0 に上げ、配ったファイルを雛形にそろえる    |
| `b998b3d` | 配ったファイルを markdownlint と prettier の対象から外す                                                   |

### 実施内容

- `npx specdojo@0.13.0 update --to 0.13.0 --no-interactive` で版を上げた。配ったファイルは書き換えられないため、`config scaffold --provider <name> --force` を claude・codex・copilot・opencode・antigravity の順に流した。
- 上書きの前に、手で直したファイルの差分を確かめた。Claude の executor に足していた許可（prettier・markdownlint・slidev）は、0.13.0 の雛形に含まれていた。Claude の 4 つの許可の設定で、消える許可は無かった。`opencode.json`（ollama の設定）と executor の定義は、雛形と同じだった。消えたのは、opencode の定義の先頭の見出しと、オーケストレーターの指示の古い本文だけである。
- skill 5 つが `.claude/skills/` と `.agents/skills/` に入った。
- 0.13.0 の雛形の opencode の定義は先頭の見出しがなく（MD041）、許可の設定の JSON 4 つはこのリポジトリの prettier の書式と違った。手で直すと次の `update` で「手で直した」と判定されるため、`.markdownlintignore`・`.markdownlint-cli2.yaml` の `ignores`・`.prettierignore` で検査から外した。

### 確かめた結果

| 完了条件                            | 結果                                                                                                                                   |
| ----------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| 版                                  | `npx specdojo --version` が `0.13.0`。`npm ls` で docs-lint 0.6.0・docs-site 0.9.0                                                     |
| agy の起動                          | `specdojo agent launch --provider antigravity --role {mode} -- …` になり、`--dangerously-skip-permissions` が無い                      |
| Copilot の起動                      | `--no-remote`・`--no-remote-export` が無く、`--sync-session=off` がある                                                                |
| 配ったファイル                      | 40 ファイルが雛形と一致した（`config scaffold --force` をもう一度流しても内容が変わらない）。`lefthook.yml` と `tools/` は変えていない |
| 名簿の読み込み                      | `exec status` がエラーなく動いた                                                                                                       |
| `exec validate`・`catalog validate` | 通った                                                                                                                                 |
| `register build`                    | 流した後に生成物の差分が出なかった                                                                                                     |
| Markdown の検査                     | 変えたファイルに `npx markdownlint` と `npx prettier --check` を流して通った。commit の hook も通った                                  |
| `update --dry-run`                  | `lefthook.yml` だけが差分として出た。`.devcontainer/devcontainer.json` は比べられない（コメント付きの JSON）                           |

### 残っている確認

- 統合の後に、変えた起動の設定で `exec run --register` を 1 回流し、動きを確かめる。agy の executor で流せば、戻った agy の確認も兼ねられる。確かめるまで close しない。

### 気づいたこと

- （2026-12-05 訂正）当初、`update` を `--no-interactive` で流した後の比較が雛形と違うファイルを示さなかったと書き、本家へ PJR-PCBP として起票した。これは誤りだった。オーケストレーターが出力を `grep -vE '^CHANGELOG|^  - \.'` で絞って読んでおり、`.` で始まるパスの行（29 ファイル）を消していた。版を上げる直前の commit から別の clone で流し直すと、版を上げる前と後で同じ 32 ファイルが示された。本家の確認の依頼に答えて、経緯を本家の利用者へ伝えた。
- 0.13.0 の雛形の opencode の agent 定義は、雛形のままでは markdownlint の MD041 に当たる。
- `lefthook.yml` の新しい検査（`evidence-secret-scan` など）と `tools/` の新しいファイルの取り込みは、別の項目で扱う。

## 6. 関連ドキュメント

- [[prj-0001:pjr-af5n-balloon-backdrop-order]]: 0.9.2 の Claude の executor が検証のコマンドを流せず、本家へ PJR-7KQT などを起票した経緯。
