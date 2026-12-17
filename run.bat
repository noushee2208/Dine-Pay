@echo off
echo.
echo  ============================================
echo    Restaurant Billing System — Web App
echo  ============================================
echo.
echo  Requirements: Java 17 JDK  +  Apache Maven
echo.

REM ── Check Java ────────────────────────────────────────────────────────────
where java >nul 2>&1
if %ERRORLEVEL% neq 0 (
  echo  ERROR: Java not found on PATH.
  echo  Download Java 17 JDK: https://www.oracle.com/java/technologies/downloads/
  pause & exit /b 1
)

REM ── Check Maven ───────────────────────────────────────────────────────────
where mvn >nul 2>&1
if %ERRORLEVEL% neq 0 (
  echo  ERROR: Maven not found on PATH.
  echo  Download Maven: https://maven.apache.org/download.cgi
  echo  Then add Maven's 'bin' folder to your PATH environment variable.
  pause & exit /b 1
)

echo  [1/2] Building the project with Maven…
call mvn clean package -q -DskipTests

if %ERRORLEVEL% neq 0 (
  echo.
  echo  ERROR: Build failed — check the output above for details.
  pause & exit /b 1
)

echo  Build successful!
echo.
echo  [2/2] Starting Spring Boot server…
echo  ──────────────────────────────────────────
echo   Open your browser at:
echo       http://localhost:8080
echo.
echo   Press Ctrl+C to stop the server.
echo  ──────────────────────────────────────────
echo.

java -jar target\restaurant-billing-webapp-1.0.0.jar

pause
