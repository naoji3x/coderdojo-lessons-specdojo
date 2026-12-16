---
specdojo:
  id: prj-0001:pjr-3e2k-migrate-lesson-structure
  type: project
  status: ready
  rulebook: specdojo:pjr-rulebook
  part_of:
    - prj-0001:pjr-index
  item_type: todo
  item_status: done
  priority: medium
  registered_at: "2026-10-20T22:58:53Z"
  completed_at: "2026-12-16T14:52:42Z"
  conclusion: B案のディレクトリ体系への移行を終えた。古い各回の設計を消し、Marp を撤去し、見本を projects/example*.sb3 に揃えた。残りは PJR-KFA1・PJR-36MD・PJR-A52E で扱う
  derived_from:
    - PJR-M5SC
---

# PJR-3E2K 授業コンテンツをB案のディレクトリ体系へ移行する

## 1. 概要

PJR-M5SCで決定したB案（courses/sessions/events、活動ディレクトリ内の固定構成、Slidev）へcoderdojo-lessonsの既存コンテンツを段階的に移行し、残りの確認事項を決める。

### 1.1. PJR-95RS の試作からの申し送り

- 開始用・完成見本の `.sb3` をどこまで事前に作り、バイナリをどう Git 管理するか（確認事項 No.3）。成果物ごとの管理案は PJR-95RS の 4.3 にある。
- agent に移行や残りの回を任せるときは、計画の `targets` に新しいディレクトリ（`courses/` など）を書く。書かないと runner が commit しない。
- 残りの回の指導案をどこまで詳しく書くか。試作の指導案は 136 行で、既存の各回ファイル（700〜1,050 行）よりかなり簡潔である。
- 授業で使う Scratch 環境で確かめたブロックの名前・配置と、開始用プロジェクトの初期状態を指導案へ反映する。
- どの階層の `node_modules/` と `dist/` も `.gitignore` で除外する対応は、試作の中で済ませた（coderdojo-lessons の commit `0bca5fa`）。

## 2. 入力

- PJR-M5SC の確認事項の扱い: 古い docs/course-design/ は、新しい指導案に足りない内容を確かめてから消し、course-plan のリンクを新しい lesson-plan.md へ向ける。Marp の撤去はこの項目で行う。指導案の `_TODO_` と ScratchBlocks.vue の共有は別の todo にする。素材の出典は、外部の素材を初めて入れるときに ATTRIBUTION.md を作る（2026-12-13、indie）
- 今ある .sb3 はすべて完成見本で、児童は Scratch の初期状態から作るため、開始用（starter.sb3）は作らない。完成見本は各回の projects/ に `example*.sb3` の名前で置く（2026-12-13、indie）
- 020 の balloon-game-full.sb3 は、発展の課題まで入った版である（2026-12-13、indie）
- 040 は開始用を作らない。学習データが作った人の手や環境に左右されるため、先生が projects/example.sb3 でデモを見せ、児童は初期状態から画像学習とじゃんけんの判定を作る流れ（案 A）にする（2026-12-13、indie）
- 040 の時間の配分（画像学習 10 分、じゃんけん作り 15 分）はそのままでよい。相手は猫のままにし、手は 1〜3 の数ではなく ✊✌️✋ の絵文字で表示する（2026-12-13、indie）
- 020 は、先に example-full.sb3（風船の色の変更やゲームクリアを加えた本格的な版）を見せて興味を引き、そのあと制作用の見本 example.sb3 を見せる流れにする（2026-12-13、indie）
- 030 の制作用の見本は example.sb3（元の example-music-art.sb3、教材 f77911a で名前を変えた）。example-draw.sb3 は、時間が余ったときにマウスでお絵かきができるサンプルとして紹介する（2026-12-13、indie）

## 3. 完了条件

