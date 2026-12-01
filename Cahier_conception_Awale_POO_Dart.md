CAHIER DE CONCEPTION 

# **Développer un jeu d’AWALÉ en Dart** 

Logique du jeu • Règles • Algorithmes • Architecture orientée objet 

|**Joueur 2**|**5**|**4**|**3**|**2**|**1**|**0**|
|---|---|---|---|---|---|---|
||**○ ○ ○ ○**|**○ ○ ○ ○**|**○ ○ ○ ○**|**○ ○ ○ ○**|**○ ○ ○ ○**|**○ ○ ○ ○**|
||**○ ○ ○ ○**|**○ ○ ○ ○**|**○ ○ ○ ○**|**○ ○ ○ ○**|**○ ○ ○ ○**|**○ ○ ○ ○**|
|**Joueur 1**|**0**|**1**|**2**|**3**|**4**|**5**|



Document de préparation — niveau débutant à intermédiaire Langage : Dart • Paradigme : Programmation Orientée Objet 

Objectif : comprendre les règles et transformer le jeu en objets, classes, méthodes et algorithmes avant d’écrire l’interface. 

Cahier de conception — Awalé en Dart / POO 

Page 1 

## **1. Objectif du projet** 

Nous allons programmer une version jouable de l’Awalé pour deux joueurs. Le but de cet exercice n’est pas seulement d’obtenir un jeu qui fonctionne : il s’agit surtout d’apprendre à organiser un programme avec la POO en Dart. 

G<sup>Modéliser le plateau, les joueurs et la partie avec des classes.</sup> 

- G<sup>Appliquer les règles du jeu dans une logique indépendante de l’interface.</sup> 

- G<sup>Valider les coups et gérer les situations particulières.</sup> 

G<sup>Afficher l’état du jeu dans une interface console au départ, puis éventuellement dans Flutter.</sup> 

Principe d’architecture : le moteur du jeu décide de ce qui est autorisé et de ce qui se passe. L’interface ne fait qu’afficher les informations et transmettre les actions du joueur. 

## **2. Matériel et disposition** 

La variante retenue utilise un plateau de 12 trous (ou cases), répartis en deux rangées de 6. Chaque trou contient initialement 4 graines, soit 48 graines au total. 

- G<sup>Chaque joueur possède une rangée de 6 trous.</sup> 

- G<sup>Les trous sont numérotés de 0 à 5 dans le sens de lecture de leur propriétaire.</sup> 

- G<sup>Le score d’un joueur correspond aux graines qu’il a capturées et mises de côté.</sup> 

- G<sup>Les graines encore présentes dans les trous ne sont pas encore des points.</sup> 

### **Représentation interne conseillée** 

```
index global :  0   1   2   3   4   5   6   7   8   9  10  11
rangée :       J1  J1  J1  J1  J1  J1  J2  J2  J2  J2  J2  J2
```

```
plateau = [4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4]
scores  = [0, 0]  // score joueur 1, score joueur 2
```

Pour faciliter le parcours circulaire, on peut utiliser un seul tableau de 12 cases. Les indices 0 à 5 appartiennent au joueur 1 et les indices 6 à 11 au joueur 2. Le sens du parcours est l’ordre croissant des indices, puis retour à 0. 

## **3. Règles de jeu retenues** 

### **3.1 Déroulement d’un tour** 

À son tour, le joueur choisit un trou non vide de sa rangée. Il prend toutes les graines de ce trou, le vide, puis les distribue une par une dans les trous suivants, en suivant le sens antihoraire convenu pour notre représentation. 

G<sup>On ne dépose pas de graine dans le trou de départ pendant ce semis.</sup> 

- G<sup>On continue le tour jusqu’à avoir distribué toutes les graines prises.</sup> 

G<sup>Le trou où tombe la dernière graine est appelé le trou d’arrivée.</sup> 

Attention : le sens antihoraire doit être défini une seule fois dans le code et respecté par l’affichage du plateau. Si l’on choisit l’ordre inverse des indices, il faudra adapter la fonction de déplacement. 

### **3.2 Capture** 

Cahier de conception — Awalé en Dart / POO 

Page 2 

