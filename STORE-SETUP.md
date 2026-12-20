# Kid Lane Plus: connecting the App Store and Google Play

Kid Lane Plus is a yearly subscription (planned ฿99 / year) that unlocks the 8 More games.
The app talks to the stores through **RevenueCat** (free until your app earns US$2,500 a month), using its Capacitor plugin.

## 1. Make the product in each store
**Google Play Console** → your app → Monetize → Products → **Subscriptions**
- Product ID: `kidlane_plus_yearly`, base plan **auto-renewing, 1 year**, price ฿99 (Play fills in other countries; check them).

**App Store Connect** → your app → Monetization → **Subscriptions**
- Group: `Kid Lane Plus`, product ID `kidlane_plus_yearly`, duration **1 year**, price ฿99 (tier picker).
- Fill in the display name, description and a review screenshot of the Plus screen.

## 2. Connect RevenueCat
1. Create a project at revenuecat.com and add an **Apple** app and a **Google Play** app
   (they ask for an App Store Connect in-app purchase key and a Google Play service account; follow their steps).
2. **Entitlements** → add one with the identifier **`plus`** and attach both `kidlane_plus_yearly` products.
3. **Offerings** → the *default* offering gets one package (*Annual*) holding the product.
4. **API keys** → copy the two **public** SDK keys (they start with `appl_` and `goog_`).
   Put them in `index.html`: `const RC_KEYS={ios:"appl_…",android:"goog_…"};`
   These keys are meant to be in the app. Never put a RevenueCat **secret** key (`sk_…`) in the app or the repo.

## 3. Add the plugin to the Capacitor project
```
npm i @revenuecat/purchases-capacitor
npx cap sync
```
The page finds the plugin through Capacitor itself, so no other code is needed.

## 4. Privacy policy
- `privacy.html` must be online. With GitHub Pages on (repo → Settings → Pages → *Deploy from branch*, `main`, `/root`)
  it is at `https://splash9s.github.io/kidlane/privacy.html`, which is already set in `PRIVACY_URL` in `index.html`.
- Replace **[your contact email]** in `privacy.html` with a support email first.
- Put the same address in both store listings. The Terms of use link is Apple's standard licence (EULA).

## 5. Test before release
- **Android:** add your Gmail as a *license tester* (Play Console → Settings → License testing) and use an internal test track.
  Test renewals are fast (a year lasts 30 minutes).
- **iPhone:** use a Sandbox tester (App Store Connect → Users and Access → Sandbox) or TestFlight.
- Check: buy → games open; close and reopen the app → still unlocked; Restore on a second device; cancel → games lock after expiry.

## Store review notes
- For a kids app, Apple and Google require purchases behind a grown-up check. Kid Lane uses the addition question.
- Apple: subscriptions must give ongoing value. Keep adding content (stories, games, words) and mention it in the review notes.
- If Apple refuses the yearly subscription, switch the same price to a one-time **non-consumable** "Unlock all games".
  The app code works the same way: in RevenueCat, attach the one-time product to the `plus` entitlement.
