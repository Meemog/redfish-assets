# Tests

Here are some commands to test the api

```sh
BASE="http://localhost:3000/api"
```

## Server Racks
### Create server rack

```sh
curl -X POST "$BASE/server_racks" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Rack A",
    "description": "Test rack",
    "size": 42
  }' | jq
```

### Get all server racks
```sh
curl "$BASE/server_racks" | jq
```

### Get a single server rack
```sh
curl "$BASE/server_racks/1" | jq
```

### Update a server rack
```sh
curl -X PATCH "$BASE/server_racks/1" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Rack A Updated"
  }' | jq
```

### Delete a server rack
```sh
curl -X DELETE "$BASE/server_racks/1"
```

## Assets
### Create Asset
```sh
curl -X POST "$BASE/assets" \
  -F "name=Test Server" \
  -F "position=1" \
  -F "slot=2" \
  -F "notes=Created from API test" \
  -F "server_rack=1" \
  -F "file=@System1.json" | jq
```

### Get all assets
```sh
curl "$BASE/assets" | jq
```

### Get single asset
```sh
curl "$BASE/assets/1" | jq
```

### Update asset without import
```sh
curl -X PATCH "$BASE/assets/1" \
  -F "name=Updated Server" \
  -F "notes=Updated from API" \
  -F "server_rack=1" | jq
```

### Update asset with import
```sh
curl -X PATCH "$BASE/assets/1" \
  -F "name=Updated Server" \
  -F "server_rack=1" \
  -F "file=@System1.json" | jq
```

### Delete asset
```sh
curl -X DELETE "$BASE/assets/1"
```