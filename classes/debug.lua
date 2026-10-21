require("classes/player")

Debug = {
}

function Debug:load()
    self.lineGap = 20
    self.menuX = 25
    self.menuY = 25
end

function Debug:update()
end

function Debug:draw()
    self:menu()
end

function Debug:print(text, dec, x, y)
    return love.graphics.print("" .. text .. ": " .. self:formatDecimalToString(dec) .. "", x, y)
end

-- returns string rep of decimal, rounded to tenths
function Debug:formatDecimalToString(dec)
    return string.format("%.2f", dec)
end

function Debug:getLineGap()
    self.lineGap = self.lineGap + 20
    local newLineGap = self.lineGap - 20.0
    return newLineGap
end

function Debug:menu()
    love.graphics.push()
    love.graphics.translate(self.menuX, self.menuY)
    love.graphics.setColor(0,0,0, 0.8)
    love.graphics.rectangle("fill", self.menuX, self.menuY, love.graphics.getWidth() / 2, love.graphics.getHeight() / 2)
    love.graphics.setColor(1,1,1)
    self:print("Player X", Player.x, self.menuX, self.menuY)
    self:print("Player Y", Player.y, self.menuX, self.menuY - self:getLineGap())
    love.graphics.pop()
end
