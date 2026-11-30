# Auction by Alwin

A browser-based auction management interface. This starter repository contains the existing standalone HTML app, ready for GitHub upload and later hosting.

## Current version
- Static HTML app (`index.html`)
- Runs in a modern browser
- Uses browser-local storage for its current data (each browser/device has its own state)
- External libraries/fonts are loaded from CDNs when needed

## Deploying the current version
This repository can be imported into a static hosting service (for example Vercel or Netlify). The current app is not yet a multi-device synchronized auction; that requires a backend/database and authenticated server-side updates.

## Next development stage
- Set up Supabase for database, authentication, and realtime
- Migrate auction state from local browser storage to shared server data
- Add protected admin pages and read-only public spectator pages
- Add a separate broadcast/studio page that updates from shared data
