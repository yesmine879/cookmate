import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'data/hive_service.dart';
import 'data/models/recipe.dart';
import 'data/models/user.dart';
import 'screens/login_screen.dart';
import 'screens/main_screen.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('fr_FR', null);
  await Hive.initFlutter();

  if (!Hive.isAdapterRegistered(0)) {
    Hive.registerAdapter(RecipeAdapter());
  }
  if (!Hive.isAdapterRegistered(1)) {
    Hive.registerAdapter(AppUserAdapter());
  }

  await HiveService.init();
  await Hive.openBox('userBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box('userBox').listenable(keys: ['isDarkMode']),
      builder: (context, box, child) {
        final isDarkMode = box.get('isDarkMode', defaultValue: false) as bool;

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'CookMate',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: const AuthChecker(),
        );
      },
    );
  }
}

class AuthChecker extends StatelessWidget {
  const AuthChecker({super.key});

  @override
  Widget build(BuildContext context) {
    final userBox = Hive.box('userBox');
    final bool isLoggedIn =
        userBox.get('isLoggedIn', defaultValue: false) as bool;
    return isLoggedIn ? const MainScreen() : const LoginScreen();
  }
}
