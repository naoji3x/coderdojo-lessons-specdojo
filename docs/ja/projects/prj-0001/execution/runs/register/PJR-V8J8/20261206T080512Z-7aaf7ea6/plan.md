---
specdojo:
  id: prj-0001:xep-pjr-v8j8-20261206t080512z-7aaf7ea6
  type: exec-plan
  rulebook: none
  task_id: PJR-V8J8
  name: "投影スライドの見出しを H1 にそろえ、教材の markdownlint をスライドに合わせる"
  mode: edit
  status: ready
  project_id: prj-0001
  origin: register
  owner: DEV
---

# Edit Plan: PJR-V8J8 投影スライドの見出しを H1 にそろえ、教材の markdownlint をスライドに合わせる

## 1. このタスクで行うこと

プロジェクト登録簿の項目 PJR-V8J8「投影スライドの見出しを H1 にそろえ、教材の markdownlint をスライドに合わせる」に対応する。

Slidev の標準どおり各ページの見出しを H1 にそろえ、教材リポジトリの markdownlint を slides.md だけ MD025 を止める設定に直す。第1・4・5回の lint エラーと第2回のファイル内注釈、第3回の H2 化を解消する

## 2. 対象項目

- `id`: PJR-V8J8
- `type`: todo
- `priority`: medium
- `owner`: DEV
- `due`: 2026-12-17
- `個票`: `docs/ja/projects/prj-0001/controls/project-register/pjr-v8j8-slides-heading-level.md`
- `result`: `docs/ja/projects/prj-0001/execution/runs/register/PJR-V8J8/20261206T080512Z-7aaf7ea6/result.md`

## 個票の入力（前提）

次の入力を作業の前提として参照する。完了条件は別節に従う。

- 2026-12-06 時点で、MD025 のエラーは第1回 19 件・第4回 22 件・第5回 19 件（ほかに第5回の MD001 が 2 件）。第2回はファイル内の注釈で MD025 を止めており、第3回は各ページの題名を H2 にして style.css で大きさを保っている。
- 手本の sample（lsd-slidev-sample.md）は各ページの題名を H1 にしている。rulebook の 6.8 は、slides.md の注釈で MD003・MD022 以外を止めないとしている。
- 教材リポジトリには markdownlint の commit hook がなく、エラーは VS Code にだけ出ている。
- Slidev の画像の書き出しは実行の環境で失敗した前例がある（PJR-A0V0）ため、見た目の確認は利用者が行う。
- この run は、PJR-ACMP（worktree の volume 化）の作り直した後の確認を兼ねる。

## 3. 進め方

1. 個票（存在する場合）を読み、目的・完了条件・制約を把握する。登録簿の一覧は大きいため読まない。
2. 個票に完了条件がある場合はそれを作業の基準にする。無い場合はタイトルと説明から完了条件の仮説を立て、記録する。pipeline では個票の対応結果と executor の報告の `handoff` に書き、result を直接書ける実行形式では result に明記する。
3. 関連する成果物・設計書・実装を確認し、対象ファイルを特定して変更する。
4. 個票が存在する場合は、個票の作業内容・対応結果セクションを実施内容で更新する。作業内容の表は、各行の状態とメモを実績に合わせる。終えた行は状態を `done` にし、`_TODO_` を残さない。executor が実行できない行（grade の起動など）は状態を `open` のまま残し、その理由をメモに書く。理由のない `done` 以外の行や `_TODO_` の残る行があると、post-review と `register close` は完了にしない。
5. 個票の完了条件が result への記載を求める場合、pipeline の executor は個票の対応結果と報告の `handoff` の両方に書く。reporter と runner が result の申し送りへ反映する。executor は result を直接編集しない。
6. 判断に迷う箇所は _TODO_ / _ASSUMPTION_ で残し、根拠と次のアクションを記録する。pipeline では個票の対応結果と報告の `handoff` に書き、result を直接書ける実行形式では result に書く。

### grade result から展開された finding

- なし

plan に展開された finding は、message と同じ viewpoint ID の判定根拠に照らして解消する。未解消、根拠不足、または判断不能の場合は、理由と次のアクションを記録する。pipeline では個票の対応結果と報告の `handoff` に書き、result を直接書ける実行形式では result に書く。grade result サイドカーは再評価時に更新されるため、本タスクでは直接編集しない。

## 4. 完了手順

1. 「進め方」に従って対応を完了する。
2. 共通規約に従って、必要な整形・静的検査を実行する。
3. result に実施内容・変更ファイル・申し送りを記入する。pipeline では executor は実施内容・変更ファイル・検証結果を報告し、申し送りを `handoff` に記載する。reporter と runner が result を記入する。これはタスク完了に必須であり、_TODO_ を残したまま終了しない（詳細は共通規約を参照）。
4. 登録簿（`pjr-index.md`）の行と個票のステータス項目は変更しない。状態遷移（review / close など）は runner と人間が行う。

## 5. 異常終了の条件

- 前提不足・対象ファイル不明・静的検査未解消の場合は異常終了する（終了コード 1）。
- 標準エラー出力に理由を出力する（例: `blocked: <reason>; need=<next action>; ref=<path>`）。
- agent 自身は登録簿の状態を変更せず、終了コードと標準エラー出力で runner に結果を返す。

`共通規約 sha256:d7b01469847e8b54978fd8ba73ee122203ef15450f7fe280b03da50d4f2f698f` `docs/ja/projects/prj-0001/execution/conventions/d7b01469847e8b54978fd8ba73ee122203ef15450f7fe280b03da50d4f2f698f.txt`
