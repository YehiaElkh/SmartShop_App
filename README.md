# 🛍️ SmartShop - Application E-Commerce Flutter

[![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Application mobile e-commerce moderne développée avec Flutter, intégrant toutes les fonctionnalités essentielles d'une marketplace professionnelle.

## 📱 Captures d'écran

>[p1](/home/angelo/DMM/smartshop/ScreenApp/p1.png)
>[p2](/home/angelo/DMM/smartshop/ScreenApp/p2.png)
>[p3](/home/angelo/DMM/smartshop/ScreenApp/p3.png)
>[p4](/home/angelo/DMM/smartshop/ScreenApp/p4.png)
>[p5](/home/angelo/DMM/smartshop/ScreenApp/p5.png)
>[p6](/home/angelo/DMM/smartshop/ScreenApp/p6.png)
>[p7](/home/angelo/DMM/smartshop/ScreenApp/p7.png)
>[p8](/home/angelo/DMM/smartshop/ScreenApp/p8.png)
>[p9](/home/angelo/DMM/smartshop/ScreenApp/p9.png)e

## ✨ Fonctionnalités

### 🎯 Fonctionnalités principales
- ✅ Navigation fluide entre pages multiples
- ✅ Liste de produits avec grille responsive
- ✅ Détails produit avec animations Hero
- ✅ Panier d'achat avec gestion des quantités
- ✅ Système de favoris persistant (SQLite)
- ✅ Recherche en temps réel multi-critères
- ✅ Filtrage par catégories
- ✅ Profil utilisateur personnalisable
- ✅ Paramètres avec mode sombre

### 🚀 Innovations avancées
- 🎨 Onboarding interactif (3 slides)
- 🔍 Quick View (aperçu rapide)
- 📊 Historique des actions
- 🌐 Tests API HTTP intégrés (GET/POST/PUT/DELETE)
- 🎭 Animations et transitions fluides
- 💾 Persistance des données (SQLite + SharedPreferences)
- 📱 Pull-to-refresh
- 🔔 Badge compteur dynamique

## 🏗️ Architecture
```
lib/
├── main.dart                 # Point d'entrée
├── theme/
│   └── app_theme.dart       # Configuration thème
├── models/
│   ├── product.dart         # Modèle Produit
│   ├── user.dart            # Modèle Utilisateur
│   └── cart_item.dart       # Modèle Panier
├── services/
│   ├── db_service.dart      # Service SQLite
│   ├── json_service.dart    # Service JSON
│   └── api_service.dart     # Service API HTTP
├── widgets/
│   ├── product_card.dart    # Widget carte produit
│   ├── product_tile.dart    # Widget liste produit
│   ├── section_title.dart   # Widget titre section
│   └── category_chip.dart   # Widget catégorie
├── pages/
│   ├── splash_screen.dart   # Onboarding
│   ├── main_screen.dart     # Navigation principale
│   ├── home_page.dart       # Page d'accueil
│   ├── product_page.dart    # Détails produit
│   ├── cart_page.dart       # Panier
│   ├── favorites_page.dart  # Favoris
│   ├── search_page.dart     # Recherche
│   ├── profile_page.dart    # Profil
│   ├── settings_page.dart   # Paramètres
│   ├── history_page.dart    # Historique
│   └── api_products_page.dart # Tests API
└── utils/
    └── log.dart             # Système de logs
```

## 🛠️ Technologies utilisées

- **Framework**: Flutter 3.0+
- **Langage**: Dart 3.0+
- **Base de données**: SQLite (sqflite_common_ffi)
- **Stockage local**: SharedPreferences
- **Réseau**: HTTP package
- **Design**: Material Design 3

## 📦 Installation

### Prérequis
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code

### Étapes

1. **Cloner le repository**
```bash
git clone https://github.com/YehiaElkh/smartshop.git
cd smartshop
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Lancer l'application**
```bash
flutter run
```

## 🎨 Personnalisation

### Modifier les couleurs
Éditez `lib/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF009688);
static const Color secondaryColor = Color(0xFF00BCD4);
```

### Ajouter des produits
Éditez `assets/products.json`:
```json
{
  "id": "7",
  "name": "Nouveau Produit",
  "price": "XXX DH",
  "description": "Description...",
  "category": "Categorie",
  "rating": 4.5
}
```

## 📊 Statistiques

- **Lignes de code**: ~3000+
- **Nombre de pages**: 10
- **Widgets personnalisés**: 15+
- **Services**: 3
- **Modèles**: 3
- **Fonctionnalités**: 48+

## 🎓 Contexte académique

Projet réalisé dans le cadre du module **Développement Mobile Multiplateforme** (TPs 1-6).

**Filière**: GINF2 + IA2 + ROC2  
**Enseignant**: BOUDCHICHE MOHAMED  
**Année**: 2025/2026

## 📝 Licence

MIT License - Voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 👨‍💻 Auteur

**Yahya Elkhoulati**
- GitHub: [@YehiaElkh](https://github.com/YehiaElkh)
- Email: yahyaelkhoulati@ump.ac.ma

## 🙏 Remerciements

- Professeur BOUDCHICHE MOHAMED pour l'enseignement
- La communauté Flutter pour la documentation
- Tous les contributeurs open-source

---

⭐ **Si ce projet vous a aidé, n'hésitez pas à lui donner une étoile !** ⭐
