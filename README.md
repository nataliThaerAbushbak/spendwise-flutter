# SpendWise – Flutter Personal Spending Tracker

SpendWise is a clean and simple Flutter application designed to help users track their daily spending.  
The app allows users to add spending records, view expenses in organized cards, categorize expenses, and delete spending items instantly from the list.

## Overview

SpendWise helps users manage personal expenses in an easy and organized way.  
Each spending item includes important details such as the amount, category, and visual category icon. The app focuses on a simple user experience, clean UI design, and local data storage.

## Features

- Add daily spending records
- Display spending items using clean card widgets
- Organize expenses by category
- Show category icons for better visual organization
- Format spending amounts as currency
- Delete spending cards immediately from the UI
- Store spending data locally using SharedPreferences
- Simple and responsive Flutter interface
- Material Design based layout

## Tech Stack

- Flutter
- Dart
- SharedPreferences
- Material Design

## Project Structure

```txt
lib/
│
├── main.dart
├── models/
│   └── spending.dart
├── managers/
│   └── spending_manager.dart
├── widgets/
│   └── item_spending.dart
└── screens/
    └── home_screen.dart
```

## How to Run the Project

1. Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/spendwise-flutter.git
```

2. Open the project folder:

```bash
cd spendwise-flutter
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the app:

```bash
flutter run
```

## Main Functionality

The app allows users to create spending records and display them in a scrollable list.  
Each record appears as a card with its amount and category information. When the delete button is pressed, the selected card is removed immediately from the user interface and the stored data is updated.

## Screenshots

Add your app screenshots here:

```md
![Home Screen](screenshots/home.png)
![Add Spending Screen](screenshots/add-spending.png)
```

## Future Improvements

- Add monthly spending reports
- Add charts for expenses by category
- Add edit spending feature
- Add date filtering
- Add dark mode support
- Add total spending summary
- Export spending data
- Improve UI animations

## What I Learned

Through this project, I practiced:

- Building Flutter UI with widgets
- Using `ListView.builder`
- Passing functions between parent and child widgets
- Managing app state with `setState`
- Working with local data storage
- Structuring a Flutter project
- Creating reusable widgets
- Handling delete actions in a dynamic list

## Author

Developed by **Nataly Abu Shbak**

## Repository Name

```txt
spendwise-flutter
```

## License

This project is open-source and available under the MIT License.
