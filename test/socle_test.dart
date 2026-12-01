import 'package:awale/game/board.dart';
import 'package:test/test.dart';

void main() {
  test('le plateau démarre avec 12 trous de 4 graines', () {
    final board = Board();

    expect(board.holes.length, 12);
    expect(board.holes.every((seeds) => seeds == 4), isTrue);
    expect(board.seedsInCamp(1), 24);
    expect(board.seedsInCamp(2), 24);
  });

  test('les trous 0 à 5 appartiennent au joueur 1', () {
    final board = Board();

    expect(board.isOwnedBy(0, 1), isTrue);
    expect(board.isOwnedBy(5, 1), isTrue);
    expect(board.isOwnedBy(6, 1), isFalse);

    expect(board.isOwnedBy(6, 2), isTrue);
    expect(board.isOwnedBy(11, 2), isTrue);
    expect(board.isOwnedBy(0, 2), isFalse);
  });

  test('copy ne modifie pas le plateau original', () {
    final board = Board();
    final clone = board.copy();

    clone.holes[0] = 0;

    expect(board.holes[0], 4);
    expect(clone.holes[0], 0);
  });
}
