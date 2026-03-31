# Project-Volunteam - Complete Folder Structure

This document provides a complete overview of the Project-Volunteam folder structure, excluding `node_modules` directories.

```
Project-Volunteam/
│
├── README.md                          # Main project documentation
├── PROJECT_STRUCTURE.md               # This file - project structure documentation
│
├── frontend/                          # React frontend application
│   ├── .env                           # Environment variables (Supabase config)
│   ├── .gitignore                     # Git ignore rules for frontend
│   ├── index.html                     # HTML entry point
│   ├── package.json                   # Frontend dependencies and scripts
│   ├── package-lock.json              # Locked dependency versions
│   ├── vite.config.js                 # Vite build configuration
│   │
│   ├── public/                        # Static assets (images, icons, etc.)
│   │   ├── icononly_transparent_nobuffer.png
│   │   └── fulllogo_transparent.png
│   │
│   └── src/                           # Source code
│       ├── main.jsx                   # React application entry point
│       ├── App.jsx                    # Main App component with routing
│       ├── App.css                    # Global app styles and theme
│       ├── index.css                  # Base CSS styles
│       │
│       ├── api/                       # API service modules
│       │   └── authService.js         # Authentication API calls
│       │
│       ├── components/                 # React components
│       │   ├── common/                # Shared/common components
│       │   │   ├── Navbar.jsx         # Navigation bar component
│       │   │   └── Footer.jsx         # Footer component
│       │   ├── volunteer/              # Volunteer-specific components
│       │   │   └── VolunteerDashboard.jsx
│       │   └── nonprofit/              # Nonprofit-specific components
│       │       └── NonprofitDashboard.jsx
│       │
│       ├── context/                    # React Context providers
│       │   └── AuthContext.jsx        # Authentication context and state
│       │
│       ├── lib/                        # Library/utility modules
│       │   └── supabaseClient.js      # Supabase client initialization
│       │
│       ├── pages/                      # Page components
│       │   ├── LoginPage.jsx          # Login page component
│       │   ├── RegisterPage.jsx       # Registration page component
│       │   └── NotFound.jsx           # 404 Not Found page
│       │
│       └── styles/                     # Stylesheet files
│           └── LoginPage.css          # Login page specific styles
│
└── backend/                            # Node.js/Express backend
    ├── package.json                    # Backend dependencies and scripts
    ├── package-lock.json              # Locked dependency versions
    │
    └── src/                            # Backend source code
        └── index.js                   # Express server entry point
```

---

## Detailed File Descriptions

### Root Level

- **README.md** - Main project documentation including project goals, features, technology stack, and MVP requirements.

### Frontend (`/frontend`)

#### Configuration Files
- **`.env`** - Environment variables for Supabase configuration (VITE_SUPABASE_URL, VITE_SUPABASE_ANON_KEY)
- **`.gitignore`** - Git ignore patterns (node_modules, dist, .env files, etc.)
- **`package.json`** - Frontend dependencies:
  - React 19.2.0
  - React Router DOM 7.13.0
  - Supabase JS 2.95.3
  - Bootstrap 5.3.8
  - Vite 7.3.1
- **`vite.config.js`** - Vite build tool configuration with React plugin
- **`index.html`** - HTML entry point for the React application

#### Source Files (`/src`)

**Entry Points:**
- **`main.jsx`** - React application entry point, sets up BrowserRouter and renders App component
- **`App.jsx`** - Main application component with routing configuration:
  - `/login` - Login page
  - `/volunteerRegister` - Volunteer registration
  - `/nonprofitRegister` - Nonprofit registration
  - `/volunteer/dashboard` - Volunteer dashboard
  - `/nonprofit/dashboard` - Nonprofit dashboard
  - `/` - Home page with registration links

**API Services (`/api`):**
- **`authService.js`** - API service functions for authentication (registerUser, loginUser)

**Components (`/components`):**
- **`common/Navbar.jsx`** - Navigation bar with login/register links and user info
- **`common/Footer.jsx`** - Footer component
- **`volunteer/VolunteerDashboard.jsx`** - Volunteer dashboard component
- **`nonprofit/NonprofitDashboard.jsx`** - Nonprofit dashboard component

**Context (`/context`):**
- **`AuthContext.jsx`** - Authentication context provider:
  - Manages user session state
  - Provides login, register, logout functions
  - Integrates with Supabase authentication

**Library (`/lib`):**
- **`supabaseClient.js`** - Supabase client initialization and configuration

**Pages (`/pages`):**
- **`LoginPage.jsx`** - Login page with email/password authentication and role-based redirect
- **`RegisterPage.jsx`** - Registration page that adapts based on URL (volunteer vs nonprofit)
- **`NotFound.jsx`** - 404 Not Found page component

**Styles (`/styles`):**
- **`LoginPage.css`** - Styled login page with decorative elements and modern UI

**Global Styles:**
- **`App.css`** - Global app theme, Bootstrap overrides, and reusable styles
- **`index.css`** - Base CSS reset and global styles

### Backend (`/backend`)

#### Configuration Files
- **`package.json`** - Backend dependencies:
  - Express 4.18.0
  - CORS 2.8.5
  - dotenv 16.0.0
  - nodemon 3.0.0 (dev dependency)

#### Source Files (`/src`)

- **`index.js`** - Express server entry point:
  - Sets up CORS middleware
  - JSON body parser
  - Basic health check routes
  - Server listens on port 4000 (or PORT env variable)

---

## Key Routes & Endpoints

### Frontend Routes (React Router)
- `/` - Home page with registration options
- `/login` - Login page (shared endpoint for both roles)
- `/volunteerRegister` - Volunteer registration page
- `/nonprofitRegister` - Nonprofit registration page
- `/volunteer/dashboard` - Volunteer dashboard (protected)
- `/nonprofit/dashboard` - Nonprofit dashboard (protected)

### Backend API Endpoints (Planned)
- `GET /` - API health check
- `GET /health` - Health status endpoint
- `POST /auth/register` - User registration (to be implemented)
- `POST /auth/login` - User login (to be implemented)

---

## Technology Stack

### Frontend
- **React 19.2.0** - UI library
- **React Router DOM 7.13.0** - Client-side routing
- **Vite 7.3.1** - Build tool and dev server
- **Bootstrap 5.3.8** - CSS framework
- **Supabase JS 2.95.3** - Backend-as-a-Service for authentication

### Backend
- **Node.js** - Runtime environment
- **Express 4.18.0** - Web framework
- **CORS 2.8.5** - Cross-origin resource sharing
- **dotenv 16.0.0** - Environment variable management
- **nodemon 3.0.0** - Development auto-reload tool

---

## Environment Variables

### Frontend (`.env`)
```
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

### Backend (`.env` - to be created)
```
PORT=4000
```

---

## Build & Run Instructions

### Frontend
```bash
cd frontend
npm install
npm run dev      # Development server (typically http://localhost:5173)
npm run build    # Production build
npm run preview  # Preview production build
```

### Backend
```bash
cd backend
npm install
npm run dev      # Development with nodemon (auto-reload)
npm start        # Production server
```

---

## Notes

- **node_modules** directories are excluded from this structure as they are generated by npm/yarn
- All authentication is currently handled through Supabase (frontend)
- Backend API endpoints for auth are planned but not yet fully implemented
- The registration flow determines user role based on the URL path (`/volunteerRegister` vs `/nonprofitRegister`)
- Login redirects users to appropriate dashboards based on their role stored in Supabase user metadata

---

*Last Updated: February 17, 2026*
