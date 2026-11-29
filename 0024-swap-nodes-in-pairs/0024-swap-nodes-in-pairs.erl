%% Brute Force
%%
%% -spec swap_pairs(Head :: #list_node{} | null) -> #list_node{} | null.
%% swap_pairs(Head) ->
%%     V = swap(to_list(Head)),
%%     lists:foldr(fun(X, Next) -> #list_node{val = X, next = Next} end, null, V).
%%
%% swap([A, B | T]) -> [B, A | swap(T)];
%% swap(L) -> L.
%%
%% to_list(null) -> [];
%% to_list(#list_node{val = V, next = N}) -> [V | to_list(N)].

%% Better Approach
%%
%% -spec swap_pairs(Head :: #list_node{} | null) -> #list_node{} | null.
%% swap_pairs(null) -> null;
%% swap_pairs(#list_node{next = null} = H) -> H;
%% swap_pairs(#list_node{val = A, next = #list_node{val = B, next = Rest}}) ->
%%     #list_node{val = B, next = #list_node{val = A, next = swap_pairs(Rest)}}.

-spec swap_pairs(Head :: #list_node{} | null) -> #list_node{} | null.
swap_pairs(Head) ->
    Vals = collect(Head, []),
    lists:foldl(fun(X, Next) -> #list_node{val = X, next = Next} end, null, Vals).

collect(null, Acc) -> Acc;
collect(#list_node{val = A, next = null}, Acc) -> [A | Acc];
collect(#list_node{val = A, next = #list_node{val = B, next = Rest}}, Acc) -> collect(Rest, [A, B | Acc]).
