%% Brute Force
%%
%% -spec largest_rectangle_area(Heights :: [integer()]) -> integer().
%% largest_rectangle_area(Heights) -> outer(Heights, 0).
%%
%% outer([], Best) -> Best;
%% outer([_ | T] = L, Best) -> outer(T, inner(L, 1000000000, 1, Best)).
%%
%% inner([], _H, _W, Best) -> Best;
%% inner([X | T], H, W, Best) ->
%%     H1 = min(H, X),
%%     inner(T, H1, W + 1, max(Best, H1 * W)).

%% Better Approach
%%
%% -spec largest_rectangle_area(Heights :: [integer()]) -> integer().
%% largest_rectangle_area(Heights) ->
%%     T = list_to_tuple(Heights),
%%     N = tuple_size(T),
%%     Left = bounds(T, lists:seq(1, N), 0),
%%     Right = bounds(T, lists:seq(N, 1, -1), N + 1),
%%     lists:foldl(fun(I, Best) ->
%%         max(Best, element(I, T) * (maps:get(I, Right) - maps:get(I, Left) - 1))
%%     end, 0, lists:seq(1, N)).
%%
%% bounds(T, Seq, Default) ->
%%     {Res, _} = lists:foldl(fun(I, {Res, St}) ->
%%         St1 = lists:dropwhile(fun(X) -> element(X, T) >= element(I, T) end, St),
%%         B = case St1 of [] -> Default; [H | _] -> H end,
%%         {maps:put(I, B, Res), [I | St1]}
%%     end, {#{}, []}, Seq),
%%     Res.

-spec largest_rectangle_area(Heights :: [integer()]) -> integer().
largest_rectangle_area(Heights) ->
    T = list_to_tuple(Heights),
    N = tuple_size(T),
    {Best, _} = lists:foldl(fun(I, {Best, St}) ->
        Cur = case I > N of true -> 0; false -> element(I, T) end,
        {B1, St1} = pop(T, I, Cur, Best, St),
        {B1, [I | St1]}
    end, {0, []}, lists:seq(1, N + 1)),
    Best.

pop(T, I, Cur, Best, [Top | Rest] = St) ->
    case element(Top, T) >= Cur of
        true ->
            Left = case Rest of [] -> 0; [L | _] -> L end,
            pop(T, I, Cur, max(Best, element(Top, T) * (I - Left - 1)), Rest);
        false -> {Best, St}
    end;
pop(_T, _I, _Cur, Best, []) -> {Best, []}.
