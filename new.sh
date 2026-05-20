cd backend
npm install
# Ensure your .env file is configured with DATABASE_URL
npx prisma migrate dev --name init
npm run dev