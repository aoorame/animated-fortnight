# Стадия 1: сборка
FROM registry.yandexcloud.net/crp9b8q3fv2ihqmah34i/golang:1.27.1 AS builder

WORKDIR /usr/src/app

COPY go.mod go.sum ./
RUN go mod download

COPY *.go ./

RUN CGO_ENABLED=0 GOOS=linux go build -o /my_app

# Стадия 2: запуск
FROM scratch

WORKDIR /app

COPY --from=builder /my_app /my_app
COPY tracker.db ./

CMD ["/my_app"]