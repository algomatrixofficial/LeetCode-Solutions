%% Brute Force
%%
%% -spec delete_middle(Head :: #list_node{} | null) -> #list_node{} | null.
%% delete_middle(Head) ->
%%     Nodes = to_nodes(Head),
%%     {Before, [_ | After]} = lists:split(length(Nodes) div 2, Nodes),
%%     lists:foldr(fun(Node, Acc) -> Node#list_node{next = Acc} end, null, Before ++ After).
%%
%% to_nodes(null) -> [];
%% to_nodes(Node = #list_node{next = Next}) -> [Node | to_nodes(Next)].

%% Better Approach
%%
%% -spec delete_middle(Head :: #list_node{} | null) -> #list_node{} | null.
%% delete_middle(#list_node{next = null}) -> null;
%% delete_middle(Head) -> skip(Head, count(Head) div 2 - 1).
%%
%% count(null) -> 0;
%% count(#list_node{next = Next}) -> 1 + count(Next).
%%
%% skip(Node = #list_node{next = #list_node{next = After}}, 0) -> Node#list_node{next = After};
%% skip(Node = #list_node{next = Next}, K) -> Node#list_node{next = skip(Next, K - 1)}.

-spec delete_middle(Head :: #list_node{} | null) -> #list_node{} | null.
delete_middle(#list_node{next = null}) -> null;
delete_middle(Head = #list_node{next = #list_node{next = Fast}}) -> walk(Head, Fast).

walk(Slow = #list_node{next = SlowNext}, #list_node{next = #list_node{next = FastNext}}) ->
    Slow#list_node{next = walk(SlowNext, FastNext)};
walk(Slow = #list_node{next = #list_node{next = After}}, _Fast) ->
    Slow#list_node{next = After}.