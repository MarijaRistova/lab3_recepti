# Laboratory Exercise 3 - Flutter Recipes App

A Flutter application for browsing recipes using TheMealDB API,
extended with favorite recipes and Firebase Cloud Messaging.

## Features

- Browse meal categories
- Search categories and meals
- View recipe details, ingredients and instructions
- Watch YouTube recipe videos
- Generate a random recipe
- Add and remove favorite recipes
- Save favorite recipes locally
- Receive daily push notifications at 12:00 PM
- Open a random recipe by tapping the notification

## Technologies

- Flutter
- Dart
- TheMealDB API
- Firebase Core
- Firebase Cloud Messaging
- Shared Preferences
- HTTP
- URL Launcher

## Project Structure

- models
- screens
- services
- widgets

## Screenshots

### Categories, Meals and Search

<img src="screenshots/01-categories.png" width="230"> <img src="screenshots/02-meals.png" width="230"> <img src="screenshots/03-search.png" width="230">

### Recipe Details and Random Recipe

<img src="screenshots/04-recipe.png" width="230"> <img src="screenshots/05-instructions.png" width="230"> <img src="screenshots/06-random.png" width="230">

### Favorite Recipes

<img src="screenshots/09-hearts.png" width="230"> <img src="screenshots/10-favorites.png" width="230">

### Push Notifications

<img src="screenshots/07-notification.png" width="230"> <img src="screenshots/08-random-recipe.png" width="230">

### Firebase Cloud Messaging

<img src="screenshots/11-firebase.png" width="800">

## Author

Marija Ristova
## Android Setup

1. Clone the repository.
2. Run `flutter pub get`.
3. Create a Firebase project.
4. Register an Android application with package name `com.example.lab2_recepti`.
5. Download `google-services.json` and place it in `android/app/`.
6. Run `flutter run`.
7. Configure a daily Firebase Cloud Messaging campaign targeting the `daily_recipes` topic.
