# Smart Grocery - App Documentation

## Structure
- `lib/main.dart`: App entry, theming, navigation, localization delegates
- `lib/constants/routes.dart`: Route names
- `lib/models/`: Data models (user, product, order)
- `lib/services/`: App services (session, cart, favorites, mock_api)
- `lib/screens/`: UI screens (login, home, cart, profile, faq, chatbot, alerts)
- `lib/widgets/`: Reusable UI components (product_card, search_bar)
- `lib/l10n/`: Localization ARB files (`app_en.arb`, `app_te.arb`)
- `lib/docs/`: Documentation

## Services Overview
- Session: `UserSession` (in-memory + SharedPreferences), `SessionService` wrapper
- Cart: `CartService` (items, totals, persistence)
- Favorites: `FavoritesService` (favorite toggles, persistence)
- API: `ApiService` in `mock_api.dart` (products, search, categories, FAQ, Chatbot, Alerts)

## Screens & Navigation
- Splash ➜ Login/Main based on session
- Main (BottomNav): Home, Cart, Profile
- Additional routes: FAQ, Chatbot, Alerts (navigated via UI elements)

## Localization
- Dependencies: `flutter_localizations`, generated `AppLocalizations`
- ARB files: `lib/l10n/app_en.arb`, `lib/l10n/app_te.arb`
- MaterialApp: `supportedLocales` `[en, te]`, delegates registered
- Usage: `AppLocalizations.of(context)!.key`

## Testing Steps
1. Launch app (Android/Web/iOS optional)
2. Login with email/password, try Guest Login
3. Add/Remove/Update cart items; verify totals
4. Toggle favorites
5. Edit profile name/phone and verify persistence
6. Open FAQ, Chatbot, Alerts; confirm loading, retry, and data rendering
7. Switch device language (English/Telugu) and verify all strings update

## Known Limitations
- Mock API only; no backend persistence
- Address management and order history are placeholders
- Simple validation; no backend auth

## Future Enhancements
- Real backend integration (auth, products, orders)
- Payment & checkout
- Address book and order history screens
- Theming customization and dark mode

