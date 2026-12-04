FROM node:20-alpine
RUN npm install -g npm@latest && npm cache clean --force
WORKDIR /app
COPY --chown=node:node package.json server.js index.html ./
USER node
EXPOSE 8080
ENV PORT=8080
CMD ["node", "server.js"]
