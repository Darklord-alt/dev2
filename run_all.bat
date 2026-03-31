@echo off

echo Starting backend server...
start "Backend Server" cmd /c "cd backend && npm run dev"

echo Starting frontend server...
start "Frontend Server" cmd /c "cd frontend && npm run dev"

echo Both servers are starting up in separate windows!
