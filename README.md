# lua-rest-api

A minimal REST API using `ngx_lua_module` / OpenResty.

## Files

- `server/nginx.conf` — Nginx configuration for the Lua API
- `server/app.lua` — Lua routing and JSON response logic 
- `docker-compose.yml` — Development container using OpenResty.

## Endpoints

- `GET /api/hello`
- `GET /api/models`
- `POST /api/chat`

## Running

To run and test lua-rest-api quickly,the recommended way is to use Openresty with [`docker-compose`](#run-with-docker-compose)` . For hosts already making use of nginx, you can get started with the required [ngx_lua_module](#run-with-nginx-and-ngx_lua_module-packages-installed-locally)

1. Clone the repo to your disk and change into the repo:

```bash
git clone https://github.com/faq0n/lua-rest-api.git
cd lua-rest-api
```

### Run with nginx and ngx_lua_module installed locally

1. Install `nginx` with the Lua module and `lua-cjson:

```bash
sudo apt-get install -y nginx libnginx-mod-http-lua lua-cjson
```

2. Start nginx directly from the config within in `server` directory:

```bash
nginx -p $(pwd)/server -c nginx.conf
```

This keeps all required files inside `server/` and avoids copying them into system directories.

### Run with Docker Compose

1. From the cloned repo directory, start the service:

```bash
docker compose up --build
```

The Docker image uses `openresty/openresty:alpine` and expects the server files mounted at `/opt/lua-rest-api`.

## Test the API:

```bash
curl http://localhost:8080/api/hello
curl http://localhost:8080/api/models
curl -X POST http://localhost:8080/api/chat \
  -H 'Content-Type: application/json' \
  -d '{"name":"new-model"}'
```

