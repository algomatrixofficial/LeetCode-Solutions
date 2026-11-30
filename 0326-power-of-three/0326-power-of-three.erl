%% Brute Force
%%
%% -spec is_power_of_three(N :: integer()) -> boolean().
%% is_power_of_three(N) when N =< 0 -> false;
%% is_power_of_three(N) -> strip(N) =:= 1.
%%
%% strip(N) when N rem 3 =:= 0 -> strip(N div 3);
%% strip(N) -> N.

%% Better Approach
%%
%% -spec is_power_of_three(N :: integer()) -> boolean().
%% is_power_of_three(N) when N =< 0 -> false;
%% is_power_of_three(1) -> true;
%% is_power_of_three(N) -> N rem 3 =:= 0 andalso is_power_of_three(N div 3).

-spec is_power_of_three(N :: integer()) -> boolean().
is_power_of_three(N) -> N > 0 andalso 1162261467 rem N =:= 0.
