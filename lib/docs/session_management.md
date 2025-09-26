# Session Management Documentation

## Overview
The app now uses SharedPreferences for persistent session management, ensuring users stay logged in across app restarts.

## Key Features

### 1. Persistent Session Storage
- User login state is saved to SharedPreferences
- Session data persists across app restarts
- Automatic session restoration on app launch

### 2. Session Data Stored
- `isLoggedIn` - Boolean indicating login status
- `userName` - User's display name
- `userEmail` - User's email address
- `userId` - Unique user identifier
- `selectedAddress` - User's selected delivery address

### 3. Session Lifecycle

#### App Launch Flow
```
App Start → SplashScreen → Check SharedPreferences → Navigate Based on Session
                                                      ↓
                                              If Session Exists → MainScreen
                                                      ↓
                                              If No Session → LoginScreen
```

#### Login Flow
```
LoginScreen → Validate Credentials → Save to SharedPreferences → Navigate to MainScreen
```

#### Logout Flow
```
ProfileScreen → Logout Dialog → Clear SharedPreferences → Navigate to LoginScreen
```

## Implementation Details

### UserSession Class
Located in `lib/models/user.dart`

#### Key Methods:
- `initializeSession()` - Loads session from SharedPreferences
- `login(name, email, userId?)` - Saves login data to SharedPreferences
- `logout()` - Clears all session data from SharedPreferences
- `hasValidSession()` - Checks if valid session exists
- `setSelectedAddress(address)` - Updates selected address

### SessionService Class
Located in `lib/services/session_service.dart`

#### Key Methods:
- `initializeSession()` - Initialize session from storage
- `hasValidSession()` - Check for valid session
- `loginUser(name, email, userId?)` - Login with error handling
- `logoutUser()` - Logout with error handling
- `updateUserProfile(name, email)` - Update user profile
- `getSessionData()` - Get current session data
- `clearAllData()` - Clear all app data

## Usage Examples

### Check Session on App Start
```dart
// In SplashScreen
Future<void> _checkUserSession() async {
  await UserSession.initializeSession();
  
  if (UserSession.isLoggedIn) {
    Navigator.pushReplacementNamed(context, AppRoutes.main);
  } else {
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }
}
```

### Login User
```dart
// In LoginScreen
Future<void> _handleLogin() async {
  try {
    await UserSession.login(
      _emailController.text.split('@')[0],
      _emailController.text,
    );
    Navigator.pushReplacementNamed(context, AppRoutes.main);
  } catch (e) {
    // Handle error
  }
}
```

### Logout User
```dart
// In ProfileScreen
Future<void> _handleLogout() async {
  await UserSession.logout();
  Navigator.pushReplacementNamed(context, AppRoutes.login);
}
```

### Check Session Status
```dart
// Check if user is logged in
if (UserSession.isLoggedIn) {
  // User is logged in
  print('Welcome ${UserSession.userName}');
} else {
  // User is not logged in
  print('Please log in');
}
```

## Error Handling

### Login Errors
- Network failures are handled gracefully
- User feedback provided for failed logins
- Session state remains consistent

### Logout Errors
- SharedPreferences errors are caught
- Navigation continues even if logout fails
- User feedback provided for errors

### Session Restoration Errors
- Default to login screen if session restoration fails
- Graceful degradation for corrupted data
- User can re-login if needed

## Security Considerations

### Data Storage
- Session data stored locally on device
- No sensitive data (passwords) stored
- User can clear data via logout

### Session Validation
- Session validity checked on app start
- Invalid sessions are cleared automatically
- User must re-login if session is corrupted

## Testing Scenarios

### 1. Fresh Install
- App should show login screen
- No session data should exist

### 2. Successful Login
- Session should be saved
- App should navigate to main screen
- Session should persist on restart

### 3. App Restart
- Session should be restored
- User should go directly to main screen
- No need to login again

### 4. Logout
- Session should be cleared
- User should go to login screen
- No session data should remain

### 5. Session Corruption
- Invalid session should be cleared
- User should go to login screen
- App should not crash

## Best Practices

1. **Always check session on app start**
2. **Handle errors gracefully**
3. **Provide user feedback for session operations**
4. **Clear session data on logout**
5. **Validate session data before use**
6. **Use async/await for session operations**
7. **Check if widget is mounted before navigation**