- 教材リポジトリ（coderdojo-lessons）の `courses/scratch-basic/course-plan.md` で、各回へのリンクが `lessons/<NNN>-<topic>/lesson-plan.md` を指している。`grep -rn "docs/course-design" --include='*.md' --exclude-dir=node_modules .` の結果が 0 件である。
- 古い各回の設計（`docs/course-design/010〜050-*.md`）にあって、新しい `lesson-plan.md` に無い内容を回ごとに洗い出し、移したか要らないと判断したかが、この個票の対応結果に書かれている。そのうえで `docs/course-design/` が無い。
- 各回の `.sb3` が `lessons/<NNN>-<topic>/projects/` の下にあり、完成見本は `example*.sb3` の名前で Git に commit されている。活動ディレクトリの直下に `.sb3` が無い。開始用（`starter.sb3`）は作らない。
- 040-ai-rps の指導案・スライド、および course-plan の 040 の方針が、次の流れに直っている。先生が `projects/example.sb3` で完成見本のデモを見せ、児童は Scratch の初期状態から画像学習とじゃんけんの判定を作る。`grep -rn "starter" courses/` の結果が 0 件である。
- `package.json` に `slides:*` のスクリプトと `@marp-team/marp-cli` が無い。`.vscode/settings.json` に `marp` が無い。`docs/guides/slidev-guide.md` に Marp の撤去の予定を書いた文が無い。
- 次の 3 件が、`--from PJR-3E2K` を付けた別の todo として起票されている。040 の `projects/example.sb3` を作ること（担当 BA）。040・050 の指導案に残る `_TODO_` を埋めること。`components/ScratchBlocks.vue` を各回で共有する方法を決めること。
- PJR-M5SC の確認事項 No.3・No.5・No.6 の結論が、この個票の対応結果に書かれている。No.3 は「完成見本だけを `projects/example*.sb3` として Git で管理し、開始用は作らない」。No.5 は「既存の PPTX は Git に入ったことがなく、移すものが無い」。No.6 は「外部の素材を初めて入れるときに `ATTRIBUTION.md` を作る」。
- 教材リポジトリで `npx markdownlint-cli2 "courses/**/*.md" "docs/**/*.md"` と、変えたファイルへの `npx prettier --check` がエラーなく通る。5 回分のどのデッキも、活動ディレクトリで `npx slidev build` が失敗しない。
- executor はファイルの削除・名前の変更をしない。削除と名前の変更は、オーケストレーターが準備の commit で行う。

- この run で executor が行うのは作業内容の No.2〜4 だけである。Marp の撤去（No.5）、`docs/course-design/` の削除（No.6）、todo の起票（No.7）、close の前の確認（No.8）はオーケストレーターが行う。executor は `package.json`・`.vscode/` などの保護された設定に触れない。

- 040 の指導案とスライドで、相手（猫）の手を ✊✌️✋ の絵文字で表示する。1〜3 の乱数と絵文字を対応させる作り方を、児童が作る手順として書く。時間の配分（画像学習 10 分、じゃんけん作り 15 分）は変えない。
- 020 の指導案（必要ならスライドも）が、先に `projects/example-full.sb3`（風船の色の変更やゲームクリアを加えた発展版）を見せて興味を引き、そのあと制作用の見本 `projects/example.sb3` を見せる流れになっている。
- 030 の指導案が、制作用の見本を `projects/example.sb3`、`projects/example-draw.sb3` を時間が余ったときにマウスでお絵かきができるサンプルとして書いている。`grep -rn "example-music-art" courses/` の結果が 0 件である。
- この 2 回目の run でも、executor が行うのは指導案・スライド・course-plan の文の直しだけで、ファイルの削除・名前の変更・保護された設定には触れない。

## 4. 作業内容

