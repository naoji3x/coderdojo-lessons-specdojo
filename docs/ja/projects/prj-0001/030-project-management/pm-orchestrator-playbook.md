---
specdojo:
  id: prj-0001:pm-orchestrator-playbook
  type: project
  status: draft
  rulebook: specdojo:pm-orchestrator-playbook-rulebook
  supersedes: []
---

# prj-0001 のオーケストレーター運用メモ

## 1. 目的と適用範囲

- 対象は prj-0001（このリポジトリ）と、`repos` で宣言したプロダクトリポジトリ coderdojo-lessons（教材）である。一般的な進め方は、配布されたオーケストレーターの指示（本体）に従う。
- 本書は、このプロジェクトで実際に起きた止まり方・agent の癖・教材に固有の確かめ方だけを加える。
- 根拠は specdojo 0.13.0〜0.17.0 での 2026-12 の運用である。0.15.0 で、実行記録の置き場と名前が変わった（`execution/runs/<種類>/<ID>/<UTC>-<乱数>/`、`exec/events/<タスク ID>/`）。specdojo の版を上げて exec の振る舞いが変わったとき、または教材の lint の設定を変えたときに書き直す。

## 2. agent の使い分けと癖

agent と provider の設定の正本は `.specdojo/agent-members.yaml` と `.specdojo/exec-defaults.yaml` である。`exec-defaults.yaml` に難しさごとの振り分けの設定はないため、本体の既定（難しい作業は expert、範囲がはっきりした作業は normal）で選ぶ。使わないと決めた agent はまだない。

| agent                                         | 癖・制約                                                                                                                                             | 対応                                                                                        |
| --------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| `sonnet-executor`                             | `--by` で 1 段だけ流すと、報告を標準出力に返すだけで result を書かず、`result is incomplete` で `blocked` になる（PJR-V8J8、2026-12-06、3 回）       | `--executor-by` と `--reporter-by` で 2 段（pipeline）にして、reporter に result を書かせる |
| Claude の executor 全般                       | `rm`・`git rm`・`mv` が拒否され、ファイルの削除・名前の変更ができない（PJR-V8J8）                                                                    | 削除・名前の変更は、run の前に人の側の準備の commit で済ませる（7 章）                      |
| Claude の executor 全般                       | 設定ファイルの鍵を書き方の指定なしに任せると、ツールに読まれない鍵を作ることがある（markdownlint-cli2 の `overrides` に `files` を使った。PJR-V8J8） | 鍵の名前が効き目を決める設定は、完了条件に書き方をそのまま書く                              |
| antigravity の member（`neon-executor` など） | ログインの情報は `~/.gemini/antigravity-cli` にある。認証が切れると起動で失敗する                                                                    | 利用者に `agy` でログインし直してもらう。`~/.gemini` は volume なので、作り直しても残る     |

## 3. 実行の運び方

`exec run` は、このリポジトリの `project/prj-0001/develop` から流す。既定の流し方は、executor と reporter の 2 段にする。

```bash
npx specdojo exec run --project prj-0001 --register <PJR-XXXX> --worktree \
  --executor-by sonnet-executor --reporter-by sonnet-reporter
```

- worktree は、このリポジトリと教材リポジトリの両方で、それぞれの現在の `develop` から作られる。教材リポジトリの準備の commit は、run の前に教材リポジトリの `develop` へ merge しておく（PJR-V8J8）。
- worktree の置き場（`coderdojo-lessons-specdojo-worktrees`）と `node_modules` は named volume にある（PJR-ACMP）。ホストからは見えない。
- _UNDECIDED_: 並べる本数の上限は、このプロジェクトで並べて流した実績がないため未定である。決まるまでは本体の決まりに従い、1 件ずつ流す。

## 4. 止まったときの再開

| 止まり方                                                                  | 原因の例                                                                  | 再開の仕方                                                                                                                                                                                    |
| ------------------------------------------------------------------------- | ------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| executor の段で `blocked`（`result is incomplete` など）                  | 1 段で流して result が書かれない。executor が完了条件を満たせずに止まった | `--resume` は使えない（`pipeline-state.json` が作られない）。原因を完了条件か流し方で直し、`--force-restart` で流し直す。worktree の変更は捨てられるため、残すなら先に差分を保存する          |
| executor が「ファイルを消せない」と報告して止まる                         | 完了条件がファイルの削除・名前の変更を求めている                          | 削除・名前の変更を準備の commit にして、プロダクトリポジトリなら `develop` へ merge してから、完了条件を直して `--force-restart` で流し直す（PJR-V8J8）                                       |
| reporter の段より後で止まる                                               | reporter の書式の違反、親の検証の失敗など                                 | 本体の再開の手順に従い、`--resume` を使う                                                                                                                                                     |
| agy の起動で認証のエラー                                                  | `~/.gemini` のログインが切れた                                            | 利用者にログインし直してもらい、同じ指定で流し直す                                                                                                                                            |
| 本家（`external_projects` の specdojo）への起票の commit が hook で止まる | 本家の clone で `npm install` をしていない                                | 本家の clone（`../specdojo-specdojo`）で `npm install` を流し、起票をやり直す。同期用 worktree の hook は、主の作業ツリーの `node_modules` を使う（本家 PJR-3ZT2・PJR-4J1Y、0.14.0 で直った） |

