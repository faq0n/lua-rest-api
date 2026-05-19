# lua-rest-api

A minimal REST API using `ngx_lua_module` / OpenResty.

## Files

- `nginx.conf` — OpenResty/nginx configuration for the Lua API.
- `app.lua` — Lua routing and JSON response logic.

## Endpoints

- `GET /api/hello`
- `GET /api/models`
- `POST /api/chat`

## Run

1. Install OpenResty or nginx with `ngx_lua`.
2. Start the server from this folder:

```bash
openresty -c $(pwd)/nginx.conf
```

3. Test the API:

```bash
curl http://localhost:8080/api/hello
curl http://localhost:8080/api/models
curl -X POST http://localhost:8080/api/chat \
  -H 'Content-Type: application/json' \
  -d '{"prompt":"Is it possible to implement a REST API in Lua?", "model": "localgpt5"}'
```
