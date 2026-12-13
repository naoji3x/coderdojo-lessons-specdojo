---
specdojo:
  id: prj-0001:pjr-bbbs-notice-records-migration-0-15
  type: project
  status: draft
  rulebook: specdojo:pjr-rulebook
  part_of:
    - prj-0001:pjr-index
  item_type: todo
  item_status: done
  priority: medium
  registered_at: "2026-12-13T05:07:38Z"
  completed_at: "2026-12-13T05:10:02Z"
  conclusion: 5092a73 で実行記録を 0.15.0 の置き場と名前へ移し終えた
---

# PJR-BBBS 実行記録を 0.15.0 の置き場と名前へ移す

## 1. 概要

実行記録に 0.15.0 より前の置き場や名前が残っている。配布物の移行の入口 `migrate-records.js` で、`docs/ja/projects/prj-0001/execution` の記録を決まった順番で新しい置き場と名前へ移す。

## 2. 入力

- specdojo 0.17.0 の移行のお知らせ `notice:records-migration-0-15` から起票した（この印で同じお知らせを 2 回は起票しない）

## 3. 完了条件

- `--dry-run` の結果（段ごとの `moves`・`updates`・`missing`・`skipped` の件数）を個票の対応結果に書いてから移す。
- 移した結果を commit する。
- もう一度 `--dry-run` を流すと、どの段も `moves` と `updates` が空になり、`deferred` の段も無い。
- `npx specdojo exec validate --project prj-0001 --records-only` が通る。
- `npx specdojo build --only dashboard --project prj-0001` で実行記録の一覧に移した記録が出る。
- 移せない記録（plan・result の片方または両方が欠けた組と evidence だけの組は `missing`、形の分からない記録は `skipped`）は元の置き場に残る。残ったものは個票の対応結果に理由を書いて残すか、手で片付ける。

## 4. 作業内容

| No  | 作業                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | 担当                  | 状態 | メモ                                                                                      |
| --- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------- | ---- | ----------------------------------------------------------------------------------------- |
| 1   | 同じ project を扱う全員（人・CI・別の clone）の specdojo CLI を 0.15.0 以上にそろえる。古い CLI は移した後の記録を `exec validate --records-only` で名前の違反として扱う。                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     | specdojo-orchestrator | done | この clone の CLI を 0.17.0 に上げた（3fe7e13）。ほかに prj-0001 を扱う clone・CI はない  |
| 2   | 対象 project の `exec run`・`exec queue` を止め、`git worktree list` で残る exec worktree（`exec/` のブランチ）を `exec worktree remove` で片付ける。                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          | specdojo-orchestrator | done | exec status で実行中の項目がなく、git worktree list に exec worktree がないことを確かめた |
| 3   | `node node_modules/specdojo/dist/migrations/migrate-records.js --project prj-0001 --dry-run` を流し、段ごとの `moves`・`updates`・`missing`・`skipped` を確かめる。段は run-records → run-dirs → item-named-runs → events → record-layout → trial-records の順で、後の段は今の作業ツリーで見積もるため、前の段が移すと件数が変わる。                                                                                                                                                                                                                                                                                                                                                           | specdojo-orchestrator | done | 段ごとの件数は対応結果に書いた                                                            |
| 4   | `--dry-run` を外して同じコマンドを流す。各段を移して stage まで行い、commit はしない。ある段が失敗したら、出力の `failed` と標準エラー出力に止まった段と理由が出る。原因を片付けて同じコマンドを流し直す（移し終えた段は何もしない）。                                                                                                                                                                                                                                                                                                                                                                                                                                                         | specdojo-orchestrator | done | 失敗した段はない                                                                          |
| 5   | `git status --porcelain` で 2 文字目が空白でない状態が残っていないことを確かめ、commit する。                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | specdojo-orchestrator | done | 5092a73 で commit した                                                                    |
| 6   | exec-events の専用ブランチ（`sync` か `register_sync`）が有効な project では、統合ブランチで流すと events の段は移さずに `deferred` として手順を示す（統合ブランチで event を移すと `register-branch-guard` が commit を止めるため）。統合ブランチで他の段を commit した後、専用ブランチの worktree（無ければ `npx specdojo register branch-refresh --project prj-0001 --sync exec-events` で用意する）で exec run を止めたまま同じ入口を流す。そこでは events の段だけが移して stage する。その worktree で commit して `npx specdojo register branch-push --project prj-0001 --sync exec-events` で送り、統合ブランチで `npx specdojo register branch-merge --project prj-0001` で取り込む。 | specdojo-orchestrator | open | 当たらない: この project は sync も register_sync も使っていない                          |

## 5. 対応結果

- 2026-12-13 に、specdojo 0.17.0 の `migrate-records.js` で移し終えた（commit `5092a73`、`feature/prj-0001/specdojo-0.17.0` から develop へ取り込み済み）。お知らせは移した後に起票したため、記録として残す。
- 移す前の `--dry-run` の件数（本実行も同じ）:

  | 段              | moves | updates | missing | skipped |
  | --------------- | ----- | ------- | ------- | ------- |
  | run-records     | 0     | 0       | 2       | 0       |
  | run-dirs        | 1     | 3       | 0       | 0       |
  | item-named-runs | 7     | 8       | 0       | 0       |
  | events          | 36    | 0       | 0       | 0       |
  | record-layout   | 0     | 0       | 0       | 0       |
  | trial-records   | 0     | 0       | 0       | 0       |

- 確かめたこと: 再度の `--dry-run` でどの段も `moves`・`updates` が空で、`deferred` の段は無い。`exec validate --records-only` が通る。`build --only dashboard` の実行記録の一覧に、移した記録が新しいパスで出る。
- missing の 2 件（PJR-BR5A の `20261024T113909750Z-5a0bf557`、PJR-W05J の `20261025T043005686Z-80d537ad`）は、止まった run の証拠として `integrate.log` だけを残した記録で、plan と result がない。古い置き場（`execution/exec/evidence/`）にそのまま残す。
- 作業内容の 6（exec-events の専用ブランチ）は、この project が `sync` も `register_sync` も使っていないため当たらない。

## 6. 関連ドキュメント

- _TODO_: 根拠・影響先・追跡先を `[[doc-id]]` 形式で記載する。
