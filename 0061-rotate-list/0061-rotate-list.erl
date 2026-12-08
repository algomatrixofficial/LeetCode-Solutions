%% Brute Force
%%
%% -spec rotate_right(Head :: #list_node{} | null, K :: integer()) -> #list_node{} | null.
%% rotate_right(null, _K) -> null;
%% rotate_right(Head = #list_node{next = null}, _K) -> Head;
%% rotate_right(Head, 0) -> Head;
%% rotate_right(Head, K) ->
%%     {Last, Rest} = take_last(Head),
%%     rotate_right(Last#list_node{next = Rest}, K - 1).
%%
%% take_last(Node = #list_node{next = null}) -> {Node, null};
%% take_last(Node = #list_node{next = Next}) ->
%%     {Last, Rest} = take_last(Next),
%%     {Last, Node#list_node{next = Rest}}.

%% Better Approach
%%
%% -spec rotate_right(Head :: #list_node{} | null, K :: integer()) -> #list_node{} | null.
%% rotate_right(null, _K) -> null;
%% rotate_right(Head = #list_node{next = null}, _K) -> Head;
%% rotate_right(Head, K) -> moves(Head, K rem count(Head)).
%%
%% moves(Head, 0) -> Head;
%% moves(Head, K) ->
%%     {Last, Rest} = take_last(Head),
%%     moves(Last#list_node{next = Rest}, K - 1).
%%
%% count(null) -> 0;
%% count(#list_node{next = Next}) -> 1 + count(Next).
%%
%% take_last(Node = #list_node{next = null}) -> {Node, null};
%% take_last(Node = #list_node{next = Next}) ->
%%     {Last, Rest} = take_last(Next),
%%     {Last, Node#list_node{next = Rest}}.

-spec rotate_right(Head :: #list_node{} | null, K :: integer()) -> #list_node{} | null.
rotate_right(null, _K) -> null;
rotate_right(Head, K) ->
    Values = to_values(Head),
    Len = length(Values),
    {Front, Back} = lists:split(Len - K rem Len, Values),
    lists:foldr(fun(Val, Acc) -> #list_node{val = Val, next = Acc} end, null, Back ++ Front).

to_values(null) -> [];
to_values(#list_node{val = Val, next = Next}) -> [Val | to_values(Next)].