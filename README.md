# SubhaDinam (శుభదినం) – Personalized Telugu Calendar & Panchangam

**SubhaDinam (శుభదినం)** is an offline-first Flutter mobile application that combines a traditional Telugu festival and holiday calendar with instant, personalized **Tarabalam** and **Chandrabalam** insights based on a user's **Name (Nama Nakshatra), Date of Birth, or Rashi**.

---

## ✨ Key Features

- **Zero-Friction Name Onboarding:** Enter any English or Telugu name to automatically detect the corresponding *Nama Nakshatra* and *Rashi* using the traditional 108-pada Telugu *Akshara* mapping.
- **Personalized Color-Coded Calendar Grid:** Every date is automatically highlighted in **Emerald Green** (Auspicious), **Amber** (Neutral), or **Coral Red** (Avoid / Chandrashtama) tailored to the selected profile.
- **Multi-Profile Family Switcher:** Add and switch between family members (self, spouse, parents, children) to check individual lucky days.
- **Purpose-Based Muhurtham Filters:** Filter auspicious dates for **Vehicle / House**, **Travel**, or **Gold / Business**.
- **Complete Telugu Panchangam & Holidays:** Daily Tithi, Nakshatra, Rahu Kalam, Yamagandam, Abhijit Muhurtham, Ekadashi, Pournami, Amavasya, and Andhra Pradesh & Telangana public holidays.
- **Automatic Multi-Year Rollover:** Pre-bundled with 5 years of offline data (`2026–2030`), dynamic leap-year grid generation, and silent background JSON syncing for future years.
- **One-Tap WhatsApp Share & AdMob Ready:** Share daily Panchangam cards on WhatsApp and monetize seamlessly with Google AdMob.

---

## 📁 Project Structure

```text
subhadinam-telugu-calendar/
├── assets/
│   └── panchangam_2026_2030.json   # Pre-bundled 5-year offline Panchangam & holidays
├── lib/
│   ├── subhadinam_engine.dart      # Name-to-Nakshatra mapping & Tarabalam/Chandrabalam logic
│   └── calendar_home_screen.dart   # Dynamic calendar UI, profile switcher, & AdMob banner
├── privacy-policy.md               # Play Store–compliant Privacy Policy (GitHub Pages ready)
└── README.md                       # Project documentation
```

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>=3.10.0`)
- Android Studio / VS Code with Android SDK

### Installation & Setup
1. **Clone the repository:**
   ```bash
   git clone https://github.com/<your-username>/subhadinam-telugu-calendar.git
   cd subhadinam-telugu-calendar
   ```
2. **Add dependencies to `pubspec.yaml`:**
   ```yaml
   dependencies:
     flutter:
       sdk: flutter
     google_mobile_ads: ^5.1.0
     shared_preferences: ^2.3.2
     share_plus: ^10.0.2
     http: ^1.2.2

   flutter:
     uses-material-design: true
     assets:
       - assets/panchangam_2026_2030.json
   ```
3. **Install packages & run:**
   ```bash
   flutter pub get
   flutter run
   ```

---

## ⚙️ Configuration Before Play Store Release

1. **Google AdMob:**
   - Replace the test banner unit ID (`ca-app-pub-3940256099942544/6300978111`) in `lib/calendar_home_screen.dart` with your live AdMob Banner Unit ID.
   - Add your `com.google.android.gms.ads.APPLICATION_ID` meta-data tag inside `android/app/src/main/AndroidManifest.xml`.
2. **Yearly OTA Panchangam Updates:**
   - Update `_remoteUrl` in `PanchangamRepository` to point to your raw GitHub JSON URL so installed apps silently fetch future years (`2031+`) without requiring an APK update.
3. **Privacy Policy:**
   - Enable **GitHub Pages** on this repository (`Settings > Pages > main / root`) and submit `https://<your-username>.github.io/subhadinam-telugu-calendar/privacy-policy` in the Google Play Console.

---

## 📄 License
This project is open-source and available for personal and commercial app releases.
