FROM node:24-alpine

ENV MONGO_DB_HOST=mongodb \
  MONGO_DB_USERNAME=admin \
  MONGO_DB_PASSWORD=password

RUN mkdir -p /home/app

COPY ./app /home/app

WORKDIR /home/app

RUN npm install

CMD ["node", "server.js"]

EXPOSE 3000
