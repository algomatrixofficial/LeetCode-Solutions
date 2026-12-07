%% Brute Force
%%
%% -spec sort_array(Nums :: [integer()], Pre :: [integer()], Cost :: [integer()]) -> integer().
%% sort_array(Nums, Pre, Cost) ->
%%     States = explore([Nums], #{Nums => true}, Pre),
%%     Goal = lists:sort(Nums),
%%     case maps:is_key(Goal, States) of
%%         false -> -1;
%%         true ->
%%             Dist0 = maps:map(fun(_, _) -> infinity end, States),
%%             Dist = relax(Dist0#{Nums => 0}, maps:keys(States), lists:zip(Pre, Cost)),
%%             maps:get(Goal, Dist)
%%     end.
%%
%% flip(S, P) ->
%%     {Head, Tail} = lists:split(P, S),
%%     lists:reverse(Head) ++ Tail.
%%
%% explore([], Seen, _Pre) -> Seen;
%% explore([S | Rest], Seen, Pre) ->
%%     New = lists:usort([T || T <- [flip(S, P) || P <- Pre], not maps:is_key(T, Seen)]),
%%     explore(Rest ++ New, lists:foldl(fun(T, Acc) -> Acc#{T => true} end, Seen, New), Pre).
%%
%% relax(Dist, States, Edges) ->
%%     {Dist2, Changed} = lists:foldl(
%%         fun(S, {DD, Ch}) ->
%%             case maps:get(S, DD) of
%%                 infinity -> {DD, Ch};
%%                 D ->
%%                     lists:foldl(fun({P, C}, {D2, Ch2}) ->
%%                                     T = flip(S, P),
%%                                     case maps:get(T, D2) of
%%                                         Old when Old =:= infinity; D + C < Old -> {D2#{T => D + C}, true};
%%                                         _ -> {D2, Ch2}
%%                                     end
%%                                 end, {DD, Ch}, Edges)
%%             end
%%         end, {Dist, false}, States),
%%     case Changed of
%%         true -> relax(Dist2, States, Edges);
%%         false -> Dist2
%%     end.

%% Better Approach
%%
%% -spec sort_array(Nums :: [integer()], Pre :: [integer()], Cost :: [integer()]) -> integer().
%% sort_array(Nums, Pre, Cost) ->
%%     dijkstra(gb_sets:singleton({0, Nums}), #{Nums => 0}, lists:zip(Pre, Cost), lists:sort(Nums)).
%%
%% dijkstra(PQ, Dist, Edges, Goal) ->
%%     case gb_sets:is_empty(PQ) of
%%         true -> -1;
%%         false ->
%%             {{D, S}, PQ2} = gb_sets:take_smallest(PQ),
%%             if
%%                 S =:= Goal -> D;
%%                 D > map_get(S, Dist) -> dijkstra(PQ2, Dist, Edges, Goal);
%%                 true ->
%%                     {PQ3, Dist3} = lists:foldl(
%%                         fun({P, C}, {Q, DD}) ->
%%                             {Head, Tail} = lists:split(P, S),
%%                             T = lists:reverse(Head) ++ Tail,
%%                             ND = D + C,
%%                             case maps:find(T, DD) of
%%                                 {ok, Old} when Old =< ND -> {Q, DD};
%%                                 _ -> {gb_sets:add({ND, T}, Q), DD#{T => ND}}
%%                             end
%%                         end, {PQ2, Dist}, Edges),
%%                     dijkstra(PQ3, Dist3, Edges, Goal)
%%             end
%%     end.

-spec sort_array(Nums :: [integer()], Pre :: [integer()], Cost :: [integer()]) -> integer().
sort_array(Nums, Pre, Cost) ->
    Indexed = lists:zip(Nums, lists:seq(0, length(Nums) - 1)),
    Start = lists:foldl(fun({V, I}, Acc) -> Acc bor (V bsl (3 * I)) end, 0, Indexed),
    Goal = lists:foldl(fun({_, I}, Acc) -> Acc bor (I bsl (3 * I)) end, 0, Indexed),
    dijkstra(gb_sets:singleton({0, Start}), #{Start => 0}, lists:zip(Pre, Cost), Goal).

flip(S, P) ->
    Low = S band ((1 bsl (3 * P)) - 1),
    lists:foldl(fun(I, Res) -> Res bor (((Low bsr (3 * I)) band 7) bsl (3 * (P - 1 - I))) end,
                S bxor Low, lists:seq(0, P - 1)).

dijkstra(PQ, Dist, Edges, Goal) ->
    case gb_sets:is_empty(PQ) of
        true -> -1;
        false ->
            {{D, S}, PQ2} = gb_sets:take_smallest(PQ),
            if
                S =:= Goal -> D;
                D > map_get(S, Dist) -> dijkstra(PQ2, Dist, Edges, Goal);
                true ->
                    {PQ3, Dist3} = lists:foldl(
                        fun({P, C}, {Q, DD}) ->
                            T = flip(S, P),
                            ND = D + C,
                            case maps:find(T, DD) of
                                {ok, Old} when Old =< ND -> {Q, DD};
                                _ -> {gb_sets:add({ND, T}, Q), DD#{T => ND}}
                            end
                        end, {PQ2, Dist}, Edges),
                    dijkstra(PQ3, Dist3, Edges, Goal)
            end
    end.
