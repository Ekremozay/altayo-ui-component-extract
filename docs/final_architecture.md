# Final Altayo UI Architecture

This is the proposed standalone architecture for `Altayo_UI_Component_Extract`.

```text
Altayo_UI_Component_Extract/
  lib/
    components/
      buttons/
        altayo_button.dart
      cards/
        altayo_card.dart
      inputs/
        altayo_text_input.dart
      navigation/
        altayo_navigation.dart
      dashboard/
        altayo_dashboard.dart
      feedback/
        altayo_feedback.dart
      layout/
        altayo_layout.dart
      charts/
        altayo_charts.dart
      badges/
        altayo_badge.dart
      modals/
        altayo_modal.dart
    tokens/
      altayo_tokens.dart
    theme/
      altayo_extract_theme.dart
    icons/
      altayo_icons.dart
    exports.dart
  docs/
    component_inventory.md
    deduplicated_component_map.md
    final_architecture.md
    recommended_build_order.md
```

## Architectural Layers

### Tokens

The token layer owns raw visual values:

- color
- typography
- spacing
- radius
- elevation
- motion

### Theme

The theme layer translates tokens into Flutter `ThemeData`.

### Icons

The icon registry prevents each app from carrying duplicated custom icon maps.

### Components

Components are visual-only widgets that expose normalized props. They should not know about:

- app routes
- API clients
- domain models
- global state management
- business rules

### Documentation

Docs preserve read-only source references and migration decisions without modifying original apps.

## Dependency Rules

- Components can depend on tokens, theme and icons.
- Components can depend on other lower-level components.
- Components must not depend on source apps.
- Source apps are referenced only in docs.

## Reusability Scale

- 5: generic component used in many apps
- 4: generic component with common domain shape
- 3: reusable within a domain family
- 2: mostly app-specific
- 1: local-only, do not extract
