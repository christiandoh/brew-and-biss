import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Importation de tes couleurs et de ton écran Splash
import 'core/theme/app_colors.dart';
import 'features/splash/presentation/splash_screen.dart';

void main() {
  // S'assure que les services Flutter sont initialisés avant de lancer l'app
  WidgetsFlutterBinding.ensureInitialized();

  // Force le mode portrait (très important pour une app mobile bien designée)
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const BrewAndBlissApp());
}

class BrewAndBlissApp extends StatelessWidget {
  const BrewAndBlissApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brew & Bliss',
      debugShowCheckedModeBanner:
          false, // Enlève le petit ruban "DEBUG" en haut à droite
      // --- CONFIGURATION DU THÈME GLOBAL ---
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor:
            AppColors.background, // Le beige clair de ton design
        // Définition de la palette de couleurs principale
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.darkBrown,
          primary: AppColors.darkBrown,
          secondary: AppColors.accentOrange,
          surface: AppColors.background,
        ),

        // Configuration de la police par défaut (Sans-Serif)
        // (À utiliser une fois que tu auras ajouté la police Montserrat dans pubspec.yaml)
        fontFamily: 'Montserrat',

        // Personnalisation de la AppBar par défaut pour coller au design
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: AppColors.textPrimary),
          titleTextStyle: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // --- POINT D'ENTRÉE DE L'APPLICATION ---
      // On démarre sur le Splash Screen
      home: const SplashScreen(),

      // Plus tard, quand tu auras l'écran 2 (Onboarding), on configurera les routes ici
      // pour que le Splash redirige automatiquement vers l'Onboarding.
    );
  }
}
