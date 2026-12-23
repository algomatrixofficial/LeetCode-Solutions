%% Brute Force
%%
%% -spec min_falling_path_sum(Matrix :: [[integer()]]) -> integer().
%% min_falling_path_sum(Matrix) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- Matrix]),
%%     N = tuple_size(G),
%%     lists:min([fall(G, N, 1, J) || J <- lists:seq(1, N)]).
%%
%% fall(_, N, _, J) when J < 1; J > N -> infinity;
%% fall(G, N, I, J) ->
%%     V = element(J, element(I, G)),
%%     case I =:= N of
%%         true -> V;
%%         false -> V + lists:min([fall(G, N, I + 1, J - 1), fall(G, N, I + 1, J), fall(G, N, I + 1, J + 1)])
%%     end.

%% Better Approach
%%
%% -spec min_falling_path_sum(Matrix :: [[integer()]]) -> integer().
%% min_falling_path_sum(Matrix) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- Matrix]),
%%     N = tuple_size(G),
%%     {Vals, _} = lists:mapfoldl(fun(J, Memo) -> fall(G, N, 1, J, Memo) end, #{}, lists:seq(1, N)),
%%     lists:min(Vals).
%%
%% fall(_, N, _, J, Memo) when J < 1; J > N -> {infinity, Memo};
%% fall(G, N, I, J, Memo) ->
%%     V = element(J, element(I, G)),
%%     case I =:= N of
%%         true -> {V, Memo};
%%         false ->
%%             case maps:find({I, J}, Memo) of
%%                 {ok, C} -> {C, Memo};
%%                 error ->
%%                     {A, M1} = fall(G, N, I + 1, J - 1, Memo),
%%                     {B, M2} = fall(G, N, I + 1, J, M1),
%%                     {D, M3} = fall(G, N, I + 1, J + 1, M2),
%%                     Res = V + lists:min([A, B, D]),
%%                     {Res, maps:put({I, J}, Res, M3)}
%%             end
%%     end.

-spec min_falling_path_sum(Matrix :: [[integer()]]) -> integer().
min_falling_path_sum([First | Rest]) ->
    Final = lists:foldl(fun(Row, Dp) -> step(Row, Dp) end, First, Rest),
    lists:min(Final).

step(Row, Dp) ->
    T = list_to_tuple(Dp),
    N = tuple_size(T),
    [V + best(T, N, J) || {V, J} <- lists:zip(Row, lists:seq(1, N))].

best(T, N, J) ->
    B0 = element(J, T),
    B1 = if J > 1 -> min(B0, element(J - 1, T)); true -> B0 end,
    if J < N -> min(B1, element(J + 1, T)); true -> B1 end.
