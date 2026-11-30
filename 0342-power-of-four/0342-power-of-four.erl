%% Brute Force
%%
%% -spec is_power_of_four(N :: integer()) -> boolean().
%% is_power_of_four(N) when N =< 0 -> false;
%% is_power_of_four(N) -> strip(N) =:= 1.
%%
%% strip(N) when N rem 4 =:= 0 -> strip(N div 4);
%% strip(N) -> N.

%% Better Approach
%%
%% -spec is_power_of_four(N :: integer()) -> boolean().
%% is_power_of_four(N) when N =< 0 -> false;
%% is_power_of_four(1) -> true;
%% is_power_of_four(N) -> N rem 4 =:= 0 andalso is_power_of_four(N div 4).

-spec is_power_of_four(N :: integer()) -> boolean().
is_power_of_four(N) -> N > 0 andalso (N band (N - 1)) =:= 0 andalso (N band 16#55555555) =/= 0.
