%% Brute Force
%%
%% -spec is_power_of_two(N :: integer()) -> boolean().
%% is_power_of_two(N) when N =< 0 -> false;
%% is_power_of_two(N) -> strip(N) =:= 1.
%%
%% strip(N) when N rem 2 =:= 0 -> strip(N div 2);
%% strip(N) -> N.

%% Better Approach
%%
%% -spec is_power_of_two(N :: integer()) -> boolean().
%% is_power_of_two(N) when N =< 0 -> false;
%% is_power_of_two(1) -> true;
%% is_power_of_two(N) -> N rem 2 =:= 0 andalso is_power_of_two(N div 2).

-spec is_power_of_two(N :: integer()) -> boolean().
is_power_of_two(N) -> N > 0 andalso (N band (N - 1)) =:= 0.
