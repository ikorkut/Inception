# Inception

A small Docker-based infrastructure built for the 42 curriculum: a WordPress site served over HTTPS, with every service in its own container built from a custom Dockerfile (no pre-built images).

## Architecture

```
            HTTPS :443
 client ───────────────▶  nginx  (TLS termination)
                             │  FastCGI :9000
                             ▼
                        wordpress  (php-fpm)
                             │  :3306
                             ▼
                          mariadb
```

- **nginx** – the only entry point, serves the site over TLS on port 443
- **wordpress** – PHP-FPM with WordPress, installed and configured on first start
- **mariadb** – database for WordPress
- All containers share an isolated bridge network (`my_network42`)
- WordPress files and the database are kept on bind-mounted volumes under `/home/ikorkut/data`

## Tech

Docker · Docker Compose · Debian · Nginx · TLS · PHP-FPM · WordPress · MariaDB · Make

## Getting started

```bash
# 1. Create your environment file and set your own values
cp srcs/.env.example srcs/.env

# 2. Set the database passwords in
#    srcs/requirements/mariadb/tools/initial_db.sql
#    srcs/requirements/wordpress/tools/wp-config.php

# 3. Build and start
make

# Stop
make down
```

The site is then available at `https://ikorkut.42.fr` (add it to `/etc/hosts` pointing to `127.0.0.1`).

## Security notes

- Credentials are never committed: `srcs/.env` is git-ignored and only a template is provided.
- nginx is the single exposed service; mariadb and wordpress are reachable only on the internal network.
