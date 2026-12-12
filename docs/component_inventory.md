# Component Inventory

Generated from a read-only scan of 21 Flutter apps. Source apps are references only; no source app was modified.

## Inventory

### 1. Button System

- Component Name: Button / CTA / Action Button
- Description: Primary, secondary, outline, text, danger and loading buttons.
- Source Apps: Laundry, Meditation, Workout, Meal Planner, Field Service, Travel Approval, Pet Care, Home Services, Habit Tracker, and others.
- Usage Frequency Estimate: 61 files / 19 apps
- Final Altayo Component Name: `AltayoButton`
- Clean API: `label`, `onPressed`, `variant`, `size`, `loading`, `fullWidth`, `leading`, `trailing`
- Variants: `primary`, `secondary`, `outline`, `text`, `danger`
- Dependencies: Flutter buttons, tokens
- Complexity: 2/5
- Reusability: 5/5

### 2. Icon Button

- Component Name: Icon action button
- Description: Notification, back, close, more, favorite, settings and toolbar actions.
- Source Apps: Gym, Pet Care, Taxi, Music Player, Grocery, Travel Approval
- Usage Frequency Estimate: high, seen throughout app bars/cards/lists
- Final Altayo Component Name: `AltayoIconButton`
- Clean API: `icon`, `onPressed`, `tone`, `semanticLabel`, `size`
- Variants: neutral, primary, danger, ghost
- Dependencies: Flutter icon button, `AltayoIcons`
- Complexity: 2/5
- Reusability: 5/5

### 3. Basic Card

- Component Name: Generic card shell
- Description: Shared surface for content cards, profile cards, settings cards and row groups.
- Source Apps: all 21 apps
- Usage Frequency Estimate: 147 card/list-like files / 21 apps
- Final Altayo Component Name: `AltayoCard`
- Clean API: `child`, `variant`, `title`, `subtitle`, `leading`, `trailing`, `footer`, `selected`, `onTap`
- Variants: basic, selectable, elevated, info, action
- Dependencies: tokens, Material card surface
- Complexity: 3/5
- Reusability: 5/5

### 4. Activity Tile

- Component Name: Activity/list row
- Description: Reusable row for transactions, bookings, tasks, jobs, appointments and notifications.
- Source Apps: Gym, Field Service, Pet Care, To-Do, Travel Approval, Laundry, Grocery
- Usage Frequency Estimate: 151 list/activity files / 14 apps
- Final Altayo Component Name: `AltayoActivityTile`
- Clean API: `title`, `subtitle`, `meta`, `leadingIcon`, `leadingTone`, `trailing`, `badge`, `onTap`, `onLongPress`
- Variants: compact, standard, with badge, with avatar
- Dependencies: badge, avatar/icon tokens
- Complexity: 3/5
- Reusability: 5/5

### 5. List Tile

- Component Name: Settings/list tile
- Description: Simple reusable row with leading/trailing slots.
- Source Apps: Settings/profile areas across Home Services, Pet Care, Grocery, Travel Approval, Gym
- Usage Frequency Estimate: high across settings/detail screens
- Final Altayo Component Name: `AltayoListTile`
- Clean API: `title`, `subtitle`, `leading`, `trailing`, `selected`, `enabled`, `onTap`
- Variants: dense, selected, disabled
- Dependencies: tokens
- Complexity: 2/5
- Reusability: 5/5

### 6. Text Input

- Component Name: Text field / form input
- Description: Generic field used for login, forms, notes, review and amount inputs.
- Source Apps: Pregnancy, Home Services, Baby Growth, Pet Care, Workout, Field Service
- Usage Frequency Estimate: 35 input files / 16 apps
- Final Altayo Component Name: `AltayoTextInput`
- Clean API: `controller`, `label`, `hint`, `variant`, `prefixIcon`, `suffixIcon`, `validator`, `onChanged`, `enabled`
- Variants: text, password, search, multiline, OTP
- Dependencies: Flutter form field
- Complexity: 3/5
- Reusability: 5/5

### 7. Search Field

