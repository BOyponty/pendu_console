import 'dart:io';
import 'dart:math';

import 'package:pendu/affichage_pendu.dart';
import 'package:pendu/moteur_pendu.dart';

void main() {
  final random = Random();
  int victoires = 0;
  int defaites = 0;

  do {
    final resultat = jouerPartie(random);

    if (resultat == StatutPartie.gagne) {
      victoires++;
    } else if (resultat == StatutPartie.perdu) {
      defaites++;
    }

    afficherScoreActuel(victoires, defaites);
    stdout.write('Voulez-vous rejouer ? (o/n) : ');
    final reponse = stdin.readLineSync()?.trim().toLowerCase();

    if (reponse != 'o' && reponse != 'oui') {
      afficherBilanFinal(victoires, defaites);
      break;
    }

    effacerEcran();
  } while (true);
}