%% Brute Force
%%
%% -spec count_subarrays(Nums :: [integer()]) -> integer().
%% count_subarrays(Nums) -> go(Nums, 0).
%%
%% go([], C) -> C;
%% go([H | T], C) ->
%%     case lists:member(H, T) of
%%         true -> go(T, C + 1);
%%         false -> go(T, C)
%%     end.

-spec count_subarrays(Nums :: [integer()]) -> integer().
count_subarrays(Nums) ->
    length(Nums) - length(lists:usort(Nums)).
