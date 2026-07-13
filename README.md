# Flutter TextField Widget Demo

A simple Flutter application demonstrating the **TextField** widget and its common real-world uses such as login forms, search bars, password fields, and feedback forms.

---

# 📄 Presentation Documentation

The complete presentation notes and explanations used during the in-class demonstration can be found in the Google Document below.

> **🔗 Google Docs Presentation:**  
> **https://docs.google.com/document/d/1XUw6SmsWX6-Cl2IX3I97ZwaFjH88sleuAsgDIa8gHuU/edit?usp=sharing**

---

## About the Project

The purpose of this project is to demonstrate how Flutter's **TextField** widget is used to collect text input from users.

The demo showcases several practical examples and explains how different TextField properties affect the widget's appearance and behavior.

This project was created as part of the **Mobile Development Widget Presentation** assignment.

---

## Real-World Use Case

Almost every mobile application requires users to enter information. Examples include:

- User Login
- Account Registration
- Search Bars
- Contact Forms
- Chat Applications
- Feedback and Comment Sections

This demo combines these common scenarios into one application for learning purposes.

---

# Widget Demonstrated

## TextField

The **TextField** widget allows users to enter and edit text inside a Flutter application.

---

# Demonstrated Properties

This presentation focuses on the following three TextField properties.

---

## 1. labelText

Displays a descriptive label inside the TextField.

```dart
TextField(
  decoration: InputDecoration(
    labelText: "Username",
  ),
)
```

**Why use it?**

It tells users exactly what information should be entered.

---

## 2. keyboardType

Changes the keyboard shown to the user depending on the expected input.

```dart
TextField(
  keyboardType: TextInputType.emailAddress,
)
```

Common keyboard types include:

- `TextInputType.emailAddress`
- `TextInputType.phone`
- `TextInputType.number`

**Why use it?**

It improves the user experience by displaying the most appropriate keyboard for the type of input expected.

---

## 3. obscureText

Hides the text entered by the user.

```dart
TextField(
  obscureText: true,
)
```

**Why use it?**

It is commonly used for password fields to protect sensitive information.

---

# Additional Examples Included

Besides the three required properties, the demo application also includes examples of:

- Basic TextField
- hintText
- prefixIcon
- suffixIcon
- OutlineInputBorder
- maxLength
- maxLines
- TextEditingController
- onChanged
- onSubmitted
- Styled TextField

---

# Project Structure

```
lib/
│
└── main.dart
```

The demonstration is contained in **main.dart** for simplicity.

---

# Running the Project

## Prerequisites

- Flutter SDK
- Android Studio or VS Code
- Android Emulator or Physical Device

## Clone the Repository

```bash
git clone https://github.com/n-ruranga/text-field-widget-presentation.git
```

## Navigate into the project

```bash
cd text-field-widget-presentation
```

## Install dependencies

```bash
flutter pub get
```

## Run the application

```bash
flutter run
```

# Presentation Checklist

During the presentation, I demonstrate:

- Running the application
- Explaining the purpose of the TextField widget
- Walking through the relevant code
- Demonstrating three TextField properties:
  - `labelText`
  - `keyboardType`
  - `obscureText`
- Explaining how each property changes the user interface
- Discussing practical real-world use cases

---

# Technologies Used

- Flutter
- Dart
- Material Design

---

# Author

**NSHUTI Jabes Ruranga**

African Leadership University

Mobile Development Course

2026