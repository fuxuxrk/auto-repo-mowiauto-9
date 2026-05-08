FROM golang:1.21-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN go build -o auto-repo-mowiauto-9 .

FROM alpine:latest
RUN apk --no-cache add ca-certificates
WORKDIR /root/

COPY --from=builder /app/auto-repo-mowiauto-9 .

CMD ["./auto-repo-mowiauto-9"]
