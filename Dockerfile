FROM golang:alpine AS builder

WORKDIR /usr/src/app

COPY . .

RUN go build -ldflags="-s -w" -o hello-fc main.go

FROM scratch

WORKDIR /usr/src/app

COPY --from=builder /usr/src/app/hello-fc .

ENTRYPOINT ["./hello-fc"]