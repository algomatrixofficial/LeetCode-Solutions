%% Brute Force
%%
%% -spec my_linked_list_init_() -> any().
%% my_linked_list_init_() ->
%%     put(arr, {}).
%%
%% -spec my_linked_list_get(Index :: integer()) -> integer().
%% my_linked_list_get(Index) ->
%%     Arr = get(arr),
%%     case Index < tuple_size(Arr) of
%%         true -> element(Index + 1, Arr);
%%         false -> -1
%%     end.
%%
%% -spec my_linked_list_add_at_head(Val :: integer()) -> any().
%% my_linked_list_add_at_head(Val) ->
%%     my_linked_list_add_at_index(0, Val).
%%
%% -spec my_linked_list_add_at_tail(Val :: integer()) -> any().
%% my_linked_list_add_at_tail(Val) ->
%%     my_linked_list_add_at_index(tuple_size(get(arr)), Val).
%%
%% -spec my_linked_list_add_at_index(Index :: integer(), Val :: integer()) -> any().
%% my_linked_list_add_at_index(Index, Val) ->
%%     Arr = get(arr),
%%     case Index =< tuple_size(Arr) of
%%         true -> put(arr, erlang:insert_element(Index + 1, Arr, Val));
%%         false -> ok
%%     end.
%%
%% -spec my_linked_list_delete_at_index(Index :: integer()) -> any().
%% my_linked_list_delete_at_index(Index) ->
%%     Arr = get(arr),
%%     case Index < tuple_size(Arr) of
%%         true -> put(arr, erlang:delete_element(Index + 1, Arr));
%%         false -> ok
%%     end.

%% Better Approach
%%
%% -spec my_linked_list_init_() -> any().
%% my_linked_list_init_() ->
%%     put(list, {[], 0}).
%%
%% -spec my_linked_list_get(Index :: integer()) -> integer().
%% my_linked_list_get(Index) ->
%%     {List, Size} = get(list),
%%     case Index < Size of
%%         true -> lists:nth(Index + 1, List);
%%         false -> -1
%%     end.
%%
%% -spec my_linked_list_add_at_head(Val :: integer()) -> any().
%% my_linked_list_add_at_head(Val) ->
%%     my_linked_list_add_at_index(0, Val).
%%
%% -spec my_linked_list_add_at_tail(Val :: integer()) -> any().
%% my_linked_list_add_at_tail(Val) ->
%%     {_, Size} = get(list),
%%     my_linked_list_add_at_index(Size, Val).
%%
%% -spec my_linked_list_add_at_index(Index :: integer(), Val :: integer()) -> any().
%% my_linked_list_add_at_index(Index, Val) ->
%%     {List, Size} = get(list),
%%     case Index =< Size of
%%         true ->
%%             {Before, After} = lists:split(Index, List),
%%             put(list, {Before ++ [Val | After], Size + 1});
%%         false -> ok
%%     end.
%%
%% -spec my_linked_list_delete_at_index(Index :: integer()) -> any().
%% my_linked_list_delete_at_index(Index) ->
%%     {List, Size} = get(list),
%%     case Index < Size of
%%         true ->
%%             {Before, [_ | After]} = lists:split(Index, List),
%%             put(list, {Before ++ After, Size - 1});
%%         false -> ok
%%     end.

-spec my_linked_list_init_() -> any().
my_linked_list_init_() ->
    put(zipper, {[], [], 0, 0}).

-spec my_linked_list_get(Index :: integer()) -> integer().
my_linked_list_get(Index) ->
    {_, _, _, Size} = Zipper = get(zipper),
    case Index < Size of
        true ->
            {_, [Val | _], _, _} = Moved = move_to(Zipper, Index),
            put(zipper, Moved),
            Val;
        false -> -1
    end.

-spec my_linked_list_add_at_head(Val :: integer()) -> any().
my_linked_list_add_at_head(Val) ->
    my_linked_list_add_at_index(0, Val).

-spec my_linked_list_add_at_tail(Val :: integer()) -> any().
my_linked_list_add_at_tail(Val) ->
    {_, _, _, Size} = get(zipper),
    my_linked_list_add_at_index(Size, Val).

-spec my_linked_list_add_at_index(Index :: integer(), Val :: integer()) -> any().
my_linked_list_add_at_index(Index, Val) ->
    {_, _, _, Size} = Zipper = get(zipper),
    case Index =< Size of
        true ->
            {Left, Right, Pos, _} = move_to(Zipper, Index),
            put(zipper, {Left, [Val | Right], Pos, Size + 1});
        false -> ok
    end.

-spec my_linked_list_delete_at_index(Index :: integer()) -> any().
my_linked_list_delete_at_index(Index) ->
    {_, _, _, Size} = Zipper = get(zipper),
    case Index < Size of
        true ->
            {Left, [_ | Right], Pos, _} = move_to(Zipper, Index),
            put(zipper, {Left, Right, Pos, Size - 1});
        false -> ok
    end.

move_to({Left, [X | Right], Pos, Size}, Index) when Pos < Index ->
    move_to({[X | Left], Right, Pos + 1, Size}, Index);
move_to({[X | Left], Right, Pos, Size}, Index) when Pos > Index ->
    move_to({Left, [X | Right], Pos - 1, Size}, Index);
move_to(Zipper, _Index) -> Zipper.