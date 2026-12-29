# User Authentication System

Adapted from [aditya8927/User-Authentication-System](https://github.com/aditya8927/User-Authentication-System/tree/554d2ced07cb115c8f5347d52ab3b346f49402f1). This version serves the React app and Express API from one Render service.

A full-stack **User Authentication System** built with the MERN stack (MongoDB, Express.js, React.js, Node.js), using **bcrypt** for password hashing and **JWT** (JSON Web Tokens) for authentication and route protection.

## Features

- User registration (signup) with input validation
- Secure password hashing with `bcrypt` (passwords are never stored in plain text)
- User login with email and password verification
- JWT token generation with configurable expiration (`JWT_EXPIRES_IN`)
- Protected dashboard route verified via JWT middleware
- Basic role-based authorization middleware (`authorizeRoles`) for admin-only routes
- Logout functionality (clears stored JWT token on client and redirects to login)
- Displays logged-in user details (name, email, role, account creation date, session expiration)
- Simple, clean, and responsive UI for desktop and mobile

## Tech Stack

- **Frontend:** React.js (Vite), React Router, Axios, CSS
- **Backend:** Node.js, Express.js, MongoDB, Mongoose, JWT (`jsonwebtoken`), `bcrypt`, `cors`, `dotenv`
- **Deployment:** Render with Docker, React, Express and MongoDB

## Project Structure

```
User-Authentication-System/
├── client/                  # React frontend
│   ├── src/
│   │   ├── components/
│   │   │   └── ProtectedRoute.jsx
│   │   ├── pages/
│   │   │   ├── Dashboard.jsx
│   │   │   ├── Login.jsx
│   │   │   └── Signup.jsx
│   │   ├── services/
│   │   │   └── api.js
│   │   ├── App.jsx
│   │   ├── index.css
│   │   └── main.jsx
│   ├── .env.example
│   ├── index.html
│   ├── package.json
│   ├── vercel.json
│   └── vite.config.js
├── server/                  # Express backend
│   ├── config/
│   │   └── db.js
│   ├── controllers/
│   │   └── authController.js
│   ├── middleware/
│   │   └── authMiddleware.js
│   ├── models/
│   │   └── User.js
│   ├── routes/
│   │   ├── authRoutes.js
│   │   └── dashboardRoutes.js
│   ├── .env.example
│   ├── package.json
│   └── server.js
├── .gitignore
├── Dockerfile
├── start-demo.sh
└── README.md
```

## API Endpoints

| Method | Endpoint | Access | Description |
|--------|----------|--------|-------------|
| `GET` | `/api/health` | Public | Server & MongoDB connection health check |
| `POST` | `/api/auth/register` | Public | Register a new user (hashes password with bcrypt) |
| `POST` | `/api/auth/login` | Public | Authenticate user and return a signed JWT |
| `GET` | `/api/auth/me` | Protected | Return currently authenticated user |
| `POST` | `/api/auth/logout` | Protected | Logout endpoint (client removes JWT) |
| `GET` | `/api/dashboard` | Protected | Return user profile & session info for dashboard |
| `GET` | `/api/dashboard/admin` | Protected (`admin`) | Example role-protected route |

## Local Setup

### Prerequisites

- Node.js (v18 or higher)
- MongoDB Atlas account or local MongoDB instance

### 1. Clone the repository

```bash
git clone https://github.com/buildwithsatyam/User-Authentication-System.git
cd User-Authentication-System
```

### 2. Configure and run the backend (`server/`)

```bash
cd server
npm install
cp .env.example .env
```

Update `server/.env` with your MongoDB connection string and a strong `JWT_SECRET`:

```env
PORT=5000
MONGO_URI=mongodb+srv://<username>:<password>@<cluster-url>/user_auth_db?retryWrites=true&w=majority
JWT_SECRET=your_long_random_secret_key
JWT_EXPIRES_IN=1h
CLIENT_URL=http://localhost:5173
```

Start the backend server:

```bash
npm run dev
```

The API will run at `http://localhost:5000`.

### 3. Configure and run the frontend (`client/`)

Open a new terminal:

```bash
cd client
npm install
cp .env.example .env
```

Update `client/.env`:

```env
VITE_API_URL=http://localhost:5000/api
```

Start the frontend development server:

```bash
npm run dev
```

The app will open at `http://localhost:5173`.

## Deployment

Use the repository root as the Docker build context. Set a new random `JWT_SECRET` in the hosting environment. The client talks to `/api` on its own origin. The application serves the login page at `/` and checks database readiness at `/api/health`.

Without a `MONGO_URI`, the container starts MongoDB on the loopback interface for a temporary demo. Accounts are lost when the instance stops, restarts or redeploys. Use test credentials only. Set a private `MONGO_URI` for persistent storage.

The local development server accepts the Vite origin configured in `CLIENT_URL`. Render supplies the deployed origin in `RENDER_EXTERNAL_URL`. Keep environment files and credentials out of version control.
