%% Brute Force
%%
%% -spec decode_string(S :: unicode:unicode_binary()) -> unicode:unicode_binary().
%% decode_string(S) ->
%%     case re:run(S, "(\\d+)\\[([a-z]*)\\]", [{capture, all, index}]) of
%%         nomatch -> S;
%%         {match, [{Start, Len}, {KS, KL}, {IS, IL}]} ->
%%             K = binary_to_integer(binary:part(S, KS, KL)),
%%             Inner = binary:part(S, IS, IL),
%%             Prefix = binary:part(S, 0, Start),
%%             Suffix = binary:part(S, Start + Len, byte_size(S) - Start - Len),
%%             decode_string(iolist_to_binary([Prefix, binary:copy(Inner, K), Suffix]))
%%     end.

%% Better Approach
%%
%% -spec decode_string(S :: unicode:unicode_binary()) -> unicode:unicode_binary().
%% decode_string(S) ->
%%     {Res, _} = decode(binary_to_list(S), []),
%%     list_to_binary(lists:reverse(Res)).
%%
%% decode([], Acc) -> {Acc, []};
%% decode([$] | Rest], Acc) -> {Acc, Rest};
%% decode([C | _] = Chars, Acc) when C >= $0, C =< $9 ->
%%     {Digits, [$[ | Rest]} = lists:splitwith(fun(X) -> X >= $0 andalso X =< $9 end, Chars),
%%     K = list_to_integer(Digits),
%%     {Inner, Rest2} = decode(Rest, []),
%%     Piece = lists:append(lists:duplicate(K, Inner)),
%%     decode(Rest2, Piece ++ Acc);
%% decode([C | Rest], Acc) -> decode(Rest, [C | Acc]).

-spec decode_string(S :: unicode:unicode_binary()) -> unicode:unicode_binary().
decode_string(S) ->
    {Cur, _, _} = lists:foldl(fun step/2, {<<>>, 0, []}, binary_to_list(S)),
    Cur.

step(C, {Cur, K, Stack}) when C >= $0, C =< $9 -> {Cur, K * 10 + (C - $0), Stack};
step($[, {Cur, K, Stack}) -> {<<>>, 0, [{Cur, K} | Stack]};
step($], {Cur, _K, [{Prev, Times} | Rest]}) -> {<<Prev/binary, (binary:copy(Cur, Times))/binary>>, 0, Rest};
step(C, {Cur, K, Stack}) -> {<<Cur/binary, C>>, K, Stack}.