## 5. close の前の確かめ方

- 教材のスライド・指導案を変えた項目: 教材リポジトリで `npx markdownlint-cli2 "courses/**/*.md" "docs/**/*.md"` と、変えたファイルの `npx prettier --check` を流し、エラーがないことを見る。
- 見出しの段だけを変えた項目: 変更前後のファイルから見出しの `#` を除いて比べ、文言が変わっていないことを見る。
- lint の設定の当て方を変えた項目: scratchpad に設定ファイルを写し、規則が当たるファイルと当たらないファイルの両方に違反を置いて流し、意図どおりに出るかを見る。executor にはこの確認をさせない（一時的なファイルを消せず、統合に混ざるため）。
- スライドの見た目: 実行の環境では Slidev の画像の書き出しが失敗した前例がある（PJR-A0V0）。executor が見た目の確認を `requires_human` として残したときは、利用者に `npx slidev <slides.md>` で開いてもらい、その結果を得てから close する。

## 6. 保護された設定の扱い

- agent が書けない範囲の正本は `.specdojo/claude/settings.edit.json` の `deny`（`.specdojo/**`・`.claude/**`・`package.json`・`lefthook.yml` など）である。加えて、`.devcontainer/` も保護された設定として扱う。
- 変更が要るときは、executor には変更案を個票の対応結果と報告の `handoff` に書かせる。反映は、利用者が実装者に指定した場合にオーケストレーターが `feature/prj-0001/<topic>` で行い、merge は利用者が行う（PJR-ACMP の `.devcontainer/` の volume 化）。

## 7. 登録簿項目の完了条件の書き方

- executor にファイルの削除・名前の変更を求めない。要るときは、run の前の準備の commit で済ませたことを完了条件に書き、「ファイルの削除・名前の変更はしない」と添える（PJR-V8J8）。
- executor に一時的なファイルや作業用のスクリプトを作らせない。消せずに統合へ混ざる。一時的なファイルが要る確認は、close の前の確認としてオーケストレーターが行う（PJR-V8J8）。
- 設定の鍵の名前で効き目が決まるもの（markdownlint-cli2 の `overrides` の `filter` と `combine: merge` など）は、動くことを確かめた書き方を、完了条件にコードブロックでそのまま書く（PJR-V8J8）。
- 完了条件と再開の案を書く前に、使うコマンドのオプションを `--help` で確かめる。`--resume` が使える段など、思い込みで書いた案は流せない（PJR-V8J8）。

## 8. 落とし穴

- `specdojo update` などの出力を `grep -v` で絞って読まない。`^  - \.` のような式は、`.` で始まるパス（`.claude/`・`.specdojo/` など）の行も消す。2026-12-05 に、配ったファイルの差分 32 件のうち 29 件を見落とし、本家へ誤った不具合（本家 PJR-PCBP）を起票した。全文を読むか、行の形を確かめてから絞る。
- 本家の項目の更新（`register update --project specdojo`）は、別のリポジトリからは流せない。本家の項目が本家の同期のブランチにしかない間は、本家の作業ツリーでも `Item not found` になる。本家への依頼は、本家の利用者へ伝える文として渡す。
- 本家の登録簿は、0.15.0 で `specdojo/specdojo-specdojo` に移った。`external_projects.specdojo` は、手元の設定 `.specdojo/specdojo.local.config.json` で `../specdojo-specdojo` を指す。古い `../specdojo`（`specdojo/specdojo`）の clone へは起票しない（2026-12-13）。
- `integrate.log` だけの記録 2 件（PJR-BR5A の `20261024T113909750Z-5a0bf557`、PJR-W05J の `20261025T043005686Z-80d537ad`）は、古い置き場（`execution/exec/evidence/`）に残してある。0.17.0 の `migrate-records.js` は、これを missing として残す。0.14.0 の `migrate-run-records.js` は移してしまい、`exec validate --records-only` が止まった（2026-12-06）。
