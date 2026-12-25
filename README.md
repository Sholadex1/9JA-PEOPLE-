# 9JA PEOPLE — Flutter starter prototype

**Tagline:** Connecting Nigerians Worldwide  
**Brand:** Gold and white

This is a starter UI prototype for the 9JA PEOPLE app. It includes:
- Home, Discover, Messages, and Profile tabs
- Search field and sample member cards
- Add-social-link dialog
- Sample chat screen
- Premium-services screen
- Registration/login screen (prototype only)

## Important
This is **not yet a production app**. The current sign-in, profile data, discovery results, and messages are demo/local UI only. No user data is uploaded or stored online.

## Requirements
- Flutter SDK (current stable)
- Android Studio or VS Code with Flutter extension

## Run
1. Install Flutter and Android Studio.
2. Extract this ZIP.
3. Open a terminal in this folder.
4. Run `flutter create .` if platform folders are not present.
5. Run `flutter pub get`.
6. Run `flutter run`.

## Next development stage
Connect Supabase for secure authentication, profile storage, social-link management, messaging, reporting/blocking, and admin tools. Configure database access policies before making profiles searchable. Users must opt in to public directory visibility and control which links are shown.

## Product decisions already confirmed
- App name: 9JA PEOPLE
- Tagline: Connecting Nigerians Worldwide
- Audience: Nigerians worldwide
- Brand colours: gold and white
- Free registration and basic use
- Paid premium features
- Private one-to-one messaging
- Target scale: 1 million+ registered members (requires production infrastructure, monitoring, and load testing)
