Jetson用MAVROSのDockerfile

## 設定

艇ごとに compose ファイルを分けている（値は接続表に準拠）。

| ファイル | 搭載艇 |
|---|---|
| docker-compose.asv1.yaml | ASV1 |
| docker-compose.asv2.yaml | ASV2 |
| docker-compose.asv3.yaml | ASV3 |

各 Jetson で、搭載する艇のファイルへのリンクを `docker-compose.yaml` という名前で一度だけ作る（例は ASV2）。このリンクは Git の管理外。

```bash
ln -s docker-compose.asv2.yaml docker-compose.yaml
ls -l docker-compose.yaml   # どの艇のファイルを指しているか確認
```

以降は `docker compose` コマンドだけで、その艇の設定で動く。

各ファイルの環境変数は次のとおり。

| 環境変数 | ASV1 | ASV2 | ASV3 | 説明 |
|---|---|---|---|---|
| ROS_DOMAIN_ID | 0 | 0 | 0 | 全機共通 |
| ROS_NAMESPACE | /asv1 | /asv2 | /asv3 | トピックは `/asvN/mavros/...` になる |
| GCS_IP | 192.168.11.21 | 192.168.11.21 | 192.168.11.21 | MAVProxy を走らせる PC |
| GCS_PORT | 14551 | 14552 | 14553 | MAVProxy の受信ポート（Jetson 側も同じ番号で受信） |
| TGT_SYSTEM | 1 | 2 | 3 | Pixhawk の MAV_SYSID と必ず一致させる |

環境変数を変えただけなら `docker compose up -d` で反映される（ビルド不要）。共通部分（build、devices など）を変えるときは、3つのファイルをすべて直すこと。

## ビルドと起動

リンクを作ったディレクトリで以下を実行する。初回はイメージのビルドも自動で行われる。

```bash
docker compose up -d
```

Dockerfileやentrypoint.shを変更した場合は、`--build` を付けてイメージを作り直す。

```bash
docker compose up -d --build
```

## 自動起動

`restart: always` を設定しているため、一度 `docker compose up -d` で起動しておけば、Jetsonの起動時に自動でMAVROSコンテナが立ち上がる。Docker自体が自動起動になっていない場合は以下を実行しておく。

```bash
sudo systemctl enable docker
```

自動起動を止めたい場合は `docker compose down` でコンテナを削除する。

## 動作確認

```bash
docker ps                # mavros コンテナが Up になっていること
docker logs -f mavros    # MAVROS のログ
```
