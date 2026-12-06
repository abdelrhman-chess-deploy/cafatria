#!/bin/sh
set -e
PORT="${PORT:-8080}"

mkdir -p /run/mysqld /var/lib/mysql
chown -R mysql:mysql /run/mysqld /var/lib/mysql
if [ ! -d /var/lib/mysql/mysql ]; then
  mysql_install_db --user=mysql --datadir=/var/lib/mysql >/tmp/install.log 2>&1 || true
fi
mysqld_safe --bind-address=127.0.0.1 >/tmp/mysqld.log 2>&1 &
i=0
while [ $i -lt 60 ]; do
  if mysqladmin ping --silent >/dev/null 2>&1; then break; fi
  i=$((i+1)); sleep 1
done

mysql -uroot -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '01158353178'; CREATE DATABASE IF NOT EXISTS cafeteriaa CHARACTER SET utf8mb4; FLUSH PRIVILEGES;" || true
mysql -uroot -p01158353178 cafeteriaa < /opt/schema.sql || echo "schema import failed"

echo "DirectoryIndex login.php index.php" > /etc/apache2/conf-enabled/zz-dirindex.conf
sed -ri "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf
sed -ri "s/:80>/:${PORT}>/" /etc/apache2/sites-available/000-default.conf
exec apache2-foreground
