# NadiF - Smart Waste Management System

NadiF is a Moroccan smart waste management mobile application designed to optimize garbage collection and promote citizen engagement in city cleanliness.

## Tech Stack

### Mobile (React Native + Expo)
- **Framework:** Expo with TypeScript
- **Styling:** NativeWind (Tailwind CSS for React Native)
- **Navigation:** React Navigation v7
- **State Management:** Zustand
- **Icons:** Lucide React Native
- **Animations:** React Native Reanimated

### Backend (Node.js + Express)
- **Runtime:** Node.js
- **Framework:** Express
- **Database:** PostgreSQL with Prisma ORM
- **Authentication:** JWT with Bcrypt
- **Real-time:** Socket.io
- **IoT Integration:** MQTT (Planned)

## Project Structure

- `mobile/`: Expo mobile application
- `backend/`: Express API with Prisma
- `dashboard/`: Web-based administration panel (Next.js)

## Getting Started

### Backend Setup
1. `cd backend`
2. `npm install`
3. Configure `.env` with `DATABASE_URL` and `JWT_SECRET`
4. `npx prisma migrate dev`
5. `npm run dev`

### Mobile Setup
1. `cd mobile`
2. `npm install`
3. `npx expo start`

## Core Features

- **Citizen Reporting:** Take photos, auto-GPS detection, and track waste issue status.
- **Agent Dashboard:** Optimized routes for collection agents with real-time alerts.
- **Smart Bin Integration:** Monitor fill levels via IoT sensors (MQTT).
- **Gamification:** Earn Eco-Points for reporting and recycling.
- **Admin Panel:** Comprehensive monitoring and agent assignment.

## License
Proprietary - NadiF Moroccan Startup
