# 🌿 Veloura
### *Your Bangalore Mood Companion*

> A luxury mood-based lifestyle app for women — built with Flutter.

---

## ✨ What is Veloura?

Veloura is a personal lifestyle companion that helps you dress, plan, and feel your best — based on how you're feeling today. Pick your mood, get outfit inspiration, discover the best places in Bangalore to match your vibe, and take care of your wellness — all in one beautifully designed app.

---

## 📱 Features

### 🎭 6 Mood Cards
| Mood | Vibe | What You Get |
|---|---|---|
| 🌿 Relax | Parks & cafés | Soft outfits, peaceful spots |
| 🕯️ Romantic | Date spots | Glam looks, intimate venues |
| ✍️ Productive | Work & books | Sharp outfits, focus-friendly cafés |
| ⛰️ Adventure | Thrills & trails | Functional fits, outdoor spots |
| 🥂 Social | Friends & fun | Statement looks, buzzing hangouts |
| 🌙 No Mood | Just be | Cosy fits, wellness activities |

### 👗 Outfit Inspiration
- Fashion sketch illustrations for each mood
- Swipeable outfit cards (Look 01, 02, 03)
- Detailed styling descriptions
- Outfit popup appears before place suggestions

### 📍 Place Recommendations
- Curated Bangalore spots for each mood
- ⭐ Best Pick badges
- Star ratings & review counts
- Opening hours
- 🕊️ Quiet hours & 🔥 Peak hours (crowd info)
- 📍 Open in Google Maps directly

### ♡ Saved Places
- Heart any place to save it
- View all saved places in one sheet
- Quick Maps access from saved list

### ↗ Share Your Vibe
- Beautiful share card with mood, outfit & top places
- Upload your own outfit photo from gallery
- Native share to WhatsApp, Instagram & more

### 🌙 No Mood Wellness
- 🧘 Meditation — Breathing timer (inhale, hold, exhale)
- 🌀 Yoga — 4 calming poses guide
- 🚶 Walking Timer — Set duration with presets
- 📓 Journal — Gratitude, reflection & affirmations

### 🎨 Design
- **Fonts** — Cormorant Garamond (headings) + Jost (body)
- **Colours** — Mocha brown, Lilac blush, Warm cream
- **Theme** — Light & Dark mode toggle
- Luxury minimal aesthetic — thin borders, soft opacities
- Unique background colour per mood

---

## 🛠️ Built With

| Tool | Purpose |
|---|---|
| Flutter | App framework |
| Dart | Programming language |
| Google Fonts | Cormorant Garamond & Jost |
| URL Launcher | Opens Google Maps |
| Share Plus | Native sharing |
| Image Picker | Upload outfit photos |
| Cached Network Image | Image loading |
| Shared Preferences | Local data storage |

---

## 📂 Project Structure

```
veloura/
├── lib/
│   ├── main.dart              # App entry point
│   ├── theme.dart             # Colors & theme
│   ├── data.dart              # All mood, outfit & place data
│   ├── splash_screen.dart     # Splash screen
│   ├── login_screen.dart      # Login screen
│   ├── name_screen.dart       # Name entry screen
│   ├── home_screen.dart       # Home + outfit modal
│   └── places_screen.dart     # Places + wellness features
├── assets/
│   └── images/                # Outfit fashion illustrations
├── android/                   # Android config
└── pubspec.yaml               # Dependencies
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.29.3+)
- Android Studio
- VS Code with Flutter extension
- Android device with Developer Options enabled

### Installation

```bash
# Clone the repository
git clone https://github.com/heyitsireesha/Veloura.git

# Navigate to project
cd Veloura

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Wireless Debugging (Android)
1. Enable Developer Options on your phone
2. Turn on Wireless Debugging
3. Pair device: `adb pair <IP>:<port>`
4. Connect: `adb connect <IP>:<port>`
5. Run: `flutter run`

---

## 📍 Places Covered

All places are curated for **Bangalore, India** across neighbourhoods including:
- Indiranagar
- Koramangala
- JP Nagar
- Church Street
- Lavelle Road
- MG Road
- HSR Layout
- Marathahalli
- And more!

---

## 🗺️ Roadmap

- [ ] Google Maps embedded view
- [ ] Push notifications for mood reminders
- [ ] Mood history tracker
- [ ] More cities beyond Bangalore
- [ ] User profile & settings
- [ ] Adventure & No Mood outfit images

---

## 👩‍💻 Developer

Made with 💜 by **Ireesha**

---

## 📄 License

This project is private and not open for redistribution.

---

*Veloura — dress your mood, own your day.* 🌿

