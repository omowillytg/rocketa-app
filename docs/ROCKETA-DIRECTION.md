# Rocketa — Design Direction

Date received: 2026-12-22
Market: Oye Ekiti, Nigeria
Stage: Screens received; next is approval, then clickable prototype, then test APK with demo money.

## Brand assets received
- Logo: `brand/rocketa-logo-frame-80.png` (Frame 80)
- Reference screens: `reference-screens/` (12 PNG screens)
- Contact sheet: `reference-contact-sheet.jpg`

## Brand direction from the logo and screens
- Primary navy: #01204F (sampled from Frame 80 logo)
- Background: white / very light grey with subtle geometric pattern
- Cards: white, rounded, soft shadow
- Dark surfaces: deep navy for balance header, transaction cards, PIN keys and bottom navigation
- Supporting accents already present: sky blue in analytics, orange in profile/card artwork
- Recommendation: keep navy + white as the identity; use sky blue for interactive highlights and orange sparingly for alerts, rewards and card artwork. Do not switch to the earlier orange/black or neon directions.

## Screens received (12)
1. Open — splash with logo
2. Sign in — username and password
3. Login — 4-digit PIN with fingerprint option
4. Rocketa Card Beginning — onboarding, “Manage Your Finance”, card artwork
5. Rocketa Home — balance visible, multi-currency indicators, add/send/convert actions, recent transactions
6. Rocketa Home Closed — balance hidden state
7. Rocketa Add Money — amount and currency conversion
8. Rocketa Send Money — search and saved beneficiaries with destination banks/wallets
9. Rocketa Card — virtual/physical card, add funds, freeze, limit, billing address
10. Rocketa Transaction — analytics chart, Personal/Savings/Bills tabs, history
11. Profile — Omowilly, Level 3, personal details, limits, theme, transaction PIN, logout
12. Settings — profile, cards, history, password, 2FA, devices, PIN, transactions, beneficiaries

## Product direction inferred
Rocketa is a global-style finance app adapted for Oye Ekiti: wallet, multi-currency balance, add money, send to Nigerian banks/wallets, card management, transaction analytics, savings/bills categories, profile levels and strong PIN/biometric security.

## Fixes to apply in the prototype
- Add Money copy currently says “amount you want to send”; change to add/top-up wording.
- Currency selectors need distinct from/to currencies and a clear rate/fee breakdown; the sample shows GBP on both sides.
- Home balance shows $0 while transactions show activity; use consistent demo balance and currency.
- Do not show full beneficiary account numbers in the test build; mask them.
- Visa/Mastercard marks and card numbers are design placeholders only until a licensed card issuer is in place.
- Add missing core flows in the same style: sign up/KYC, amount + review + PIN + success receipt for sending, QR pay, airtime/data, electricity/bills, request money, savings/ajo, notifications, empty/error states.
- Keep Oye Ekiti relevance visible: FUOYE students, local merchants, hostel/group payments and digital ajo, without losing the premium global-bank feel.

## Prototype scope proposed
Clickable mobile prototype using the 12 received screens as the visual system, with corrected copy/demo data and the missing core payment flows added. No real money movement. After approval, package the same experience as a downloadable test APK.

