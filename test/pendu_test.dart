import 'package:pendu/affichage_pendu.dart';
import 'package:pendu/donnees_pendu.dart';
import 'package:test/test.dart';

void main() {
  test('La liste de mots contient des mots valides en majuscules', () {
    expect(motsPossibles, isNotEmpty);
    for (final mot in motsPossibles) {
      expect(RegExp(r'^[A-Z]+$').hasMatch(mot), isTrue);
    }
  });

  test('Les étapes du pendu contiennent 7 dessins (0 à 6 vies)', () {
    expect(etapesPendu.length, equals(7));
  });

  test('Le mot masqué révèle uniquement les lettres trouvées', () {
    final resultat = formaterMotMasque('FLUTTER', {'F', 'T'});
    expect(resultat, equals('F _ _ T T _ _'));
  });
}