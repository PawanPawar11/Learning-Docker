FROM node:18
# FROM ubuntu:22.04

# RUN apt-get update && \
#     apt-get install -y curl gnupg && \
#     curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
#     apt-get install -y nodejs npm && \
#     apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package*.json .

RUN npm install

COPY . .

# EXPOSE 3001

CMD [ "npm", "run", "dev" ]