import '../models/move_result.dart';
import '../models/player.dart';
import 'board.dart';

/// Orchestre une partie d'awalé.
class Game {
  final Board board = Board();
  late final Player player1;
  late final Player player2;
  late Player currentPlayer;
  bool isOver = false;

  Game(String name1, String name2) {
    player1 = Player(id: 1, name: name1);
    player2 = Player(id: 2, name: name2);
    currentPlayer = player1;
  }

  /// Le joueur qui ne joue pas le coup en cours.
  Player get opponent => currentPlayer.id == 1 ? player2 : player1;

  /// Joue le trou [index] (index global) pour le joueur courant.
  MoveResult play(int index) {
    throw UnimplementedError('play sera implémenté par Melris et Mikey');
  }

  /// Liste des coups légaux du joueur [player].
  List<int> legalMoves(Player player) {
    throw UnimplementedError('legalMoves sera implémenté par Melris');
  }

  /// Vainqueur de la partie, ou null si match nul ou partie en cours.
  Player? get winner {
    throw UnimplementedError('winner sera implémenté par Melris');
  }
}
