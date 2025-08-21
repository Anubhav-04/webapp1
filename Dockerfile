FROM node AS builder

WORKDIR /containers/my_app

COPY . .

RUN npm ci 

CMD ["npm","run","test"]

FROM node As start

WORKDIR /containers/my_app

COPY . .

RUN npm ci 

CMD ["npm","run","start"]