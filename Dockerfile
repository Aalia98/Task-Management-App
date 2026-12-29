FROM golang:1.27.3 AS builder
WORKDIR /app
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o server .
CMD ["./server"]
FROM alpine:3.20
WORKDIR /app
COPY --from=builder /app/server .
CMD ["./server"]