- Component Name: Search bar/search header
- Description: Reusable search entry with prefix icon, clear action and optional filters.
- Source Apps: Laundry, Baby Growth, Music Player, Guided Breathing, Grocery, Travel Approval
- Usage Frequency Estimate: 48 search files / 16 apps
- Final Altayo Component Name: `AltayoTextInput(variant: search)` or `AltayoSearchField`
- Clean API: `controller`, `hint`, `onChanged`, `onSubmitted`, `onClear`, `trailing`
- Variants: field, header, overlay
- Dependencies: input tokens, icons
- Complexity: 3/5
- Reusability: 5/5

### 8. App Bar

- Component Name: Custom app bar
- Description: Standardized app header with title, back, actions, center title options.
- Source Apps: Pet Care, Habit Tracker, Meditation, Home Services, Flavor Craft
- Usage Frequency Estimate: 5 direct custom app bar files plus many screen-local app bars
- Final Altayo Component Name: `AltayoAppBar`
- Clean API: `title`, `titleWidget`, `leading`, `actions`, `centerTitle`
- Variants: standard, search, large, dashboard
- Dependencies: Material app bar internals
- Complexity: 2/5
- Reusability: 5/5

### 9. Bottom Navigation

- Component Name: Custom bottom bar
- Description: Standard bottom navigation with icon/label destinations.
- Source Apps: Pet Care, Habit Tracker, Meditation, Home Services, Flavor Craft, Pregnancy
- Usage Frequency Estimate: 5 custom bottom bars plus app-local navs
- Final Altayo Component Name: `AltayoBottomNavigation`
- Clean API: `items`, `currentIndex`, `onTap`
- Variants: standard, floating, minimal
- Dependencies: navigation tokens, icons
- Complexity: 3/5
- Reusability: 5/5

### 10. Tabs

- Component Name: Custom tab bar
- Description: Segmented content navigation for status/category views.
- Source Apps: Pet Care, Habit Tracker, Home Services, Flavor Craft
- Usage Frequency Estimate: 4 custom tab bars plus screen-local tabs
- Final Altayo Component Name: `AltayoTabs`
- Clean API: `tabs`, `selectedIndex`, `onChanged`, `variant`
- Variants: underline, pill, segmented
- Dependencies: tokens
- Complexity: 3/5
- Reusability: 4/5

### 11. Modal Sheet

- Component Name: Bottom sheet/modal shell
- Description: Shared modal container for filters, forms, details and action sheets.
- Source Apps: 18 apps
- Usage Frequency Estimate: 70 modal/sheet files / 18 apps
- Final Altayo Component Name: `AltayoModal.showSheet`
- Clean API: `context`, `builder`, `title`, `actions`, `scrollable`
- Variants: action sheet, form sheet, detail sheet
- Dependencies: Material bottom sheet internals, tokens
- Complexity: 3/5
- Reusability: 5/5

### 12. Dialog

- Component Name: Confirmation/detail dialog
- Description: Reusable confirmation, destructive and info dialogs.
- Source Apps: Travel Approval, To-Do, Workout, Pet Care, Taxi, Field Service
- Usage Frequency Estimate: medium/high
- Final Altayo Component Name: `AltayoDialog`
- Clean API: `title`, `message`, `tone`, `primaryAction`, `secondaryAction`, `icon`
- Variants: info, warning, danger, success
- Dependencies: buttons, icons
- Complexity: 3/5
- Reusability: 5/5

### 13. Empty State

- Component Name: Empty state
- Description: Empty search, empty queue, empty records, no results, no bookings.
- Source Apps: all 21 apps via custom error/empty patterns
- Usage Frequency Estimate: 41 feedback files / 21 apps
- Final Altayo Component Name: `AltayoEmptyState`
- Clean API: `title`, `message`, `icon`, `actionLabel`, `onAction`
- Variants: empty, no results, onboarding empty
- Dependencies: buttons, icons
- Complexity: 2/5
- Reusability: 5/5

### 14. Error State

- Component Name: Error widget
- Description: Network/image/route/general error fallback.
- Source Apps: all 21 apps include `custom_error_widget.dart`
- Usage Frequency Estimate: 21 duplicated files / 21 apps
- Final Altayo Component Name: `AltayoErrorState`
- Clean API: `title`, `message`, `actionLabel`, `onAction`
- Variants: network, not found, permission, generic
- Dependencies: empty state
- Complexity: 2/5
- Reusability: 5/5

