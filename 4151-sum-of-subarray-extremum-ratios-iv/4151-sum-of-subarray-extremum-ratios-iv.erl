%% Brute Force
%%
%% -spec extremum_ratio_sum(Nums :: [integer()]) -> integer().
%% extremum_ratio_sum(Nums) -> run(Nums, 0).
%%
%% run([], Acc) -> Acc;
%% run([H | T] = L, Acc) ->
%%     {_, _, S} = lists:foldl(fun(X, {Mx, Mn, Sum}) ->
%%         Mx1 = max(Mx, X),
%%         Mn1 = min(Mn, X),
%%         {Mx1, Mn1, Sum + Mx1 div Mn1}
%%     end, {H, H, 0}, L),
%%     run(T, Acc + S).

-spec extremum_ratio_sum(Nums :: [integer()]) -> integer().
extremum_ratio_sum(Nums) ->
    A = list_to_tuple(Nums),
    N = tuple_size(A),
    Sp = list_to_tuple(build([A], 1, N)),
    Pl = list_to_tuple(near(lists:seq(0, N - 1), A, [], [])),
    Nr = list_to_tuple(lists:reverse(near(lists:seq(N - 1, 0, -1), A, [], []))),
    lists:foldl(fun(I, Acc) ->
        V = element(I + 1, A),
        L = element(I + 1, Pl),
        R = case element(I + 1, Nr) of -1 -> N; X -> X end,
        Tot = (I - L) * (R - I),
        Lmax = case I - 1 > L of true -> rmax(Sp, L + 1, I - 1); false -> 0 end,
        Rmx = case R - 1 > I of true -> rmax(Sp, I + 1, R - 1); false -> 0 end,
        loop(2 * V, max(Lmax, Rmx), I - 1, I + 1, Acc + Tot, {Sp, I, V, L, R, Tot, Lmax, Rmx})
    end, 0, lists:seq(0, N - 1)).

build(Levels, J, N) when (1 bsl J) > N -> lists:reverse(Levels);
build([Prev | _] = Levels, J, N) ->
    H = 1 bsl (J - 1),
    Cur = [max(element(I + 1, Prev), element(I + H + 1, Prev)) || I <- lists:seq(0, N - (1 bsl J))],
    build([list_to_tuple(Cur) | Levels], J + 1, N).

near([], _A, _St, Out) -> lists:reverse(Out);
near([I | Rest], A, St, Out) ->
    Ai = element(I + 1, A),
    St1 = lists:dropwhile(fun(T) -> element(T + 1, A) > Ai end, St),
    P = case St1 of [T | _] -> T; [] -> -1 end,
    near(Rest, A, [I | St1], [P | Out]).

ilog(X) when X < 2 -> 0;
ilog(X) -> 1 + ilog(X bsr 1).

at(Sp, B, Idx) -> element(Idx + 1, element(B + 1, Sp)).

rmax(Sp, L, R) ->
    K = ilog(R - L + 1),
    max(at(Sp, K, L), at(Sp, K, R - (1 bsl K) + 1)).

loop(X, Top, _P, _Q, Acc, _Ctx) when X > Top -> Acc;
loop(X, Top, P, Q, Acc, {Sp, I, V, L, R, Tot, Lmax, Rmx} = Ctx) ->
    {P1, Lp} = case X =< Lmax of
        true -> Np = left_up(Sp, P, 0, L, X), {Np, Np};
        false -> {P, L}
    end,
    {Q1, Rq} = case X =< Rmx of
        true -> Nq = right_up(Sp, Q, 0, R, X), {Nq, Nq};
        false -> {Q, R}
    end,
    loop(X + V, Top, P1, Q1, Acc + Tot - (I - Lp) * (Rq - I), Ctx).

left_up(Sp, P, B, L, X) ->
    S = P - (1 bsl B) + 1,
    case S > L andalso at(Sp, B, S) < X of
        true -> left_up(Sp, S - 1, B + 1, L, X);
        false -> left_down(Sp, P, B, L, X)
    end.

left_down(_Sp, P, 0, _L, _X) -> P;
left_down(Sp, P, B, L, X) ->
    B1 = B - 1,
    S = P - (1 bsl B1) + 1,
    P1 = case S > L andalso at(Sp, B1, S) < X of true -> S - 1; false -> P end,
    left_down(Sp, P1, B1, L, X).

right_up(Sp, Q, B, R, X) ->
    case Q + (1 bsl B) - 1 < R andalso at(Sp, B, Q) < X of
        true -> right_up(Sp, Q + (1 bsl B), B + 1, R, X);
        false -> right_down(Sp, Q, B, R, X)
    end.

right_down(_Sp, Q, 0, _R, _X) -> Q;
right_down(Sp, Q, B, R, X) ->
    B1 = B - 1,
    Q1 = case Q + (1 bsl B1) - 1 < R andalso at(Sp, B1, Q) < X of true -> Q + (1 bsl B1); false -> Q end,
    right_down(Sp, Q1, B1, R, X).
