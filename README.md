# Smart Digital ID System

A full-stack production-ready web application for schools and colleges to manage digital identity cards.

## Features
- **Student & Teacher Dashboards:** View secure digital ID cards with glassmorphism effects.
- **Admin Dashboard:** Manage users, issue ID cards, revoke access, and extend expiry dates.
- **QR Verification:** WebRTC-based scanner for staff to verify ID cards in real-time.
- **Secure QR Codes:** QR codes contain JWS-signed tokens referencing unique ID UUIDs.
- **Offline Mode:** Local storage caching for viewing ID cards without an internet connection.
- **Audit Logs:** Track verification attempts and administrative actions.
- **RBAC:** Role-Based Access Control (Student, Teacher, Admin).

## Tech Stack
- **Frontend:** React (Vite), Tailwind CSS
- **Backend:** Node.js, Express
- **Database:** SQLite (SQLite3)
- **Auth:** JWT, bcrypt

## Getting Started

### Prerequisites
- Node.js (v16 or later)
- npm

### Installation & Setup

1. **Clone or Extract the project.**
2. **Setup Backend:**
   ```bash
   cd backend
   npm install
   ```
   Create a `.env` file in the `backend` folder (already included):
   ```env
   PORT=5000
   JWT_SECRET=supersecretkey_change_in_production
   QR_SECRET=qr_secret_key_secure_jws
   ```
3. **Setup Frontend:**
   ```bash
   cd ../frontend
   npm install
   ```

### Running the Application

1. **Start Backend:**
   ```bash
   cd backend
   npm run start
   ```
   The backend will automatically create `smart_id.db` and initialize tables.
   Default Admin Credentials: `admin@school.com` / `admin`

2. **Start Frontend:**
   ```bash
   cd frontend
   npm run dev
   ```
   Open `http://localhost:5173` in your browser.

## Project Structure
- `backend/`: Node.js Express server.
- `frontend/`: React Vite application.
- `smart_id.db`: SQLite database file (compatible with DB Browser for SQLite).

## Security
- Passwords are hashed using bcrypt.
- API routes are protected by JWT middleware.
- QR Codes are signed using JSON Web Signatures (JWS) to prevent tampering.

## License
MIT
