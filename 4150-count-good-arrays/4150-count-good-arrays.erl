%% Brute Force
%%
%% -spec count_good_arrays(Nums :: [integer()]) -> integer().
%% count_good_arrays(Nums) -> go(Nums, 0).
%%
%% go([], _Prev) -> 1;
%% go([X | Rest], Prev) ->
%%     lists:sum([go(Rest, V) || V <- lists:seq(1, X), Prev =:= 0 orelse abs(V - Prev) =< 1]) rem 1000000007.

-spec count_good_arrays(Nums :: [integer()]) -> integer().
count_good_arrays([First | Rest]) ->
    M = 1000000007,
    Start = list_to_tuple([case V >= 1 andalso V =< First of true -> 1; false -> 0 end || V <- lists:seq(0, 101)]),
    Dp = lists:foldl(fun(X, D) ->
        list_to_tuple([case V >= 1 andalso V =< X of
            true -> (element(V, D) + element(V + 1, D) + element(V + 2, D)) rem M;
            false -> 0
        end || V <- lists:seq(0, 101)])
    end, Start, Rest),
    lists:sum(tuple_to_list(Dp)) rem M.
