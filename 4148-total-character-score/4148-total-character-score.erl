%% Brute Force
%%
%% -spec calculate_score(Word :: unicode:unicode_binary(), Chars :: unicode:unicode_binary(), Limits :: [integer()]) -> integer().
%% calculate_score(Word, Chars, Limits) ->
%%     W = binary_to_list(Word),
%%     lists:sum([begin
%%         {_, Got} = lists:foldl(fun(C, {Used, G}) ->
%%             case C =:= Ch andalso Used < Lim of
%%                 true -> {Used + 1, G + 1};
%%                 false -> {Used, G}
%%             end
%%         end, {0, 0}, W),
%%         Got
%%     end || {Ch, Lim} <- lists:zip(binary_to_list(Chars), Limits)]).

-spec calculate_score(Word :: unicode:unicode_binary(), Chars :: unicode:unicode_binary(), Limits :: [integer()]) -> integer().
calculate_score(Word, Chars, Limits) ->
    Cnt = lists:foldl(fun(C, M) -> maps:update_with(C, fun(V) -> V + 1 end, 1, M) end, #{}, binary_to_list(Word)),
    lists:sum([min(maps:get(Ch, Cnt, 0), Lim) || {Ch, Lim} <- lists:zip(binary_to_list(Chars), Limits)]).
