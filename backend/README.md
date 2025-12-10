# E-Hive Biz Backend

Node.js backend for E-Hive Biz app, handling authentication, marketplace, and EcoCash integration.

## Setup

1. Install dependencies: `npm install`
2. Set up MongoDB and update .env
3. Run: `npm start` or `npm run dev`

## API Endpoints

- POST /api/auth/signup
- POST /api/auth/login
- GET /api/marketplace/items
- POST /api/marketplace/items (auth required)
- POST /api/marketplace/buy/:id (auth required)

EcoCash API integration will be added later.