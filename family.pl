% -------------------------------------------------
%  Facts
% -------------------------------------------------

% ----- People -------------------------------------------------
person(adam).
person(eve).
person(cain).
person(abel).
person(seth).
person(noah).
person(mariam).
person(shem).
person(ham).
person(japheth).
person(abraham).
person(sarah).
person(isaac).
person(rebekah).
person(esau).
person(jacob).
person(leah).
person(rachel).
person(joseph).

% ----- Gender -------------------------------------------------
male(adam).
male(cain).
male(abel).
male(seth).
male(noah).
male(shem).
male(ham).
male(japheth).
male(abraham).
male(isaac).
male(esau).
male(jacob).
male(joseph).

female(eve).
female(mariam).
female(sarah).
female(rebekah).
female(leah).
female(rachel).

% ----- Parent‑child relationships -------------------------------
parent(adam,   cain).
parent(eve,    cain).
parent(adam,   abel).
parent(eve,    abel).
parent(adam,   seth).
parent(eve,    seth).

parent(noah,   shem).
parent(mariam, shem).
parent(noah,   ham).
parent(mariam, ham).
parent(noah,   japheth).
parent(mariam, japheth).

parent(abraham, isaac).
parent(sarah,   isaac).

parent(isaac,   esau).
parent(rebekah, esau).
parent(isaac,   jacob).
parent(rebekah, jacob).

parent(jacob,   joseph).
parent(leah,    joseph).

parent(jose, leah).
parent(maria, leah).

% ----- Marriages ------------------------------------------------
married(adam, eve).
married(noah, mariam).
married(abraham, sarah).
married(isaac, rebekah).
married(jacob, leah).
married(jacob, rachel).
married(X, Y) :- married(Y, X).

% rules

father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
sibling(X, Y) :- parent(P, X), parent(P, Y), dif(X, Y).
parent_in_law(P, S) :- married(S, C), parent(P, C). 

anscestor(A, D) :- parent(A, D).
anscestor(A, D) :- parent(A, P), anscestor(P, D).
