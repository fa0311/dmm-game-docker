# dmm-game-docker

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
dgp uninstall mementomori
dgp remove mementomori
```

`uninstall` はゲームのファイルを消し、`remove` はマイゲームから外します。Wine の代わりに別のコマンドを通して起動するときは、`dgp --launch-prefix "gamemoderun wine" launch mementomori` のように指定します（環境変数 `DGP_LAUNCH_PREFIX` でも指定できます）。

## 保存されるもの

| ボリューム | 内容 |
|---|---|
| `games` | ゲームのファイル |
| `wine` | Wine の環境 |
| `data` | DMM のログイン（アクセストークンとブラウザーのプロファイル）、インストール済みのゲームの一覧 |

`data` には DMM のアクセストークンが入っています。他人に渡さないでください。
