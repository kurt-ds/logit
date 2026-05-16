# SpendLogger

A beautiful and intuitive expense tracking application built with **Flutter** and **Dart**.

## About

SpendLogger is a personal finance management app designed to help users track their spending habits and analyze their financial patterns. With an intuitive interface and powerful analytics, it makes expense management simple and insightful.

## Tech Stack

- **Language:** Dart 3.0+
- **Framework:** Flutter
- **UI:** Material Design 3
- **State Management:** Flutter built-in
- **Charts & Analytics:** fl_chart
- **Fonts:** Google Fonts (Inter)
- **Date Formatting:** intl

## Screenshots

<div align="center">
  <img src="screenshots/dashboard.jpg" width="30%" alt="Dashboard Screen" />
  <img src="screenshots/add_expense.jpg" width="30%" alt="Add Expense Sheet" />
  <img src="screenshots/analytics.jpg" width="30%" alt="Analytics Screen" />
</div>

## Features

- 📊 **Dashboard** - Quick overview of your expenses
- ➕ **Add Expenses** - Easily log new transactions
- 📈 **Analytics** - Visual insights into your spending patterns
- 🎨 **Modern UI** - Clean and intuitive interface
- 🌿 **Green Theme** - Eye-friendly color scheme with brand green (#16C07B)

## Getting Started

### Prerequisites

- Flutter 3.0 or higher
- Dart 3.0+

### Installation

1. Clone the repository

```bash
git clone <repository-url>
cd logit
```

2. Install dependencies

```bash
flutter pub get
```

3. Run the app

```bash
flutter run
```

## Project Structure

```
lib/
  ├── main.dart                 # App entry point
  ├── screens/
  │   ├── dashboard_screen.dart # Main dashboard
  │   ├── add_expense_sheet.dart # Expense input
  │   ├── analytics_screen.dart  # Analytics view
  │   └── main_layout.dart       # Layout wrapper
  └── models/
      └── app_models.dart        # Data models
```

## Dependencies

- **fl_chart** (0.65.0) - Beautiful charts and graphs
- **intl** (0.19.0) - Internationalization support
- **google_fonts** (6.1.0) - Typography

## License

This project is open source and available under the MIT License.
