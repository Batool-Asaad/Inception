
*This activity has been created as part of the 42 curriculum by basaad.*

# Inception

## Project Description

Inception is a system administration and DevOps project focused on building a complete Docker-based infrastructure.

The infrastructure contains multiple isolated services communicating together through Docker networks.

This project includes:

- NGINX container with HTTPS/TLS
- WordPress container using php-fpm
- MariaDB container
- Docker volumes for persistence
- Docker secrets for passwords
- Docker Compose orchestration
- Makefile automation

The objective is to understand:

- containerization
- infrastructure architecture
- service isolation
- networking
- persistence
- reverse proxy systems
- Docker workflow

---

# Infrastructure Architecture

```txt
Browser
   ↓ HTTPS
NGINX container
   ↓ FastCGI
WordPress + php-fpm container
   ↓ SQL
MariaDB container
```

Each container has a single responsibility:

| Service | Responsibility |
|---|---|
| NGINX | HTTPS reverse proxy + web server |
| WordPress | PHP application execution |
| MariaDB | Database storage |

---

# Project Structure

```txt
.
├── Makefile
├── README.md
├── USER_DOC.md
├── DEV_DOC.md
└── srcs/
    ├── docker-compose.yml
    ├── .env
    ├── secrets/
    └── requirements/
        ├── nginx/
        ├── wordpress/
        └── mariadb/
```

---

# Technologies Used

- Docker
- Docker Compose
- Debian 12
- NGINX
- WordPress
- php-fpm
- MariaDB
- OpenSSL
- Bash scripting

---

# How Docker Works In This Project

Docker creates isolated environments called containers.

Each service runs independently:

- nginx container
- wordpress container
- mariadb container

Containers communicate using a private Docker network.

Docker Compose manages:

- image building
- container creation
- networking
- volumes
- restart policies

---

# Docker vs Virtual Machines

| Docker | Virtual Machine |
|---|---|
| Lightweight | Heavy |
| Shares host kernel | Full OS per VM |
| Faster startup | Slower startup |
| Lower resource usage | Higher resource usage |
| Portable containers | Larger system images |

Docker containers are more efficient because they share the host operating system kernel.

---

# Secrets vs Environment Variables

## Environment Variables

Used for:

- configuration values
- domain names
- usernames
- non-sensitive settings

Example:

```env
DOMAIN_NAME=basaad.42.fr
MYSQL_USER=wpuser
```

---

## Docker Secrets

Used for:

- passwords
- sensitive credentials

Secrets are mounted inside:

```txt
/run/secrets/
```

Example:

```bash
cat /run/secrets/db_password
```

Secrets are safer than storing passwords directly inside `.env` files.

---

# Docker Network vs Host Network

## Docker Network

Containers communicate through an isolated virtual network.

Advantages:

- service isolation
- better security
- container name resolution
- controlled communication

Example:

```txt
wordpress → mariadb
```

---

## Host Network

Containers share the host network directly.

Disadvantages:

- less isolation
- security risks
- port conflicts

This project uses Docker bridge networking.

---

# Docker Volumes vs Bind Mounts

## Docker Volumes

Managed by Docker.

Advantages:

- easier persistence
- safer management
- portable

Used in this project for:

- WordPress data
- MariaDB data

---

## Bind Mounts

Direct mapping between host folder and container folder.

Advantages:

- direct host access
- easier debugging

Disadvantages:

- tighter dependency on host filesystem

---

# HTTPS / TLS

NGINX uses:

- TLSv1.2
- TLSv1.3

A self-signed certificate is generated using OpenSSL.

HTTPS ensures encrypted communication between browser and server.

---

# Why php-fpm?

NGINX cannot execute PHP code directly.

php-fpm acts as a PHP execution engine.

Flow:

```txt
NGINX receives request
→ forwards PHP request to php-fpm
→ php-fpm executes PHP
→ response returned to nginx
```

---

# AI Usage

AI tools were used for:

- learning Docker concepts
- debugging infrastructure issues
- understanding networking concepts
- improving documentation quality
- understanding service communication

All implementation, testing, debugging, and understanding of the infrastructure were reviewed and validated manually.

---

# Resources

Official documentation:

- https://docs.docker.com/
- https://nginx.org/en/docs/
- https://wordpress.org/support/
- https://mariadb.org/documentation/
- https://www.php.net/manual/en/install.fpm.php

---

# Final Notes

This project demonstrates:

- containerization
- infrastructure orchestration
- reverse proxy systems
- secure networking
- persistent storage
- multi-service architecture
- Docker-based deployment

