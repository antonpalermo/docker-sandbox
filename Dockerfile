# 1. chose light base image
FROM node:26.9.0-slim AS base

WORKDIR /app

COPY package*.json ./

# 2. do multi stage builds

# 2.a reference base image
FROM base AS build
# 2.b perform a clean install
RUN npm ci
# 2.c copy source file.
COPY . .
# 2.d build app
RUN npm run build

# 3 prepare production builds

# 3.a reference base image again
FROM base AS prod
# 3.b only install production required deps
RUN npm ci --omit=dev && npm cache clean --force
# 3.c copy bundles from build image
COPY --from=build ./app/dist ./dist
# 3.d create a new user group
RUN groupadd --system nodegroup && \
    useradd --system --gid nodegroup nodeuser && \
    chown -R nodeuser:nodegroup /app
# 3.e switch to the nodeuser
USER nodeuser

EXPOSE 3000

CMD [ "node", "./dist/app.js" ]
