%% Brute Force
%%
%% -spec merge_k_lists(Lists :: [#list_node{} | null]) -> #list_node{} | null.
%% merge_k_lists(Lists) ->
%%     Values = lists:sort(lists:flatmap(fun to_values/1, Lists)),
%%     lists:foldr(fun(Val, Acc) -> #list_node{val = Val, next = Acc} end, null, Values).
%%
%% to_values(null) -> [];
%% to_values(#list_node{val = Val, next = Next}) -> [Val | to_values(Next)].

%% Better Approach
%%
%% -spec merge_k_lists(Lists :: [#list_node{} | null]) -> #list_node{} | null.
%% merge_k_lists(Lists) ->
%%     lists:foldl(fun(Head, Result) -> merge_two(Result, Head) end, null, Lists).
%%
%% merge_two(null, Second) -> Second;
%% merge_two(First, null) -> First;
%% merge_two(First = #list_node{val = A, next = FirstNext}, Second = #list_node{val = B}) when A =< B ->
%%     First#list_node{next = merge_two(FirstNext, Second)};
%% merge_two(First, Second = #list_node{next = SecondNext}) ->
%%     Second#list_node{next = merge_two(First, SecondNext)}.

-spec merge_k_lists(Lists :: [#list_node{} | null]) -> #list_node{} | null.
merge_k_lists(Lists) ->
    Indexed = lists:zip(lists:seq(1, length(Lists)), Lists),
    Heap = lists:foldl(fun({_, null}, Set) -> Set;
                          ({I, Head}, Set) -> gb_sets:add({Head#list_node.val, I, Head}, Set)
                       end, gb_sets:new(), Indexed),
    drain(Heap, []).

drain(Heap, Values) ->
    case gb_sets:is_empty(Heap) of
        true ->
            lists:foldl(fun(Val, Acc) -> #list_node{val = Val, next = Acc} end, null, Values);
        false ->
            {{Val, I, Smallest}, Rest} = gb_sets:take_smallest(Heap),
            Rest2 = case Smallest#list_node.next of
                        null -> Rest;
                        Next -> gb_sets:add({Next#list_node.val, I, Next}, Rest)
                    end,
            drain(Rest2, [Val | Values])
    end.