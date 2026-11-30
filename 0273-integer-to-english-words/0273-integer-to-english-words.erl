%% Brute Force
%%
%% -spec number_to_words(Num :: integer()) -> unicode:unicode_binary().
%% number_to_words(0) -> <<"Zero">>;
%% number_to_words(Num) -> list_to_binary(go(Num)).
%%
%% go(N) ->
%%     Units = lists:zip([1000000000, 1000000, 1000, 100, 90, 80, 70, 60, 50, 40, 30, 20, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1],
%%                       ["Billion", "Million", "Thousand", "Hundred", "Ninety", "Eighty", "Seventy", "Sixty", "Fifty", "Forty", "Thirty", "Twenty", "Nineteen", "Eighteen", "Seventeen", "Sixteen", "Fifteen", "Fourteen", "Thirteen", "Twelve", "Eleven", "Ten", "Nine", "Eight", "Seven", "Six", "Five", "Four", "Three", "Two", "One"]),
%%     {V, W} = hd([P || {X, _} = P <- Units, N >= X]),
%%     Head = case V >= 100 of true -> go(N div V) ++ " "; false -> "" end,
%%     Tail = case N rem V of 0 -> ""; R -> " " ++ go(R) end,
%%     Head ++ W ++ Tail.

%% Better Approach
%%
%% -spec number_to_words(Num :: integer()) -> unicode:unicode_binary().
%% number_to_words(0) -> <<"Zero">>;
%% number_to_words(Num) -> list_to_binary(helper(Num)).
%%
%% below20(N) -> lists:nth(N + 1, ["", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"]).
%% tens(N) -> lists:nth(N + 1, ["", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"]).
%%
%% helper(0) -> "";
%% helper(N) when N < 20 -> below20(N);
%% helper(N) when N < 100 -> join(tens(N div 10), helper(N rem 10));
%% helper(N) when N < 1000 -> join(below20(N div 100) ++ " Hundred", helper(N rem 100));
%% helper(N) when N < 1000000 -> join(helper(N div 1000) ++ " Thousand", helper(N rem 1000));
%% helper(N) when N < 1000000000 -> join(helper(N div 1000000) ++ " Million", helper(N rem 1000000));
%% helper(N) -> join(helper(N div 1000000000) ++ " Billion", helper(N rem 1000000000)).
%%
%% join(A, "") -> A;
%% join(A, B) -> A ++ " " ++ B.

-spec number_to_words(Num :: integer()) -> unicode:unicode_binary().
number_to_words(0) -> <<"Zero">>;
number_to_words(Num) -> list_to_binary(lists:join(" ", build(Num, 0, []))).

build(0, _Idx, Parts) -> Parts;
build(N, Idx, Parts) ->
    Chunk = N rem 1000,
    NewParts = case Chunk of
        0 -> Parts;
        _ -> [chunk_words(Chunk, Idx) | Parts]
    end,
    build(N div 1000, Idx + 1, NewParts).

chunk_words(Chunk, Idx) ->
    Below20 = {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"},
    Tens = {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"},
    Scales = {"", "Thousand", "Million", "Billion"},
    R = Chunk rem 100,
    Hundred = case Chunk >= 100 of
        true -> [element(Chunk div 100 + 1, Below20), "Hundred"];
        false -> []
    end,
    Rest = if
        R >= 20, R rem 10 =/= 0 -> [element(R div 10 + 1, Tens), element(R rem 10 + 1, Below20)];
        R >= 20 -> [element(R div 10 + 1, Tens)];
        R > 0 -> [element(R + 1, Below20)];
        true -> []
    end,
    Scale = case Idx > 0 of
        true -> [element(Idx + 1, Scales)];
        false -> []
    end,
    lists:flatten(lists:join(" ", Hundred ++ Rest ++ Scale)).
