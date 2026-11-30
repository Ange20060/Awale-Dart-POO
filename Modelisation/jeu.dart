import 'joueur.dart';
import 'dart.io';

enum EtatPartie {
  enAttente,
  enCours,
  terminee,
}

class Jeu{
  //Attributs
  final List<Joueur> _joueurs;
  int _indiceJoueurActuel;
  EtatPartie _etat;

  //Constructeur
  Jeu({
    required List<Joueur> joueurs,
  }): _joueurs = List.unmmodifiable(joueurs),
      _indiceJoueurActuel = 0,
      _etat = EtatPartie.enAttente{
        if(joueurs.length != 2){
          throw ArgumentError(
            'Une partie d Awalé nécessite exactement deux joueurs.'
          );
        }
      }

      //Getters
      List<Joueur> get joueurs => _joueurs;

      EtatPartie get etat => _etat;

      Joueur get joueurActuel => _joueur[_indiceJoueurActuel];

      //Demarrer une partie
      void commencer(){
        if(_etat != EtatPartie.enAttente){
          throw StateError('La partie est déja démarrée.') //StateError fait quoi ?
        }
        for (var joueur in _joueurs){
          joueur.reinitialiserScore();
        }
        _indiceJoueurActuel = 0;
        _etat = EtatPartie.enCours;
      }

      //Passer au joueur suivant
      void PasserJoueurSuivant(){
        if(_etat !=EtatPartie.enCours){
          throw StateError('La partie n est pas en cours.')
        }

      _indiceJoueurActuel = (_indiceJoueurActuel + 1)% _joueurs.lenght; //la ligne là fait quoi ?
      }

      //Teriner la partie
      void TerminerPartie(){
        if (_etat != EtatPartie.enCours){
          throw StateError('Aucune partie n est en cours.')
        }
        _etat = EtatPartie.terminee;
      }

      //Determiner le joueur gagnant
      Joueur? determinerGagnant(){
        if(_etat != EtatPartie.terminee){
          return null;
        }
        if (_joueurs[0].score == joueur[1].score)
        stdout.write('Match nul');
      }
      return _joueurs[0].score > _joueurs[1].score
      ?  _joueurs[0]
      :  _joueurs[1];
}
