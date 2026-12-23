%% Brute Force
%%
%% -spec extremum_ratio_sum(Nums :: [integer()]) -> float().
%% extremum_ratio_sum(Nums) ->
%%     T = list_to_tuple(Nums),
%%     N = tuple_size(T),
%%     lists:sum([0.0 | [begin
%%         Sub = [element(K, T) || K <- lists:seq(I, J)],
%%         lists:max(Sub) / lists:min(Sub)
%%     end || I <- lists:seq(1, N), J <- lists:seq(I, N)]]).

-spec extremum_ratio_sum(Nums :: [integer()]) -> float().
extremum_ratio_sum(Nums) -> run(Nums, 0.0).

run([], Acc) -> Acc;
run([H | T] = L, Acc) ->
    {_, _, S} = lists:foldl(fun(X, {Mx, Mn, Sum}) ->
        Mx1 = max(Mx, X),
        Mn1 = min(Mn, X),
        {Mx1, Mn1, Sum + Mx1 / Mn1}
    end, {H, H, 0.0}, L),
    run(T, Acc + S).
