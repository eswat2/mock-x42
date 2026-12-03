FROM node:22-slim

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
RUN corepack enable
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

RUN pnpm install --frozen-lockfile

# Bundle app source
COPY . .

EXPOSE 8180
CMD [ "pnpm", "start" ]
