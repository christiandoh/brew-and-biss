lib/
│
├── main.dart                  # Point d'entrée de l'application
│
├── core/                      # Le noyau de l'app (configurations globales)
│   ├── theme/
│   │   ├── app_colors.dart    # Toutes tes couleurs (hex)
│   │   ├── app_text_styles.dart # Tes polices (Playfair, Montserrat...)
│   │   └── app_theme.dart     # Le thème global (Material 3)
│   ├── constants/
│   │   └── app_assets.dart    # Chemins des images et icônes
│   └── routes/
│       └── app_router.dart    # Gestion de la navigation (ex: GoRouter)
│
├── shared/                    # Composants réutilisables DANS TOUTE l'app
│   ├── widgets/
│   │   ├── custom_button.dart # Le bouton "Commencer" (réutilisé partout)
│   │   ├── custom_textfield.dart
│   │   └── custom_appbar.dart
│   └── utils/
│       └── helpers.dart       # Fonctions utilitaires (ex: formatage prix)
│
└── features/                  # Les modules de l'application
    ├── splash/                # Écran 1 : Chargement
    │   └── presentation/
    │       └── splash_screen.dart
    │
    ├── onboarding/            # Écran 2 : Bienvenue
    │   └── presentation/
    │       └── onboarding_screen.dart
    │
    ├── home/                  # Écran 3 : Accueil (Brew & Bliss)
    │   └── presentation/
    │       └── home_screen.dart
    │
    ├── menu/                  # Écran 4 : Menu
    │   └── presentation/
    │       └── menu_screen.dart
    │
    ├── cart/                  # Écran 5 : Panier
    │   └── presentation/
    │       └── cart_screen.dart
    │
    ├── tracking/              # Écran 6 : Suivi de commande
    │   └── presentation/
    │       └── tracking_screen.dart
    │
    └── profile/               # Écran 7 : Profil
        └── presentation/
            └── profile_screen.dart





mon_projet/
│
├── lib/                  # Ton code Dart
├── android/              # Config Android
├── ios/                  # Config iOS
│
└── assets/               # 📂 TOUTES TES RESSOURCES ICI
    ├── images/           # 📸 Tes photos (fond de café, muffins, etc.)
    │   ├── splash_bg.jpg
    │   ├── onboarding_bg.jpg
    │   └── ...
    │
    ├── icons/            # 🎨 Tes icônes personnalisées (si tu n'utilises pas Material Icons)
    │   └── coffee_logo.png
    │
    └── fonts/            # ✍️ Tes polices téléchargées (Playfair, Montserrat, etc.)
        ├── PlayfairDisplay-Bold.ttf
        └── ...