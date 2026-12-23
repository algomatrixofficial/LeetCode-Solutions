%% Brute Force
%%
%% -spec cherry_pickup(Grid :: [[integer()]]) -> integer().
%% cherry_pickup(Grid) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- Grid]),
%%     N = tuple_size(element(1, G)),
%%     best(G, tuple_size(G), N, 1, 1, N).
%%
%% best(_, _, N, _, C1, C2) when C1 < 1; C1 > N; C2 < 1; C2 > N -> -1000000000;
%% best(G, M, N, R, C1, C2) ->
%%     Row = element(R, G),
%%     Here = case C1 =:= C2 of true -> element(C1, Row); false -> element(C1, Row) + element(C2, Row) end,
%%     case R =:= M of
%%         true -> Here;
%%         false -> Here + lists:max([best(G, M, N, R + 1, C1 + D1, C2 + D2) || D1 <- [-1, 0, 1], D2 <- [-1, 0, 1]])
%%     end.

%% Better Approach
%%
%% -spec cherry_pickup(Grid :: [[integer()]]) -> integer().
%% cherry_pickup(Grid) ->
%%     G = list_to_tuple([list_to_tuple(R) || R <- Grid]),
%%     N = tuple_size(element(1, G)),
%%     {Ans, _} = best(G, tuple_size(G), N, 1, 1, N, #{}),
%%     Ans.
%%
%% best(_, _, N, _, C1, C2, Memo) when C1 < 1; C1 > N; C2 < 1; C2 > N -> {-1000000000, Memo};
%% best(G, M, N, R, C1, C2, Memo) ->
%%     case maps:find({R, C1, C2}, Memo) of
%%         {ok, V} -> {V, Memo};
%%         error ->
%%             Row = element(R, G),
%%             Here = case C1 =:= C2 of true -> element(C1, Row); false -> element(C1, Row) + element(C2, Row) end,
%%             {Res, Memo2} =
%%                 case R =:= M of
%%                     true -> {Here, Memo};
%%                     false ->
%%                         Moves = [{D1, D2} || D1 <- [-1, 0, 1], D2 <- [-1, 0, 1]],
%%                         {Vals, M1} = lists:mapfoldl(fun({D1, D2}, Mm) -> best(G, M, N, R + 1, C1 + D1, C2 + D2, Mm) end, Memo, Moves),
%%                         {Here + lists:max(Vals), M1}
%%                 end,
%%             {Res, maps:put({R, C1, C2}, Res, Memo2)}
%%     end.

-spec cherry_pickup(Grid :: [[integer()]]) -> integer().
cherry_pickup([First | Rest]) ->
    N = length(First),
    Top = list_to_tuple(First),
    Start = #{{1, N} => element(1, Top) + case N > 1 of true -> element(N, Top); false -> 0 end},
    Final = lists:foldl(fun(Row, Dp) -> step(list_to_tuple(Row), Dp, N) end, Start, Rest),
    lists:max(maps:values(Final)).

step(T, Dp, N) ->
    maps:from_list([{{C1, C2}, P + gain(T, C1, C2)} || C1 <- lists:seq(1, N), C2 <- lists:seq(1, N),
                                                       P <- [prev(Dp, C1, C2)], P =/= none]).

prev(Dp, C1, C2) ->
    Vals = [V || P1 <- [C1 - 1, C1, C1 + 1], P2 <- [C2 - 1, C2, C2 + 1], {ok, V} <- [maps:find({P1, P2}, Dp)]],
    case Vals of [] -> none; _ -> lists:max(Vals) end.

gain(T, C, C) -> element(C, T);
gain(T, C1, C2) -> element(C1, T) + element(C2, T).
