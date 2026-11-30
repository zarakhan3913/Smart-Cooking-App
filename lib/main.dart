import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAfnF35ERlurUUk05fNPM7qlUZ9aeTIeaY",
      authDomain: "cookingapp-9d0bc.firebaseapp.com",
      projectId: "cookingapp-9d0bc",
      storageBucket: "cookingapp-9d0bc.appspot.com",
      messagingSenderId: "481008467188",
      appId: "1:481008467188:web:c940d9802bb219e9bc72a1",
      measurementId: "G-81QBGFW8HK",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
