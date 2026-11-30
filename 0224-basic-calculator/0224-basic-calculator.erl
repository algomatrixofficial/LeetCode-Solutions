%% Brute Force
%%
%% -spec calculate(S :: unicode:unicode_binary()) -> integer().
%% calculate(S) ->
%%     {Res, _} = parse(binary_to_list(S), 0, 1),
%%     Res.
%%
%% parse([], Res, _Sign) -> {Res, []};
%% parse([$) | Rest], Res, _Sign) -> {Res, Rest};
%% parse([$( | Rest], Res, Sign) ->
%%     {V, Rest2} = parse(Rest, 0, 1),
%%     parse(Rest2, Res + Sign * V, 1);
%% parse([$+ | Rest], Res, _Sign) -> parse(Rest, Res, 1);
%% parse([$- | Rest], Res, _Sign) -> parse(Rest, Res, -1);
%% parse([C | _] = Chars, Res, Sign) when C >= $0, C =< $9 ->
%%     {Digits, Rest} = lists:splitwith(fun(X) -> X >= $0 andalso X =< $9 end, Chars),
%%     parse(Rest, Res + Sign * list_to_integer(Digits), 1);
%% parse([_ | Rest], Res, Sign) -> parse(Rest, Res, Sign).

%% Better Approach
%%
%% -spec calculate(S :: unicode:unicode_binary()) -> integer().
%% calculate(S) -> go(binary_to_list(S), [1], 1, 0).
%%
%% go([], _Signs, _Sign, Res) -> Res;
%% go([$+ | Rest], [Top | _] = Signs, _Sign, Res) -> go(Rest, Signs, Top, Res);
%% go([$- | Rest], [Top | _] = Signs, _Sign, Res) -> go(Rest, Signs, -Top, Res);
%% go([$( | Rest], Signs, Sign, Res) -> go(Rest, [Sign | Signs], Sign, Res);
%% go([$) | Rest], [_ | Signs], Sign, Res) -> go(Rest, Signs, Sign, Res);
%% go([C | _] = Chars, Signs, Sign, Res) when C >= $0, C =< $9 ->
%%     {Digits, Rest} = lists:splitwith(fun(X) -> X >= $0 andalso X =< $9 end, Chars),
%%     go(Rest, Signs, Sign, Res + Sign * list_to_integer(Digits));
%% go([_ | Rest], Signs, Sign, Res) -> go(Rest, Signs, Sign, Res).

-spec calculate(S :: unicode:unicode_binary()) -> integer().
calculate(S) ->
    {Res, Sign, Num, _} = lists:foldl(fun step/2, {0, 1, 0, []}, binary_to_list(S)),
    Res + Sign * Num.

step(C, {Res, Sign, Num, St}) when C >= $0, C =< $9 -> {Res, Sign, Num * 10 + (C - $0), St};
step($+, {Res, Sign, Num, St}) -> {Res + Sign * Num, 1, 0, St};
step($-, {Res, Sign, Num, St}) -> {Res + Sign * Num, -1, 0, St};
step($(, {Res, Sign, _Num, St}) -> {0, 1, 0, [Sign, Res | St]};
step($), {Res, Sign, Num, [S1, R1 | St]}) -> {(Res + Sign * Num) * S1 + R1, 1, 0, St};
step(_, State) -> State.
