%% Brute Force
%%
%% -spec split_array(Nums :: [integer()], K :: integer()) -> integer().
%% split_array(Nums, 1) -> lists:sum(Nums);
%% split_array(Nums, K) ->
%%     N = length(Nums),
%%     lists:min([begin
%%         {L, R} = lists:split(Cut, Nums),
%%         max(lists:sum(L), split_array(R, K - 1))
%%     end || Cut <- lists:seq(1, N - K + 1)]).

%% Better Approach
%%
%% -spec split_array(Nums :: [integer()], K :: integer()) -> integer().
%% split_array(Nums, K) ->
%%     N = length(Nums),
%%     Pre = list_to_tuple([0 | element(1, lists:mapfoldl(fun(X, S) -> {S + X, S + X} end, 0, Nums))]),
%%     Dp = lists:foldl(fun(P, D) ->
%%         lists:foldl(fun(I, D2) ->
%%             Cands = [max(V, element(I + 1, Pre) - element(J + 1, Pre)) ||
%%                         J <- lists:seq(P - 1, I - 1), {ok, V} <- [maps:find({P - 1, J}, D2)]],
%%             case Cands of [] -> D2; _ -> maps:put({P, I}, lists:min(Cands), D2) end
%%         end, D, lists:seq(1, N))
%%     end, #{{0, 0} => 0}, lists:seq(1, K)),
%%     maps:get({K, N}, Dp).

-spec split_array(Nums :: [integer()], K :: integer()) -> integer().
split_array(Nums, K) -> search(Nums, K, lists:max(Nums), lists:sum(Nums)).

search(_Nums, _K, Lo, Hi) when Lo >= Hi -> Lo;
search(Nums, K, Lo, Hi) ->
    Mid = (Lo + Hi) div 2,
    case can_split(Nums, K, Mid) of
        true -> search(Nums, K, Lo, Mid);
        false -> search(Nums, K, Mid + 1, Hi)
    end.

can_split(Nums, K, Limit) ->
    {Parts, _} = lists:foldl(fun(X, {P, S}) ->
        case S + X > Limit of
            true -> {P + 1, X};
            false -> {P, S + X}
        end
    end, {1, 0}, Nums),
    Parts =< K.
