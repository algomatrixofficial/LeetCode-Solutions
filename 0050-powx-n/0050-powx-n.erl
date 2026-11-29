%% Brute Force
%%
%% -spec my_pow(X :: float(), N :: integer()) -> float().
%% my_pow(X, N) when N < 0 -> my_pow(1 / X, -N);
%% my_pow(X, N) -> lists:foldl(fun(_, Acc) -> Acc * X end, 1.0, lists:seq(1, N)).

%% Better Approach
%%
%% -spec my_pow(X :: float(), N :: integer()) -> float().
%% my_pow(X, N) when N < 0 -> 1 / my_pow(X, -N);
%% my_pow(_X, 0) -> 1.0;
%% my_pow(X, N) ->
%%     Half = my_pow(X, N div 2),
%%     case N rem 2 of
%%         1 -> Half * Half * X;
%%         0 -> Half * Half
%%     end.

-spec my_pow(X :: float(), N :: integer()) -> float().
my_pow(X, N) when N < 0 -> 1 / loop(X * 1.0, -N, 1.0);
my_pow(X, N) -> loop(X * 1.0, N, 1.0).

loop(_X, 0, Acc) -> Acc;
loop(X, E, Acc) ->
    Acc2 = case E rem 2 of
        1 -> Acc * X;
        0 -> Acc
    end,
    loop(X * X, E div 2, Acc2).
