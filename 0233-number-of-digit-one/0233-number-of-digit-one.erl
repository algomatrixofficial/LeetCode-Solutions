%% Brute Force
%%
%% -spec count_digit_one(N :: integer()) -> integer().
%% count_digit_one(N) ->
%%     lists:sum([length([C || C <- integer_to_list(I), C =:= $1]) || I <- lists:seq(1, N)]).

%% Better Approach
%%
%% -spec count_digit_one(N :: integer()) -> integer().
%% count_digit_one(N) when N =< 0 -> 0;
%% count_digit_one(N) when N < 10 -> 1;
%% count_digit_one(N) ->
%%     P = pow10(length(integer_to_list(N)) - 1),
%%     First = N div P,
%%     Rest = N rem P,
%%     Lead = case First of 1 -> Rest + 1; _ -> P end,
%%     Lead + First * count_digit_one(P - 1) + count_digit_one(Rest).
%%
%% pow10(0) -> 1;
%% pow10(K) -> 10 * pow10(K - 1).

-spec count_digit_one(N :: integer()) -> integer().
count_digit_one(N) -> loop(N, 1, 0).

loop(N, M, Acc) when M > N -> Acc;
loop(N, M, Acc) ->
    A = N div M,
    B = N rem M,
    Extra = case A rem 10 of 1 -> B + 1; _ -> 0 end,
    loop(N, M * 10, Acc + ((A + 8) div 10) * M + Extra).
