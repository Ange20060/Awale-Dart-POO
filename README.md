# Awale-Dart-POO

Developpement du jeu d'awale avec la POO Dart

## Taches de Mikey

Mikey doit implementer avec la POO Dart :

- les regles de capture des graines ;
- les regles de fin de partie ;
- le calcul et l'affichage du score.

## Taches de Macia

Macia doit implementer avec la POO Dart :

- le plateau du jeu Awale ;
- les cases du plateau ;
- la gestion des graines dans chaque case.

## Taches de Mario

Mario doit implementer avec la POO Dart la mecanique de distribution des graines :

- selectionner une case de son camp ;
- vider les graines de la case selectionnee ;
- repartir une graine dans chaque case suivante ;
- respecter le sens de distribution du jeu Awale ;
- gerer les tours completes lorsque plusieurs graines sont distribuees.

## Taches de Melris

Melris doit realiser la modelisation POO avec Dart :

- la classe `Joueur` ;
- les informations et le comportement associes a chaque joueur ;
- la classe `Jeu` ;
- l'organisation generale d'une partie ;
- la coordination entre les joueurs, le plateau et les regles du jeu.




# Contribution – Modélisation POO

## 1. Responsable

- Nom : Melris
- Branche : branche-melris

## 2. Classes développées

### Classe Joueur

Fichier : `lib/models/joueur.dart`

Responsabilité :
Représenter un participant à la partie d'Awalé.

Attributs :

- `_id` : identifiant du joueur.
- `_nom` : nom du joueur.
- `_score` : nombre de graines capturées.

Méthodes :

- `ajouterGraines()` : incrémenter le score.
- `reinitialiserScore()` : réinitialiser le score.
- `toString()` : représentation textuelle du joueur.

### Classe Jeu

Fichier : `lib/models/jeu.dart`

Responsabilité :
Gérer le cycle de vie et l'organisation générale d'une partie.

Attributs :

- `_joueurs` : liste des deux joueurs.
- `_indiceJoueurActuel` : index du joueur actif.
- `_etat` : état actuel de la partie.

Méthodes :

- `commencer()` : initialiser la partie.
- `passerAuJoueurSuivant()` : changer de joueur.
- `terminerPartie()` : terminer la partie.
- `determinerGagnant()` : comparer les scores.

## 3. Concepts POO appliqués

- Encapsulation
- Constructeurs nommés
- Getters et setters
- Énumérations
- Composition entre objets
- Redéfinition de méthodes (`@override`)

## 4. Tests

- Vérification des constructeurs.
- Vérification de la gestion des scores.
- Vérification du changement de joueur.
- Vérification des états de la partie.
- Vérification de la détermination du gagnant.

## 5. État d'avancement

En cours.
