# 📱 Flutter Contacts App

A modern **Flutter Contacts Application** built with an **offline-first architecture**, using **Provider**, **Firebase**, and **Sqflite**, following clean architecture and Material 3 design.

---

## ✨ Features

- 📇 Add, edit, and delete contacts
- ⭐ Mark / unmark contacts as favorites
- 📂 Separate screens for Contacts & Favorites
- ✅ Field validation (name, phone, email)
- 📱 Fully responsive UI (all screen sizes)
- 🎨 Clean Material UI 3 design
- 🔄 Seamless online–offline sync

---

## 🌐 Online & Offline Working (Firebase + Sqflite)

This app follows an **offline-first approach** for better performance and reliability.

### 🔹 Offline (Sqflite – Local Database)
- All contacts are stored locally using **Sqflite**
- App works **completely offline**
- UI always reads data from the local database
- Fast performance and instant UI updates

### 🔹 Online (Firebase – Cloud Sync)
- Firebase is used as a **remote sync & backup**
- When internet is available:
    - Local changes are synced to Firebase
    - Firebase updates are fetched and saved to Sqflite

### 🔹 Sync Flow
1. User adds/updates a contact
2. Data is saved instantly to **Sqflite**
3. If online → data syncs to **Firebase**
4. If offline → data remains local and syncs automatically when online

✅ No data loss  
✅ Smooth offline experience  
✅ Local-first, cloud-backed architecture

---

## 🛠 Tech Stack

- Flutter & Dart
- Provider (State Management)
- Firebase (Cloud Database & Sync)
- Sqflite (Local Database)
- Material Design 3

---

## 🚀 Installation

```bash
git clone https://github.com/your-username/flutter-contacts-app.git
cd flutter-contacts-app
flutter pub get
flutter run