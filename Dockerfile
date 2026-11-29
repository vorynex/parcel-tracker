# Сборка
FROM golang:1.26 AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

# Собираю бинарник с отключенным CGO, чтобы он работал в легковесном контейнере
RUN CGO_ENABLED=0 GOOS=linux go build -o /parcel-tracker main.go parcel.go

# Этап запуска
FROM alpine:latest

WORKDIR /app

# Копирую скомпилированный бинарник из первого этапа
COPY --from=builder /parcel-tracker .

# Запускаю приложение
CMD ["./parcel-tracker"]