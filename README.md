# Jeu du Pendu (Dart Console)

Projet collaboratif en Dart structuré en modules pour une équipe de 4 personnes, compatible Linux et Windows.

## Architecture du projet
- `bin/pendu.dart` : point d'entrée et boucle principale (score et rejouer)
- `lib/moteur_pendu.dart` : règles et déroulement d'une partie
- `lib/affichage_pendu.dart` : affichage console, potence et messages
- `lib/donnees_pendu.dart` : mots à deviner et dessins ASCII
- `test/pendu_test.dart` : tests unitaires

## Lancer le projet
```bash
dart pub get
dart analyze
dart run