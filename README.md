# Go Sample App (net/http)

Endpoints:
- `GET /` → greeting
- `GET /health` → { "status":"ok" }

## Run locally
```bash
go run main.go
```

## Docker
```bash
docker build -t go-app:local .
docker run -p 8081:8081 --rm go-app:local
```