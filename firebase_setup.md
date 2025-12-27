# Firebase Setup for Laza App

## 1. Firebase Project
- Create Firebase project
- Add Android + iOS + Web apps

## 2. Firebase Authentication
- Enable Email/Password auth

## 3. Firestore Database
- Create collections:
  - users
  - carts
  - favorites

### Example Structure
users/{uid}:
{
  email: "user@example.com",
  createdAt: Timestamp
}

carts/{uid}/items/{productId}:
{
  title, price, image, quantity
}

favorites/{uid}/items/{productId}:
{
  title, price, image
}

## 4. Firestore Rules (firestore.rules)
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /carts/{userId}/items/{itemId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /favorites/{userId}/items/{itemId} {
      allow read, write: if request.auth.uid == userId;
    }
  }
}
