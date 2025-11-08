# Nicoboo - Smoke Free App Design Document

## 📱 Project Overview

**App Name:** Nicoboo  
**Platform:** iOS 16.0+  
**Language:** Swift (SwiftUI)  
**Style:** Hand-drawn cute sketch style  
**Purpose:** A quit smoking/vaping companion app that helps users track their progress, stay motivated, and achieve a smoke-free life.

---

## 🎯 Core Features

### Phase 1 - MVP (Priority: High)
1. **Onboarding Flow** - User setup and personalization
2. **Home Timer** - Real-time smoke-free duration tracker
3. **Basic Statistics** - Money saved, cigarettes avoided
4. **Data Persistence** - SwiftData for local storage

### Phase 2 - Extended Features (Priority: Medium)
1. **Achievements System** - Unlockable badges and milestones
2. **Health Progress** - Visual health improvement timeline
3. **100 Reasons Cards** - Motivational card deck
4. **Saving Goals** - Financial goal wishlist

### Phase 3 - Interactive Features (Priority: Low)
1. **Virtual Lighter** - Interactive distraction tool
2. **Cravings Tracker** - Pie chart analysis of triggers
3. **BubbleLo Game** - Bubble blowing mini-game

### Phase 4 - Content & Optimization (Priority: Low)
1. **Knowledge Base** - Educational chapters
2. **10 Tips** - Quick help tips
3. **Animation Polish** - Refined hand-drawn animations
4. **Performance Optimization**

---

## 📐 App Architecture

```
Nicoboo/
├── App/
│   └── NicobooApp.swift
│
├── Models/
│   ├── UserProfile.swift           # User smoking/vaping data
│   ├── SmokingType.swift            # Enum: smoke, vape, both
│   ├── Achievement.swift            # Achievement structure
│   ├── HealthMilestone.swift        # Health progress data
│   ├── SavingGoal.swift             # User financial goals
│   └── CravingRecord.swift          # Craving tracking data
│
├── Views/
│   ├── ContentView.swift            # Main tab container
│   │
│   ├── Onboarding/
│   │   ├── OnboardingContainerView.swift
│   │   ├── WelcomeView.swift
│   │   ├── TypeSelectionView.swift
│   │   ├── DataInputView.swift
│   │   ├── StopDateView.swift
│   │   └── Components/
│   │       ├── SmokeDataInputView.swift
│   │       ├── VapeDataInputView.swift
│   │       └── BothDataInputView.swift
│   │
│   ├── Home/
│   │   ├── HomeTabView.swift
│   │   ├── TimerView.swift
│   │   ├── StatisticsCardView.swift
│   │   ├── AchievementsGridView.swift
│   │   ├── AchievementDetailView.swift
│   │   └── ReasonsCardView.swift
│   │
│   ├── Info/
│   │   ├── InfoTabView.swift
│   │   ├── HealthProgressView.swift
│   │   ├── HealthProgressBarRow.swift
│   │   ├── KnowledgeView.swift
│   │   ├── KnowledgeChapterView.swift
│   │   ├── TipsView.swift
│   │   └── TipDetailView.swift
│   │
│   ├── Participation/
│   │   ├── ParticipationTabView.swift
│   │   ├── VirtualLighterView.swift
│   │   ├── CravingsChartView.swift
│   │   ├── SavingGoalsView.swift
│   │   ├── AddGoalView.swift
│   │   ├── SettingsView.swift
│   │   └── BubbleGameView.swift
│   │
│   └── DesignSystem/
│       ├── Components/
│       │   ├── HandDrawnButton.swift
│       │   ├── HandDrawnCard.swift
│       │   ├── HandDrawnTextField.swift
│       │   ├── HandDrawnProgressBar.swift
│       │   ├── HandDrawnBadge.swift
│       │   └── HandDrawnTabBar.swift
│       ├── Modifiers/
│       │   ├── HandDrawnBorderModifier.swift
│       │   ├── HandDrawnShadowModifier.swift
│       │   └── WiggleAnimationModifier.swift
│       └── Styles/
│           ├── HandDrawnButtonStyle.swift
│           └── HandDrawnTextFieldStyle.swift
│
├── ViewModels/
│   ├── OnboardingViewModel.swift
│   ├── TimerViewModel.swift
│   ├── AchievementViewModel.swift
│   ├── HealthViewModel.swift
│   ├── SavingGoalViewModel.swift
│   └── CravingsViewModel.swift
│
└── Utilities/
    ├── DataManager.swift            # SwiftData manager
    ├── NotificationManager.swift    # Local notifications
    ├── HapticManager.swift          # Haptic feedback
    ├── Constants.swift              # App constants
    ├── Colors.swift                 # Color palette
    ├── Fonts.swift                  # Custom fonts
    └── Extensions/
        ├── Date+Extensions.swift
        ├── Color+Extensions.swift
        └── View+Extensions.swift
```

