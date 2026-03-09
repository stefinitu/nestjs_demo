FROM node:20-alpine

WORKDIR /usr/src/app

# Copy package files
COPY package*.json ./
COPY prisma ./prisma/

# Install dependencies
RUN npm ci

# Generate Prisma Client for Alpine Linux
RUN npx prisma generate

# Copy the rest of the application
COPY . .

# Build your NestJS app
RUN npm run build

EXPOSE 3000

# Run migrations and start the app
CMD ["sh", "-c", "npx prisma migrate deploy && npm run start:prod"]