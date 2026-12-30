import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:firebase_core/firebase_core.dart';

import 'screens/categories_screen.dart';
import 'screens/meals_screen.dart';
import 'screens/recipe_screen.dart';
import 'screens/favorites_screen.dart';
import 'services/favorites_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final isAndroid = !foundation.kIsWeb &&
      foundation.defaultTargetPlatform ==
          foundation.TargetPlatform.android;

  if (isAndroid) {
    final app = await Firebase.initializeApp();

    foundation.debugPrint(
      'Firebase project: ${app.options.projectId}',
    );
  }

  await FavoritesService.loadFavorites();

  runApp(const MyApp());

  if (isAndroid) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await NotificationService.initialize();
      } catch (error) {
        foundation.debugPrint(
          'Notification setup error: $error',
        );
      }
    });
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: NotificationService.navigatorKey,
      scaffoldMessengerKey: NotificationService.messengerKey,
      title: 'Recipes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F8F8),
      ),
      home: const CategoriesScreen(),
      routes: {
        '/meals': (context) {
          final category = ModalRoute.of(context)!
              .settings.arguments as String;

          return MealsScreen(category: category);
        },

        '/recipe': (context) {
          final id = ModalRoute.of(context)!
              .settings.arguments as String?;

          return RecipeScreen(id: id);
        },

        '/favorites': (context) {
          return const FavoritesScreen();
        },
      },
    );
  }
}