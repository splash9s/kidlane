> **Not used now.** The online leaderboard was removed from the app (it is device-only). This file is kept in case it comes back.

# Kid Lane: switching on the online leaderboard (Supabase + Google)

The app works fully without this. These steps turn on the World / Country / Province boards.

## 1. Create the database (5 min)
1. Create a project at supabase.com. Choose the **Singapore** region (closest to Thailand).
2. Open **SQL Editor → New query**, paste all of `supabase/setup.sql`, and press **Run**.
3. Open **Project Settings → API** and copy the **Project URL** (it is your Project ID followed by `.supabase.co`) and the **publishable** key (`sb_publishable_…`; older projects show an **anon public** key instead).
4. In `index.html`, find these two lines near `ONLINE LEADERBOARD` and paste the values:
   ```js
   const SUPABASE_URL="https://xxxx.supabase.co";   // Project ID + .supabase.co
   const SUPABASE_ANON_KEY="sb_publishable_...";  // or the older anon key "eyJ..."
   ```
   The anon key is meant to be public. The database rules decide what it can do.
   Never put the **service_role** key in the app.

## 2. Turn on Google sign-in (10 min)
1. Go to Google Cloud Console → **APIs & Services → Credentials → Create OAuth client ID → Web application**.
   - Authorized redirect URI: `https://xxxx.supabase.co/auth/v1/callback`
2. In Supabase, go to **Authentication → Sign In / Providers → Google**, turn it on, and paste the Client ID and Secret.
3. In Supabase, go to **Authentication → URL Configuration**:
   - Site URL: your hosted app, e.g. `https://kidlane.netlify.app`
   - Redirect URLs: add the same URL.
4. In Google Cloud **OAuth consent screen**, add your app name, a privacy policy link, and publish it.

## 3. Test
Upload the folder to Netlify again, open it, then go to **🏆 Leaderboard → World → Sign in with Google**.
Nothing online works inside the Claude preview, because it blocks outside connections.

## Before the app stores
- **Google sign-in inside the app:** Google blocks its sign-in page inside app web views.
  In the Capacitor build, use a native plugin (e.g. `@capacitor-firebase/authentication` or
  `@codetrix-studio/capacitor-google-auth`), then pass the token to
  `supabase.auth.signInWithIdToken({ provider: 'google', token })`.
- **iPhone:** Apple requires **Sign in with Apple** whenever an app offers Google sign-in (guideline 4.8).
  Supabase supports Apple as a provider in the same way.
- **Privacy:** only a generated nickname, an animal number, the country and the Thai province are stored
  for each child. The parent's email stays inside Supabase Auth and is never shown.
  "Delete all online data" is under Leaderboard → Edit or remove players (grown-ups).
  Describe all of this in your privacy policy, which both stores and Thailand's PDPA require.
- **Scoring rules live in two places, so change both together:** the app (`DAY_MAX`, `dayParts` in `index.html`)
  (`HALF_COLORS`) and the `least(…)` lines in `supabase/setup.sql`.
- **Colour scoring changed on 2026-12-06** (10 colours a day at 0.5 ★). Run the new `setup.sql` once so the online boards count it the same way.
- **Leaderboard periods:** the app asks for the last 3, 7 or 30 days (`p_days`) or the whole season.
- **Seasons** follow Thailand time: Jan–Mar, Apr–Jun, Jul–Sep, Oct–Dec. Old points stay in the database,
  so you can show past seasons' winners later with `leaderboard(null, null, '2026-Q4')`.
- **Updating from the first script:** just run the new `setup.sql`. It removes the old star tables.
  Players already on the board are kept.