---

## 🎨 Design System

### Color Palette

```swift
// Primary Colors
- background: #FFFEF9 (Off-white, warm)
- cardBackground: #FFFFFF (Pure white)
- primaryText: #2D2D2D (Almost black)
- secondaryText: #757575 (Medium gray)

// Accent Colors
- accentGreen: #7FCD91 (Success, health progress)
- accentOrange: #FFB366 (Warning, attention)
- accentBlue: #87CEEB (Info, calm)
- accentYellow: #FFE66D (Highlight, celebration)
- accentPink: #FFB5C5 (Cute, friendly)

// UI States
- locked: #C4C4C4 (Gray for locked achievements)
- unlocked: Use accent colors
- error: #FF6B6B (Soft red)
```

### Typography

```swift
// Font Sizes
- largeTitle: 34pt (Timer, main headings)
- title1: 28pt (Page titles)
- title2: 22pt (Section headers)
- title3: 20pt (Card titles)
- body: 17pt (Regular text)
- callout: 16pt (Secondary text)
- caption: 12pt (Small labels)

// Font Weights
- bold: For emphasis and headings
- regular: For body text
- light: For subtle text

// Custom Fonts (if available)
- handwritten: For titles and special text
- rounded: For friendly body text
```

### Spacing System

```swift
- xxxSmall: 2pt
- xxSmall: 4pt
- xSmall: 8pt
- small: 12pt
- medium: 16pt
- large: 24pt
- xLarge: 32pt
- xxLarge: 48pt
```

### Component Specifications

#### HandDrawnButton
- **Border:** 2-3pt irregular line
- **Corner Radius:** 12-16pt with slight variation
- **Padding:** Vertical 12pt, Horizontal 24pt
- **Shadow:** Soft drop shadow (offset: 2pt, radius: 4pt)
- **Tap Animation:** Scale 0.95 + slight rotation
- **States:** Normal, Pressed, Disabled

#### HandDrawnCard
- **Border:** 2pt irregular line
- **Corner Radius:** 16pt with variation
- **Padding:** 16pt
- **Background:** White with subtle texture
- **Shadow:** Elevation shadow (offset: 4pt, radius: 8pt)

#### HandDrawnProgressBar
- **Height:** 8-12pt
- **Track:** Light gray, hand-drawn path
- **Fill:** Accent color, animated
- **End Cap:** Rounded with slight irregularity
- **Animation:** Spring animation on value change

#### HandDrawnTextField
- **Border:** 2pt bottom line (underline style)
- **Padding:** 8pt vertical
- **Placeholder:** Light gray, italic
- **Focus State:** Border color change + wiggle animation

---

## 🖼️ Required Hand-Drawn Illustrations

### General Assets (Format: PNG with transparent background, @2x and @3x)

#### Onboarding
1. `welcome_bear_thumbsup.png` - Bear giving thumbs up (Welcome screen)
2. `hourglass_stars.png` - Hourglass with stars decoration
3. `celebration_confetti.png` - Confetti and celebration elements

#### Home Tab
4. `timer_clock_illustration.png` - Decorative clock element
5. `money_bag.png` - Cute money bag icon
6. `cigarette_crossed.png` - Crossed out cigarette icon
7. `reasons_character_why.png` - Character shouting "why!" for reasons card

#### Achievements (Unlocked versions - colored)
8. `achievement_infinity_beyond.png` - Character sitting on moon
9. `achievement_superpowers.png` - Character with raised hands
10. `achievement_saturday_fever.png` - Disco star
11. `achievement_clothes_off.png` - Clothes/shirt icon
12. `achievement_first_cross.png` - Calendar with cross
13. `achievement_jump_around.png` - Jumping character
14. `achievement_step_by_step.png` - Footsteps
15. `achievement_ballet_city.png` - Dancing character

#### Achievements (Locked versions - grayscale)
16. `achievement_infinity_beyond_locked.png`
17. `achievement_superpowers_locked.png`
18. `achievement_saturday_fever_locked.png`
19. `achievement_clothes_off_locked.png`
20. `achievement_first_cross_locked.png`
21. `achievement_jump_around_locked.png`
22. `achievement_step_by_step_locked.png`
23. `achievement_ballet_city_locked.png`

