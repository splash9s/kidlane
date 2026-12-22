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
- **Coloring (ระบายสี):** 28 pictures in 7 groups (animals, ocean, vehicles, yummy food, dinosaurs, space, home & garden).
  Pick a colour (18) and tap a part to fill it, with undo and start again. Pictures are saved as you go; finished ones get a ✓.
  The first picture in each group is free; Kid Lane Plus unlocks all 28. Opening Coloring uses 1 ⚡.
- **More games** (part of **Kid Lane Plus**; practice only, no stars; each uses 1 ⚡ like the others; questions and number ranges follow the child's age):
  - **Feelings (อารมณ์):** name the face, and choose how someone in a short situation feels.
  - **Number Fun (สนุกกับตัวเลข):** counting, which is more, and simple adding and taking away.
  - **Shape Hunter (นักล่ารูปทรง):** find a circle, square, triangle and rectangle around you with the camera and snap a photo
    (no automatic shape check). Without a camera it becomes a tap game.
  - **Alphabets:** the 44 Thai consonants ก–ฮ (with the letter name, e.g. กอ ไก่) and 23 Chinese pinyin initials, read aloud.
  - **Be Kind (มีน้ำใจ):** 12 small everyday stories; pick the kind thing to do, with a short reason.
  - **Tracing (ฝึกเขียน):** trace 3 letters in the chosen language and 2 numbers with a finger.
  - **Patterns (อะไรต่อไป):** what comes next (AB, AAB, ABB, ABC, AABB, and number patterns for age 7).
  - **Bedtime Story (นิทานก่อนนอน):** a short calm story on a dark screen, read slowly, ending with "Goodnight".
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

## Free and Kid Lane Plus
- **Free forever:** Color Hunter, Memory Master and Flashcards, with stars and the leaderboard. No ads.
- **Free tries:** each of the 8 More games can be played 2 times on a phone (leaving within 10 seconds gives the try back).
  After that the tile shows 🔒 and the child is asked to fetch a grown-up.
- **Kid Lane Plus:** a yearly subscription (planned ฿99 / year) that unlocks all 8 games and all 28 coloring pictures for every player on the phone.
  Buying is behind the grown-up check, with Restore purchases and the renewal terms shown as the stores require.
- In a web browser there is no store, so the unlock button is a demo that takes no money (with "Lock again" to test).
  How to connect the real stores: [`STORE-SETUP.md`](STORE-SETUP.md).

## Stars and leaderboard
- Up to 10 ★ a day per player. Stars add up over a 3-month season (Jan–Mar, Apr–Jun, Jul–Sep, Oct–Dec).
- Leaderboard: the players on this device only, filtered by 3 days, 7 days, 1 month or season.
  Nothing is sent online: no sign-in and no data leaves the phone.
- An online World / Country / Province board was removed to keep the app simple and private for the stores.
  The old database files are kept in [`supabase/`](supabase/setup.sql) and [`SETUP-ONLINE.md`](SETUP-ONLINE.md) in case it comes back
  (the code is in git history, before the commit "Remove online leaderboard").

## Run it
Open `index.html` in a browser. The live camera needs an `https://` address
(e.g. Netlify or GitHub Pages).

## Project files
| File | What it is |
|---|---|
| `index.html` | The whole app (HTML, CSS, JS, content) |
| `art/` | The background, the settings gear and the fonts (`fonts.css`, `fonts/`, Open Font License). Keep this folder next to `index.html` |
| `privacy.html` | Privacy policy (English and Thai) for the stores and the Plus screen |
| `STORE-SETUP.md` | Steps to connect Kid Lane Plus to the App Store and Google Play |
| `supabase/setup.sql` | Not used now: database for the removed online leaderboard |
| `SETUP-ONLINE.md` | Not used now: how the removed online leaderboard was set up |
