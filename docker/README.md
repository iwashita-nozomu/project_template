# Docker 環境

[Dockerfile](Dockerfile) は任意で使える Ubuntu 24.04 の環境例です。ビルド時点のソースをコピーし、コンテナは非 root の `project` ユーザーで実行します。リポジトリ直下で実行してください。

```bash
make build
docker run --rm -it project-template:dependencies
```

コンテナ内でも [C++ の検証手順](../test/cpp/README.md) や `python3 path/to/script.py` など、通常のコマンドを使います。Python は標準ライブラリを含みます。派生リポジトリでは必要な依存とマウントだけを自身の環境設定に追加し、C++ の依存は [担当する CMake プロジェクト](../documents/design/cpp-build-layout.md) に宣言します。

<a id="git-over-ssh-in-a-container"></a>
<a id="ssh"></a>

## コンテナ内での Git over SSH

ホストの Git、`gh`、SSH エージェントは設定済みとします。`make build` の後、Git over SSH が必要な場合のみ次を使います。通常のビルドとコンテナ起動には SSH は不要です。

```bash
docker compose -f docker/compose.ssh.yml run --rm project
```

既存の `SSH_AUTH_SOCK` と `$HOME/.ssh/known_hosts`（変更する場合は `PROJECT_SSH_KNOWN_HOSTS`）を読み取り専用でマウントします。秘密鍵、SSH 設定、GitHub トークンは渡しません。このソケットは GitHub API や HTTPS の認証には使えません。入力の不足や認証失敗は実行時のエラーになり、事前の確認や初期化は行いません。

SSH エージェントは署名要求を受け付けるので、信頼できないコードにはソケットを渡さないでください。Docker デーモンが両方のパスにアクセスでき、コンテナのユーザーがソケットを使える必要があります。リモートや Lima の場合はデーモン側の既存ソケットを使います。rootless Docker でソケットの所有者がコンテナの UID 0 に対応する場合は、その起動に限り `PROJECT_SSH_USER=0:0` を指定できます。
