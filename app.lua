local cjson = require "cjson.safe"

local function send_json(value, status)
  ngx.header.content_type = "application/json; charset=utf-8"
  ngx.status = status or ngx.HTTP_OK
  ngx.say(cjson.encode(value))
  return ngx.exit(ngx.status)
end

local function send_error(message, status)
  send_json({error = message}, status or ngx.HTTP_BAD_REQUEST)
end

local function read_json_body()
  ngx.req.read_body()
  local body = ngx.req.get_body_data()
  if not body or #body == 0 then
    return nil, "empty request body"
  end
  local data, err = cjson.decode(body)
  if not data then
    return nil, err or "invalid JSON"
  end
  return data
end

local models = {
  {id = 1, name = "localgpt5"},
  {id = 2, name = "banana-ai"},
  {id = 3, name = "orangecode"},
}

local uri = ngx.var.uri
local method = ngx.req.get_method()

if uri == "/api/hello" and method == "GET" then
  local res = ngx.location.capture("/api/models")
  if res.status ~= ngx.HTTP_OK then
    return send_error("Failed to fetch models", ngx.HTTP_BAD_GATEWAY)
  end

  local data, err = cjson.decode(res.body)
  if not data or type(data) ~= "table" or not data.models or #data.models == 0 then
    return send_error("No models available", ngx.HTTP_INTERNAL_SERVER_ERROR)
  end

  local first_model = data.models[1]
  local model_name = first_model and first_model.name or "unknown"
  send_json({message = "Hello from " .. model_name})

elseif uri == "/api/models" and method == "GET" then
  send_json({models = models})

elseif uri == "/api/chat" and method == "POST" then
  local data, err = read_json_body()
  if not data then
    return send_error(err, ngx.HTTP_BAD_REQUEST)
  end
  if type(data.name) ~= "string" or data.name == "" then
    return send_error("A valid 'name' field is required", ngx.HTTP_BAD_REQUEST)
  end
  local next_id = #models + 1
  local new_model = {id = next_id, name = data.name}
  table.insert(models, new_model)
  send_json(new_model, ngx.HTTP_CREATED)

else
  send_error("Endpoint not found", ngx.HTTP_NOT_FOUND)
end
