# Android App Specification — PocketFix

## 1. App Overview

**App Name:** PocketFix  
**Tagline:** Fix Small Problems, One Step at a Time  
**Platform:** Android  
**Language:** English  
**Primary Category:** Utilities / Productivity  
**Recommended Technology:** Kotlin + Jetpack Compose  
**Minimum Android Version:** Android 8.0 (API 26)  
**Target Android Version:** Latest stable Android SDK available during development

### Core Idea

PocketFix is a lightweight offline-first Android utility that helps users solve everyday household and personal problems through short, guided, step-by-step procedures.

Examples:

- Remove a coffee stain from fabric
- Fix a loose screw
- Unclog a simple sink
- Clean a dirty keyboard
- Remove odor from shoes
- Organize a messy cable setup
- Troubleshoot a Wi-Fi connection
- Prepare an emergency car checklist
- Clean phone charging ports safely
- Fix common home-office problems

The app is intentionally designed to be fast and practical. A user should be able to open the app, search for a problem, and start a solution in less than 10 seconds.

---

# 2. Product Goals

1. Provide practical solutions without requiring an internet connection.
2. Reduce complicated instructions into small actionable steps.
3. Make each procedure easy to scan while doing the task.
4. Allow users to bookmark frequently used procedures.
5. Track recently opened procedures.
6. Let users mark steps as completed.
7. Allow users to create custom personal procedures.
8. Keep the interface visually clean and distraction-free.

---

# 3. Brand Identity

## 3.1 Visual Direction

The brand should feel:

- Practical
- Friendly
- Reliable
- Modern
- Lightweight
- Helpful

Avoid an overly corporate appearance.

## 3.2 Primary Colors

### Primary
`#2563EB` — Fix Blue

### Secondary
`#14B8A6` — Solution Teal

### Accent
`#F59E0B` — Attention Amber

### Background
`#F8FAFC`

### Surface
`#FFFFFF`

### Primary Text
`#0F172A`

### Secondary Text
`#64748B`

### Error
`#DC2626`

Use the colors consistently across buttons, badges, icons, progress indicators, and illustrations.

---

# 4. App Icon

## Icon Name

**PocketFix Icon**

## Icon Concept

Create a modern rounded-square Android icon.

The central symbol should be:

- A simplified white wrench
- Combined with a small check mark
- Inside a blue circular/rounded shape
- With a subtle teal accent

The wrench represents fixing problems.  
The check mark represents a completed solution.

## Icon Style

- Minimal vector design
- No text
- No tiny details
- High contrast
- Recognizable at small sizes
- Material-inspired
- Rounded geometry

## Adaptive Icon

Create:

- Foreground vector
- Background layer
- Monochrome icon where supported
- Launcher icon
- Play Store icon

Generate all required Android launcher densities.

---

# 5. Main Navigation

Use a bottom navigation bar with 4 destinations:

1. **Home**
2. **Explore**
3. **Saved**
4. **Profile**

Use simple Material icons.

Suggested icons:

- Home → `home`
- Explore → `grid_view`
- Saved → `bookmark`
- Profile → `person`

---

# 6. Application Workflow

## 6.1 First Launch

### Screen: Welcome

Display:

- PocketFix logo
- App name
- Tagline
- Short explanation

Text:

> Solve everyday problems with simple, practical steps.

Buttons:

- `Get Started`

Secondary action:

- `Skip`

The app must remain fully usable without account creation.

---

# 7. Home Screen

## Purpose

Give immediate access to common solutions.

### Layout

Top section:

- Greeting
- Search field
- Notification/help icon

Example:

> What do you need to fix?

Search placeholder:

> Search a problem...

### Quick Categories

Horizontal category chips:

- Home
- Cleaning
- Tech
- Car
- Office
- Personal
- Emergency

### Popular Fixes

Card grid/list containing:

- Thumbnail/icon
- Problem title
- Estimated time
- Difficulty
- Number of steps

Example:

**Remove Coffee Stain**

`5 min` · `Easy`

