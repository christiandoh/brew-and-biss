import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      // On garde la couleur de fond au cas où l'image met du temps à charger
      backgroundColor: AppColors.background,
      body: Stack(
        children: <Widget>[
          // 1. L'IMAGE DE FOND — légèrement descendue pour dégager le livreur.
          Positioned.fill(
            child: ClipRect(
              child: Transform.translate(
                offset: const Offset(0, 48),
                child: Image.asset(
                  'assets/images/tracking_scooter.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // 2. LE DÉGRADÉ (Pour que le texte reste lisible)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    AppColors.background,
                    AppColors.background.withValues(alpha: 0.82),
                    Colors.transparent,
                  ],
                  stops: const <double>[0.0, 0.38, 0.62],
                ),
              ),
            ),
          ),

          // 3. LE CONTENU (AppBar, Timeline, Bannière)
          SafeArea(
            child: Column(
              children: <Widget>[
                _buildAppBar(context),
                const SizedBox(height: 20),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        // Les étapes de la timeline
                        _buildTimelineStep(
                          title: 'Commande confirmée',
                          time: '08:15',
                          isActive: true,
                          isCompleted: true,
                        ),
                        _buildTimelineStep(
                          title: 'En préparation',
                          time: '08:20',
                          isActive: true,
                          isCompleted: false,
                          isLast: false,
                        ),
                        _buildTimelineStep(
                          title: 'En livraison',
                          time: '',
                          isActive: false,
                          isCompleted: false,
                        ),
                        _buildTimelineStep(
                          title: 'Livrée',
                          time: '',
                          isActive: false,
                          isCompleted: false,
                          isLast: true,
                        ),

                        const Spacer(), // Pousse la bannière tout en bas
                        // Bannière d'état
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.notificationBackground,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: <BoxShadow>[
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const Text(
                                'Votre commande est en route !',
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Arrivée estimée : 15 min',
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontSize: 14,
                                  color: AppColors.textPrimary.withValues(
                                    alpha: 0.7,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30), // Espace sous la bannière
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- APP BAR ---
  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Retour',
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20,
              color: AppColors.textPrimary,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Suivi de commande',
                style: TextStyle(
                  fontFamily: 'Playfair Display',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  // --- WIDGET DE L'ÉTAPE (TIMELINE) ---
  Widget _buildTimelineStep({
    required String title,
    required String time,
    required bool isActive,
    required bool isCompleted,
    bool isLast = false,
  }) {
    final Color activeColor = AppColors.darkBrown;
    final Color inactiveColor = AppColors.inactive;
    final Color color = isActive ? activeColor : inactiveColor;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isCompleted ? activeColor : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 2),
              ),
              child: isCompleted
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
            if (!isLast) Container(width: 2, height: 50, color: color),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 16,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                  color: isActive
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
              if (time.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
