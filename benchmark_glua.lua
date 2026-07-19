local collectgarbage = collectgarbage
local isfunction = isfunction
local function BenchmarkFunction(fcCallBack, iterations)
    if not isfunction(fcCallBack) then
        error("bad argument #1 to 'BenchmarkFunction' (function expected, got " .. type(fcCallBack) .. ")")
        return
    end

    iterations = iterations or 1000
    collectgarbage("collect")

    local iMemory = collectgarbage("count")
    local iStartTime = SysTime()
    for i = 1, iterations do
        fcCallBack()
    end

    local iEndTime = SysTime()
    local iMemoryUsed = collectgarbage("count") - iMemory
    local iTimeTaken = iEndTime - iStartTime

    print(("Benchmark Results: %d iterations took %.6f seconds and used %.2f KB of memory"):format(iterations, iTimeTaken, iMemoryUsed))

    collectgarbage("collect")

    return iTimeTaken, iMemoryUsed
end

local tSentance = {
    "Function 1 was faster.",
    "Function 2 was faster.",
    "Both functions took the same amount of time.",
    "Function 1 used less memory.",
    "Function 2 used less memory.",
    "Both functions used the same amount of memory."
}

local function CompareBenchmarks(fcCallBack1, fcCallBack2, iterations)
    if not isfunction(fcCallBack1) then
        error("bad argument #1 to 'CompareBenchmarks' (function expected, got " .. type(fcCallBack1) .. ")")
        return
    end

    if not isfunction(fcCallBack2) then
        error("bad argument #2 to 'CompareBenchmarks' (function expected, got " .. type(fcCallBack2) .. ")")
        return
    end

    iterations = iterations or 1000
    local time1, memory1 = BenchmarkFunction(fcCallBack1, iterations)

    timer.Simple(3, function()
        print("Starting benchmark for Function 2...")
        local time2, memory2 = BenchmarkFunction(fcCallBack2, iterations)

        print(("Comparison Results: Function 1 took %.6f seconds and used %.2f KB of memory"):format(time1, memory1))
        print(("Comparison Results: Function 2 took %.6f seconds and used %.2f KB of memory"):format(time2, memory2))

        print(time1 < time2 and tSentance[1] or time1 > time2 and tSentance[2] or tSentance[3])
        print(memory1 < memory2 and tSentance[4] or memory1 > memory2 and tSentance[5] or tSentance[6])
    end)
end

return {
    BenchmarkFunction = BenchmarkFunction,
    CompareBenchmarks = CompareBenchmarks
}