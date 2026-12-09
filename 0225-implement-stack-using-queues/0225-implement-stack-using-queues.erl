%% Brute Force
%%
%% -spec my_stack_init_() -> any().
%% my_stack_init_() ->
%%     put(qs, {queue:new(), queue:new()}).
%%
%% -spec my_stack_push(X :: integer()) -> any().
%% my_stack_push(X) ->
%%     {Q1, Q2} = get(qs),
%%     put(qs, {queue:in(X, Q1), Q2}).
%%
%% -spec my_stack_pop() -> integer().
%% my_stack_pop() ->
%%     {Q1, Q2} = get(qs),
%%     {Last, Q2b} = move_all_but_last(Q1, Q2),
%%     put(qs, {Q2b, queue:new()}),
%%     Last.
%%
%% -spec my_stack_top() -> integer().
%% my_stack_top() ->
%%     {Q1, Q2} = get(qs),
%%     {Last, Q2b} = move_all_but_last(Q1, Q2),
%%     put(qs, {queue:in(Last, Q2b), queue:new()}),
%%     Last.
%%
%% -spec my_stack_empty() -> boolean().
%% my_stack_empty() ->
%%     {Q1, _Q2} = get(qs),
%%     queue:is_empty(Q1).
%%
%% move_all_but_last(Q1, Q2) ->
%%     {{value, Front}, Rest} = queue:out(Q1),
%%     case queue:is_empty(Rest) of
%%         true -> {Front, Q2};
%%         false -> move_all_but_last(Rest, queue:in(Front, Q2))
%%     end.

%% Better Approach
%%
%% -spec my_stack_init_() -> any().
%% my_stack_init_() ->
%%     put(qs, {queue:new(), queue:new()}).
%%
%% -spec my_stack_push(X :: integer()) -> any().
%% my_stack_push(X) ->
%%     {Q1, Q2} = get(qs),
%%     put(qs, {move_all(Q1, queue:in(X, Q2)), queue:new()}).
%%
%% -spec my_stack_pop() -> integer().
%% my_stack_pop() ->
%%     {Q1, Q2} = get(qs),
%%     {{value, Front}, Rest} = queue:out(Q1),
%%     put(qs, {Rest, Q2}),
%%     Front.
%%
%% -spec my_stack_top() -> integer().
%% my_stack_top() ->
%%     {Q1, _Q2} = get(qs),
%%     {value, Front} = queue:peek(Q1),
%%     Front.
%%
%% -spec my_stack_empty() -> boolean().
%% my_stack_empty() ->
%%     {Q1, _Q2} = get(qs),
%%     queue:is_empty(Q1).
%%
%% move_all(From, To) ->
%%     case queue:out(From) of
%%         {{value, Front}, Rest} -> move_all(Rest, queue:in(Front, To));
%%         {empty, _} -> To
%%     end.

-spec my_stack_init_() -> any().
my_stack_init_() ->
    put(q, queue:new()).

-spec my_stack_push(X :: integer()) -> any().
my_stack_push(X) ->
    Q = queue:in(X, get(q)),
    put(q, rotate(Q, queue:len(Q) - 1)).

-spec my_stack_pop() -> integer().
my_stack_pop() ->
    {{value, Front}, Rest} = queue:out(get(q)),
    put(q, Rest),
    Front.

-spec my_stack_top() -> integer().
my_stack_top() ->
    {value, Front} = queue:peek(get(q)),
    Front.

-spec my_stack_empty() -> boolean().
my_stack_empty() ->
    queue:is_empty(get(q)).

rotate(Q, 0) -> Q;
rotate(Q, N) ->
    {{value, Front}, Rest} = queue:out(Q),
    rotate(queue:in(Front, Rest), N - 1).
