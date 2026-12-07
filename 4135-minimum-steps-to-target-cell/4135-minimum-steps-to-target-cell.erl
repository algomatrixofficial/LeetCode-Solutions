%% Brute Force
%%
%% -spec min_steps_to_target(Grid :: [[integer()]], Target :: [integer()]) -> integer().
%% min_steps_to_target(Grid, [TR, TC]) ->
%%     G = list_to_tuple([list_to_tuple(Row) || Row <- Grid]),
%%     M = tuple_size(G),
%%     N = tuple_size(element(1, G)),
%%     Results = [bfs(queue:from_list([R * N + C]), #{R * N + C => 1}, G, M, N, TR * N + TC)
%%                || R <- lists:seq(0, M - 1), C <- lists:seq(0, N - 1), is_entrance(cell(G, R, C), R, C, M, N)],
%%     case [X || X <- Results, X =/= -1] of
%%         [] -> -1;
%%         Found -> lists:min(Found)
%%     end.
%%
%% cell(G, R, C) -> element(C + 1, element(R + 1, G)).
%%
%% is_entrance(V, R, C, M, N) ->
%%     (R =:= 0 andalso V band 1 =/= 0) orelse (C =:= N - 1 andalso V band 2 =/= 0)
%%         orelse (R =:= M - 1 andalso V band 4 =/= 0) orelse (C =:= 0 andalso V band 8 =/= 0).
%%
%% bfs(Q, Dist, G, M, N, Goal) ->
%%     case queue:out(Q) of
%%         {empty, _} -> -1;
%%         {{value, Cur}, Q2} ->
%%             D = maps:get(Cur, Dist),
%%             case Cur =:= Goal of
%%                 true -> D;
%%                 false ->
%%                     R = Cur div N,
%%                     C = Cur rem N,
%%                     V = cell(G, R, C),
%%                     {Q3, Dist3} = lists:foldl(
%%                         fun({K, DR, DC}, {QQ, DD}) ->
%%                             NR = R + DR,
%%                             NC = C + DC,
%%                             case (V bsr K) band 1 =:= 1 andalso NR >= 0 andalso NR < M andalso NC >= 0
%%                                  andalso NC < N andalso not maps:is_key(NR * N + NC, DD) of
%%                                 true -> {queue:in(NR * N + NC, QQ), DD#{NR * N + NC => D + 1}};
%%                                 false -> {QQ, DD}
%%                             end
%%                         end, {Q2, Dist}, [{0, -1, 0}, {1, 0, 1}, {2, 1, 0}, {3, 0, -1}]),
%%                     bfs(Q3, Dist3, G, M, N, Goal)
%%             end
%%     end.

%% Better Approach
%%
%% -spec min_steps_to_target(Grid :: [[integer()]], Target :: [integer()]) -> integer().
%% min_steps_to_target(Grid, [TR, TC]) ->
%%     G = list_to_tuple([list_to_tuple(Row) || Row <- Grid]),
%%     M = tuple_size(G),
%%     N = tuple_size(element(1, G)),
%%     Start = TR * N + TC,
%%     Dist = flood(queue:from_list([Start]), array:set(Start, 0, array:new(M * N, {default, -1})), G, M, N),
%%     Found = [array:get(R * N + C, Dist) + 1 || R <- lists:seq(0, M - 1), C <- lists:seq(0, N - 1),
%%                                                is_entrance(cell(G, R, C), R, C, M, N),
%%                                                array:get(R * N + C, Dist) =/= -1],
%%     case Found of
%%         [] -> -1;
%%         _ -> lists:min(Found)
%%     end.
%%
%% cell(G, R, C) -> element(C + 1, element(R + 1, G)).
%%
%% is_entrance(V, R, C, M, N) ->
%%     (R =:= 0 andalso V band 1 =/= 0) orelse (C =:= N - 1 andalso V band 2 =/= 0)
%%         orelse (R =:= M - 1 andalso V band 4 =/= 0) orelse (C =:= 0 andalso V band 8 =/= 0).
%%
%% flood(Q, Dist, G, M, N) ->
%%     case queue:out(Q) of
%%         {empty, _} -> Dist;
%%         {{value, Cur}, Q2} ->
%%             D = array:get(Cur, Dist),
%%             R = Cur div N,
%%             C = Cur rem N,
%%             V = cell(G, R, C),
%%             {Q3, Dist3} = lists:foldl(
%%                 fun({K, DR, DC}, {QQ, DD}) ->
%%                     NR = R + DR,
%%                     NC = C + DC,
%%                     case (V bsr K) band 1 =:= 1 andalso NR >= 0 andalso NR < M andalso NC >= 0
%%                          andalso NC < N andalso array:get(NR * N + NC, DD) =:= -1 of
%%                         true -> {queue:in(NR * N + NC, QQ), array:set(NR * N + NC, D + 1, DD)};
%%                         false -> {QQ, DD}
%%                     end
%%                 end, {Q2, Dist}, [{0, -1, 0}, {1, 0, 1}, {2, 1, 0}, {3, 0, -1}]),
%%             flood(Q3, Dist3, G, M, N)
%%     end.

-spec min_steps_to_target(Grid :: [[integer()]], Target :: [integer()]) -> integer().
min_steps_to_target(Grid, [TR, TC]) ->
    G = list_to_tuple([list_to_tuple(Row) || Row <- Grid]),
    M = tuple_size(G),
    N = tuple_size(element(1, G)),
    Starts = [R * N + C || R <- lists:seq(0, M - 1), C <- lists:seq(0, N - 1),
                           is_entrance(cell(G, R, C), R, C, M, N)],
    Dist = lists:foldl(fun(I, A) -> array:set(I, 1, A) end, array:new(M * N, {default, -1}), Starts),
    bfs(queue:from_list(Starts), Dist, G, M, N, TR * N + TC).

cell(G, R, C) -> element(C + 1, element(R + 1, G)).

is_entrance(V, R, C, M, N) ->
    (R =:= 0 andalso V band 1 =/= 0) orelse (C =:= N - 1 andalso V band 2 =/= 0)
        orelse (R =:= M - 1 andalso V band 4 =/= 0) orelse (C =:= 0 andalso V band 8 =/= 0).

bfs(Q, Dist, G, M, N, Goal) ->
    case queue:out(Q) of
        {empty, _} -> -1;
        {{value, Cur}, Q2} ->
            D = array:get(Cur, Dist),
            case Cur =:= Goal of
                true -> D;
                false ->
                    R = Cur div N,
                    C = Cur rem N,
                    V = cell(G, R, C),
                    {Q3, Dist3} = lists:foldl(
                        fun({K, DR, DC}, {QQ, DD}) ->
                            NR = R + DR,
                            NC = C + DC,
                            case (V bsr K) band 1 =:= 1 andalso NR >= 0 andalso NR < M andalso NC >= 0
                                 andalso NC < N andalso array:get(NR * N + NC, DD) =:= -1 of
                                true -> {queue:in(NR * N + NC, QQ), array:set(NR * N + NC, D + 1, DD)};
                                false -> {QQ, DD}
                            end
                        end, {Q2, Dist}, [{0, -1, 0}, {1, 0, 1}, {2, 1, 0}, {3, 0, -1}]),
                    bfs(Q3, Dist3, G, M, N, Goal)
            end
    end.
