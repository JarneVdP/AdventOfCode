function p1_2(file::String, second::Bool=false)
    r1 = r2 = 0
    counts = Dict{Int, Int}()
    for line in readlines(file)
        x = parse(Int, line)
        counts[x] = get(counts, x, 0) + 1
    end
    top3_keys = first.(sort(collect(counts), by = x -> x[2], rev = true)[1:3])
    bottom3_keys = first.(sort(collect(counts), by = x -> x[2])[1:3])
    
    r1 = prod(top3_keys)
    r2 = prod(bottom3_keys)
    return second ? r2 : r1
end

t = [186276,193050]
if @show p1_2("2026/Day 1/test.txt") == t[1]
    @show p1_2("2026/Day 1/1_26.txt")      
end
if @show p1_2("2026/Day 1/test.txt", true) == t[2]
    @show p1_2("2026/Day 1/1_26.txt", true)
end