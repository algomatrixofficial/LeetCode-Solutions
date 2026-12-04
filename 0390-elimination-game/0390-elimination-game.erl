%% Brute Force
%%
%% -spec last_remaining(N :: integer()) -> integer().
%% last_remaining(N) -> go(lists:seq(1, N), true).
%%
%% go([X], _Left) -> X;
%% go(V, Left) ->
%%     Start = case Left orelse length(V) rem 2 =:= 1 of true -> 2; false -> 1 end,
%%     Next = [lists:nth(I, V) || I <- lists:seq(Start, length(V), 2)],
%%     go(Next, not Left).

%% Better Approach
%%
%% -spec last_remaining(N :: integer()) -> integer().
%% last_remaining(1) -> 1;
%% last_remaining(N) -> 2 * (N div 2 + 1 - last_remaining(N div 2)).

-spec last_remaining(N :: integer()) -> integer().
last_remaining(N) -> loop(1, 1, N, true).

loop(Head, _Step, 1, _Left) -> Head;
loop(Head, Step, Remaining, Left) ->
    NewHead = case Left orelse Remaining rem 2 =:= 1 of
        true -> Head + Step;
        false -> Head
    end,
    loop(NewHead, Step * 2, Remaining div 2, not Left).
