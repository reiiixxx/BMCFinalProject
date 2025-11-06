import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';


void main() async {
  // --- START OF CORRECTIONS ---

  // 1. Ensure all bindings are initialized first.
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // 2. Preserve the splash screen until Firebase is initialized.
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // 3. Initialize Firebase. This MUST be done before runApp.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 4. Run the app.
  runApp(const MyApp());

  // 5. Remove the splash screen now that the app is ready.
  FlutterNativeSplash.remove();

  // --- END OF CORRECTIONS ---
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp is the root of your app.
    return MaterialApp(
      // This removes the "Debug" banner.
      debugShowCheckedModeBanner: false,
      title: 'eCommerce App',
      theme: ThemeData(
        // Using colorScheme with a seed is more modern than primarySwatch.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, // Recommended for new apps.
      ),
      // The AuthWrapper correctly handles showing Login or Home screen.
      home: const AuthWrapper(),
    );
  }
}