Après le semis, si la dernière graine tombe dans un trou du camp adverse et que ce trou contient maintenant exactement 2 ou 3 graines, le joueur capture ces graines. 

La capture peut ensuite se poursuivre vers les trous précédents du camp adverse, tant que chacun contient 2 ou 3 graines. Elle s’arrête dès qu’un trou ne respecte plus cette condition ou que l’on quitte le camp adverse. 

### **3.3 Interdiction du grand chelem** 

Un coup qui ferait capturer toutes les graines de l’adversaire est appelé « grand chelem ». Dans la règle retenue, cette capture totale n’est pas autorisée. Si le coup aboutit à un grand chelem, aucune graine n’est capturée. 

### **3.4 Règle de famine** 

Un joueur ne doit pas laisser son adversaire sans aucune graine si un coup légal permet de lui en donner. Si l’adversaire n’a plus de graines, le joueur doit choisir un coup qui le nourrit lorsque cela est possible. 

Si aucun coup ne permet de nourrir l’adversaire, la partie se termine. Cette règle doit être vérifiée avant de valider un coup. 

### **3.5 Fin de partie et vainqueur** 

La partie se termine notamment lorsqu’un joueur ne peut plus jouer et qu’aucun coup ne permet de nourrir l’adversaire, ou lorsque les conditions de fin convenues pour la partie sont atteintes. Les graines qui restent sur le plateau sont alors attribuées selon la convention choisie. 

Pour ce projet, on adoptera la convention suivante : à la fin, les graines restantes sur le plateau sont ajoutées au score du joueur qui possède le camp correspondant. Le joueur ayant le plus grand score gagne ; en cas d’égalité, il y a match nul. 

Note de conception : les règles de l’Awalé peuvent varier selon les régions et les variantes. Ce document fixe un ensemble de règles cohérent pour le développement ; il faudra garder ces choix constants dans les tests et dans l’interface. 

## **4. Exemple de semis** 

Supposons qu’un joueur choisisse le trou d’indice 2 et qu’il contienne 6 graines. 

```
Avant :
index :    0  1  2  3  4  5  6  7  8  9 10 11
graines :  4  4  6  4  4  4  4  4  4  4  4  4
Action :
- prendre les 6 graines du trou 2 ;
- vider le trou 2 ;
- déposer une graine dans chacun des 6 trous suivants.
Après (parcours croissant) :
graines :  4  4  0  5  5  5  5  5  5  4  4  4
```

Cet exemple illustre uniquement le semis. La capture éventuelle est vérifiée après le dépôt de la dernière graine. 

## **5. Traduction du jeu en POO** 

La POO consiste à regrouper les données et les comportements qui vont ensemble. Une classe décrit un modèle ; un objet est une instance concrète de cette classe. 

### **Classes principales** 

Cahier de conception — Awalé en Dart / POO 

Page 3 

|Classe|Responsabilité|Exemples|
|---|---|---|
|<b>Game</b>|Piloter la partie et gérer le déroulement des tours.|joueur courant, état, changement de joueur|
|<b>Board</b>|Stocker les 12 trous et effectuer les opérations sur l|e pl**a**teau.<br>gr ines, semis, trous d’un camp|
|<b>Player</b>|Représenter un joueur et son score.|nom, numéro, graines capturées|
|<b>MoveResult</|b><br>Décrire le résultat d’un coup.|coup valide, graines capturées, message|



### **Responsabilités détaillées** 

- G<sup>Player : possède un identifiant, un nom et un score. Il peut ajouter des graines à son score.</sup> 

- G<sup>Board : initialise le plateau, indique si un trou appartient à un joueur, compte les graines d’un camp</sup> et réalise le semis. 

- G<sup>Game : vérifie si la partie est terminée, valide le choix du joueur, applique le coup, calcule les</sup> captures et change le joueur courant. 

- G<sup>MoveResult : renvoie un résultat explicite afin que l’interface sache si le coup a réussi et quel</sup> message afficher. 

## **6. Schéma des relations** 

```
Game
```

- `|-- Player (joueur 1)` 