### 15. Image

- Component Name: Custom image widget
- Description: Network image with loading/error fallback.
- Source Apps: all 21 apps include `custom_image_widget.dart`
- Usage Frequency Estimate: 21 duplicated files / 21 apps
- Final Altayo Component Name: `AltayoImage`
- Clean API: `imageUrl`, `width`, `height`, `fit`, `shape`, `semanticLabel`
- Variants: rectangle, rounded, circle
- Dependencies: image, skeleton, fallback icon
- Complexity: 3/5
- Reusability: 5/5

### 16. Icon

- Component Name: Custom icon widget
- Description: Central icon rendering and app token icon lookup.
- Source Apps: all 21 apps include `custom_icon_widget.dart`
- Usage Frequency Estimate: 21 duplicated files / 21 apps
- Final Altayo Component Name: `AltayoIcons` + `AltayoIcon`
- Clean API: `icon`, `tone`, `size`, `semanticLabel`
- Variants: neutral, primary, success, warning, error, info
- Dependencies: icon token registry
- Complexity: 2/5
- Reusability: 5/5

### 17. Avatar

- Component Name: Avatar/profile image
- Description: User, trainer, pet, driver, artist or account image.
- Source Apps: Gym, Pet Care, Taxi, Music, Home Services, Language Learning
- Usage Frequency Estimate: high
- Final Altayo Component Name: `AltayoAvatar`
- Clean API: `imageUrl`, `initials`, `icon`, `size`, `semanticLabel`
- Variants: small, medium, large
- Dependencies: image/icon tokens
- Complexity: 2/5
- Reusability: 5/5

### 18. Badge

- Component Name: Status badge
- Description: Confirmed, pending, overdue, completed, active, priority and count badges.
- Source Apps: Travel Approval, Gym, Pet Care, Field Service, To-Do, Pregnancy
- Usage Frequency Estimate: high
- Final Altayo Component Name: `AltayoBadge`
- Clean API: `label`, `tone`
- Variants: neutral, primary, success, warning, error, info
- Dependencies: tokens
- Complexity: 1/5
- Reusability: 5/5

### 19. Filter Chip Group

- Component Name: Filter chips
- Description: Category/status/sort filters with single or multi-select behavior.
- Source Apps: 17 apps
- Usage Frequency Estimate: 49 filter files / 17 apps
- Final Altayo Component Name: `AltayoFilterChipGroup`
- Clean API: `options`, `selectedValues`, `onChanged`, `multiSelect`, `spacing`, `runSpacing`
- Variants: single select, multi select
- Dependencies: chip component
- Complexity: 3/5
- Reusability: 5/5

### 20. Dashboard Section

- Component Name: Dashboard section card
- Description: Titled dashboard container with optional action and child content.
- Source Apps: Gym, Field Service, Workout, Baby Growth, Laundry, Pet Care
- Usage Frequency Estimate: 200 dashboard-like files / 20 apps
- Final Altayo Component Name: `AltayoDashboardSection`
- Clean API: `title`, `child`, `action`
- Variants: standard, compact
- Dependencies: card
- Complexity: 2/5
- Reusability: 5/5

### 21. Metric Card

- Component Name: Stats/summary card
- Description: Numeric summary with label, value, optional icon/badge.
- Source Apps: Field Service, Gym, Laundry, Baby Growth, Pregnancy, Meditation
- Usage Frequency Estimate: high
- Final Altayo Component Name: `AltayoMetricCard`
- Clean API: `label`, `value`, `icon`, `badge`
- Variants: plain, trend, progress
- Dependencies: card, badge
- Complexity: 2/5
- Reusability: 5/5

### 22. Action Grid

- Component Name: Quick actions grid
- Description: Dashboard quick action buttons arranged in grid.
- Source Apps: Gym, Field Service, Home Services, Grocery, Travel Approval
- Usage Frequency Estimate: medium/high
- Final Altayo Component Name: `AltayoActionGrid`
- Clean API: `children`
- Variants: 2-column, responsive
- Dependencies: buttons/cards
- Complexity: 2/5
- Reusability: 4/5

### 23. Progress Bar

