---
specdojo:
  id: prj-0001:pjr-v8j8-slides-heading-level
  type: project
  status: draft
  rulebook: specdojo:pjr-rulebook
  part_of:
    - prj-0001:pjr-index
  item_type: todo
  item_status: done
  priority: medium
  difficulty: medium
  owner: DEV
  registered_at: "2026-11-15T10:17:30Z"
  due_on: "2026-12-17"
  completed_at: "2026-12-06T13:18:37Z"
  conclusion: スライドの各ページの題名を H1 にそろえ、slides.md にだけ MD025 を止める設定にした。教材の lint は 0 件になり、見出しの見た目も問題なかった
  derived_from:
    - PJR-A0V0
---

# PJR-V8J8 投影スライドの見出しを H1 にそろえ、教材の markdownlint をスライドに合わせる

## 1. 概要

Slidev の標準どおり各ページの見出しを H1 にそろえ、教材リポジトリの markdownlint を slides.md だけ MD025 を止める設定に直す。第1・4・5回の lint エラーと第2回のファイル内注釈、第3回の H2 化を解消する

## 2. 入力

- 2026-12-06 時点で、MD025 のエラーは第1回 19 件・第4回 22 件・第5回 19 件（ほかに第5回の MD001 が 2 件）。第2回はファイル内の注釈で MD025 を止めており、第3回は各ページの題名を H2 にして style.css で大きさを保っている。
- 手本の sample（lsd-slidev-sample.md）は各ページの題名を H1 にしている。rulebook の 6.8 は、slides.md の注釈で MD003・MD022 以外を止めないとしている。
- 教材リポジトリには markdownlint の commit hook がなく、エラーは VS Code にだけ出ている。
- Slidev の画像の書き出しは実行の環境で失敗した前例がある（PJR-A0V0）ため、見た目の確認は利用者が行う。
- この run は、PJR-ACMP（worktree の volume 化）の作り直した後の確認を兼ねる。

## 3. 完了条件

- 教材リポジトリ（coderdojo-lessons）の markdownlint の設定で、`courses/**/slides.md` にだけ MD025 を止める。基本の設定は準備の commit（`72ff93b`）で既に `.markdownlintrc` へ移してあり、`.markdownlint-cli2.yaml` がそれを読み込んでいる。`.markdownlint-cli2.yaml` に `overrides`（`courses/**/slides.md` に `.markdownlint-slidev.yaml` を当てる）を足し、`.markdownlint-slidev.yaml` を作る。このリポジトリの `.markdownlint-cli2.yaml` と `.markdownlint-slidev.yaml` にならう。ファイルの削除・名前の変更はしない。
  - `.markdownlint-cli2.yaml` の `overrides` は、鍵を `filter` と `combine: merge` にして次の形で書く（`files` の鍵は markdownlint-cli2 に読まれない）。

    ```yaml
    overrides:
      - filter:
          - "courses/**/slides.md"
        combine: merge
        config:
          extends: .markdownlint-slidev.yaml
    ```

  - `.markdownlint-slidev.yaml` には `MD025: false` だけを書き、`extends` は書かない。基本の設定とは `combine: merge` で合わさる。
- スライド以外の Markdown（`lesson-plan.md` など）で MD025 が今までどおり効くことは、close の前にオーケストレーターが確かめる。executor はファイルを消せず統合に混ざるため、一時的なファイルを作らない。作業用のスクリプトなども作らない。
- 第2回（`020-balloon-game/slides.md`）の注釈を `<!-- markdownlint-disable MD003 MD022 -->` だけに戻す。
- 第3回（`030-music-art/slides.md`）の各ページの題名を H1 にし、ページの中の H3 は H2 にする。`style.css` の H2 向けの指定を H1 へ移し、見出しの大きさ・下線などの見た目を変えない。
- 第5回（`050-original-project/slides.md`）の H3 の小見出しを H2 にし、MD001 を直す。
- 第1回・第2回・第4回の、ページの中の H2 の小見出しはそのまま残す。
- 第1回の `lesson-plan.md` の素の URL を `<...>` で囲み、MD034 を直す。文言は変えない。
- 教材リポジトリの `docs/guides/slidev-guide.md` に、ページの題名を H1 にする書き方と MD025 の設定を書き、例の `## 今日のめあて` などを H1 に直す。
- 教材リポジトリで `npx markdownlint-cli2 "courses/**/*.md" "docs/**/*.md"` がエラーなしで通り、変えたファイルが `npx prettier --check` を通る。
- スライドの文言・ページの順番・部品は変えない。
- 見た目の確認は、利用者が `npx slidev` で第3回と第5回を開いて行う。agent には画像の書き出しを求めない。

## 4. 作業内容

| No  | 作業                           | 担当  | 状態 | メモ                                                                         |
| --- | ------------------------------ | ----- | ---- | ---------------------------------------------------------------------------- |
| 1   | 設定・スライド・ガイドを直す   | DEV   | done | 教材リポジトリで lint・prettier が通ることを確認した                         |
| 2   | 第3回・第5回の見た目を確かめる | indie | done | 利用者が `npx slidev` で開き、見出しに問題がないことを確かめた（2026-12-06） |

## 5. 対応結果

- `.markdownlint-cli2.yaml` に `overrides` を足し、`.markdownlint-slidev.yaml`（`MD025: false` のみ）を新規作成した。
- 第2回の注釈を `MD003 MD022` だけに戻し、第3回のページ題名を H1・ページ内の H3 を H2 にして `style.css` の H2 向け指定を H1 へ移した。第5回の H3 小見出しは H2 にした。
- 第1回 `lesson-plan.md` の素の URL を `<...>` で囲み、`docs/guides/slidev-guide.md` に H1 の書き方と MD025 の設定を追記した。
- `npx markdownlint-cli2 "courses/**/*.md" "docs/**/*.md"` は 0 件、変更ファイルは prettier を通った。
- close の前の確認（2026-12-06）:
  - 利用者が第3回・第5回を `npx slidev` で開き、見出しの見た目に問題がないことを確かめた。
  - オーケストレーターが、統合後の教材リポジトリ（`8e2dd0b`）で `npx markdownlint-cli2 "courses/**/*.md" "docs/**/*.md"` が 0 件（作業前は 63 件）であることを確かめた。
  - 設定を scratchpad に写し、H1 を 2 つ持つ `lesson-plan.md` には MD025 が出て、`slides.md` には出ないことを確かめた。
  - 第3回は、見出しの `#` を除くと変更前と同じ文であることを確かめた。
- 残課題: なし。

## 6. 関連ドキュメント

- _TODO_: 根拠・影響先・追跡先を `[[doc-id]]` 形式で記載する。
