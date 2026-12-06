---
specdojo:
  id: prj-0001:xer-pjr-9cv2-20261025t014443z-dc4b83fa
  type: exec-result
  task_id: PJR-9CV2
  mode: edit
  status: complete
  project_id: prj-0001
  origin: register
  plan_ref: runs/register/PJR-9CV2/20261025T014443804Z-1659ae86/plan.md
  started_at: "2026-10-25T01:44:43.923Z"
  completed_at: "2026-10-25T01:50:03.292Z"
  agent: codex-expert-executor
---

# Edit Result

## 1. 実施内容

- Slidev kata の命名を `lsd-slidev-*` へ統一し、関連する参照・glob・検査規則を更新しました。
- 整形、Markdown lint、Slidev ファイル検査、旧名称の残存確認は通過しました。

## 2. 変更ファイル

- `.markdownlint-cli2.yaml`: Slidev 名称変更後の Markdown lint 対象設定を更新しました。
- `.markdownlintignore`: Slidev 名称変更後の lint 除外設定を更新しました。
- `.prettierrc`: Slidev 名称変更後の Prettier 設定を更新しました。
- `docs/ja/specdojo/rulebooks/edu-scratch/lsd-rulebook.md`: 旧 `lsd-rulebook` 名の Slidev rulebook を削除し、新名称へ移行しました。
- `docs/ja/specdojo/samples/edu-scratch/lsd-sample.css`: 旧 `lsd-sample` 名に対応するスタイルシートを削除し、新名称へ移行しました。
- `docs/ja/specdojo/samples/edu-scratch/lsd-sample.md`: 旧 `lsd-sample` 名の Slidev サンプルを削除し、新名称へ移行しました。
- `docs/ja/specdojo/templates/edu-scratch/lsd-template.css`: 旧 `lsd-template` 名に対応するスタイルシートを削除し、新名称へ移行しました。
- `docs/ja/specdojo/templates/edu-scratch/lsd-template.md`: 旧 `lsd-template` 名の Slidev テンプレートを削除し、新名称へ移行しました。
- `tools/check-slidev-files.mjs`: `*-slidev-sample.md` と `*-slidev-template.md` の glob、および命名・override 順序を検証するよう更新しました。
- `tools/preview-lsd.sh`: Slidev プレビューの対象名を新しい `lsd-slidev-*` 命名に合わせました。
- `docs/ja/specdojo/rulebooks/edu-scratch/lsd-slidev-rulebook.md`: `lsd-slidev-rulebook` 名で Slidev rulebook を追加しました。
- `docs/ja/specdojo/samples/edu-scratch/lsd-slidev-sample.css`: `lsd-slidev-sample` 名に対応するスタイルシートを追加しました。
- `docs/ja/specdojo/samples/edu-scratch/lsd-slidev-sample.md`: `lsd-slidev-sample` 名で Slidev サンプルを追加しました。
- `docs/ja/specdojo/templates/edu-scratch/lsd-slidev-template.css`: `lsd-slidev-template` 名に対応するスタイルシートを追加しました。
- `docs/ja/specdojo/templates/edu-scratch/lsd-slidev-template.md`: `lsd-slidev-template` 名で Slidev テンプレートを追加しました。

## 3. 申し送り

- sandbox では Slidev を起動できないため、統合後に `tools/preview-lsd.sh png docs/ja/specdojo/samples/edu-scratch/lsd-slidev-sample.md` を実行し、PNG 出力を人手で確認してください。
- 適用外の検証: `npm run typecheck`（package.json に typecheck script がない）
- 適用外の検証: `npm run test:unit`（package.json に test:unit script がない）
- 適用外の検証: `specdojo catalog validate`（対象 project に `catalog_path` が設定されていない）
- 人の確認が必要: `tools/preview-lsd.sh png docs/ja/specdojo/samples/edu-scratch/lsd-slidev-sample.md`（sandbox では Slidev を起動できないため、統合後に orchestrator が PNG 出力を確認）

## 4. 進め方

既存の Slidev kata を `lsd-slidev-*` 命名へ移行し、検出 glob、参照、検査規則、プレビュー処理を合わせて更新しました。

## 5. トレーサビリティ

runner がプロダクトリポジトリを統合した後に記録した、統合先の commit snapshot です。
プロジェクトリポジトリの統合は、この result を含む merge commit で確認します。
その merge commit には `Refs: prj-0001:PJR-9CV2` を付けます。
PR が `not applicable` の行は、runner がローカルで統合し PR を経由していません。

<!-- markdownlint-disable MD013 -->

| trace key           | repository          | integration branch | PR             | commit snapshot             | recorded at              |
| ------------------- | ------------------- | ------------------ | -------------- | --------------------------- | ------------------------ |
| `prj-0001:PJR-9CV2` | `coderdojo-lessons` | `develop`          | not applicable | not applicable (no changes) | 2026-10-25T01:50:07.429Z |

<!-- markdownlint-enable MD013 -->