| No  | 作業                                                                                              | 担当                  | 状態 | メモ                                                                                           |
| --- | ------------------------------------------------------------------------------------------------- | --------------------- | ---- | ---------------------------------------------------------------------------------------------- |
| 1   | 完成見本の `.sb3` を各回の `projects/` へ移し、030 の 2 件を Git に入れる（準備の commit）        | specdojo-orchestrator | done | 教材 `6eb8653`、develop へ `79e2717` で取り込み済み                                            |
| 2   | 古い `docs/course-design/` と新しい指導案の違いを回ごとに洗い出し、要る内容を指導案へ移す         | executor              | done | 回ごとの判断は 5.2。ファイルは消していない                                                     |
| 3   | course-plan の各回へのリンクを、新しい `lesson-plan.md` へ向ける                                  | executor              | done | 5本のリンクを差し替えた                                                                        |
| 4   | 040 の指導案・スライド・course-plan を、先生のデモの後に児童が初期状態から作る流れへ直す          | executor              | done | 2回目の run で相手の手を絵文字表示にした。時間配分は変えない（5.4）                            |
| 5   | Marp を撤去する（`package.json`・`.vscode/settings.json`・`slidev-guide.md`）                     | specdojo-orchestrator | done | 教材 35e07d8 で撤去し、indie の依頼で specdojo-orchestrator が develop へ 4c1ff33 で取り込んだ |
| 6   | `docs/course-design/` を消す                                                                      | specdojo-orchestrator | done | indie が 5.2 を確かめた。教材 b7a3c72 で消し、develop へ 8a0ffc1 で取り込み済み                |
| 7   | 別の todo を 3 件起票する（040 の `example.sb3`、指導案の未確認事項、`ScratchBlocks.vue` の共有） | specdojo-orchestrator | done | PJR-KFA1（BA）・PJR-36MD（BA）・PJR-A52E（ARC）を起票した。期限はいずれも 2026-12-24           |
| 8   | lint・prettier・Slidev のビルドで確かめ、確認事項 No.3・No.5・No.6 の結論を対応結果に書く         | specdojo-orchestrator | done | 確認の結果は 5.5                                                                               |

## 5. 対応結果

### 5.1. 実施内容と成果物

executor は作業内容の No.2〜4 を行った。成果物はすべて教材リポジトリ（coderdojo-lessons）の `courses/scratch-basic/` 配下にあり、ファイルの削除・名前の変更はしていない。

- `course-plan.md`：各回のリンクを `lessons/<NNN>-<topic>/lesson-plan.md` に向けた。第4回の方針を直し、見せ合いの約束を追加した。
- 5回分の `lesson-plan.md`：5.2 の内容を移し、完成見本の `projects/` のパスを書いた。旧設計資料に触れる文は削った。
- `040-ai-rps` の `lesson-plan.md`・`slides.md`：先生が `projects/example.sb3` でデモを見せ、児童は初期状態から画像学習とじゃんけんの判定を作る流れに直した。

2回目の run では、「2. 入力」の追加分に合わせて次を直した。

- `040-ai-rps`：相手の手を ✊✌️✋ の絵文字で表示し、1〜3の乱数と絵文字を「もし〜なら」で対応させる手順を指導案とスライドに書いた。変数「相手の手」はステージに表示しない。
- `020-balloon-game`：導入で `projects/example-full.sb3`、続けて `projects/example.sb3` を見せる流れを指導案とスライドに書いた。
- `030-music-art`：制作用の見本を `projects/example.sb3` とし、`projects/example-draw.sb3` を時間が余ったときのお絵かきサンプルにした。

`course-plan.md` の第4回は1回目の直しで流れが合っているため、変えていない。

### 5.2. 古い各回の設計との違いと判断

旧 020〜050 は、コース改訂前の別の題材（棒人間・ダンスステージ・キャッチゲーム・テンプレート改造）の設計である。題材に固有の手順・コード・事前準備・板書案・配布用ミッションは要らないと判断した。評価の A/B/C 表は、新しい指導案の「到達の目安」に置き換わっているため、全回で移していない。

