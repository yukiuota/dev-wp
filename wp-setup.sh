#!/bin/sh
# WordPress 初期セットアップ（docker compose up 時に wpcli サービスが実行）
# 何度実行しても同じ結果になるようにしてある

set -e

# 初回セットアップ時に wordpress.org からインストール・有効化するプラグイン(スラッグをスペース区切りで)
PLUGINS="wp-multibyte-patch contact-form-7"

echo "Waiting for WordPress files..."
until [ -f /var/www/html/wp-config.php ]; do sleep 2; done

# wp db check は MariaDB クライアント経由で MySQL 8 に接続できないため、
# WordPress 本体と同じ mysqli で接続確認する
echo "Waiting for database..."
until php -r 'exit(@mysqli_connect(getenv("WORDPRESS_DB_HOST"), getenv("WORDPRESS_DB_USER"), getenv("WORDPRESS_DB_PASSWORD"), getenv("WORDPRESS_DB_NAME")) ? 0 : 1);'; do sleep 2; done

if wp core is-installed >/dev/null 2>&1; then
  echo "WordPress is already installed. Skipping setup."
  exit 0
fi

echo "Installing WordPress..."
wp core install \
  --url=http://localhost:8080 \
  --title="WordPress Dev" \
  --admin_user=admin \
  --admin_password=admin \
  --admin_email=admin@example.com \
  --skip-email

echo "Configuring language..."
wp language core is-installed ja || wp language core install ja
wp site switch-language ja

echo "Configuring options..."
wp option update timezone_string 'Asia/Tokyo'
wp option update date_format 'Y-m-d'
wp option update time_format 'H:i'
wp option update permalink_structure '/%postname%/'
wp rewrite flush

echo "Installing plugins..."
for plugin in $PLUGINS; do
  # ./plugins に既に存在するもの(開発中・導入済み)はダウンロードせず有効化のみ
  wp plugin is-installed "$plugin" 2>/dev/null || wp plugin install "$plugin"
  wp plugin activate "$plugin"
done

echo "Setup complete: http://localhost:8080 (admin / admin)"
