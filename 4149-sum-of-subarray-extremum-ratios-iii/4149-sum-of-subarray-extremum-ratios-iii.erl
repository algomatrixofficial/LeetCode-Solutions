%% Brute Force
%%
%% -spec extremum_ratio_sum(Nums :: [integer()]) -> integer().
%% extremum_ratio_sum(Nums) -> run(Nums, 0).
%%
%% run([], Acc) -> Acc;
%% run([H | T] = L, Acc) ->
%%     {_, _, S} = lists:foldl(fun(X, {Mx, Mn, Sum}) ->
%%         Mx1 = max(Mx, X),
%%         Mn1 = min(Mn, X),
%%         {Mx1, Mn1, Sum + Mn1 div Mx1}
%%     end, {H, H, 0}, L),
%%     run(T, Acc + S).

-spec extremum_ratio_sum(Nums :: [integer()]) -> integer().
extremum_ratio_sum(Nums) ->
    {Total, _, _} = lists:foldl(fun(X, {T, Run, Prev}) ->
        R = case X =:= Prev of true -> Run + 1; false -> 1 end,
        {T + R, R, X}
    end, {0, 0, none}, Nums),
    Total.
