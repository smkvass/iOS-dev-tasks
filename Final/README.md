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
<img width="379" height="761" alt="welcome" src="https://github.com/user-attachments/assets/9af90095-ac6d-4292-b897-1bd2bdc46fce" />


### 2. Discover Screen
<img width="379" height="765" alt="discover" src="https://github.com/user-attachments/assets/1475ab8f-637c-4e6a-b8d2-9fb597c090ce" />


### 3. Films Screen
<img width="382" height="760" alt="films" src="https://github.com/user-attachments/assets/4304d4ab-5f66-4e45-ab01-020f280daee7" />


### 4. Search Screen
<img width="377" height="760" alt="search" src="https://github.com/user-attachments/assets/2b3611a3-62d1-4392-8edc-b1342e8dd0e9" />


### 5. Film Details Screen
<img width="377" height="765" alt="film detail" src="https://github.com/user-attachments/assets/39abdcd3-7ef9-4f7d-92f6-055e0b67499d" />


### 6. Favorites Screen
<img width="379" height="765" alt="favorites" src="https://github.com/user-attachments/assets/2d0e78b4-5fff-47d6-bef3-b922fd32555a" />


### 7. Rating Screen
<img width="377" height="767" alt="rating" src="https://github.com/user-attachments/assets/23c50d0b-ae6f-4ec1-be04-6c84f8426062" />


### 8. Loading State
<img width="378" height="764" alt="loading" src="https://github.com/user-attachments/assets/033c95b5-ac49-4643-960c-382b92c91c4d" />


### 9. Error State
<img width="379" height="766" alt="error" src="https://github.com/user-attachments/assets/26ae0f27-adb4-471d-bbbb-2b3a6bd9af42" />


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

