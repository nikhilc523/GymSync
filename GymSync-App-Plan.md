# GymSync — Detailed App Plan & Technical Spec

**Tagline:** Tap. Sync. Lift.
**Platform:** iOS (Swift / SwiftUI), with future Android expansion
**Last Updated:** April 18, 2026


---

## 1. The Problem

Every gym-goer has experienced this: you walk up to a machine, someone is sitting on it scrolling their phone between sets. You awkwardly ask "how many sets left?" They say "two more." Now you wander around, keep glancing back, maybe miss your window. Or worse — you're both wearing headphones, eye contact is weird, and you just skip the exercise entirely.

People in gyms are isolated in their own worlds with earbuds and phones. Communication about equipment sharing is socially awkward and inefficient. There's no system — just hovering, guessing, and hoping.

---

## 2. The Solution

**GymSync** is an iOS app that lets two gym-goers pair their phones by bringing them close together (like Apple's NameDrop). Once paired, they can coordinate equipment usage in two modes:

**Mode 1 — Queue (Wait & Notify):** "I'm done, it's your turn."
Person A is using the machine. Person B taps phones with A. B goes off to do other exercises. When A finishes, they tap "Done" → B gets an instant push notification: "Bench Press is free — head over!"

**Mode 2 — Share / Alternate Sets:** "Let's work in together."
Both A and B share the machine. A does a set → taps "Set Done" → B gets notified "Your turn!" → B does a set → taps "Set Done" → A gets notified → repeat until both are finished.

---

## 3. User Flows (Step by Step)

### Flow A — Queue Mode

```
1. Person A is using Bench Press
2. Person B opens GymSync, holds phone near A's phone
3. Both phones show pairing animation (glow + haptic)
4. Connection established — both see each other's names
5. B selects "Queue" mode
6. B sees: "Alex is using Bench Press — 3 sets remaining"
7. B taps "Join Queue" → walks away to do other exercises
8. A continues workout, logging sets in the app
9. A finishes final set → taps "I'm Done"
10. B receives push notification: "Bench Press is free! Head over."
11. B also receives haptic buzz + lock screen notification
12. B walks over, taps "I'm Using It Now"
13. Session complete
```

### Flow B — Share / Alternate Sets Mode

```
1. Person A is using Squat Rack
2. Person B opens GymSync, holds phone near A's phone
3. Pairing animation plays on both devices
4. B selects "Share Machine" mode
5. Both enter their planned sets (e.g., A: 4 sets, B: 3 sets)
6. A is currently doing their set — B's screen shows:
   "Alex is on Set 2 of 4 — wait for notification"
7. A finishes set → taps "Set Done"
8. B gets instant notification: "Your turn on Squat Rack!"
9. B does their set → taps "Set Done"
10. A gets notified: "Your turn!"
11. This alternates back and forth
12. Each person's remaining sets count down
13. When one person finishes all sets:
    "You're all done! [Person] has 1 set remaining."
14. When both finish: "Session complete 🎉" with summary
```

### Flow C — QR Code Fallback (No Tap Required)

```
1. Person A scans QR code attached to equipment
2. A taps "I'm Using This" → enters planned sets
3. The equipment page shows a live status: "In Use by Alex — 3 sets left"
4. Person B scans same QR code on equipment
5. B sees the live status and taps "Join Queue" or "Request to Share"
6. A gets a notification: "Someone wants to work in — Accept / Decline"
7. If accepted → enters Share mode (Flow B)
8. If declined → B stays in queue (Flow A)
```

---

## 4. Screen-by-Screen Breakdown

### Screen 1 — Home
- App opens to a clean dark screen with a large pulsing "tap" icon
- Two options:
  - **"Tap to Connect"** — primary CTA with animated phone icon
  - **"Scan QR Code"** — secondary option, opens camera
- Bottom: subtle indicator showing if anyone nearby is using GymSync (via Bluetooth discovery)

### Screen 2 — Pairing Animation
- Full-screen takeover when two phones detect each other
- Glowing ring animation expanding from center (like NameDrop)
- Both users' names/avatars appear sliding in from opposite sides
- Haptic feedback: strong tap on connection
- Duration: ~2 seconds
- Auto-transitions to Mode Selection

### Screen 3 — Mode Selection
- Card-style selection between two modes:
  - **"Queue"** — icon: single person with arrow, subtitle: "Get notified when they're done"
  - **"Share Machine"** — icon: two people with sync arrows, subtitle: "Alternate sets together"
- Machine name displayed at top (entered by current user or from QR)
- Both users see this screen and must agree on mode

### Screen 4a — Queue Mode (Waiting Person's View)
- Machine name + icon at top
- Current user's name + avatar
- Progress ring showing sets completed / total
- Estimated wait time
- "You're #1 in queue" indicator
- Large notification preview: "We'll buzz you when it's free"
- Button: "Leave Queue"
- User can minimize app — notification will come via push

### Screen 4b — Queue Mode (Current User's View)
- Machine name at top
- Set counter: large tappable "Set Done" button
- After each set: rest timer with countdown
- Shows who's waiting: "Jordan is waiting for this machine"
- When finished: "Mark as Done" button
- On tap → sends notification to waiting person

### Screen 5a — Share Mode (Active Person's View)
- Machine name at top
- Large set counter: "Set 2 of 4"
- Prominent "SET DONE" button (full width, glowing accent)
- On tap → sends "your turn" to partner + starts their rest timer
- Shows partner's remaining sets count

### Screen 5b — Share Mode (Waiting Person's View)
- Machine name at top
- Shows: "Alex is doing Set 2 of 4"
- Animated "waiting" state with subtle pulse
- When notification arrives: full-screen takeover "YOUR TURN!"
- Haptic: double tap pattern
- "Start Set" button → timer begins for their set
- Shows own remaining sets

### Screen 6 — Session Summary
- Appears when all sets are done for both users
- Shows:
  - Total time spent
  - Sets completed by each person
  - Rest time vs active time
  - "Great workout!" message
- "Disconnect" button to end pairing
- Option to add this person as a gym buddy for future sessions

### Screen 7 — Profile / Settings
- Display name + avatar (can be anonymous: "Gym User #4821")
- Default rest timer duration
- Notification preferences (sound, haptic intensity)
- Privacy: toggle discoverable mode on/off
- Gym buddy list (previously paired people)

---

## 5. Technical Architecture

### 5.1 — Phone-to-Phone Pairing

**Critical finding from research: Apple does NOT support NFC peer-to-peer between two iPhones.** NFC on iOS only supports tag reading/writing and card emulation (Apple Pay). There is no Android Beam equivalent.

**How to achieve the "tap to connect" UX:**

Use the **same approach as Apple's NameDrop**:
1. **NFC triggers the discovery** — when two iPhones are brought close together, the NFC sensor detects proximity and triggers the app
2. **MultipeerConnectivity handles the actual connection** — establishes a direct Bluetooth + WiFi peer-to-peer link between the two devices
3. No internet required for the initial pairing

**Implementation stack:**

| Layer | Technology | Purpose |
|-------|-----------|---------|
| Discovery trigger | Core NFC (NDEF tag detection) or Nearby Interaction (UWB, iPhone 11+) | Detect phone proximity |
| P2P connection | MultipeerConnectivity framework | Direct device-to-device data transfer |
| Background notifications | APNs (Apple Push Notification Service) via Firebase Cloud Messaging | Notify when user leaves app |
| Real-time sync | WebSocket (when on same WiFi) or MCSession data transfer | Keep set counts in sync |
| Backend API | Firebase Firestore + Cloud Functions | User accounts, session history, QR code registry |
| Auth | Sign in with Apple (anonymous option available) | Privacy-first identity |

**MultipeerConnectivity details:**
- Uses `MCNearbyServiceAdvertiser` + `MCNearbyServiceBrowser`
- Service type identifier: `"gymsync"` (max 15 chars, lowercase + hyphens)
- Works via Bluetooth and peer-to-peer WiFi — no internet needed
- Both devices advertise AND browse simultaneously
- On discovery → automatic invitation → session established
- Data sent as JSON payloads via `MCSession.send()`

**Alternative pairing methods (fallbacks):**
- **QR Code:** One phone displays a QR, other scans it → connects via server
- **6-digit code:** Both enter same code → server matches them
- **Nearby Interaction (UWB):** For iPhone 11+ with U1 chip, provides precise distance/direction — could show "hold phones closer" UI as distance decreases

### 5.2 — Notification System

When phones are paired and nearby: direct MultipeerConnectivity messages (instant, no server)

When phones are paired but user has backgrounded the app: Push notification via APNs

**Notification stack:**
- Firebase Cloud Messaging (free, handles APNs integration)
- When user taps "Set Done" → app sends message via MCSession first
- If MCSession is disconnected (user walked away) → fallback to server push via Firebase
- Push notification includes: machine name, action ("your turn"), and deep link to open session screen

**Notification types:**

| Event | Title | Body | Sound |
|-------|-------|------|-------|
| Your turn (Share mode) | "Your turn! 💪" | "Squat Rack is ready — [Name] finished their set" | Custom short chime |
| Machine free (Queue mode) | "Machine is free! 🏋️" | "Bench Press is available — head over!" | Custom alert tone |
| Share request | "Share request" | "[Name] wants to work in on Bench Press" | Default |
| Partner finished | "Session complete 🎉" | "You both finished on Squat Rack!" | Celebration sound |

**Critical:** iOS does not guarantee background notification delivery. The app should use `beginBackgroundTask` to stay alive briefly, and use high-priority APNs push as the primary delivery mechanism when app is backgrounded.

### 5.3 — QR Code System

Each gym installs QR code stickers on equipment. The QR encodes a URL:
`https://gymsync.app/machine/{gym_id}/{machine_id}`

- If user has app: deep links directly to machine status page
- If user doesn't have app: opens web page with app download + machine info
- Machine ID is unique per piece of equipment per gym

**QR code management for gyms:**
- Web dashboard where gym owners register machines
- Generates printable QR sheets (weatherproof sticker format)
- Dashboard shows real-time equipment usage data (monetization path)

### 5.4 — Data Models

```
User {
  id: string (Firebase UID)
  displayName: string
  avatarEmoji: string (default random)
  defaultRestTime: int (seconds)
  fcmToken: string
  isDiscoverable: bool
  createdAt: timestamp
}

Session {
  id: string
  machineId: string? (null if no QR)
  machineName: string
  mode: "queue" | "share"
  status: "active" | "completed"
  users: [SessionUser]
  createdAt: timestamp
  completedAt: timestamp?
}

SessionUser {
  userId: string
  displayName: string
  role: "owner" | "queued" | "sharing"
  plannedSets: int
  completedSets: int
  isCurrentTurn: bool
}

Machine {
  id: string
  gymId: string
  name: string
  zone: string (e.g., "Free Weights")
  qrCodeUrl: string
  currentSessionId: string?
}

Gym {
  id: string
  name: string
  address: string
  machines: [machineId]
  ownerId: string
}
```

### 5.5 — State Machine

```
IDLE → (tap detected) → PAIRING
PAIRING → (connection established) → MODE_SELECT
MODE_SELECT → (user picks queue) → QUEUE_WAITING / QUEUE_ACTIVE
MODE_SELECT → (user picks share) → SHARE_SETUP
SHARE_SETUP → (both enter sets) → SHARE_ACTIVE

QUEUE_ACTIVE → (owner taps "Done") → sends notification → IDLE
QUEUE_WAITING → (receives notification) → QUEUE_ACTIVE (role swap)

SHARE_ACTIVE → (current user taps "Set Done"):
  → if other user has sets left → notify partner → SHARE_WAITING
  → if no sets left for either → SESSION_COMPLETE
SHARE_WAITING → (receives "your turn") → SHARE_ACTIVE

Any state → (user taps "Disconnect") → IDLE
Any state → (connection lost + timeout) → DISCONNECTED → IDLE
```

---

## 6. Design Language

### Aesthetic: Dark Fitness + Neon Glow
Inspired by Apple Fitness+, Nike Run Club, and Whoop

- **Background:** Near-black (#0A0A0F) with subtle gradient
- **Primary accent:** Electric green (#00E096) — represents "go / available / your turn"
- **Secondary accent:** Vibrant blue (#007AFF) — represents "connected / in queue"
- **Alert accent:** Hot coral (#FF375F) — represents "in use / occupied"
- **Warning accent:** Amber (#FFD60A) — rest timer

### Glow Effects
- Soft radial gradients behind key elements (not sharp edges)
- Card backgrounds: rgba(255,255,255,0.04) with 1px border rgba(255,255,255,0.06)
- Glowing buttons: box-shadow with accent color at 30% opacity
- Progress rings with drop-shadow glow matching their color

### Typography
- SF Pro Display (Bold/Heavy) for headings
- SF Pro Text (Medium/Semibold) for body
- SF Mono for timers and countdowns (tabular figures)
- Large touch targets: minimum 48pt tap areas

### Animations
- Pairing: expanding concentric rings from center, spring physics
- Set Done: satisfying "pop" scale animation + haptic
- Your Turn: full-screen flash + zoom-in of machine name
- Waiting state: subtle breathing/pulse animation
- Progress ring: smooth animated stroke-dashoffset transitions

### Haptics
- Pairing success: `UIImpactFeedbackGenerator(.heavy)` — single strong tap
- Set Done (your own): `UIImpactFeedbackGenerator(.medium)` — confirmation
- Your Turn notification: `UINotificationFeedbackGenerator(.success)` — triple pulse
- Rest timer end: `UIImpactFeedbackGenerator(.light)` — gentle nudge

---

## 7. Technical Requirements for Claude Code

### Project Setup
```
- Xcode 16+
- iOS 17.0 minimum deployment target
- Swift 5.9+
- SwiftUI (primary UI framework)
- Swift Package Manager for dependencies
```

### Dependencies
```
- Firebase iOS SDK (Auth, Firestore, Cloud Messaging, Analytics)
- MultipeerConnectivity (Apple framework, no install needed)
- CoreNFC (Apple framework)
- NearbyInteraction (Apple framework, for UWB on iPhone 11+)
- UserNotifications (Apple framework)
```

### Required Capabilities (Xcode)
```
- Near Field Communication Tag Reading
- Background Modes: Remote notifications, Uses Bluetooth LE accessories
- Push Notifications
- Associated Domains (for universal links from QR codes)
- Camera (for QR scanning)
```

### Key Files to Create
```
/GymSync
  /App
    GymSyncApp.swift              — App entry point
    AppState.swift                — Global app state (ObservableObject)
  /Models
    User.swift
    Session.swift
    Machine.swift
  /Views
    HomeView.swift                — Main tap-to-connect screen
    PairingAnimationView.swift    — Full-screen pairing animation
    ModeSelectionView.swift       — Queue vs Share picker
    QueueView.swift               — Queue mode (both roles)
    ShareView.swift               — Share mode (both roles)
    SessionSummaryView.swift      — Post-workout summary
    QRScannerView.swift           — Camera-based QR scanner
    ProfileView.swift             — Settings and profile
  /Components
    GlowButton.swift              — Reusable glowing CTA button
    ProgressRing.swift            — Circular progress indicator
    SetCounter.swift              — Large tappable set counter
    RestTimer.swift               — Countdown timer with progress bar
    PulseAnimation.swift          — Breathing/pulse animation modifier
    NotificationBanner.swift      — In-app notification banner
  /Services
    MultipeerService.swift        — MultipeerConnectivity wrapper
    NearbyInteractionService.swift — UWB proximity detection
    NotificationService.swift     — Push notification handling
    FirebaseService.swift         — Auth + Firestore operations
    HapticService.swift           — Centralized haptic patterns
  /Utilities
    Theme.swift                   — Colors, fonts, spacing constants
    Extensions.swift              — SwiftUI view extensions
```

---

## 8. MVP Scope vs Future Features

### MVP (Build This First)
- [ ] MultipeerConnectivity pairing (tap phones nearby)
- [ ] Queue mode (notify when done)
- [ ] Share / alternate sets mode
- [ ] Push notifications (Firebase + APNs)
- [ ] Basic profile (name + default rest time)
- [ ] Rest timer between sets
- [ ] Session summary screen
- [ ] Haptic feedback on key actions

### V1.1
- [ ] QR code scanning for equipment
- [ ] Equipment status page (from QR)
- [ ] Gym buddy list (remember past connections)
- [ ] Workout history / stats

### V2.0
- [ ] Gym partnership dashboard (web app)
- [ ] Real-time equipment availability map
- [ ] Multi-person queue (3+ people waiting)
- [ ] Apple Watch companion app (tap Watch to Watch)
- [ ] Gym leaderboard / karma system (share-friendly users)
- [ ] Widget showing active session on lock screen (Live Activities)

### V3.0
- [ ] Android version (Kotlin, Nearby Connections API)
- [ ] Cross-platform pairing (iOS ↔ Android)
- [ ] Integration with Apple Health / HealthKit
- [ ] AI rest time suggestions based on exercise type
- [ ] Social features (follow gym buddies, share workouts)

---

## 9. Monetization Strategy

### Free Tier (All Users)
- Unlimited pairing + queue + share mode
- Push notifications
- Basic session history

### GymSync Pro ($4.99/month)
- Advanced stats and workout analytics
- Custom rest timer programs
- Priority queue position
- Exclusive sounds and haptics
- Ad-free experience

### GymSync for Gyms (B2B — $49-199/month per location)
- QR code generation + management
- Real-time equipment utilization dashboard
- Peak hours analytics
- Member engagement metrics
- Branded experience (gym logo in app)
- API access for integration with gym management software

---

## 10. Privacy & Safety Considerations

- **Anonymous by default:** Users can use the app with just an emoji avatar and "Gym User #XXXX" name
- **No location tracking:** App only uses Bluetooth/WiFi for proximity — no GPS
- **Consent required:** Both users must confirm pairing — no silent connections
- **Auto-disconnect:** Sessions auto-expire after 30 minutes of inactivity
- **Block & report:** Users can block specific people from pairing with them
- **Data minimization:** Only store session data, not personal workout details
- **NFC safety:** NameDrop-style proximity requires intentional phone positioning — won't trigger in pockets

---

## 11. Key Technical Risks & Mitigations

| Risk | Severity | Mitigation |
|------|----------|------------|
| MultipeerConnectivity drops when app backgrounds | High | Fall back to server-based push notifications immediately on disconnect |
| Users forget to tap "Set Done" | High | Add optional auto-timer that prompts after expected set duration |
| Cold start problem (no one has the app) | High | QR code mode works with just one user; gym partnerships drive adoption |
| Bluetooth interference in crowded gym | Medium | Use WiFi Direct as fallback; MultipeerConnectivity handles this automatically |
| iOS kills background Bluetooth | Medium | Use `beginBackgroundTask`, Live Activities (iOS 16.1+), and APNs as primary notification channel |
| Two strangers pairing feels awkward | Low | The app replaces the awkward verbal exchange — "just tap phones" is less weird than talking |

---

## 12. Competitive Landscape

| Product | What it does | Why GymSync is different |
|---------|-------------|------------------------|
| "Get It" (2016 concept, never launched) | Book machines via location tracking | Reservation model, not real-time peer-to-peer |
| Gym Occupancy app | Crowd-sourced gym busy-ness | Gym-level only, not per-machine |
| Q Waits / Waitwhile | Virtual queuing for businesses | Designed for classes/appointments, not machine sharing |
| Planet Fitness QR codes | Tutorial videos on machines | Info only, no availability tracking |
| SmartGym / Hevy / Fitbod | Workout tracking apps | Track your own workout, no social equipment sharing |

**No app currently solves real-time, peer-to-peer equipment sharing in gyms.** GymSync owns this gap.

---

## 13. App Store Metadata

**App Name:** GymSync — Tap. Sync. Lift.
**Category:** Health & Fitness
**Subtitle:** Share gym equipment without the awkward talk

**Keywords:** gym, workout, equipment, sharing, queue, NFC, tap, sets, notification, fitness, machine, sync, workout partner, gym buddy, work in

**Description (first line):** Stop hovering around machines. Tap phones, get notified when it's your turn, or alternate sets seamlessly.
