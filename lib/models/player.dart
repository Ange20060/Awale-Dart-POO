/// Représente un joueur et les graines qu'il a capturées.
class Player {
  final int id;
  final String name;
  int _score;

  Player({
    required this.id,
    required this.name,
    int score = 0,
  }) : _score = score;

  /// Nombre de graines capturées par ce joueur.
  int get score => _score;

  /// Ajoute au score les graines capturées pendant un coup.
  void addSeeds(int seeds) {
    if (seeds <= 0) {
      throw ArgumentError('Le nombre de graines doit être supérieur à 0.');
    }
    _score += seeds;
  }

  @override
  String toString() => 'Player($id, $name, score: $_score)';
}
