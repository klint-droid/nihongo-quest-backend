# Deploying Nihongo Quest Backend + MySQL 8

This backend is Docker-ready for **Railway** (recommended — easiest Spring Boot + managed MySQL in one project), **Render**, or **Fly.io**.

## Recommended: Railway Deployment

### 1. Push `backend/` to a GitHub Repository
Make sure `.env` is **not** committed (already listed in `.gitignore` and `.dockerignore`).

```powershell
cd c:\mobile\japanese\backend
git init
git add .
git commit -m "Prepare backend for deployment"
git branch -M main
git remote add origin https://github.com/<YOUR_USERNAME>/nihongo-quest-backend.git
git push -u origin main
```

### 2. Provision MySQL 8 on Railway
1. Go to [railway.app](https://railway.app) and click **New Project**.
2. Click **+ Create** → **Database** → **Add MySQL**.
3. Open the MySQL service → **Variables** tab and note the generated connection values (`MYSQLHOST`, `MYSQLPORT`, `MYSQLDATABASE`, `MYSQLUSER`, `MYSQLPASSWORD`).

### 3. Deploy Spring Boot from GitHub
1. In the same Railway project, click **+ Create** → **GitHub Repo** → select `nihongo-quest-backend`.
2. Railway automatically detects `Dockerfile`.
3. Open the backend service → **Variables** tab and add:
   ```env
   DB_URL=jdbc:mysql://${{MySQL.MYSQLHOST}}:${{MySQL.MYSQLPORT}}/${{MySQL.MYSQLDATABASE}}?useSSL=false&allowPublicKeyRetrieval=true&characterEncoding=utf8&serverTimezone=UTC
   DB_USERNAME=${{MySQL.MYSQLUSER}}
   DB_PASSWORD=${{MySQL.MYSQLPASSWORD}}
   JWT_SECRET=<GENERATE_A_LONG_RANDOM_32+_CHAR_SECRET>
   GOOGLE_CLIENT_ID=<YOUR_GOOGLE_WEB_CLIENT_ID>.apps.googleusercontent.com
   GROQ_API_KEY=<YOUR_GROQ_API_KEY>
   ```
   *(Do NOT set `PORT` manually — Railway injects `PORT` automatically and `application.properties` reads `${PORT:${SERVER_PORT:8080}}`.)*
4. Go to **Settings** → **Networking** → click **Generate Domain**.
5. Verify your live backend:
   `https://<YOUR_DOMAIN>.up.railway.app/api/v1/health` → `{"status":"ok","service":"nihongo-quest-backend"}`

Flyway automatically runs `V1`–`V5` on first startup and seeds all Japanese N5 lessons, kana, grammar, and 16 speaking prompts into the cloud MySQL database!

### 4. Point Your Expo App to Production
Update `c:\mobile\japanese\nihongo-quest\.env`:

```env
EXPO_PUBLIC_APP_ENV=production
EXPO_PUBLIC_API_BASE_URL=https://<YOUR_DOMAIN>.up.railway.app/api/v1
```

Restart Expo (`npx expo start -c`). Your app now works on mobile data and any phone worldwide!
