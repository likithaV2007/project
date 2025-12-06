# BloomTime - Period Guidance & Tracking App
## Product Design Document

### 🎯 Product Vision
A safe, gentle, educational, and autism-friendly app that helps young girls understand, track, and manage their menstrual cycles with privacy, predictability, and visual guidance.

### 👥 Target Users
- **New Bloom Girls** (9-13, first-time menstruators)
- **Autistic Girls** (sensory sensitivities, may use AAC)
- **Caregivers/Parents** (monitoring and support)
- **Clinicians/Therapists** (professional guidance)

### 🏗️ Current MVP Implementation

#### ✅ Completed Features
1. **Autism-Friendly UI**
   - Calm color palette (sage green, lavender, soft pastels)
   - Large touch targets (56px minimum)
   - Clear visual hierarchy
   - Consistent navigation patterns

2. **Privacy-First Design**
   - Local SQLite database storage
   - No cloud sync by default
   - No analytics or tracking
   - Secure onboarding flow

3. **Core Period Tracking**
   - Visual calendar with color-coded flow indicators
   - Icon-based logging (flow, pain, mood)
   - Simple entry dialog with large buttons
   - Date-based entry management

4. **Accessibility Features**
   - Large text (1.2x scale factor)
   - High contrast colors
   - Clear visual feedback
   - Predictable interaction patterns

#### 🔧 Technical Architecture
```
lib/
├── main.dart                 # App entry point
├── theme/
│   └── app_theme.dart       # Autism-friendly theme
├── models/
│   └── period_entry.dart    # Data models
├── services/
│   └── database_service.dart # Local storage
├── screens/
│   ├── onboarding_screen.dart
│   └── home_screen.dart
└── widgets/
    ├── flow_indicator.dart
    └── period_entry_dialog.dart
```

### 🚀 Next Phase Implementation Plan

#### Phase 2: Enhanced Accessibility & Education
1. **Text-to-Speech Integration**
   ```dart
   // Add to existing widgets
   class AccessibleText extends StatelessWidget {
     final String text;
     final bool enableTTS;
     
     // Implementation with flutter_tts
   }
   ```

2. **Educational Content System**
   - Social stories with visual guides
   - Video player with captions
   - Progressive disclosure of information

3. **Customizable Themes**
   - High contrast mode
   - Reduced motion settings
   - Font size adjustments

#### Phase 3: Advanced Features
1. **Caregiver Dashboard**
   - View-only access with permission
   - Export functionality (PDF/ZIP)
   - Progress tracking

2. **Gentle Notifications**
   - Predictable reminder system
   - Visual countdown timers
   - Customizable alert preferences

3. **Media Support** (Privacy-focused)
   - Educational video library
   - Safe photo documentation
   - Automatic EXIF removal

### 📊 Data Models

#### PeriodEntry
```dart
class PeriodEntry {
  final int? id;
  final DateTime date;
  final FlowLevel flow;      // none, light, medium, heavy
  final PainLevel pain;      // none, mild, medium, severe  
  final MoodLevel mood;      // happy, neutral, sad, angry
  final String? notes;
  final DateTime createdAt;
}
```

### 🎨 Design System

#### Color Palette
- **Primary**: Sage Green (#8FBC8F) - Calming, natural
- **Secondary**: Lavender (#E6E6FA) - Soft, comforting
- **Background**: Ghost White (#F8F8FF) - Clean, minimal
- **Flow Indicators**: 
  - Light: #FFB6C1 (Light Pink)
  - Medium: #FF69B4 (Hot Pink)  
  - Heavy: #DC143C (Crimson)

#### Typography
- **Large text** (18px+ body text)
- **High line height** (1.4-1.5)
- **Clear hierarchy** with consistent sizing
- **Sans-serif fonts** for readability

#### Interaction Design
- **Large touch targets** (minimum 56px)
- **Clear visual feedback** on interactions
- **Predictable navigation** patterns
- **Minimal animations** to reduce sensory overload

### 🔒 Privacy & Security Features

#### Current Implementation
- **Local-only storage** with SQLite
- **No cloud sync** by default
- **No analytics** or user tracking
- **Secure onboarding** with age verification

#### Planned Enhancements
- **Encryption** for sensitive data
- **Biometric locks** for app access
- **Data export** with explicit consent
- **Guardian permissions** system

### ♿ Accessibility Compliance

#### WCAG 2.1 AA Features
- **Color contrast** ratios meet standards
- **Text scaling** support (up to 200%)
- **Touch target** minimum 44px (we use 56px)
- **Clear focus** indicators
- **Semantic markup** for screen readers

#### Autism-Specific Features
- **Predictable layouts** and navigation
- **Reduced sensory overload** with calm colors
- **Visual schedules** and clear expectations
- **Optional audio** narration
- **Customizable** sensory preferences

### 📱 User Flows

#### First-Time User Journey
1. **Welcome Screen** - Gentle introduction
2. **Privacy Explanation** - Clear data handling
3. **Feature Overview** - Simple capability preview
4. **Calendar View** - Main tracking interface
5. **First Entry** - Guided tracking experience

#### Daily Usage Pattern
1. **Open App** - Familiar home screen
2. **View Calendar** - Quick status overview
3. **Add Entry** - Simple icon-based logging
4. **Review Data** - Visual progress tracking

### 🧪 Testing Strategy

#### Accessibility Testing
- **Screen reader** compatibility
- **Voice control** navigation
- **High contrast** mode validation
- **Motor impairment** simulation

#### User Testing with Target Audience
- **Autism community** feedback sessions
- **Parent/caregiver** usability studies
- **Clinical professional** review
- **Age-appropriate** content validation

### 📈 Success Metrics

#### User Engagement
- **Daily active usage** patterns
- **Entry completion** rates
- **Feature adoption** metrics
- **User retention** over time

#### Accessibility Impact
- **Task completion** success rates
- **Error frequency** reduction
- **User satisfaction** scores
- **Caregiver feedback** ratings

### 🔮 Future Roadmap

#### Short-term (3-6 months)
- Enhanced educational content
- Text-to-speech integration
- Caregiver dashboard
- Advanced accessibility options

#### Medium-term (6-12 months)
- Multi-language support
- AAC symbol integration
- Predictive cycle tracking
- Clinical report generation

#### Long-term (12+ months)
- AI-powered insights
- Telehealth integration
- Community features (moderated)
- Research participation options

### 💡 Key Design Principles

1. **Privacy First** - User data never leaves device without explicit consent
2. **Autism-Friendly** - Predictable, calm, sensory-appropriate design
3. **Age-Appropriate** - Content suitable for young users
4. **Inclusive** - Accessible to users with diverse needs
5. **Educational** - Gentle learning integrated with tracking
6. **Empowering** - Builds confidence and independence

This MVP provides a solid foundation for a privacy-focused, autism-friendly period tracking app that can grow with user needs while maintaining its core values of safety, accessibility, and empowerment.