%% Brute Force
%%
%% -spec max_level(X :: integer(), FastRate :: integer(), SlowRate :: integer(), T :: integer()) -> integer().
%% max_level(X, FastRate, SlowRate, T) ->
%%     Cost = case X < 70 of true -> FastRate; false -> SlowRate end,
%%     case X < 100 andalso T >= Cost of
%%         true -> max_level(X + 1, FastRate, SlowRate, T - Cost);
%%         false -> X
%%     end.

-spec max_level(X :: integer(), FastRate :: integer(), SlowRate :: integer(), T :: integer()) -> integer().
max_level(X, FastRate, SlowRate, T) ->
    {Level, Time} = case X < 70 of
        true ->
            K = min(70 - X, T div FastRate),
            {X + K, T - K * FastRate};
        false -> {X, T}
    end,
    case Level >= 70 of
        true -> Level + min(100 - Level, Time div SlowRate);
        false -> Level
    end.