### Continue Fixing

Show the last opened procedure.

Example:

> Continue: Clean a Laptop Keyboard

Progress:

`4 / 7 steps`

CTA:

`Continue`

### Daily Fix

Show one recommended practical solution.

---

# 8. Search Workflow

## Screen: Search

When the user taps the search box:

1. Expand search field.
2. Show recent searches.
3. Show search suggestions.
4. Filter procedures in real time.

Examples:

Search:

`keyboard`

Results:

- Clean a Laptop Keyboard
- Fix a Sticky Keyboard Key
- Remove Dust from a Mechanical Keyboard

### Empty State

Display:

> We couldn't find a fix for that yet.

Buttons:

- `Browse Categories`
- `Create Custom Fix`

---

# 9. Explore Screen

## Purpose

Browse all procedures by category.

### Category Cards

Each category should include:

- Icon
- Name
- Number of fixes

Categories:

### Home
Cleaning, furniture, kitchen, bathroom, organization

### Cleaning
Clothes, surfaces, stains, odor, tools

### Tech
Phones, laptops, Wi-Fi, cables, accessories

### Car
Interior, basic maintenance, emergency preparation

### Office
Desk setup, cable management, printer troubleshooting

### Personal
Daily organization, travel preparation, simple routines

### Emergency
Power outage, lost items, basic preparedness, emergency checklists

---

# 10. Fix Detail Screen

This is the core experience.

## Header

Display:

- Back button
- Bookmark button
- More button

## Hero Area

Show:

- Problem title
- Short description
- Difficulty badge
- Estimated time
- Required items count

Example:

**Clean a Laptop Keyboard**

> Remove dust and debris without damaging the keyboard.

Metadata:

`Easy` · `10 min` · `6 steps`

---

# 11. Required Items

Display a checklist.

Example:

- Microfiber cloth
- Soft brush
- Compressed air
- Isopropyl alcohol

Each item should have:

- Icon
- Name
- Optional quantity
- Optional safety note

---

# 12. Safety Section

Safety information must appear before potentially risky procedures.

Example:

### Safety First

- Turn off and unplug the device.
- Do not spray liquid directly onto electronics.
- Use only a lightly dampened cloth.

Use an amber or warning-style card.

---

# 13. Step-by-Step Workflow

Each procedure consists of individual steps.

Every step should contain:

- Step number
- Short title
- Explanation
- Optional illustration
- Optional timer
- Optional warning
- Completion checkbox/button

Example:

## Step 1 — Power Off

Turn off the laptop and disconnect the charger.

CTA:

`Mark Complete`

After marking complete:

- Step becomes visually completed.
- Progress indicator updates.
- Automatically scroll to the next step.

---

# 14. Progress System

At the top of the procedure:

`Step 3 of 7`

Progress bar:

`██████░░░`

When all steps are complete:

Display a completion screen.

### Completion Screen

Title:

> Nice! Fix Completed.

Show:

- Total time
- Steps completed
- Completion date

Buttons:

- `Done`
- `Save to Favorites`
- `Try Another Fix`

---

# 15. Bookmark Workflow

When user taps the bookmark icon:

- Save procedure locally.
- Show snackbar:

> Saved to your fixes.

Saved items appear in the **Saved** tab.

---

# 16. Saved Screen

Sections:

### Favorites

User-bookmarked fixes.

### Recently Completed

Recently completed procedures.

### Recently Viewed

Recently opened procedures.

Each card includes:

- Title
- Category
- Difficulty
- Duration
- Progress if unfinished

---

# 17. Profile Screen

Profile should be lightweight because authentication is optional.

Display:

- Profile avatar
- Local display name
- Statistics
- Preferences
- Custom fixes
- About
- Privacy
- Export/Import

Example statistics:

**12** Fixes Completed  
**8** Favorites  
**3h 20m** Estimated Time Saved

---

# 18. Custom Fix Workflow

Users can create their own procedures.

### Screen: Create Custom Fix

Fields:

