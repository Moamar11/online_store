import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:online_store/Screens/layout_screen.dart';
import 'package:online_store/Screens/web_side/addproducts_screen.dart';
import 'package:online_store/Screens/web_side/dashboard_screen.dart';
import 'package:online_store/Screens/web_side/deleteproducts_screen.dart';
import 'package:online_store/Screens/web_side/updateproducts_screen.dart';
import 'package:online_store/Screens/web_side/web_login.dart';
import 'package:online_store/Screens/web_side/web_main.dart';
import 'package:online_store/firebase_options.dart';
import 'package:sizer/sizer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyBt6PDruN3coEN7SqendH4EKP-KL3L63Ww",
            authDomain: "online-store-93f93.firebaseapp.com",
            projectId: "online-store-93f93",
            storageBucket: "online-store-93f93.appspot.com",
            messagingSenderId: "1082222262559",
            appId: "1:1082222262559:web:5938bd4198a38fcfd3982a"));
  } else {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
  }

  SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) => MaterialApp(
        title: 'ONLINE STORE',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: <TargetPlatform, PageTransitionsBuilder>{
              // Set the predictive back transitions for Android.
              TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
            },
          ),
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Colors.white, dialogTheme: DialogThemeData(backgroundColor: Colors.white),
        ),
        home: const LayoutScreen(),
        routes: {
          WebLoginScreen.id: (context) => const WebLoginScreen(),
          WebMainScreen.id: (context) => const WebMainScreen(),
          AddproductsScreen.id: (context) => const AddproductsScreen(),
          UpdateproductsScreen.id: (context) => const UpdateproductsScreen(),
          DeleteproductsScreen.id: (context) => const DeleteproductsScreen(),
          DashboardScreen.id: (context) => const DashboardScreen(),
        },
      ),
    );
  }
}
