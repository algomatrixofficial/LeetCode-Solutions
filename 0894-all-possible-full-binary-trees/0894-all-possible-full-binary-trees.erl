%% Brute Force
%%
%% -spec all_possible_fbt(N :: integer()) -> [#tree_node{} | null].
%% all_possible_fbt(N) when N rem 2 =:= 0 -> [];
%% all_possible_fbt(1) -> [#tree_node{val = 0}];
%% all_possible_fbt(N) ->
%%     [#tree_node{val = 0, left = L, right = R} || Left <- lists:seq(1, N - 2, 2),
%%                                                  L <- all_possible_fbt(Left),
%%                                                  R <- all_possible_fbt(N - 1 - Left)].

%% Better Approach
%%
%% -spec all_possible_fbt(N :: integer()) -> [#tree_node{} | null].
%% all_possible_fbt(N) ->
%%     {Res, _} = build(N, #{}),
%%     Res.
%%
%% build(N, Memo) when N rem 2 =:= 0 -> {[], Memo};
%% build(1, Memo) -> {[#tree_node{val = 0}], Memo};
%% build(N, Memo) ->
%%     case maps:find(N, Memo) of
%%         {ok, V} -> {V, Memo};
%%         error ->
%%             {Res, Memo2} = lists:foldl(
%%                 fun(Left, {Acc, M}) ->
%%                     {Ls, M1} = build(Left, M),
%%                     {Rs, M2} = build(N - 1 - Left, M1),
%%                     {Acc ++ [#tree_node{val = 0, left = L, right = R} || L <- Ls, R <- Rs], M2}
%%                 end, {[], Memo}, lists:seq(1, N - 2, 2)),
%%             {Res, maps:put(N, Res, Memo2)}
%%     end.

-spec all_possible_fbt(N :: integer()) -> [#tree_node{} | null].
all_possible_fbt(N) when N rem 2 =:= 0 -> [];
all_possible_fbt(N) ->
    Dp = lists:foldl(
        fun(Size, D) ->
            Trees = [#tree_node{val = 0, left = L, right = R} || Left <- lists:seq(1, Size - 2, 2),
                                                                L <- maps:get(Left, D),
                                                                R <- maps:get(Size - 1 - Left, D)],
            maps:put(Size, Trees, D)
        end, #{1 => [#tree_node{val = 0}]}, lists:seq(3, N, 2)),
    maps:get(N, Dp).
