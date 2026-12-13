---
specdojo:
  id: prj-0001:xer-pjr-3e2k-20261213t072840z-8f9f2c44
  type: exec-result
  task_id: PJR-3E2K
  mode: edit
  status: complete
  project_id: prj-0001
  origin: register
  plan_ref: runs/register/PJR-3E2K/20261213T072840Z-8f9f2c44/plan.md
  started_at: "2026-12-13T07:28:40.819Z"
  completed_at: "2026-12-13T07:35:36.962Z"
  agent: sonnet-executor
---

# Edit Result

## 1. 実施内容

- executor 担当の作業内容 No.2〜4 を完了した。
- `coderdojo-lessons` の `course-plan.md` のリンクと第4回の方針を直し、旧設計の必要な内容を各回の指導案へ移した。
- 第4回の指導案とスライドを、児童が Scratch の初期状態から作る流れに改めた。
- 個票には回ごとの判断と、確認事項 No.3・No.5・No.6 の結論を記録した。
- Marp の撤去（No.5）、`docs/course-design/` の削除（No.6）、close の前の確認（No.8）は残っている。

## 2. 変更ファイル

- `coderdojo-lessons:courses/scratch-basic/course-plan.md`: リンクと第4回の方針を直した。
- `coderdojo-lessons:courses/scratch-basic/lessons/010-chase-game/lesson-plan.md`: 旧設計の必要な内容を第1回の指導案へ移した。
- `coderdojo-lessons:courses/scratch-basic/lessons/020-balloon-game/lesson-plan.md`: 旧設計の必要な内容を第2回の指導案へ移した。
- `coderdojo-lessons:courses/scratch-basic/lessons/030-music-art/lesson-plan.md`: 旧設計の必要な内容を第3回の指導案へ移した。
- `coderdojo-lessons:courses/scratch-basic/lessons/040-ai-rps/lesson-plan.md`: 児童が初期状態から画像学習とじゃんけんの判定を作る流れに改めた。
- `coderdojo-lessons:courses/scratch-basic/lessons/040-ai-rps/slides.md`: 第4回のスライドを、児童が初期状態から作る流れに合わせた。
- `coderdojo-lessons:courses/scratch-basic/lessons/050-original-project/lesson-plan.md`: 旧設計の必要な内容を第5回の指導案へ移した。

## 3. 申し送り

- indie が個票 5.2 の回ごとの判断を確かめた後に、orchestrator が `docs/course-design/` を削除する（作業内容 No.6）。それまで完了条件の「`docs/course-design/` が無い」は満たされない。
- orchestrator が Marp の撤去（No.5）と close の前の確認（No.8）を行う。executor の `slidev build` は第4回だけなので、他の4回のビルドは No.8 で確かめる。
- `_ASSUMPTION_:` 第4回の基本制作は、拡張の追加5分・画像学習10分（旧13分）・じゃんけん作り15分（旧12分）にした。45分で収まるかは未検証で、BA が PJR-KFA1 の完成見本作成に合わせて確かめる。
- `_ASSUMPTION_:` 第4回の相手は最初からいる猫とし、手は1〜3の数で表示する。手の絵と「勝敗」の変数は使わない。PJR-KFA1 の `example.sb3` はこの前提と合わせる。
- `_ASSUMPTION_:` 第2回の `example.sb3` は標準完成形の見本とした。第3回の2つの見本がどの段階まで含むかは指導案で断定していないため、BA が中身を確かめる。
- scratch の作業ファイル `tmp/edit_lessons.py` は削除済み。第4回の `slidev build` で出た `dist/` と `node_modules/.slidev/` は `.gitignore` の対象で、commit されない。
- 適用外の検証: `npm run validate:history-links`（project リポジトリの `package.json` に `validate:history-links` script が無い。）
- 人の確認が必要: `node tools/check-slidev-files.mjs docs/ja/projects/prj-0001/controls/project-register/pjr-3e2k-migrate-lesson-structure.md`（sandbox の権限承認が必要で実行できなかった。pre-commit で確認する。個票は Slidev のデッキではない。）

## 4. 進め方

PJR-M5SC で決定した B 案と個票の入力を前提に、旧設計の必要な内容を各回の指導案へ移し、第4回は開始用ファイルを作らない案 A の流れに合わせた。

## 5. トレーサビリティ

runner がプロダクトリポジトリの処理後に記録した状態と、統合先の commit snapshot です。
プロジェクトリポジトリの統合は、この result を含む merge commit で確認します。
その merge commit には `Refs: prj-0001:PJR-3E2K` を付けます。
`branch-only` の行は未統合です。exec branch を保持し、push と PR 作成はプロダクト側で行います。
PR が `not applicable` の行では、runner は PR を作成していません。

<!-- markdownlint-disable MD013 -->

| trace key           | repository          | integration branch | exec branch              | state  | PR             | commit snapshot                            | recorded at              |
| ------------------- | ------------------- | ------------------ | ------------------------ | ------ | -------------- | ------------------------------------------ | ------------------------ |
| `prj-0001:PJR-3E2K` | `coderdojo-lessons` | `develop`          | `exec/prj-0001-PJR-3E2K` | merged | not applicable | `28b0f8bf57cf59228cab59a8310921f20f5f1498` | 2026-12-13T07:35:39.596Z |

<!-- markdownlint-enable MD013 -->
