%% Brute Force
%%
%% -spec find_kth_bit(N :: integer(), K :: integer()) -> char().
%% find_kth_bit(N, K) ->
%%     S = lists:foldl(fun(_, Acc) ->
%%                         Inv = [case C of $0 -> $1; _ -> $0 end || C <- lists:reverse(Acc)],
%%                         Acc ++ [$1] ++ Inv
%%                     end, "0", lists:seq(2, N)),
%%     lists:nth(K, S).

%% Better Approach
%%
%% -spec find_kth_bit(N :: integer(), K :: integer()) -> char().
%% find_kth_bit(1, _) -> $0;
%% find_kth_bit(N, K) ->
%%     Mid = 1 bsl (N - 1),
%%     if
%%         K =:= Mid -> $1;
%%         K < Mid -> find_kth_bit(N - 1, K);
%%         true ->
%%             case find_kth_bit(N - 1, 2 * Mid - K) of
%%                 $0 -> $1;
%%                 _ -> $0
%%             end
%%     end.

-spec find_kth_bit(N :: integer(), K :: integer()) -> char().
find_kth_bit(_N, K) when K band 1 =:= 1 ->
    $0 + ((K bsr 1) band 1);
find_kth_bit(_N, K) ->
    Odd = K div (K band -K),
    $0 + (1 - ((Odd bsr 1) band 1)).
