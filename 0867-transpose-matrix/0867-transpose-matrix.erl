%% Brute Force
%%
%% -spec transpose(Matrix :: [[integer()]]) -> [[integer()]].
%% transpose(Matrix) ->
%%     N = length(hd(Matrix)),
%%     [[V || Row <- Matrix, {V, J} <- lists:zip(Row, lists:seq(1, N)), J =:= Col] || Col <- lists:seq(1, N)].

%% Better Approach
%%
%% -spec transpose(Matrix :: [[integer()]]) -> [[integer()]].
%% transpose(Matrix) ->
%%     N = length(hd(Matrix)),
%%     [[lists:nth(J, Row) || Row <- Matrix] || J <- lists:seq(1, N)].

-spec transpose(Matrix :: [[integer()]]) -> [[integer()]].
transpose([[] | _]) -> [];
transpose(Matrix) ->
    [[H || [H | _] <- Matrix] | transpose([T || [_ | T] <- Matrix])].
