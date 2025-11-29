import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Attempt to initialize Firebase and log the success/failure
    await Firebase.initializeApp();
    print("--- 🟢 Firebase Initialized Successfully ---"); 
  } catch (e) {
    // If initialization fails, print the exact error
    print("--- 🔴 Firebase Initialization Error ---"); 
    print(e.toString());
    // Show a simple error screen if the app can't continue
    runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: Center(
            child: Text(
              "FATAL ERROR: Failed to connect to Firebase. Check console for details.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.red),
            ),
          ),
        ),
      ),
    );
    return; // Stop execution if there's a fatal error
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); 

  @override
  Widget build(BuildContext context) {
    // Use context.read since StreamBuilder handles the stream listening
    final authService = context.read<AuthService>(); 

    return StreamBuilder(
      // The stream that provides the user's login state (User or null)
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        
        // 1. Connection still waiting: Show a loading indicator
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                // Added a color to ensure the indicator is visible
                child: CircularProgressIndicator(color: Colors.blue), 
              ),
            ),
          );
        }

        // 2. Auth state received: Build the main application based on login status
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Student Courses App',
          theme: ThemeData(primarySwatch: Colors.blue), // Added a basic theme
          home: snapshot.data == null 
              ? LoginScreen() // Not logged in
              : HomeScreen(), // Logged in
        );
      },
    );
  }
}