# FROM: imagem base. Node 18 sobre Alpine Linux, uma base pequena.
FROM node:18-alpine

# WORKDIR: cria e entra na pasta /app dentro do contêiner; os próximos comandos rodam nela.
WORKDIR /app

# COPY: copia primeiro só os manifestos de dependências.
# Se só o código mudar, o Docker reaproveita (CACHED) a camada do npm install.
COPY package*.json ./

# RUN: executa um comando durante o build; aqui instala as dependências.
RUN npm install

# COPY: agora copia o resto do código do projeto.
COPY . .

# EXPOSE: documenta a porta em que o app escuta dentro do contêiner.
EXPOSE 3000

# CMD: comando padrão executado quando o contêiner inicia.
CMD ["npm", "start"]
