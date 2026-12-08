%% Brute Force
%%
%% -spec middle_node(Head :: #list_node{} | null) -> #list_node{} | null.
%% middle_node(Head) ->
%%     Nodes = to_nodes(Head),
%%     lists:nth(length(Nodes) div 2 + 1, Nodes).
%%
%% to_nodes(null) -> [];
%% to_nodes(Node = #list_node{next = Next}) -> [Node | to_nodes(Next)].

%% Better Approach
%%
%% -spec middle_node(Head :: #list_node{} | null) -> #list_node{} | null.
%% middle_node(Head) ->
%%     walk(Head, count(Head) div 2).
%%
%% count(null) -> 0;
%% count(#list_node{next = Next}) -> 1 + count(Next).
%%
%% walk(Node, 0) -> Node;
%% walk(#list_node{next = Next}, Steps) -> walk(Next, Steps - 1).

-spec middle_node(Head :: #list_node{} | null) -> #list_node{} | null.
middle_node(Head) ->
    walk(Head, Head).

walk(#list_node{next = SlowNext}, #list_node{next = #list_node{next = FastNext}}) ->
    walk(SlowNext, FastNext);
walk(Slow, _Fast) -> Slow.