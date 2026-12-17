# Docker 環境

リポジトリ直下で実行します。ビルドと実行の設定は [compose.yaml](../compose.yaml) が持ち、`make` は Compose を呼ぶだけです。

```bash
make build
make run
make run RUN_COMMAND='python3 -m unittest discover -s test/tools'
```

`make build` は依存環境を構築し、`make run` は今のクローンをマウントします。ソースを編集してもイメージの再ビルドは不要です。コマンドを指定しなければシェルを開き、指定すればコンテナ内で実行します。C++ の場合は対象ディレクトリの [CMake の手順](../documents/design/cpp-build-layout.md) に従います。

<a id="git-over-ssh-in-a-container"></a>
<a id="ssh"></a>

## コンテナ内での Git over SSH

ホストのセットアップは済んでいる前提です。必要な実行だけ `SSH=1` を付けます。

```bash
make run SSH=1
```

既存の `SSH_AUTH_SOCK` と `$HOME/.ssh/known_hosts`（変更する場合は `PROJECT_SSH_KNOWN_HOSTS`）だけを読み取り専用で渡します。通常のビルドと実行は認証に依存しません。入力不足や認証失敗はそのままエラーになり、認証の初期化・再確認や、秘密鍵・トークンのコピーはしません。このソケットで GitHub API や HTTPS の認証はできません。信頼できないコードにも渡さないでください。

Docker デーモンからマウント元が見え、コンテナのユーザーにアクセス権が必要です。既定は非 root の `project`。UID/GID の調整が必要な環境だけ `PROJECT_USER` を指定してください。
