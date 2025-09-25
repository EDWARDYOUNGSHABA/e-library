import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Welcome & Authentication
import 'Welcome/welcome.dart';
import 'Authentication/sign_in.dart';
import 'Authentication/sign_up.dart';

// Dashboard Pages
import 'Dashboard/home_page.dart';
import 'Book management/management.dart';
import 'User management/users.dart';
import 'Borrow management/borrow_management.dart';
import 'Reports/reports.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Library Admin',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.white,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const AdminWelcomePage(),
        "/signin": (context) => const AdminSignInPage(),
        "/signup": (context) => const AdminSignUpPage(),
        "/home": (context) => const AdminHomePage(),
        "/bookManagement": (context) => const BookManagementPage(),
        "/userManagement": (context) => const UserManagementPage(),
        "/borrowReturnManagement": (context) => const BorrowReturnPage(),
        "/reportsAnalytics": (context) => const ReportsAnalyticsPage(),
      },
    );
  }
}
