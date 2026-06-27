# Student Grade Tracker App 🎓📊

A premium, highly interactive Flutter application designed to track academic subjects, record marks, and visualize grade analytics. This app is built to showcase custom themes (light and dark mode), zero-`setState` state management via `Provider`, and customized canvas progress indicators.

## 🚀 Features

- **3 Core Screens**:
  1. **Add Subject**: A validation-enabled input form to add subjects with their respective marks.
  2. **Subject List**: A list displaying registered subjects, their marks, and associated letter grades. Includes swipe-to-delete support.
  3. **Result Summary**: A performance dashboard featuring custom circular progress rings that change colors dynamically depending on the average score.
- **Dynamic Theming**: An AppBar-integrated switch to toggle between a cool obsidian dark theme and a clean light theme.
- **Strict Architecture Constraints**:
  - **Zero `setState`**: 100% of local and global state (active navigation tab, lists, theme modes) is managed using `provider`.
  - **Zero Hardcoded Colors**: Every element's color is resolved dynamically via `Theme.of(context)` utilizing custom `ThemeExtension` properties for grade badge colors.
  - **Differentiating Logic**: Utilizes Dart collections mapping and filtering (`.map()` and `.where()`) to compute statistics and overall grades in real-time.

---

## 🎨 Theme & Typography Design

The app uses **Outfit** (via `google_fonts`) for premium, modern typography.

- **Obsidian Dark Mode**: Utilizes an ultra-dark workspace (`#0B0B0E`) with vivid electric violet and cyan accents for a futuristic vibe.
- **Cool Light Mode**: Utilizes a soft gray background (`#F3F4F6`) with deep indigo and sky-blue highlights.
- **Dynamic Grade Badges**: Letter grades (`A`, `B`, `C`, `F`) automatically resolve color tags defined inside custom theme configurations:
  - **Grade A** (Score $\ge$ 80): Emerald Green
  - **Grade B** (Score $\ge$ 65): Royal Blue
  - **Grade C** (Score $\ge$ 50): Amber Orange
  - **Grade F** (Score $<$ 50): Coral Red

---

## ⚙️ How to Run the App

### Prerequisites

Ensure you have the Flutter SDK installed on your machine.
- Minimum SDK requirement: **Flutter 3.16+** (Dart 3.11+)

### Installation Steps

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd grade_tracker
   ```

2. **Retrieve Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Verify Code Health** (Optional):
   ```bash
   flutter format lib/
   flutter analyze
   ```

4. **Launch the Application**:
   - Run on an Emulator/Device:
     ```bash
     flutter run
     ```
   - Target desktop (Windows/macOS/Linux) or web browsers directly using:
     ```bash
     flutter run -d chrome
     ```

---

## 📂 Codebase Architecture

```
lib/
├── models/
│   └── subject.dart           # Immutable Subject class with private _mark field and grade logic
├── providers/
│   └── grade_provider.dart    # ChangeNotifier managing subject state, calculations, active index, and themeMode
├── screens/
│   ├── add_subject_screen.dart   # Validation-enabled subject entry form (navigates dynamically to list)
│   ├── subject_list_screen.dart  # ListView builder displaying cards with Dismissible swipe-to-delete
│   └── summary_screen.dart       # Dashboard summarizing analytics and a CustomPainter progress ring
├── theme/
│   └── app_theme.dart         # Custom light/dark ThemeData, custom GradeThemeExtension, and extensions
├── widgets/
│   └── dashboard_shell.dart   # Main interface layout holding AppBar, tab switcher, and theme toggler
└── main.dart                  # Bootstrapping code wrapping MyApp with ChangeNotifierProvider
```
