FROM node:26.13.1-alpine AS build
ARG KEYCLOAK_URL
WORKDIR /app
COPY . ./
RUN sed -i "s|__KEYCLOAK_URL__|${KEYCLOAK_URL}|" src/environments/environment.prod.ts && \
    npm install && \
    npm run build

FROM nginx:1.31.9-alpine3.24-slim AS final
COPY --from=build /app/dist/ui/browser /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
CMD nginx -g 'daemon off;' 
EXPOSE 80