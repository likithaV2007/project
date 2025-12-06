# BloomTime 🌸

A safe, gentle, autism-inclusive period tracking app designed specifically for young girls experiencing their first periods or who are on the autism spectrum.

## 🎯 Vision

BloomTime provides visual, voice, and sensory-friendly guidance to help young girls understand, track, and manage menstruation confidently. The app feels warm, trustworthy, and beautiful, using a red & white color theme to symbolize care, comfort, and clarity.

## ✨ Key Features

### 🔐 Authentication & Privacy
- Google Sign-In with Firebase Authentication
- Optional anonymous mode for complete privacy
- Guardian consent flow for minors
- Secure data deletion options

### 📅 Period Tracking
- One-tap "I Started" / "I Finished" buttons
- Visual calendar with red dots for period days
- Symptom tracking with icon-based scales
- Daily notes and photo attachments
- Smart cycle prediction

### 🧠 Autism-Friendly Design
- Predictable navigation and layout
- Low-motion mode toggle
- Symbol-based icons for emotions and symptoms
- Text-to-Speech (TTS) support
- Step-by-step visual checklists
- Social stories with images and voice narration

### 📚 Educational Content
- Clinician-reviewed educational library
- Short, captioned videos (30-90s)
- Illustrated infographics
- Step-by-step hygiene guides
- Printable resources

### 📸 Safe Media Tracking
- Photo upload with privacy guidelines
- Auto-remove EXIF metadata
- Clear "safe photo" guidelines
- No body photos policy

### 🎨 Theme & Accessibility
- Primary colors: Red (#E53935) and White (#FFFFFF)
- Rounded, approachable design
- WCAG 2.1 AA compliance
- Screen reader support
- Text scaling support
- Dark mode option

## 🛠 Tech Stack

- **Frontend**: Flutter
- **Backend**: Firebase (Auth, Firestore, Storage)
- **Authentication**: Google Sign-In, Anonymous mode
- **State Management**: Provider
- **Calendar**: table_calendar
- **Animations**: Lottie, flutter_animate
- **Accessibility**: flutter_tts, semantic widgets
- **Media**: image_picker

## 📱 Screens

1. **Onboarding** - Gentle introduction with animations
2. **Home** - Quick actions and cycle overview
3. **Calendar** - Period tracking with visual calendar
4. **Learn** - Educational content and social stories
5. **Media** - Safe photo tracking and notes
6. **Settings** - Accessibility and privacy controls

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.0+)
- Firebase project setup
- Android Studio / VS Code

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd bloomtime1
```

2. Install dependencies:
```bash
flutter pub get
```

3. Set up Firebase:
   - Create a Firebase project
   - Add Android/iOS apps
   - Download configuration files
   - Enable Authentication, Firestore, and Storage

4. Run the app:
```bash
flutter run
```

## 🏗 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user_model.dart
│   └── cycle_entry.dart
├── screens/                  # UI screens
│   ├── onboarding_screen.dart
│   ├── home_screen.dart
│   ├── calendar_screen.dart
│   ├── learn_screen.dart
│   ├── media_screen.dart
│   └── settings_screen.dart
├── widgets/                  # Reusable widgets
│   ├── autism_friendly_button.dart
│   └── period_calendar.dart
├── services/                 # Business logic
│   ├── auth_service.dart
│   ├── firebase_service.dart
│   └── tts_service.dart
└── utils/                    # Utilities
    └── app_theme.dart
```

## 🔒 Privacy & Safety

- **No ads or tracking** - Complete privacy focus
- **COPPA/GDPR compliant** - Guardian consent for minors
- **Local data option** - Anonymous mode available
- **Safe photo guidelines** - Clear instructions on appropriate photos
- **Emergency contacts** - Quick access to trusted adults
- **Data export** - Users control their data

## ♿ Accessibility Features

- **Text-to-Speech** - All content can be read aloud
- **Low motion mode** - Reduced animations for sensory sensitivity
- **High contrast** - Clear visual hierarchy
- **Large touch targets** - Easy interaction
- **Screen reader support** - Full semantic labeling
- **Predictable navigation** - Consistent layout patterns

## 🎯 Target Audience

- Young girls (ages 9-16) experiencing first periods
- Girls on the autism spectrum
- Parents and caregivers seeking supportive tools
- Healthcare providers working with young patients

## 🤝 Contributing

We welcome contributions that align with our mission of creating a safe, inclusive, and educational experience. Please ensure all contributions maintain our privacy-first and autism-friendly design principles.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support, please contact our team or refer to the in-app help section. Emergency contacts and healthcare provider resources are available within the app.

---

**Built with ❤️ for privacy, safety, and understanding.**
