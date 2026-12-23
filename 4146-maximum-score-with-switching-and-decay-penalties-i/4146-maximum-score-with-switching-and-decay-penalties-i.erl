%% Brute Force
%%
%% -spec max_score(Events :: [[integer()]], TransitionCost :: [[integer()]], Decay :: [integer()]) -> integer().
%% max_score(Events, TransitionCost, Decay) ->
%%     Ev = list_to_tuple([list_to_tuple(E) || E <- Events]),
%%     Tc = list_to_tuple([list_to_tuple(T) || T <- TransitionCost]),
%%     Dc = list_to_tuple(Decay),
%%     lists:max([element(S + 1, element(1, Ev)) + go(Ev, Tc, Dc, 2, S, 1) || S <- [0, 1, 2]]).
%%
%% go(Ev, _Tc, _Dc, I, _S, _Run) when I > tuple_size(Ev) -> 0;
%% go(Ev, Tc, Dc, I, S, Run) ->
%%     lists:max([begin
%%         {Pen, Next} = case C =:= S of
%%             true -> {element(C + 1, Dc) * Run, Run + 1};
%%             false -> {element(C + 1, element(S + 1, Tc)), 1}
%%         end,
%%         element(C + 1, element(I, Ev)) - Pen + go(Ev, Tc, Dc, I + 1, C, Next)
%%     end || C <- [0, 1, 2]]).

-spec max_score(Events :: [[integer()]], TransitionCost :: [[integer()]], Decay :: [integer()]) -> integer().
max_score([First | Rest], TransitionCost, Decay) ->
    Tc = list_to_tuple([list_to_tuple(T) || T <- TransitionCost]),
    Dc = list_to_tuple(Decay),
    Start = list_to_tuple([[V] || V <- First]),
    Final = lists:foldl(fun(Ev, Rows) ->
        EvT = list_to_tuple(Ev),
        Mx = list_to_tuple([lists:max(R) || R <- tuple_to_list(Rows)]),
        list_to_tuple([begin
            E = element(S + 1, EvT),
            D = element(S + 1, Dc),
            Row = element(S + 1, Rows),
            Stay = [V - D * K + E || {V, K} <- lists:zip(Row, lists:seq(1, length(Row)))],
            Sw = lists:max([element(P + 1, Mx) - element(S + 1, element(P + 1, Tc)) || P <- [0, 1, 2], P =/= S]),
            [Sw + E | Stay]
        end || S <- [0, 1, 2]])
    end, Start, Rest),
    lists:max([lists:max(R) || R <- tuple_to_list(Final)]).
