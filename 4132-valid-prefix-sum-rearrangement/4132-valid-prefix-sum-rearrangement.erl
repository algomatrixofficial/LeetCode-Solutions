%% Brute Force
%%
%% -spec rearrange_array(Nums :: [integer()], K :: integer()) -> [integer()].
%% rearrange_array(Nums, K) ->
%%     case build(Nums, 0, K) of
%%         none -> [];
%%         Order -> Order
%%     end.
%%
%% build([], _Sum, _K) -> [];
%% build(Rest, Sum, K) -> try_each(Rest, [], Sum, K).
%%
%% try_each([], _Seen, _Sum, _K) -> none;
%% try_each([X | Tail], Seen, Sum, K) when Sum + X =:= K -> try_each(Tail, [X | Seen], Sum, K);
%% try_each([X | Tail], Seen, Sum, K) ->
%%     case build(lists:reverse(Seen) ++ Tail, Sum + X, K) of
%%         none -> try_each(Tail, [X | Seen], Sum, K);
%%         Order -> [X | Order]
%%     end.

%% Better Approach
%%
%% -spec rearrange_array(Nums :: [integer()], K :: integer()) -> [integer()].
%% rearrange_array(Nums, K) ->
%%     A = lists:sort(Nums),
%%     N = length(A),
%%     T = list_to_tuple(A),
%%     Swaps = [tuple_to_list(setelement(J, setelement(I, T, element(J, T)), element(I, T)))
%%              || I <- lists:seq(1, N), J <- lists:seq(I + 1, N)],
%%     Moves = [lists:sublist(A, J - 1) ++ lists:nthtail(J, A) ++ [lists:nth(J, A)] || J <- lists:seq(1, N)],
%%     case [C || C <- [A | Swaps ++ Moves], is_valid(C, K)] of
%%         [First | _] -> First;
%%         [] -> []
%%     end.
%%
%% is_valid(A, K) ->
%%     {_, Ok} = lists:foldl(fun(X, {S, Ok}) -> {S + X, Ok andalso S + X =/= K} end, {0, true}, A),
%%     Ok.

-spec rearrange_array(Nums :: [integer()], K :: integer()) -> [integer()].
rearrange_array(Nums, K) ->
    A = lists:sort(Nums),
    case lists:sum(A) =:= K of
        true -> [];
        false ->
            case hit_index(A, 0, K, 1) of
                none -> A;
                I -> fix(A, I)
            end
    end.

hit_index([], _Sum, _K, _I) -> none;
hit_index([X | Tail], Sum, K, I) ->
    S = Sum + X,
    if
        S =:= K -> I;
        S > K -> none;
        true -> hit_index(Tail, S, K, I + 1)
    end.

fix(A, I) ->
    V = lists:nth(I, A),
    Indexed = lists:zip(lists:seq(1, length(A)), A),
    case [{J, W} || {J, W} <- Indexed, J > I, W =/= V] of
        [{J, W} | _] ->
            [if P =:= I -> W; P =:= J -> V; true -> X end || {P, X} <- Indexed];
        [] ->
            case [{J, W} || {J, W} <- Indexed, J < I, W =/= V] of
                [{J, W} | _] -> [X || {P, X} <- Indexed, P =/= J] ++ [W];
                [] -> []
            end
    end.