| 回  | 旧ファイル         | 移した内容                                                                                                        | 要らないと判断した内容                                                                                         |
| --- | ------------------ | ----------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| 1   | `010-introduction` | 発展形に、猫の複製と逃げた秒数の変数。見せ合いの約束（`course-plan.md`）                                          | 時間割と画面説明（新しい流れにある）、速さや向きのつまずき（同上）、板書案、発表テンプレート                   |
| 2   | `020-animation`    | なし（共通の約束は `course-plan.md`）                                                                             | コスチューム編集と棒人間の全内容（コース計画でコスチューム編集は原則不要）                                     |
| 3   | `030-interaction`  | メッセージを「合図」と説明し、名前の一致を確かめること（メッセージを扱う第2回の指導案へ）                         | ダンスステージ、ライト演出、音声合成などの拡張。音量の注意（新しい第3回にある）                                |
| 4   | `040-game`         | 変数は「点数を覚える箱」、クローンは「分身」という説明と、表示・削除のつまずき（扱う回が変わった第2回の指導案へ） | キャッチゲーム、勝利ダンス、悪いアイテム、ライフ                                                               |
| 5   | `050-mini-contest` | 発表で伝える4項目、発表をためらう児童・未完成の作品への対応、最後の振り返りの問い                                 | 棒人間テンプレート、ギャラリーウォーク、ふりかえりカード、観点別の賞（順位をつけない方針）、締めの長い声かけ例 |

### 5.3. 確認事項の結論

- No.3：完成見本だけを `projects/example*.sb3` として Git で管理し、開始用は作らない。
- No.5：既存の PPTX は Git に入ったことがなく、移すものが無い。
- No.6：外部の素材を初めて入れるときに `ATTRIBUTION.md` を作る。

### 5.4. 残課題

- _ASSUMPTION_: 第4回の基本制作30分の内訳は、拡張の追加5分・画像学習10分・じゃんけん作り15分のままとした。絵文字表示の「もし〜なら」3つが加わっても収まるかは試していないので、BA が完成見本の作成（PJR-KFA1）に合わせて確かめる。
- PJR-KFA1 で作る第4回の `example.sb3` は、相手の手を絵文字で表示する作りに合わせる。
- 第4回の指導案に、Chromebook での絵文字の入力と表示を確かめる `_TODO_` を1件追加した。PJR-36MD の対象に含める。
- executor は2回目の run で次を確かめた。5回分のデッキの `slidev build`、教材の `markdownlint-cli2`、変更ファイルの `prettier --check` が通る。`courses/` に `starter` と `example-music-art` が無い。第4回の11・14ページと第2回の3ページは書き出した画像で表示を見た。
- `.sb3` の中身は executor が開いていない。見本の内容は「2. 入力」に基づく。
- No.8 は orchestrator が行う。

### 5.5. close の前の確認（specdojo-orchestrator）

教材リポジトリの develop（`9ff01dc`）で、次を確かめた。

- `docs/course-design` を指す参照、`courses/` の `starter` と `example-music-art` は、どれも 0 件である。`docs/course-design/` は無い（`b7a3c72`）。
- `.sb3` は各回の `projects/example*.sb3` にあり、活動ディレクトリの直下には無い（`6eb8653`・`f77911a`）。
- `package.json`・`.vscode/settings.json`・`slidev-guide.md` に Marp は残っていない（`35e07d8`）。
- 教材の `markdownlint-cli2` と、変えたファイルの `prettier --check` はエラーがない。5 回分のデッキの `slidev build` はすべて成功した。
- 040 の申し送りは、PJR-KFA1 と PJR-36MD の入力に書いた。

## 6. 関連ドキュメント

- [[prj-0001:pjr-m5sc-lesson-content-structure]]：配置と Slidev の規約、移行方針（6.1）、確認事項（6.2）
- [[prj-0001:pjr-95rs-revise-lesson-designs]]：第2回の試作と申し送り
