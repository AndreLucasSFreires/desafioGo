Curso FC 3.0
(deixe os dois arquivos na mesmma pasta)

Aqui está o caminho da imagem:
https://hub.docker.com/repository/docker/andrelucassfreires/fullcycle-rocks/general


# 1. Código Fonte (golang):
```
package main

import "fmt"

func main() {
    fmt.Println("Full Cycle Rocks!!")
}
```

# 2. Dockerfile:

```
FROM golang:alpine AS builder

WORKDIR /usr/src/app

COPY . .

RUN go build -ldflags="-s -w" -o hello-fc main.go

FROM scratch

WORKDIR /usr/src/app

COPY --from=builder /usr/src/app/hello-fc .

ENTRYPOINT ["./hello-fc"]
```

# 3. Instruções:
Utilize este código para gerar a imagem:
```
docker build -t seu-nome-de-usuario-no-dockerhub/fullcycle-rocks .
```
e
Este para um container da imagem:
```
docker run --rm seu-nome-de-usuario-no-dockerhub/fullcycle-rocks
```

Se tudo der certo e nada der errado, você verá isto:
```
Full Cycle Rocks!!
```
