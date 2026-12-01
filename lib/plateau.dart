import 'case.dart';

class Plateau {
  static const int nbCases = 12;
  final List<Case> cases;

  Plateau()
      : cases = List.generate(
          nbCases,
          (i) => Case(i, i < 6 ? 0 : 1),
        );

  Case caseA(int index) => cases[index % nbCases];

  Case suivante(Case c) => caseA(c.index + 1);

  List<Case> casesDuJoueur(int joueur) =>
      cases.where((c) => c.joueur == joueur).toList();

  int grainesDuJoueur(int joueur) =>
      casesDuJoueur(joueur).fold(0, (somme, c) => somme + c.graines);

  int get totalGraines => cases.fold(0, (s, c) => s + c.graines);

  void afficher() {
    final haut = [for (var i = 11; i >= 6; i--) cases[i].graines];
    final bas = [for (var i = 0; i < 6; i++) cases[i].graines];
    print('J2 : $haut');
    print('J1 : $bas');
  }
}