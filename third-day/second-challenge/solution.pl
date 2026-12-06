:- initialization(main).
:- dynamic(tree/2).

main :-
    map_forest(user_input, 0, 0),
    count_all_squares(SquareCount),
    write(SquareCount),
    halt.

is_eof(-1).
is_new_line(10).
is_hash(35).

map_forest(Stream, X, Y) :-
    get_code(Stream, CurPos),
    (   is_eof(CurPos) ->
        true
    ;   is_new_line(CurPos) ->
        NextY is Y + 1,
        map_forest(Stream, 0, NextY)
    ;   ( is_hash(CurPos) -> assertz(tree(X, Y)) ; true ),
        NextX is X + 1,
        map_forest(Stream, NextX, Y)
    ).

count_all_squares(SquareCount) :-
    findall(1, is_square, Sqaures),
    length(Sqaures, SquareCount).

is_square :-
    tree(X1, Y1),
    tree(X2, Y2),
    X2 > X1,
    Y1 >= Y2,
    N is X2 - X1,
    M is Y1 - Y2,
    X3 is X2 + M,
    Y3 is Y2 + N,
    X4 is X1 + M,
    Y4 is Y1 + N,
    tree(X3, Y3),
    tree(X4, Y4).
