# Système de Raisonnement pour Enquêtes Criminelles (PROLOG & Python)

Ce projet est un prototype de système expert basé sur la programmation logique pour simuler le raisonnement d'une enquête policière. Il a été développé dans le cadre d'un cours d'Intelligence Artificielle (IA) en Master 1.

Le système utilise **PROLOG** comme moteur de raisonnement pour déduire la culpabilité des suspects à partir d'une base de connaissances (faits) et de règles logiques. Une application web construite avec **Python** et le framework **Flask** sert d'interface utilisateur pour interagir avec le moteur Prolog.

## Fonctionnalités

* Base de connaissances : Contient des faits sur les suspects, les motifs, les preuves et les crimes.
* Règles de déduction : Définit les conditions de culpabilité pour différents types de crimes (vol, assassinat, escroquerie).
* Interface Web : Permet à un utilisateur de sélectionner un suspect et un crime pour vérifier sa culpabilité sans avoir à écrire de code Prolog.

## Technologies Utilisées

* **PROLOG** : Moteur de raisonnement logique.
* **Python** : Langage de programmation pour le serveur web.
* **Flask** : Framework web Python pour l'interface.
* **PySwip** : Bibliothèque Python pour l'intégration avec Prolog.

## Comment Lancer l'Application

### Prérequis

Assurez-vous d'avoir [SWI-Prolog](https://www.swi-prolog.org/) et [Python](https://www.python.org/) installés sur votre machine.

### Instructions

1.  Clonez ce dépôt Git sur votre machine :
    `git clone https://github.com/votre-nom-utilisateur/projet-ia-prolog.git`

2.  Accédez au dossier du projet :
    `cd projet-ia-prolog`

3.  Installez les dépendances Python requises :
    `pip install Flask pyswip`

4.  Lancez l'application Flask :
    `python app.py`

5.  Ouvrez votre navigateur web et accédez à l'URL `http://127.0.0.1:5000` pour utiliser l'interface.
