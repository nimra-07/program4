FROM node:18 AS build
WORKDIR(/app)
COPY Package*.json ./
RUN npm install
COPY ..
RUN npm run build
FROM node:18
WORKDIR(/app)
COPY --from=build /app /app
EXPOSE 3000
CMD["node","index.js"]
