---
trigger: always_on
---

# Flutter Project — Feature & Architecture Rules

## 1. Screen = Feature

Every newly added **Screen** must be treated as a **new feature**.

Examples:

* Home
* Authentication
* Login
* Add New Expense
* Expense Details
* Profile
* Settings

Each feature must follow the project's existing architecture and naming conventions.

---

## 2. State Management

Use **BLoC** for state management across all features.

Each feature that contains business logic must have:

* `Bloc`
* `State`
* `Event`

Do not introduce another state-management solution unless it already exists in the project and there is an explicit requirement to use it.

---

## 3. Feature Structure

Every feature must follow this directory structure:

```text
core/
└── presentation/
    └── feature_name/
        ├── feature_name_bloc.dart
        ├── feature_name_event.dart
        └── feature_name_state.dart

shell/
└── presentation/
    └── feature_name/
        ├── feature_name_screen.dart
        └── ...
```

### Logic Layer

All feature-related BLoC logic must be placed under:

```text
core/presentation/feature_name/
```

This includes:

* BLoC
* Events
* States
* Feature-specific presentation logic

### UI Layer

All feature UI and widgets must be placed under:

```text
shell/presentation/feature_name/
```

The Screen itself belongs to this directory.

---

## 4. Widget Reusability

Before creating a new widget, **always check whether an existing widget can be reused**.

Priority:

1. Reuse an existing project widget if it provides the required behavior/UI.
2. If no suitable widget exists, create a new widget in a **separate Dart class file**.
3. Do not create large inline widget implementations when the widget can reasonably be extracted into its own class.

### Generic/Common Widgets

If a newly created widget is generic and reusable across multiple features, place it under:

```text
shell/presentation/widgets/common/
```

Examples:

* Common buttons
* Common text fields
* Common cards
* Common dialogs
* Common loading indicators
* Common empty-state widgets

Do not place feature-specific widgets in the common widgets directory.

---

## 5. Project Theme & Utilities

Always use the project's existing theme and utility classes.

Use:

```text
AppColors
AppTheme
AppUtil
```

Do not introduce hardcoded project-wide colors, typography, spacing, or utility behavior when an existing project implementation is available.

Before implementing UI, inspect the existing:

* `AppColors`
* `AppTheme`
* `AppUtil`
* Existing shared widgets
* Existing design patterns

Follow the project's established visual language.

---

## 6. Icons

If the UX/UI design specifies an icon that does not exist in the project or an exact icon cannot be identified:

* Use the closest equivalent **Material Design icon**.
* Prefer an existing icon from the project's icon system if available.
* Do not create custom icon assets unless explicitly required.
* Do not use arbitrary Unicode characters as icon replacements.

The replacement should visually and semantically match the intended icon as closely as possible.

---

## 7. Preserve Architecture

For every change:

* Preserve the existing project architecture.
* Preserve the existing directory structure.
* Follow existing naming conventions.
* Reuse existing abstractions and utilities.
* Do not unnecessarily move, rename, or restructure existing files.
* Do not introduce a new architectural pattern when an existing pattern already solves the problem.
* Do not break existing dependencies or feature boundaries.

**Make the smallest architectural change necessary to implement the requested functionality.**

If an existing implementation conflicts with the requested change, adapt to the existing architecture rather than restructuring the entire project.

---

## 8. Modern & Non-Deprecated Dart/Flutter

Always use current, supported Dart and Flutter APIs.

* Do not use deprecated Dart APIs.
* Do not use deprecated Flutter widgets, methods, properties, constructors, or APIs.
* Do not introduce APIs marked as deprecated.
* Prefer the current recommended Flutter/Dart implementation when multiple approaches exist.
* Follow the project's current Flutter SDK constraints.

Before implementing a solution, consider whether the API being used is still supported by the project's Flutter/Dart version.

---

## 9. Existing Code First

Before creating or modifying code:

1. Inspect the existing project structure.
2. Identify the architecture used by existing features.
3. Find similar existing screens/features.
4. Find reusable widgets.
5. Check `AppColors`, `AppTheme`, and `AppUtil`.
6. Follow the patterns already established in the project.

**Do not assume the project structure. Inspect it first.**

---

## 10. Implementation Principle

For every new feature, follow this general flow:

```text
New Screen
    ↓
New Feature
    ↓
BLoC / Event / State
    ↓
core/presentation/feature_name/
    ↓
Screen / UI Widgets
    ↓
shell/presentation/feature_name/
    ↓
Reuse existing widgets
    ↓
Create separate widget classes only when necessary
    ↓
Move generic reusable widgets to
shell/presentation/widgets/common/
```

The final implementation must remain consistent with the project's existing architecture, theme, coding style, and Flutter/Dart conventions.

This version is intentionally **prescriptive** so the AI is less likely to "invent" a different architecture when implementing a screen.