- Fix title
- Category
- Description
- Difficulty
- Estimated duration
- Required items
- Safety notes
- Steps
- Optional image

Each step can contain:

- Step title
- Step description
- Optional photo
- Optional timer

Buttons:

- `Save Draft`
- `Save Fix`

Custom fixes must work offline.

---

# 19. Edit Custom Fix

Users can:

- Edit title
- Edit category
- Reorder steps
- Edit instructions
- Add/remove images
- Add/remove items
- Change difficulty
- Change duration
- Delete procedure

For destructive actions, require confirmation.

Example dialog:

> Delete this custom fix?

Buttons:

`Cancel`  
`Delete`

---

# 20. Timer Feature

Some fixes need timed actions.

Example:

> Leave the cleaning solution for 5 minutes.

The step can display:

`Start 05:00 Timer`

Timer behavior:

1. User taps Start.
2. Countdown appears.
3. User can pause/resume.
4. User can reset.
5. Completion notification appears.
6. Step remains available until manually completed.

Timer must continue correctly when the app is backgrounded.

Use Android-compatible lifecycle-aware timer logic rather than a UI-only countdown.

---

# 21. Search and Filtering

Support:

- Keyword search
- Category filter
- Difficulty filter
- Duration filter
- Saved-only filter
- Completed-only filter

Difficulty values:

- Easy
- Medium
- Advanced

Duration values:

- Under 5 min
- 5–15 min
- 15–30 min
- Over 30 min

---

# 22. Offline-First Architecture

The initial version must work without an internet connection.

Bundled content:

- Categories
- Procedures
- Icons
- Illustrations
- Default configuration

User data is stored locally.

Recommended database:

**Room Database**

Recommended local storage:

- Room for structured data
- DataStore for preferences
- App-private files for user images

---

# 23. Suggested Data Model

## Fix

Fields:

- `id`
- `title`
- `slug`
- `description`
- `categoryId`
- `difficulty`
- `estimatedMinutes`
- `isOfficial`
- `isFavorite`
- `createdAt`
- `updatedAt`

## FixStep

Fields:

- `id`
- `fixId`
- `stepOrder`
- `title`
- `description`
- `imageUri`
- `timerSeconds`
- `warning`
- `isRequired`

## FixItem

Fields:

- `id`
- `fixId`
- `name`
- `quantity`
- `note`

## Category

Fields:

- `id`
- `name`
- `description`
- `icon`
- `sortOrder`

## Completion

Fields:

- `id`
- `fixId`
- `completedAt`
- `durationSeconds`

## StepProgress

Fields:

- `id`
- `fixId`
- `stepId`
- `completed`
- `updatedAt`

## RecentView

Fields:

- `id`
- `fixId`
- `lastViewedAt`

## UserPreference

Fields:

- `key`
- `value`

---

# 24. Recommended Android Architecture

Use:

- Kotlin
- Jetpack Compose
- Material 3
- Navigation Compose
- ViewModel
- StateFlow
- Room
- DataStore
- Kotlin Coroutines
- AndroidX Lifecycle

Recommended pattern:

**Clean Architecture + MVVM**

Layers:

### Presentation
- Compose screens
- UI state
- ViewModels

### Domain
- Use cases
- Business rules

### Data
- Room
- Repositories
- Local data sources

---

# 25. Project Structure

Use a maintainable structure such as:

```text
app/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── pocketfix/
│       │           ├── data/
│       │           │   ├── local/
│       │           │   ├── repository/
│       │           │   └── model/
│       │           ├── domain/
│       │           │   ├── model/
│       │           │   └── usecase/
│       │           ├── ui/
│       │           │   ├── components/
│       │           │   ├── navigation/
│       │           │   ├── screens/
│       │           │   └── theme/
│       │           └── PocketFixApp.kt
│       │
│       └── res/
│           ├── drawable/
│           ├── mipmap/
│           ├── values/
│           └── xml/
│
├── docs/
│   ├── index.html
│   ├── screenshots/
│   ├── architecture.html
│   └── workflow.html
│
├── README.md
└── ...
```

