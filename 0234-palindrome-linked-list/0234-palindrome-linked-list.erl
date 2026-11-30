%% Brute Force
%%
%% -spec is_palindrome(Head :: #list_node{} | null) -> boolean().
%% is_palindrome(Head) ->
%%     V = to_list(Head),
%%     V =:= lists:reverse(V).
%%
%% to_list(null) -> [];
%% to_list(#list_node{val = V, next = N}) -> [V | to_list(N)].

%% Better Approach
%%
%% -spec is_palindrome(Head :: #list_node{} | null) -> boolean().
%% is_palindrome(Head) ->
%%     V = list_to_tuple(to_list(Head)),
%%     N = tuple_size(V),
%%     lists:all(fun(I) -> element(I, V) =:= element(N + 1 - I, V) end, lists:seq(1, N div 2)).
%%
%% to_list(null) -> [];
%% to_list(#list_node{val = V, next = N}) -> [V | to_list(N)].

-spec is_palindrome(Head :: #list_node{} | null) -> boolean().
is_palindrome(Head) ->
    {Fwd, Rev} = walk(Head, [], []),
    Fwd =:= Rev.

walk(null, Fwd, Rev) -> {lists:reverse(Fwd), Rev};
walk(#list_node{val = V, next = N}, Fwd, Rev) -> walk(N, [V | Fwd], [V | Rev]).