## Redesign phase (before prototype)
- On 2026-12-22 Omowilly directed: do not build the prototype yet; first redesign and improve the screens.
- New required feature: request money from a friend already in the user's contacts. Flow to design: choose contact, enter amount and note, set expiry, send request, track pending request, remind or cancel, and show the friend an incoming request they can pay or decline.
- Redesign v1 shown in chat: Welcome, Home, Send, Request from a friend, Request details/pending, Incoming request, Add Money, Card, Activity, Profile.
- Clarified 2026-12-22: Rocketa is Oye-based, not audio/voice-based. No voice features are in scope unless Omowilly asks later.
- Remaining screens to redesign after v1 approval: sign up/KYC, sign in, PIN login, send amount/review/receipt, QR merchant payment, bills/airtime, savings/ajo, notifications, settings/security, empty and error states.
- Omowilly approved redesigned screens v1 on 2026-12-22 and asked for the remaining screens to be redesigned in the same style.
- Redesigned screens v2 shown in chat: Sign up/KYC, Sign in, PIN login, Send amount, Review transfer, Success receipt, QR merchant payment, Bills/airtime, Savings/ajo, Notifications/requests inbox, Settings/security, and an error/empty state.
- Audio feature added 2026-12-22 at Omowilly's request, in addition to Rocketa being Oye-based: speak to send/request/pay bills, attach a voice note to a money request, listen to receipts and balance read aloud, English/Yoruba voice options. Voice starts a transaction but never authorizes it alone; PIN or fingerprint confirmation is always required.
- Omowilly approved redesigned screens v2 with audio on 2026-12-22. All 23 redesigned screens are approved. Next stage in the agreed sequence is the clickable prototype with demo money, then a testable APK after prototype approval.
- Prototype paused 2026-12-22 at Omowilly's request while he reviews the approved screens more. Do not build the prototype until he says to proceed.

