---
specdojo:
  id: prj-0001:xer-pjr-y36g-20261025t102017z-128b295c
  type: exec-result
  task_id: PJR-Y36G
  mode: edit
  status: complete
  project_id: prj-0001
  origin: register
  plan_ref: runs/register/PJR-Y36G/20261025T102017250Z-d1c795fe/plan.md
  started_at: "2026-10-25T10:20:17.377Z"
  completed_at: "2026-10-25T10:25:41.526Z"
  agent: sol-executor
---

# Edit Result

## 1. 実施内容

- 教材3件（コース計画、レッスン計画、スライド）の修飾なしIDおよび `based_on` と、カタログ内の説明を更新しました。
- スキーマ検証、ID解決、リンク整合性、本文・スライド内容の一致、Slidevビルド、コード整形、lint、差分検査などの検証を完了しました。

## 2. 変更ファイル

- `docs/ja/projects/prj-0001/010-deliverables-catalog/dct-scratch-lessons.yaml`: 成果物カタログ内の説明および教材のメタ情報参照を更新しました。
- `coderdojo-lessons:courses/scratch-basic/course-plan.md`: コース計画ファイルのフロントマターにおける修飾なしIDおよび `based_on` 等のメタ情報を更新しました。
- `coderdojo-lessons:courses/scratch-basic/lessons/020-balloon-game/lesson-plan.md`: レッスン計画ファイルのフロントマターにおける修飾なしIDおよび `based_on` 等のメタ情報を更新しました。
- `coderdojo-lessons:courses/scratch-basic/lessons/020-balloon-game/slides.md`: スライド教材ファイルのフロントマターにおける修飾なしIDおよび `based_on` 等のメタ情報を更新しました。

## 3. 申し送り

- orchestratorはsandbox外のcoderdojo-lessonsで `npx slidev export courses/scratch-basic/lessons/020-balloon-game/slides.md --format png --output tmp/pjr-y36g/png --wait 1500` を新規起動し、全19ページを出力して特に17〜19ページを目視確認する。今回の試行は `uv_interface_addresses` 制約で停止した。既存サーバーの古い解析状態や前回のPNG確認を今回の証拠に流用しない。
- PJR-M1C2の入力は `cpl-scratch-basic`・`lpl-balloon-game`・`lsd-balloon-game`。既存3件を新規作業から除外し、未作成8教材も修飾なしの `local_id` を正規IDとして使う。CLIの `prj-0001:&lt;local_id&gt;` は対象指定形式であり、教材自身のIDへ転記しない。全11件の両指定形式による同一配置への解決を確認済み。
- reporter/runnerは個票4.5節の実施内容・検証結果・PNG申し送りをresultへ反映する。変更6ファイル：coderdojo-lessons:courses/scratch-basic/course-plan.md、coderdojo-lessons:courses/scratch-basic/lessons/020-balloon-game/lesson-plan.md、coderdojo-lessons:courses/scratch-basic/lessons/020-balloon-game/slides.md、docs/ja/projects/prj-0001/010-deliverables-catalog/dct-scratch-lessons.yaml、docs/ja/projects/prj-0001/controls/project-register/pjr-y36g-course-plan-catalog-and-metadata.md、docs/ja/projects/prj-0001/controls/project-register/pjr-m1c2-scratch-lessons-schedule-expansion.md。状態項目・過去の実行証跡は維持。保護設定の変更提案はない。
- 適用外の検証: `npm run validate:schema:file`（両リポジトリでscript未定義。）
- 適用外の検証: `npm run typecheck`（両リポジトリでscript未定義。ソース変更もない。）
- 適用外の検証: `npm run test:unit`（両リポジトリでscript未定義。対象ソース・kataの変更もない。）
- 適用外の検証: `npm test`（project側はnpm初期仮script、教材側はscript未定義。）
- 人の確認が必要: `npx slidev export courses/scratch-basic/lessons/020-balloon-game/slides.md --format png --output tmp/pjr-y36g/png --wait 1500`（coderdojo-lessonsで実行したがsandboxの `uv_interface_addresses` 制約で停止。orchestratorによる新規PNG出力・17〜19ページの確認が必要。）

## 4. 進め方

個票および成果物カタログ・教材ファイルを確認し、教材3件の修飾なしID（`local_id`）および `based_on`、カタログの説明を更新しました。検証スクリプトによりスキーマ適合性、ID・配置、CLI解決、`based_on` の閉包、相対リンク、本文とスライド内容の不変性を確認した上で、カタログ検証・ビルド、Slidevビルド、各種静的検査（Prettier、markdownlint、git diff）を実施しました。

## 5. トレーサビリティ

runner がプロダクトリポジトリを統合した後に記録した、統合先の commit snapshot です。
プロジェクトリポジトリの統合は、この result を含む merge commit で確認します。
その merge commit には `Refs: prj-0001:PJR-Y36G` を付けます。
PR が `not applicable` の行は、runner がローカルで統合し PR を経由していません。

<!-- markdownlint-disable MD013 -->

| trace key           | repository          | integration branch | PR             | commit snapshot                            | recorded at              |
| ------------------- | ------------------- | ------------------ | -------------- | ------------------------------------------ | ------------------------ |
| `prj-0001:PJR-Y36G` | `coderdojo-lessons` | `develop`          | not applicable | `8fb764dc231fa59f11780329c477491128a7489b` | 2026-10-25T10:25:46.010Z |

<!-- markdownlint-enable MD013 -->
