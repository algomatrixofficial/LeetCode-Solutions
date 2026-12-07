%% Brute Force
%%
%% -spec min_operations(Nums :: [integer()]) -> integer().
%% min_operations(Nums) -> fix(Nums, 0).
%%
%% fix(A, Ops) ->
%%     Half = length(A) div 2,
%%     Pairs = lists:zip(lists:sublist(A, Half), lists:sublist(lists:reverse(A), Half)),
%%     case [{X, Y} || {X, Y} <- Pairs, X =/= Y] of
%%         [] -> Ops;
%%         [{X, Y} | _] -> fix([case V of X -> Y; _ -> V end || V <- A], Ops + 1)
%%     end.

%% Better Approach
%%
%% -spec min_operations(Nums :: [integer()]) -> integer().
%% min_operations(Nums) ->
%%     Half = length(Nums) div 2,
%%     Pairs = [{X, Y} || {X, Y} <- lists:zip(lists:sublist(Nums, Half), lists:sublist(lists:reverse(Nums), Half)), X =/= Y],
%%     Adj = lists:foldl(fun({X, Y}, Acc) ->
%%                           Acc1 = maps:update_with(X, fun(L) -> [Y | L] end, [Y], Acc),
%%                           maps:update_with(Y, fun(L) -> [X | L] end, [X], Acc1)
%%                       end, #{}, Pairs),
%%     {Ops, _} = lists:foldl(fun(Start, {Ops0, Seen}) ->
%%                                case maps:is_key(Start, Seen) of
%%                                    true -> {Ops0, Seen};
%%                                    false ->
%%                                        {Size, Seen2} = dfs([Start], Seen#{Start => true}, Adj, 0),
%%                                        {Ops0 + Size - 1, Seen2}
%%                                end
%%                            end, {0, #{}}, maps:keys(Adj)),
%%     Ops.
%%
%% dfs([], Seen, _Adj, Size) -> {Size, Seen};
%% dfs([V | Stack], Seen, Adj, Size) ->
%%     {Stack2, Seen2} = lists:foldl(fun(W, {St, Sn}) ->
%%                                       case maps:is_key(W, Sn) of
%%                                           true -> {St, Sn};
%%                                           false -> {[W | St], Sn#{W => true}}
%%                                       end
%%                                   end, {Stack, Seen}, maps:get(V, Adj)),
%%     dfs(Stack2, Seen2, Adj, Size + 1).

-spec min_operations(Nums :: [integer()]) -> integer().
min_operations(Nums) ->
    Half = length(Nums) div 2,
    Pairs = lists:zip(lists:sublist(Nums, Half), lists:sublist(lists:reverse(Nums), Half)),
    {_, Ops} = lists:foldl(fun({X, Y}, {Parent, Ops0}) ->
                               {A, P1} = find(Parent, X),
                               {B, P2} = find(P1, Y),
                               case A =:= B of
                                   true -> {P2, Ops0};
                                   false -> {P2#{A => B}, Ops0 + 1}
                               end
                           end, {#{}, 0}, Pairs),
    Ops.

find(Parent, X) ->
    case maps:get(X, Parent, X) of
        X -> {X, Parent};
        P ->
            {Root, Parent2} = find(Parent, P),
            {Root, Parent2#{X => Root}}
    end.
