%% Brute Force
%%
%% -spec unique_paths_with_obstacles(ObstacleGrid :: [[integer()]]) -> integer().
%% unique_paths_with_obstacles(ObstacleGrid) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- ObstacleGrid]),
%%     paths(G, tuple_size(G), tuple_size(element(1, G)), 1, 1).
%%
%% paths(_, M, N, I, J) when I > M; J > N -> 0;
%% paths(G, M, N, I, J) ->
%%     case element(J, element(I, G)) of
%%         1 -> 0;
%%         _ when I =:= M, J =:= N -> 1;
%%         _ -> paths(G, M, N, I + 1, J) + paths(G, M, N, I, J + 1)
%%     end.

%% Better Approach
%%
%% -spec unique_paths_with_obstacles(ObstacleGrid :: [[integer()]]) -> integer().
%% unique_paths_with_obstacles(ObstacleGrid) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- ObstacleGrid]),
%%     {Ans, _} = paths(G, tuple_size(G), tuple_size(element(1, G)), 1, 1, #{}),
%%     Ans.
%%
%% paths(_, M, N, I, J, Memo) when I > M; J > N -> {0, Memo};
%% paths(G, M, N, I, J, Memo) ->
%%     case element(J, element(I, G)) of
%%         1 -> {0, Memo};
%%         _ when I =:= M, J =:= N -> {1, Memo};
%%         _ ->
%%             case maps:find({I, J}, Memo) of
%%                 {ok, V} -> {V, Memo};
%%                 error ->
%%                     {D, M1} = paths(G, M, N, I + 1, J, Memo),
%%                     {R, M2} = paths(G, M, N, I, J + 1, M1),
%%                     {D + R, maps:put({I, J}, D + R, M2)}
%%             end
%%     end.

-spec unique_paths_with_obstacles(ObstacleGrid :: [[integer()]]) -> integer().
unique_paths_with_obstacles(ObstacleGrid) ->
    N = length(hd(ObstacleGrid)),
    Start = [1 | lists:duplicate(N - 1, 0)],
    Final = lists:foldl(fun(Row, Dp) -> row(Row, Dp, 0, []) end, Start, ObstacleGrid),
    lists:last(Final).

row([], [], _, Acc) -> lists:reverse(Acc);
row([1 | Cs], [_ | Us], _, Acc) -> row(Cs, Us, 0, [0 | Acc]);
row([_ | Cs], [Up | Us], Left, Acc) -> V = Up + Left, row(Cs, Us, V, [V | Acc]).
