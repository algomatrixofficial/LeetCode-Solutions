%% Brute Force
%%
%% -spec find_permutation_difference(S :: unicode:unicode_binary(), T :: unicode:unicode_binary()) -> integer().
%% find_permutation_difference(S, T) ->
%%     Tl = lists:zip(binary_to_list(T), lists:seq(0, byte_size(T) - 1)),
%%     {Total, _} = lists:foldl(fun({C, I}, {Acc, Rest}) ->
%%         {C, J} = lists:keyfind(C, 1, Rest),
%%         {Acc + abs(I - J), lists:keydelete(C, 1, Rest)}
%%     end, {0, Tl}, lists:zip(binary_to_list(S), lists:seq(0, byte_size(S) - 1))),
%%     Total.

-spec find_permutation_difference(S :: unicode:unicode_binary(), T :: unicode:unicode_binary()) -> integer().
find_permutation_difference(S, T) ->
    Gs = group(S),
    Gt = group(T),
    maps:fold(fun(C, Ps, Acc) ->
        lists:foldl(fun({I, J}, A) -> A + abs(I - J) end, Acc, lists:zip(Ps, maps:get(C, Gt)))
    end, 0, Gs).

group(Bin) ->
    N = byte_size(Bin),
    {M, _} = lists:foldl(fun(C, {Map, I}) ->
        {maps:update_with(C, fun(L) -> [I | L] end, [I], Map), I - 1}
    end, {#{}, N - 1}, lists:reverse(binary_to_list(Bin))),
    M.
