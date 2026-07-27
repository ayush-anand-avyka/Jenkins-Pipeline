FROM node:22-alpine

ENV NODE_ENV=production
WORKDIR /usr/src/app

COPY package*.json ./

RUN npm ci --only=production
COPY --chown=node:node . .

EXPOSE 3000
USER node

CMD ["npm", "start"]