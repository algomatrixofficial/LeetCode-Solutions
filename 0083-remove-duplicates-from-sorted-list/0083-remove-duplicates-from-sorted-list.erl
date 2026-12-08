%% Brute Force
%%
%% -spec delete_duplicates(Head :: #list_node{} | null) -> #list_node{} | null.
%% delete_duplicates(Head) ->
%%     Vals = dedup(to_values(Head)),
%%     lists:foldr(fun(Val, Acc) -> #list_node{val = Val, next = Acc} end, null, Vals).
%%
%% to_values(null) -> [];
%% to_values(#list_node{val = Val, next = Next}) -> [Val | to_values(Next)].
%%
%% dedup([A, A | Rest]) -> dedup([A | Rest]);
%% dedup([A | Rest]) -> [A | dedup(Rest)];
%% dedup([]) -> [].

%% Better Approach
%%
%% -spec delete_duplicates(Head :: #list_node{} | null) -> #list_node{} | null.
%% delete_duplicates(null) -> null;
%% delete_duplicates(Head = #list_node{next = null}) -> Head;
%% delete_duplicates(Head = #list_node{val = Val, next = Next}) ->
%%     case delete_duplicates(Next) of
%%         #list_node{val = Val, next = After} -> Head#list_node{next = After};
%%         Rest -> Head#list_node{next = Rest}
%%     end.

-spec delete_duplicates(Head :: #list_node{} | null) -> #list_node{} | null.
delete_duplicates(null) -> null;
delete_duplicates(Curr = #list_node{next = null}) -> Curr;
delete_duplicates(Curr = #list_node{val = Val, next = #list_node{val = Val, next = After}}) ->
    delete_duplicates(Curr#list_node{next = After});
delete_duplicates(Curr = #list_node{next = Next}) ->
    Curr#list_node{next = delete_duplicates(Next)}.