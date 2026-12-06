---
specdojo:
  id: prj-0001:xer-pjr-vd0x-20261025t101226z-6818a171
  type: exec-result
  task_id: PJR-VD0X
  mode: edit
  status: complete
  project_id: prj-0001
  origin: register
  plan_ref: runs/register/PJR-VD0X/20261025T101226910Z-5b5e10d7/plan.md
  started_at: "2026-10-25T10:12:27.044Z"
  completed_at: "2026-10-25T10:19:21.058Z"
  agent: sol-executor
---

# Edit Result

## 1. 実施内容

- 教材成果物（指導案およびSlidev投影スライド）のkata（rulebook、recipe、template、sample）において、成果物固有のSpecDojoメタ情報を記入する規約へ整備し、教材ID・記入欄・参照例を修飾なしIDへ訂正した。
- 変更したkataに対して、Prettier、Markdownlint、Slidev専用lint、構造・依存関係検査、Slidevビルドおよびカタログ検証を実施し、整合性を確認した。

## 2. 変更ファイル

- `docs/ja/specdojo/recipes/edu-scratch/lpl-recipe.md`: 指導案（lpl）作成レシピにおける教材ID・記入欄および参照例を修飾なしIDの規約へ更新。
- `docs/ja/specdojo/rulebooks/edu-scratch/lpl-rulebook.md`: 指導案（lpl）ルールブックにおけるSpecDojoメタ情報規約を整備し、教材固有メタ情報および修飾なしIDの記入規約へ更新。
- `docs/ja/specdojo/rulebooks/edu-scratch/lsd-slidev-rulebook.md`: Slidevスライド（lsd-slidev）ルールブックにおけるSpecDojoメタ情報規約を整備し、教材固有メタ情報および修飾なしIDの記入規約へ更新。
- `docs/ja/specdojo/samples/edu-scratch/lpl-sample.md`: 指導案（lpl）サンプルにおけるメタ情報の教材IDや `based_on` 等の参照例を修飾なしIDへ訂正。
- `docs/ja/specdojo/samples/edu-scratch/lsd-slidev-sample.md`: Slidevスライド（lsd-slidev）サンプルにおけるメタ情報の教材IDや参照例を修飾なしIDへ訂正。
- `docs/ja/specdojo/templates/edu-scratch/lpl-template.md`: 指導案（lpl）テンプレートにおけるメタ情報記入欄および教材ID指定を修飾なしIDの規約へ訂正。
- `docs/ja/specdojo/templates/edu-scratch/lsd-slidev-template.md`: Slidevスライド（lsd-slidev）テンプレートにおけるメタ情報記入欄および教材ID指定を修飾なしIDの規約へ訂正。

## 3. 申し送り

- PJR-Y36Gでは今回のkata訂正をレビュー後、実在教材3件のIDを `cpl-scratch-basic`・`lpl-balloon-game`・`lsd-balloon-game` へ訂正する。指導案の `based_on` は `cpl-scratch-basic`、スライドは `lpl-balloon-game` とする。移動済みコース計画の再移動は不要。
- 個票第4.6節が今回の訂正結果。旧対応結果は履歴として保持した。コース計画の専用rulebookは未整備であり、カタログの `rulebook: undecided` と教材の `rulebook: none` を区別する。`type: project` とIDのnamespaceは別の概念として維持する。
- reporter/runnerは変更8ファイル、検証結果、個票第4.6.4節の申し送りをresultへ反映する。未確定判断・保護設定変更提案・未完了事項はない。
- 適用外の検証: `npm run validate:schema:file`（script未定義かつYAML/YMLファイルの変更なし。）
- 適用外の検証: `npm run typecheck`（script未定義で、変更はMarkdownのみ。）
- 適用外の検証: `npm run test:unit`（package.jsonにscriptが定義されていない。）
- 適用外の検証: `npm test`（初期の仮test scriptのみが定義されている。）

## 4. 進め方

プロジェクト登録簿項目 PJR-VD0X に基づき、教材成果物にkata自身のメタ情報をコピーするのではなく教材固有のメタ情報を記入する方針へ変更した。指導案およびSlidevスライドの各kata（計7ファイル）において、教材ID・記入欄および `based_on` などの参照例を修飾なしIDへ統一した。変更後は静的検査、Slidevビルド、独自検証スクリプトによるスキーマ・依存閉包検査、および `specdojo catalog validate` を実行して検証を完了した。

## 5. トレーサビリティ

runner がプロダクトリポジトリを統合した後に記録した、統合先の commit snapshot です。
プロジェクトリポジトリの統合は、この result を含む merge commit で確認します。
その merge commit には `Refs: prj-0001:PJR-VD0X` を付けます。
PR が `not applicable` の行は、runner がローカルで統合し PR を経由していません。

<!-- markdownlint-disable MD013 -->

| trace key           | repository          | integration branch | PR             | commit snapshot             | recorded at              |
| ------------------- | ------------------- | ------------------ | -------------- | --------------------------- | ------------------------ |
| `prj-0001:PJR-VD0X` | `coderdojo-lessons` | `develop`          | not applicable | not applicable (no changes) | 2026-10-25T10:19:24.420Z |

<!-- markdownlint-enable MD013 -->
