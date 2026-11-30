%% Brute Force
%%
%% -spec remove_elements(Head :: #list_node{} | null, Val :: integer()) -> #list_node{} | null.
%% remove_elements(Head, Val) ->
%%     V = [X || X <- to_list(Head), X =/= Val],
%%     lists:foldr(fun(X, Next) -> #list_node{val = X, next = Next} end, null, V).
%%
%% to_list(null) -> [];
%% to_list(#list_node{val = V, next = N}) -> [V | to_list(N)].

%% Better Approach
%%
%% -spec remove_elements(Head :: #list_node{} | null, Val :: integer()) -> #list_node{} | null.
%% remove_elements(null, _Val) -> null;
%% remove_elements(#list_node{val = V, next = N}, Val) when V =:= Val -> remove_elements(N, Val);
%% remove_elements(#list_node{next = N} = Node, Val) -> Node#list_node{next = remove_elements(N, Val)}.

-spec remove_elements(Head :: #list_node{} | null, Val :: integer()) -> #list_node{} | null.
remove_elements(Head, Val) ->
    Kept = keep(Head, Val, []),
    lists:foldl(fun(X, Next) -> #list_node{val = X, next = Next} end, null, Kept).

keep(null, _Val, Acc) -> Acc;
keep(#list_node{val = V, next = N}, Val, Acc) when V =:= Val -> keep(N, Val, Acc);
keep(#list_node{val = V, next = N}, Val, Acc) -> keep(N, Val, [V | Acc]).
