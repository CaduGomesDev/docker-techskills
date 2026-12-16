# Lista de Exercícios Docker – Parte 1 (1 a 14)

Antes de tudo, conferi a instalação:

```bash
docker -v
docker run hello-world
```

## Contêineres

### 01 – Primeiro servidor web
```bash
docker run -d --name meu-nginx -p 8080:80 nginx
```
Abri http://localhost:8080 e apareceu o "Welcome to nginx!". O `8080:80` liga a porta 8080 da minha máquina à porta 80 do contêiner.

### 02 – Contêineres em execução
```bash
docker ps
```
O nginx aparece na lista com `0.0.0.0:8080->80/tcp` na coluna PORTS.

### 03 – Todos os contêineres
```bash
docker run hello-world
docker ps -a
```
Com o `-a` aparece o hello-world com status `Exited (0)`. No `docker ps` comum ele não aparece, porque já terminou.

### 04 – Parando um contêiner
```bash
docker stop <primeiros caracteres do ID>   # ou: docker stop meu-nginx
docker ps
```
O nginx sumiu da lista e a página em localhost:8080 parou de carregar.

### 05 – Removendo um contêiner
```bash
docker ps -a
docker rm <id do contêiner parado>
docker ps -a
docker rm <id de um contêiner rodando>   # dá erro
```
O contêiner parado foi removido sem problema. O que estava rodando o Docker recusou, porque removê-lo derrubaria um processo ativo. É uma proteção: primeiro tem que dar `docker stop` (ou forçar com `docker rm -f`, sabendo o que está fazendo).

## Imagens

### 06 – Baixando sem executar
```bash
docker pull postgres:16-alpine
docker ps -a
```
As camadas foram baixadas uma a uma e nenhum contêiner novo foi criado. O `pull` só traz a imagem.

### 07 – Segundo plano
```bash
docker run -d --name meu-redis redis
docker ps
docker logs meu-redis
```
O terminal ficou livre, só saiu o ID. Nos logs aparece "Ready to accept connections".

### 08 – Construindo a imagem
Usei o projeto desta pasta (uma API simples em Node), que já tem o Dockerfile.
```bash
docker build -t meu-app .
docker build -t meu-app .
```
O segundo build foi bem mais rápido, quase tudo veio como `CACHED`, já que nada mudou.

### 09 – Listando imagens
```bash
docker images
```
Todas as imagens dos exercícios aparecem. Normalmente o `postgres:16-alpine` é a maior entre as quatro e o `meu-app` (por ser Alpine) fica entre as menores. Os valores exatos estão no print.

### 10 – Removendo imagem sem uso
```bash
docker rm <contêineres do hello-world>
docker rmi hello-world
docker rmi redis   # dá erro
```
O hello-world saiu. O redis não, porque o contêiner `meu-redis` ainda usa a imagem, mesmo parado. Para remover, primeiro apago o contêiner (`docker rm -f meu-redis`) e depois a imagem.

### 11 – Executando a imagem
```bash
docker run -d -p 3000:3000 meu-app
curl http://localhost:3000
```
A API respondeu igual a quando rodo direto com `npm start`.

## Dockerfile e desenvolvimento

### 12 – Dockerfile para Node.js
Está no arquivo `Dockerfile` desta pasta, com um comentário explicando cada instrução (FROM, WORKDIR, COPY, RUN, EXPOSE e CMD). Copiei o `package.json` antes do resto do código para aproveitar o cache do `npm install`, e criei o `.dockerignore` com `node_modules`.

### 13 – Nome e tag
```bash
docker build -t app-node:dev .
docker images
docker stop <id do meu-app>   # libera a porta 3000 do exercício 11
docker run -d -p 3000:3000 app-node:dev
```
A imagem aparece como `app-node` com a tag `dev`, e o app subiu sem erro.

### 14 – Hot reload
```bash
docker stop <id do app-node:dev do exercício 13>
docker run -p 3000:3000 -v "$(pwd)":/app -v /app/node_modules app-node:dev npm run dev
```
O `-v "$(pwd)":/app` espelha a pasta do projeto dentro do contêiner, e o `-v /app/node_modules` evita que ela apague o node_modules de lá. O script `dev` usa `node --watch`, então mudei a mensagem no `server.js`, salvei, recarreguei a página e a mudança apareceu sem precisar de novo build.
