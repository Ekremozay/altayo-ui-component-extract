# Deduplicated Component Map

Read-only scan summary from 21 apps.

| Pattern Group | Files | Apps | Final Altayo Component(s) | Deduplication Decision |
|---|---:|---:|---|---|
| Cards / tiles / items | 147 | 21 | `AltayoCard`, `AltayoActivityTile`, `AltayoMediaCard` | Global |
| Dashboard / summary / stats / progress | 200 | 20 | `AltayoDashboardSection`, `AltayoMetricCard`, `AltayoAmountSummary` | Global |
| Lists / rows / activity / transactions | 151 | 14 | `AltayoActivityTile`, `AltayoListTile` | Global |
| Buttons / CTAs / actions | 61 | 19 | `AltayoButton`, `AltayoIconButton` | Global |
| Modal / sheet / dialog shells | 70 | 18 | `AltayoModal`, `AltayoDialog` | Global |
| Search widgets | 48 | 16 | `AltayoSearchField` | Global shell, app-local results |
| Filter widgets | 49 | 17 | `AltayoFilterChipGroup`, `AltayoModal` | Global shell, app-local options |
| Feedback / error / empty / loading | 41 | 21 | `AltayoEmptyState`, `AltayoErrorState`, `AltayoLoading` | Global |
| Media / image / icon / avatar | 47 | 21 | `AltayoImage`, `AltayoIcon`, `AltayoAvatar`, `AltayoIcons` | Global |
| Inputs / forms | 35 | 16 | `AltayoTextInput`, `AltayoDropdown`, `AltayoDatePicker` | Global |
| Navigation | 31 | 13 | `AltayoAppBar`, `AltayoBottomNavigation`, `AltayoTabs` | Global |
| Charts / progress / timeline / calendar | 93 | 20 | `AltayoProgressBar`, `AltayoTimeline`, `AltayoCalendarGrid` | Global primitives, domain-local data |

## App-Specific Component Boundary

Keep local when a widget contains:

- API calls
- state management
- route decisions
- app-specific data models
- business rules
- domain taxonomy mappings

Examples:

- Gym class type mapping
- Pet appointment booking rules
- Travel approval workflow state
- Taxi ride lifecycle
- Workout schedule generation
- Meal planner calendar semantics
- Music queue playback behavior

## Global Component Boundary

Move into Altayo when a widget is:

- visual-only
- data-agnostic
- configurable through props
- reused in 3+ apps
- not tied to a route, API, or state store
