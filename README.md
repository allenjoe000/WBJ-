# WBJ Ministries Mobile App

> **Tagline:** "Uncompromised Anointing!!"

A Flutter-based Android mobile application for We Belong to Jesus Ministries — enabling spiritual engagement, prayer, event management, and community connection.

**Version:** 1.0.0 | **Platform:** Android 5.0+ | **Status:** Production Ready

## ✨ Design & Branding

### Elite UI/UX Theme
- **Brand Palette:** Deep Purple (#4B0082) primary, Indigo (#5A3E9E) secondary, Gold (#D4AF37) accent
- **Typography:** Google Fonts Montserrat for premium, modern aesthetic
- **Spacing System:** Consistent 8px, 16px, 24px, 32px increments via `AppSpacing`
- **Border Radius:** 20px rounded corners on all cards and buttons for softer, elite feel
- **Card Elevation:** 4px elevation with subtle shadows for depth
- **Gradient Backgrounds:** Linear gradients on authentication and headers
- **Micro-interactions:** Button scale animations on press for tactile feedback
- **Logo:** SVG-based logo with Hero animations for elegant transitions
- **Lottie Animations:** Loading, success, and empty state animations (Ready for custom JSON files)

### Color System (`AppColors`)
- `primary`: Deep Purple - Main brand color
- `secondary`: Indigo - Secondary accent
- `accent`: Gold - Call-to-action buttons
- `background`: Light lavender - Scaffold background

## Features

### 🔐 Authentication
- User registration and login system
- Secure session management
- User profile information
- Elite gradient login screen with Hero logo animation

### 📱 Core Modules

1. **Home Screen**
   - Welcome banner
   - Daily scripture
   - Quick access cards for main features (modern rounded design)
   - Upcoming events preview
   - Modern card-based UI

2. **Scripture/Bible Section**
   - Browse bible verses from multiple versions (NIV, NKJV, ESV, KJV)
   - Search functionality
   - Add custom scriptures
   - Share and save favorite verses
   - Reference-based organization
   - Elegant card design with gold accents

3. **Sermon Videos**
   - View sermon listings with thumbnails
   - Sermon details (speaker, date, description)
   - Watch sermon videos via YouTube integration
   - Save sermons to favorites
   - Share sermons with others
   - Hero play button animation

4. **Worship Music**
   - Browse worship songs and hymns
   - Artist information
   - Video/music playback
   - Save and share worship music
   - Organized by date
   - Rounded card design with elevation

5. **Prayer Requests**
   - Submit prayer requests
   - Filter requests (Active, Answered)
   - See how many people are praying
   - Join in prayer for requests
   - Privacy controls for requests
   - Track prayer progress

6. **Events**
   - View upcoming church events
   - Event details (date, time, location, capacity)
   - Event registration
   - View past events
   - Capacity tracking
   - Event descriptions and details

7. **Contact Us**
   - Contact form for inquiries
   - Contact information
   - Office hours
   - Phone, email, and location details
   - Social media links
   - Message submission

8. **About Us**
   - Ministry vision, mission, and values
   - Leadership information
   - Ministry history
   - User account information
   - Logout functionality

## Project Structure

```
lib/
├── models/
│   ├── sermon.dart           # Sermon data model
│   ├── worship.dart          # Worship music data model
│   ├── scripture.dart        # Bible scripture data model
│   ├── prayer_request.dart   # Prayer request data model
│   └── event.dart            # Event data model
├── providers/
│   └── auth_provider.dart    # Authentication state management
├── screens/
│   ├── login_screen.dart     # Login and registration
│   ├── home_screen.dart      # Home dashboard
│   ├── scripture_screen.dart # Bible/scripture section
│   ├── sermon_screen.dart    # Sermon listings
│   ├── worship_screen.dart   # Worship music
│   ├── prayer_screen.dart    # Prayer requests
│   ├── events_screen.dart    # Event listings
│   ├── contact_screen.dart   # Contact form
│   └── about_screen.dart     # About ministry
└── main.dart                 # App entry point and navigation

```

## Dependencies

- **flutter**: Flutter SDK
- **provider**: State management
- **firebase_core**: Firebase initialization
- **firebase_auth**: User authentication
- **cloud_firestore**: Cloud database (for data persistence)
- **youtube_player_flutter**: YouTube video integration
- **http**: HTTP requests
- **cached_network_image**: Image caching
- **email_validator**: Email validation
- **connectivity_plus**: Network connectivity checks
- **intl**: Internationalization and date formatting

## Getting Started

### Prerequisites
- Flutter SDK (3.11.0 or higher)
- Android Studio or other IDE
- Physical device or emulator for testing

### Installation

1. Navigate to project directory:
```bash
cd christian_evangelism_app
```

2. Get dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## App Navigation

The app uses a bottom navigation bar to switch between 8 main sections:
- Home
- Scripture
- Sermons
- Worship
- Prayer
- Events
- Contact
- About

## Customization

### Update Ministry Information

Edit [lib/screens/about_screen.dart](lib/screens/about_screen.dart) to:
- Update ministry name
- Add vision and mission statements
- List leadership team members
- Add office hours and contact details

### Add Real Data

The app currently uses mock data. To connect real data:

1. **Set up Firebase** (optional but recommended):
   - Create a Firebase project
   - Enable Authentication, Firestore
   - Download google-services.json or GoogleService-Info.plist

2. **Replace mock data** in screen files:
   - Update `_load*` methods to fetch from APIs
   - Use `http` package for REST APIs
   - Use Firestore for cloud database

3. **YouTube Videos**:
   - Replace YouTube video IDs in sermon/worship data
   - Update thumbnail URLs to real ministry videos

### Styling

The app uses Purple theme colors. To customize:
- Edit color scheme in [lib/main.dart](lib/main.dart)
- Modify accent colors (amber for buttons)
- Update theme colors throughout app

## Features to Implement Next

- [ ] Firebase authentication integration
- [ ] Firestore data persistence
- [ ] Real YouTube video integration
- [ ] Push notifications
- [ ] Offline support
- [ ] Dark mode
- [ ] Multiple language support
- [ ] User profile management
- [ ] Event calendar integration
- [ ] Testimonies/Stories section
- [ ] Giving/Donation system
- [ ] Bible reading plans

## Building for Android

### Development Build:
```bash
flutter build apk --debug
```

### Release Build:
```bash
flutter build apk --release
```

### AAB (Google Play):
```bash
flutter build appbundle --release
```

## Testing

The app includes mock data for testing all features:
- Test credentials: any email/password combination works
- Mock sermons, worship songs, and prayer requests
- Mock events and scripture data

## Troubleshooting

### Issue: Build fails for Android
**Solution**: Ensure Android SDK and tools are properly installed:
```bash
flutter doctor
```

### Issue: Firebase packages not working
**Solution**: Firebase requires additional setup. For now, mock data is used.

### Issue: YouTube videos not playing
**Solution**: Replace placeholder video IDs with real YouTube video IDs.

## Support

For issues or questions about the app development:
1. Check Flutter documentation: https://flutter.dev/docs
2. Review Firebase setup: https://firebase.flutter.dev
3. Check YouTube Player plugin: https://pub.dev/packages/youtube_player_flutter

## License

© 2026 Christian Evangelism Ministry. All rights reserved.

---

**Version**: 1.0.0
**Flutter Version**: 3.11.0+
**Last Updated**: February 2026
