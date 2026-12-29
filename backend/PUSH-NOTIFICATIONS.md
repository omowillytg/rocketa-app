# Rocketa push notifications

## What works in v2.4
- App open: polls Supabase every 5 seconds, balance/transactions update live, in-app banner + bell badge + Notifications list + sound.
- App minimized but process alive: Android system notification via native bridge (RocketaNative.notify), POST_NOTIFICATIONS permission requested on Home, tap opens Rocketa.
- App fully closed / killed: true push is NOT yet possible. Android requires Firebase Cloud Messaging (FCM); a WebView alone cannot receive closed-app push. This is not faked.

## To enable true closed-app push (FCM)
1. Create a Firebase project (free) for package app.rocketa.test, download google-services.json.
2. Add Firebase Messaging SDK to the Android project + a FirebaseMessagingService that shows the notification and opens MainActivity.
3. App registers its FCM token and saves it to Supabase (new table device_tokens: user_id, token, platform).
4. Server side: Supabase Edge Function / database webhook on transactions insert (kind=send) sends FCM HTTP v1 message to receiver's tokens using a Firebase service-account key stored as a Supabase secret (never in the app).
5. Test: kill app, send money from another account, notification arrives; tap opens app to PIN/home.
