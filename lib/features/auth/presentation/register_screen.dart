import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_textfield.dart';
import '../../home/presentation/home_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));

    return Scaffold(
      backgroundColor: AppColors.darkBrown,
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. L'image de fond
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_bg.png', // 👈 La même image de fond
              fit: BoxFit.cover,
            ),
          ),
          
          // 2. Le voile sombre
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.6), 
            ),
          ),

          // 3. Le contenu
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  const Text(
                    'Créer un compte',
                    style: TextStyle(
                      fontFamily: 'Playfair Display',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Rejoignez-nous pour savourer le meilleur café.',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Champs
                  const CustomTextField(
                    hintText: 'Nom complet',
                    prefixIcon: Icons.person_outline,
                  ),
                  const CustomTextField(
                    hintText: 'Adresse email',
                    prefixIcon: Icons.email_outlined,
                  ),
                  const CustomTextField(
                    hintText: 'Mot de passe',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                  ),
                  const CustomTextField(
                    hintText: 'Confirmer le mot de passe',
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  CustomButton(
                    text: "S'inscrire",
                    onPressed: () {
                      // Simulation de connexion réussie
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                        (route) => false, 
                      );
                    },
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Lien vers Connexion
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Déjà un compte ? ",
                        style: TextStyle(fontFamily: 'Montserrat', color: Colors.white70),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context); 
                        },
                        child: const Text(
                          "Se connecter",
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}