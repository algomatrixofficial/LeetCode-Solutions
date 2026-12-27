%% Brute Force
%%
%% -spec is_valid(S :: unicode:unicode_binary()) -> boolean().
%% is_valid(S) -> reduce(binary_to_list(S)).
%%
%% reduce(Chars) ->
%%     case remove_pair(Chars, []) of
%%         {found, Rest} -> reduce(Rest);
%%         none -> Chars =:= []
%%     end.
%%
%% remove_pair([$(, $) | Rest], Acc) -> {found, lists:reverse(Acc, Rest)};
%% remove_pair([$[, $] | Rest], Acc) -> {found, lists:reverse(Acc, Rest)};
%% remove_pair([${, $} | Rest], Acc) -> {found, lists:reverse(Acc, Rest)};
%% remove_pair([A | Rest], Acc) -> remove_pair(Rest, [A | Acc]);
%% remove_pair([], _) -> none.

%% Better Approach
%%
%% -spec is_valid(S :: unicode:unicode_binary()) -> boolean().
%% is_valid(S) -> check(binary_to_list(S), []).
%%
%% check([], Stack) -> Stack =:= [];
%% check([V | Rest], Stack) when V =:= $(; V =:= $[; V =:= ${ -> check(Rest, [V | Stack]);
%% check([_ | _], []) -> false;
%% check([V | Rest], [Open | Stack]) ->
%%     case lists:member([Open, V], ["()", "[]", "{}"]) of
%%         true -> check(Rest, Stack);
%%         false -> false
%%     end.

-spec is_valid(S :: unicode:unicode_binary()) -> boolean().
is_valid(S) when byte_size(S) rem 2 =:= 1 -> false;
is_valid(S) -> check(binary_to_list(S), []).

check([], Stack) -> Stack =:= [];
check([$( | Rest], Stack) -> check(Rest, [$) | Stack]);
check([$[ | Rest], Stack) -> check(Rest, [$] | Stack]);
check([${ | Rest], Stack) -> check(Rest, [$} | Stack]);
check([V | Rest], [V | Stack]) -> check(Rest, Stack);
check(_, _) -> false.
