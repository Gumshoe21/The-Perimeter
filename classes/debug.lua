require("classes/player")
require("classes/slider")

Debug = {
}

function Debug:load()
    -- menu
    self.menuX = 25
    self.menuY = 25
    self.lineGap = 25
    -- line gap
    self.posInitialLine = 25
    self.posPlayerX = self:getLineGap()
    self.posPlayerY = self:getLineGap()
    self.posPlayerXVel = self:getLineGap()
    self.posPlayerYVel = self:getLineGap()
    self.maxSpeed = self:getLineGap()
    self.posAcceleration = self:getLineGap()
    self.posFriction = self:getLineGap()
    self.posGravity = self:getLineGap()
    self.posJumpAmount = self:getLineGap()
    self.posGrounded = self:getLineGap()
    -- fonts
    self.lineFont = love.graphics.newFont(18)

    -- slider stuff

    Slider:load(0,0,250,250)
end

function Debug:update()
    Slider:update()
end

function Debug:draw()
    love.graphics.setFont(self.lineFont)

    self:menu()
    Slider:draw()

end

function Debug:print(text, dec, x, y)
    return love.graphics.print("" .. text .. ": " .. self:formatDecimalToString(dec) .. "", x, y)
end

-- returns string rep of decimal, rounded to tenths
function Debug:formatDecimalToString(dec)
    return string.format("%.2f", dec)
end

-- MENU

function Debug:menu()
    love.graphics.push()
    love.graphics.translate(self.menuX, self.menuY)
    love.graphics.setColor(0,0,0, 0.8)
    love.graphics.rectangle("fill", self.menuX, self.menuY, love.graphics.getWidth() / 2, love.graphics.getHeight() / 2)
    love.graphics.setColor(1,1,1)
    self:drawMenuItems()  
    love.graphics.pop()
end

function Debug:getLineGap()
    local currentLineGap = self.lineGap
    self.lineGap = self.lineGap + 25 
    return currentLineGap
end

function Debug:drawMenuItems()
    self:print("Player X", Player.x, self.menuX, self.posInitialLine)
    self:print("Player Y", Player.y, self.menuX, self.posPlayerY)
    self:print("Player vx", Player.xVel, self.menuX, self.posPlayerXVel)
    self:print("Player vy", Player.yVel, self.menuX, self.posPlayerYVel)
end