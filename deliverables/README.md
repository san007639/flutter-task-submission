# Rose Match delivery

## Included

- `app-release.apk` — Android release package (SHA-256: `82A50E37B8680DB0C618CEABA55E5DEE4F6FF7A2A18AC4F7376137246B8B52CD`).
- Complete Flutter source under `lib/`.

## Implemented experience

- API-powered Home card deck with deterministic derived profile details.
- Loading, error/retry, pull-to-refresh, swipe/pass/like interaction, and profile detail scrolling.
- Compliment composer/ideas flow, chat, notifications, Date Now, Admirers, and Events navigation/UI.

## Build

From the project root:

```powershell
flutter pub get
flutter build apk --release
```

The build output is `build/app/outputs/flutter-apk/app-release.apk`.

## GitHub publish

Git could not be initialized by this environment because its configured Git template directory is permission-restricted. Run the following from a normal developer terminal after creating an empty GitHub repository:

```powershell
git init
git add .
git commit -m "Implement Rose Match home-screen replica"
git branch -M main
git remote add origin https://github.com/YOUR_ACCOUNT/YOUR_REPOSITORY.git
git push -u origin main
```

## Remaining external deliverable

A screen-recording demo needs an Android emulator or physical device; no device session is available in this workspace.
