%% Brute Force
%%
%% -spec is_match(S :: unicode:unicode_binary(), P :: unicode:unicode_binary()) -> boolean().
%% is_match(S, P) -> go(binary_to_list(S), binary_to_list(P)).
%%
%% go(S, []) -> S =:= [];
%% go(S, [$* | Rest] = P) -> go(S, Rest) orelse (S =/= [] andalso go(tl(S), P));
%% go([], _) -> false;
%% go([A | S], [C | P]) -> (C =:= $? orelse C =:= A) andalso go(S, P).

%% Better Approach
%%
%% -spec is_match(S :: unicode:unicode_binary(), P :: unicode:unicode_binary()) -> boolean().
%% is_match(S, P) ->
%%     PL = binary_to_list(P),
%%     Row0 = lists:foldl(fun(C, [Prev | _] = Acc) -> [Prev andalso C =:= $* | Acc] end, [true], PL),
%%     First = lists:reverse(Row0),
%%     Last = lists:foldl(fun(Ch, Prev) ->
%%         {Row, _} = lists:foldl(fun({C, Diag, Up}, {Acc, Left}) ->
%%             V = case C of
%%                 $* -> Left orelse Up;
%%                 _ -> Diag andalso (C =:= $? orelse C =:= Ch)
%%             end,
%%             {[V | Acc], V}
%%         end, {[false], false}, lists:zip3(PL, lists:droplast(Prev), tl(Prev))),
%%         lists:reverse(Row)
%%     end, First, binary_to_list(S)),
%%     lists:last(Last).

-spec is_match(S :: unicode:unicode_binary(), P :: unicode:unicode_binary()) -> boolean().
is_match(S, P) -> loop(S, P, 0, 0, -1, 0).

loop(S, P, I, J, Star, Mark) ->
    M = byte_size(S),
    N = byte_size(P),
    PC = case J < N of true -> binary:at(P, J); false -> none end,
    SC = case I < M of true -> binary:at(S, I); false -> none end,
    if
        I =:= M -> skip(P, J, N);
        PC =:= $?; PC =:= SC -> loop(S, P, I + 1, J + 1, Star, Mark);
        PC =:= $* -> loop(S, P, I, J + 1, J, I);
        Star =/= -1 -> loop(S, P, Mark + 1, Star + 1, Star, Mark + 1);
        true -> false
    end.

skip(P, J, N) when J < N ->
    case binary:at(P, J) of
        $* -> skip(P, J + 1, N);
        _ -> false
    end;
skip(_, J, N) -> J =:= N.
