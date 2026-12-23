%% Brute Force
%%
%% -spec extremum_ratio_sum(Nums :: [integer()]) -> float().
%% extremum_ratio_sum(Nums) -> run(Nums, 0.0).
%%
%% run([], Acc) -> Acc;
%% run([H | T] = L, Acc) ->
%%     {_, _, S} = lists:foldl(fun(X, {Mx, Mn, Sum}) ->
%%         Mx1 = max(Mx, X),
%%         Mn1 = min(Mn, X),
%%         {Mx1, Mn1, Sum + Mx1 / Mn1}
%%     end, {H, H, 0.0}, L),
%%     run(T, Acc + S).

-spec extremum_ratio_sum(Nums :: [integer()]) -> float().
extremum_ratio_sum(Nums) ->
    A = list_to_tuple(Nums),
    solve(A, 1, tuple_size(A)).

solve(_A, Lo, Hi) when Lo =:= Hi -> 1.0;
solve(A, Lo, Hi) ->
    Mid = (Lo + Hi) div 2,
    Base = solve(A, Lo, Mid) + solve(A, Mid + 1, Hi),
    {Rows, _} = lists:mapfoldl(fun(J, {Cx, Cn, Sx, Si, Sr}) ->
        V = element(J, A),
        Cx1 = max(Cx, V),
        Cn1 = case Cn of none -> V; _ -> min(Cn, V) end,
        Row = {Cx1, Cn1, Sx + Cx1, Si + 1 / Cn1, Sr + Cx1 / Cn1},
        {Row, Row}
    end, {0, none, 0.0, 0.0, 0.0}, lists:seq(Mid + 1, Hi)),
    R = list_to_tuple(Rows),
    M = tuple_size(R),
    Pre = fun(0, _F) -> 0.0; (K, F) -> element(F, element(K, R)) end,
    Tail = Pre(M, 5),
    {Res, _} = lists:foldl(fun(I, {Acc, {Lx, Ln, P1, P2}}) ->
        V = element(I, A),
        Lx1 = max(Lx, V),
        Ln1 = case Ln of none -> V; _ -> min(Ln, V) end,
        P1n = adv(P1, M, fun(K) -> element(1, element(K + 1, R)) =< Lx1 end),
        P2n = adv(P2, M, fun(K) -> element(2, element(K + 1, R)) >= Ln1 end),
        X = min(P1n, P2n),
        Y = max(P1n, P2n),
        MidPart = case P1n < P2n of
            true -> (Pre(Y, 3) - Pre(X, 3)) / Ln1;
            false -> Lx1 * (Pre(Y, 4) - Pre(X, 4))
        end,
        {Acc + X * Lx1 / Ln1 + MidPart + Tail - Pre(Y, 5), {Lx1, Ln1, P1n, P2n}}
    end, {Base, {0, none, 0, 0}}, lists:seq(Mid, Lo, -1)),
    Res.

adv(K, M, Ok) ->
    case K < M andalso Ok(K) of
        true -> adv(K + 1, M, Ok);
        false -> K
    end.
