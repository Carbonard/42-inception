# Developer Documentation

This document provides technical instructions for developers to set up, build, manage, and debug the Inception infrastructure from scratch.

For a first general overview of the project, please read the [User Documentation](USER_DOC.md).

## 1. Environment Setup from Scratch

### Prerequisites

- OS: Linux (Debian Bookworm recommended, either bare-metal or VM).
- Tools: `docker`, `docker-compose-plugin` (Compose v2), `make`, and `git`.
- Permissions: Your user must belong to the docker group (`sudo usermod -aG docker $USER`) to run Docker commands without `sudo`.

### Domain Configuration (/etc/hosts)

Add the following entries to /etc/hosts on the host machine to route local traffic to NGINX:

```
127.0.0.1 rselva-2.42.fr adminer.rselva-2.42.fr mftp.rselva-2.42.fr portfolio.rselva-2.42.fr
```

### Directory Structure Overview

```
.
├── secrets
│   ├── adm_db_password.txt
│   ├── db_root_password.txt
│   ├── ftp_password.txt
│   ├── wp_admin_password.txt
│   ├── wp_author_password.txt
│   └── wp_db_password.txt
├── srcs
│   ├── requirements
│   │   ├── bonus
│   │   │   ├── adminer
│   │   │   │   └── Dockerfile
│   │   │   ├── ftp-server
│   │   │   │   ├── conf
│   │   │   │   │   └── entrypoint.sh
│   │   │   │   └── Dockerfile
│   │   │   ├── monsta-ftp
│   │   │   │   └── Dockerfile
│   │   │   ├── redis-cache
│   │   │   │   └── Dockerfile
│   │   │   └── static-web
│   │   │       ├── conf
│   │   │       │   ├── web
│   │   │       │   │   ├── index.html
│   │   │       │   │   └── style.css
│   │   │       │   ├── entrypoint.sh
│   │   │       │   └── static-web.conf
│   │   │       └── Dockerfile
│   │   ├── mariadb
│   │   │   ├── conf
│   │   │   │   └── entrypoint.sh
│   │   │   └── Dockerfile
│   │   ├── nginx
│   │   │   ├── conf
│   │   │   │   ├── entrypoint.sh
│   │   │   │   ├── generate_cert.sh
│   │   │   │   ├── reverse_proxy.conf
│   │   │   │   ├── ssl.conf
│   │   │   │   └── wordpress.conf
│   │   │   └── Dockerfile
│   │   └── wordpress
│   │       ├── conf
│   │       │   └── entrypoint.sh
│   │       └── Dockerfile
│   ├── docker-compose_bonus.yml
│   └── docker-compose.yml
├── DEV_DOC.md
├── Makefile
├── README.md
├── test_nginx_ssl.sh
└── USER_DOC.md
```

### Configuration Files & Secrets

1. Environment File (`srcs/.env`): Modify `srcs/.env` with the required non-sensitive parameters:
   ```
   WEB_DOMAIN=rselva-2.42.fr
   
   WP_DB_NAME=wordpress_db
   WP_DB_USER=wp_db_user
   
   WEB_TITLE=My Awesome Wordpress
   WP_SUPER_USER=Master
   WP_SUPER_USER_EMAIL=fake@email.abc
   WP_AUTHOR_USER=John Smith
   WP_AUTHOR_EMAIL=john_smith@fake.email
   
   ADM_DB_USER=radmin
   FTP_USER=ftpuser
   ```

2. Secrets (`secrets/`): Create the `secrets/` directory at the repository root containing plain-text password files (without trailing newlines):
   - db_root_password.txt
   - wp_db_password.txt
   - wp_admin_password.txt
   - wp_author_password.txt
   - adm_db_password.txt
   - ftp_password.txt


## 2. Using the Makefile

The root `Makefile` wraps `docker compose` commands and automatically creates the required host data directories before startup.

### Building and Launching the Project

- `make build`: Builds the Docker images.
- `make up`: Starts the containers in the background.
- `make`: Runs both `build` and `up` rules.
- `make rebuild`: Rebuilds all images from scratch (`--no-cache`).

To include the bonus services in any of these actions, append `bonus` to the command (e.g., `make bonus`, `make up bonus`, `make rebuild bonus`).

### Managing Containers and Volumes

- `make ps`: Lists all project containers and their status.
- `make logs`: Displays logs for all services.
- `make logs C=<container>`: Displays logs for a specific service.
- `make bash C=<container>`: Opens an interactive bash shell inside a running container.
- `make stop` / `make down`: Stops / Removes containers and networks without deleting persistent data.
- `make fclean`: Removes containers, Docker volumes, and host persistent data directories.
- `make ffclean`: Performs a full cleanup, including removing built Docker images (`--rmi all`).

## 3. Using Docker Compose & Native CLI

If you prefer managing the infrastructure directly without the `Makefile`, run the following commands from the `srcs/` directory.

Note: The `-f` flag is to specify the docker-compose file if it is not in the current directory.  
Note: The `-p inception` is an alternative to `-f`, referring to the project's name, but only works when the project is active.

- Build & Start (Mandatory):  
   ```
   docker compose -f docker-compose.yml up -d [--build]
   ```
   Add `--build` to force rebuilding the images.

- Build & Start (Mandatory + Bonus):  
   ```
   docker compose -f docker-compose.yml -f docker-compose_bonus.yml up -d [--build]
   ```

- Stop & Remove Containers:  
   ```
   docker compose -p inception down [-v]
   ```
   Add `-v` to also remove volumes (not the data inside).  

- Execute a command inside a running container:
   ```
   docker compose -p inception exec container_name command args
   ```

- List Docker components:  
   ```
   docker images -a      # For built images
   ```
   ```
   docker ps -a          # For containers (running or not)
   ```
   ```
   docker volume ls      # For all named volumes
   ```
   ```
   docker network ls      # For all networks
   ```


## 4. Data Storage and Persistence


### Volumes vs. Bind Mounts

By default, any files created or modified inside a container are stored in its internal writable layer, which is destroyed when the container is removed or recreated. To persist data across container lifecycles, Docker offers two main mechanisms:

- **Docker Volumes**: Storage completely managed by Docker inside its own directory (`/var/lib/docker/volumes/`). They are isolated from the host filesystem structure, easy to back up via Docker CLI, and safe from accidental manual edits on the host.
- **Bind Mounts**: Direct mappings between a specific path on the host machine and a path inside the container. They depend on the host's directory structure and permissions, allowing direct access to the files from both the host and the container.

### Project Implementation

To comply with the Inception requirements, this project uses named Docker volumes configured with local bind options (`driver: local`, `type: none`, `o: bind`). This combines the behaviour of named volumes (`wp_database` and `wp_website`) while storing the actual files in a specific, predictable directory on the host machine:
- Database (`wp_database`):
   - Container path: `/var/lib/mysql` (mounted in `mariadb`)
   - Host path: `/home/rselva-2/data/database`
- Website Files (`wp_website`):
   - Container path: `/var/www/wordpress` (shared across `wordpress`, `nginx`, and `ftp-server`)
   - Host path: `/home/rselva-2/data/website`

