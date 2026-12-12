# Recommended Build Order

Top 20 components to build first, based on frequency, app coverage, and deduplication value.

| Priority | Component | Reason |
|---:|---|---|
| 1 | `AltayoIcons` + `AltayoIcon` | Replaces 21 duplicated `CustomIconWidget` files and raw icon maps. |
| 2 | `AltayoImage` | Replaces 21 duplicated `CustomImageWidget` files. |
| 3 | `AltayoErrorState` | Replaces 21 duplicated `CustomErrorWidget` files. |
| 4 | `AltayoButton` | Button/action patterns appear in 19 apps. |
| 5 | `AltayoCard` | Card-like widgets appear in all 21 apps. |
| 6 | `AltayoTextInput` | Forms and inputs appear in 16 apps. |
| 7 | `AltayoSearchField` | Search widgets appear in 16 apps. |
| 8 | `AltayoAppBar` | App header patterns recur across custom and screen-local implementations. |
| 9 | `AltayoBottomNavigation` | Bottom navigation patterns recur across main app shells. |
| 10 | `AltayoModal` | Bottom sheet/modal patterns appear in 18 apps. |
| 11 | `AltayoEmptyState` | Empty/no-results states recur across search, list and queue screens. |
| 12 | `AltayoBadge` | Status, priority and count badges recur across dashboards/lists. |
| 13 | `AltayoActivityTile` | Transactions, bookings, tasks, appointments and jobs share the same row structure. |
| 14 | `AltayoDashboardSection` | Dashboard card shells appear in 20 apps. |
| 15 | `AltayoMetricCard` | Stats and summary blocks recur across dashboards. |
| 16 | `AltayoFilterChipGroup` | Filter components appear in 17 apps. |
| 17 | `AltayoTabs` | Status/category tabs recur in multiple apps. |
| 18 | `AltayoProgressBar` | Progress indicators appear in onboarding, orders, workouts, habits and media. |
| 19 | `AltayoTimeline` | Order, travel, milestone and appointment flows need a shared visual pattern. |
| 20 | `AltayoAvatar` | Profile, trainer, pet, driver, artist and account identity visuals recur. |

## Second Wave

- `AltayoCalendarStrip`
- `AltayoCalendarGrid`
- `AltayoMediaCard`
- `AltayoAmountSummary`
- `AltayoRating`
- `AltayoStepper`
- `AltayoSkeleton`
- `AltayoDropdown`
- `AltayoDatePicker`
- `AltayoOtpInput`
