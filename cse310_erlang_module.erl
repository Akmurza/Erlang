-module(cse310_erlang_module).

-export([main/0, demo/0]).
-export([reverse_list/1, list_length/1, factorial/1, fibonacci/1]).
-export([is_palindrome/1, double_numbers/1, even_numbers/1, sum_numbers/1]).
-export([safe_divide/2]).

% main/0 is the entry point for running the module 

main() ->
    demo().

% demo/0 prints sample results for every required feature.
demo() ->
    Numbers = [1, 2, 3, 4, 5],
    Words = ["level", "erlang", "radar"],
    io:format("~n=== CSE 310 Erlang Module Demo ===~n", []),
    io:format("Original list: ~p~n", [Numbers]),
    io:format("Reversed list: ~p~n", [reverse_list(Numbers)]),
    io:format("List length: ~p~n",[list_length(Numbers)]),
    io:format("Factorial of 5: ~p~n", [factorial(5)]),
    io:format("Fibonacci sequence up to 8: ~p~n", [fibonacci(8)]),
    io:format("Doubled numbers: ~p~n", [double_numbers(Numbers)]),
    io:format("Even numbers: ~p~n", [even_numbers(Numbers)]),
    io:format("Sum of numbers: ~p~n", [sum_numbers(Numbers)]),
    io:format("Palindrome checks: ~p~n", [[{Word, is_palindrome(Word)}|| Word <- Words]]),
    io:format("Safe divide 10 by 2: ~p~n", [safe_divide(10, 2)]),
    
    io:format("Safe divide 10 by 0: ~p~n",[safe_divide(10, 0)]),
        process_demo(),
    ok.

% reverse_list/1 reverses a list using recursion and pattern matching.
reverse_list(List) ->
    reverse_list(List, []).

% reverse_list/2  performs the tail recursive helper step
reverse_list([], Accumulator) ->
    Accumulator;
reverse_list([Head | Tail], Accumulator)

->
    reverse_list(Tail, [Head | Accumulator]).

% list_length/1 counts items recursively with pattern matching
list_length([]) ->
    0;
list_length([_Head | Tail]) ->
    1 + list_length(Tail).

% factorial computes factorial and uses a guard to protect invalid input.
factorial(N) when N < 0 ->
    {error, negative_input};
factorial(0) ->
    1;
factorial(N) when N > 0 ->
    N * factorial(N - 1).

% fibonacci returns a list of Fibonacci numbers up to the requested limit.
fibonacci(N) when N < 0 ->
    {error, negative_input};
fibonacci(0) ->
    [0];
fibonacci(1) ->
    [0, 1];
fibonacci(N) when N > 1 ->
    fibonacci_build(2, N, 0, 1, [0, 1]).

% fibonacci_build/5 walks forward through the sequence until Max is reached.
fibonacci_build(Index, Max, _Previous, _Current, Accumulator) when Index > Max ->
    Accumulator;
fibonacci_build(Index, Max, Previous, Current, Accumulator) ->
    Next = Previous + Current,
    fibonacci_build(Index + 1, Max, Current, Next, Accumulator ++ [Next]).

% is_palindrome checks whether a list reads the same forward and backward.
is_palindrome(List) ->
    List =:= reverse_list(List).

% double_numbers uses lists:map with an anonymous function.
double_numbers(List) ->
    lists:map(fun(Number) -> Number * 2 end, List).

% even_numbers uses lists:filter with an anonymous function and a guard.
even_numbers(List) ->
    lists:filter(fun(Number) -> Number rem 2 =:= 0 end, List).

% sum_numbers uses lists:foldl with an anonymous function.
sum_numbers(List) ->
    lists:foldl(fun(Number, Total) -> Number + Total end, 0, List).




% safe_divide demonstrates exception handling with try...catch.
safe_divide(Numerator, Denominator) ->
    try Numerator div Denominator of
        Result -> {ok, Result}
    catch
        error:badarith -> {error, division_by_zero}
    end.






% process_demo/0 demonstrates process creation and message passing.
process_demo() ->
    io:format("Process demo: starting worker process~n", []),
    WorkerPid = spawn(fun process_loop/0),
    WorkerPid ! {self(), hello},
    receive
        {WorkerPid, Response} ->
            io:format("Process demo reply: ~p~n", [Response])
    after 1000 ->
            io:format("Process demo reply: timeout~n", [])
    end,
    ok.

% process_loop/0 waits for a message and replies to the sender.
process_loop() ->
    receive
        {From, hello} ->
            From ! {self(), ok},
            process_loop();
        stop ->
            ok;
        _Other ->
            process_loop()
    end.