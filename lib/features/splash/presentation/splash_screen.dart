import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/core/theme/app_colors.dart';
import '../../onboarding/presentation/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Barre de statut transparente
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    // Simuler le chargement (3 secondes) puis rediriger
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBrown, // Couleur de secours
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. L'image de fond locale
          Image.asset(
            'assets/images/splash_bg.png', // 👈 Ton image locale ici
            fit: BoxFit.cover,
          ),

          // 2. Overlay dégradé pour faire ressortir le texte blanc
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.6),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // 3. Contenu
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 40.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // --- HAUT : LOGO ET TITRES ---
                  Column(
                    children: [
                      const SizedBox(height: 32),
                      // Logo de lancement
                      Container(
                        width: 104,
                        height: 104,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.28),
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/app_logo_withe.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Titre
                      const Text(
                        'Brew & Bliss',
                        style: TextStyle(
                          fontFamily:
                              'Playfair Display', // Assure-toi d'avoir la police
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Sous-titre avec traits
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 30,
                            height: 1,
                            color: Colors.white54,
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              'COFFEE HOUSE',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white70,
                                letterSpacing: 4.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Container(
                            width: 30,
                            height: 1,
                            color: Colors.white54,
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                      // Slogan
                      const Text(
                        'Good Coffee\nGood Vibes',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily:
                              'Great Vibes', // Assure-toi d'avoir la police
                          fontSize: 36,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),

                  // --- BAS : CHARGEMENT ---
                  Padding(
                    padding: const EdgeInsets.only(bottom: 60.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          'Chargement...',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withValues(alpha: 0.9),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
