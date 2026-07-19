# WordPress Docker 開発環境

Docker を使ったローカル WordPress 開発環境です。

## 必要なもの

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

## 使い方

### 起動

```bash
docker compose up -d
```

ブラウザで http://localhost:8080 を開く。

初回起動時は `wp-setup.sh` が自動実行され、以下がセットアップ済みの状態になる（インストール画面は表示されない）:

- WordPress 本体のインストール（管理者: admin / admin）
- 日本語化（サイト言語: ja、タイムゾーン: Asia/Tokyo）
- パーマリンク: `/%postname%/`（投稿名）
- プラグインのインストール・有効化（wp-multibyte-patch, contact-form-7）
  - リストは `wp-setup.sh` 冒頭の `PLUGINS` 変数で変更可

### 停止

```bash
docker compose down
```

### 完全削除（DBも消す）

```bash
docker compose down -v
```

## ディレクトリ構成

```
.
├── docker-compose.yml
├── wp-setup.sh # 初期セットアップ（言語・パーマリンク等を自動設定）
├── themes/     # テーマ開発用（WordPressに自動マウント）
└── plugins/    # プラグイン開発用（WordPressに自動マウント）
```

## 接続情報

| 項目 | 値 |
|------|-----|
| URL | http://localhost:8080 |
| DB名 | wordpress |
| DBユーザー | wordpress |
| DBパスワード | wordpress |
