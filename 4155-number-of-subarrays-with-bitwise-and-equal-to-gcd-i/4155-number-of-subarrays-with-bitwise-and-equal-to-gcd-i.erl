%% Brute Force
%%
%% -spec count_subarrays(Nums :: [integer()]) -> integer().
%% count_subarrays(Nums) -> run(Nums, 0).
%%
%% run([], Acc) -> Acc;
%% run([H | T] = L, Acc) ->
%%     {_, _, C} = lists:foldl(fun(X, {A, G, Cnt}) ->
%%         A1 = A band X,
%%         G1 = gcd(G, X),
%%         {A1, G1, case A1 =:= G1 of true -> Cnt + 1; false -> Cnt end}
%%     end, {H, H, 0}, L),
%%     run(T, Acc + C).
%%
%% gcd(A, 0) -> A;
%% gcd(A, B) -> gcd(B, A rem B).

-spec count_subarrays(Nums :: [integer()]) -> integer().
count_subarrays(Nums) ->
    {_, _, Count} = lists:foldl(fun(X, {Groups, J, Cnt}) ->
        Updated = [{A band X, gcd(G, X), Lo, Hi} || {A, G, Lo, Hi} <- Groups],
        Merged = merge([{X, X, J, J} | Updated]),
        Good = lists:foldl(fun({A, G, Lo, Hi}, S) when A =:= G -> S + Hi - Lo + 1; (_, S) -> S end, 0, Merged),
        {Merged, J + 1, Cnt + Good}
    end, {[], 0, 0}, Nums),
    Count.

merge([{A, G, _, Hi1}, {A, G, Lo2, _} | Rest]) -> merge([{A, G, Lo2, Hi1} | Rest]);
merge([First | Rest]) -> [First | merge(Rest)];
merge([]) -> [].

gcd(A, 0) -> A;
gcd(A, B) -> gcd(B, A rem B).
