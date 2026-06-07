*This activity has been created as part of the 42 curriculum by basaad.*


# USER DOCUMENTATION

# Overview

This infrastructure runs a WordPress website using Docker containers.

Services:

- NGINX
- WordPress + php-fpm
- MariaDB

---

# Requirements

Before running the project:

- Docker installed
- Docker Compose installed
- Linux environment
- Domain configured in `/etc/hosts`

Example:

```txt
127.0.0.1 basaad.42.fr
```

---

# Starting The Infrastructure

Run:

```bash
make
```

This command:

- builds images
- creates containers
- creates network
- starts services

---

# Accessing The Website

Open:

```txt
https://basaad.42.fr
```

A browser security warning may appear because the project uses a self-signed certificate.

This is normal.

---

# Accessing WordPress Admin Panel

Open:

```txt
https://basaad.42.fr/wp-admin
```

Login using admin credentials.

---

# Available Make Commands

## Start Infrastructure

```bash
make
```

---

## Stop Infrastructure

```bash
make down
```

---

## Full Cleanup

```bash
make clean
```

Removes:

- containers
- images
- volumes
- unused Docker resources

---

## Rebuild Everything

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

---

# Checking Containers

```bash
make ps
```

Expected containers:

- nginx
- wordpress
- mariadb

---

# Checking Volumes

Run:

```bash
docker volume ls
```

Expected volumes:

- wordpress_data
- mariadb_data

---

# Persistence Test

1. Create a WordPress post
2. Run:

```bash
make down
make
```

3. Refresh website

The post should still exist.

---

# HTTPS Verification

Only HTTPS should work:

```txt
https://basaad.42.fr
```

HTTP access should fail.

---

# Common Problems

## Website Not Opening

Check containers:

```bash
docker ps
```

---

## 502 Bad Gateway

Usually caused by:

- php-fpm not running
- nginx misconfiguration

Check logs:

```bash
make logs
```

---

## Database Connection Error

Possible causes:

- wrong database credentials
- MariaDB not ready
- network issue

---

# Stopping Everything

Run:

```bash
make down
```

---

# Notes

- Containers are isolated
- Data persists using Docker volumes
- Passwords are managed using Docker secrets
- Services communicate using Docker networking

