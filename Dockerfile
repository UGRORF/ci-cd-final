FROM golang:1.25-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /my_app

FROM alpine:latest
WORKDIR /app
COPY --from=builder /my_app .
COPY --from=builder /app/tracker.db .
ENTRYPOINT ["./my_app"]