import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'providers/app_provider.dart';
import 'utils/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/main_navigation.dart';
import 'screens/profile_edit_screen.dart';
import 'screens/profile_orders_screen.dart';
import 'screens/profile_favorites_screen.dart';
import 'screens/profile_library_screen.dart';
import 'screens/profile_reviews_screen.dart';
import 'screens/profile_notifications_screen.dart';
import 'screens/profile_help_screen.dart';
import 'screens/profile_about_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr', null);
  runApp(const MundoLibroApp());
}

class MundoLibroApp extends StatelessWidget {
  const MundoLibroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          return MaterialApp(
            title: 'MundoLibro',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: appProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            localizationsDelegates: [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('fr', 'FR'),
              Locale('en', 'US'),
            ],
            locale: const Locale('fr', 'FR'),
            home: const SplashScreen(),
            routes: {
              '/main': (context) => const MainNavigation(),
              '/profile/edit': (context) => const ProfileEditScreen(),
              '/profile/orders': (context) => const ProfileOrdersScreen(),
              '/profile/favorites': (context) => const ProfileFavoritesScreen(),
              '/profile/library': (context) => const ProfileLibraryScreen(),
              '/profile/reviews': (context) => const ProfileReviewsScreen(),
              '/profile/notifications': (context) => const ProfileNotificationsScreen(),
              '/profile/help': (context) => const ProfileHelpScreen(),
              '/profile/about': (context) => const ProfileAboutScreen(),
            },
          );
        },
      ),
    );
  }
}
