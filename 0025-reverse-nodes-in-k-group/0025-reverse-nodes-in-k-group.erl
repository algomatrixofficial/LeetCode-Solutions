%% Brute Force
%%
%% -spec reverse_k_group(Head :: #list_node{} | null, K :: integer()) -> #list_node{} | null.
%% reverse_k_group(Head, K) ->
%%     V = chunks(to_list(Head), K),
%%     lists:foldr(fun(X, Next) -> #list_node{val = X, next = Next} end, null, V).
%%
%% chunks(L, K) when length(L) >= K ->
%%     {A, B} = lists:split(K, L),
%%     lists:reverse(A) ++ chunks(B, K);
%% chunks(L, _) -> L.
%%
%% to_list(null) -> [];
%% to_list(#list_node{val = V, next = N}) -> [V | to_list(N)].

%% Better Approach
%%
%% -spec reverse_k_group(Head :: #list_node{} | null, K :: integer()) -> #list_node{} | null.
%% reverse_k_group(Head, K) ->
%%     Vals = to_list(Head, []),
%%     Full = (length(Vals) div K) * K,
%%     {A, B} = lists:split(Full, Vals),
%%     Out = rev_chunks(A, K, []) ++ B,
%%     lists:foldr(fun(X, Next) -> #list_node{val = X, next = Next} end, null, Out).
%%
%% rev_chunks([], _, Acc) -> lists:append(lists:reverse(Acc));
%% rev_chunks(L, K, Acc) ->
%%     {C, R} = lists:split(K, L),
%%     rev_chunks(R, K, [lists:reverse(C) | Acc]).
%%
%% to_list(null, Acc) -> lists:reverse(Acc);
%% to_list(#list_node{val = V, next = N}, Acc) -> to_list(N, [V | Acc]).

-spec reverse_k_group(Head :: #list_node{} | null, K :: integer()) -> #list_node{} | null.
reverse_k_group(Head, K) ->
    case take(Head, K, []) of
        {ok, RevNodes, Rest} ->
            lists:foldr(fun(Node, Acc) -> Node#list_node{next = Acc} end, reverse_k_group(Rest, K), RevNodes);
        short -> Head
    end.

take(Node, 0, Acc) -> {ok, Acc, Node};
take(null, _K, _Acc) -> short;
take(#list_node{next = N} = Node, K, Acc) -> take(N, K - 1, [Node | Acc]).
