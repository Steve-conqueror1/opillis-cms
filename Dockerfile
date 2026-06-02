FROM node:20-alpine
 
WORKDIR /app

# Install dependencies
COPY package.json package-lock.json ./
RUN npm install

# Copy project files
COPY . .

# Build Strapi admin panel
RUN npm run build

EXPOSE 1337

# production
# CMD ["npm", "run", "start"] 

# development
CMD ["npm", "run", "develop"] 