- Component Name: Progress bar
- Description: Generic progress for workout, onboarding, order, habit, music and task completion.
- Source Apps: Baby Growth, Laundry, Pregnancy, Music, Workout, Habit Tracker
- Usage Frequency Estimate: 93 chart/progress files / 20 apps
- Final Altayo Component Name: `AltayoProgressBar`
- Clean API: `value`, `label`
- Variants: linear, labeled
- Dependencies: tokens
- Complexity: 2/5
- Reusability: 5/5

### 24. Timeline

- Component Name: Timeline/progress steps
- Description: Order tracking, travel approval, milestones and appointment flow.
- Source Apps: Laundry, Travel Approval, Baby Growth, Field Service
- Usage Frequency Estimate: medium
- Final Altayo Component Name: `AltayoTimeline`
- Clean API: `steps`
- Variants: vertical, compact
- Dependencies: icons, tokens
- Complexity: 4/5
- Reusability: 4/5

### 25. Calendar Strip/Grid

- Component Name: Calendar/date selector
- Description: Week/date navigation, meal calendar, appointment calendar.
- Source Apps: Baby Growth, Meal Planner, Travel Approval, Pet Care, Field Service
- Usage Frequency Estimate: medium
- Final Altayo Component Name: `AltayoCalendarStrip` / `AltayoCalendarGrid`
- Clean API: `selectedDate`, `visibleDates`, `onDateSelected`, `markers`
- Variants: week strip, month grid
- Dependencies: date tokens
- Complexity: 5/5
- Reusability: 4/5

### 26. Loading/Skeleton

- Component Name: Loading and shimmer placeholder
- Description: Loading indicators and skeleton cards/lists.
- Source Apps: Pet Care, dashboards, image widgets, startup flows
- Usage Frequency Estimate: medium
- Final Altayo Component Name: `AltayoLoading`, `AltayoSkeleton`
- Clean API: `label`, `size`; `width`, `height`, `shape`
- Variants: spinner, skeleton row, skeleton card
- Dependencies: motion tokens
- Complexity: 3/5
- Reusability: 5/5

### 27. Stepper

- Component Name: Stepper/process indicator
- Description: Onboarding, booking, order tracking and form progress.
- Source Apps: Pregnancy, Laundry, Travel Approval, Home Services
- Usage Frequency Estimate: medium
- Final Altayo Component Name: `AltayoStepper`
- Clean API: `steps`, `currentStep`, `onStepTapped`
- Variants: horizontal, vertical
- Dependencies: tokens, icons
- Complexity: 4/5
- Reusability: 4/5

### 28. Media Card

- Component Name: Media/content card
- Description: Podcast, music, story, meal, workout and article-style image cards.
- Source Apps: PodcastPro, Music Player, Meditation, Guided Breathing, Meal Planner, Workout
- Usage Frequency Estimate: high in media apps
- Final Altayo Component Name: `AltayoMediaCard`
- Clean API: `imageUrl`, `title`, `subtitle`, `metadata`, `actions`, `onTap`
- Variants: compact, vertical, horizontal
- Dependencies: image, card, badge
- Complexity: 4/5
- Reusability: 4/5

### 29. Price/Balance Summary

- Component Name: Wallet/price/balance summary
- Description: Wallet balance, pricing cards, cost breakdown, payment summary.
- Source Apps: Gym, Laundry, Travel Approval, Taxi, Grocery, Home Services
- Usage Frequency Estimate: medium/high
- Final Altayo Component Name: `AltayoAmountSummary`
- Clean API: `label`, `amount`, `currency`, `tone`, `caption`, `action`
- Variants: balance, total, discount, debit/credit
- Dependencies: dashboard/card
- Complexity: 3/5
- Reusability: 4/5

### 30. Rating Review

- Component Name: Rating/review input display
- Description: Star ratings, review text, service feedback.
- Source Apps: Home Services, Grocery, Taxi, Music, Podcast, Meditation
- Usage Frequency Estimate: medium
- Final Altayo Component Name: `AltayoRating`
- Clean API: `value`, `onChanged`, `max`, `readOnly`, `label`
- Variants: input, display
- Dependencies: icons, tokens
- Complexity: 3/5
- Reusability: 4/5
