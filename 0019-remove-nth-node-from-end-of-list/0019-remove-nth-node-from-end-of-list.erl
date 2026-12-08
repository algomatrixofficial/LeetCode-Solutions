%% Brute Force
%%
%% -spec remove_nth_from_end(Head :: #list_node{} | null, N :: integer()) -> #list_node{} | null.
%% remove_nth_from_end(Head, N) ->
%%     skip(Head, count_nodes(Head, 0) - N).
%%
%% count_nodes(null, Count) -> Count;
%% count_nodes(#list_node{next = Next}, Count) -> count_nodes(Next, Count + 1).
%%
%% skip(#list_node{next = Next}, 0) -> Next;
%% skip(Node = #list_node{next = Next}, K) -> Node#list_node{next = skip(Next, K - 1)}.

%% Better Approach
%%
%% -spec remove_nth_from_end(Head :: #list_node{} | null, N :: integer()) -> #list_node{} | null.
%% remove_nth_from_end(Head, N) ->
%%     Nodes = collect(Head, []),
%%     {Before, [_ | After]} = lists:split(N - 1, Nodes),
%%     lists:foldl(fun(Node, Acc) -> Node#list_node{next = Acc} end, null, Before ++ After).
%%
%% collect(null, Nodes) -> Nodes;
%% collect(Node = #list_node{next = Next}, Nodes) -> collect(Next, [Node | Nodes]).

-spec remove_nth_from_end(Head :: #list_node{} | null, N :: integer()) -> #list_node{} | null.
remove_nth_from_end(Head, N) ->
    walk(Head, advance(Head, N)).

advance(Node, 0) -> Node;
advance(#list_node{next = Next}, K) -> advance(Next, K - 1).

walk(#list_node{next = Next}, null) -> Next;
walk(Slow = #list_node{next = Next}, #list_node{next = FastNext}) ->
    Slow#list_node{next = walk(Next, FastNext)}.