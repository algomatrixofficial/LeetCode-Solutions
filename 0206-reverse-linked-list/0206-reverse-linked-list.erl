%% Brute Force
%%
%% -spec reverse_list(Head :: #list_node{} | null) -> #list_node{} | null.
%% reverse_list(Head) ->
%%     lists:foldl(fun(X, Next) -> #list_node{val = X, next = Next} end, null, to_list(Head)).
%%
%% to_list(null) -> [];
%% to_list(#list_node{val = V, next = N}) -> [V | to_list(N)].

%% Better Approach
%%
%% -spec reverse_list(Head :: #list_node{} | null) -> #list_node{} | null.
%% reverse_list(Head) -> go(Head, null).
%%
%% go(null, Prev) -> Prev;
%% go(#list_node{next = N} = Node, Prev) -> go(N, Node#list_node{next = Prev}).

-spec reverse_list(Head :: #list_node{} | null) -> #list_node{} | null.
reverse_list(Head) -> loop(Head, null).

loop(null, Prev) -> Prev;
loop(#list_node{val = V, next = N}, Prev) -> loop(N, #list_node{val = V, next = Prev}).
