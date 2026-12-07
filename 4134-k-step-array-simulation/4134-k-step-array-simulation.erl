%% Brute Force
%%
%% -spec simulate_array(Nums :: [integer()], K :: integer()) -> [integer()].
%% simulate_array(Nums, 0) -> Nums;
%% simulate_array(Nums, K) ->
%%     T = list_to_tuple(Nums),
%%     N = tuple_size(T),
%%     Updated = [element(I, T)
%%                + (case I > 1 andalso element(I, T) > element(I - 1, T) of true -> 1; false -> 0 end)
%%                - (case I < N andalso element(I, T) =< element(I + 1, T) of true -> 1; false -> 0 end)
%%                || I <- lists:seq(1, N)],
%%     simulate_array(Updated, K - 1).

%% Better Approach
%%
%% -spec simulate_array(Nums :: [integer()], K :: integer()) -> [integer()].
%% simulate_array(Nums, 0) -> Nums;
%% simulate_array(Nums, K) -> simulate_array(step(none, Nums), K - 1).
%%
%% step(_Prev, []) -> [];
%% step(Prev, [Cur | Rest]) ->
%%     Up = case Prev =/= none andalso Cur > Prev of true -> 1; false -> 0 end,
%%     Down = case Rest of
%%                [Next | _] when Cur =< Next -> 1;
%%                _ -> 0
%%            end,
%%     [Cur + Up - Down | step(Cur, Rest)].

-spec simulate_array(Nums :: [integer()], K :: integer()) -> [integer()].
simulate_array(Nums, 0) -> Nums;
simulate_array([First | _] = Nums, K) ->
    simulate_array(step(First, Nums, []), K - 1).

step(_Prev, [], Acc) -> lists:reverse(Acc);
step(Prev, [Cur | Rest], Acc) ->
    Up = if Cur > Prev -> 1; true -> 0 end,
    Down = case Rest of
               [Next | _] when Cur =< Next -> 1;
               _ -> 0
           end,
    step(Cur, Rest, [Cur + Up - Down | Acc]).