---

# 26. Documentation Requirement

The AI that builds this application MUST also generate complete project documentation.

Documentation must be stored INSIDE the application repository.

Required folder:

```text
/docs/
```

The documentation MUST be HTML.

Do NOT create documentation only as Markdown.

---

# 27. Required HTML Documentation

Create:

```text
docs/index.html
docs/architecture.html
docs/workflow.html
docs/database.html
docs/screens.html
docs/testing.html
```

## docs/index.html

Include:

- App overview
- Logo
- App icon
- Main features
- Technology stack
- Navigation
- Screens
- Architecture overview
- Database overview
- Test status
- Build instructions

---

# 28. Screenshot Documentation

The AI MUST produce screenshots of the implemented Android application.

Store them in:

```text
docs/screenshots/
```

Required screenshots should include at minimum:

1. Welcome screen
2. Home screen
3. Explore screen
4. Search screen
5. Fix detail screen
6. Safety warning
7. Step-by-step screen
8. Timer screen
9. Completion screen
10. Saved screen
11. Profile screen
12. Create Custom Fix screen
13. Edit Custom Fix screen
14. Settings screen

Use real screenshots from the running application whenever possible.

Do NOT use placeholder images when actual application screenshots can be generated.

---

# 29. HTML Screenshot Gallery

In `docs/screens.html`, create a responsive gallery.

Each screenshot should contain:

- Screenshot image
- Screen name
- Screen purpose
- Main interactions
- Navigation destination

Example:

```html
<figure>
  <img src="screenshots/home.png" alt="PocketFix Home Screen">
  <figcaption>
    <strong>Home Screen</strong>
    <p>Provides quick search, categories, popular fixes, and recent activity.</p>
  </figcaption>
</figure>
```

---

# 30. Documentation Design

Documentation itself should look professional.

Use:

- Responsive HTML
- CSS
- Cards
- Navigation sidebar
- Code blocks
- Tables
- Screenshot gallery
- Light theme
- Blue/teal PocketFix branding

Documentation must work locally without a web server.

All CSS should preferably be embedded or stored in:

```text
docs/assets/
```

Do not depend on external CDNs unless absolutely necessary.

---

# 31. README Requirements

The repository root must contain a `README.md`.

Include:

- Product overview
- Features
- Screens
- Tech stack
- Architecture
- Database schema
- Build instructions
- Test instructions
- Release instructions
- Screenshot documentation link
- Known limitations
- Future roadmap

---

# 32. Accessibility

The application must support:

- Screen readers
- Content descriptions
- Minimum touch target sizes
- Sufficient color contrast
- Dynamic font scaling
- Clear focus states
- Semantic UI labels

Do not use color as the only way to communicate status.

---

# 33. UI / UX Rules

Use Material 3 but customize it enough to create a distinctive visual identity.

Rules:

- Rounded cards
- Generous spacing
- Large readable titles
- Clear hierarchy
- Minimal visual clutter
- Consistent iconography
- Smooth navigation
- No unnecessary animations
- No intrusive dialogs

Use subtle animations for:

- Screen transitions
- Step completion
- Bookmark action
- Progress changes
- Completion celebration

Animations must respect reduced-motion accessibility preferences where possible.

---

# 34. Error Handling

All errors should have human-readable messages.

Example:

> Something went wrong while saving this fix.

Do not expose:

- Stack traces
- SQL errors
- Internal exception names
- Debug information

---

# 35. Empty States

Every list screen must have a useful empty state.

Example:

### Saved

> You haven't saved any fixes yet.

CTA:

`Explore Fixes`

### Custom Fixes

> Create your first personal fix.

CTA:

`Create Custom Fix`

---

# 36. Permissions

Avoid unnecessary permissions.

Expected permissions:

- Notifications only if timer reminders use notifications
- Photo/media access only when required for custom fix images
- Camera only if the custom-fix image workflow supports taking photos

Do not request permissions on first launch unless necessary.

