%% Brute Force
%%
%% -spec odd_even_list(Head :: #list_node{} | null) -> #list_node{} | null.
%% odd_even_list(Head) ->
%%     Indexed = lists:zip(lists:seq(1, count(Head)), to_values(Head)),
%%     Odds = [V || {I, V} <- Indexed, I rem 2 =:= 1],
%%     Evens = [V || {I, V} <- Indexed, I rem 2 =:= 0],
%%     lists:foldr(fun(Val, Acc) -> #list_node{val = Val, next = Acc} end, null, Odds ++ Evens).
%%
%% count(null) -> 0;
%% count(#list_node{next = Next}) -> 1 + count(Next).
%%
%% to_values(null) -> [];
%% to_values(#list_node{val = Val, next = Next}) -> [Val | to_values(Next)].

%% Better Approach
%%
%% -spec odd_even_list(Head :: #list_node{} | null) -> #list_node{} | null.
%% odd_even_list(Head) ->
%%     Nodes = to_nodes(Head),
%%     Indexed = lists:zip(lists:seq(1, length(Nodes)), Nodes),
%%     Odds = [N || {I, N} <- Indexed, I rem 2 =:= 1],
%%     Evens = [N || {I, N} <- Indexed, I rem 2 =:= 0],
%%     lists:foldr(fun(Node, Acc) -> Node#list_node{next = Acc} end, null, Odds ++ Evens).
%%
%% to_nodes(null) -> [];
%% to_nodes(Node = #list_node{next = Next}) -> [Node | to_nodes(Next)].

-spec odd_even_list(Head :: #list_node{} | null) -> #list_node{} | null.
odd_even_list(Head) ->
    {Odd, Even} = unzip(Head),
    append(Odd, Even).

unzip(null) -> {null, null};
unzip(Node = #list_node{next = Next}) ->
    {NextChain, AfterChain} = unzip(Next),
    {Node#list_node{next = AfterChain}, NextChain}.

append(null, Even) -> Even;
append(Node = #list_node{next = Next}, Even) -> Node#list_node{next = append(Next, Even)}.