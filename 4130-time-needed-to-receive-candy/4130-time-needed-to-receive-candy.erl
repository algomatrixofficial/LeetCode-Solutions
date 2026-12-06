%% Brute Force
%%
%% -spec candy_distribution(NumAdults :: integer(), NumChildren :: integer()) -> integer().
%% candy_distribution(NumAdults, NumChildren) ->
%%     Adults = lists:duplicate(NumAdults, 0),
%%     Children = lists:duplicate(NumChildren, 0) ++ [1],
%%     serve(Adults, Children, 0).
%%
%% serve(Adults, Children, T) ->
%%     ForAdults = case length(Children) < 8 of true -> 4 + 8 - length(Children); false -> 4 end,
%%     ForKids = case length(Adults) < ForAdults of true -> 8 + ForAdults - length(Adults); false -> 8 end,
%%     {Served, Rest} = lists:split(min(ForKids, length(Children)), Children),
%%     case lists:member(1, Served) of
%%         true -> T;
%%         false -> serve(lists:nthtail(min(ForAdults, length(Adults)), Adults), Rest, T + 5)
%%     end.

%% Better Approach
%%
%% -spec candy_distribution(NumAdults :: integer(), NumChildren :: integer()) -> integer().
%% candy_distribution(NumAdults, NumChildren) ->
%%     step(NumAdults, NumChildren + 1, 0).
%%
%% step(Adults, Kids, T) ->
%%     KidsGet = min(Kids, 8 + max(0, 4 - Adults)),
%%     AdultsGet = min(Adults, 4 + max(0, 8 - Kids)),
%%     case KidsGet >= Kids of
%%         true -> T;
%%         false -> step(Adults - AdultsGet, Kids - KidsGet, T + 5)
%%     end.

-spec candy_distribution(NumAdults :: integer(), NumChildren :: integer()) -> integer().
candy_distribution(NumAdults, NumChildren) ->
    Kids = NumChildren + 1,
    Bags = min((Kids + 7) div 8, (Kids + NumAdults + 11) div 12),
    5 * (Bags - 1).
