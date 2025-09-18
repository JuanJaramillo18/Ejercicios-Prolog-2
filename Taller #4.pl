max(X,Y,X):-
    X >= Y.

max(X,Y,Y):-
    Y >= X.

reinado('Carlos II', 1665, 1700).
reinado('Felipe V', 1700, 1724).
reinado('Luis I', 1724, 1724).
reinado('Felipe V', 1724, 1746).

rige(Persona, N):-
    reinado(Persona,A,B),
    A =< N,
    N =< B.
    
tiempo(presente).
tiempo(pasado).
tiempo(futuro).

persona(primera).
persona(tercera).
persona(tercera).

numero(singular).
numero(plural).
% Presente
ser(presente, primera, singular, "am").
ser(presente, segunda, singular, "are").
ser(presente, tercera, singular, "is").
ser(presente, primera, plural, "are").
ser(presente, segunda, plural, "are").
ser(presente, tercera, plural, "are").
% Pasado
ser(pasado, primera, singular, "was").
ser(pasado, segunda, singular, "were").
ser(pasado, tercera, singular, "was").
ser(pasado, primera, plural, "were").
ser(pasado, segunda, plural, "were").
ser(pasado, tercera, plural, "were").
% Futuro
ser(futuro, primera, singular, "will be").
ser(futuro, segunda, singular, "will be").
ser(futuro, tercera, singular, "will be").
ser(futuro, primera, plural, "will be").
ser(futuro, segunda, plural, "will be").
ser(futuro, tercera, plural, "will be").
% Presente
play(presente, primera, singular, "play").
play(presente, segunda, singular, "play").
play(presente, tercera, singular, "plays").
play(presente, primera, plural, "play").
play(presente, segunda, plural, "play").
play(presente, tercera, plural, "play").
% Pasado
play(pasado, primera, singular, "played").
play(pasado, segunda, singular, "played").
play(pasado, tercera, singular, "played").
play(pasado, primera, plural, "played").
play(pasado, segunda, plural, "played").
play(pasado, tercera, plural, "played").
% Futuro
play(futuro, primera, singular, "will play").
play(futuro, segunda, singular, "will play").
play(futuro, tercera, singular, "will play").
play(futuro, primera, plural, "will play").
play(futuro, segunda, plural, "will play").
play(futuro, tercera, plural, "will play").

conjugar_verbo(Verbo, Tiempo, Persona, Numero, Conjugacion):-
    tiempo(Tiempo),
    persona(Persona),
    numero(Numero),
    (
        Verbo = "to be" ->
            ser(Tiempo, Persona, Numero, R),
            Conjugacion = R
    ;
        Verbo = "to play" ->
            play(Tiempo, Persona, Numero, R),
            Conjugacion = R
    ).


        