# 作戦盤はDurable Objects内部のSQLite、その他の永続データはD1に保存する

## Context and Problem Statement

作戦盤は複数人が同時に編集し、ユーザーやワークスペースなどは通常のREST APIで読み書きする。
当初は作戦盤をJSONBで持つためにPostgreSQLを使う予定だったが、Neonは東京リージョンがなくレイテンシーが大きく、Supabaseは無料プランでは一定期間使われないと停止する(2026年12月時点)。

## Considered Options

* PlanetScale (PostgreSQL)に保存し、作戦盤はJSONBで持つ
* 作戦盤はDurable Objects内部のSQLite、その他はD1

## Decision Outcome

Chosen option: "作戦盤はDurable Objects内部のSQLite、その他はD1", because 作戦盤を編集する場所にそのまま保存でき、外部のDBとの通信によるレイテンシーをなくせるから。

### Consequences

* Good, because 作戦盤の正となるデータが1か所にまとまり、DBとの整合性の管理が不要になる
* Good, because リクエストのたびに外部DBへ接続し直す必要がなく、テストの待ち時間も短くできる
* Bad, because 作戦盤がプレイブックごとに分かれて保存されるため、複数のプレイブックをまたいだ検索が難しい
* Bad, because PostgreSQLのJSONBで保存する場合と違い、作戦盤の中身を外から直接確認しにくい
