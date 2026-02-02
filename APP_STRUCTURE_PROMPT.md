# Qafela App - Application Structure & Features Prompt

## 🎯 Application Overview

**App Name:** Qafela (قافلة)  
**Type:** Gamified Rewards & Points-Based Mobile Application  
**Platform:** Flutter (iOS & Android)  
**Language:** Arabic (Primary), English (Secondary) - RTL Support  
**Target Audience:** Arabic-speaking users interested in gamification, rewards, and competitive shopping experiences

---

## 📱 Core Concept

Qafela is a gamified mobile application that combines:
- **Drop Sessions (القوافل):** Time-limited shopping events where users purchase items with points
- **Leaderboard System:** Competitive ranking based on user points
- **Wallet System:** Digital wallet for managing balance and points
- **Barter Center:** Trading system for exchanging items
- **Rewards Center:** Centralized location for claiming rewards
- **Profile Management:** User account with statistics and progress
- **Activity Tracking:** Complete log of user actions
- **Achievement System:** Badges and achievements for milestones
- **Level System:** Progressive leveling based on points earned

---

## 🏗️ Application Structure

### Technical Architecture:
- **Framework:** Flutter (Dart)
- **Architecture:** Clean Architecture with BLoC Pattern
- **State Management:** flutter_bloc
- **Navigation:** go_router with bottom navigation bar
- **Localization:** Arabic/English support with RTL

### Project Structure:
```
lib/
├── app/                    # DI, constants, routes
├── data/                   # API, local storage, repositories
├── domain/                 # Models, use cases, repository interfaces
├── presentation/           # UI, BLoC, widgets
│   ├── auth/              # Authentication screens
│   ├── home/              # Home dashboard
│   ├── home_main/         # Main navigation container with bottom bar
│   ├── drop/              # Drop sessions feature
│   ├── drop_history/      # Drop history tracking
│   ├── leaderboard/       # Rankings & competition
│   ├── wallet/            # Wallet & points management
│   ├── profile/           # User profile
│   ├── barter/            # Trading center
│   ├── rewards/           # Rewards center
│   ├── activities/        # Activity log
│   ├── achievements/      # Achievements & badges
│   ├── levels/            # Level progression
│   ├── settings/          # App settings
│   └── resources/         # Colors, fonts, styles, assets
└── translation/           # i18n translations
```

---

## 📲 Screen Structure & Navigation

### Main Navigation (Bottom Bar - 4 Tabs):
1. **Home** (الرئيسية) - Dashboard
2. **Drop** (القافلة) - Drop Sessions
3. **Leaderboard** (الترتيب) - Rankings
4. **Profile** (الملف الشخصي) - User Profile

### Complete Screen List:

#### Authentication Flow:
1. **Splash Screen** (`/`)
   - App logo display
   - Auto-navigation after 2-3 seconds
   - Routes based on auth state

2. **Login Choice** (`/login-choice`)
   - Entry point with login/register options
   - App logo centered
   - Two action buttons

3. **Login** (`/signin`)
   - Username/email input
   - Password input with show/hide
   - Forgot password link
   - Login button
   - Register link

4. **Register** (`/register`)
   - Avatar selection (preset images or camera/gallery)
   - Full name input
   - Username input
   - Email input
   - Phone number with country code selector
   - Password inputs
   - Register button

5. **Forgot Password** (`/forgot-password`)
   - Email/username input
   - Password recovery flow

#### Main App Screens:

6. **Home Screen** (`/home`) - Dashboard
   - **Header:** App logo
   - **User Stats Card:**
     - Username
     - Current points
     - Rank
     - Level
   - **Quick Actions Section:** Horizontal scrollable cards
     - Barter (المقايس)
     - Wallet (رصيدك)
     - Profile (صفحتي)
     - Leaderboard (الترتيب)
     - Drop (القافلة)
     - Drop History (سجل القوافل)
   - **Drop Section:** Current/next drop session preview
   - **Weekly Winner Section:** Weekly achievements display
   - **Leaderboard Preview:** Top 3 players

7. **Drop Session Screen** (`/drop`) - القافلة
   - Active drop session display
   - Countdown timer for session duration
   - Session number/ID
   - Grid/list of available items
   - Each item shows:
     - Name
     - Icon/emoji
     - Price (in points)
     - Stock availability
     - Rarity indicator
   - Purchase flow
   - Stock indicators (available/out of stock)
   - Purchase confirmation

8. **Drop History Screen** (`/drop-history`) - سجل القوافل
   - **Summary Statistics Cards:**
     - Total Purchases (مشتريات)
     - Total Participations (مشاركات)
     - Total Caravans (القوافل)
   - **Filter Buttons:**
     - All (الكل)
     - Active (نشطة)
     - Ended (منتهية)
   - **Caravan Cards:** Expandable list showing:
     - Session details
     - Status (active/ended)
     - Items purchased in session
     - Timestamps
     - Expandable item list

