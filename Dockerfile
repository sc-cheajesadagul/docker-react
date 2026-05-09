FROM node:20-alpine AS builder
WORKDIR '/app'
COPY package.json .
RUN npm config set registry https://registry.npmjs.org/
RUN npm install
COPY . . 
RUN npm run build

FROM nginx
COPY --from=builder /app/build /usr/share/nginx/html

