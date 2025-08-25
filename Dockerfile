FROM golang:1.22-alpine AS build
WORKDIR /src
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /out/go-app ./main.go

FROM scratch
WORKDIR /app
COPY --from=build /out/go-app /app/go-app
EXPOSE 8081
ENTRYPOINT ["/app/go-app"]