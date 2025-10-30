# 💬 Flutter Chat Application

A real-time chat application built with Flutter, Bloc state management, and Supabase backend. This application supports both private messaging and group conversations with Arabic language support.

## ✨ Features

### 🔐 Authentication
- **Sign Up**: Create new accounts with email and password
- **Sign In**: Login for existing users
- **Sign Out**: Secure logout functionality

### 💬 Private Chat
- Real-time one-on-one messaging
- Message timestamps and sender identification
- User avatar display
- Real-time message synchronization

### 👥 Group Chat
- Create and manage group chats
- Invite multiple users to groups
- Group-specific messaging
- Group avatar support

### 📱 User Interface
- **Arabic (RTL) Support**: Full right-to-left interface
- **Modern Design**: Clean and intuitive UI
- **Hero Animations**: Smooth avatar transitions
- **Tab Navigation**: Separate views for All, Private, and Group chats
- **Search Functionality**: Find users quickly

### 🎯 Real-time Features
- Instant message updates using Supabase streams
- Live message synchronization
- Automatic chat refresh on new messages

## 🛠️ Tech Stack

- **Framework**: Flutter
- **Language**: Dart
- **State Management**: Flutter Bloc (v8.1.3)
- **Backend**: Supabase (v2.10.3)
- **Localization**: flutter_localizations
- **Data Mapping**: dart_mappable (v4.6.1)

## 📁 Project Structure

```
lib/
├── main.dart
├── feature/
│   ├── auth/
│   │   ├── bloc/
│   │   │   ├── auth_bloc.dart
│   │   │   ├── auth_event.dart
│   │   │   └── auth_state.dart
│   │   └── screens/
│   │       ├── login_in_screen.dart
│   │       └── sign_up_screen.dart
│   └── chat/
│       ├── bloc/
│       │   ├── chat_bloc.dart
│       │   ├── chat_event.dart
│       │   └── chat_state.dart
│       └── screens/
│           ├── conversation_screen.dart
│           ├── group_chat_screen.dart
│           ├── home_screen/
│           │   ├── home_screen.dart
│           │   └── widgets/
│           │       ├── helper_functions.dart
│           │       └── hero_details.dart
│           ├── list_chat.dart
│           └── private_chat_screen.dart
├── models/
│   ├── users/
│   │   ├── users_model.dart
│   │   └── users_model.mapper.dart
│   ├── messages/
│   │   ├── messages_model.dart
│   │   └── messages_model.mapper.dart
│   ├── groups/
│   │   ├── groups_model.dart
│   │   └── groups_model.mapper.dart
│   └── groups_members.dart/
│       ├── group_members_model.dart
│       └── group_members_model.mapper.dart
└── common/
    └── fake_data.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Supabase account
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter-chat-application-sao
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```





3. **Run the application**
   ```bash
   flutter run
   ```




## 📱 Output


https://github.com/user-attachments/assets/ca595aa6-f04b-4fde-b8da-6ce906047789


### Main Features
- **Home Screen**: View all chats (private and groups) with tabs
- **Private Chat**: One-on-one conversations
- **Group Chat**: Multi-user conversations
- **Search**: Find users and start conversations
- **Profile**: View and interact with user avatars

## 🎨 UI Components

- **Hero Widget**: Smooth avatar image transitions
- **Tab Navigation**: Filter chats by type
- **CircleAvatar**: User and group avatars
- **ListTile**: Chat list items with timestamps
- **TextField**: Message input with send button

## 🔧 State Management

The app uses **Flutter Bloc** for state management:

- **AuthBloc**: Handles authentication states (loading, success, error)
- **ChatBloc**: Manages chat operations (loading chats, creating groups)

### Bloc States
- `Initial`: Default state
- `Loading`: Operation in progress
- `Loaded`: Data successfully loaded
- `Error`: Operation failed with error message

## 🌐 Localization

- **Primary Language**: Arabic (RTL support)
- **Secondary Language**: English
- **Locale**: Arabic Saudi (`ar_SA`)

## 🔒 Security Features

- Secure authentication with Supabase Auth
- User-specific data access (users only see their conversations)
- Protected routes with authentication checks
- Secure API key management

## 📦 Dependencies

```yaml
dependencies:
  dart_mappable: ^4.6.1
  flutter_bloc: ^8.1.3
  supabase_flutter: ^2.10.3
  flutter_localizations: sdk
  flutter_chat_core: ^2.0.0
  flutter_chat_ui: ^2.0.0
  uuid: ^4.4.2

dev_dependencies:
  flutter_test: sdk
  flutter_lints: ^5.0.0
  build_runner: ^2.10.1
  dart_mappable_builder: ^4.6.1
```


## 👨‍💻 Authors

- **Saad**
- **Talal**
- **Omar**


