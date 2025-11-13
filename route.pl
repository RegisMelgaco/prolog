% -------------------------------------------------
%  Facts
% -------------------------------------------------

path(a, b).
path(a, c).
path(b, d).
path(c, d).
path(d, e).


% -------------------------------------------------
%  Rules
% -------------------------------------------------

route(Start, End, R) :- path(Start, End), R = [Start, End].
route(Start, End, R) :- path(Start, I), R = [Start | RR], route(I, End, RR).