## Expansion suggestions discussed 2026-12-22
Omowilly wants Rocketa to feel like a wonderful, native, natural banking app and feels 23 screens is small for a bank. Requested/confirmed: light theme, dark theme, in-app wallpaper/customization, English and Yoruba, savings.
Proposed full screen map: expand from 23 core screens to about 52 screens across account/KYC, home/appearance, send/request/split, add money/FX, bills, QR/merchants/Oye services, cards, savings/ajo, activity/statements/disputes, audio/accessibility, security/support/settings. Wallpaper applies to home/header/profile surfaces only, never behind amounts, PIN or confirmation screens. Prototype remains paused until he finishes reviewing and approves the expanded screen plan.
- Extra screens designed 2026-12-22 as v3 (24-38) and v4 (39-52): appearance/wallpaper, language, account details, KYC/limits, beneficiaries, scheduled payments, split bill, payment link/QR request, currency wallets, Oye merchant directory, agent locator, hostel/school payments, virtual card, physical card, card controls, savings pot, ajo group, auto-save, transaction detail, statements, dispute/support, security center, emergency freeze, notification preferences, accessibility/audio, offline mode, empty state, failed transfer, rewards/referrals, and home-screen widget/shortcuts.
- Omowilly approved all 52 Rocketa screens on 2026-12-22. Prototype build awaits his explicit go-ahead because he previously paused it for review.
- Brand kit v1 designed 2026-12-22 at Omowilly's request before prototyping: `brand/Rocketa-Brand-Kit.html` and `brand/rocketa-design-tokens.json`. Identity: Frame 80 logo, Rocketa Navy #01204F, Rocket Sky #1687E8, Request Orange #FF7A1A, Sora display + Inter body, English/Yoruba voice, light/dark/system themes, Oye wallpapers, card designs, imagery and accessibility rules.
- Brand kit v1 was judged too simple/basic by Omowilly on 2026-12-22. Brand kit v2 created at `brand/Rocketa-Brand-Kit-v2.html`: premium hero, logo system/construction, colour and gradient system, typography scale, Yoruba typography, iconography/motion, light/dark app experience, app icons/splash, card suite, merchant QR poster/campaign, voice/language table, accessibility and trust rules. Prototype still awaits brand kit approval.
- Brand kit v2 approved by Omowilly on 2026-12-22; clickable prototype built at `prototype/Rocketa-Prototype.html` with all 52 screens indexed, demo balance that updates, send/request/PIN flows, voice commands and audio receipts via speech synthesis, light/dark themes, wallpapers, English/Yoruba toggle, cards, savings/ajo, merchants/agents, security and native states. JS syntax checked. Next: his prototype review, then test APK packaging.
- Omowilly emphasized on 2026-12-22 that Rocketa is a mobile app. Mobile-only prototype presentation created at `prototype/Rocketa-Mobile-App-Prototype.html` (full-screen phone app, no desktop side panel); the indexed version remains for screen-by-screen review. Final deliverable path remains test APK after prototype approval.
- On 2026-12-22 Omowilly reported typed text was not visible in prototype inputs and the app felt too childish, especially icons. Fixed both prototype files: explicit input/placeholder/caret colours for light and dark themes, 16px input text, clearer signup placeholders, emoji icons replaced with restrained line SVG icons, and a more mature premium bank refinement (quieter cards, smaller radii, muted action tiles, refined navy hero/nav). Awaiting his retest before APK.
- Omowilly screenshot on 2026-12-22 showed PIN keypad numbers and back arrow invisible. Fixed explicit button/keypad/back/chip/nav text colours in light and dark themes and Sora font fallbacks in both prototype files; awaiting retest.
- Omowilly feedback 2026-12-22: wrong PIN must not open the app; profile/settings/support/rewards, activity, statements, requests and card need proper icons/avatars; profile picture add/edit required; card should carry logo, chip/QR/contactless details; icon choice was poor. Fixed in both prototypes: PIN validation (demo 1234 or PIN set at signup, incorrect PIN error/shake and no entry, fingerprint no longer bypasses in demo), professional line-icon system across menus, profile photo upload + edit profile screen, premium circular avatars, statement/file icons, and card logo/chip/contactless/QR treatment. Awaiting retest.
- Omowilly directed on 2026-12-22 to use Google Fonts Icons (Material Symbols) and fix currency accounts so Dollar/Pounds accounts are clickable/switchable. Implemented Material Symbols Rounded across icon system/actions/nav, and NGN/USD/GBP account switching on Home hero and Currency wallets screen with selected state, dynamic balance label/symbol/audio and add-money to selected wallet. Awaiting retest.
- Material Symbols font ligatures rendered as text in Omowilly's panel and broke the UI on 2026-12-22. Reverted to embedded inline SVG icons (Material-style line icons, no webfont dependency), cleaned bottom navigation markup, kept currency switching. Awaiting retest.
- Omowilly directed on 2026-12-22 to study OPay's app density and reduce Rocketa text size. Researched OPay home pattern (compact greeting, balance card with Add Money/history, To OPay/To Bank/Withdraw quick actions, 4-column services grid, banner, bottom nav) and applied an OPay-density compact refinement in Rocketa navy identity: smaller type scale, compact cards/rows/nav, white bottom navigation, services grid (airtime/data/electricity/TV/savings/ajo/merchants/more), banner and compact recent activity. Awaiting retest.
- Omowilly feedback 2026-12-22: balance accounts should swipe/scroll Naira -> USD -> Pounds instead of showing all three, and audio should be a small discreet button beside the item, not a big noticeable button on pages. Implemented swipeable account carousel with dots, small speaker/eye icon buttons beside balance, Add Money for selected currency, and discreet inline audio buttons elsewhere. Awaiting retest.
- Omowilly noted sign-in password was pre-filled; removed pre-filled password so the user types it themselves, with placeholder only. He also said swipe/audio version still needs adjustment (specifics pending).
- Omowilly said balance swipe still was not worked on at the top and sign-in must validate email/password correspondence before PIN. Rebuilt Home cleanly with one-account-at-a-time swipe carousel (NGN/USD/GBP, dots, small audio/eye) and real prototype auth: signup stores name/phone/email/password/PIN; sign-in rejects wrong email/password with error and only correct credentials proceed to PIN; demo account omowilly@rocketa.app / rocketa123 shown for testing, fields empty. Awaiting retest.
- Omowilly confirmed on 2026-12-22 that balance swipe and sign-in validation work. Next decision: continue screen-by-screen fixes or approve prototype for test APK packaging.
- Continued next-screen fixes 2026-12-22: Send (To Rocketa/To Bank/Scan, recent/saved), amount validation incl. insufficient selected-currency balance, review balance-after + small listen, Request search/pending + validation + small voice-note, Activity in/out summary + All/In/Out filters + statement shortcut, Add Money methods with icons + validation, Bills services grid + validation. Awaiting Omowilly review of these screens.
- Omowilly feedback 2026-12-22: Send needs add/record new contacts, Rocketa users, other-bank typing, QR codes were template/not correct, fee row unnecessary, still basic overall. Implemented Send tabs (To Rocketa / To Bank / Scan QR), add-contact form saving into contacts, other-bank form with bank list + 10-digit account validation + account-name verification, saved bank beneficiaries, camera-style scan frame, real scannable QR image for payment link and card QR, removed fee row from review. Awaiting retest; more depth still wanted.
- Omowilly confirmed To Bank part works; My QR code external image was not showing. Generated a real QR PNG locally for https://rocketa.app/pay/omowilly (`brand/rocketa-pay-qr.png`), visually checked it, and embedded it as data URI in My QR and card QR so it shows offline/in panel. Next: move to next screens.
- Omowilly confirmed QR shows. Continued next screens: Profile (photo, QR, edit, account, KYC, beneficiaries, appearance, language, security, notifications, settings, rewards, support), Oye merchants with categories, Agents/POS, Student payments, Support. Awaiting review.
- Omowilly could not click Profile/Agents/Support and asked Muse to check everything. Automated render test found Profile bug: S.name undefined (should be displayName) and loadPhoto vs setPhoto. Fixed both; all 56 views now render in test, including home/profile/agents/support/merchants/student/card/activity/send/request/bills/savings/settings/security/appearance/language/paylink/qr/newContact.
- Omowilly confirmed Profile opens; directed screen-by-screen editing where written rules must actually affect behaviour, e.g. KYC Tier 2 cannot send/receive more than ₦500,000. Implemented enforced limits: Tier 1 ₦50k, Tier 2 ₦500k send/receive + ₦5m max balance, Tier 3 ₦5m send; daily sent/received tracking, remaining today, upgrade/reset in KYC screen, enforcement in Send/Bills/Add Money. Automated test: 600k blocked, 400k allowed, all views render.
- Screen-by-screen 2 Card: freeze blocks card payments, online/ATM switches block those payment types, daily card limit editable and enforced with spent/remaining today, insufficient balance blocked. Tested frozen/online-off/over-limit blocked and normal payment deducted.
- Omowilly: even though demo, do not write instructions/demo explanations on screens. Removed demo/simulated/enforced/try-this copy and demo account hint from app screens; clean bank copy only. Test credentials stay in chat, not on screen.
- Screen-by-screen 3 Savings/Ajo: pot target enforced, withdraw cannot exceed pot, locked savings cannot withdraw until 31 Jan 2027, ajo weekly contribution paid once only. Tested.
- Omowilly supplied Rocketa Home target screenshot (saved reference-screens/Rocketa-Home-Target.png): navy hero with profile/Level 3/bell, GBP/USD/NGN flags, large balance with eye, three white circle actions (+, send, convert), heart notch, geometric background, Recent Transactions with avatar stack, navy transaction card with white arrow circles/dates/multi-currency amounts, navy bottom nav with raised home circle. Home rebuilt to match while keeping swipe balance, hide/show, small audio, request/bills/savings/merchants below.
- Omowilly supplied Rectangle 89 background and directed all pages use it; saved brand/rocketa-background.png and embedded as cover background on every screen. He said Home still not matching, so Home refined closer: larger navy hero/balance/actions, profile photo, removed extra services card below transactions so Home ends with Recent Transactions like screenshot.
- Omowilly: Home screenshot must be live, not just circles/picture; bottom buttons same as screenshot. Made every Home element clickable (profile, bell, flags/currency, balance eye/audio/swipe, + Add, Send, Convert circles, heart/avatar stack to Request, each transaction to its detail with send-again/receipt), bottom nav icons-only navy with raised active circle like screenshot.
- Home screenshot feedback: flag emoji showed as white circles, eye icon wrong, interface not nice. Replaced flag emoji with embedded SVG UK/US/Nigeria flags (no emoji dependency), fixed visibility-off eye icon, added hero/action/transaction shadows and spacing polish.
