/// Résultat d'un coup, lisible par l'interface.
class MoveResult {
  final bool valid;
  final String message;
  final int capturedSeeds;

  const MoveResult.valid({
    this.capturedSeeds = 0,
    this.message = '',
  }) : valid = true;

  const MoveResult.invalid(this.message)
      : valid = false,
        capturedSeeds = 0;
}
