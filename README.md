# Personal Expense Tracker

A Personal Expense Tracker application developed using **Flutter, Django REST Framework, and MySQL**. This application helps users manage their daily expenses, track spending, and view category-wise expense summaries.

## Features

- Add new expenses.
- View all expenses.
- Edit existing expenses.
- Delete expenses with confirmation.
- Dashboard with total expenses and transaction count.
- Highest expense tracking.
- Category-wise expense summary.
- Category-wise percentage and progress indicators.
- Filter expenses by category.
- Filter expenses by date:
  - All Dates
  - Today
  - This Month
  - Custom Date

## Technology Stack

### Frontend
- Flutter
- Dart
- Provider (State Management)
- Dio (API Integration)

### Backend
- Python
- Django
- Django REST Framework

### Database
- MySQL

## Project Structure
expenses_tracker/
│
├── backend/
│   ├── config/
│   ├── expenses/
│   ├── manage.py
│   └── requirements.txt
│
├── frontend/
│   └── flutter_frontend/
│
├── .gitignore
└── README.md

## Installation and Setup

### 1. Clone the Repository

git clone https://github.com/pranaytandel/personal-expense-tracker.git
cd personal-expense-tracker

### 2. Backend Setup

Navigate to the backend folder:


cd backend

Backend API:
http://127.0.0.1:8000/api/expenses/
`

### 3. Frontend Setup

Open another terminal and navigate to:

cd frontend/flutter_frontend


Get Flutter dependencies:

flutter pub get

Run the application:

flutter run

**Note:** Configure the API base URL in the Flutter project according to your device or emulator.

## API Operations

| Method | Operation |
|---|---|
| GET | Retrieve expenses |
| POST | Add an expense |
| PATCH | Update an expense |
| DELETE | Delete an expense |

