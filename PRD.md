# Product Requirements Document (PRD)
## WBJ Ministries Mobile App

**Project Name:** WBJ Ministries  
**Version:** 1.0.0  
**Date:** February 19, 2026  
**Platform:** Android (v5.0+)  
**Status:** Development Complete (MVP)

---

## 1. Executive Summary

WBJ Ministries is a mobile application designed to enhance spiritual engagement and community connection for members and followers of We Belong to Jesus Ministries. The app provides a centralized platform for accessing sermons, worship content, scripture, prayer management, event information, and direct contact with the ministry leadership.

---

## 2. Product Vision

To create a digital sanctuary where believers can:
- Access shepherd-led sermons and worship at any time
- Deepen their faith journey through scripture exploration
- Submit and participate in collective prayer
- Stay informed on ministry events
- Connect directly with leadership and community

**Tagline:** "Uncompromised Anointing!!"

---

## 3. Goals & Objectives

### Business Goals
- Increase ministry engagement and reach beyond physical location
- Build a loyal digital community
- Enable prayer request management and ministry response
- Improve member communication and event attendance
- Establish ministry brand presence on mobile platforms

### User Goals
- Quick access to spiritual content (sermons, worship, scripture)
- Easy prayer request submission and tracking
- Event discovery and registration
- Direct communication with ministry
- Authentication for personalized experience

---

## 4. Target Audience

**Primary:**
- Active ministry members and regular attendees
- Young adults (18–40) seeking spiritual guidance
- Prayer warriors and intercessors
- Event-focused community members

**Secondary:**
- Potential new members/visitors
- Family and friends of existing members
- Geographic diaspora members unable to attend physically

**Geographic Focus:** Global (initial India-centric with YouTube/social media reach)

---

## 5. Key Features

### 5.1 Authentication & User Management
- Login/Registration flow
- User profile management
- Session persistence
- Basic user data storage (name, email)

### 5.2 Home Screen
- Welcome banner with app tagline ("Uncompromised Anointing!!")
- Daily scripture highlight
- Quick-access navigation cards (8 main sections)
- Upcoming events preview

### 5.3 Scripture Library
- Bible verse browsing
- Search functionality by book/verse
- Favorite/save scriptures
- Share scripture feature
- Reference storage

### 5.4 Sermons
- Sermon listing with speaker, date, description
- YouTube video integration (in-app playback ready)
- Current sermons:
  - "Faith Sustains" (YouTube ID: B2gm6UEJXLA)
  - "Bold Faith" (YouTube ID: e4WTZSkYbno)
- Save/share functionality

### 5.5 Worship Music
- Worship song/video listings
- YouTube integration
- Current songs: "Yehova Yireh" (YouTube ID: znVUUtIOHNY) + 4 others
- Share capability

### 5.6 Prayer Management
- Prayer request submission form
- View community prayer requests
- Track prayer status
- Public/private toggle
- Prayer user participation

### 5.7 Events
- Upcoming and past event listings
- Event details (date, location, capacity, registration status)
- Registration toggle
- Event filtering (upcoming/past)

### 5.8 Contact & Social Media
- Contact information display:
  - Email: wbjministries@gmail.com
  - Phone: +91 9042195967
  - Location: Chennai, India
- Social media integration (app-first with web fallback):
  - Facebook: https://www.facebook.com/share/1DLuCg1Xxw/?mibextid=wwXIfr
  - YouTube: https://www.youtube.com/@AlwynMoses-WBJMinistries
  - Instagram: https://www.instagram.com/webelong2jesus?igsh=MTY3ZWQzc2JmZWY3aw==
- Contact form submission
- One-click app/web opening for social links

### 5.9 About Ministries
- Ministry logo display (120x100 px)
- Organization name & version
- Vision statement
- Custom mission statement (We Belong to Jesus Ministries focus)
- Core values (Faith, Love, Integrity, Hope)
- Our story/history
- Leadership information:
  - Alwyn Moses D (Founder and Leader)
- Account information display
- Logout functionality

---

## 6. Technical Requirements

### 6.1 Technology Stack
- **Framework:** Flutter 3.11.0+
- **Language:** Dart
- **State Management:** Provider (^6.1.0)
- **HTTP Client:** http (^1.2.0)
- **URL Launcher:** url_launcher (^6.3.2)
- **Email Validation:** email_validator (^2.1.17)
- **Internationalization:** intl (for date/time)

### 6.2 Platform & Device
- **Target OS:** Android 5.0+ (API 21+)
- **Build:** Debug APK / Release AAB
- **Device compatibility:** Phones, tablets

### 6.3 Backend / Data
- **Authentication:** Mock (local state for MVP)
- **Data Storage:** Local (mock data; no Firebase in current build)
- **Networking:** HTTP-based (ready for REST integration)
- **Media Hosting:** YouTube (external)

### 6.4 Assets
- Logo: `assets/images/logo.jpeg`
- Icon: Default Flutter launcher icon

### 6.5 Permissions (Android)
- Internet access (for URL launching and potential HTTP calls)
- Browser/app launching via url_launcher

---

## 7. User Stories & Acceptance Criteria

### US1: User Authentication
**As** a ministry member,  
**I want** to log in with email and password,  
**So that** I have a personalized experience.

**Acceptance Criteria:**
- User can register with email and name
- User can login with credentials
- Invalid credentials show error message
- Logged-in user sees home screen
- Logout clears session

