import 'package:awale/game/game.dart';

void main() {
  final game = Game('Joueur 1', 'Joueur 2');

  print('Awale');
  print('Plateau initial : ${game.board.holes}');
  print('Score : ${game.player1.score} - ${game.player2.score}');
}
