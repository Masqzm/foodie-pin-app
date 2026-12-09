# Quick start
## Docker
```
docker compose up -d
docker compose ps
docker compose down
```
* `docker compose` reads `docker-compose.yml`
* `up/down` to start/stop services listed in the file
* `-d` "detached", so it runs in bg, allowing terminal to be free
* `ps` "process status", to list containers compose started, along with their state

```
docker exec -it foodiepin-db psql -U DB_USER -d foodiepindb -c "\d location"
```
* `docker exec` runs cmd inside container that's already running
* `-it` makes it interactive and gives it a terminal, which psql needs
* `foodiepin-db` container name from your compose file
* `psql` is Postgres's built-in command-line tool
* `-U DB_USER` is the database user. To be replaced with the DB_USER value from your `.env`
* `-d foodiepindb` is the database to open
* `-c` to run one command and exit
* `\d location` Postgres's "describe" the table called location. It prints the columns and the unique rule

## Flyway
### Schema Format
```
V<number>__<table_action>_<table_name>.sql
```
* e.g. V1__create_location_table.sql
* ensure schemas are in migration folder e.g. `server/src/main/resources/db/migration/`

