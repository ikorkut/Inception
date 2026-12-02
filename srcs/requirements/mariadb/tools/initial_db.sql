CREATE DATABASE IF NOT EXISTS wordpress;
CREATE USER IF NOT EXISTS 'ikorkut'@'%' IDENTIFIED BY 'change_me_db_password';
GRANT ALL PRIVILEGES ON wordpress.* TO 'ikorkut'@'%';
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY 'change_me_root_password';
