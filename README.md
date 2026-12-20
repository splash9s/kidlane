# Kid Lane · คิดเล่น

A learning app in English, Thai and Chinese (中文, Mandarin) for children aged about 4–8.
The app is `index.html` plus two pictures in `art/`: no build step, works offline, ready to wrap with Capacitor.

## Games
- **Color Hunter (นักล่าสี):** find today's 10 colours (from 12) with the live camera (at least 30% of the ring, held for 2 seconds),
  a photo, or by tapping. 0.5 ★ per colour per day. Each colour is read aloud when it appears. A 🔦 Light button
  turns on the phone's flashlight; it goes off when you leave Color Hunter.
- **Memory Master (นักจำตัวน้อย):** 5 daily stories (the same for everyone, Thailand date), each with 2 questions.
  0.5 ★ per right answer. 1000 stories are generated from 10 story templates; extra practice gives no stars.
- **Flashcards (การ์ดคำศัพท์):** 117 cards in 10 categories (ABC, animals, fruits, colours, numbers 1–20, shapes,
  vehicles, my body, family) with speech, and Chinese characters with pinyin. Practice only: no score, no stars.
- **Languages:** EN / ไทย / 中文 at the top. Everything, including the 1000 stories, is shown and read aloud in the chosen language.
- **Settings (gear on Home):** sound on/off, and the reading voice and speed for each language (the best voice on the phone is picked automatically).

## For grown-ups (Settings → 🔒 Grown-ups, behind an addition question)
- **⚡ Games per day:** 5, 10 (default), 15, 20 or no limit. One game = one Memory Master set, one Color Hunter set
  or one flashcard deck. Leaving within 10 seconds gives the ⚡ back. When ⚡ runs out, a "Time for a break!" screen
  suggests play away from the screen; a grown-up can add 3 more for today.
- **Age groups (per player):** 3–4 (2 answer choices, story and questions read aloud, numbers 1–10),
  5–6 (3 choices, story read aloud), 7–8 (4 choices). Stars are the same for every age.
- **7-day report (per player):** stars and games per day, days played, Memory right/wrong, colours found,
  flashcard decks finished, and recently missed questions with the right answer.
- **Talk together:** after Memory Master, a question for the grown-up to ask about one of the stories.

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
| `art/` | The background and the settings gear. Keep this folder next to `index.html` |
| `supabase/setup.sql` | Database tables, security rules and leaderboard function |
| `SETUP-ONLINE.md` | Steps to switch on the online leaderboard and notes for the app stores |
