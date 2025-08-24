# Flutter News App 📰

This Flutter app fetches and displays news articles from the NewsAPI.  
It uses **GetX** for state management and includes error handling, loading states, and multiple screens.

---

## ✨ Features
- Browse news categories (Technology, Sports, Entertainment, etc.)
- View articles in each category
- Read full article content
- Smooth navigation between screens
- Error handling (no internet, API issues, etc.)
- Loading indicators

---

## 🛠️ Tech Stack
- Flutter
- GetX (state management)
- HTTP (API calls)
- NewsAPI (https://newsapi.org/)

📱 Screens Overview
🏠 Home Screen

Displays Top Headlines (scrollable)

Displays Categories list

📂 Category Screen

Displays articles in a selected category

Supports pagination & pull-to-refresh

📰 Article Screen

Shows full article details: title, description, source, date, and image

⚡ Error Handling & Loading

Loading State → Shows animated spinner

Error State → Displays message (e.g., "No Internet connection")

Retry/Refresh → User can refresh feed anytime
---


# SET UP INSTRUCTIONS
## 🚀 Setup Instructions
Follow these steps to run the project:
1. Clone the repository:
   git clone https://github.com/your-username/news-article.git
2. 
2. Navigate into the project folder:
   cd news-article

3. Install dependencies:
   flutter pub get

4. Run the app:
   flutter run



   cd flutter-news-app
   flutter pub get
   flutter run

