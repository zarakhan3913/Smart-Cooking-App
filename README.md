# Smart Cooking App

A cross-platform Flutter app that helps users discover Pakistani recipes and find dishes that fit their budget. Recipes are streamed in real time from Cloud Firestore, and a budget slider instantly narrows the list to what you can afford.

![Home screen](docs/home.png) ![Ingredient screen](docs/ingredients.png)
![Budget screen](docs/budget.png) ![Recipe detail](docs/detail.png)

## Table of Contents
- [Overview](#overview)
- [Problem Statement](#problem-statement)
- [Features](#features)
- [How It Works](#how-it-works)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Usage](#usage)
- [Limitations](#limitations)
- [Future Work](#future-work)
- [Author](#author)

## Overview

Most recipe apps tell you *how* to cook a dish but not *what it will cost*. This app puts the budget first: pick how much you want to spend, and it shows only the Pakistani dishes (such as chicken karahi and paneer masala) that fit within it. You can also select the ingredients you already have at home and see which recipes you can cook. Each recipe has its own detail screen with ingredients and step-by-step instructions.

The app is built with Flutter and Dart, uses Cloud Firestore as its live data source, and ships with a bundled CSV of recipe data and local image assets.

## Problem Statement

Planning a meal in Pakistan usually starts with a price limit, not a recipe. Generic recipe apps ignore this, so users have to guess the cost of a dish after choosing it. The goal of this project: **recipe discovery that starts from the user's budget**, with fresh data and a simple, fast interface.

## Features

- **Real-time recipes:** Recipe data is streamed from Cloud Firestore, so the list updates without restarting the app.
- **Budget filter:** A slider (Rs 100 to Rs 2,000) filters recipes by price and refreshes the list instantly.
- **Recipe list and detail screens:** Browse recipes with images and open a dedicated page for each dish, with a Hero transition between screens.
- **Ingredient-based search:** Select the ingredients you already have (chicken, oil, onion, tomato and more) and see the recipes that match.
- **Local data and assets:** Recipe data is bundled as a CSV, with local images for Pakistani dishes.
- **Empty and loading states:** A progress indicator while data loads and a clear message when no recipes match the budget.
- **Cross-platform project:** Created with Flutter targets for Android, iOS, web, Windows, macOS and Linux.

## How It Works

```
App starts
    ↓
Firebase initialised (main.dart)
    ↓
RecipeService streams the "recipes" collection from Cloud Firestore
    ↓
StreamBuilder rebuilds the UI whenever data changes
    ↓
Budget slider updates state (setState) → recipes filtered by price
    ↓
Tap a recipe → Recipe detail screen
```

## Tech Stack

- **Language:** Dart
- **Framework:** Flutter (Dart SDK ^3.9.2)
- **Backend:** Firebase, Cloud Firestore (`firebase_core`, `cloud_firestore`)
- **Data:** `csv` package for the bundled recipe dataset
- **State management:** `setState` with `StreamBuilder`
- **Tools:** Git, GitHub, VS Code

## Project Structure

```
smartcookinapp/
├── lib/
│   ├── main.dart                     # Entry point, Firebase init
│   ├── data/
│   │   └── ingredient_prices.dart    # Ingredient price data
│   ├── models/
│   │   └── recipe_model.dart         # Recipe model
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── recipe_list_screen.dart
│   │   ├── recipe_detail_screen.dart
│   │   ├── ingredient_screen.dart
│   │   └── budget_screen.dart        # Budget slider + filtered recipes
│   └── utils/
│       └── recipe_service.dart       # Firestore stream of recipes
├── assets/
│   ├── images/                       # Recipe images
│   ├── recipe_data.csv               # Recipe dataset
│   └── bg.jpg                        # Background image
├── docs/                             # Screenshots used in this README
├── android/  ios/  web/  windows/  macos/  linux/
└── pubspec.yaml
```

## Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed (run `flutter doctor` to verify)
- A Firebase project with Cloud Firestore enabled
- An emulator or a physical device

### 1. Clone the repository
```bash
git clone https://github.com/zarakhan3913/smartcookinapp.git
cd smartcookinapp
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Connect your own Firebase project
1. Create a project in the [Firebase Console](https://console.firebase.google.com/) and enable **Cloud Firestore**.
2. Create a collection named `recipes` and add recipe documents (fields used by the app include `name`, `price` and `image`; see `lib/models/recipe_model.dart` for the full list).
3. Generate your configuration with the FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
4. Make sure `Firebase.initializeApp` in `lib/main.dart` uses your generated options.

> Keep your Firestore security rules locked down to what the app needs. Do not leave the database open for public read and write.

### 4. Run the app
```bash
flutter run
```

## Usage

**By budget**
1. From the home screen ( *"Aaj kya pakaun?"* ), tap **Tell me your Budget**.
2. Move the slider to set your budget (Rs 100 to Rs 2,000).
3. The list updates instantly to show only recipes at or below that price.
4. Tap any recipe to open its detail screen.

**By ingredients**
1. From the home screen, tap **Select Ingredients**.
2. Tap the ingredients you have; matching recipes appear below.

## Limitations

- State is managed with `setState`, which is fine for this size of app but would not scale to a much larger one.
- Ingredient search shows matching recipe names only (no images or prices yet).
- No user accounts or saved favourites yet.
- Recipe images in the budget list are loaded over the network, so they depend on connectivity.
- Recipe prices are static values in the dataset, not live market prices.
- No automated tests yet.

## Future Work

- Move to a dedicated state management solution (Provider or Bloc)
- Add user authentication and saved favourites
- Offline caching of recipes and images
- Better error handling for network and Firestore failures
- Widget and unit tests, plus a CI workflow
- Search and category filters alongside the budget filter
- Live or regularly updated ingredient prices

## Author

**Zara Naseer**
Computer Science Student | Generative AI Enthusiast

GitHub: [zarakhan3913](https://github.com/zarakhan3913)