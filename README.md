# dmm-game-docker

> [!WARNING]
> このリポジトリは廃止しました。Docker イメージは [DMMGamePlayerFastLauncher](https://github.com/fa0311/DMMGamePlayerFastLauncher) に統合されています。今後は [Docker で使う](https://github.com/fa0311/DMMGamePlayerFastLauncher/blob/master/docs/DOCKER.md) を見てください。以前のボリューム（ゲーム・Wine の環境・ログイン）はそのまま使えます。
>
> This repository is no longer maintained. The Docker image now lives in [DMMGamePlayerFastLauncher](https://github.com/fa0311/DMMGamePlayerFastLauncher/blob/master/docs/DOCKER.md).

DMM GAMES のゲームを、DMM GAMES PLAYER なしで Docker の中の Wine で動かします。
ブラウザーから操作できるデスクトップ（[Kasm](https://github.com/kasmtech/workspaces-images)）に、[DMMGamePlayerFastLauncher](https://github.com/fa0311/DMMGamePlayerFastLauncher) の CLI を入れたイメージです。

## 使い方

```sh
git clone --recurse-submodules https://github.com/fa0311/dmm-game-docker
cd dmm-game-docker
docker compose up -d --build
```

1. `https://localhost:6951` を開き、ユーザー `kasm_user`、パスワード `password`（`docker-compose.yml` の `VNC_PW`）でログインします。
2. デスクトップの **Install DMM game** を実行し、ゲームの product_id（例：`mementomori`）を入力します。初回はブラウザーが開くので、DMM にログインしてください。
3. ゲームがマイゲームに追加されてインストールされ、そのゲームのランチャーがデスクトップにできます。利用規約に未同意のゲームは、規約が表示されて同意するか尋ねられます。
4. ランチャーを実行すると、最新版に更新してから Wine で起動します。

## CLI

コンテナーの中では、[DMMGamePlayerFastLauncher の CLI](https://github.com/fa0311/DMMGamePlayerFastLauncher/blob/master/docs/CLI.md) を `dgp` として使えます。product_id を調べるときや、成人向けのゲームを入れるときはこちらを使ってください。

```sh
dgp search メメントモリ
dgp add mementomori
dgp install mementomori
dgp update mementomori
dgp launch mementomori
dgp list
```

## 保存されるもの

| ボリューム | 内容 |
|---|---|
| `games` | ゲームのファイル |
| `wine` | Wine の環境 |
| `data` | DMM のログイン（アクセストークンとブラウザーのプロファイル）、インストール済みのゲームの一覧 |

`data` には DMM のアクセストークンが入っています。他人に渡さないでください。
