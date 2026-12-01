/// Plateau d'awalé : 12 trous, 4 graines par trou au départ.
class Board {
  static const int holeCount = 12;
  static const int seedsPerHole = 4;

  /// Contenu des 12 trous.
  /// Les index 0 à 5 appartiennent au joueur 1,
  /// les index 6 à 11 appartiennent au joueur 2.
  final List<int> holes = List.filled(holeCount, seedsPerHole);

  /// Nombre de graines dans le trou [index].
  int seedsAt(int index) => holes[index];

  /// Indique si le trou [index] appartient au joueur [playerId] (1 ou 2).
  bool isOwnedBy(int index, int playerId) {
    if (playerId == 1) {
      return index >= 0 && index < 6;
    }
    return index >= 6 && index < holeCount;
  }

  /// Nombre total de graines dans le camp du joueur [playerId].
  int seedsInCamp(int playerId) {
    final start = playerId == 1 ? 0 : 6;
    final end = playerId == 1 ? 6 : holeCount;
    var total = 0;
    for (var i = start; i < end; i++) {
      total += holes[i];
    }
    return total;
  }

  /// Sème les graines du trou [start] et retourne l'index d'arrivée.
  ///
  /// [start] est un index global (0 à 11). Le trou doit être non vide ;
  /// c'est Game qui vérifie cette condition avant d'appeler cette méthode.
  int sow(int start) {
    throw UnimplementedError('sow sera implémenté par Mario');
  }

  /// Copie profonde du plateau, pour simuler un coup sans le modifier.
  Board copy() {
    final clone = Board();
    for (var i = 0; i < holeCount; i++) {
      clone.holes[i] = holes[i];
    }
    return clone;
  }
}
