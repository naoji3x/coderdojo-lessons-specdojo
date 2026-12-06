---
specdojo:
  id: prj-0001:xer-pjr-vd0x-20261025t090947z-e5574701
  type: exec-result
  task_id: PJR-VD0X
  mode: edit
  status: complete
  project_id: prj-0001
  origin: register
  plan_ref: runs/register/PJR-VD0X/20261025T090947567Z-5438a3b0/plan.md
  started_at: "2026-10-25T09:09:47.705Z"
  completed_at: "2026-10-25T09:22:04.632Z"
  agent: sol-executor
---

# Edit Result

## 1. 実施内容

- 教材成果物（指導案・投影スライド）のSpecDojoメタ情報を扱う7件のkata（レシピ、ルールブック、サンプル、テンプレート）を更新し、教材固有のメタ情報を記入する規約を整備した。
- 導入済み成果物schemaで拒否される `frontmatter_template` を避け、教材用記入欄をYAMLコメントとして表現した。
- Prettier、markdownlint、Slidev専用の命名・lint・build検査、およびカタログ検証を実行し、すべて正常に通過することを確認した。

## 2. 変更ファイル

- `docs/ja/specdojo/recipes/edu-scratch/lpl-recipe.md`: 指導案レシピを更新し、教材成果物のSpecDojoメタ情報を教材固有の設定とする方針および手順を反映した。
- `docs/ja/specdojo/rulebooks/edu-scratch/lpl-rulebook.md`: 指導案ルールブックを更新し、教材成果物に付与するSpecDojoメタ情報の規約を整備した。
- `docs/ja/specdojo/rulebooks/edu-scratch/lsd-slidev-rulebook.md`: 投影スライド（Slidev）ルールブックを更新し、教材成果物に付与するSpecDojoメタ情報の規約を整備した。
- `docs/ja/specdojo/samples/edu-scratch/lpl-sample.md`: 指導案サンプルを更新し、教材固有のSpecDojoメタ情報設定例を反映した。
- `docs/ja/specdojo/samples/edu-scratch/lsd-slidev-sample.md`: 投影スライド（Slidev）サンプルを更新し、教材固有のSpecDojoメタ情報設定例を反映した。
- `docs/ja/specdojo/templates/edu-scratch/lpl-template.md`: 指導案テンプレートを更新し、教材固有のSpecDojoメタ情報をYAMLコメントで記入する枠組みに変更した。
- `docs/ja/specdojo/templates/edu-scratch/lsd-slidev-template.md`: 投影スライド（Slidev）テンプレートを更新し、教材固有のSpecDojoメタ情報をYAMLコメントで記入する枠組みに変更した。

## 3. 申し送り

- 個票の対応結果に採用根拠、全10件のID対応、変更内容、検証結果を記録済み。reporter/runnerはresultへ反映してください。
- コース計画は専用rulebook未整備のため、`type: project`・`status: draft`・`rulebook: none`を採用可能と確認。実際の`local_id`と`id`はPJR-Y36Gのカタログ登録時に確定し、依存関係を整えてから教材へ反映します。
- 標準の`frontmatter_template`は導入済み成果物schemaでは拒否されるため、教材用記入欄をYAMLコメントで表現しました。将来自動展開へ移す場合はschema対応を確認してください。
- 適用外の検証: `npm run validate:schema:file`（script未定義で、YAML/YMLファイルの変更もない。）
- 適用外の検証: `npm run typecheck`（script未定義で、変更はMarkdownのみ。）
- 適用外の検証: `npm run test:unit`（対象リポジトリにscriptがない。）
- 適用外の検証: `npm test`（package.jsonのtestは初期の「Error: no test specified」を出して終了する仮script。）

## 4. 進め方

コース計画・指導案・投影スライドをカタログおよびScheduleで管理するため、成果物自身のSpecDojoメタ情報規約を先に整備した。kata自身のメタ情報を教材へコピーするのではなく、教材固有のメタ情報を記入する方針に変更し、edu-scratch関連の7件のkata（レシピ・ルールブック・サンプル・テンプレート）を更新した。導入済み成果物schemaとの整合性を保つため、メタ情報記入欄は `frontmatter_template` ではなくYAMLコメントで表現し、Prettier、markdownlint、Slidev専用検査・build、カタログ検証などの静的検証を実施して整合性を確認した。

## 5. トレーサビリティ

runner がプロダクトリポジトリを統合した後に記録した、統合先の commit snapshot です。
プロジェクトリポジトリの統合は、この result を含む merge commit で確認します。
その merge commit には `Refs: prj-0001:PJR-VD0X` を付けます。
PR が `not applicable` の行は、runner がローカルで統合し PR を経由していません。

<!-- markdownlint-disable MD013 -->

| trace key           | repository          | integration branch | PR             | commit snapshot             | recorded at              |
| ------------------- | ------------------- | ------------------ | -------------- | --------------------------- | ------------------------ |
| `prj-0001:PJR-VD0X` | `coderdojo-lessons` | `develop`          | not applicable | not applicable (no changes) | 2026-10-25T09:22:07.910Z |

<!-- markdownlint-enable MD013 -->
