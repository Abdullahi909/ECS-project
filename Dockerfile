
#build stage 1
FROM node:24-alpine AS builder
WORKDIR /app
COPY . .
COPY package*.json ./
RUN npm install -g pnpm@11.9.0
RUN pnpm install
RUN pnpm run build

#build stage 2
FROM node:22.17-alpine
WORKDIR /app
COPY --from=builder /app/dist /www
COPY lighttpd.conf /lighttpd.conf
COPY lighttpd-ipv6.sh /etc/lighttpd/ipv6.sh
COPY entrypoint.sh /entrypoint.sh
ENV PORT=3000
ENV SUBFOLDER="/www"
EXPOSE 3000
RUN apk add --no-cache lighttpd
USER lighttpd
CMD [ "/bin/sh", "/entrypoint.sh" ]