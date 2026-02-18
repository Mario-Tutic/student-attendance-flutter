Attention!!
Firestore rules are restristed. Go to firebase console/firestore/rules and change code inside to:
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Apply to all documents in all collections
    match /{document=**} {
      // Only allow access if the user is signed in
      allow read, write: if request.auth != null;
    }
  }
}

# Student Attendance App (Flutter)

This is a Flutter mobile application designed for tracking student attendance. The app was created as a learning project to practice Flutter fundamentals, including UI design, state management, and basic navigation.

## Tech Stack
- Flutter
- Dart

## Screenshots

### Home Screens
<table>
<tr>
  <td><img src="screenshots/home1.png" alt="Home1" width="250"/></td>
  <td><img src="screenshots/home2.png" alt="Home2" width="250"/></td>
  <td><img src="screenshots/home3.png" alt="Home3" width="250"/></td>
</tr>
</table>

### Login & Register
<table>
<tr>
  <td><img src="screenshots/login.png" alt="Login" width="250"/></td>
  <td><img src="screenshots/register.png" alt="Register" width="250"/></td>
</tr>
</table>

### Subjects
<table>
<tr>
  <td><img src="screenshots/newSubject.png" alt="New Subject" width="250"/></td>
  <td><img src="screenshots/subject1.png" alt="Subject1" width="250"/></td>
  <td><img src="screenshots/subject2.png" alt="Subject2" width="250"/></td>
</tr>
<tr>
  <td><img src="screenshots/subject3.png" alt="Subject3" width="250"/></td>
  <td><img src="screenshots/subject4.png" alt="Subject4" width="250"/></td>
  <td></td>
</tr>
</table>
