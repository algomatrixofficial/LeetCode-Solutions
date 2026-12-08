%% Brute Force
%%
%% -spec browser_history_init_(Homepage :: unicode:unicode_binary()) -> any().
%% browser_history_init_(Homepage) ->
%%     put(history, {[Homepage], 1}).
%%
%% -spec browser_history_visit(Url :: unicode:unicode_binary()) -> any().
%% browser_history_visit(Url) ->
%%     {Pages, Cur} = get(history),
%%     put(history, {lists:sublist(Pages, Cur) ++ [Url], Cur + 1}).
%%
%% -spec browser_history_back(Steps :: integer()) -> unicode:unicode_binary().
%% browser_history_back(Steps) ->
%%     {Pages, Cur} = get(history),
%%     NewCur = max(1, Cur - Steps),
%%     put(history, {Pages, NewCur}),
%%     lists:nth(NewCur, Pages).
%%
%% -spec browser_history_forward(Steps :: integer()) -> unicode:unicode_binary().
%% browser_history_forward(Steps) ->
%%     {Pages, Cur} = get(history),
%%     NewCur = min(length(Pages), Cur + Steps),
%%     put(history, {Pages, NewCur}),
%%     lists:nth(NewCur, Pages).

%% Better Approach
%%
%% -spec browser_history_init_(Homepage :: unicode:unicode_binary()) -> any().
%% browser_history_init_(Homepage) ->
%%     put(history, {[], Homepage, []}).
%%
%% -spec browser_history_visit(Url :: unicode:unicode_binary()) -> any().
%% browser_history_visit(Url) ->
%%     {Back, Current, _} = get(history),
%%     put(history, {[Current | Back], Url, []}).
%%
%% -spec browser_history_back(Steps :: integer()) -> unicode:unicode_binary().
%% browser_history_back(Steps) ->
%%     {Back, Current, Forward} = move(get(history), Steps),
%%     put(history, {Back, Current, Forward}),
%%     Current.
%%
%% -spec browser_history_forward(Steps :: integer()) -> unicode:unicode_binary().
%% browser_history_forward(Steps) ->
%%     {Back, Current, Forward} = get(history),
%%     {Forward2, Current2, Back2} = move({Forward, Current, Back}, Steps),
%%     put(history, {Back2, Current2, Forward2}),
%%     Current2.
%%
%% move({[Page | From], Current, To}, Steps) when Steps > 0 ->
%%     move({From, Page, [Current | To]}, Steps - 1);
%% move(State, _Steps) -> State.

-spec browser_history_init_(Homepage :: unicode:unicode_binary()) -> any().
browser_history_init_(Homepage) ->
    put(history, {#{0 => {Homepage, null, null}}, 0, 1}).

-spec browser_history_visit(Url :: unicode:unicode_binary()) -> any().
browser_history_visit(Url) ->
    {Nodes, Cur, NextId} = get(history),
    {CurUrl, CurPrev, _} = maps:get(Cur, Nodes),
    Nodes2 = Nodes#{Cur => {CurUrl, CurPrev, NextId}, NextId => {Url, Cur, null}},
    put(history, {Nodes2, NextId, NextId + 1}).

-spec browser_history_back(Steps :: integer()) -> unicode:unicode_binary().
browser_history_back(Steps) ->
    move(Steps, 2).

-spec browser_history_forward(Steps :: integer()) -> unicode:unicode_binary().
browser_history_forward(Steps) ->
    move(Steps, 3).

move(Steps, Link) ->
    {Nodes, Cur, NextId} = get(history),
    NewCur = walk(Nodes, Cur, Steps, Link),
    put(history, {Nodes, NewCur, NextId}),
    element(1, maps:get(NewCur, Nodes)).

walk(_Nodes, Cur, 0, _Link) -> Cur;
walk(Nodes, Cur, Steps, Link) ->
    case element(Link, maps:get(Cur, Nodes)) of
        null -> Cur;
        Other -> walk(Nodes, Other, Steps - 1, Link)
    end.