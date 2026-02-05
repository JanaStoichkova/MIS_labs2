# Recipe App (Flutter)

A Flutter mobile application for browsing and exploring recipes using the public API from TheMealDB.  
The app allows users to view meal categories, browse meals by category, search for recipes, view detailed recipe information, and discover a random recipe of the day.

API used: https://www.themealdb.com/api.php

---

## Features

### Category List (Home Screen)
- Display a list of meal categories in a card-based layout  
- Each category card includes:
  - Category name
  - Category image
  - Short description
- Search functionality for filtering categories  

Endpoint used:  
https://www.themealdb.com/api/json/v1/1/categories.php

---

### Meals by Category
- Navigate to a new screen when a category is selected  
- Display all meals from the selected category  
- Grid layout showing meal image and name  
- Search meals within the selected category  

Endpoints used:  
https://www.themealdb.com/api/json/v1/1/filter.php?c={category}  
https://www.themealdb.com/api/json/v1/1/search.php?s={query}

---

### Recipe Details
- Open a detailed screen when a meal is selected  
- Display the following information:
  - Meal image
  - Meal name
  - Cooking instructions
  - Ingredients list
  - YouTube video link (if available)

Endpoint used:  
https://www.themealdb.com/api/json/v1/1/lookup.php?i={id}

---

### Random Recipe of the Day
- Button in the AppBar to load a random recipe  
- Display the full recipe with all available details  

Endpoint used:  
https://www.themealdb.com/api/json/v1/1/random.php

---

## Technologies Used

- Flutter (Dart)
- REST API (TheMealDB)
- Material Design

---

## Screenshots

### Category List Screen
![Categories Screen](Mis_1.png)

### Meals by Category
![Meals Grid Screen](Mis_2.png)

### Recipe Details
![Recipe Details Screen](Mis_3.png)


---


