FROM node:26.13.1-alpine AS build
WORKDIR /app
COPY . ./
RUN npm install && \
    npm run build

FROM nginx:1.31.9-alpine3.24-slim AS final
RUN apk add --no-cache jq
COPY --from=build /app/dist/ui/browser /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
# config.json se ob zagonu containerja prepiše z env spremenljivkami (API_URL, KEYCLOAK_URL, ...)
COPY docker/generate-config.sh /docker-entrypoint.d/40-generate-config.sh
RUN sed -i 's/\r$//' /docker-entrypoint.d/40-generate-config.sh && \
    chmod +x /docker-entrypoint.d/40-generate-config.sh
# exec oblika: samo tako nginx entrypoint požene skripte v /docker-entrypoint.d/
CMD ["nginx", "-g", "daemon off;"]
EXPOSE 80