#### Achievement Icons (Small versions for list view)
24. `lock_icon.png` - Lock overlay for locked achievements
25. `share_icon.png` - Hand-drawn share icon

#### Info Tab
26. `heart_icon.png` - Heart for blood pressure
27. `pulse_icon.png` - Pulse line for heart rate
28. `lungs_icon.png` - Lungs illustration
29. `blood_icon.png` - Blood drop for oxygen
30. `book_icon.png` - Book for knowledge base

#### Participation Tab
31. `virtual_lighter.png` - Vintage lighter illustration
32. `lighter_flame.png` - Flame element (separate layer)
33. `pie_chart_decoration.png` - Decorative elements for chart
34. `wishlist_item_placeholder.png` - Generic item placeholder
35. `plus_button.png` - Hand-drawn plus icon

#### BubbleLo Game
36. `bubble_wand.png` - Bubble blowing wand
37. `bubble_small.png` - Small bubble
38. `bubble_medium.png` - Medium bubble
39. `bubble_large.png` - Large bubble

#### Settings/Profile
40. `profile_avatar_default.png` - Default avatar
41. `settings_icon.png` - Settings gear
42. `help_icon.png` - Question mark icon
43. `privacy_icon.png` - Shield icon

#### Tab Bar Icons (Active and Inactive states)
44. `tab_home_active.png`
45. `tab_home_inactive.png`
46. `tab_info_active.png`
47. `tab_info_inactive.png`
48. `tab_participation_active.png`
49. `tab_participation_inactive.png`

#### Background Elements
50. `background_texture.png` - Subtle paper/canvas texture
51. `grid_pattern.png` - Light dot grid pattern
52. `cloud_doodle.png` - Small cloud doodle
53. `star_doodle.png` - Small star doodle
54. `sparkle_effect.png` - Sparkle/twinkle effect

### SVG Assets (For scalable icons and simple shapes)

55. `arrow_back.svg` - Back arrow
56. `arrow_forward.svg` - Forward arrow
57. `checkmark.svg` - Checkmark
58. `close_x.svg` - Close X
59. `chevron_right.svg` - Chevron pointing right
60. `chevron_down.svg` - Chevron pointing down

### Animation Sequences (Optional, can use code-based animation)

61. `timer_tick_sequence/` - Folder with tick animation frames (if needed)
62. `confetti_sequence/` - Folder with confetti animation frames
63. `sparkle_sequence/` - Folder with sparkle animation frames

---

## 📱 Screen Specifications

### 1. Onboarding Flow

#### 1.1 Welcome Screen
**Layout:**
- Top: Large illustration (welcome_bear_thumbsup.png)
- Middle: 
  - Title: "Congratulations!!"
  - Body: "You decided to quit smoking. This is the best and most important decision you ever made!"
  - Motivational text: "You can do this!!"
- Bottom: "Let's go" button (HandDrawnButton)

**Animations:**
- Bear waves hand on load
- Button wiggle animation

#### 1.2 Type Selection Screen
**Layout:**
- Title: "Do You Smoke or Vape?"
- Subtitle: "Pick one to build your plan"
- Three large buttons (HandDrawnButton):
  - "I smoke"
  - "I vape"
  - "Both"
- Selection state: Accent color + scale animation

#### 1.3 Data Input Screen (Dynamic)
**Layout:**
- Title: Based on selection
- Input fields (HandDrawnTextField):

**For Smokers:**
- "Cigarettes per day" (Stepper: - [number] +)
- "Cigarettes per pack" (Stepper: - [number] +)
- "Price per pack" (Currency picker + TextField: $ [amount])

**For Vapers:**
- "Puffs per day" (Stepper)
- "ml per pod" (Stepper)
- "Price per pod" (Currency + TextField)

**For Both:**
- All of the above

- Continue button at bottom

#### 1.4 Stop Date Screen
**Layout:**
- Title: "Stop Date"
- Body: "Enter the date you stopped smoking. If you haven't quit yet, choose the date you will quit."
- DatePicker (custom hand-drawn style)
- Decorative illustration (hourglass_stars.png)
- "Start Journey" button

---

### 2. Home Tab

#### 2.1 Timer View (Main Home)
**Layout:**
- Status bar standard iOS
- Title: "Non-Smoker for"
- Large Timer Display:
  - Format: "X day XX hrs XX min XX sec"
  - Large numbers with hand-drawn style
  - Subtle tick animation
