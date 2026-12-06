# Kid Lane · คิดเล่น

A bilingual (English / Thai) learning app for children aged about 4–8.
The app is `index.html` plus the pictures in `art/`: no build step, works offline, ready to wrap with Capacitor.

## Games
- **Color Hunter (นักล่าสี):** find today's 5 colours with the live camera (hold the colour in the ring for 2 seconds),
  a photo, or by tapping. 1 ★ per colour per day.
- **Memory Master (นักจำตัวน้อย):** 5 daily stories (the same for everyone, Thailand date), each with 2 questions.
  0.5 ★ per right answer. 1000 stories are generated from 10 story templates; extra practice gives no stars.
- **Flashcards (การ์ดคำศัพท์):** 117 cards in 10 categories (ABC, animals, fruits, colours, numbers 1–20, shapes,
  vehicles, my body, family) with speech. Practice only: no score, no stars.
- **Voice (เสียงอ่าน):** picks the best Thai and English voice on the device (you can change it and the speed on the Home screen).

## Stars and leaderboard
- Up to 10 ★ a day per player. Stars add up over a 3-month season (Jan–Mar, Apr–Jun, Jul–Sep, Oct–Dec).
- Leaderboard: this device, World, Country and Thai Province; filter by 3 days, 7 days, 1 month or season.
- Online boards use Supabase with optional Google sign-in by a parent. Children appear only as generated
  nicknames (e.g. "Happy Tiger 42"). See [`SETUP-ONLINE.md`](SETUP-ONLINE.md) and [`supabase/setup.sql`](supabase/setup.sql).

## Run it
Open `index.html` in a browser. The live camera and online boards need an `https://` address
(e.g. Netlify or GitHub Pages).

## Project files
| File | What it is |
|---|---|
| `index.html` | The whole app (HTML, CSS, JS, content) |
| `art/` | Logo, background, home buttons and icons (WebP). Keep this folder next to `index.html` |
| `supabase/setup.sql` | Database tables, security rules and leaderboard function |
| `SETUP-ONLINE.md` | Steps to switch on the online leaderboard and notes for the app stores |
