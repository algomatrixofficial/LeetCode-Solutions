%% Brute Force
%%
%% -spec jump(Nums :: [integer()]) -> integer().
%% jump(Nums) ->
%%     T = list_to_tuple(Nums),
%%     go(T, 1, tuple_size(T)).
%%
%% go(_T, I, N) when I >= N -> 0;
%% go(T, I, N) ->
%%     lists:foldl(fun(S, Best) -> min(Best, 1 + go(T, I + S, N)) end, 1000000000, lists:seq(1, element(I, T))).

%% Better Approach
%%
%% -spec jump(Nums :: [integer()]) -> integer().
%% jump(Nums) ->
%%     T = list_to_tuple(Nums),
%%     N = tuple_size(T),
%%     Dp = lists:foldl(fun(I, D) ->
%%             Best = lists:foldl(fun(S, B) -> min(B, 1 + maps:get(I + S, D)) end,
%%                                1000000000, lists:seq(1, min(element(I, T), N - I))),
%%             maps:put(I, Best, D)
%%         end, #{N => 0}, lists:seq(N - 1, 1, -1)),
%%     maps:get(1, Dp).

-spec jump(Nums :: [integer()]) -> integer().
jump(Nums) ->
    loop(Nums, 0, length(Nums) - 1, 0, 0, 0).

loop(_, I, Last, Jumps, _Stop, _Far) when I >= Last -> Jumps;
loop([X | Rest], I, Last, Jumps, Stop, Far) ->
    Far1 = max(Far, I + X),
    case I =:= Stop of
        true -> loop(Rest, I + 1, Last, Jumps + 1, Far1, Far1);
        false -> loop(Rest, I + 1, Last, Jumps, Stop, Far1)
    end.