- Statistics Cards (HandDrawnCard):
  - Card 1: Cigarettes not smoked
    - Icon: cigarette_crossed.png
    - Number: "24 Cigarettes not smoked"
  - Card 2: Money saved
    - Icon: money_bag.png
    - Number: "Money saved $32.75"
- Bottom spacing for tab bar

**Animations:**
- Timer updates every second with spring animation
- Numbers flip/scale when changing

#### 2.2 Achievements Grid View
**Layout:**
- Title: "Achievements"
- Badge count: "(1/82)"
- Info text: "Click on an award and share your success with friends, family"
- ScrollView with Grid (2 columns):
  - Achievement badges (HandDrawnBadge)
  - Locked badges show lock_icon.png overlay
  - Unlocked badges are colorful
- Tap to open Achievement Detail

#### 2.3 Achievement Detail View
**Layout:**
- Large badge illustration
- Achievement title
- Description: "5 cigarettes avoided"
- Status:
  - If unlocked: Date/time unlocked, "You did it!", Share button
  - If locked: Countdown timer "It's just a matter of time: X days XX hrs XX min XX sec"
- Close button
- Confetti animation on unlock

#### 2.4 Reasons Card View
**Layout:**
- Title: "100 Reasons To Stop"
- Subtitle: "When you crave, 100 reasons will motivate you not to smoke"
- Card deck visualization
- Large card with reason text
- Character illustration (reasons_character_why.png)
- Swipe to next card gesture
- Card flip animation

---

### 3. Info Tab

#### 3.1 Health Progress View
**Layout:**
- Title: "Health Progress"
- ScrollView with progress rows:
  1. Blood pressure decreases
     - Icon: heart_icon.png
     - HandDrawnProgressBar showing 89%
     - Label: "89%"
  2. Heart frequency decreases
     - Icon: pulse_icon.png
     - Progress: 70%
  3. Oxygen content in blood
     - Icon: blood_icon.png
     - Progress: 70%
  4. Lungs regeneration
     - Icon: lungs_icon.png
     - Progress: (based on time)
- Each row is a HandDrawnCard
- Progress animates on appear

#### 3.2 Knowledge View
**Layout:**
- Title: "Knowledge"
- List of chapters (HandDrawnCard):
  - "Chapter 1: Willpower"
  - "Chapter 2: Withdrawal"
  - "Chapter 3: Trigger"
  - "Chapter 4: Stress"
  - "Chapter 5: About Smoking"
- Each card has book_icon.png and chevron_right.svg
- Tap to open chapter content

#### 3.3 Chapter Detail View
**Layout:**
- Back button
- Chapter title
- ScrollView with content text
- Illustrations throughout
- Hand-drawn section dividers

#### 3.4 10 Tips View
**Layout:**
- Title: "10 Tips"
- Numbered list of tip cards:
  - "Tip 1: Withdrawal symptoms strategy"
  - "Tip 2: Avoid situation"
  - etc.
- Each card expandable/collapsible
- Content in hand-drawn style

---

### 4. Participation Tab

#### 4.1 Virtual Lighter View
**Layout:**
- Centered large lighter illustration (virtual_lighter.png)
- Interactive elements:
  - Tap anywhere to open/close
  - Flame appears (lighter_flame.png)
  - Sound effect plays
  - Haptic feedback
- Instruction text: "Tap anywhere to toggle open/close"
- Settings toggles: Sound ON/OFF, Haptic ON/OFF

#### 4.2 Cravings Chart View
**Layout:**
- Title: "Cravings"
- Hand-drawn pie chart showing trigger distribution
- Legend list below:
  - "Driving a car: 1"
  - "Taking class: 7"
  - "Just drank alcohol: 0"
  - "Bored: 2"
  - "Alone doing nothing: 4"
- Each legend item has color indicator
- Tap to add craving record
- Chart animates on load

#### 4.3 Saving Goals View
**Layout:**
- Title: "Saving Goals"
- List of goal cards (HandDrawnCard):
  - Product name: "Macbook"
  - Progress bar showing: $32.75 / $2000
  - Thumbnail image
- "+" button (plus_button.png) to add new goal
- Empty state: "Add your first saving goal!"

#### 4.4 Add Goal View (Modal)
**Layout:**
- Title: "Add Saving Goal"
- Text input: Goal name
- Text input: Target amount
- Optional: Image picker
- "Save" button
- "Cancel" button

