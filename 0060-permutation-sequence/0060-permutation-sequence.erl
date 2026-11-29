%% Brute Force
%%
%% -spec get_permutation(N :: integer(), K :: integer()) -> unicode:unicode_binary().
%% get_permutation(N, K) ->
%%     P = lists:nth(K, perms(lists:seq(1, N))),
%%     list_to_binary(lists:concat(P)).
%%
%% perms([]) -> [[]];
%% perms(L) -> [[X | R] || X <- L, R <- perms(L -- [X])].

%% Better Approach
%%
%% -spec get_permutation(N :: integer(), K :: integer()) -> unicode:unicode_binary().
%% get_permutation(N, K) ->
%%     {found, P} = dfs(lists:seq(1, N), [], K),
%%     list_to_binary(lists:concat(lists:reverse(P))).
%%
%% dfs([], Cur, 1) -> {found, Cur};
%% dfs([], _Cur, K) -> {skip, K - 1};
%% dfs(Left, Cur, K) -> try_each(Left, Left, Cur, K).
%%
%% try_each([], _Left, _Cur, K) -> {skip, K};
%% try_each([D | T], Left, Cur, K) ->
%%     case dfs(Left -- [D], [D | Cur], K) of
%%         {found, P} -> {found, P};
%%         {skip, K2} -> try_each(T, Left, Cur, K2)
%%     end.

-spec get_permutation(N :: integer(), K :: integer()) -> unicode:unicode_binary().
get_permutation(N, K) ->
    list_to_binary(lists:concat(build(lists:seq(1, N), K - 1, N))).

build([], _K, _N) -> [];
build(Digits, K, N) ->
    F = fact(N - 1),
    Idx = K div F,
    D = lists:nth(Idx + 1, Digits),
    [D | build(lists:delete(D, Digits), K rem F, N - 1)].

fact(0) -> 1;
fact(X) -> X * fact(X - 1).
