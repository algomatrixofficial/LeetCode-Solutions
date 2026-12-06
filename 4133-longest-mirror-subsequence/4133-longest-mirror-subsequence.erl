%% Brute Force
%%
%% -spec longest_mirror_subsequence(Nums :: [integer()]) -> integer().
%% longest_mirror_subsequence(Nums) ->
%%     lists:max([length(S) || S <- subsequences(Nums), S =/= [], is_mirror(S)]).
%%
%% subsequences([]) -> [[]];
%% subsequences([X | Rest]) ->
%%     Tails = subsequences(Rest),
%%     [[X | T] || T <- Tails] ++ Tails.
%%
%% is_mirror(S) ->
%%     Half = length(S) div 2,
%%     lists:sum(lists:sublist(S, Half)) =:= lists:sum(lists:nthtail(length(S) - Half, S)).

%% Better Approach
%%
%% -spec longest_mirror_subsequence(Nums :: [integer()]) -> integer().
%% longest_mirror_subsequence(Nums) ->
%%     N = length(Nums),
%%     Even = [best_match(reach(lists:sublist(Nums, B)), reach(lists:nthtail(B, Nums)), 0) || B <- lists:seq(0, N)],
%%     Odd = [best_match(reach(lists:sublist(Nums, P)), reach(lists:nthtail(P + 1, Nums)), 1) || P <- lists:seq(0, N - 1)],
%%     lists:max([1 | Even ++ Odd]).
%%
%% reach(Arr) ->
%%     lists:foldl(fun(X, Set) ->
%%                     New = sets:from_list([{K + 1, S + X} || {K, S} <- sets:to_list(Set), K < 25]),
%%                     sets:union(Set, New)
%%                 end, sets:from_list([{0, 0}]), Arr).
%%
%% best_match(Left, Right, Extra) ->
%%     lists:max([1 | [2 * K + Extra || {K, _} <- sets:to_list(sets:intersection(Left, Right)), K > 0]]).

-spec longest_mirror_subsequence(Nums :: [integer()]) -> integer().
longest_mirror_subsequence(Nums) ->
    N = length(Nums),
    K = N div 2 + 1,
    Start = list_to_tuple([1 bsl 500 | lists:duplicate(K - 1, 0)]),
    Pre = list_to_tuple(lists:reverse(lists:foldl(fun(X, [H | _] = Acc) -> [extend(X, H, K) | Acc] end, [Start], Nums))),
    Suf = list_to_tuple(lists:foldl(fun(X, [H | _] = Acc) -> [extend(X, H, K) | Acc] end, [Start], lists:reverse(Nums))),
    Even = [best(element(B + 1, Pre), element(B + 1, Suf), K, 0) || B <- lists:seq(0, N)],
    Odd = [best(element(P + 1, Pre), element(P + 2, Suf), K, 1) || P <- lists:seq(0, N - 1)],
    lists:max([1 | Even ++ Odd]).

extend(X, Row, K) ->
    list_to_tuple([element(1, Row) | [element(J, Row) bor shift(element(J - 1, Row), X) || J <- lists:seq(2, K)]]).

shift(Bits, X) when X >= 0 -> Bits bsl X;
shift(Bits, X) -> Bits bsr (-X).

best(A, B, K, Extra) ->
    lists:max([1 | [2 * (J - 1) + Extra || J <- lists:seq(2, K), element(J, A) band element(J, B) =/= 0]]).