#### 4.5 Settings/Profile View
**Layout:**
- Profile section:
  - Avatar (profile_avatar_default.png or custom)
  - Quote: "'Be a smart Ash - Don't Start.'"
- Settings list (HandDrawnCard):
  - Stop time: "Nov 4, 2025 12:57 AM" (editable)
  - Cigarettes/day: "20" (editable)
  - Per pack: "20" (editable)
  - Price/Pack: "$20.00" (editable)
  - Notifications: Toggle
  - Sound: Toggle
  - Haptic: Toggle
  - Help (chevron_right.svg)
  - Privacy & Terms (chevron_right.svg)
- App version at bottom

#### 4.6 BubbleLo Game View
**Layout:**
- Full screen bubble wand (bubble_wand.png)
- Long press to blow bubbles
- Bubbles float up and pop
- Sound effects
- Haptic feedback
- Instruction: "Long press to shoot bubbles"
- Close button

---

## 🎭 Animation Specifications

### Global Animations

**Page Transitions:**
- Style: Slide from right with fade
- Duration: 0.3s
- Easing: Spring (response: 0.3, damping: 0.7)

**Modal Presentations:**
- Style: Scale from 0.8 with fade
- Duration: 0.4s
- Easing: Spring (response: 0.4, damping: 0.8)

**Button Taps:**
- Scale: 0.95
- Rotation: ±2°
- Duration: 0.1s
- Haptic: Light impact

### Specific Animations

**Timer Numbers:**
- Change: Spring animation with bounce
- Duration: 0.5s
- Scale: 1.0 → 1.2 → 1.0

**Achievement Unlock:**
- Confetti explosion
- Badge scale: 0 → 1.2 → 1.0
- Sparkle effects
- Celebration sound
- Success haptic

**Progress Bars:**
- Animate from 0 to value on appear
- Duration: 1.0s
- Easing: Ease-in-out

**Card Flips:**
- 3D rotation on Y-axis
- Duration: 0.6s
- Easing: Ease-in-out

**Wiggle Effect (Hand-drawn feel):**
- Subtle rotation: ±1°
- Subtle position offset: ±0.5pt
- Duration: 0.1s
- Random trigger: Every 3-5s

---

## 💾 Data Models

### UserProfile
```swift
@Model
class UserProfile {
    var id: UUID
    var smokingType: SmokingType // .smoke, .vape, .both
    var stopDate: Date
    var cigarettesPerDay: Int?
    var cigarettesPerPack: Int?
    var pricePerPack: Double?
    var puffsPerDay: Int?
    var mlPerPod: Double?
    var pricePerPod: Double?
    var currency: String
    var notificationsEnabled: Bool
    var soundEnabled: Bool
    var hapticEnabled: Bool
    var createdAt: Date
}
```

### Achievement
```swift
@Model
class Achievement {
    var id: String
    var title: String
    var description: String
    var requirement: Int // Number needed to unlock
    var requirementType: RequirementType // .cigarettesAvoided, .daysWithout, etc.
    var imageName: String
    var isUnlocked: Bool
    var unlockedAt: Date?
    var order: Int
}

enum RequirementType {
    case cigarettesAvoided
    case daysWithout
    case hoursOfLife
    case moneySaved
}
```

### HealthMilestone
```swift
struct HealthMilestone {
    let title: String
    let description: String
    let hoursRequired: Int
    let iconName: String
}
```

### SavingGoal
```swift
@Model
class SavingGoal {
    var id: UUID
    var name: String
    var targetAmount: Double
    var imageName: String?
    var createdAt: Date
}
```

### CravingRecord
```swift
@Model
class CravingRecord {
    var id: UUID
    var timestamp: Date
    var trigger: String
    var note: String?
}
```

---

## 🔔 Notifications

### Notification Types

1. **Daily Milestone** - 24 hours after stop time
   - Title: "You made it through day X!"
   - Body: "You've saved $XX.XX and avoided XX cigarettes"

2. **Achievement Unlocked** - When achievement is earned
   - Title: "New Achievement Unlocked!"
   - Body: "[Achievement Name]"

3. **Encouragement** - Random times during the day
   - Title: "Stay Strong!"
   - Body: "You're doing great. Keep it up!"

4. **Craving Support** - User can trigger
   - Title: "You can do this!"
   - Body: "The craving will pass in 3-5 minutes"

---

## 🧪 Testing Checklist