9. **Leaderboard Screen** (`/leaderboard`) - الترتيب
   - Top rankings display
   - Current user's rank highlighted
   - User rank header card showing position
   - Scrollable list of all participants
   - Each entry shows:
     - Rank number
     - Username
     - Points
     - Avatar (optional)
   - Rank change indicators
   - Pagination support

10. **Wallet Screen** (`/wallet`) - رصيدك
    - Balance display (points + currency)
    - Add balance/points functionality
    - Transaction history list
    - Filter transactions by type
    - Points history view
    - Transaction details:
      - Date/time
      - Amount
      - Type (earned/spent)
      - Description

11. **Profile Screen** (`/profile`) - صفحتي
    - User avatar display
    - User information:
      - Name
      - Username
      - Email
      - Phone
    - Statistics summary:
      - Total points
      - Current rank
      - Level
    - Edit profile button
    - Settings access
    - Achievements preview
    - Level progress indicator
    - Activity summary

12. **Edit Profile Screen** (`/edit-profile`)
    - Avatar selection:
      - Preset avatar images grid
      - Camera option
      - Gallery option
    - Editable fields:
      - Full name
      - Username
      - Email
      - Phone number with country code
    - Save/cancel buttons

13. **Barter Center Screen** (`/barter`) - المقايس
    - Inventory grid display
    - Item selection interface
    - Exchange center functionality
    - Activity log of trades
    - Item filtering/search
    - Trade confirmation flow

14. **Rewards Center Screen** (`/reward-center`)
    - Available rewards catalog
    - Reward categories
    - Reward details:
      - Requirements
      - Reward description
    - Claim reward functionality
    - Claimed rewards history

15. **Activities Screen** (`/activities`) - النشاطات
    - Activity log list
    - Filter chips:
      - All (الكل)
      - Purchases (مشتريات)
      - Trades (مقايضات)
      - Rewards (جوائز)
      - Achievements (إنجازات)
    - Each activity shows:
      - Type icon
      - Title
      - Description
      - Points (if applicable)
      - Status
      - Timestamp
    - Infinite scroll pagination

16. **Achievements Screen** (`/achievements`)
    - Achievement cards grid/list
    - Each achievement shows:
      - Icon/badge
      - Name
      - Description
      - Progress indicator
      - Locked/unlocked state
    - Achievement categories
    - Reward information

17. **Levels Screen** (`/levels`) - المستويات
    - Current level display with circular progress
    - Level number and title
    - XP progress toward next level
    - Level path timeline (vertical layout)
    - Each level shows:
      - Level number
      - Title
      - Points threshold
      - Reward
      - Icon
    - Next level preview
    - Completed levels indicator

18. **Settings Screen** (`/settings`)
    - Theme toggle (Light/Dark mode)
    - Language selection
    - Account settings
    - Change password option
    - Privacy settings
    - About section
    - Logout functionality

19. **Settings Detail Screen** (`/settings-detail`)
    - Detailed settings options
    - Theme switcher
    - Notification preferences
    - App preferences

---

## 🎮 Core Features & Business Logic

### 1. Drop Sessions (القوافل)
- **Time-Limited Events:** Scheduled sessions with start/end times
- **Item Catalog:** Limited stock items available per session
- **Purchase System:** Points-based purchases
- **Stock Management:** Real-time stock updates
- **Rarity System:** Items marked as rare/regular
- **Session Tracking:** History of all sessions and purchases
- **Countdown Timer:** Visual timer showing time remaining

### 2. Points & Wallet System
- **Dual Currency:** Points (earned through activities) + Balance (real money)
- **Earning Mechanisms:**
  - Drop purchases
  - Achievements unlocked
  - Level ups
  - Activities participation
- **Spending:** Points deducted for purchases
- **Transaction History:** Complete log of all transactions
- **Balance Management:** Add/deduct functionality

### 3. Leaderboard System
- **Real-Time Rankings:** Updated based on user points
- **Global Rankings:** All users ranked by total points
- **Position Tracking:** User's current rank highlighted
- **Rank Changes:** Indicators for rank improvements/declines
- **Pagination:** Support for large user bases

### 4. Level & Achievement System
- **Progressive Leveling:** Levels unlock based on total points accumulated
- **Level Rewards:** Rewards earned upon reaching new levels
- **Achievement Unlocking:** Achievements unlock based on specific actions/milestones
- **Progress Tracking:** Visual progress indicators
- **XP System:** Experience points toward next level

### 5. Barter/Trading System
- **Inventory Management:** User's item collection
- **Exchange Functionality:** Trade items with the system
- **Trade History:** Log of all exchanges
- **Item Filtering:** Search and filter items

