# Qafela App - Description & Main Functionality Structure

## 📱 App Description

**Qafela** (قافلة, meaning "Caravan" in Arabic) is a gamified rewards and points-based mobile application built with Flutter. The app combines e-commerce elements with gaming mechanics to create an engaging shopping and competitive experience for Arabic-speaking users.

### Core Concept

Qafela transforms traditional shopping into an interactive, game-like experience where users:
- Participate in time-limited **Drop Sessions** (القوافل) to purchase items using points
- Compete on **Leaderboards** based on accumulated points
- Manage a digital **Wallet** with both points and real currency
- Trade items through a **Barter Center**
- Earn **Achievements** and progress through **Levels**
- Track all activities and claim rewards

### Target Audience

Primary users are Arabic-speaking individuals interested in:
- Gamified shopping experiences
- Competitive rewards systems
- Points-based purchases
- Social competition and rankings

### Key Value Propositions

1. **Gamified Shopping**: Make purchases fun through limited-time drop sessions
2. **Competitive Engagement**: Compete with other users on leaderboards
3. **Reward System**: Earn points, achievements, and level up through activities
4. **Social Features**: Trade items, view rankings, and track progress
5. **Bilingual Support**: Full Arabic and English support with RTL layout

---

## 🏗️ Main Structure for App Functionality

### Architecture Overview

Qafela follows **Clean Architecture** principles with clear separation between:
- **Domain Layer**: Business logic and entities
- **Data Layer**: API integration and local storage
- **Presentation Layer**: UI components and state management
- **App Layer**: Dependency injection and configuration

### Technical Stack

- **Framework**: Flutter (Dart)
- **State Management**: BLoC Pattern (flutter_bloc)
- **Navigation**: go_router
- **Localization**: easy_localization (Arabic/English with RTL)
- **Architecture**: Clean Architecture
- **Dependency Injection**: GetIt

---

## 📲 Main Functional Areas

### 1. Authentication & User Management

**Purpose**: User registration, login, and account management

**Key Features**:
- Splash screen with auto-navigation
- Login/Register flow
- Forgot password functionality
- User profile management
- Avatar selection and editing
- Email verification

**Screens**:
- Splash Screen
- Login Choice
- Login
- Register
- Forgot Password
- Profile/Edit Profile

---

### 2. Home Dashboard

**Purpose**: Central hub displaying user stats and quick access to all features

**Key Components**:
- User statistics card (points, rank, level)
- Quick action cards (navigation to major features)
- Current/upcoming drop session preview
- Weekly winner highlights
- Leaderboard preview (top 3 players)

**Quick Actions Available**:
- Barter Center (المقايس)
- Wallet (رصيدك)
- Profile (صفحتي)
- Leaderboard (الترتيب)
- Drop Sessions (القافلة)
- Drop History (سجل القوافل)

---

### 3. Drop Sessions System (القوافل)

**Purpose**: Time-limited shopping events where users purchase items with points

**Key Features**:
- Scheduled sessions with start/end times
- Countdown timers showing remaining time
- Item catalog with limited stock
- Points-based purchases
- Real-time stock management
- Rarity indicators (rare/regular items)
- Purchase confirmation flow
- Session history tracking

**Business Logic**:
- Items have limited availability per session
- Points are deducted upon purchase
- Stock updates in real-time
- Sessions are time-bound events
- Purchase history is maintained

**Screens**:
- Drop Session Screen (active session view)
- Drop History Screen (past sessions and purchases)

---

### 4. Wallet & Points Management (رصيدك)

**Purpose**: Manage user's digital wallet, points balance, and transaction history

**Key Features**:
- Dual currency system (Points + Real Money Balance)
- Balance display
- Transaction history with filters
- Points earning/spending tracking
- Add balance functionality
- Transaction details (date, amount, type, description)

**Earning Mechanisms**:
- Drop session purchases
- Achievement unlocks
- Level progression
- Activity participation
- Contests and competitions

**Spending Areas**:
- Drop session purchases
- Barter/trading
- Contest entries
- Premium features

**Screens**:
- Wallet Screen (main wallet view)
- Transaction History
- Points History

---

### 5. Leaderboard System (الترتيب)

**Purpose**: Competitive ranking system based on user points

**Key Features**:
- Global rankings (all users ranked by total points)
- Current user's rank highlighted
- User rank header card
- Scrollable ranking list
- Rank change indicators (up/down movement)
- Pagination support for large user bases
- Avatar display for top users

**Business Logic**:
- Rankings update based on total points accumulated
- Real-time ranking updates
- User's position tracked and highlighted
- Historical rank changes displayed

**Screens**:
- Leaderboard Screen (full rankings view)
- Leaderboard Preview (top 3 on home screen)

---

### 6. Profile Management (صفحتي)

**Purpose**: User account information, statistics, and settings

**Key Features**:
- User avatar and information display
- Statistics summary (points, rank, level)
- Edit profile functionality
- Settings access
- Achievements preview
- Level progress indicator
- Activity summary

**Profile Information**:
- Name, username, email, phone
- Avatar (preset images or custom upload)
- Account statistics
- Level and progress information

**Screens**:
- Profile Screen
- Edit Profile Screen

---

### 7. Barter/Trading Center (المقايس)

**Purpose**: Trading system for exchanging items between users and system

**Key Features**:
- User inventory grid display
- Item selection interface
- Exchange center functionality
- Trade activity log
- Item filtering and search
- Trade confirmation flow

**Business Logic**:
- Users can trade items from their inventory
- Exchange items with the system
- Trade history maintained
- Items can be filtered and searched

