# Inkdrop — Full-Stack Blog with Authentication

A standalone blog app built with Next.js App Router, TypeScript and Supabase.

## Features
- Email/password sign-up and sign-in with email confirmation callback
- Protected writer dashboard
- Create, edit, publish and delete your own stories
- Public story feed and individual story pages
- Supabase Postgres with Row Level Security
- Responsive editorial-style interface

## Requirements
Node.js 20+ and a Supabase project.

## Install
Run these commands from this folder:

```bash
npm install
Copy-Item .env.example .env.local
```

Add your Supabase Project URL and anon/public key to `.env.local`:

```env
NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
NEXT_PUBLIC_SITE_URL=http://localhost:3000
```

## Configure Supabase
1. Create a project at https://supabase.com.
2. Copy the Project URL and anon/public key from Project Settings → API.
3. Open Supabase → SQL Editor and run `supabase/schema.sql`.
4. In Authentication → URL Configuration, set Site URL to `http://localhost:3000`.
5. Add `http://localhost:3000/auth/callback` to the allowed redirect URLs.

## Start
```bash
npm run dev
```
Visit http://localhost:3000.

## Deploy
Deploy this folder as its own Vercel project. Add the same environment variables in Vercel and update the Supabase Site URL and allowed redirect URLs to your production domain.

## Security
Never commit `.env.local` or a Supabase service-role key. Keep Row Level Security enabled. Before public production use, add rate limiting, moderation/reporting, spam protection, image upload validation and automated tests.
