%% Brute Force
%%
%% -spec add_two_numbers(L1 :: #list_node{} | null, L2 :: #list_node{} | null) -> #list_node{} | null.
%% add_two_numbers(L1, L2) ->
%%     A = to_list(L1),
%%     B = to_list(L2),
%%     N = max(length(A), length(B)),
%%     PA = A ++ lists:duplicate(N - length(A), 0),
%%     PB = B ++ lists:duplicate(N - length(B), 0),
%%     {Digits, Carry} = lists:foldl(fun({X, Y}, {Acc, C}) ->
%%         S = X + Y + C,
%%         {[S rem 10 | Acc], S div 10}
%%     end, {[], 0}, lists:zip(PA, PB)),
%%     All = case Carry of 0 -> Digits; _ -> [Carry | Digits] end,
%%     lists:foldl(fun(D, Next) -> #list_node{val = D, next = Next} end, null, All).
%%
%% to_list(null) -> [];
%% to_list(#list_node{val = V, next = N}) -> [V | to_list(N)].

%% Better Approach
%%
%% -spec add_two_numbers(L1 :: #list_node{} | null, L2 :: #list_node{} | null) -> #list_node{} | null.
%% add_two_numbers(L1, L2) -> add(L1, L2, 0).
%%
%% add(null, null, 0) -> null;
%% add(A, B, C) ->
%%     {AV, AN} = case A of null -> {0, null}; _ -> {A#list_node.val, A#list_node.next} end,
%%     {BV, BN} = case B of null -> {0, null}; _ -> {B#list_node.val, B#list_node.next} end,
%%     S = AV + BV + C,
%%     #list_node{val = S rem 10, next = add(AN, BN, S div 10)}.

-spec add_two_numbers(L1 :: #list_node{} | null, L2 :: #list_node{} | null) -> #list_node{} | null.
add_two_numbers(L1, L2) ->
    Digits = loop(L1, L2, 0, []),
    lists:foldl(fun(D, Next) -> #list_node{val = D, next = Next} end, null, Digits).

loop(null, null, 0, Acc) -> Acc;
loop(A, B, C, Acc) ->
    {AV, AN} = case A of null -> {0, null}; _ -> {A#list_node.val, A#list_node.next} end,
    {BV, BN} = case B of null -> {0, null}; _ -> {B#list_node.val, B#list_node.next} end,
    S = AV + BV + C,
    loop(AN, BN, S div 10, [S rem 10 | Acc]).