### US2: Access Sermons
**As** a believer,  
**I want** to view a list of sermons with speaker and date,  
**So that** I can choose and watch relevant messages.

**Acceptance Criteria:**
- Sermon list displays title, speaker, date, description
- Sermon cards show speaker name (Alwyn Moses D) and upload date
- At least 2 sermons visible (Faith Sustains, Bold Faith)
- Tap sermon shows details or triggers video play

### US3: Submit Prayer Request
**As** a community member,  
**I want** to submit a prayer request,  
**So that** the community can intercede for me.

**Acceptance Criteria:**
- Prayer form has fields: title, description, public/private toggle
- Submitted requests appear in community list (if public)
- Success message confirms submission
- Form resets after submission

### US4: Access Contact Information
**As** a user,  
**I want** to find ministry contact details,  
**So that** I can reach out or visit.

**Acceptance Criteria:**
- Contact screen displays phone, email, address
- Correct details shown:
  - Phone: +91 9042195967
  - Email: wbjministries@gmail.com
  - Location: Chennai, India
- Social media buttons open apps (or browser if app not installed)

### US5: View Leadership
**As** a new visitor,  
**I want** to learn about ministry leadership,  
**So that** I trust the organization.

**Acceptance Criteria:**
- About screen shows leadership info
- Alwyn Moses D displayed as "Founder and Leader"
- Mission and vision statements visible
- Logo displayed

---

## 8. Non-Functional Requirements

### 8.1 Performance
- App launches within 3 seconds
- Screen transitions smooth (60 FPS target)
- No memory leaks on extended use
- APK size < 200 MB

### 8.2 Security
- Passwords not hardcoded
- Sensitive data not logged
- HTTPS ready for backend integration
- No plaintext credentials in storage

### 8.3 Usability
- Minimum font size 12 sp for readability
- Color contrast compliant (WCAG AA)
- Intuitive navigation (bottom nav bar with 8 fixed items)
- Loading states and error messages clear

### 8.4 Compatibility
- Android 5.0+ support
- Screen sizes: phones (4.5"–6.7") and tablets
- Landscape and portrait orientations

### 8.5 Maintainability
- Clean code structure (screens, models, providers)
- Comments on complex logic
- Modular state management (Provider)
- Easy to extend for backend integration

---

## 9. Success Metrics

### Short-Term (MVP)
- ✅ App builds and runs without errors
- ✅ All 8 screens functional and navigable
- ✅ Social media buttons open apps/web
- ✅ Authentication flow works
- ✅ Contact info accurate

### Medium-Term (Post-Launch)
- User download count
- Daily / monthly active users
- Prayer request submission rate
- Event registration rate
- User feedback & rating (Play Store 4.5+)

### Long-Term (Year 1+)
- Community engagement growth
- Attendance correlation with event registrations
- Prayer response time / community maturity
- International user base (diaspora)
- Backend integration completion

---

## 10. Future Enhancements (Out of Scope - Current Release)

- Firebase authentication & real-time database
- Push notifications (event reminders, prayer updates)
- In-app video player (replace YouTube embeddings)
- Multimedia uploads (user testimonies, sermon clips)
- Live streaming support
- Multilingual UI (Tamil, English, etc.)
- iOS app support
- Web companion app
- Advanced analytics dashboard for admin
- Payment integration (offerings/donations)
- Volunteer management system

---

## 11. Build & Deployment

### Development Build
```bash
flutter build apk --debug
# Output: build/app/outputs/flutter-apk/app-debug.apk
```

### Release Build (Planned)
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
# For: Google Play Store upload
```

### Installation (Testing)
```bash
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

---

## 12. Project Structure

```
christian_evangelism_app/
├── lib/
│   ├── main.dart                 # App entry point, MultiProvider setup
│   ├── models/                   # Data models
│   │   ├── sermon.dart
│   │   ├── worship.dart
│   │   ├── scripture.dart
│   │   ├── prayer_request.dart
│   │   └── event.dart
│   ├── providers/                # State management
│   │   └── auth_provider.dart
│   └── screens/                  # UI screens
│       ├── login_screen.dart
│       ├── home_screen.dart
│       ├── scripture_screen.dart
│       ├── sermon_screen.dart
│       ├── worship_screen.dart
│       ├── prayer_screen.dart
│       ├── events_screen.dart
│       ├── contact_screen.dart
│       └── about_screen.dart
├── assets/
│   └── images/
│       └── logo.jpeg
├── android/                      # Android-specific configuration
├── pubspec.yaml                  # Dependencies & project metadata
└── README.md                     # Project documentation
```

---

## 13. Known Limitations & Assumptions

### Limitations
- Mock data only (no persistent backend)
- No video playback in-app (YouTube app/web required)
- Authentication is client-side (not production-ready)
- No metrics/analytics tracked
- Limited to Android platform (MVP scope)

### Assumptions
- Users have internet connectivity for YouTube/social links
- Ministry has YouTube channel with specified video IDs
- Social media apps are installed OR browser available
- Users speak English (no localization yet)
- Contact details remain static (will require app update if changed)

---

## 14. Approval & Sign-Off

| Role | Name | Date | Signature |
|------|------|------|-----------|
| Product Owner | Alwyn Moses D | 2026-02-19 | — |
| Development Lead | GitHub Copilot | 2026-02-19 | — |
| QA Lead | Joe Allen J | 2026-02-19 | — |

---

## 15. Document Version History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2026-02-19 | GitHub Copilot | Initial PRD creation post-MVP completion |

---

**End of Document**
