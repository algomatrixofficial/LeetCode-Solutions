%% Brute Force
%%
%% -spec count_subarrays(Nums :: [integer()], Queries :: [[integer()]]) -> [integer()].
%% count_subarrays(Nums, Queries) ->
%%     T = list_to_tuple(Nums),
%%     [lists:sum([inner(T, I, R) || I <- lists:seq(L, R)]) || [L, R] <- Queries].
%%
%% inner(T, I, R) ->
%%     V = element(I + 1, T),
%%     {_, _, C} = lists:foldl(fun(J, {A, G, Cnt}) ->
%%         X = element(J + 1, T),
%%         A1 = A band X,
%%         G1 = gcd(G, X),
%%         {A1, G1, case A1 =:= G1 of true -> Cnt + 1; false -> Cnt end}
%%     end, {V, V, 0}, lists:seq(I, R)),
%%     C.
%%
%% gcd(A, 0) -> A;
%% gcd(A, B) -> gcd(B, A rem B).

-spec count_subarrays(Nums :: [integer()], Queries :: [[integer()]]) -> [integer()].
count_subarrays(Nums, Queries) ->
    N = length(Nums),
    B1 = atomics:new(N + 2, [{signed, true}]),
    B2 = atomics:new(N + 2, [{signed, true}]),
    Indexed = lists:zip(Queries, lists:seq(0, length(Queries) - 1)),
    ByRight = lists:foldl(fun({[L, R], K}, M) ->
        maps:update_with(R, fun(Ls) -> [{L, K} | Ls] end, [{L, K}], M)
    end, #{}, Indexed),
    {_, _, Found} = lists:foldl(fun(X, {Groups, J, Acc}) ->
        Updated = [{A band X, gcd(G, X), Lo, Hi} || {A, G, Lo, Hi} <- Groups],
        Merged = merge([{X, X, J, J} | Updated]),
        lists:foreach(fun({A, G, Lo, Hi}) when A =:= G ->
                add(B1, N, Lo + 1, 1),
                add(B1, N, Hi + 2, -1),
                add(B2, N, Lo + 1, Lo),
                add(B2, N, Hi + 2, -(Hi + 1));
            (_) -> ok
        end, Merged),
        Acc1 = lists:foldl(fun({L, K}, M) ->
            maps:put(K, prefix_sum(B1, B2, J) - prefix_sum(B1, B2, L - 1), M)
        end, Acc, maps:get(J, ByRight, [])),
        {Merged, J + 1, Acc1}
    end, {[], 0, #{}}, Nums),
    [maps:get(K, Found) || K <- lists:seq(0, length(Queries) - 1)].

merge([{A, G, _, Hi1}, {A, G, Lo2, _} | Rest]) -> merge([{A, G, Lo2, Hi1} | Rest]);
merge([First | Rest]) -> [First | merge(Rest)];
merge([]) -> [].

add(B, N, I, V) when I =< N + 1 ->
    atomics:add(B, I, V),
    add(B, N, I + (I band -I), V);
add(_, _, _, _) -> ok.

pre(_, 0, S) -> S;
pre(B, I, S) -> pre(B, I - (I band -I), S + atomics:get(B, I)).

prefix_sum(_, _, I) when I < 0 -> 0;
prefix_sum(B1, B2, I) -> pre(B1, I + 1, 0) * (I + 1) - pre(B2, I + 1, 0).

gcd(A, 0) -> A;
gcd(A, B) -> gcd(B, A rem B).
