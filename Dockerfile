## Dockerfile for the Learn2X application
## This multi‑purpose image installs dependencies, generates the Prisma client,
## builds the Next.js app and starts the production server.

FROM node:20-alpine AS base
WORKDIR /app

## Install dependencies first to leverage Docker layer caching
COPY package*.json ./
RUN npm install --production=false

## Copy the rest of the repository
COPY . .

## Generate Prisma client
RUN npx prisma generate

## Build the Next.js app
RUN npm run build

EXPOSE 3000

## Use Prisma migrate deploy on startup to ensure the database schema is up to date
CMD ["sh", "-c", "npx prisma migrate deploy && npm start"]