# watclist App (Flutter + BLoC)

A new Flutter project.

## Overview

This project is a stock watchlist application built using Flutter.
The primary objective was to implement drag-and-drop reordering of stocks using the BLoC state management pattern.

The UI is inspired by modern trading apps, focusing on clarity, responsiveness, and smooth interactions.

---

## Features

* Reorder stocks using drag-and-drop
* Delete stocks from the watchlist
* BLoC-based state management
* Type-safe data model
* Clean and responsive UI

---

## Project Structure

```
lib/
 ├── core/
 ├── features/
 │    └── watchlist/
 │         ├── bloc/ → BLoC logic (events, states, bloc)
 │         ├── model/ → Stock data model
 │         ├── view/ → Screens
 │         ├── widgets/ → Reusable UI components
```

---

## State Management (BLoC)

The app uses BLoC to separate business logic from UI.

### Events:

* LoadWatchlist → Load initial data
* ReorderStocks → Handle drag-and-drop reordering
* DeleteStock → Remove stock from list

### State:

* Maintains the current list of stocks

All updates are handled immutably and emitted to UI rebuilds accordingly.

---

## Key Implementation

* Implemented `ReorderableListView` for drag-and-drop
* Managed reorder logic inside BLoC
* Used unique keys to maintain UI consistency
* Maintain correct index handling

---

## UI/UX Considerations

* Simple and clean layout
* Visual distinction for price changes (green/red)
* Drag handle for better usability
* Responsive across screen sizes

---

## How to Run

```bash
flutter pub get
flutter run
```

---

## Future Improvements

* Persist watchlist data locally
* Add real-time stock updates

---

## Notes

This project was created as part of an assignment to demonstrate understanding of:

* Flutter UI development
* BLoC state management
* Clean project structuring