%% Brute Force
%%
%% -spec min_path_sum(Grid :: [[integer()]]) -> integer().
%% min_path_sum(Grid) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- Grid]),
%%     best(G, tuple_size(G), tuple_size(element(1, G)), 1, 1).
%%
%% best(G, M, N, I, J) ->
%%     V = element(J, element(I, G)),
%%     if
%%         I =:= M, J =:= N -> V;
%%         I =:= M -> V + best(G, M, N, I, J + 1);
%%         J =:= N -> V + best(G, M, N, I + 1, J);
%%         true -> V + min(best(G, M, N, I + 1, J), best(G, M, N, I, J + 1))
%%     end.

%% Better Approach
%%
%% -spec min_path_sum(Grid :: [[integer()]]) -> integer().
%% min_path_sum(Grid) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- Grid]),
%%     {Ans, _} = best(G, tuple_size(G), tuple_size(element(1, G)), 1, 1, #{}),
%%     Ans.
%%
%% best(G, M, N, I, J, Memo) ->
%%     V = element(J, element(I, G)),
%%     case maps:find({I, J}, Memo) of
%%         {ok, Cached} -> {Cached, Memo};
%%         error when I =:= M, J =:= N -> {V, Memo};
%%         error when I =:= M ->
%%             {R, M1} = best(G, M, N, I, J + 1, Memo),
%%             {V + R, maps:put({I, J}, V + R, M1)};
%%         error when J =:= N ->
%%             {D, M1} = best(G, M, N, I + 1, J, Memo),
%%             {V + D, maps:put({I, J}, V + D, M1)};
%%         error ->
%%             {D, M1} = best(G, M, N, I + 1, J, Memo),
%%             {R, M2} = best(G, M, N, I, J + 1, M1),
%%             Res = V + min(D, R),
%%             {Res, maps:put({I, J}, Res, M2)}
%%     end.

-spec min_path_sum(Grid :: [[integer()]]) -> integer().
min_path_sum(Grid) ->
    N = length(hd(Grid)),
    Inf = 1000000000,
    Start = [0 | lists:duplicate(N - 1, Inf)],
    Final = lists:foldl(fun(Row, Dp) -> row(Row, Dp, Inf, []) end, Start, Grid),
    lists:last(Final).

row([], [], _, Acc) -> lists:reverse(Acc);
row([C | Cs], [Up | Us], Left, Acc) ->
    V = C + min(Up, Left),
    row(Cs, Us, V, [V | Acc]).