**Screens**:
- Barter Center Screen

---

### 8. Rewards Center

**Purpose**: Centralized location for viewing and claiming rewards

**Key Features**:
- Available rewards catalog
- Reward categories
- Reward details (requirements, descriptions)
- Claim reward functionality
- Claimed rewards history

**Screens**:
- Rewards Center Screen

---

### 9. Activity Tracking (النشاطات)

**Purpose**: Complete log of all user actions and interactions

**Key Features**:
- Comprehensive activity log
- Filter by activity type
- Activity details (type, description, points, timestamp)
- Infinite scroll pagination
- Timeline view

**Activity Types Tracked**:
- Purchases (from drop sessions)
- Trades (barter exchanges)
- Rewards claimed
- Achievements unlocked
- Level ups
- Points earned/spent

**Screens**:
- Activities Screen

---

### 10. Achievements System

**Purpose**: Badges and achievements for completing milestones

**Key Features**:
- Achievement cards grid/list display
- Achievement details (name, description, progress)
- Progress indicators
- Locked/unlocked states
- Achievement categories
- Reward information per achievement

**Business Logic**:
- Achievements unlock based on specific milestones/actions
- Progress tracked for each achievement
- Rewards granted upon completion

**Screens**:
- Achievements Screen

---

### 11. Level System (المستويات)

**Purpose**: Progressive leveling based on points accumulated

**Key Features**:
- Current level display with circular progress
- Level number and title
- XP progress toward next level
- Level path timeline (vertical layout)
- Level details (threshold, rewards, icons)
- Next level preview
- Completed levels indicator

**Business Logic**:
- Levels unlock progressively based on total points
- Each level has a points threshold
- Level rewards granted upon reaching new levels
- XP system tracks progress to next level

**Screens**:
- Levels Screen

---

### 12. Settings & Configuration

**Purpose**: App preferences, account settings, and configuration

**Key Features**:
- Theme toggle (Light/Dark mode)
- Language selection (Arabic/English)
- Account settings
- Change password
- Privacy settings
- About section
- Logout functionality
- Notification preferences

**Screens**:
- Settings Screen
- Settings Detail Screen

---

## 🔄 Data Flow & Business Rules

### Points Flow
1. **Earning Points**:
   - Drop session purchases → Points earned
   - Achievement unlocks → Points rewarded
   - Level progression → Points rewarded
   - Contest participation → Points earned

2. **Spending Points**:
   - Drop session purchases → Points deducted
   - Contest entries → Points deducted
   - Premium features → Points deducted

3. **Balance Management**:
   - Real money can be added to wallet
   - Points and balance tracked separately
   - Transaction history maintained for both

### Drop Session Flow
1. Session starts (time-limited)
2. Users browse available items
3. Users purchase items using points
4. Stock updates in real-time
5. Session ends
6. Purchase history saved
7. Points deducted from user account

### Leaderboard Flow
1. User earns/spends points through activities
2. Total points calculated
3. Ranking updated based on total points
4. Leaderboard refreshed
5. User's rank position updated
6. Rank changes displayed to user

### Level Progression Flow
1. User accumulates points through activities
2. Points total compared to level thresholds
3. Level up triggered when threshold reached
4. Level rewards granted
5. Progress toward next level calculated
6. User level displayed in profile and home

---

## 🎯 User Flows

### New User Onboarding
1. Splash → Login Choice
2. Register → Complete profile → Select avatar
3. Home → View dashboard → Explore quick actions
4. Participate in first drop or view tutorial

### Drop Session Participation
1. Home → Drop tab (or quick action)
2. View active drop session → Browse items
3. Select item → View details
4. Confirm purchase → Points deducted
5. Item added to inventory → Success feedback
6. View drop history to see purchase

### Leaderboard Competition
1. Home → Leaderboard tab
2. View current rankings → Check own position
3. Participate in activities to earn points
4. Points update → Rank changes
5. Track rank improvement over time

### Profile Management
1. Home → Profile tab
2. View stats and information
3. Edit Profile → Update avatar/info
4. Save changes → Profile updated
5. View achievements and level progress

---

## 📊 Key Data Models

- **User**: Profile information, preferences, statistics
- **Wallet**: Balance, points, transaction history
- **DropItem**: Item details (name, price, stock, rarity, icon)
- **DropSession**: Session information (ID, start/end time, items)
- **LeaderboardEntry**: Rank, username, points, avatar
- **Transaction**: Type, amount, date, description, balance after
- **Activity**: Type, description, timestamp, points, status
- **Achievement**: Name, description, progress, unlocked state, reward
- **Level**: Number, title, points threshold, reward, icon
- **Caravan**: Drop session with purchased items list

---

## 🌐 Internationalization

- **Primary Language**: Arabic (RTL support)
- **Secondary Language**: English (LTR support)
- All UI text, numbers, dates, and currency formatted per locale
- RTL layout automatically applied for Arabic

---

## 🚀 Navigation Structure

### Primary Navigation (Bottom Bar - 4 Tabs):
1. **Home** (الرئيسية) - Main dashboard
2. **Drop** (القافلة) - Active drop sessions
3. **Leaderboard** (الترتيب) - Rankings
4. **Profile** (الملف الشخصي) - User profile and settings

### Secondary Navigation:
- Quick Actions from Home screen
- Settings menu from Profile
- Deep linking support for all screens
- Stack navigation within each tab

---

This structure provides a comprehensive overview of Qafela's functionality, architecture, and user flows, making it easy to understand how the app operates and how different features interact with each other.



