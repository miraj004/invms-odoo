# Odoo 19 Community – Docker Setup (Step-by-Step)

This guide explains **how to download, run, and develop Odoo 19 Community**  
using **Docker** while keeping **full control of the source code**.

**This setup is suitable for:**
- Odoo development
- Custom module creation
- Self-hosting

---

## 1. Prerequisites

Please install on your machine:
- Docker (or Docker Desktop for Windows/Mac)
- Docker Compose
- Git

---

## 2. Clone Odoo 19 Source Code (Shallow Clone)

From your project root directory, run:

```bash
git clone https://github.com/odoo/odoo.git --branch 19.0 --depth 1 odoo
```
This downloads only the latest Odoo 19 source code (faster and smaller download).

---

## 3. Remove Odoo Git History (IMPORTANT)

We treat Odoo as *vendor code* (upstream), not part of our own project repository.

```bash
cd odoo
rm -rf .git
cd ..
```

Now you can:
- Read and inspect all Odoo source code
- Override and inherit models/views
- Customize modules freely and safely

---

## 4. Project Structure

Your project folder should look like this:

```
project-root/
├── odoo/                 # Odoo 19 source code
├── addons-custom/        # Your own custom modules
├── config/
│   └── odoo.conf
├── Dockerfile
├── docker-compose.yml
```

---

## 5. Odoo Configuration File

Create `config/odoo.conf` with the following content:

```ini
[options]
admin_passwd = admin
db_host = db
db_port = 5432
db_user = odoo
db_password = odoo123
addons_path = /opt/odoo/addons,/opt/odoo/custom-addons
xmlrpc_port = 8069
```

- `admin_passwd` → Master Password (used when creating databases via UI)
- `db_*` → PostgreSQL credentials (Odoo expects these to connect)
- `addons_path` → List of folders to load official and custom modules

---

## 6. Build and Start Odoo

From your project root, run:

```bash
docker compose down -v
docker compose up --build -d
```

This will:
- Build the Odoo Docker image (from the local Dockerfile)
- Start a PostgreSQL container for Odoo
- Start Odoo using your local source code and config

---

## 7. Open Odoo in Your Browser

Go to:

[http://localhost:9069](http://localhost:9069)

---

## 8. Create the Odoo Database (IMPORTANT)

On the database creation screen, fill in:
- **Master Password:** `admin`  
  *(from your `config/odoo.conf` file's `admin_passwd` option)*
- **Database Name:** (e.g.) `odoo_db`
- **Email:** admin user email
- **Password:** admin user password
- (Optional) Uncheck demo data if you prefer a blank system

Then click **Create Database**.

---