### 6. Activity Tracking
- **Complete Log:** All user actions recorded
- **Activity Types:**
  - Purchases
  - Trades
  - Rewards claimed
  - Achievements unlocked
  - Level ups
- **Filtering:** Filter by activity type
- **Timeline View:** Chronological activity display

---

## 🔄 User Flows

### Flow 1: New User Onboarding
1. Splash → Login Choice
2. Register → Complete profile → Select avatar
3. Home → View dashboard → Explore quick actions
4. Participate in first drop or view tutorial

### Flow 2: Drop Session Participation
1. Home → Drop tab (or quick action)
2. View active drop session → Browse available items
3. Select item → View details
4. Confirm purchase → Points deducted
5. Item added to inventory → Success feedback
6. View drop history to see purchase

### Flow 3: Leaderboard Competition
1. Home → Leaderboard tab
2. View current rankings → Check own position
3. Participate in activities to earn points
4. Points update → Rank changes
5. Track rank improvement over time

### Flow 4: Profile Management
1. Home → Profile tab
2. View stats and information
3. Edit Profile → Update avatar/info
4. Save changes → Profile updated
5. View achievements and level progress

### Flow 5: Activity Tracking
1. Home → Activities (via quick action or settings)
2. View activity log → See all actions
3. Filter by type → Focus on specific activities
4. View activity details → See points earned/spent

### Flow 6: Level Progression
1. Home → Levels (via quick action)
2. View current level and progress
3. See level path → Understand requirements
4. Earn points through activities
5. Level up → Receive rewards
6. View next level requirements

---

## 📊 Data Models & Entities

### Key Entities:
- **User:** Profile information, preferences, statistics
- **Wallet:** Balance, points, transaction history
- **DropItem:** Item details (name, price, stock, rarity, icon)
- **DropSession:** Session information (ID, start/end time, items)
- **LeaderboardEntry:** Rank, username, points, avatar
- **Transaction:** Type, amount, date, description, balance after
- **Activity:** Type, description, timestamp, points, status
- **Achievement:** Name, description, progress, unlocked state, reward
- **Level:** Number, title, points threshold, reward, icon
- **Caravan:** Drop session with purchased items list

### Business Rules:
- Points earned through various activities (drops, achievements, levels)
- Points deducted for purchases
- Drop sessions have time limits and stock limits
- Leaderboard updates based on total points
- Levels unlock progressively based on accumulated points
- Achievements unlock based on specific milestones/actions
- Each activity is logged with timestamp and details
- Transactions maintain balance history

---

## 🎯 Navigation Structure

### Primary Navigation (Bottom Bar):
- **Tab 1: Home** - Main dashboard
- **Tab 2: Drop** - Active drop sessions
- **Tab 3: Leaderboard** - Rankings
- **Tab 4: Profile** - User profile and settings

### Secondary Navigation:
- Quick Actions from Home screen
- Settings menu from Profile
- Deep linking support for all screens
- Back navigation per tab (each tab maintains its own navigation stack)

### Navigation Pattern:
- Bottom navigation for main tabs
- Stack navigation within each tab
- Modal/Sheet navigation for actions (purchase, edit, etc.)
- Deep linking support for sharing/specific screens

---

## 🌐 Internationalization

### Languages:
- **Arabic (Primary):** Full RTL support, Arabic fonts
- **English (Secondary):** LTR layout support

### Localized Content:
- All UI text
- Numbers and dates formatting
- Currency formatting
- Error messages

---

## 🔧 Technical Requirements

### State Management:
- BLoC pattern for all features
- Event-driven architecture
- State persistence for critical data
- Real-time updates where applicable

### Data Management:
- API integration with proper error handling
- Local caching for offline support
- Data synchronization
- Optimistic updates for better UX

### Performance:
- Image optimization and caching
- List virtualization for large datasets
- Lazy loading
- Efficient state management

---

## 📱 Platform Support

- **iOS:** Native iOS patterns and guidelines
- **Android:** Material Design patterns
- **Responsive:** Adapts to different screen sizes
- **Orientation:** Portrait only
- **Accessibility:** RTL support, readable fonts, proper contrast

---

## 🎯 Redesign Focus Areas

When redesigning, focus on:

1. **Structure & Organization:** Clear information architecture
2. **Navigation:** Intuitive navigation patterns
3. **User Flows:** Smooth, logical user journeys
4. **Feature Clarity:** Each feature's purpose should be clear
5. **Data Display:** Efficient ways to show information
6. **Interactions:** Logical interaction patterns
7. **Hierarchy:** Clear visual and functional hierarchy
8. **Scalability:** Easy to add new features

---

This prompt describes the complete structure and functionality of the Qafela app without specific design details, allowing for creative redesign while maintaining the core application structure and features.






