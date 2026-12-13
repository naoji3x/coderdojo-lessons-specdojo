---
specdojo:
  id: prj-0001:xep-pjr-3e2k-20261213t081049z-7df0a097
  type: exec-plan
  rulebook: none
  task_id: PJR-3E2K
  name: "授業コンテンツをB案のディレクトリ体系へ移行する"
  mode: edit
  status: ready
  project_id: prj-0001
  origin: register
---

# Edit Plan: PJR-3E2K 授業コンテンツをB案のディレクトリ体系へ移行する

## 1. このタスクで行うこと

プロジェクト登録簿の項目 PJR-3E2K「授業コンテンツをB案のディレクトリ体系へ移行する」に対応する。

PJR-M5SCで決定したB案（courses/sessions/events、活動ディレクトリ内の固定構成、Slidev）へcoderdojo-lessonsの既存コンテンツを段階的に移行し、残りの確認事項を決める。

## 2. 対象項目

- `id`: PJR-3E2K
- `type`: todo
- `priority`: medium
- `owner`: _TODO_
- `due`: _TODO_
- `個票`: `docs/ja/projects/prj-0001/controls/project-register/pjr-3e2k-migrate-lesson-structure.md`
- `result`: `docs/ja/projects/prj-0001/execution/runs/register/PJR-3E2K/20261213T081049Z-7df0a097/result.md`

## 個票の入力（前提）

次の入力を作業の前提として参照する。完了条件は別節に従う。

- PJR-M5SC の確認事項の扱い: 古い docs/course-design/ は、新しい指導案に足りない内容を確かめてから消し、course-plan のリンクを新しい lesson-plan.md へ向ける。Marp の撤去はこの項目で行う。指導案の `_TODO_` と ScratchBlocks.vue の共有は別の todo にする。素材の出典は、外部の素材を初めて入れるときに ATTRIBUTION.md を作る（2026-12-13、indie）
- 今ある .sb3 はすべて完成見本で、児童は Scratch の初期状態から作るため、開始用（starter.sb3）は作らない。完成見本は各回の projects/ に `example*.sb3` の名前で置く（2026-12-13、indie）
- 020 の balloon-game-full.sb3 は、発展の課題まで入った版である（2026-12-13、indie）
- 040 は開始用を作らない。学習データが作った人の手や環境に左右されるため、先生が projects/example.sb3 でデモを見せ、児童は初期状態から画像学習とじゃんけんの判定を作る流れ（案 A）にする（2026-12-13、indie）
- 040 の時間の配分（画像学習 10 分、じゃんけん作り 15 分）はそのままでよい。相手は猫のままにし、手は 1〜3 の数ではなく ✊✌️✋ の絵文字で表示する（2026-12-13、indie）
- 020 は、先に example-full.sb3（風船の色の変更やゲームクリアを加えた本格的な版）を見せて興味を引き、そのあと制作用の見本 example.sb3 を見せる流れにする（2026-12-13、indie）
- 030 の制作用の見本は example.sb3（元の example-music-art.sb3、教材 f77911a で名前を変えた）。example-draw.sb3 は、時間が余ったときにマウスでお絵かきができるサンプルとして紹介する（2026-12-13、indie）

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

`共通規約 sha256:a7b288b5a75f2bb8702f8246b5cd313922da027e8bcfa58046ff5a2881543fa6` `docs/ja/projects/prj-0001/execution/conventions/a7b288b5a75f2bb8702f8246b5cd313922da027e8bcfa58046ff5a2881543fa6.txt`
