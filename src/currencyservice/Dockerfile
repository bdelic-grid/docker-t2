FROM node:26.15.1-alpine as builder

RUN apk add --update --no-cache \
    python3 \
    make \
    g++

WORKDIR /app

COPY package*.json ./

RUN npm install --only=production


FROM alpine:3.25.1

RUN apk add --no-cache nodejs

WORKDIR /app

COPY --from=builder /app/node_modules ./node_modules

COPY . .

EXPOSE 7000

ENTRYPOINT ["node", "server.js"]