# DevOps Assignment 03 – Generate Everything

> **HOW TO USE:** Paste this entire file into a new Claude chat. Replace `YOUR_ROLL_NUMBER` below with your actual roll number (e.g. `L1F22BSSE0XX`), then send.

---

**My roll number is: `l1f22bscs0277`**

I need you to generate ALL files for my Docker Compose assignment. Generate each file completely, one by one. Here is what I need:

---

## 1. `.env` file

Generate a `.env` file for a Student Course Management System with:
- `POSTGRES_DB` = a unique db name using my roll number (e.g. `studentdb_ROLLNO`)
- `POSTGRES_USER` = a unique username using my roll number
- `POSTGRES_PASSWORD` = a strong unique password
- `PGADMIN_DEFAULT_EMAIL` = a fake email using my roll number
- `PGADMIN_DEFAULT_PASSWORD` = a strong unique password
- `POSTGRES_PORT=5432`
- `PGADMIN_PORT=5050`
- `ADMINER_PORT=8080`

Replace ROLLNO with my actual roll number throughout.

---

## 2. `docker-compose.yml`

Generate a complete `docker-compose.yml` for the following:

**Services:**
1. **PostgreSQL** service named `postgres` with:
   - `container_name: postgres-std-ROLLNO`
   - image: `postgres:16`
   - All env vars from `.env` using `${VAR}` syntax
   - Volume mount: `std-volume-ROLLNO:/var/lib/postgresql/data`
   - Network: `std-net-ROLLNO`
   - `restart: unless-stopped`
   - Healthcheck using `pg_isready`

2. **pgAdmin** service named `pgadmin` with:
   - `container_name: pgadmin-std-ROLLNO`
   - image: `dpage/pgadmin4`
   - Env vars from `.env`
   - Port: `${PGADMIN_PORT}:80`
   - Network: `std-net-ROLLNO`
   - `depends_on` postgres with `condition: service_healthy`
   - `restart: unless-stopped`

3. **Adminer** service named `adminer` with:
   - `container_name: adminer-std-ROLLNO`
   - image: `adminer`
   - Port: `${ADMINER_PORT}:8080`
   - Network: `std-net-ROLLNO`
   - `depends_on` postgres with `condition: service_healthy`
   - `restart: unless-stopped`

**Top-level networks:**
- `std-net-ROLLNO` with `driver: bridge`

**Top-level volumes:**
- `std-volume-ROLLNO`

Replace ROLLNO with my actual roll number throughout.

---

## 3. `README.md`

Generate a complete README.md for this assignment with:
- Project title: Student Course Management System
- My roll number in the header
- Setup instructions (how to run with `docker compose up -d`)
- Environment variables explanation
- All services listed with ports
- Section: **Network Inspect Explanation** (3–5 sentences explaining what `docker network inspect` output tells you — cover: container IPs, subnet, gateway, which containers are attached)
- Section: **Volume Inspect Explanation** (3–5 sentences explaining what `docker volume inspect` output tells you — cover: Mountpoint on host, driver, scope, how data persists)
- Section: **Data Persistence Explanation** (explain why `docker compose down` without `-v` preserves data but with `-v` destroys it)
- Commands reference table (compose up, down, ps, logs)

---

## 4. SQL for Task 8

Generate the SQL I need to run inside pgAdmin/Adminer Query Tool:

```sql
-- Create student table and insert 3 rows with Pakistani names
-- Use my roll number in a comment at the top
```

Make the student names Pakistani (Ali Hassan, Sara Malik, Usman Tariq style) with departments: Computer Science, Software Engineering, Data Science — semesters 3, 5, 7.

---

## 5. Folder Structure

Show me the exact folder tree I need to create (with `mkdir` commands for Windows CMD / PowerShell) so I can create all folders in one go.

---

## 6. All Terminal Commands I Need to Run

Give me a numbered checklist of every command I need to run in order:
1. Create folders
2. `docker compose up -d`
3. Verify containers (`docker compose ps`, `docker ps`)
4. Inspect network and volume
5. `docker compose down` (no -v)
6. `docker compose up -d` again (persistence test)

---

Generate everything now. Be complete, don't skip any section.