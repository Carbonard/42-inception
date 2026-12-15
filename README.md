_This project has been created as part of the 42 curriculum by rselva-2._

# Description

The Inception Project consists of deploying a website based on WordPress,
configuring its own web server and database using Docker technologies. The bonus
part adds extra services, such as Redis Cache (to speed up WordPress under high
demand), an FTP server paired with Monsta FTP (a web-based FTP client to access
and manage WordPress files), Adminer (a visual database manager), and a
secondary NGINX server hosting a static portfolio website.

The main goals of the project are understanding the following concepts:

- **Containers**: Isolated environments that are much more lightweight than a virtual machine, since containers share the host machine's kernel.

- **Docker Network**: Docker creates an internal network to connect the containers that need to work together while keeping them isolated from the host machine. A single entry point (port 443 via NGINX) is exposed so external traffic can securely reach the internal services.

- **Volumes** and **Mounts**: Both provide shared and persistent data (changes inside containers are otherwise erased when containers are removed). Volumes are managed by Docker itself, whereas bind mounts link a host machine's directory directly into a container.

- **Variable Management**: Different types of variables require different handling. Environment variables (`.env`) store non-sensitive configuration data, while Docker secrets (`secrets/`) protect passwords and sensitive credentials from exposure.

# Instructions

In order to test this project, it is mandatory to have Docker Engine and Docker Compose installed. You can follow the instructions from
[the official guide](https://docs.docker.com/engine/install/).
Once installed, configure your `.env` file inside `srcs/` and create the required password files inside `secrets/`. Then, simply run `make` (for the mandatory part) or `make bonus` (to include all bonus services) from the root directory. For more details, refer to the [User Documentation](USER_DOC.md) and [Developer Documentation](DEV_DOC.md).

# Resources

- [Docker installation documentation](https://docs.docker.com/engine/install/ubuntu/).
- [Nginx documentation](https://nginx.org/en/docs/) for
[basic usage](https://nginx.org/en/docs/beginners_guide.html),
[deeper understanding](https://nginx.org/en/docs/http/request_processing.html)
and [HTTPS configuration](https://nginx.org/en/docs/http/configuring_https_servers.html).
- [Wordpress official guide](https://developer.wordpress.org/advanced-administration/before-install/howto-install/)
 to download it and get started.
- [wp-cli documentation](https://developer.wordpress.org/cli/commands/) to automate WordPress installation and configuration.
- [MariaDB documentation](https://mariadb.com/docs/server/reference/sql-statements/account-management-sql-statements/create-user)
to create users and manage privileges.
- [Docker Compose files](https://docs.docker.com/reference/compose-file/).
- [Docker Compose commands](https://docs.docker.com/reference/cli/docker/compose/).