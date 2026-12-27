%% Brute Force
%%
%% -spec merge_k_lists(Lists :: [#list_node{} | null]) -> #list_node{} | null.
%% merge_k_lists(Lists) ->
%%     Values = lists:sort(lists:append([values(Head) || Head <- Lists])),
%%     lists:foldr(fun(Val, Next) -> #list_node{val = Val, next = Next} end, null, Values).
%%
%% values(null) -> [];
%% values(#list_node{val = V, next = N}) -> [V | values(N)].

%% Better Approach
%%
%% -spec merge_k_lists(Lists :: [#list_node{} | null]) -> #list_node{} | null.
%% merge_k_lists(Lists) -> lists:foldl(fun(Head, Result) -> merge_two(Result, Head) end, null, Lists).
%%
%% merge_two(null, Second) -> Second;
%% merge_two(First, null) -> First;
%% merge_two(First, Second) when First#list_node.val =< Second#list_node.val ->
%%     First#list_node{next = merge_two(First#list_node.next, Second)};
%% merge_two(First, Second) ->
%%     Second#list_node{next = merge_two(First, Second#list_node.next)}.

-spec merge_k_lists(Lists :: [#list_node{} | null]) -> #list_node{} | null.
merge_k_lists(Lists) ->
    {Heap, Id} = lists:foldl(fun(null, Acc) -> Acc;
                                (Head, {H, I}) -> {gb_sets:add({Head#list_node.val, I, Head}, H), I + 1}
                             end, {gb_sets:new(), 0}, Lists),
    Values = drain(Heap, Id, []),
    lists:foldr(fun(Val, Next) -> #list_node{val = Val, next = Next} end, null, Values).

drain(Heap, Id, Acc) ->
    case gb_sets:is_empty(Heap) of
        true -> lists:reverse(Acc);
        false ->
            {{Val, _, Smallest}, Heap1} = gb_sets:take_smallest(Heap),
            case Smallest#list_node.next of
                null -> drain(Heap1, Id, [Val | Acc]);
                Next -> drain(gb_sets:add({Next#list_node.val, Id, Next}, Heap1), Id + 1, [Val | Acc])
            end
    end.
