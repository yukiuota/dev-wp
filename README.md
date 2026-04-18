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
