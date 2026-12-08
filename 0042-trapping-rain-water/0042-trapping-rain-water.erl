%% Brute Force
%%
%% -spec trap(Height :: [integer()]) -> integer().
%% trap(Height) ->
%%     N = length(Height),
%%     lists:sum([min(lists:max(lists:sublist(Height, I)),
%%                    lists:max(lists:nthtail(I - 1, Height))) - lists:nth(I, Height)
%%                || I <- lists:seq(1, N)]).

%% Better Approach
%%
%% -spec trap(Height :: [integer()]) -> integer().
%% trap(Height) ->
%%     Prefix = scan(Height),
%%     Suffix = lists:reverse(scan(lists:reverse(Height))),
%%     lists:sum([min(P, S) - H || {H, P, S} <- lists:zip3(Height, Prefix, Suffix)]).
%%
%% scan(List) ->
%%     {Result, _} = lists:mapfoldl(fun(X, Max) -> M = max(X, Max), {M, M} end, 0, List),
%%     Result.

-spec trap(Height :: [integer()]) -> integer().
trap(Height) ->
    H = list_to_tuple(Height),
    walk(H, 1, tuple_size(H), 0, 0, 0).

walk(_H, Left, Right, _LeftMax, _RightMax, Total) when Left >= Right -> Total;
walk(H, Left, Right, LeftMax, RightMax, Total) ->
    HL = element(Left, H),
    HR = element(Right, H),
    if
        HL =< HR ->
            if
                LeftMax > HL -> walk(H, Left + 1, Right, LeftMax, RightMax, Total + LeftMax - HL);
                true -> walk(H, Left + 1, Right, HL, RightMax, Total)
            end;
        true ->
            if
                RightMax > HR -> walk(H, Left, Right - 1, LeftMax, RightMax, Total + RightMax - HR);
                true -> walk(H, Left, Right - 1, LeftMax, HR, Total)
            end
    end.