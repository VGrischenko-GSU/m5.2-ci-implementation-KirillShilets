FROM node:18-bullseye-slim AS build
WORKDIR /workspace
COPY package*.json ./
RUN npm ci --no-audit --no-fund --legacy-peer-deps
COPY . .
ARG REACT_APP_API_ROOT=http://localhost:8080/api
ENV REACT_APP_API_ROOT=$REACT_APP_API_ROOT NODE_OPTIONS=--openssl-legacy-provider
RUN npm run build

FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY --from=build /workspace/build/ /usr/share/nginx/html/
EXPOSE 8080
