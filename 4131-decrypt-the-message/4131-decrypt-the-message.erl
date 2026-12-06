%% Brute Force
%%
%% -spec decrypt_message(S :: unicode:unicode_binary()) -> unicode:unicode_binary().
%% decrypt_message(S) ->
%%     Tokens = binary:split(S, <<" ">>, [global]),
%%     Words = [begin
%%                  [Letters, Key] = binary:split(T, <<"#">>),
%%                  K = binary_to_integer(Key) rem 26,
%%                  << <<(step_back(C, K))>> || <<C>> <= Letters >>
%%              end || T <- Tokens],
%%     iolist_to_binary(lists:join(<<" ">>, Words)).
%%
%% step_back(C, 0) -> C;
%% step_back($a, K) -> step_back($z, K - 1);
%% step_back(C, K) -> step_back(C - 1, K - 1).

%% Better Approach
%%
%% -spec decrypt_message(S :: unicode:unicode_binary()) -> unicode:unicode_binary().
%% decrypt_message(S) ->
%%     Tokens = binary:split(S, <<" ">>, [global]),
%%     Words = [begin
%%                  [Letters, Key] = binary:split(T, <<"#">>),
%%                  Shift = binary_to_integer(Key) rem 26,
%%                  << <<($a + (C - $a - Shift + 26) rem 26)>> || <<C>> <= Letters >>
%%              end || T <- Tokens],
%%     iolist_to_binary(lists:join(<<" ">>, Words)).

-spec decrypt_message(S :: unicode:unicode_binary()) -> unicode:unicode_binary().
decrypt_message(S) ->
    iolist_to_binary(lists:reverse(scan(S, [], []))).

scan(<<"#", Rest/binary>>, Letters, Acc) ->
    {Shift, Rest2} = read_key(Rest, 0),
    Word = [$a + (C - $a - Shift + 26) rem 26 || C <- lists:reverse(Letters)],
    Acc2 = case Acc of [] -> [Word]; _ -> [Word, $\s | Acc] end,
    case Rest2 of
        <<" ", Tail/binary>> -> scan(Tail, [], Acc2);
        _ -> Acc2
    end;
scan(<<C, Rest/binary>>, Letters, Acc) ->
    scan(Rest, [C | Letters], Acc).

read_key(<<D, Rest/binary>>, K) when D >= $0, D =< $9 -> read_key(Rest, (K * 10 + D - $0) rem 26);
read_key(Rest, K) -> {K, Rest}.
