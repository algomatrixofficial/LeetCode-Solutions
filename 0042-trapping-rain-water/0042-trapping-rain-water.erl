%% Brute Force
%%
%% -spec trap(Height :: [integer()]) -> integer().
%% trap(Height) ->
%%     N = length(Height),
%%     lists:sum([min(lists:max(lists:sublist(Height, I)), lists:max(lists:nthtail(I - 1, Height))) - lists:nth(I, Height)
%%                || I <- lists:seq(1, N)]).

%% Better Approach
%%
%% -spec trap(Height :: [integer()]) -> integer().
%% trap(Height) ->
%%     PrefixMax = scan(Height),
%%     SuffixMax = lists:reverse(scan(lists:reverse(Height))),
%%     lists:sum([min(P, S) - H || {P, S, H} <- lists:zip3(PrefixMax, SuffixMax, Height)]).
%%
%% scan([H | T]) ->
%%     {L, _} = lists:mapfoldl(fun(X, M) -> M1 = max(M, X), {M1, M1} end, H, [H | T]),
%%     L.

-spec trap(Height :: [integer()]) -> integer().
trap(Height) ->
    T = list_to_tuple(Height),
    walk(T, 1, tuple_size(T), 0, 0, 0).

walk(_, Left, Right, _, _, Total) when Left >= Right -> Total;
walk(T, Left, Right, LM, RM, Total) ->
    HL = element(Left, T),
    HR = element(Right, T),
    if
        HL =< HR andalso LM > HL -> walk(T, Left + 1, Right, LM, RM, Total + LM - HL);
        HL =< HR -> walk(T, Left + 1, Right, HL, RM, Total);
        RM > HR -> walk(T, Left, Right - 1, LM, RM, Total + RM - HR);
        true -> walk(T, Left, Right - 1, LM, HR, Total)
    end.
