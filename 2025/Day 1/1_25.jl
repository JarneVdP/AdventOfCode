function p1_2(file::String, second::Bool=false)
    input = readlines(file)
    pos = 50
    r1 = r2 = 0
    for line in input 
        sign = line[1]
        number = parse(Int,line[2:end])
        prev_pos = pos
        if sign == 'R'
            pos += number
        elseif sign == 'L'
            pos -= number
        end

        if mod(pos, 100) == 0
            r1 += 1
        end

        if pos > prev_pos
            crosses = fld(pos, 100) - fld(prev_pos, 100)
        elseif pos < prev_pos
            crosses = fld(prev_pos - 1, 100) - fld(pos - 1, 100)
        else
            crosses = 0
        end
        r2 += crosses
    end
    
    return second ? r2 : r1
end

t = [3, 6]
if @show p1_2("2025/Day 1/test.txt") == t[1]
    @show p1_2("2025/Day 1/1_25.txt")      
end
if @show p1_2("2025/Day 1/test.txt", true) == t[2]
    @show p1_2("2025/Day 1/1_25.txt", true)
end