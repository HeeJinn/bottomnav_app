# 🚀 Flutter Optimized Nested Navigation (GoRouter)

A clean, production-ready implementation of nested bottom navigation in Flutter using the `go_router` package. 

This project demonstrates how to set up an intuitive tabbed interface while solving common navigation pitfalls: preserving tab state, hiding the bottom nav bar on specific screens, intelligently handling the Android system back button, and optimizing page transitions to eliminate UI lag.

## ✨ Key Features

* **State Preservation:** Uses `StatefulShellRoute.indexedStack` to ensure scroll positions and user inputs remain intact when switching between tabs.
* **Dynamic Bottom Navigation Bar:** Demonstrates how to push full-screen pages (e.g., a Details screen) *over* the bottom navigation bar using `parentNavigatorKey`.
* **Smart Back Button Handling:** Implements `PopScope` to intercept the system back button, ensuring users are gracefully routed back to the Home tab before accidentally exiting the app.
* **Optimized Page Transitions:** Replaces the heavy default Android Zoom Page Transition with lightweight, custom transitions (like Slide or Fade) to eliminate swipe-back lag and ensure buttery smooth performance.
* **Clean Folder Structure:** Logic is neatly separated into `navigation/` and `screens/` directories for maximum maintainability.

## 📂 Project Structure

```text
lib/
├── navigation/
│   ├── app_router.dart             # GoRouter configuration & routes
│   └── scaffold_with_nav_bar.dart  # StatefulNavigationShell & PopScope implementation
├── screens/
│   ├── home_screen.dart            # Index 0
│   ├── details_screen.dart         # Full-screen route (hides bottom nav)
│   ├── profile_screen.dart         # Index 1
│   └── settings_screen.dart        # Index 2
└── main.dart                       # App entry point & Theme configuration
