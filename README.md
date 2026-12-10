Jetson用MAVROSのDockerfile

## 設定

docker-compose.yamlの以下の部分を、実際のGCS(Mission PlannerやQground control)を走らせるPCのIPアドレスに書き換えること。
- GCS_IP=192.168.127.1

## ビルドと起動

docker-compose.yamlと同じディレクトリで以下を実行する。初回はイメージのビルドも自動で行われる。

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
