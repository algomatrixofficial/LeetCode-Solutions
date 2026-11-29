%% Brute Force
%%
%% -spec merge_two_lists(List1 :: #list_node{} | null, List2 :: #list_node{} | null) -> #list_node{} | null.
%% merge_two_lists(List1, List2) ->
%%     V = lists:sort(to_list(List1) ++ to_list(List2)),
%%     lists:foldr(fun(X, Next) -> #list_node{val = X, next = Next} end, null, V).
%%
%% to_list(null) -> [];
%% to_list(#list_node{val = V, next = N}) -> [V | to_list(N)].

%% Better Approach
%%
%% -spec merge_two_lists(List1 :: #list_node{} | null, List2 :: #list_node{} | null) -> #list_node{} | null.
%% merge_two_lists(null, B) -> B;
%% merge_two_lists(A, null) -> A;
%% merge_two_lists(A, B) when A#list_node.val =< B#list_node.val ->
%%     A#list_node{next = merge_two_lists(A#list_node.next, B)};
%% merge_two_lists(A, B) ->
%%     B#list_node{next = merge_two_lists(A, B#list_node.next)}.

-spec merge_two_lists(List1 :: #list_node{} | null, List2 :: #list_node{} | null) -> #list_node{} | null.
merge_two_lists(List1, List2) ->
    Vals = merge(List1, List2, []),
    lists:foldl(fun(X, Next) -> #list_node{val = X, next = Next} end, null, Vals).

merge(null, null, Acc) -> Acc;
merge(null, B, Acc) -> merge(B#list_node.next, null, [B#list_node.val | Acc]);
merge(A, null, Acc) -> merge(A#list_node.next, null, [A#list_node.val | Acc]);
merge(A, B, Acc) when A#list_node.val =< B#list_node.val ->
    merge(A#list_node.next, B, [A#list_node.val | Acc]);
merge(A, B, Acc) ->
    merge(A, B#list_node.next, [B#list_node.val | Acc]).