Request permissions contextually.

---

# 37. Notifications

Optional local notifications:

### Timer Completed

> Your PocketFix timer is complete.

### Resume Reminder

Only if the user explicitly enables reminders.

Never send promotional notifications by default.

---

# 38. Settings

Settings screen should include:

### Preferences

- Theme
  - System
  - Light
  - Dark

- Haptic Feedback
- Notifications
- Start Screen
- Default Difficulty Filter

### Data

- Export Data
- Import Data
- Clear History
- Delete Custom Fixes

### About

- Version
- Licenses
- Privacy
- Documentation

---

# 39. Data Export

Allow local export of user-created data.

Recommended format:

```json
{
  "version": 1,
  "customFixes": [],
  "favorites": [],
  "history": []
}
```

Use Android Storage Access Framework for file selection.

---

# 40. Testing Requirements

The AI MUST implement tests.

## Unit Tests

Test:

- Search logic
- Filtering
- Bookmark logic
- Progress calculation
- Timer state
- Completion tracking
- Custom fix validation

## UI Tests

Test:

- Navigation
- Search
- Opening a fix
- Completing steps
- Saving a fix
- Creating a custom fix
- Editing a custom fix

## Accessibility Checks

Check:

- Content descriptions
- Text scaling
- Touch target sizes
- Contrast
- Navigation semantics

---

# 41. Build Requirements

Use Gradle Kotlin DSL.

The project must build successfully with:

```bash
./gradlew assembleDebug
```

Also provide:

```bash
./gradlew test
```

and:

```bash
./gradlew connectedDebugAndroidTest
```

when an Android test environment is available.

The generated APK should be available under the normal Gradle build output.

---

# 42. CI/CD

Create a GitHub Actions workflow:

```text
.github/workflows/android.yml
```

Workflow requirements:

1. Checkout repository
2. Set up JDK
3. Set up Android SDK
4. Restore Gradle cache
5. Run unit tests
6. Run lint
7. Build debug APK
8. Upload APK as workflow artifact

Do not commit secrets.

---

# 43. Seed Content

The initial release should ship with at least 30 official fixes.

Suggested examples:

### Home

- Fix a Loose Cabinet Handle
- Remove Water Rings from Wood
- Stop a Squeaky Door
- Fix a Loose Drawer
- Remove Wall Scuff Marks

### Cleaning

- Remove Coffee Stains
- Remove Ink from Fabric
- Remove Shoe Odor
- Clean a Greasy Surface
- Clean a Stainless Steel Sink

### Tech

- Clean a Laptop Keyboard
- Clean a Phone Charging Port
- Troubleshoot Wi-Fi
- Fix Bluetooth Connection Problems
- Free Up Phone Storage

### Car

- Remove Fog From Mirrors
- Clean Dashboard Dust
- Prepare an Emergency Car Kit
- Check Tire Pressure
- Organize a Car Trunk

### Office

- Organize Desk Cables
- Fix a Paper Jam
- Clean a Monitor Safely
- Improve Desk Lighting
- Organize Office Supplies

### Personal

- Pack a One-Day Bag
- Prepare a Travel Checklist
- Organize Daily Tasks
- Create a Morning Routine
- Prepare for a Power Outage

---

# 44. Content Safety

The app should not present dangerous instructions casually.

For potentially hazardous topics:

- Clearly label warnings.
- Recommend professional assistance when appropriate.
- Do not provide dangerous electrical, chemical, medical, or mechanical procedures beyond safe consumer-level guidance.
- Do not encourage bypassing safety mechanisms.
- Avoid instructions involving dangerous chemicals or high-voltage electrical work.

The content system should support a `safetyLevel` property for future expansion.

Suggested values:

- `SAFE`
- `CAUTION`
- `PROFESSIONAL_REQUIRED`

---

# 45. Analytics

The first version should avoid mandatory third-party analytics.

Use only local statistics such as:

- Fixes viewed
- Fixes completed
- Time spent
- Favorites

