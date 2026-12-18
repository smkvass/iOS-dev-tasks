# Ghibli World

**Ghibli World** is an iOS application for discovering and exploring Studio Ghibli films. Users can browse movies, search for films, view detailed information, add movies to favorites, and rate them.

## Team Members

- Saya Smakova

## API

The application uses the **Studio Ghibli API** to retrieve film information.

- API endpoint: https://ghibliapi.vercel.app/films
- API documentation: https://ghibliapi.vercel.app/

The API provides film data, including titles, descriptions, directors, release dates, running times, and movie banners.

Networking is implemented using `URLSession`, and JSON responses are decoded using `Codable`.

## Screenshots

Screenshots of all application screens and states are included below.

### 1. Welcome Screen
![Welcome Screen](Screenshots/welcome.png)

### 2. Discover Screen
![Discover Screen](Screenshots/discover.png)

### 3. Films Screen
![Films Screen](Screenshots/films.png)

### 4. Search Screen
![Search Screen](Screenshots/search.png)

### 5. Film Details Screen
![Film Details Screen](Screenshots/film-details.png)

### 6. Favorites Screen
![Favorites Screen](Screenshots/favorites.png)

### 7. Rating Screen
![Rating Screen](Screenshots/rating.png)

### 8. Loading State
![Loading State](Screenshots/loading.png)

### 9. Error State
![Error State](Screenshots/error.png)

## Swift Packages

### Kingfisher — 8.17.1
Repository: https://github.com/onevcat/Kingfisher

Kingfisher is used to download and display remote movie images. It provides image caching and placeholder support, improving image loading and user experience.

## Main Topics and Responsibilities

This is an individual project developed by Saya Smakova.

- API integration and networking
- Swift models and JSON decoding with Codable
- UIKit and Storyboard
- Auto Layout and UIStackView
- Collection Views and custom reusable cells
- Navigation between screens
- Custom Delegate pattern
- Favorites and rating management
- Swift Package Manager

## Technologies

- Swift
- UIKit
- Storyboard
- URLSession
- Codable
- Swift Package Manager
- Kingfisher
- Git and GitHub

