%% Brute Force
%%
%% -spec diff_ways_to_compute(Expression :: unicode:unicode_binary()) -> [integer()].
%% diff_ways_to_compute(Expression) -> solve(binary_to_list(Expression)).
%%
%% solve(E) ->
%%     Res = [apply_op(C, A, B) || {C, I} <- lists:zip(E, lists:seq(1, length(E))),
%%                                 lists:member(C, "+-*"),
%%                                 A <- solve(lists:sublist(E, I - 1)),
%%                                 B <- solve(lists:nthtail(I, E))],
%%     case Res of
%%         [] -> [list_to_integer(E)];
%%         _ -> Res
%%     end.
%%
%% apply_op($+, A, B) -> A + B;
%% apply_op($-, A, B) -> A - B;
%% apply_op($*, A, B) -> A * B.

%% Better Approach
%%
%% -spec diff_ways_to_compute(Expression :: unicode:unicode_binary()) -> [integer()].
%% diff_ways_to_compute(Expression) ->
%%     {Res, _} = solve(binary_to_list(Expression), #{}),
%%     Res.
%%
%% solve(E, Memo) ->
%%     case maps:find(E, Memo) of
%%         {ok, V} -> {V, Memo};
%%         error ->
%%             Idx = [{C, I} || {C, I} <- lists:zip(E, lists:seq(1, length(E))), lists:member(C, "+-*")],
%%             {Res, Memo2} = lists:foldl(fun({C, I}, {Acc, M}) ->
%%                 {L, M1} = solve(lists:sublist(E, I - 1), M),
%%                 {R, M2} = solve(lists:nthtail(I, E), M1),
%%                 {Acc ++ [apply_op(C, A, B) || A <- L, B <- R], M2}
%%             end, {[], Memo}, Idx),
%%             Final = case Res of [] -> [list_to_integer(E)]; _ -> Res end,
%%             {Final, maps:put(E, Final, Memo2)}
%%     end.
%%
%% apply_op($+, A, B) -> A + B;
%% apply_op($-, A, B) -> A - B;
%% apply_op($*, A, B) -> A * B.

-spec diff_ways_to_compute(Expression :: unicode:unicode_binary()) -> [integer()].
diff_ways_to_compute(Expression) ->
    {Nums, Ops} = tokenize(binary_to_list(Expression), 0, [], []),
    N = tuple_size(Nums),
    Base = maps:from_list([{{I, I}, [element(I + 1, Nums)]} || I <- lists:seq(0, N - 1)]),
    Dp = lists:foldl(fun(Len, D) ->
        lists:foldl(fun(I, D2) ->
            J = I + Len - 1,
            Vals = [apply_op(element(K + 1, Ops), A, B) ||
                       K <- lists:seq(I, J - 1),
                       A <- maps:get({I, K}, D2),
                       B <- maps:get({K + 1, J}, D2)],
            maps:put({I, J}, Vals, D2)
        end, D, lists:seq(0, N - Len))
    end, Base, lists:seq(2, N)),
    maps:get({0, N - 1}, Dp).

tokenize([], Num, Nums, Ops) -> {list_to_tuple(lists:reverse([Num | Nums])), list_to_tuple(lists:reverse(Ops))};
tokenize([C | T], Num, Nums, Ops) when C >= $0, C =< $9 -> tokenize(T, Num * 10 + (C - $0), Nums, Ops);
tokenize([C | T], Num, Nums, Ops) -> tokenize(T, 0, [Num | Nums], [C | Ops]).

apply_op($+, A, B) -> A + B;
apply_op($-, A, B) -> A - B;
apply_op($*, A, B) -> A * B.
