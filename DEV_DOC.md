*This activity has been created as part of the 42 curriculum by basaad.*


# DEVELOPER DOCUMENTATION

# Overview

This project builds a complete multi-container infrastructure using Docker Compose.

Services:

- NGINX
- WordPress + php-fpm
- MariaDB

Each service has:

- dedicated Dockerfile
- startup script
- isolated container

---

# Docker Compose Architecture

Main file:

```txt
srcs/docker-compose.yml
```

Responsibilities:

- define services
- define volumes
- define networks
- define secrets
- configure restart policies

---

# Service Communication

```txt
Browser
   ↓ HTTPS
NGINX
   ↓ FastCGI
WordPress/php-fpm
   ↓ SQL
MariaDB
```

---

# NGINX Container

Directory:

```txt
srcs/requirements/nginx/
```

Responsibilities:

- HTTPS termination
- reverse proxy
- serving static files
- forwarding PHP requests to php-fpm

Important configuration:

```nginx
fastcgi_pass wordpress:9000;
```

NGINX communicates with WordPress container through Docker network.

---

# WordPress Container

Directory:

```txt
srcs/requirements/wordpress/
```

Responsibilities:

- install WordPress
- execute PHP using php-fpm
- connect to MariaDB

Packages installed:

- php-fpm
- php-mysql
- mariadb-client
- curl
- wget

---

# WordPress Automatic Installation

The setup script:

- downloads WordPress
- installs wp-cli
- creates wp-config.php
- installs WordPress automatically
- creates admin user
- creates secondary user

---

# php-fpm Configuration

php-fpm listens on:

```txt
9000
```

instead of Unix socket.

This allows inter-container communication.

---

# MariaDB Container

Directory:

```txt
srcs/requirements/mariadb/
```

Responsibilities:

- database initialization
- user creation
- WordPress database management

Important configuration:

```txt
bind-address = 0.0.0.0
```

Allows remote container connections.

---

# Waiting Loops

Both WordPress and MariaDB use waiting loops.

Reason:

```txt
container started ≠ service ready
```

Example:

```bash
until mysqladmin ping --silent
```

This prevents startup race conditions.

---

# Docker Volumes

Used for persistence.

## WordPress Volume

Stores:

- uploads
- themes
- plugins
- configuration

---

## MariaDB Volume

Stores:

- database tables
- users
- posts
- comments

---

# Docker Network

Custom bridge network used for:

- service isolation
- internal communication
- DNS resolution between containers

Containers communicate using service names.

Examples:

```txt
wordpress → mariadb
nginx → wordpress
```

---

# Secrets

Passwords stored inside:

```txt
srcs/secrets/
```

Mounted inside containers:

```txt
/run/secrets/
```

Advantages:

- safer credential handling
- avoids exposing passwords in environment variables

---

# Makefile Commands

## Build + Start

```bash
make
```

---

## Stop Containers

```bash
make down
```

---

## Full Cleanup

```bash
make clean
```

---

## Rebuild Infrastructure

```bash
make re
```

---

## View Logs

```bash
make logs
make logs_nginx
make logs_mariadb
make logs_wordpress
```

## view containers

```bash
make ps
```
---

# Useful Docker Commands

## Inspect Network

```bash
docker network inspect srcs_inception
```

---

## Inspect Volumes

```bash
docker volume ls
```

---

## Enter Container

```bash
docker exec -it nginx bash
```

---

# Persistence Verification

1. Create WordPress content
2. Restart infrastructure:

```bash
make down
make
```

3. Verify data still exists

---

# Security Notes

- Only port 443 exposed
- HTTPS enabled
- TLSv1.2/TLSv1.3 enforced
- Secrets separated from environment configuration
- Containers isolated through Docker networking

---

# Common Debugging Commands

## View Logs

```bash
make logs
```

---

## Check Container Status

```bash
docker ps -a
```

---

## Check Networks

```bash
docker network ls
```

---

## Check Volumes

```bash
docker volume ls
```
