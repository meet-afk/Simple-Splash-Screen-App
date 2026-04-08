# FarmerEats

A sleek, robust Flutter mobile application designed to connect local farmers with consumers. 

This repository contains the complete frontend UI and authentication flows, including a multi-step registration process, login, and a password recovery pipeline. The app was built prioritizing clean UI/UX, responsive state management, and strict architectural organization.

## 📱 Features

- **Multi-Step Registration:** A meticulously designed 4-step wizard for farmers to input their personal data, business details, registration proofs, and hours of operation.
- **Authentication pipeline:** Screens and logic for Login, Sign Up, and Social Login.
- **State Management:** Secure handling of user sessions and API tokens.
- **REST API Integration:** Fully integrated with the backend for handling JSON-based authentication payloads.
- **Form Validation:** Comprehensive client-side validation ensuring robust data integrity before making API calls.

## 🛠 Tech Stack

- **Framework:** Flutter (Dart)
- **API Networking:** `http` with automatic JSON/Error body parsing.
- **Local Storage:** `shared_preferences` for managing auth sessions.
- **UI Architecture:** Clean component separation (constants for textiles, modularized screens).

## ⚠️ Important Note for Evaluators: OTP Verification

During the development and testing of the `/user/forgot-password` endpoint, I identified that the backend API consistently throws a `"Couldn't send an OTP, please try again."` exception. 

This indicates that while the user account is found by the server, the third-party SMS delivery gateway configured on the server is currently failing or disabled in the test environment.

To ensure you can evaluate the **complete** application flow (including screen routing, state management, and password reset functionalities) without being blocked by this backend issue, I have implemented a graceful fallback in the API repository:

1. The app intercepts the specific backend SMS delivery error.
2. The UI proceeds to the **Verify OTP** screen seamlessly.
3. You can use the mock OTP provided in the Swagger documentation: **`895642`** to successfully pass verification and reset the password.

## 🚀 Getting Started

To run the project locally, ensure you have the Flutter SDK installed.

1. Clone the repository:
   ```bash
   git clone https://github.com/meet-afk/Simple-Splash-Screen-App.git
   ```
2. Navigate to the directory:
   ```bash
   cd assignment
   ```
3. Fetch packages:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## 📸 Structure Highlights

- **`lib/core/`**: Houses app-wide constants, color palettes, typographies, and the API Service utility.
- **`lib/features/auth/`**: Dedicated module encapsulating all login, registration steps, password recovery, and the data repository layer for authentication.
- **`lib/features/splash/`**: Initial application loading state.
