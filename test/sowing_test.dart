import 'package:awale/game/board.dart';
import 'package:test/test.dart';

// Petite fonction pour compter toutes les graines d'un plateau.
int totalSeeds(List<int> holes) {
  int total = 0;
  for (int i = 0; i < holes.length; i++) {
    total = total + holes[i];
  }
  return total;
}

void main() {
  test('exemple du cahier : 6 graines au trou 2', () {
    // PRÉPARER : un plateau, puis 6 graines dans le trou 2.
    final board = Board();
    board.holes[2] = 6;

    // AGIR : je sème depuis le trou 2.
    final arrival = board.sow(2);

    // VÉRIFIER : l'arrivée doit être 8...
    expect(arrival, 8);

    // ... et le plateau doit être exactement celui du cahier.
    expect(board.holes, [4, 4, 0, 5, 5, 5, 5, 5, 5, 4, 4, 4]);
  });

  test('tour complet : 4 graines au trou 10', () {
    final board = Board();

    final arrival = board.sow(10);

    expect(arrival, 2);
    expect(board.holes, [5, 5, 5, 4, 4, 4, 4, 4, 4, 4, 0, 5]);
  });

  test('une seule graine au trou 5', () {
    final board = Board();
    board.holes[5] = 1;

    final arrival = board.sow(5);

    expect(arrival, 6);
    expect(board.holes[5], 0);
    expect(board.holes[6], 5);
  });

  test('le semis ne perd aucune graine', () {
    final board = Board();
    board.holes[2] = 6;

    final before = totalSeeds(board.holes);
    board.sow(2);
    final after = totalSeeds(board.holes);

    expect(after, before);
  });
}