- `|-- Player (joueur 2) |-- Board |    |-- 12 trous : List<int> | |-- joueur courant |-- état de la partie | +--> joue un coup |` 

   - `+--> Board effectue le semis` 

   - `+--> Game vérifie la capture` 

   - `+--> Player reçoit les graines capturées` 

```
       +--> Game change de joueur
```

La classe Game orchestre les opérations, mais ne doit pas contenir tout le code. Le plateau reste responsable de ses propres données et opérations. Cette séparation rend le programme plus facile à tester et à faire évoluer. 

## **7. Algorithmes à implémenter** 

### **7.1 Semer les graines** 

`1. Lire le nombre de graines du trou choisi.` 

`2. Mettre ce trou à zéro.` 

`3. Partir du trou suivant.` 

`4. Déposer une graine.` 

`5. Passer au trou suivant, en revenant à 0 après 11.` 

`6. Répéter jusqu'à ce qu'il ne reste plus de graine en main.` 

`7. Retourner l'indice du dernier trou utilisé.` 

### **7.2 Calculer l’indice suivant** 

```
nextIndex = (currentIndex + 1) % 12
```

L’opérateur modulo (%) permet de revenir automatiquement à l’indice 0 après l’indice 11. 

Cahier de conception — Awalé en Dart / POO 

Page 4 

### **7.3 Vérifier l’appartenance d’un trou** 

```
Joueur 1 : indices 0 à 5
Joueur 2 : indices 6 à 11
```

```
belongsToPlayer(index, player):
  si player == 1 : index >= 0 et index <= 5
  sinon           : index >= 6 et index <= 11
```

### **7.4 Vérifier la capture** 

`1. Partir du trou d'arrivée.` 

`2. Tant que le trou est dans le camp adverse :` 

- `lire son nombre de graines ;` 

- `s'il contient 2 ou 3 graines, le capturer ;` 

- `sinon, arrêter la capture.` 

`3. Examiner les trous précédents du camp adverse.` 

`4. Vérifier qu'on ne capture pas tout le camp adverse.` 

### **7.5 Vérifier qu’un coup est légal** 

G<sup>Le jeu n’est pas déjà terminé.</sup> 

G<sup>Le trou choisi appartient au joueur courant.</sup> 

G<sup>Le trou choisi contient au moins une graine.</sup> 

G<sup>Si l’adversaire est affamé, le coup doit le nourrir lorsqu’un coup nourrissant existe.</sup> 

Pour gérer correctement la famine, il est utile d’avoir une méthode qui simule ou teste les coups possibles sans modifier définitivement le plateau. Une copie temporaire du plateau peut être utilisée pour cette vérification. 

## **8. Exemple de structure Dart** 

Voici un squelette de départ. Il présente les responsabilités des classes, sans prétendre constituer le jeu complet : les règles de capture, de famine et de fin de partie restent à implémenter et à tester. 

```
class Player {
  final int id;
  final String name;
  int score;
```

```
  Player({
    required this.id,
    required this.name,
    this.score = 0,
  });
  void addSeeds(int seeds) {
    score += seeds;
  }
}
class Board {
  static const int holeCount = 12;
  final List<int> holes = List.filled(holeCount, 4);
```

```
  bool isOwnedBy(int index, int playerId) {
    if (playerId == 1) return index >= 0 && index < 6;
    return index >= 6 && index < 12;
  }
```

```
  int nextIndex(int index) => (index + 1) % holeCount;
```

```
}
```

```
class MoveResult {
  final bool valid;
  final String message;
```

Cahier de conception — Awalé en Dart / POO 

Page 5 

```
  final int capturedSeeds;
```

```
  const MoveResult({
    required this.valid,
    required this.message,
    this.capturedSeeds = 0,
  });
}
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
  Player get opponent =>
      currentPlayer.id == 1 ? player2 : player1;
```

```
  // TODO : playMove(), switchPlayer(),
  // checkStarvation(), checkGameOver()
}
```

## **9. Organisation des fichiers** 

```
awale/
  lib/
    models/
      player.dart
      move_result.dart
    game/
      board.dart
      game.dart
    main.dart
  test/
    board_test.dart
    game_test.dart
```

Au début, une application console Dart suffit pour vérifier les règles. Une interface Flutter pourra être ajoutée ensuite sans réécrire le moteur du jeu. 