### Phase 1 - MVP Testing
- [ ] Onboarding flow completes successfully
- [ ] User data saves correctly
- [ ] Timer starts from correct date/time
- [ ] Timer updates every second accurately
- [ ] Statistics calculate correctly
- [ ] App persists data after restart
- [ ] Works on different iPhone screen sizes

### Design System Testing
- [ ] HandDrawnButton renders correctly
- [ ] HandDrawnCard displays properly
- [ ] HandDrawnProgressBar animates smoothly
- [ ] HandDrawnTextField accepts input
- [ ] All components work in light/dark mode (if supporting dark mode)

---

## 📦 Dependencies

### iOS Frameworks
- SwiftUI (UI framework)
- SwiftData (Data persistence)
- Charts (for pie charts and graphs)
- UserNotifications (Local notifications)
- AVFoundation (Sound effects)
- UIKit (Haptic feedback)

### Third-party (Optional)
- None required for MVP
- Consider later: ConfettiSwiftUI for celebrations

---

## 🚀 Development Timeline

### Week 1-2: Foundation & Design System
- [x] Project setup
- [ ] Design system components
  - [ ] HandDrawnButton
  - [ ] HandDrawnCard
  - [ ] HandDrawnTextField
  - [ ] HandDrawnProgressBar
  - [ ] HandDrawnBadge
- [ ] Color and font constants
- [ ] Basic utilities and extensions

### Week 3-4: Onboarding & Core Features
- [ ] Onboarding flow
  - [ ] WelcomeView
  - [ ] TypeSelectionView
  - [ ] DataInputView
  - [ ] StopDateView
- [ ] Data models
- [ ] SwiftData setup
- [ ] UserProfile creation

### Week 5-6: Home Tab
- [ ] TimerView with real-time updates
- [ ] StatisticsCardView
- [ ] Timer calculations
- [ ] Money saved calculations
- [ ] Cigarettes avoided calculations

### Week 7-8: Extended Features (Phase 2)
- [ ] Achievements system
- [ ] Health progress view
- [ ] 100 Reasons card deck
- [ ] Saving goals

### Week 9-10: Info & Participation Tabs
- [ ] Knowledge base
- [ ] 10 Tips
- [ ] Virtual lighter
- [ ] Cravings tracker
- [ ] Settings view

### Week 11-12: Polish & Testing
- [ ] Animations refinement
- [ ] Illustration integration
- [ ] Sound effects
- [ ] Haptic feedback
- [ ] Bug fixes
- [ ] Performance optimization
- [ ] TestFlight beta

---

## 📝 Content Planning

### 100 Reasons To Stop (Sample)
1. Your sense of smell will return
2. Food will taste better
3. Your skin will look healthier
4. You'll save money
5. You'll breathe easier
... (96 more reasons to be written)

### Knowledge Base Chapters
1. **Willpower** - Understanding and building willpower
2. **Withdrawal** - What to expect and how to cope
3. **Trigger** - Identifying and avoiding triggers
4. **Stress** - Managing stress without smoking
5. **About Smoking** - Facts about smoking and health

### 10 Tips (Sample)
1. Withdrawal symptoms strategy
2. Avoid triggering situations
3. Stay hydrated
4. Exercise regularly
5. Find a support buddy
... (5 more tips)

---

## 🎨 Brand Guidelines

### Voice & Tone
- **Encouraging** - Always positive and supportive
- **Friendly** - Casual, like a caring friend
- **Motivational** - Celebrate every win, big or small
- **Non-judgmental** - No shame, only support
- **Playful** - Use humor and cute illustrations

### Copy Style
- Use "you" and "your" (second person)
- Keep sentences short and simple
- Use exclamation points for excitement!
- Avoid medical jargon
- Focus on benefits, not negatives

---

## 🔐 Privacy & Data

### Data Storage
- All data stored locally using SwiftData
- No cloud sync in MVP
- No user accounts required
- No data collection or analytics

### Future Considerations
- Optional iCloud sync
- Anonymous usage analytics
- Social features with privacy controls

---

## 📄 License & Credits

**Developer:** Tina Jiang  
**Design:** Hand-drawn illustrations by [Artist Name]  
**App Icon:** [To be designed]  

---

## 🎯 Success Metrics (Post-Launch)

- Daily active users
- Average session time
- Longest streak maintained
- Achievement unlock rate
- App rating and reviews
- User retention (Day 7, Day 30)

---

**Document Version:** 1.0  
**Last Updated:** November 7, 2025  
**Status:** Ready for Implementation

