# Recipes

[![CI](https://github.com/zimbakovtech/mis-lab2-recipe-app/actions/workflows/ci.yml/badge.svg)](https://github.com/zimbakovtech/mis-lab2-recipe-app/actions/workflows/ci.yml)

Lab exercise 2 for the **Mobile Information Systems** course at FCSE (FINKI), Skopje.
A Flutter recipe app that reads its data from [TheMealDB](https://www.themealdb.com/api.php) API.

**Student:** Damjan Zimbakov, 236093

## Screenshots

| Categories | Category search | Meals | Meal search |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/categories.png" width="200"> | <img src="screenshots/categories_search.png" width="200"> | <img src="screenshots/meals.png" width="200"> | <img src="screenshots/meals_search.png" width="200"> |

| Recipe | Ingredients and instructions | Random recipe | Dark mode |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/recipe.png" width="200"> | <img src="screenshots/recipe_instructions.png" width="200"> | <img src="screenshots/random_recipe.png" width="200"> | <img src="screenshots/categories_dark.png" width="200"> |

## What it does

**Categories**

- List of all meal categories as cards with the image, name and a short description
- Search field that filters the categories by name
- Shuffle button in the AppBar that opens a random recipe

**Meals in a category**

- Opens when a category is tapped
- Two column grid with the image and name of every meal
- Search for meals inside the selected category

**Recipe**

- Opens when a meal is tapped
- Image, name, category and area, ingredients with measures and the instructions
- A button that opens the YouTube video, shown only when the recipe has one
- The random recipe uses the same screen and can be refreshed to get another one

The app follows the system light/dark theme.

## API

| Screen | Endpoint |
| --- | --- |
| Categories | `categories.php` |
| Meals in a category | `filter.php?c={category}` |
| Meal search | `search.php?s={query}` |
| Recipe | `lookup.php?i={id}` |
| Random recipe | `random.php` |

`search.php` searches through all meals, so the results are filtered by the selected
category in the app. The search waits 400 ms after the last keystroke before it sends
a request.

## Project structure

```
lib/
├── main.dart
├── models/
│   ├── meal.dart               # id, name and image, used in the grid
│   ├── meal_category.dart
│   └── recipe.dart             # full meal with ingredients and instructions
├── screens/
│   ├── categories_screen.dart
│   ├── meals_screen.dart
│   └── recipe_screen.dart
├── services/
│   └── meal_api_service.dart   # all TheMealDB requests
├── theme/
│   └── app_theme.dart
└── widgets/
    ├── category_card.dart
    ├── ingredient_list.dart
    ├── meal_card.dart
    ├── meal_image.dart
    ├── message_view.dart       # empty and error states
    └── search_field.dart
```

Packages: [`http`](https://pub.dev/packages/http) for the requests and
[`url_launcher`](https://pub.dev/packages/url_launcher) for the YouTube link.

## Running the app

Requires Flutter 3.50 or newer (Dart 3.14).

```bash
git clone https://github.com/zimbakovtech/mis-lab2-recipe-app.git
cd mis-lab2-recipe-app
flutter pub get
flutter run
```

The project targets Android and iOS only.

## CI

Every push and pull request to `main` and `develop` runs a GitHub Actions workflow
([ci.yml](.github/workflows/ci.yml)) that checks formatting and runs `flutter analyze`.
