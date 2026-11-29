%% Brute Force
%%
%% -spec is_match(S :: unicode:unicode_binary(), P :: unicode:unicode_binary()) -> boolean().
%% is_match(S, P) -> go(binary_to_list(S), binary_to_list(P)).
%%
%% go(S, []) -> S =:= [];
%% go(S, [C, $* | Rest] = P) ->
%%     go(S, Rest) orelse (S =/= [] andalso (hd(S) =:= C orelse C =:= $.) andalso go(tl(S), P));
%% go([], _) -> false;
%% go([A | S], [C | P]) -> (A =:= C orelse C =:= $.) andalso go(S, P).

%% Better Approach
%%
%% -spec is_match(S :: unicode:unicode_binary(), P :: unicode:unicode_binary()) -> boolean().
%% is_match(S, P) ->
%%     {Ans, _} = go(S, P, 0, 0, #{}),
%%     Ans.
%%
%% go(S, P, I, J, Memo) ->
%%     case maps:find({I, J}, Memo) of
%%         {ok, V} -> {V, Memo};
%%         error ->
%%             M = byte_size(S),
%%             N = byte_size(P),
%%             {Ans, Memo2} =
%%                 if J =:= N -> {I =:= M, Memo};
%%                    true ->
%%                        First = I < M andalso (binary:at(P, J) =:= binary:at(S, I) orelse binary:at(P, J) =:= $.),
%%                        case J + 1 < N andalso binary:at(P, J + 1) =:= $* of
%%                            true ->
%%                                case go(S, P, I, J + 2, Memo) of
%%                                    {true, Mm} -> {true, Mm};
%%                                    {false, Mm} when First -> go(S, P, I + 1, J, Mm);
%%                                    {false, Mm} -> {false, Mm}
%%                                end;
%%                            false when First -> go(S, P, I + 1, J + 1, Memo);
%%                            false -> {false, Memo}
%%                        end
%%                 end,
%%             {Ans, maps:put({I, J}, Ans, Memo2)}
%%     end.

-spec is_match(S :: unicode:unicode_binary(), P :: unicode:unicode_binary()) -> boolean().
is_match(S, P) ->
    M = byte_size(S),
    N = byte_size(P),
    Get = fun(Dp, I, J) ->
        if J >= N -> I =:= M andalso J =:= N;
           I > M -> false;
           true -> maps:get({I, J}, Dp, false)
        end
    end,
    Dp = lists:foldl(fun(I, Acc) ->
        lists:foldl(fun(J, A) ->
            First = I < M andalso (binary:at(P, J) =:= binary:at(S, I) orelse binary:at(P, J) =:= $.),
            V = case J + 1 < N andalso binary:at(P, J + 1) =:= $* of
                true -> Get(A, I, J + 2) orelse (First andalso Get(A, I + 1, J));
                false -> First andalso Get(A, I + 1, J + 1)
            end,
            maps:put({I, J}, V, A)
        end, Acc, lists:seq(N - 1, 0, -1))
    end, #{}, lists:seq(M, 0, -1)),
    Get(Dp, 0, 0).
