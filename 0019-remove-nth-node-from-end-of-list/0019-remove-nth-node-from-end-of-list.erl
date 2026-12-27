%% Brute Force
%%
%% -spec remove_nth_from_end(Head :: #list_node{} | null, N :: integer()) -> #list_node{} | null.
%% remove_nth_from_end(Head, N) ->
%%     Count = count_nodes(Head, 0),
%%     case Count =:= N of
%%         true -> Head#list_node.next;
%%         false -> unlink(Head, Count - N)
%%     end.
%%
%% count_nodes(null, Count) -> Count;
%% count_nodes(Node, Count) -> count_nodes(Node#list_node.next, Count + 1).
%%
%% unlink(Node, 0) -> Node#list_node.next;
%% unlink(Node, K) -> Node#list_node{next = unlink(Node#list_node.next, K - 1)}.

%% Better Approach
%%
%% -spec remove_nth_from_end(Head :: #list_node{} | null, N :: integer()) -> #list_node{} | null.
%% remove_nth_from_end(Head, N) ->
%%     Nodes = to_list(Head),
%%     Index = length(Nodes) - N,
%%     case Index of
%%         0 -> Head#list_node.next;
%%         _ ->
%%             {Before, [_ | After]} = lists:split(Index, Nodes),
%%             lists:foldr(fun(Node, Next) -> Node#list_node{next = Next} end, null, Before ++ After)
%%     end.
%%
%% to_list(null) -> [];
%% to_list(Node) -> [Node | to_list(Node#list_node.next)].

-spec remove_nth_from_end(Head :: #list_node{} | null, N :: integer()) -> #list_node{} | null.
remove_nth_from_end(Head, N) ->
    {Result, _} = walk(Head, N),
    Result.

walk(null, _) -> {null, 0};
walk(Node, N) ->
    {Rest, FromEnd} = walk(Node#list_node.next, N),
    case FromEnd + 1 =:= N of
        true -> {Rest, FromEnd + 1};
        false -> {Node#list_node{next = Rest}, FromEnd + 1}
    end.
