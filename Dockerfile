FROM klakegg/hugo:ext-alpine AS builder

WORKDIR /src
COPY . .
RUN hugo --minify --destination /dist

FROM nginx:alpine
COPY --from=builder /dist /usr/share/nginx/html
EXPOSE 80