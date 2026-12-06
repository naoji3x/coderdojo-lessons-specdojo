---
specdojo:
  id: prj-0001:xer-pjr-yzc2-20261025t044247z-52b653f7
  type: exec-result
  task_id: PJR-YZC2
  mode: edit
  status: complete
  project_id: prj-0001
  origin: register
  plan_ref: runs/register/PJR-YZC2/20261025T044247794Z-d418a7ef/plan.md
  started_at: "2026-10-25T04:42:48.685Z"
  completed_at: "2026-10-25T04:46:43.021Z"
  agent: codex-expert-executor
  approach: recipe-authoring
  targets:
    - edu-scratch:lpl-recipe
---

# Edit Result

## 1. 実施内容

- 活動別指導案を自己完結して組み立てる draft recipe を追加し、rulebook の recipe 参照を更新しました。
- 教材リポジトリには変更がありません。

## 2. 変更ファイル

- `docs/ja/specdojo/rulebooks/edu-scratch/lpl-rulebook.md`: rulebook の `recipe` 参照を `edu-scratch:lpl-recipe` に更新しました。
- `docs/ja/specdojo/recipes/edu-scratch/lpl-recipe.md`: `edu-scratch:lpl-recipe` の draft recipe を追加し、入力収集、ねらい・完成形・見取り、時間配分、支援、仕上げ確認を組み立てる手順を記述しました。

## 3. 申し送り

### 統合後レビュー（orchestratorによる追記）

- 実施・確認記録（orchestrator、2026-10-25）：`e215831` の統合内容を確認。入力収集、全体手順、9章の書き方、深掘り、同観点の良い例／悪い例、レビュー観点、仕上げチェックを8章で記したrecipeを作成した。本文にrulebook・sample・templateへの参照・照合指示を置かず、recipe自身の言葉で指導案の章と手順を示している。対応関係はfrontmatterで宣言し、rulebookのrecipe参照だけを更新した。
- 統合後レビュー：4点とも `draft` で、rulebookからsample・template・recipeが実在するIDで参照され、sampleとrecipeは同じrulebookを参照する。9章の指導案の役割と、ねらい・完成形・活動・見取り・時間不足時の優先順位が対応している。今回の作成範囲で後続作業を妨げる不整合は見つからなかった。
- 手本は修正済みの第2回指導案1件とコース計画に限る。別の授業や授業実践での有効性・所要時間を検証したわけではなく、sampleの40分や対象経験は仮想設定である。手本から妥当性を断定できない授業条件・実機操作・所要時間は、利用時に確認する。旧設計は根拠にしていない。教材リポジトリは未変更。
- 統合後に4つのkataのPrettier・Markdownlint・`node tools/check-slidev-files.mjs`・`git diff --check` を実行して通過し、`npx specdojo exec validate --project prj-0001` も通過した。schedule未設定の警告は本作業の対象外。rulebookとrecipeは `kata list` でrepository由来として解決できることも確認した。plan/resultの保存を確認し、作成者向けのtemplateのプレースホルダーを除き、実行結果に未記入の雛形は残していない。

### 実行時の申し送り（履歴）

- Prettier、Markdownlint、文書検査、recipe の frontmatter・必須章・本文自己完結性・rulebook 参照の確認、差分検査はいずれも成功しています。
- `npm test`、`npm run typecheck`、`npx specdojo catalog validate` は変更内容とプロジェクト設定に照らして非適用です。
- 適用外の検証: `npm test`（package.jsonのtestはnpm initのプレースホルダスクリプトであり、変更対象もテスト実行条件に該当しません。）
- 適用外の検証: `npm run typecheck`（package.jsonにtypecheckスクリプトがなく、変更対象も型検査の適用範囲外です。）
- 適用外の検証: `npx specdojo catalog validate`（prj-0001の設定に`catalog_path`がなく、変更はdocs/ja/projects配下ではありません。）

## 4. 進め方と実践の型の適用

recipe-authoring

## 5. トレーサビリティ

runner がプロダクトリポジトリを統合した後に記録した、統合先の commit snapshot です。
プロジェクトリポジトリの統合は、この result を含む merge commit で確認します。
その merge commit には `Refs: prj-0001:PJR-YZC2` を付けます。
PR が `not applicable` の行は、runner がローカルで統合し PR を経由していません。

<!-- markdownlint-disable MD013 -->

| trace key           | repository          | integration branch | PR             | commit snapshot             | recorded at              |
| ------------------- | ------------------- | ------------------ | -------------- | --------------------------- | ------------------------ |
| `prj-0001:PJR-YZC2` | `coderdojo-lessons` | `develop`          | not applicable | not applicable (no changes) | 2026-10-25T04:46:45.806Z |

<!-- markdownlint-enable MD013 -->
