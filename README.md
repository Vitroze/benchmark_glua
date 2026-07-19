# benchmark_glua

Small Lua utility for measuring execution time and memory usage of functions in Garry's Mod.

## What the script includes

The file [benchmark_glua.lua](benchmark_glua.lua) exposes two functions:

- `BenchmarkFunction(func, iterations)`
- `CompareBenchmarks(func1, func2, iterations)`

## Usage

### Measure a function

```lua
local function MyFunction()
    -- Code to measure
end

local timeTaken, memoryUsed = BenchmarkFunction(MyFunction, 1000)
print(timeTaken, memoryUsed)
```

### Compare two functions

```lua
local function FirstImplementation()
    -- First version
end

local function SecondImplementation()
    -- Second version
end

CompareBenchmarks(FirstImplementation, SecondImplementation, 1000)
```

## Output

The script prints:

- the number of iterations executed;
- the total measured time;
- memory usage in KB;
- a comparison between the two functions when `CompareBenchmarks` is used.

## Notes

- The comparison between the two benchmarks is separated by a 3-second delay via `timer.Simple` to avoid side effects.
- Memory is measured before and after execution with `collectgarbage("count")`.
- The script runs `collectgarbage("collect")` before and after measurements to reduce noise.