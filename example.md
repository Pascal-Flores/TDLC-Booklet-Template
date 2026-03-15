---
lang: fr-FR

documentclass: article
pdf-engine: xelatex
classoption:
  - twoside
  - openright

fontsize: 10.5pt
linestretch: 1.15

geometry:
  - paperwidth=210mm
  - paperheight=210mm
  - top=16mm
  - bottom=16mm
  - inner=18mm
  - outer=14mm
  - headsep=6mm
  - footskip=10mm
  - bindingoffset=2mm

header-includes:
  - \input{assets/tex/header-includes.tex}

toc-depth: 2
---
\setthemecolor{6C63A8}
\setcoverpattern{\coverpatternradial}
\makefrontcover{Kit découverte de la récursivité}{Manipuler des motifs pour comprendre les structures répétitives}{Cycle 3 · 45 à 60 min · Mathématiques / logique}{assets/images/logo/tdlc.png}{assets/images/logo/vittascience.png}
\makeinnercoverpage

\clearpage
\setcounter{page}{3}
\pagenumbering{arabic}
\tableofcontents
\clearpage

# Guide enseignant — document de test complet

## Présentation générale

::: info
Ce document sert à tester l’ensemble du système de rendu des livrets pédagogiques : styles de titres, blocs pédagogiques, tableaux, listes et hiérarchie générale.
:::

Ce paragraphe permet de vérifier le rendu du texte courant. Le but est d’obtenir une mise en page lisible, pédagogique et agréable, sans donner une impression trop universitaire.

## Vue d’ensemble

::: objectifs
- Vérifier le rendu de tous les blocs pédagogiques
- Tester l’apparence des tableaux
- Contrôler la lisibilité générale du livret
:::

::: materiel
- 1 jeu de cartes
- 1 grille par groupe
- 1 crayon
- 1 support enseignant
:::

| Élément | Quantité | Remarque |
|---|---:|---|
| Jeux | 3 | Un par groupe |
| Grilles | 6 | Deux par groupe |
| Crayons | 6 | Réutilisables |
| Livrets | 3 | Guide, activités, évaluation |

## Mise en activité

::: consigne
Compose un programme permettant au robot d’atteindre l’arrivée en évitant les cases interdites.
:::

::: deroule
1. Distribuer le matériel.
2. Présenter l’objectif de l’activité.
3. Lire un premier défi avec la classe.
4. Laisser les groupes chercher une solution.
5. Mettre en commun les stratégies.
:::

::: attention
Les élèves confondent souvent la rotation et le demi-tour. Cette distinction doit être explicitée avant les premiers essais.
:::

::: astuce
Commencer par un défi très court permet de sécuriser la compréhension de la règle avant d’introduire les contraintes plus complexes.
:::

## Notions et repères

::: definition
Un **programme** est une suite d’instructions exécutées dans un ordre précis.
:::

::: exemple
Exemple de programme : **avancer de 2 cases, pivoter à droite, avancer d’1 case**.  
On peut demander aux élèves d’anticiper la position finale avant l’exécution.
:::

| Carte | Effet | Paramètre possible |
|---|---|---|
| Avancer | Déplace le robot | 1 à 5 |
| Reculer | Déplace le robot en arrière | 1 à 5 |
| Pivoter | Change l’orientation | Gauche / droite |
| Demi-tour | Retourne le robot | Aucun |

## Évaluation et synthèse

::: evaluation
Observer si les élèves :

- lisent les cartes dans le bon ordre ;
- anticipent le résultat ;
- repèrent une erreur et la corrigent ;
- proposent une amélioration de leur solution.
:::

::: retenir
Une suite d’instructions ne produit le bon résultat que si l’ordre de lecture est respecté.
:::

## Variantes et prolongements

::: variante
Pour simplifier l’activité, limiter les cartes disponibles à **avancer**, **pivoter à gauche** et **pivoter à droite**.
:::

::: prolongement
Demander aux élèves d’inventer leur propre grille, puis de créer un défi à faire résoudre à un autre groupe.
:::

## Tableau de séance

| Phase | Durée | Objectif | Support |
|---|---:|---|---|
| Lancement | 5 min | Comprendre la consigne | Oral + démonstration |
| Recherche | 15 min | Construire une solution | Cartes + grille |
| Mise en commun | 10 min | Comparer les stratégies | Tableau / oral |
| Débrief | 10 min | Faire émerger la notion | Questions guidées |

## Tableau plus textuel

| Situation observée | Interprétation possible | Réponse de l’enseignant |
|---|---|---|
| Les élèves testent sans planifier | La notion de séquence n’est pas stabilisée | Faire verbaliser les étapes avant exécution |
| Les élèves oublient une carte | La mémoire de la suite est fragile | Faire pointer les cartes une à une |
| Les élèves trouvent une solution longue | L’optimisation n’est pas encore mobilisée | Demander s’il existe une solution plus courte |

## Texte courant

Cette section sert à vérifier le comportement du document en dehors des blocs pédagogiques. On veut conserver un texte courant agréable à lire, avec des sections bien identifiables et des espacements cohérents.

### Sous-section de test

Voici une liste simple :

- premier point
- deuxième point
- troisième point

Et une liste numérotée :

1. première étape
2. deuxième étape
3. troisième étape

## Deuxième série de blocs

::: objectifs
- Réinvestir la notion de programme
- Comparer plusieurs solutions
:::

::: materiel
- 1 nouveau défi
- 1 feuille de réponse
:::

::: consigne
Résous le défi avec le moins de cartes possible.
:::

::: deroule
1. Lire le défi.
2. Chercher une première solution.
3. Compter le nombre de cartes.
4. Tenter de réduire la longueur du programme.
:::

::: attention
Certains groupes confondent encore « solution correcte » et « solution optimale ».
:::

::: astuce
Faire comparer deux programmes valides mais de longueurs différentes aide beaucoup à faire émerger l’idée d’optimisation.
:::

::: definition
**Optimiser** signifie ici trouver une solution correcte plus efficace, par exemple avec moins d’étapes.
:::

::: exemple
Deux programmes peuvent mener au même résultat, mais l’un peut utiliser moins de cartes que l’autre.
:::

::: evaluation
Vérifier si les élèves sont capables de justifier pourquoi une solution est plus efficace qu’une autre.
:::

::: retenir
Une solution correcte n’est pas toujours la meilleure solution possible.
:::

::: variante
On peut imposer une contrainte supplémentaire : interdire l’usage de la carte « demi-tour ».
:::

::: prolongement
Faire inventer aux élèves leurs propres cartes contraintes pour créer une nouvelle série de défis.
:::

## Dernier tableau de test

| Niveau | Type de défi | Critère de réussite |
|---|---|---|
| Bronze | Atteindre l’arrivée | Programme valide |
| Argent | Atteindre l’arrivée avec contrainte | Programme valide sous contrainte |
| Or | Atteindre l’arrivée de manière optimisée | Programme valide et plus court |

## Conclusion

Ce document de test doit permettre de vérifier :

- le rendu des blocs pédagogiques ;
- le style des tableaux ;
- la gestion des listes ;
- et l’équilibre général de la mise en page.

\makeinnercoverpage
\makebackcover{Tempête dans le citron · Ressources complémentaires disponibles en ligne}