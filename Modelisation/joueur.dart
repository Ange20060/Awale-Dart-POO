class Joueur{
  //Attributs privés
  final int _id; //pourquoi _id REPONSE: "_" permet de rendre la variable privée
  String _nom;
  int _score;
  //Constructeur
  Joueur({
    required int id,
    required String nom,
  }) : id = id,
      _nom = nom,
      _score = 0;
  //Getters
  int get id => _id;
  String get nom => _nom;
  int get score => _score;

  //Modifier le nom
  set nom(String nouveauNom){
    if(nouveauNom.trim().isNotEmpty){
      _nom = nouveauNom.trim();
    }
  }
  //Ajouter les graines capturées
  void ajouterGraine(int nombre){
    if(nombre <= 0){
      throw ArgumentError(
        'Le nombre de graines doit être supérieur a 0.'
      );
    }
    _score += nombre;
  }
  //Réinitialiser le score
  void reinitialiserScore(){
    _score = 0;
  }

  //Information du joueur
  @override
  String toString(){
    return 'Joueur($_id, $_nom, Score: $_score)';
  }
}
