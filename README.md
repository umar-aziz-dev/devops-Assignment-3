# Student Course Management System

**Roll Number:** l1f22bscs0277  
**Assignment:** DevOps Assignment 03 — Docker Compose  

---

## Project Overview

A containerized Student Course Management System using Docker Compose with PostgreSQL as the database, pgAdmin for GUI-based database management, and Adminer as a lightweight web-based DB client.

---

## Folder Structure

```
Assignment_3/
├── .env
├── docker-compose.yml
├── init.sql
└── README.md
```

---

## Environment Variables

| Variable | Value | Description |
|---|---|---|
| `POSTGRES_DB` | `studentdb_l1f22bscs0277` | PostgreSQL database name |
| `POSTGRES_USER` | `user_l1f22bscs0277` | PostgreSQL username |
| `POSTGRES_PASSWORD` | `Pg@L1F22BSCS0277#Secure!` | PostgreSQL password |
| `PGADMIN_DEFAULT_EMAIL` | `l1f22bscs0277@devops.edu.pk` | pgAdmin login email |
| `PGADMIN_DEFAULT_PASSWORD` | `PgAdmin@L1F22BSCS0277!` | pgAdmin login password |
| `POSTGRES_PORT` | `5432` | Host port for PostgreSQL |
| `PGADMIN_PORT` | `5050` | Host port for pgAdmin |
| `ADMINER_PORT` | `8080` | Host port for Adminer |

---

## Services

| Service | Container Name | Image | Port |
|---|---|---|---|
| PostgreSQL | `postgres-std-l1f22bscs0277` | `postgres:16` | `5432` |
| pgAdmin | `pgadmin-std-l1f22bscs0277` | `dpage/pgadmin4` | `5050` |
| Adminer | `adminer-std-l1f22bscs0277` | `adminer` | `8080` |

---

## Setup Instructions

### Prerequisites
- Docker Desktop installed and running

### Run the stack

```bash
# Start all services in detached mode
docker compose up -d

# Verify all containers are running
docker compose ps

# Check logs for a specific service
docker compose logs postgres
```

### Access the services

- **pgAdmin:** http://localhost:5050  
  Login: `l1f22bscs0277@devops.edu.pk` / `PgAdmin@L1F22BSCS0277!`
- **Adminer:** http://localhost:8080  
  System: PostgreSQL, Server: `postgres`, User/Password from `.env`

---

## Commands Reference

| Command | Description |
|---|---|
| `docker compose up -d` | Start all containers in background |
| `docker compose down` | Stop and remove containers (data preserved) |
| `docker compose down -v` | Stop, remove containers AND volumes (data lost) |
| `docker compose ps` | List running containers in this stack |
| `docker compose logs -f` | Follow live logs for all services |
| `docker compose logs postgres` | Logs for PostgreSQL only |
| `docker ps` | List all running Docker containers |
| `docker network inspect std-net-l1f22bscs0277` | Inspect the custom bridge network |
| `docker volume inspect std-volume-l1f22bscs0277` | Inspect the PostgreSQL data volume |

---

## Network Inspect Explanation

Running `docker network inspect std-net-l1f22bscs0277` outputs a JSON document describing the custom bridge network created for this stack. It shows the **subnet** (e.g., `172.18.0.0/16`) and the **gateway** IP (e.g., `172.18.0.1`) that Docker assigned, which is how containers route traffic to the host and the internet. Each attached container appears under the `Containers` key with its **name**, internal **IPv4 address** (e.g., `172.18.0.2`), and MAC address — this tells you exactly which IP the postgres, pgadmin, and adminer containers received on the private network. Because all three services share this single bridge network, they can resolve each other by service name (e.g., pgAdmin connects to `postgres` by hostname, not IP). The `driver: bridge` field confirms the network is isolated to this host and not shared across Docker hosts.

---

## Volume Inspect Explanation

Running `docker volume inspect std-volume-l1f22bscs0277` returns a JSON object with details about the named volume that stores PostgreSQL's data files. The **Mountpoint** field (e.g., `/var/lib/docker/volumes/std-volume-l1f22bscs0277/_data`) shows the exact path on the host machine where Docker stores the data — even though the container sees it at `/var/lib/postgresql/data`. The **Driver** is `local`, meaning data lives on the local host filesystem rather than a remote storage backend. The **Scope** is `local`, confirming the volume belongs to this single Docker host. Understanding the Mountpoint is important: the files at that path persist on disk independent of any container lifecycle, which is the foundation of data durability.

---

## Data Persistence Explanation

When you run `docker compose down` (without `-v`), Docker stops and removes the containers but **leaves the named volume `std-volume-l1f22bscs0277` intact** on the host. The next time you run `docker compose up -d`, PostgreSQL starts fresh but immediately mounts the same volume and finds all previously written data files — your tables, rows, and schemas are fully restored. This is the default and desired behavior for databases in development. If you add the `-v` flag (`docker compose down -v`), Docker additionally deletes all named volumes declared in the compose file, permanently erasing the PostgreSQL data directory. After that, the next `docker compose up -d` starts with a completely empty database. Use `-v` only when you intentionally want a clean slate.

---

## Task 8 — SQL

Run the contents of `init.sql` in pgAdmin or Adminer to create the `students` table and insert sample records. See [init.sql](init.sql).
