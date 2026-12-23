%% Brute Force
%%
%% -spec maximal_square(Matrix :: [[char()]]) -> integer().
%% maximal_square(Matrix) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- Matrix]),
%%     M = tuple_size(G),
%%     N = tuple_size(element(1, G)),
%%     Best = lists:max([grow(G, M, N, I, J, 0) || I <- lists:seq(1, M), J <- lists:seq(1, N)]),
%%     Best * Best.
%%
%% grow(G, M, N, I, J, K) ->
%%     case I + K =< M andalso J + K =< N andalso all_ones(G, I, J, K) of
%%         true -> grow(G, M, N, I, J, K + 1);
%%         false -> K
%%     end.
%%
%% all_ones(G, I, J, K) ->
%%     lists:all(fun(T) -> one(G, I + K, J + T) andalso one(G, I + T, J + K) end, lists:seq(0, K)).
%%
%% one(G, I, J) -> element(J, element(I, G)) =:= $1.

%% Better Approach
%%
%% -spec maximal_square(Matrix :: [[char()]]) -> integer().
%% maximal_square(Matrix) ->
%%     Rows = lists:zip(Matrix, lists:seq(1, length(Matrix))),
%%     {_, Best} = lists:foldl(
%%         fun({Row, I}, Acc) ->
%%             Cells = lists:zip(Row, lists:seq(1, length(Row))),
%%             lists:foldl(
%%                 fun({$1, J}, {Dp, B}) ->
%%                         V = 1 + lists:min([maps:get({I - 1, J}, Dp, 0), maps:get({I, J - 1}, Dp, 0), maps:get({I - 1, J - 1}, Dp, 0)]),
%%                         {maps:put({I, J}, V, Dp), max(B, V)};
%%                    (_, Acc2) -> Acc2
%%                 end, Acc, Cells)
%%         end, {#{}, 0}, Rows),
%%     Best * Best.

-spec maximal_square(Matrix :: [[char()]]) -> integer().
maximal_square(Matrix) ->
    N = length(hd(Matrix)),
    {_, Best} = lists:foldl(fun(Row, {Prev, B}) -> row(Row, Prev, 0, 0, B, []) end,
                            {lists:duplicate(N, 0), 0}, Matrix),
    Best * Best.

row([], [], _, _, B, Acc) -> {lists:reverse(Acc), B};
row([C | Cs], [Up | Us], Left, Diag, B, Acc) ->
    V = case C of $1 -> 1 + lists:min([Up, Left, Diag]); _ -> 0 end,
    row(Cs, Us, V, Up, max(B, V), [V | Acc]).
