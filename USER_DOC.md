# User Documentation

With this repository you can have your own website with all the features provided by WordPress and much more.


## 1. Services

### • Nginx
Your own web server. It is the single entry point to the entire Docker network, redirecting all incoming traffic to the different services, such as WordPress or Adminer.

It is also responsible for securing client communications using the SSL/TLS protocol (for HTTPS).

### • WordPress
This is the main service in the current setup, accessible via the domain `rselva-2.42.fr`. WordPress is a tool that lets you build and manage your own website without writing any code. You can create personal blogs, portfolios, business websites, or online stores, with thousands of themes (designs) and plugins (features) available to install.

### • MariaDB
One of the most popular database engines. A database stores large amounts of information in an organized and accessible way. In this setup, it is dedicated exclusively to WordPress, though it could support other services if needed.

### • Adminer
The ideal companion for your database. It is a browser-based database manager that provides a much more user-friendly interface than using MariaDB directly.

### • Redis-Cache
A caching tool that makes WordPress significantly faster. Instead of repeatedly querying the database for the same data, Redis stores the most frequent requests in memory to serve them almost instantly.

### • FTP Server
File Transfer Protocol (FTP) is a standard method for uploading and downloading files. In this setup, it allows you to browse all the files managed by WordPress and is accessible exclusively through Monsta FTP.

### • Monsta-FTP
Just as Adminer provides a friendly interface for the database, Monsta FTP offers a browser-based interface for FTP. Its main purpose is to let you inspect WordPress internal files, though it can be used for general file transfers as well.

### • Static Website
An additional custom web page. In the current setup, it hosts a personal static portfolio, but you can easily replace it with any other custom web application.


## 2. Getting started

1. **Install Docker** on your machine by following the instructions in
[the official Docker Engine installation guide](https://docs.docker.com/engine/install/).

2. **Create passwords**: Create a `secrets/` directory in the root of the repository and populate it with the following files, each containing its corresponding password:
   - `adm_db_password.txt` – Password to inspect the WordPress database via Adminer.
   - `db_root_password.txt` – Database root administrator password.
   - `ftp_password.txt` – Password to access WordPress files via Monsta FTP.
   - `wp_admin_password.txt` – Password for the WordPress administrator user.
   - `wp_author_password.txt` – Password for the WordPress author user.
   - `wp_db_password.txt` – Password for WordPress to connect to the database.

   The main credentials you will personally use are those for the WordPress users, Adminer, and Monsta FTP. The remaining passwords are used strictly for internal service configuration.

3. **Configure environment variables**: Modify `.env` file inside `srcs/` with the required configuration (domain name, database names, and non-sensitive usernames).

4. **Start the infrastructure**: Run `make` from the root directory to start the mandatory services, or `make bonus` to launch all services. To stop them, run `make stop` or `make down`.


## 3. Accessing the Services

Make sure your `/etc/hosts` maps your domain and subdomains to `127.0.0.1`. Once running, you can access the services from your browser:

| Service | URL | Credentials / Notes |
| :--- | :--- | :--- |
| **WordPress** | [https://rselva-2.42.fr](https://rselva-2.42.fr) | Public site. |
| **WordPress admin panel** | [https://rselva-2.42.fr/wp-admin](https://rselva-2.42.fr/wp-admin) | User: `WP_SUPER_USER` / `WP_AUTHOR_USER` \| Pass: `wp_admin_password.txt` / `wp_author_password.txt`. |
| **Adminer** | [https://adminer.rselva-2.42.fr](https://adminer.rselva-2.42.fr) | Server: `mariadb` \| User: `ADM_DB_USER` \| Pass: `adm_db_password.txt` |
| **Monsta-FTP** | [https://mftp.rselva-2.42.fr](https://mftp.rselva-2.42.fr) | Host: `ftp-server` \| User: `FTP_USER` \| Pass: `ftp_password.txt` |
| **Static Portfolio** | [https://portfolio.rselva-2.42.fr](https://portfolio.rselva-2.42.fr) | Public static webpage (no login required). |


## 4. Maintenance

Some basic commands that may be of interest to you:

- `make stop`: Disables the whole web architecture. Easily restore with `make up`.
- `make down`: Similar to `make stop` but removing the containers. No unrecoverable data is lost. Running `make` will recreate the same containers*.
- `make ps`: Check the status of the different containers.
- `make fclean`: Disables everything and permanently deletes all data from WordPress (all the files and database).

\* **Warning**: Changing `/secrets` or `.env` files before restarting the services could update the changes in some services but not in all of them. Those configuration files are supposed to remain the same. After running `make fclean`, they could be changed, but be careful with that command.