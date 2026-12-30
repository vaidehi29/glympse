# Glympse-style simulated journey demo

This folder contains:
- `index.html` — controller page (your device)
- `receiver.html` — map-only receiver page
- `config.js` — Supabase browser configuration
- `supabase-setup.sql` — demo database table and policies

## What it does
The controller changes a simulated marker along the road route between Kabra Galaxy Star 2, Thane and Bandra Terminus, Mumbai. The receiver page shows a full background street map and only the moving marker. Supabase Realtime pushes changes without refreshing. Playback duration is 74 minutes.

**This is a simulated location, not your actual GPS position.** The receiver page labels it as simulated. It does not access the controller phone's location.

## Setup
1. Create a Supabase project.
2. In Supabase SQL Editor, run all of `supabase-setup.sql`.
3. In Supabase Project Settings > API, copy the Project URL and anon/publishable key.
4. Paste them into `config.js`. Never use a `service_role` or secret key in frontend code.
5. Host the entire folder on an HTTPS static host (Netlify, Vercel, GitHub Pages, etc.).
6. Open the hosted `index.html` on your device, enter a session ID, and press **Connect session**.
7. Copy the receiver link shown and send it to the viewer.
8. Press Start / Pause / Resume / Stop on the controller. The receiver marker updates automatically.

## Important demo security note
The included SQL policies are intentionally permissive to make a quick private demo easy. Anyone who knows the Supabase project anon key and table name could read or change rows. Use a random, hard-to-guess session ID and do not use this configuration for sensitive or public location sharing. A production version should add authenticated controller permissions, private session access, rate limits, and expiring links.

## Map and routing
The app uses Leaflet and OpenStreetMap tiles, and requests a road route from the public OSRM demo routing service. These public services have usage policies and no uptime guarantee. If route lookup fails, the marker uses a straight-line fallback between the approximate endpoints. Review the route before presenting.
