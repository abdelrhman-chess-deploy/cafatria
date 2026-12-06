#!/bin/sh
set -e
PORT="${PORT:-8080}"

mkdir -p /run/mysqld /var/lib/mysql
chown -R mysql:mysql /run/mysqld /var/lib/mysql

if [ ! -d /var/lib/mysql/mysql ]; then
  echo "initialising mysql datadir"
  mariadb-install-db --user=mysql --datadir=/var/lib/mysql --auth-root-authentication-method=normal >/tmp/install.log 2>&1 \
    || mysql_install_db --user=mysql --datadir=/var/lib/mysql >>/tmp/install.log 2>&1 \
    || { echo "mysql_install_db failed:"; tail -20 /tmp/install.log; }
fi

echo "starting mysqld"
mysqld_safe --user=mysql --datadir=/var/lib/mysql --socket=/run/mysqld/mysqld.sock --bind-address=127.0.0.1 >/tmp/mysqld.log 2>&1 &
i=0
while [ $i -lt 60 ]; do
  if mysqladmin ping --silent >/dev/null 2>&1; then echo "mysqld is up"; break; fi
  i=$((i+1)); sleep 1
done
if ! mysqladmin ping --silent >/dev/null 2>&1; then
  echo "mysqld did not start:"; tail -30 /tmp/mysqld.log; tail -20 /tmp/install.log 2>/dev/null
fi

mysql -uroot -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '01158353178'; CREATE DATABASE IF NOT EXISTS cafeteriaa CHARACTER SET utf8mb4; FLUSH PRIVILEGES;" \
  && echo "db ready" || echo "db setup failed"
mysql -uroot -p01158353178 cafeteriaa < /opt/schema.sql && echo "schema imported" || echo "schema import failed"

echo "DirectoryIndex login.php index.php" > /etc/apache2/conf-enabled/zz-dirindex.conf
sed -ri "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf
sed -ri "s/:80>/:${PORT}>/" /etc/apache2/sites-available/000-default.conf
exec apache2-foreground
