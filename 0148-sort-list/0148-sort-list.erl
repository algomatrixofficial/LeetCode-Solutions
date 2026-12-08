%% Brute Force
%%
%% -spec sort_list(Head :: #list_node{} | null) -> #list_node{} | null.
%% sort_list(Head) ->
%%     Sorted = lists:foldl(fun insert/2, [], to_values(Head)),
%%     lists:foldr(fun(Val, Acc) -> #list_node{val = Val, next = Acc} end, null, Sorted).
%%
%% insert(Val, [First | Rest]) when First < Val -> [First | insert(Val, Rest)];
%% insert(Val, Sorted) -> [Val | Sorted].
%%
%% to_values(null) -> [];
%% to_values(#list_node{val = Val, next = Next}) -> [Val | to_values(Next)].

%% Better Approach
%%
%% -spec sort_list(Head :: #list_node{} | null) -> #list_node{} | null.
%% sort_list(Head) ->
%%     Sorted = lists:sort(to_values(Head)),
%%     lists:foldr(fun(Val, Acc) -> #list_node{val = Val, next = Acc} end, null, Sorted).
%%
%% to_values(null) -> [];
%% to_values(#list_node{val = Val, next = Next}) -> [Val | to_values(Next)].

-spec sort_list(Head :: #list_node{} | null) -> #list_node{} | null.
sort_list(null) -> null;
sort_list(Head = #list_node{next = null}) -> Head;
sort_list(Head) ->
    {Left, Right} = split(Head, count(Head) div 2),
    merge(sort_list(Left), sort_list(Right)).

count(null) -> 0;
count(#list_node{next = Next}) -> 1 + count(Next).

split(Node, 0) -> {null, Node};
split(Node = #list_node{next = Next}, K) ->
    {Left, Right} = split(Next, K - 1),
    {Node#list_node{next = Left}, Right}.

merge(null, Right) -> Right;
merge(Left, null) -> Left;
merge(Left = #list_node{val = A, next = LeftNext}, Right = #list_node{val = B}) when A =< B ->
    Left#list_node{next = merge(LeftNext, Right)};
merge(Left, Right = #list_node{next = RightNext}) ->
    Right#list_node{next = merge(Left, RightNext)}.