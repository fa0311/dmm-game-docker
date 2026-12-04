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
2. デスクトップの **DMM GAMES** を実行します。初回はブラウザーが開くので、DMM にログインしてください。
3. `games.yml` に書いたゲームがインストールされ、ゲームごとのランチャーがデスクトップにできます。
4. ランチャーを実行すると、最新版に更新してから Wine で起動します。

## ゲームを選ぶ

インストールしておくゲームは `games.yml` に書きます。書き換えたら、もう一度 **DMM GAMES** を実行してください。

```yaml
directory: ~/games
games:
  - product_id: mementomori
  - product_id: shinonex
    agree_to_terms: true   # 利用規約を読み、同意していることの宣言
```

- マイゲームに無いゲームは追加されます。
- 利用規約に未同意のゲームは、規約が表示されて同意するか尋ねられます。`agree_to_terms: true` と書いておけば尋ねられません。
- `games.yml` から消しても、アンインストールはされません。

書式の詳細は [CLI の説明](https://github.com/fa0311/DMMGamePlayerFastLauncher/blob/master/docs/CLI.md) を見てください。コンテナーの中では `dgp apply ~/games.yml`、`dgp launch <product_id>`、`dgp list` として使えます。

## 保存されるもの

| ボリューム | 内容 |
|---|---|
| `games` | ゲームのファイル |
| `wine` | Wine の環境 |
| `data` | DMM のログイン（アクセストークンとブラウザーのプロファイル）、インストール済みのゲームの一覧 |

`data` には DMM のアクセストークンが入っています。他人に渡さないでください。
