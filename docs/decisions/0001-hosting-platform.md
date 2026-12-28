# ホスティングにCloudflare Workersを採用し、そのランタイム上でHonoを動かす

## Context and Problem Statement

チームで作戦盤をリアルタイムに編集し、プレーをコマ送りで説明しながら共有できるようにしたい。
個人開発のため、費用と運用の手間を抑えられるホスティング先を選びたい。

## Considered Options

* Cloudflare Workers + Hono
* Vercel + Go

## Decision Outcome

Chosen option: "Cloudflare Workers + Hono", because Durable Objectsにより、WebSocketの接続と作戦盤の状態を1か所で扱えるから。

### Consequences

* Good, because リバースプロキシやSSL証明書の管理、DDoS対策などをCloudflareに任せられ、運用の手間を最小限にできる
* Good, because V8 isolateによりコールドスタートがほとんどなく、リクエスト元に近いエッジで実行されるため、低レイテンシを期待できる
* Good, because Redisなどの外部サービスを使わずに、リアルタイムの状態共有を実現できる
* Good, because Workers向けに生まれたHonoは、主要なJavaScriptランタイムで動く軽量なフレームワークでありながら、エコシステムも充実している
* Bad, because サーバーレス環境ではプロセスの常駐を前提にできず、依存関係の初期化や使い回しに工夫が必要になる
* Bad, because アイドル状態が続くとDurable Objectsのインメモリデータが消えるため、データを正しく保つための設計が必要になる
* Bad, because ベンダーロックインが強く、他の環境へ移しにくい
