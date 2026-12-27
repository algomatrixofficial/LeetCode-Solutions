%% Brute Force
%%
%% -spec length_of_longest_substring(S :: unicode:unicode_binary()) -> integer().
%% length_of_longest_substring(S) -> brute(binary_to_list(S), 0).
%%
%% brute([], Longest) -> Longest;
%% brute([_ | Rest] = L, Longest) -> brute(Rest, max(Longest, run(L, #{}))).
%%
%% run([], Seen) -> maps:size(Seen);
%% run([C | Rest], Seen) ->
%%     case maps:is_key(C, Seen) of
%%         true -> maps:size(Seen);
%%         false -> run(Rest, Seen#{C => true})
%%     end.

%% Better Approach
%%
%% -spec length_of_longest_substring(S :: unicode:unicode_binary()) -> integer().
%% length_of_longest_substring(S) ->
%%     T = list_to_tuple(binary_to_list(S)),
%%     walk(T, 1, 1, #{}, 0).
%%
%% walk(T, Right, _, _, Longest) when Right > tuple_size(T) -> Longest;
%% walk(T, Right, Left, Seen, Longest) ->
%%     C = element(Right, T),
%%     {Seen1, Left1} = shrink(T, C, Seen, Left),
%%     walk(T, Right + 1, Left1, Seen1#{C => true}, max(Longest, Right - Left1 + 1)).
%%
%% shrink(T, C, Seen, Left) ->
%%     case maps:is_key(C, Seen) of
%%         true -> shrink(T, C, maps:remove(element(Left, T), Seen), Left + 1);
%%         false -> {Seen, Left}
%%     end.

-spec length_of_longest_substring(S :: unicode:unicode_binary()) -> integer().
length_of_longest_substring(S) ->
    {_, _, _, Longest} = lists:foldl(fun(C, {Last, Left, Right, Best}) ->
        Prev = maps:get(C, Last, -1),
        Left1 = case Prev >= Left of true -> Prev + 1; false -> Left end,
        {Last#{C => Right}, Left1, Right + 1, max(Best, Right - Left1 + 1)}
    end, {#{}, 0, 0, 0}, binary_to_list(S)),
    Longest.
