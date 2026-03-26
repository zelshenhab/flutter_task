# 📱 Premium Subscription App (Flutter)

A Flutter app with onboarding, paywall, and main content screen — built as a test assignment.

---

## 🚀 Features

- **Onboarding** — 2 animated screens with page indicators and skip option
- **Paywall** — Monthly & Yearly subscription plans with animated selection
- **Purchase simulation** — Loading state + success dialog (no real billing)
- **Main Screen** — Premium content feed + profile tab
- **State persistence** — Uses `SharedPreferences` to save subscription status
- **Smart routing** — On app launch, routes directly to the correct screen based on saved state

---

## 🗂 Project Structure

```
lib/
├── main.dart                    # Entry point + routing logic
├── theme/
│   └── app_theme.dart           # Colors, typography, button styles
├── models/
│   └── subscription_model.dart  # Subscription data model + plan definitions
├── services/
│   └── subscription_service.dart # SharedPreferences read/write logic
└── screens/
    ├── onboarding_screen.dart    # 2-page onboarding with PageView
    ├── paywall_screen.dart       # Plan selection + purchase simulation
    └── main_screen.dart         # Home feed + profile tab
```

---

## 🏗 Architecture

**Pattern:** Feature-first structure with simple service layer

- `SubscriptionService` — single source of truth for all persistence (SharedPreferences)
- `main.dart` — reads state on startup and decides which screen to show (no Navigator 2.0 complexity needed for this scope)
- Screens are stateful widgets with local UI state; no state management library used intentionally to keep it minimal and clear
- Models are pure Dart data classes (immutable, `const` constructors)

---

## 📱 App Flow

```
Cold start
    ├── has_subscription = true  →  MainScreen
    ├── onboarding_done = true   →  PaywallScreen
    └── fresh install            →  OnboardingScreen
                                        ↓
                                   PaywallScreen
                                        ↓ (purchase)
                                   MainScreen
```

---

## 🛠 Tech Stack

| Area | Choice |
|------|--------|
| Framework | Flutter 3.x |
| State | `setState` (local) |
| Persistence | `shared_preferences ^2.2.2` |
| Page indicator | `smooth_page_indicator ^1.1.0` |

---

## ▶️ Running the App

```bash
flutter pub get
flutter run
```

---

## 🔧 What I'd Improve With More Time

1. **State Management** — Introduce `Riverpod` or `BLoC` for cleaner separation as the app scales
2. **Real IAP integration** — `in_app_purchase` plugin with receipt validation
3. **Animations** — `flutter_animate` for richer micro-interactions and entrance animations
4. **Localization** — `flutter_localizations` + ARB files for i18n
5. **Testing** — Unit tests for `SubscriptionService`, widget tests for screens
6. **Error handling** — Proper error states for network/purchase failures
7. **Paywall A/B testing** — Different layouts/pricing to optimize conversion
8. **Deep linking** — Handle restore purchases and re-subscribe flows

---

## 🤖 AI Usage in Development

Used AI (Claude) throughout development for:
- **Boilerplate generation** — Theme setup, model classes, service layer scaffold
- **UI code** — Animated plan cards, gradient containers, feature list
- **Logic review** — Navigation flow, SharedPreferences key management
- **Refactoring** — Extracting widgets, const constructors, cleaner state flow