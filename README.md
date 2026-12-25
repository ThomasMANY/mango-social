# MANGO — Social Media

A launch-ready, Instagram-inspired social platform in a bold **black & yellow** theme, built with React + Vite and a Node/Express API with persistent JSON storage and real-time updates (Server-Sent Events).

**No demo accounts or preloaded content.** The app starts empty — the first visitor creates an account and builds the community from scratch.

## Features
- **Feed & Posts** — create posts with photo upload, caption & location; like (double-tap too), comment, edit/delete your posts, bookmark/save, share links.
- **Reels** — vertical short-video feed with auto-play/pause while scrolling, mute toggle, double-tap to like, comments, saves, share links, caption editing, delete, and a Reels tab on profiles.
- **Stories** — 24-hour stories with yellow viewer rings, progress bars, auto-advance, story replies that open a DM, and your own story upload/delete.
- **Chats (DMs)** — inbox with unread badges, one-to-one conversations, real-time message delivery, photo attachments, read receipts, delete messages, and a "New message" people picker.
- **Followers & Following** — follow/unfollow users, view followers and following lists, stats on profiles, suggestions, and notifications for follows/likes/comments/story replies.
- **Explore, Search & Saved** — discover posts in a grid, search people/posts/locations, and revisit saved posts.
- **Accounts** — sign-up with **email OTP verification** (6-digit code, 10-minute expiry, resend cooldown, attempt limits), login with username/email + password (scrypt hashing + signed session tokens), edit profile (name, bio, website, photo).

## Your MANGO images
Copied from `Downloads` into `public/assets/`:
- `mango-logo.png` — sidebar/favicon/auth brand mark.
- `mango-word.png` — sidebar wordmark, auth wordmark, feed footer and right-sidebar footer.

## Run / Launch
```bash
npm install
npm run build
npm start         # http://localhost:3000
```
Or double-click **`Start MANGO.bat`** on Windows.

Development (hot reload): `npm run dev` (Vite `:5173` + API `:3000`).

Set a custom port with `set PORT=8080 && npm start`.

### Email OTP setup (for real sign-up codes)
Easiest on Windows: copy **`email.env.example`** to **`email.env`** in the MANGO folder and fill in your SMTP details, then restart MANGO (double-click `Start MANGO.bat`).

Alternatively set these environment variables before `npm start`:
```bat
set SMTP_HOST=smtp.gmail.com
set SMTP_PORT=587
set SMTP_USER=your-email@gmail.com
set SMTP_PASS=your-app-password
set SMTP_FROM="MANGO" <your-email@gmail.com>
```
For Gmail, use an **App Password** (not your normal password), created at `myaccount.google.com/apppasswords`. Until SMTP is configured, MANGO runs in preview mode: codes are printed in the server console and shown in the sign-up screen so you can still create accounts and use the app.

**Data** is stored in `data/db.json` and uploaded images in `uploads/`. To wipe all data deliberately: `npm run db:reset -- --yes`.

## Health check
`GET /api/health` → `{ "ok": true, "app": "MANGO" }`
