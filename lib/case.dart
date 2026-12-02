class Case {
  final int index;
  final int joueur;
  int _graines;

  Case(this.index, this.joueur, [int graines = 4]) : _graines = graines;

  int get graines => _graines;
  bool get estVide => _graines == 0;

  void ajouterGraine([int nombre = 1]) => _graines += nombre;

  int vider() {
    final retirees = _graines;
    _graines = 0;
    return retirees;
  }
}