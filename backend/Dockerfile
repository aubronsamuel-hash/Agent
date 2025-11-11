FROM node:20-alpine

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install --only=production && npm cache clean --force

COPY . .

RUN npm run build

EXPOSE 4000

CMD ["npm", "run", "start:prod"]
