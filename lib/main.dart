import 'package:assessment/firebase_options.dart';
import 'package:assessment/screens/splash.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart'; // Import your CartProvider
import 'screens/home_screen.dart'; // Import your HomeScreen
import 'screens/product_details_screen.dart'; // Import your ProductDetailsScreen
import 'screens/cart_screen.dart'; // Import your CartScreen

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Preserve native splash until Flutter draws first frame
  FlutterNativeSplash.preserve(widgetsBinding: WidgetsFlutterBinding.ensureInitialized());

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Remove native splash after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
    });

    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.brown),
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => SplashScreen(),
          '/home': (context) => const HomeScreen(),
          //'/product-details': (context) => const ProductDetailsScreen(
          //  product: null, // Replace with actual product or handle via arguments
         // ),
          '/cart': (context) => const CartScreen(),
          '/checkout': (context) => const Placeholder(), // Replace with CheckoutScreen
        },
      ),
    );
  }
}