# Docker 環境

リポジトリ直下で実行します。ビルドと実行の設定は [compose.yaml](../compose.yaml) が持ち、`make` は Compose を呼ぶだけです。

```bash
make build
make run
make run FILE=path/to/script.py
make run FILE=experiments/example
```

`make build` は依存環境を構築し、`make run` は今のクローンをマウントします。ソースを編集してもイメージの再ビルドは不要です。`FILE` を省略するとシェルを開きます。`.py` はコンテナ内の Python で実行します。ディレクトリを指定すると、そのディレクトリを CMake で構成して `run` ターゲットを実行します。構成先は `workspace/build/` 配下です。指定したパスだけを使い、ファイルの自動探索はしません。

<a id="git-over-ssh-in-a-container"></a>
<a id="ssh"></a>

## コンテナ内での Git over SSH

ホストのセットアップは済んでいる前提です。`make run` は既存の `SSH_AUTH_SOCK` と `$HOME/.ssh/known_hosts`（変更する場合は `PROJECT_SSH_KNOWN_HOSTS`）だけを読み取り専用で渡します。`make build` では渡しません。入力不足や認証失敗はそのままエラーになり、認証の初期化・再確認や、秘密鍵・トークンのコピーはしません。このソケットで GitHub API や HTTPS の認証はできません。信頼できないコードにも渡さないでください。

Docker デーモンからマウント元が見え、コンテナのユーザーにアクセス権が必要です。既定は非 root の `project`。UID/GID の調整が必要な環境だけ `PROJECT_USER` を指定してください。
