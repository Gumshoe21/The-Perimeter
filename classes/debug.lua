require("player")

Debug = {
}

function Debug:load()
end

function Debug:update()
end

function Debug:draw()
    return love.graphics.print("Player X: " .. string.format("%.2f", Player.x) .. "", 10,10)
end

function Debug:print(text, dec, x, y)
    return love.graphics.print("" .. text .. ": " .. self:decToString(text) .. "", x, y)
end

-- returns string rep of decimal, rounded to tenths
function Debug:formatDecimalToString(dec)
    return string.format("%.2f", dec)
end