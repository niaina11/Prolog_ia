% Consigne projet IA M1 GB IG:
% Projet basé sur la programmation logique (PROLOG)

% ----------------------------------------------------
% Types de crime
% ----------------------------------------------------
crime_type(assassinat).
crime_type(vol).
crime_type(escroquerie).

% ----------------------------------------------------
% Faits (Base de connaissances)
% ----------------------------------------------------

% Suspects
suspect(john).
suspect(mary).
suspect(alice).
suspect(bruno).
suspect(sophie).

% Motifs
has_motive(john, vol).
has_motive(mary, assassinat).
has_motive(alice, escroquerie).

% Proximité de la scène de crime
was_near_crime_scene(john, vol).
was_near_crime_scene(mary, assassinat).

% Preuves physiques
has_fingerprint_on_weapon(john, vol).
has_fingerprint_on_weapon(mary, assassinat).

% Preuves d'escroquerie
has_bank_transaction(alice, escroquerie).
has_bank_transaction(bruno, escroquerie).
owns_fake_identity(sophie, escroquerie).

% ----------------------------------------------------
% Règles (Logique d'enquête)
% ----------------------------------------------------

% Règle de culpabilité pour le vol
is_guilty(Suspect, vol) :-
    has_motive(Suspect, vol),
    was_near_crime_scene(Suspect, vol),
    has_fingerprint_on_weapon(Suspect, vol).

% Règle de culpabilité pour l'assassinat
is_guilty(Suspect, assassinat) :-
    has_motive(Suspect, assassinat),
    was_near_crime_scene(Suspect, assassinat),
    (   has_fingerprint_on_weapon(Suspect, assassinat)
    ;   eyewitness_identification(Suspect, assassinat)
    ).

% Règle de culpabilité pour l'escroquerie
is_guilty(Suspect, escroquerie) :-
    has_motive(Suspect, escroquerie),
    has_bank_transaction(Suspect, escroquerie).

is_guilty(Suspect, escroquerie) :-
    has_motive(Suspect, escroquerie),
    owns_fake_identity(Suspect, escroquerie).

% ----------------------------------------------------
% Entrée principale
% ----------------------------------------------------

% Le point d'entrée du programme.
main :-
    write('Entrez une requete au format: crime(Suspect, CrimeType).'),
    nl,
    read(crime(Suspect, CrimeType)),
    (   is_guilty(Suspect, CrimeType) ->
        writeln(guilty)
    ;   writeln(not_guilty)
    ),
    main. % Cette ligne relance le programme au lieu de le fermer