## **10. Déroulement d’un coup : ordre d’exécution** 

```
Joueur sélectionne un trou
        |
        v
Game vérifie le coup
        |
        v
Le trou appartient-il au joueur et est-il non vide ?
        | non
        +----> Refuser le coup
        |
       oui
        v
Board effectue le semis
        |
        v
Game vérifie la règle de capture
        |
        v
Game applique la capture autorisée
        |
        v
```

Cahier de conception — Awalé en Dart / POO 

Page 6 

```
Le score du joueur est mis à jour
        |
        v
Game vérifie famine et fin de partie
        |
        +----> Partie terminée : calcul du résultat
        |
        v
Changer de joueur
```

## **11. Tests indispensables** 

Avant de créer une interface graphique, il faut tester les règles une par une. Les tests permettent de vérifier que le moteur respecte le cahier de conception. 

|<b>Test</b>|<b>Résultat attendu</b>|
|---|---|
|Initialisation|12 trous contenant chacun 4 graines ; scores à 0.|
|Trou vide|Le coup est refusé et le plateau ne change pas.|
|Mauvais camp|Le joueur ne peut pas choisir un trou adverse.|
|Semis simple|Une graine est déposée dans chaque trou suivant.|
|Tour complet|Le parcours revient correctement au début du tableau.|
|Capture|Les trous admissibles du camp adverse sont capturés.|
|Grand chelem|Aucune capture totale du camp adverse n’est effectuée.|
|Famine|Le joueur nourrit l’adversaire si un coup légal le permet.|
|Fin de partie|Les graines restantes sont comptabilisées selon la convention choisie.|
|Égalité|Un score identique produit un match nul.|



## **12. Plan de réalisation conseillé** 

- G<sup>Étape 1 — Modélisation : créer Player, Board, MoveResult et Game.</sup> 

- G<sup>Étape 2 — Plateau : initialiser les 12 trous et afficher leur contenu.</sup> 

- G<sup>Étape 3 — Semis : coder le déplacement des graines et vérifier les indices.</sup> 

- G<sup>Étape 4 — Règles : ajouter captures, grand chelem et famine.</sup> 

- G<sup>Étape 5 — Partie : gérer les tours, les scores et la fin de partie.</sup> 

- G<sup>Étape 6 — Tests : écrire des tests unitaires pour chaque règle.</sup> 

- G<sup>Étape 7 — Interface : créer une interface console, puis éventuellement Flutter.</sup> 

## **13. Vocabulaire à maîtriser** 

|Terme|Définition|
|---|---|
|Classe|Modèle qui décrit les données et comportements d’un objet.|
|Objet|Instance concrète créée à partir d’une classe.|
|Attribut|Donnée stockée dans un objet.|



Cahier de conception — Awalé en Dart / POO 

Page 7 

|Terme|Définition|
|---|---|
|Méthode|Fonction définie dans une classe.|
|Constructeur|Méthode spéciale utilisée pour créer et initialiser un objet.|
|Encapsulation|Principe qui consiste à contrôler l’accès aux données et comportements.|
|Responsabilité|Rôle précis confié à une classe ou à une méthode.|
|Test unitaire|Test d’un comportement isolé, par exemple le semis ou une capture.|



## **14. Critères de réussite du projet** 

G<sup>Le plateau démarre avec 48 graines réparties équitablement.</sup> 

- G<sup>Les joueurs ne jouent que dans leur propre rangée.</sup> 

- G<sup>Le semis suit toujours le sens défini et ne perd aucune graine.</sup> 

- G<sup>Les captures et les règles particulières sont correctement appliquées.</sup> 

- G<sup>Le score est exact et la partie détecte correctement sa fin.</sup> 

G<sup>Les classes ont des responsabilités distinctes et le code est testable sans interface graphique.</sup> 

Conseil final : ne commence pas par dessiner les trous à l’écran. Fais d’abord fonctionner le moteur du jeu dans la console et valide chaque règle avec des tests. Une fois la logique fiable, l’interface devient beaucoup plus simple à construire. 

Cahier de conception — Awalé en Dart / POO 

Page 8 