Design the architecture so analytics can be added later without rewriting the entire application.

---

# 46. Performance Requirements

Target:

- Fast cold start
- Smooth scrolling
- No visible UI blocking
- Efficient image loading
- Minimal memory usage
- Offline operation

Avoid loading all large images into memory at once.

---

# 47. App Navigation Map

```text
Welcome
   |
   v
Home
 ├── Search
 ├── Category
 │    └── Fix List
 │         └── Fix Detail
 │              ├── Steps
 │              ├── Timer
 │              ├── Complete
 │              └── Save
 │
 ├── Explore
 │    └── Category
 │         └── Fix Detail
 │
 ├── Saved
 │    └── Fix Detail
 │
 └── Profile
      ├── Custom Fixes
      │    ├── Create
      │    └── Edit
      ├── Statistics
      ├── Settings
      ├── Export
      └── About
```

---

# 48. Final AI Development Instruction

Build the complete **PocketFix** Android application according to this specification.

The implementation must be production-quality rather than a visual mockup.

Requirements:

- Use Kotlin.
- Use Jetpack Compose.
- Use Material 3.
- Use Room.
- Use DataStore where appropriate.
- Use clean architecture and MVVM.
- Make the app offline-first.
- Implement all major workflows described above.
- Use realistic seed content.
- Implement navigation.
- Implement search.
- Implement filtering.
- Implement favorites.
- Implement step progress.
- Implement completion history.
- Implement timer behavior.
- Implement custom fixes.
- Implement edit/delete workflows.
- Implement settings.
- Implement local export/import.
- Implement accessible UI.
- Implement tests.
- Implement GitHub Actions CI.
- Generate the PocketFix app icon and launcher assets.
- Use English throughout the application UI.

Do not leave important screens as placeholders.

---

# 49. Mandatory Documentation Generation Instruction

After implementing the application, the AI MUST generate the project documentation automatically.

The final repository must contain:

```text
/docs/
├── index.html
├── architecture.html
├── workflow.html
├── database.html
├── screens.html
├── testing.html
├── screenshots/
│   ├── welcome.png
│   ├── home.png
│   ├── explore.png
│   ├── search.png
│   ├── fix-detail.png
│   ├── safety.png
│   ├── steps.png
│   ├── timer.png
│   ├── completion.png
│   ├── saved.png
│   ├── profile.png
│   ├── create-custom-fix.png
│   ├── edit-custom-fix.png
│   └── settings.png
└── assets/
    └── styles.css
```

The documentation must use screenshots from the actual implemented application.

The documentation must explain:

- What the app does
- Why the app exists
- Complete user workflow
- Every screen
- Every major button
- Navigation structure
- Database structure
- Architecture
- Important implementation decisions
- Testing
- Build process
- Known limitations
- Future improvements

The screenshot gallery must be visually polished and responsive.

---

# 50. Definition of Done

The project is considered complete only when:

- [ ] The Android project opens successfully.
- [ ] The app builds successfully.
- [ ] The debug APK is generated.
- [ ] Main navigation works.
- [ ] Search works.
- [ ] Categories work.
- [ ] Fix details work.
- [ ] Step completion works.
- [ ] Progress works.
- [ ] Timers work.
- [ ] Favorites work.
- [ ] History works.
- [ ] Custom fixes work.
- [ ] Editing custom fixes works.
- [ ] Delete confirmation works.
- [ ] Settings work.
- [ ] Export/import works.
- [ ] Offline mode works.
- [ ] Accessibility basics are implemented.
- [ ] Unit tests exist.
- [ ] UI tests exist where practical.
- [ ] GitHub Actions workflow exists.
- [ ] PocketFix icon assets exist.
- [ ] At least 30 seed fixes are included.
- [ ] HTML documentation exists inside `/docs/`.
- [ ] Real application screenshots exist inside `/docs/screenshots/`.
- [ ] `docs/index.html` links to all documentation sections.
- [ ] The repository README explains setup and development.
- [ ] No critical feature remains a placeholder.

