import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../home/presentation/home_screen.dart'; // Ajoute l'import
import '../../auth/presentation/login_screen.dart';
import '../../auth/presentation/login_screen.dart'; 

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // On force la barre de statut à être claire sur ce fond sombre
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.cardBrown,
      body: Stack(
        children: [
          // 1. Image de fond plein écran
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_bg.png',
              fit: BoxFit.cover,
            ),
          ),

          // 2. Dégradé pour lire le texte
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.cardBrown.withValues(alpha: 0.94),
                    AppColors.cardBrown.withValues(alpha: 0.35),
                    AppColors.cardBrown.withValues(alpha: 0.82),
                  ],
                  stops: const [0.0, 0.48, 1.0],
                ),
              ),
            ),
          ),

          // 3. Contenu
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 20.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  // Titre
                  const Text(
                    'Bienvenue chez',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    'Brew & Bliss',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Sous-titre
                  Text(
                    'Savourez le meilleur café,\noù que vous soyez.',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 16,
                      color: Colors.white.withValues(alpha: 0.7),
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Liste des atouts
                  _buildFeatureItem(Icons.coffee, 'Café de qualité'),
                  const SizedBox(height: 20),
                  _buildFeatureItem(Icons.bolt, 'Commande rapide'),
                  const SizedBox(height: 20),
                  _buildFeatureItem(Icons.delivery_dining, 'Livraison fiable'),

                  const Spacer(), // Pousse le reste vers le bas
                  // Pagination (Points)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(true),
                      _buildDot(false),
                      _buildDot(false),
                      _buildDot(false),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Bouton Commencer
                  CustomButton(
                    text: 'Commencer',
                    isPrimary: false, // Bouton blanc
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                      // Action à venir...
                    },
                  ),

                  const SizedBox(height: 20),

                  // Lien Se connecter
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Se connecter',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          color: Colors.white,
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget pour les atouts (Icône + Texte)
  Widget _buildFeatureItem(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: AppColors.background, // Le cercle beige
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.darkBrown, size: 24),
        ),
        const SizedBox(width: 16),
        Text(
          text,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // Widget pour les points de pagination
  Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 24 : 8, // Le point actif est plus large
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.white.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
