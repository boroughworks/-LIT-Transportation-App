# LIT — Lobbying for Innovative Transportation

An Android-first Expo / React Native starter app based on the supplied LIT rendering poster. It includes a navigable mobile MVP prototype, local demo project submissions, project filtering and voting, profile sheet, Innovation Lab, community section, and an infrastructure map-style screen.

## Run locally

1. Install Node.js (LTS) and Expo Go on your Android phone.
2. Unzip this project and open a terminal in the project folder.
3. Run `npm install`.
4. Run `npx expo start`.
5. Scan the QR code with Expo Go, or use `npm run android` with an Android emulator.

## Included in this starter

- `App.js` — interactive React Native app prototype.
- `supabase/schema.sql` — initial PostgreSQL schema and row-level security policies.
- `.env.example` — environment variable names for Supabase.

## Important implementation notes

- This is a working front-end prototype in local demo mode. Project submissions and votes currently live in app state and reset when the app restarts.
- The map screen is a visual prototype, not a live geospatial map. A production map should use a map SDK and verified project coordinates.
- Authentication, cloud persistence, image uploads, push notifications, AI assistance, and real-time collaboration are not connected yet. The schema provides a starting point for profiles, projects, votes, comments, and partnership requests.
- Before public launch, add authentication flows, moderation/reporting, privacy policy, terms, accessibility testing, secure server-side authorization, and production QA.

## Supabase setup

1. Create a Supabase project.
2. Open SQL Editor and run `supabase/schema.sql`.
3. Copy the project URL and anon key into a local `.env` file using `.env.example` as the template.
4. Add a Supabase client module and connect auth/data calls before enabling public submissions. Never put a service-role key in the mobile app.

## Product direction represented

LIT brings together school buses, automobiles, micromobility, infrastructure, safety technologies, innovation, community participation, and partnerships under the brand promise “Move America Forward.”
